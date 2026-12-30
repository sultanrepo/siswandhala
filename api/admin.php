<?php
require __DIR__.'/lib.php';
session_set_cookie_params(['httponly'=>true,'samesite'=>'Strict','secure'=>!empty($_SERVER['HTTPS'])]); session_start();
$a=$_GET['action']??''; $in=input();
if($_SERVER['REQUEST_METHOD']==='POST' && ($_SERVER['HTTP_X_PHATAK']??'')!=='1') out(['error'=>'Blocked'],403);
if($a==='login'){
  $u=trim($in['username']??''); $p=$in['password']??'';
  if(!q('SELECT COUNT(*) FROM admins')->fetchColumn()){
    if($cfg['setup_key']==='change-me' || !hash_equals($cfg['setup_key'],$in['setup_key']??'') || !$u || strlen($p)<8)
      out(['error'=>'First login: give the setup key from config.php and a password of 8+ characters'],401);
    q('INSERT INTO admins (username,password) VALUES (?,?)',[$u,password_hash($p,PASSWORD_DEFAULT)]);
  }
  $r=q('SELECT * FROM admins WHERE username=?',[$u])->fetch();
  if($r && $r['locked_until']>time()) out(['error'=>'Locked. Try again in 10 minutes.'],429);
  if(!$r || !password_verify($p,$r['password'])){
    if($r) q('UPDATE admins SET locked_until=IF(fails>=4,?,0), fails=IF(fails>=4,0,fails+1) WHERE id=?',[time()+600,$r['id']]);
    out(['error'=>'Wrong username or password'],401);
  }
  q('UPDATE admins SET fails=0 WHERE id=?',[$r['id']]); session_regenerate_id(true); $_SESSION['id']=$r['id']; out(['ok'=>true]);
}
if(empty($_SESSION['id'])) out(['error'=>'Please log in'],401);
$keys=['grace','fast_refresh','alt_route','emergency','api_on','name','api_url','refresh','e_before','e_after','w_before','w_after','east','west','sponsor'];
if($a==='data'){
  $s=settings(); $trains=schedule($s);
  out(['status'=>status($s),'settings'=>array_intersect_key($s,array_flip($keys)),'has_key'=>$s['api_key']!=='','error'=>$s['api_error'],
    'trains'=>$trains,'reports'=>q('SELECT id,status,created_at FROM reports ORDER BY id DESC LIMIT 10')->fetchAll(),
    'age'=>$s['fetched']?time()-$s['fetched']:null,'audit'=>json_decode($s['audit']??'',true) ?: [],
    'daily'=>q("SELECT DATE(at) d,ROUND(100*AVG(actual=IF(predicted='closed','closed','open'))) pct,COUNT(*) n FROM observations WHERE at>NOW()-INTERVAL 14 DAY AND reason<>'user' AND predicted IN ('open','soon','closed') GROUP BY DATE(at) ORDER BY d DESC")->fetchAll()]);
}
if($a==='export'){
  $t=$_GET['table']??'';
  if(!in_array($t,['train_log','gate_log','observations','reports'],true)) out(['error'=>'Unknown table'],400);
  header('Content-Type: text/csv; charset=utf-8'); header("Content-Disposition: attachment; filename=$t-".date('Y-m-d').'.csv');
  $o=fopen('php://output','w'); $head=false;
  $cols=$t==='reports'?'id,status,created_at':'*';
  foreach(q("SELECT $cols FROM $t") as $r){ if(!$head){ fputcsv($o,array_keys($r)); $head=true; }
    fputcsv($o,array_map(fn($v)=>preg_match('/^[=+\-@]/',(string)$v)?"'$v":$v,$r)); }
  exit;
}
if($_SERVER['REQUEST_METHOD']!=='POST') out(['error'=>'Use POST'],405);
if($a==='save'){
  if(isset($in['api_url']) && strpos($in['api_url'],'https://')!==0) out(['error'=>'API URL must start with https://'],400);
  foreach($keys as $k) if(isset($in[$k])) put($k,trim($in[$k]));
  if(!empty($in['api_key'])) put('api_key',trim($in['api_key']));
}
elseif($a==='fetch'){ $s=settings(); if($s['api_on']!=='1') out(['error'=>'API calls are off. Turn them on first.'],400); if(!$s['api_key']) out(['error'=>'Save an API key first'],400); trains($s,true); if($s['api_error']) out(['error'=>$s['api_error']],502); }
elseif($a==='direction'){
  if(in_array($in['dir']??'',['E','W','NONE','ANY'],true)) q('REPLACE INTO directions VALUES (?,?)',[$in['no']??'',$in['dir']]);
}
elseif($a==='override'){ put('override',in_array($in['state']??'',['open','closed'],true)?$in['state']:''); put('override_until',time()+600); audit('admin','Gate set: '.(($in['state']??'')?:'automatic')); }
elseif($a==='observe'){
  if(!in_array($in['actual']??'',['open','closed'],true) || !in_array($in['reason']??'',['passenger','goods','engine','maintenance','other'],true)) out(['error'=>'Bad entry'],400);
  $s=settings(); record_obs($s,$in['actual'],$in['reason']);
}
elseif($a==='clear_reports') q('DELETE FROM reports');
elseif($a==='block'){ $ip=q('SELECT ip FROM reports WHERE id=?',[(int)($in['id']??0)])->fetchColumn();
  if($ip){ $b=json_decode(settings()['blocked']??'',true) ?: []; $b[]=$ip; put('blocked',json_encode(array_values(array_unique($b)))); q('DELETE FROM reports WHERE ip=?',[$ip]); audit('admin','Blocked a reporter'); } }
elseif($a==='unblock'){ put('blocked','[]'); audit('admin','Unblocked all'); }
elseif($a==='password'){
  if(strlen($in['password']??'')<8) out(['error'=>'Use 8+ characters'],400);
  q('UPDATE admins SET password=? WHERE id=?',[password_hash($in['password'],PASSWORD_DEFAULT),$_SESSION['id']]);
}
elseif($a==='logout') session_destroy();
else out(['error'=>'Unknown action'],404);
out(['ok'=>true]);
