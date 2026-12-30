<?php
// Run every minute so gate changes are logged even when nobody has the app open
if(PHP_SAPI!=='cli') exit;
require __DIR__.'/lib.php';
$s=settings(); status($s);
