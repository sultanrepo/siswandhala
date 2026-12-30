<?php
// Run every minute: the only place that normally calls the railway API
if(PHP_SAPI!=='cli') exit;
require __DIR__.'/lib.php';
put('cron_seen',time()); $s=settings(); status($s);
// Daily backup, newest 14 kept
if($s['backup_day']!==date('Y-m-d')){
  $z=gzopen(__DIR__.'/../backups/'.date('Y-m-d').'.json.gz','w9');
  foreach($db->query('SHOW TABLES')->fetchAll(PDO::FETCH_COLUMN) as $t) foreach($db->query("SELECT * FROM `$t`") as $row) gzwrite($z,json_encode([$t,$row])."\n");
  gzclose($z); put('backup_day',date('Y-m-d'));
  foreach(array_slice(array_reverse(glob(__DIR__.'/../backups/*.gz')),14) as $old) unlink($old);
}
$p=problems($s);
if($p && $s['alert_email'] && time()-$s['alerted']>3600){ @mail($s['alert_email'],'Siswan Dhala needs attention',implode("\n",$p)); put('alerted',time()); }

// Alerts for people whose app is closed
require __DIR__.'/push_lib.php';
try{ $s=settings(); push_notify($s,status($s)['state']); }catch(Throwable $e){ error_log($e->getMessage()); }
