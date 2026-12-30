<?php
require __DIR__.'/lib.php';
session_set_cookie_params(['httponly'=>true,'samesite'=>'Strict','secure'=>!empty($_SERVER['HTTPS'])]); session_start();
if(empty($_SESSION['id'])) out(['error'=>'Please log in on the admin page first'],401);
$s=settings();
if($_SERVER['REQUEST_METHOD']==='POST'){
  if(($_SERVER['HTTP_X_PHATAK']??'')!=='1') out(['error'=>'Blocked'],403);
  $in=input();
  if(isset($in['pin'])){
    $n=trim($in['name']??''); if(!$n || !preg_match('/^\d{6,10}$/',$in['pin'])) out(['error'=>'Enter a name and a 6 to 10 digit PIN'],400);
    q('INSERT INTO reporters (name,pin) VALUES (?,?) ON DUPLICATE KEY UPDATE pin=VALUES(pin),fails=0,locked_until=0',[$n,password_hash($in['pin'],PASSWORD_DEFAULT)]);
  }
  if(isset($in['remove'])) q('DELETE FROM reporters WHERE id=?',[(int)$in['remove']]);
  foreach(['quota','alert_email','sponsor_link'] as $k) if(isset($in[$k])) put($k,trim($in[$k]));
  out(['ok'=>true]);
}
$acc=q("SELECT COUNT(*) total, SUM(predicted=actual OR (predicted='soon' AND actual='open')) correct FROM observations WHERE reason<>'user' AND predicted IN ('open','closed','soon')")->fetch();
$tips=[];
foreach(q("SELECT dir,actual,ROUND(AVG(diff_min)) d,COUNT(*) n FROM observations WHERE reason='passenger' AND dir IN ('E','W') AND diff_min IS NOT NULL GROUP BY dir,actual") as $r){
  $key=strtolower($r['dir']).($r['actual']==='closed'?'_before':'_after'); $new=max(0,(int)$s[$key]+($r['actual']==='closed'?-1:1)*(int)$r['d']);
  $label=($r['dir']==='E'?'From Chhapra':'To Chhapra').($r['actual']==='closed'?', close before':', open after');
  $tips[]=$r['n']<10?"$label: {$r['n']} of 10 samples needed":"$label: now {$s[$key]}, suggested $new ({$r['n']} samples)";
}
out(['problems'=>problems($s),'calls'=>(int)($s['calls_'.date('Ym')]??0),'quota'=>$s['quota'],'alert_email'=>$s['alert_email'],'sponsor_link'=>$s['sponsor_link'],
  'accuracy'=>$acc,'tips'=>$tips,'reporters'=>q('SELECT id,name FROM reporters')->fetchAll(),
  'sponsor'=>q("SELECT day,SUM(IF(kind='view',total,0)) views,SUM(IF(kind='tap',total,0)) taps FROM sponsor_stats WHERE day>=CURDATE()-INTERVAL 29 DAY GROUP BY day ORDER BY day DESC")->fetchAll()]);
