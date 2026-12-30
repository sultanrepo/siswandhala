<?php
date_default_timezone_set('Asia/Kolkata');
header('Content-Type: application/json; charset=utf-8'); header('Cache-Control: no-store');
$cfg = require __DIR__.'/../config.php';
set_exception_handler(function($e){ error_log($e->getMessage()); out(['error'=>'Server error'],500); });
$db = new PDO($cfg['dsn'],$cfg['user'],$cfg['pass'],[PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION,PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC]);
$db->exec("SET time_zone='+05:30'");
function out($d,$c=200){ http_response_code($c); echo json_encode($d); exit; }
function q($s,$a=[]){ global $db; $st=$db->prepare($s); $st->execute($a); return $st; }
function input(){ return json_decode(file_get_contents('php://input'),true) ?: []; }
function put($k,$v){ q('REPLACE INTO settings VALUES (?,?)',[$k,(string)$v]); }
function settings(){
  $d=['name'=>'Siswan Dhala','api_url'=>'https://api.railradar.in/v1/stations/SV/live?hours=8&includeIntermediate=true',
    'api_key'=>'','api_on'=>'1','refresh'=>'5','fast_refresh'=>'2','grace'=>'5','cron_seen'=>'0','backup_day'=>'','alerted'=>'0','alert_email'=>'','quota'=>'30000','gate'=>'','sponsor_link'=>'','e_before'=>'8','e_after'=>'0','w_before'=>'3','w_after'=>'5',
    'east'=>'CPR,CI,PNBE,PPTA,HJP,MFP,BJU','west'=>'GKP,DEOS,BTT,LJN,LKO,GD','sponsor'=>'','alt_route'=>'','emergency'=>'',
    'override'=>'','override_until'=>'0','cache'=>'[]','fetched'=>'0','tried'=>'0','api_error'=>''];
  return array_merge($d, q('SELECT k,v FROM settings')->fetchAll(PDO::FETCH_KEY_PAIR));
}
// Check more often when a train is near the gate, so new delays show quickly
function refresh_seconds($s){
  $normal=max(1,(int)$s['refresh']); $fast=max(1,(int)$s['fast_refresh']);
  foreach(json_decode($s['cache'],true) ?: [] as $r) foreach(['expectedArrivalTime','expectedDepartureTime'] as $k){
    $t=strtotime($r['live'][$k]??''); if($t && $t-time()<1200 && time()-$t<900) return min($normal,$fast)*60; }
  return $normal*60;
}
// A train that stops at Siwan does not leave before its timetable time, even when it arrives early.
// The API moves the departure early by the same minutes (and may even call it "departed"), so correct that.
function hold_to_schedule($rows){
  foreach($rows as &$r){
    $hm=$r['stop']['departure']??''; $l=$r['live']??[];
    if(!$hm || ($r['stop']['isHalt']??true)===false || ($l['type']??'')==='cancelled') continue;
    $ref=strtotime($l['expectedDepartureTime']??$l['departedAt']??''); if(!$ref) continue;
    $sched=0; foreach([-1,0,1] as $day){ $t=strtotime(date('Y-m-d',$ref+$day*86400).' '.$hm); if(!$sched || abs($t-$ref)<abs($sched-$ref)) $sched=$t; }
    // Only for early running; a late train has a later time and is left as it is
    if($ref>=$sched || $sched-$ref>10800) continue;
    $l['expectedDepartureTime']=date('c',$sched); $l['held']=true;
    if(($l['type']??'')==='departed' && time()<$sched){ $l['type']='at-station'; unset($l['departedAt']); }
    elseif(isset($l['departedAt'])) $l['departedAt']=date('c',$sched);
    $r['live']=$l;
  }
  unset($r); return $rows;
}
// Stalled = losing time almost as fast as the clock moves, so probably halted
function mark_stalled($old,$new,$elapsed){
  $prev=[]; foreach($old as $r) $prev[$r['train']['number']]=$r;
  foreach($new as &$r){ $no=$r['train']['number'];
    if(isset($prev[$no])){ $gain=($r['live']['delayMinutes']??0)-($prev[$no]['live']['delayMinutes']??0);
      $r['live']['stalled']=empty($r['live']['held']) && $gain>=2 && $gain*60>=0.7*$elapsed; }
    unset($prev[$no]); }
  unset($r);
  // The API drops overdue trains; keep unconfirmed ones for a while instead of showing "open"
  foreach($prev as $r){ $l=$r['live']??[]; $t=strtotime($l['expectedDepartureTime']??$l['expectedArrivalTime']??'');
    // Early train waiting for its timetable time: the API drops it too soon, so keep it
    if(!empty($l['held'])){ if($t && time()-$t<1200){ if(time()>=$t) $r['live']['type']='scheduled'; $new[]=$r; } continue; }
    if($t && time()>$t && time()-$t<1200 && in_array($l['type']??'',['at-station','upcoming','not-started'],true)){ $r['live']['stalled']=true; $new[]=$r; } }
  return $new;
}
// Calls the railway API at most once per refresh period, however many users there are
function trains(&$s,$force=false){
  if($s['api_on']==='1' && $s['api_key'] && ($force || time()-$s['tried'] >= refresh_seconds($s) && empty($GLOBALS['defer']) && (PHP_SAPI==='cli' || time()-$s['cron_seen']>180))){
    put('tried',time()); count_call();
    $ctx=stream_context_create(['http'=>['timeout'=>8,'header'=>"Authorization: Bearer {$s['api_key']}\r\n"]]);
    $j=json_decode((string)@file_get_contents($s['api_url'],false,$ctx),true);
    if(isset($j['data']['trains'])){
      $rows=mark_stalled(json_decode($s['cache'],true) ?: [],hold_to_schedule($j['data']['trains']),time()-(int)$s['fetched']);
      $s['cache']=json_encode($rows); $s['fetched']=time(); $s['api_error']='';
      $GLOBALS['fresh']=true; put('cache',$s['cache']); put('fetched',$s['fetched']);
    } else $s['api_error']='Railway API call failed. Check URL, key and quota.';
    put('api_error',$s['api_error']);
  }
  return json_decode($s['cache'],true) ?: [];
}
// E = comes from Chhapra, W = goes to Chhapra, NONE = never crosses the gate, ANY = not sure
function direction($t,$s,$saved){
  if(isset($saved[$t['number']])) return trim($saved[$t['number']]);
  $east=array_map('trim',explode(',',$s['east'])); $west=array_map('trim',explode(',',$s['west']));
  $a=$t['source']??''; $b=$t['destination']??'';
  if(($a==='SV'&&in_array($b,$west))||($b==='SV'&&in_array($a,$west))) return 'NONE';
  if(in_array($a,$east)||in_array($b,$west)) return 'E';
  if(in_array($b,$east)||in_array($a,$west)) return 'W';
  return 'ANY';
}
function schedule(&$s,$force=false){
  $saved=q('SELECT train_no,dir FROM directions')->fetchAll(PDO::FETCH_KEY_PAIR); $list=[];
  foreach(trains($s,$force) as $r){
    $l=$r['live']??[]; if(($l['type']??'')==='cancelled') continue;
    $arr=strtotime($l['expectedArrivalTime']??'') ?: 0; $dep=strtotime($l['expectedDepartureTime']??'') ?: 0;
    $arr=$arr?:$dep; $dep=$dep?:$arr; if(!$arr) continue;
    $type=$l['type']??'scheduled'; $gone=strtotime($l['departedAt']??'');
    if($type==='departed' && $gone) $dep=$gone;
    $d=direction($r['train'],$s,$saved); if($d==='NONE') { $from=$to=0; }
    $e=[$arr-$s['e_before']*60, $arr+$s['e_after']*60];  // gate is passed before the station
    $w=[$dep-$s['w_before']*60, $dep+$s['w_after']*60];  // gate is passed after the station
    if($d==='E') [$from,$to]=$e; elseif($d==='W') [$from,$to]=$w;
    elseif($d==='ANY') [$from,$to]=[min($e[0],$w[0]),max($e[1],$w[1])];
    // Every approaching Chhapra-side train: once it has left Pachrukhi, the gate is treated as closed
    $near=false;
    if($d==='E' && !in_array($type,['at-station','departed'],true) && $arr-time()<1500 && time()-$arr<3600){
      $p=position($s,$r['train']['number']);
      if($p && $p['near']){ $near=true; $from=min($from,time()); $to=max($to,$arr+$s['e_after']*60,time()+120); }
    }
    // An overdue train that the API has not seen arrive/leave keeps the gate closed
    $wait='';
    if($d!=='NONE' && time()-$s['fetched']<600 && in_array($type,['at-station','upcoming','not-started'],true)){
      $need=$d==='E'?'arrive':'depart'; $ref=$need==='arrive'?$arr:$dep;
      $done=$need==='arrive' && $type==='at-station';
      if(!$done && time()>=$ref && time()>=$from){
        $p=$d==='ANY'?null:position($s,$r['train']['number']);
        if($p && !empty($p['passed'])){ $type='departed'; $to=min($to,time()-1); }   // live position says it is already past Siwan
        elseif(time()-$ref <= (int)$s['grace']*60){ $wait=$need; $to=max($to,time()+max(1,(int)($need==='arrive'?$s['e_after']:$s['w_after']))*60); }
        else $to=max($to,time()+60);   // unconfirmed too long: shown as "Not sure"
      }
    }
    if(!empty($GLOBALS['fresh'])) log_train($r,$d,$arr,$dep,(int)($l['delayMinutes']??0),(int)$from,(int)$to);
    $list[]=['no'=>$r['train']['number'],'name'=>$r['train']['name'],'dir'=>$d,'from'=>(int)$from,'to'=>(int)$to,'arr'=>$arr,'dep'=>$dep,'wait'=>$wait,'live'=>$type,
      'doubt'=>!$near && $d!=='NONE' && !in_array($type,['departed','scheduled'],true) && !($d==='E' && $type==='at-station') && (!empty($l['stalled']) || time()-($d==='E'?$arr:$dep) > (int)$s['grace']*60),'delay'=>$l['delayMinutes']??0];
  }
  $GLOBALS['fresh']=false;
  usort($list,fn($a,$b)=>$a['from']<=>$b['from']); return $list;
}
// Where is one train? Used only when the station board cannot say, to save API requests
function position(&$s,$no){
  if($s['api_on']!=='1' || !$s['api_key']) return null;
  $all=json_decode($s['pos']??'',true) ?: []; $c=$all[$no]??null;
  if((!$c || time()-$c['tried'] >= max(1,(int)$s['fast_refresh'])*60) && empty($GLOBALS['defer']) && (PHP_SAPI==='cli' || time()-$s['cron_seen']>180)){
    count_call();
    $url=preg_replace('#/stations/.*$#','',$s['api_url']).'/trains/'.rawurlencode($no).'/live';
    $ctx=stream_context_create(['http'=>['timeout'=>8,'header'=>"Authorization: Bearer {$s['api_key']}\r\n"]]);
    $c=['tried'=>time(),'p'=>read_position(json_decode((string)@file_get_contents($url,false,$ctx),true)['data']??[])];
    $all=array_filter($all,fn($x)=>time()-($x['tried']??0)<3600); $all[$no]=$c;
    $s['pos']=json_encode($all); put('pos',$s['pos']);
  }
  $p=$c['p']??null;
  return $p && time()-$p['at']<600 ? $p : null;
}
// Train coming from the Chhapra side: how far before Siwan is it?
function read_position($d){
  $l=$d['currentLocation']??[]; $at=strtotime($d['lastUpdatedAt']??''); $sv=null;
  foreach($d['route']??[] as $r) if(($r['stationCode']??'')==='SV') $sv=$r['distance']??null;
  if($sv===null || !isset($l['distanceFromOriginKm']) || !$at) return null;
  $km=round($sv-$l['distanceFromOriginKm'],1);
  if($km<-1 && $km>-300) return ['passed'=>true,'near'=>false,'left'=>true,'km'=>0,'name'=>$l['stationName']??'','at'=>$at];
  if($km<=0 || $km>60) return null;
  $left=($l['status']??'')==='departed';
  // Pachrukhi is about 8 km out: once the train leaves it, treat the gate as closed
  return ['name'=>$l['stationName']??'','km'=>$km,'at'=>$at,'left'=>$left,'near'=>$km<8 || (($l['stationCode']??'')==='PCK' && $left)];
}
function status(&$s){
  $now=time(); $all=schedule($s);
  $next=array_values(array_filter($all,fn($t)=>$t['dir']!=='NONE' && $t['to']>=$now));
  $state=($now-$s['fetched'] > max(7200,$s['refresh']*120)) ? 'unknown' : 'open'; $source='train timings';
  foreach($next as $t){
    if($state==='unknown') break;
    if($t['from']<=$now){ $state='closed'; break; }
    if($t['from']-$now<=300) $state='soon';
  }
  // If only halted or overdue trains are keeping it "closed", admit that we do not know
  $held=null;
  if($state==='closed'){ $solid=false;
    foreach($next as $t) if($t['from']<=$now){ if($t['doubt']) $held=$held??$t; else $solid=true; }
    if($held && !$solid) $state='unsure'; }
  // Join closures less than 5 minutes apart: the gate is unlikely to open in between
  $recent=array_filter($all,fn($t)=>$t['dir']!=='NONE' && $t['to']>=$now-3600);
  $blocks=[];
  foreach($recent as $t){ $i=count($blocks)-1;
    if($i>=0 && $t['from']<$blocks[$i]['to']+300){ $blocks[$i]['to']=max($blocks[$i]['to'],$t['to']); $blocks[$i]['trains'][]=$t; }
    else $blocks[]=['from'=>$t['from'],'to'=>$t['to'],'trains'=>[$t]]; }
  $blocks=array_values(array_filter($blocks,fn($b)=>$b['to']>=$now));
  $gap=false;
  if($state==='open' || $state==='soon') foreach($blocks as $b)
    if($b['from']<=$now){ $state='closed'; $gap=true; $source='another train close behind'; }
  $where=null;
  if($state==='unsure' && $held['dir']==='E' && ($where=position($s,$held['no']))){
    $where['train']=$held['no'].' '.$held['name']; $state=$where['near']?'closed':'soon'; $source='train position'; }
  $predicted=$state;
  // Public reports count only when two or more networks agree
  $r=q('SELECT status,COUNT(DISTINCT ip) n FROM reports WHERE created_at>? GROUP BY status HAVING n>=2 ORDER BY n DESC,MAX(id) DESC LIMIT 1',[$now-480])->fetch();
  if($r){ $v=$r['status'];
    if(!($v==='open'&&$state==='soon'&&!$where)){ $state=$v; $source='people at the gate'; } }
  $g=json_decode($s['gate'],true); $since=null;
  if($g && $now-$g['at'] < ($g['state']==='closed'?2700:300)){ $state=$g['state']; $source='gate reporter'; if($state==='closed') $since=$g; }
  if($s['override'] && $s['override_until']>$now){ $state=$s['override']; $source='admin'; $since=null; }
  $cur=null; $up=null;
  foreach($blocks as $b){ if($b['from']<=$now) $cur=$b; elseif(!$up) $up=$b; }
  $mode=null; $at=0; $block=null;
  if($source==='admin'){ $mode='forced'; $at=(int)$s['override_until']; }
  elseif($state==='closed'){ if($cur){ $mode='opens'; $at=$cur['to']; $block=$cur; } }
  elseif($state!=='unknown' && $up){ $mode='closes'; $at=$up['from']; $block=$up; }
  $train=null;
  if($block) foreach($block['trains'] as $t) if($t['to']>=$now){ $train=['name'=>$t['no'].' '.$t['name'],'dir'=>$t['dir'],'arr'=>$t['arr'],'dep'=>$t['dep'],'delay'=>$t['delay'],'live'=>$t['live']]; break; }
  $passing=[];
  if($block) foreach($block['trains'] as $t) if($t['to']>=$now) $passing[]=['no'=>$t['no'],'name'=>$t['name'],'delay'=>$t['delay'],'clear'=>$t['to'],'wait'=>$t['wait']];
  $waiter=null; foreach($passing as $p) if($p['wait']){ $waiter=$p; break; }
  if($mode==='opens' && $waiter) $mode='waiting';
  if($source!=='train position') $where=null;
  if($where){ $mode=null; $at=0; }
  if($since){ $mode='since'; $at=(int)$since['at']; $block=null; $train=null; $passing=[]; $where=null; }
  $timer=['reason'=>$since['reason']??'','where'=>$where,'held'=>($state==='unsure' && $held)?$held['no'].' '.$held['name']:'','waiter'=>$waiter,'list'=>$passing,'mode'=>$mode,'at'=>$at,'train'=>$train,'count'=>count($passing),'gap'=>$gap && $mode==='opens',
    'length'=>$mode==='closes'?(int)ceil(($block['to']-$block['from'])/60):0,
    'again'=>($state==='closed' && $up)?$up['from']:0];
  log_gate($state,$source,$state==='closed'?($cur['trains']??[]):[],$now-(int)$s['fetched']);
  $fresh=q('SELECT status,created_at FROM reports WHERE created_at>? ORDER BY id DESC',[$now-480])->fetchAll();
  $same=array_values(array_filter($fresh,fn($x)=>$x['status']===$state));
  return ['predicted'=>$predicted,'sponsor_link'=>$s['sponsor_link'],'windows'=>array_map(fn($b)=>[$b['from'],$b['to']],$blocks),'confirmed'=>$source==='people at the gate'?count($same):0,
    'age'=>$same?(int)(($now-$same[0]['created_at'])/60):0,'alt'=>$s['alt_route'],'emergency'=>$s['emergency'],'now'=>$now,'timer'=>$timer,'name'=>$s['name'],'state'=>$state,'source'=>$source,'sponsor'=>$s['sponsor'],'updated'=>(int)$s['fetched'],
    'next'=>array_map(fn($t)=>['name'=>$t['no'].' '.$t['name'],'dir'=>$t['dir'],'delay'=>$t['delay'],'minutes'=>max(0,(int)ceil(($t['from']-$now)/60))],array_slice($next,0,6))];
}
function dt($t){ return $t?date('Y-m-d H:i:s',$t):null; }
// A logging problem must never stop the live status
function log_train($r,$dir,$arr,$dep,$delay,$from,$to){
  try{ q('INSERT INTO train_log VALUES (?,?,?,?,?,?,?,?,?,?,NOW(),NOW()) ON DUPLICATE KEY UPDATE dir=VALUES(dir),expected_arr=VALUES(expected_arr),expected_dep=VALUES(expected_dep),delay_min=VALUES(delay_min),close_at=VALUES(close_at),open_at=VALUES(open_at),raw=VALUES(raw),updated_at=NOW()',
    [date('Y-m-d',$arr-$delay*60),$r['train']['number'],$r['train']['name'],$dir,dt($arr),dt($dep),$delay,dt($from),dt($to),json_encode($r)]);
  }catch(Throwable $e){ error_log($e->getMessage()); }
}
function log_gate($state,$source,$trains,$age){
  try{
    if(!q("SELECT GET_LOCK('phatak_log',0)")->fetchColumn()) return;
    $last=q('SELECT state,source FROM gate_log ORDER BY id DESC LIMIT 1')->fetch();
    if(!$last || $last['state']!==$state || $last['source']!==$source)
      q('INSERT INTO gate_log (at,state,source,trains,train_count,data_age_sec) VALUES (?,?,?,?,?,?)',
        [dt(time()),$state,$source,substr(implode(', ',array_column($trains,'no')),0,500),count($trains),min($age,999999)]);
    q("SELECT RELEASE_LOCK('phatak_log')");
  }catch(Throwable $e){ error_log($e->getMessage()); }
}

function audit($who,$what){ $a=json_decode(settings()['audit']??'',true) ?: [];
  array_unshift($a,['at'=>time(),'who'=>$who,'what'=>$what]); put('audit',json_encode(array_slice($a,0,50))); }
function count_call(){ q("INSERT INTO settings VALUES (?,'1') ON DUPLICATE KEY UPDATE v=v+1",['calls_'.date('Ym')]); }
// Save what was really seen at the gate, with how far off the prediction was
function record_obs(&$s,$actual,$reason){
  $st=status($s); $best=null; $dir=null; $now=time();
  foreach(schedule($s) as $t){ if($t['dir']==='NONE') continue; $gap=$now-$t[$actual==='closed'?'from':'to'];
    if(abs($gap)<=1200 && ($best===null || abs($gap)<abs($best))){ $best=$gap; $dir=$t['dir']; } }
  q('INSERT INTO observations (at,actual,reason,predicted,trains,dir,diff_min) VALUES (NOW(),?,?,?,?,?,?)',
    [$actual,$reason,$st['predicted'],substr(implode(', ',array_column(array_slice($st['next'],0,3),'name')),0,500),$dir,$best===null?null:(int)round($best/60)]);
}
function problems($s){
  $p=[];
  if(time()-$s['cron_seen']>180) $p[]='cron.php is not running every minute';
  if($s['api_on']!=='1') $p[]='Railway API calls are switched off';
  elseif(time()-$s['fetched']>max(900,$s['refresh']*180)) $p[]='No fresh train data since '.($s['fetched']?date('d M H:i',(int)$s['fetched']):'setup');
  if($s['api_error']) $p[]=$s['api_error'];
  if((int)($s['calls_'.date('Ym')]??0)>0.8*(int)$s['quota']) $p[]='Over 80% of the monthly API quota is used';
  return $p;
}
