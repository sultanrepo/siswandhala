<?php
require __DIR__.'/lib.php';
session_name('reporter'); session_set_cookie_params(['lifetime'=>2592000,'httponly'=>true,'samesite'=>'Strict','secure'=>!empty($_SERVER['HTTPS'])]); session_start();
if($_SERVER['REQUEST_METHOD']!=='POST' || ($_SERVER['HTTP_X_PHATAK']??'')!=='1') out(['error'=>'Blocked'],403);
$in=input();
if(isset($in['pin'])){
  $r=q('SELECT * FROM reporters WHERE name=?',[trim($in['name']??'')])->fetch();
  if($r && $r['locked_until']>time()) out(['error'=>'Locked. Try after 10 minutes.'],429);
  if(!$r || !password_verify($in['pin'],$r['pin'])){
    if($r) q('UPDATE reporters SET locked_until=IF(fails>=4,?,0), fails=IF(fails>=4,0,fails+1) WHERE id=?',[time()+600,$r['id']]);
    out(['error'=>'Wrong name or PIN'],401); }
  q('UPDATE reporters SET fails=0 WHERE id=?',[$r['id']]); session_regenerate_id(true); $_SESSION['rid']=$r['id']; out(['ok'=>true]);
}
// A removed reporter loses access at once
$name=q('SELECT name FROM reporters WHERE id=?',[$_SESSION['rid']??0])->fetchColumn();
if(!$name) out(['error'=>'Please log in'],401);
$a=$in['actual']??''; $why=$in['reason']??'';
if(!in_array($a,['open','closed'],true) || !in_array($why,['passenger','goods','engine','maintenance','other'],true)) out(['error'=>'Bad entry'],400);
$s=settings(); record_obs($s,$a,$why);
put('gate',json_encode(['state'=>$a,'reason'=>$why,'at'=>time(),'name'=>$name]));
audit($name,'Reported gate '.$a);
out(['ok'=>true]);
