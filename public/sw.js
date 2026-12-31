// Show the saved copy at once, refresh it in the background. API calls are never cached.
const C='v6';
self.addEventListener('install',e=>{self.skipWaiting();e.waitUntil(caches.open(C).then(c=>c.addAll(['index.html','style.css?v=24','material.css?v=2','app.js?v=27','pro.css?v=4','ux.js?v=1','extras.js?v=25','visit.js','nav.js?v=24','logo.png'])).catch(()=>{}))});
self.addEventListener('activate',e=>e.waitUntil(caches.keys().then(k=>Promise.all(k.filter(n=>n!==C).map(n=>caches.delete(n))))));
self.addEventListener('fetch',e=>{
  const u=new URL(e.request.url);
  if(e.request.method!=='GET'||u.origin!==location.origin||u.pathname.includes('/api/')||/(admin|tools|stats|reporter)/.test(u.pathname))return;
  const net=fetch(e.request).then(r=>{if(r.ok){const c=r.clone();caches.open(C).then(x=>x.put(e.request,c))}return r});
  e.waitUntil(net.catch(()=>{}));
  e.respondWith(caches.match(e.request).then(hit=>hit||net.catch(()=>caches.match(e.request,{ignoreSearch:true}))));
});

self.addEventListener('push',e=>e.waitUntil((async()=>{
  let body='Open the app to see the gate status. / स्थिति देखने के लिए ऐप खोलें।';
  try{
    const d=await (await fetch('../api/index.php',{cache:'no-store'})).json();
    body={open:'Gate likely OPEN / फाटक खुला होने का अनुमान',closed:'Gate likely CLOSED / फाटक बंद होने का अनुमान',soon:'Gate closing SOON / फाटक जल्द बंद होगा'}[d.state]||body;
  }catch(err){}
  await self.registration.showNotification('Siswan Dhala',{body,icon:'logo.png',tag:'gate',renotify:true});
})()));
self.addEventListener('notificationclick',e=>{e.notification.close();e.waitUntil(clients.openWindow('index.html'))});
