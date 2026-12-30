(()=>{
  const get=k=>{try{return localStorage[k]}catch(e){}},set=(k,v)=>{try{localStorage[k]=v}catch(e){}};
  if(get('nocount')==='1')return;
  const id=()=>Array.from(crypto.getRandomValues(new Uint8Array(16)),b=>b.toString(16).padStart(2,'0')).join('');
  let visitor=get('visitor');if(!visitor){visitor=id();set('visitor',visitor)}
  let sid=id(),seconds=0,hidden=0;
  const source=new URLSearchParams(location.search).get('src')||(document.referrer?new URL(document.referrer).hostname:'');
  const send=()=>fetch('../api/visit.php',{method:'POST',keepalive:true,headers:{'Content-Type':'application/json'},
    body:JSON.stringify({sid,visitor,seconds,source,lang:get('lang')||'en',installed:matchMedia('(display-mode: standalone)').matches})}).catch(()=>{});
  setInterval(()=>{if(document.visibilityState==='visible'&&++seconds%15===0)send()},1000);
  document.addEventListener('visibilitychange',()=>{
    if(document.visibilityState==='hidden'){hidden=Date.now();send();return}
    if(Date.now()-hidden>120000){sid=id();seconds=0}   // back after 2 minutes counts as a new visit
    send();
  });
  send();
})();
