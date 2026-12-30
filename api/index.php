<?php
header('Access-Control-Allow-Origin: *'); header('Access-Control-Allow-Headers: Content-Type');
if($_SERVER['REQUEST_METHOD']==='OPTIONS') exit;
require __DIR__.'/lib.php';
if($_SERVER['REQUEST_METHOD']==='GET' && isset($_GET['stats'])){
  $rows=q('SELECT UNIX_TIMESTAMP(at) t,state FROM gate_log WHERE at>NOW()-INTERVAL 14 DAY ORDER BY id')->fetchAll();
  if(!$rows || time()-$rows[0]['t']<3*86400) out([]);
  $all=array_fill(0,24,0); $shut=$all;
  for($i=0;$i<count($rows)-1;$i++){ $end=min($rows[$i+1]['t'],$rows[$i]['t']+3600);
    for($t=$rows[$i]['t'];$t<$end;$t+=60){ $h=(int)date('G',$t); $all[$h]++; if($rows[$i]['state']==='closed') $shut[$h]++; } }
  out(array_map(fn($h)=>['hour'=>$h,'pct'=>$all[$h]?(int)round($shut[$h]*100/$all[$h]):0],range(0,23)));
}
if($_SERVER['REQUEST_METHOD']==='GET'){
  // Recent data: answer first, refresh after. Old data: call the railway API first, then answer.
  ignore_user_abort(true); $s=settings();
  $GLOBALS['defer']= time()-$s['fetched'] < refresh_seconds($s)+60;
  $j=json_encode(status($s));
  if(function_exists('apache_setenv')) @apache_setenv('no-gzip','1');
  header('Content-Length: '.strlen($j)); header('Connection: close'); echo $j;
  if(function_exists('fastcgi_finish_request')) fastcgi_finish_request(); else { while(ob_get_level()) ob_end_flush(); flush(); }
  $GLOBALS['defer']=false; $s=settings(); status($s); exit; }
$in=input();
if(isset($in['feedback'])){
  $p=$in['shown']??''; if($p==='soon') $p='open';
  if(!in_array($p,['open','closed'],true) || !in_array($in['feedback'],['yes','no'],true)) out(['error'=>'Bad feedback'],400);
  if(q("SELECT COUNT(*) FROM observations WHERE reason='user' AND at>NOW()-INTERVAL 1 MINUTE")->fetchColumn()>=30) out(['error'=>'Busy'],429);
  $actual=$in['feedback']==='yes'?$p:($p==='open'?'closed':'open');
  q("INSERT INTO observations (at,actual,reason,predicted,trains) VALUES (NOW(),?,'user',?,'')",[$actual,$p]); out(['ok'=>true]);
}
$st=$in['status']??''; $dev=hash('sha256',(string)($in['device']??'')); $ip=hash('sha256',$_SERVER['REMOTE_ADDR']);
if(!in_array($st,['open','closed'],true)) out(['error'=>'Bad report'],400);
if(in_array($ip,json_decode(settings()['blocked']??'',true) ?: [],true)) out(['ok'=>true]);
$t=time()-120;
if(q('SELECT COUNT(*) FROM reports WHERE device=? AND created_at>?',[$dev,$t])->fetchColumn() ||
   q('SELECT COUNT(*) FROM reports WHERE ip=? AND created_at>?',[$ip,$t])->fetchColumn()>=20) out(['error'=>'Please wait 2 minutes.'],429);
if(q('SELECT COUNT(*) FROM reports WHERE device=? AND created_at>?',[$dev,time()-3600])->fetchColumn()>=10) out(['error'=>'Too many reports. Try later.'],429);
q('INSERT INTO reports (status,device,ip,created_at) VALUES (?,?,?,?)',[$st,$dev,$ip,time()]);
out(['ok'=>true]);