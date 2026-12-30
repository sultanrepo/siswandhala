<?php
// Web push without a message body: the service worker fetches the status itself
function b64($x){ return rtrim(strtr(base64_encode($x),'+/','-_'),'='); }
function push_table(){ q('CREATE TABLE IF NOT EXISTS push_subs (id CHAR(40) PRIMARY KEY, endpoint TEXT NOT NULL, t_from CHAR(5) NOT NULL, t_to CHAR(5) NOT NULL) CHARSET=utf8mb4'); }
function vapid(){
  $v=json_decode(settings()['vapid']??'',true); if($v) return $v;
  $k=openssl_pkey_new(['curve_name'=>'prime256v1','private_key_type'=>OPENSSL_KEYTYPE_EC]);
  if(!$k || !openssl_pkey_export($k,$pem)) throw new RuntimeException('Cannot create push keys');
  $e=openssl_pkey_get_details($k)['ec']; $pad=fn($x)=>str_pad($x,32,"\0",STR_PAD_LEFT);
  q('INSERT IGNORE INTO settings VALUES (?,?)',['vapid',json_encode(['pem'=>$pem,'pub'=>b64("\x04".$pad($e['x']).$pad($e['y']))])]);
  return json_decode(settings()['vapid'],true);
}
function push_jwt($v,$aud,$mail){
  $in=b64(json_encode(['typ'=>'JWT','alg'=>'ES256'])).'.'.b64(json_encode(['aud'=>$aud,'exp'=>time()+43200,'sub'=>'mailto:'.$mail],JSON_UNESCAPED_SLASHES));
  openssl_sign($in,$der,$v['pem'],OPENSSL_ALGO_SHA256);
  // Convert the DER signature to the 64-byte form that JWT uses
  $rl=ord($der[3]); $r=substr($der,4,$rl); $sl=ord($der[5+$rl]); $sv=substr($der,6+$rl,$sl);
  $pad=fn($x)=>str_pad(ltrim($x,"\0"),32,"\0",STR_PAD_LEFT);
  return $in.'.'.b64($pad($r).$pad($sv));
}
function push_notify($s,$state){
  $kind=$state==='open'?'open':(in_array($state,['soon','closed'],true)?'shut':null);
  if(!$kind || !function_exists('curl_multi_init')) return;
  $last=$s['push_state']??''; if($kind===$last) return;
  put('push_state',$kind); if($last==='') return;
  push_table(); $v=vapid(); $now=(new DateTime('now',new DateTimeZone('Asia/Kolkata')))->format('H:i');
  $mail=($s['alert_email']??'') ?: 'admin@example.com';
  $due=array_filter(q('SELECT * FROM push_subs')->fetchAll(),function($r) use($now){
    $a=$r['t_from']; $b=$r['t_to']; if($a===''||$b==='') return true;
    return $a<=$b ? ($now>=$a && $now<=$b) : ($now>=$a || $now<=$b); });
  foreach(array_chunk($due,50) as $group){
    $m=curl_multi_init(); $hs=[];
    foreach($group as $r){
      $u=parse_url($r['endpoint']); $h=curl_init($r['endpoint']);
      curl_setopt_array($h,[CURLOPT_POST=>true,CURLOPT_POSTFIELDS=>'',CURLOPT_RETURNTRANSFER=>true,CURLOPT_TIMEOUT=>5,
        CURLOPT_HTTPHEADER=>['TTL: 600','Urgency: high','Content-Length: 0','Authorization: vapid t='.push_jwt($v,'https://'.$u['host'],$mail).', k='.$v['pub']]]);
      curl_multi_add_handle($m,$h); $hs[$r['id']]=$h;
    }
    do{ curl_multi_exec($m,$running); if($running) curl_multi_select($m,1); }while($running);
    foreach($hs as $id=>$h){ if(in_array(curl_getinfo($h,CURLINFO_HTTP_CODE),[404,410],true)) q('DELETE FROM push_subs WHERE id=?',[$id]); curl_multi_remove_handle($m,$h); }
    curl_multi_close($m);
  }
}
