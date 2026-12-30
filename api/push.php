<?php
require __DIR__.'/lib.php'; require __DIR__.'/push_lib.php';
if($_SERVER['REQUEST_METHOD']==='GET') out(['key'=>vapid()['pub']]);
$in=input(); $url=(string)($in['endpoint']??''); $u=parse_url($url);
// Only real browser push services, so the server cannot be pointed elsewhere
if(($u['scheme']??'')!=='https' || isset($u['port']) || isset($u['user']) || strlen($url)>1000 ||
  !preg_match('/(^fcm\.googleapis\.com|\.push\.services\.mozilla\.com|\.notify\.windows\.com|^web\.push\.apple\.com)$/',$u['host']??'')) out(['error'=>'Unsupported'],400);
push_table(); $id=sha1($url);
if(!empty($in['off'])){ q('DELETE FROM push_subs WHERE id=?',[$id]); out(['ok'=>true]); }
$time=fn($x)=>is_string($x)&&preg_match('/^([01]\d|2[0-3]):[0-5]\d$/',$x)?$x:'';
if(q('SELECT COUNT(*) FROM push_subs')->fetchColumn()>=5000) out(['error'=>'Full'],429);
q('REPLACE INTO push_subs VALUES (?,?,?,?)',[$id,$url,$time($in['from']??''),$time($in['to']??'')]);
out(['ok'=>true]);
