<?php
require __DIR__.'/lib.php';
session_set_cookie_params(['httponly'=>true,'samesite'=>'Strict','secure'=>!empty($_SERVER['HTTPS'])]); session_start();
if(empty($_SESSION['id'])) out(['error'=>'Please log in on the admin page first'],401);
$sum='COUNT(*) visits, COUNT(DISTINCT visitor) people, ROUND(IFNULL(AVG(seconds),0)) avg_sec, IFNULL(SUM(seconds),0) total_sec';
function by($expr,$where,$a=[]){ global $sum; return q("SELECT $expr label, $sum FROM visits WHERE $where GROUP BY label ORDER BY label DESC",$a)->fetchAll(); }
if(isset($_GET['csv'])){
  header('Content-Type: text/csv; charset=utf-8'); header('Content-Disposition: attachment; filename=visitors-'.date('Y-m-d').'.csv');
  $o=fopen('php://output','w'); fputcsv($o,['date','visits','unique_devices','avg_seconds','total_seconds']);
  foreach(by('DATE(started)','1') as $r) fputcsv($o,$r);
  exit;
}
$date=preg_match('/^\d{4}-\d\d-\d\d$/',$_GET['date']??'')?$_GET['date']:date('Y-m-d');
$total=fn($w)=>q("SELECT $sum FROM visits WHERE $w")->fetch();
out([
  'online'=>(int)q('SELECT COUNT(*) FROM visits WHERE last_seen>NOW()-INTERVAL 45 SECOND')->fetchColumn(),
  'cards'=>['Today'=>$total('DATE(started)=CURDATE()'),'This week'=>$total('YEARWEEK(started,3)=YEARWEEK(CURDATE(),3)'),
    'This month'=>$total("DATE_FORMAT(started,'%Y-%m')=DATE_FORMAT(CURDATE(),'%Y-%m')"),'All time'=>$total('1')],
  'Each hour'=>by("DATE_FORMAT(started,'%H:00')",'DATE(started)=?',[$date]),
  'Last 30 days'=>by('DATE(started)','started>=CURDATE()-INTERVAL 29 DAY'),
  'Weekly'=>by("DATE_FORMAT(started,'%x week %v')",'started>=CURDATE()-INTERVAL 83 DAY'),
  'Monthly'=>by("DATE_FORMAT(started,'%Y-%m')",'started>=CURDATE()-INTERVAL 365 DAY'),
  'Phone or computer'=>by('device','1'),'Language'=>by('lang','1'),'Came from'=>by('source','1'),
  'repeat'=>q('SELECT LEFT(visitor,6) id, COUNT(*) visits, SUM(seconds) sec FROM visits WHERE DATE(started)=? GROUP BY visitor ORDER BY visits DESC LIMIT 20',[$date])->fetchAll(),
  'recent'=>q('SELECT started, LEFT(visitor,6) id, seconds, device, source FROM visits ORDER BY started DESC LIMIT 30')->fetchAll()
]);
