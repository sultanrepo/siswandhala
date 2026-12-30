<?php
require __DIR__.'/lib.php';
header('Content-Type: text/html; charset=utf-8');
$s=settings(); $d=status($s);
$w=['open'=>'Likely open / खुला','closed'=>'Likely closed / बंद','soon'=>'Closing soon / जल्द बंद','unsure'=>'Not sure / पक्का नहीं','unknown'=>'No information / जानकारी नहीं'];
echo '<!doctype html><meta charset="utf-8"><meta name="viewport" content="width=device-width"><meta http-equiv="refresh" content="60"><title>Siswan Dhala</title><h2>'.$w[$d['state']].'</h2><p>Checked '.date('h:i A').'</p>';
foreach($d['next'] as $t) echo '<p>'.htmlspecialchars($t['name']).' : '.($t['minutes']?$t['minutes'].' min':'now').'</p>';
echo '<p><small>Estimate only. Obey the gateman.</small></p><a href="../public/index.html">Full app</a>';
