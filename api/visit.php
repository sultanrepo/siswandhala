<?php
require __DIR__.'/lib.php';
if($_SERVER['REQUEST_METHOD']!=='POST') out(['error'=>'Use POST'],405);
$in=input(); $sid=$in['sid']??''; $v=$in['visitor']??'';
foreach([$sid,$v] as $x) if(!is_string($x) || !preg_match('/^[a-f0-9]{32}$/',$x)) out(['error'=>'Bad visit'],400);
$ua=$_SERVER['HTTP_USER_AGENT']??'';
if(preg_match('/bot|crawl|spider|preview/i',$ua)) out(['ok'=>true]);
$sec=max(0,min(86400,(int)($in['seconds']??0)));
// Time can never exceed the time since the visit started
q('INSERT INTO visits VALUES (?,?,NOW(),NOW(),0,?,?,?,?) ON DUPLICATE KEY UPDATE last_seen=NOW(), seconds=GREATEST(seconds,LEAST(?,TIMESTAMPDIFF(SECOND,started,NOW())+5))',
  [$sid,$v,preg_match('/Mobi|Android|iPhone/i',$ua)?'Mobile':'Computer',($in['lang']??'')==='hi'?'hi':'en',
   substr(preg_replace('/[^\w.\-]/','',(string)($in['source']??'')),0,60)?:'direct',empty($in['installed'])?0:1,$sec]);
out(['ok'=>true]);
