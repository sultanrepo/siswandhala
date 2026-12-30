<?php
header('Access-Control-Allow-Origin: *'); header('Access-Control-Allow-Headers: Content-Type');
if($_SERVER['REQUEST_METHOD']==='OPTIONS') exit;
require __DIR__.'/lib.php';
$k=input()['kind']??''; if($_SERVER['REQUEST_METHOD']!=='POST' || !in_array($k,['view','tap'],true)) out(['error'=>'Bad request'],400);
q('INSERT INTO sponsor_stats VALUES (CURDATE(),?,1) ON DUPLICATE KEY UPDATE total=total+1',[$k]); out(['ok'=>true]);
