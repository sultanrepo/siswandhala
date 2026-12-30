const store=(k,v)=>{try{if(v===undefined)return localStorage[k];localStorage[k]=v}catch(e){}};
if('serviceWorker' in navigator)navigator.serviceWorker.register('sw.js').catch(()=>{});
if(lang==='hi'){
  document.documentElement.lang='hi';
  Object.assign(WAY,{E:'छपरा की ओर से',W:'छपरा की ओर',ANY:'दिशा पक्की नहीं'});
  $('[data-r=open]').textContent='खुला है';$('[data-r=closed]').textContent='बंद है';$('#alerts').textContent='अलर्ट चालू करें';$('#whenopen').textContent='खुलने पर बताएँ';
}
$('#lang').textContent=lang==='hi'?'English':'हिन्दी';
$('#lang').onclick=()=>{store('lang',lang==='hi'?'en':'hi');location.reload()};
document.querySelectorAll('[data-t]').forEach(el=>{if(lang==='hi')el.textContent=el.dataset.t});
$('#travel').value=store('travel')||10;$('#remind').value=store('remind')||'';
$('#travel').oninput=()=>{store('travel',$('#travel').value);if(data)extras(data)};
$('#remind').onchange=async()=>{store('remind',$('#remind').value);try{await Notification.requestPermission()}catch(e){}};
const nowSec=()=>Math.floor(Date.now()/1000)+offset;
function summary(d){
  return `Siswan Dhala: ${$('#title').textContent}`+(d.timer.at?` (${d.timer.mode==='opens'?T('opens about','लगभग खुलेगा'):T('next change about','अगला बदलाव लगभग')} ${clock(d.timer.at)})`:'');
}
function extras(d){
  store('last',JSON.stringify({title:$('#title').textContent,at:d.now}));
  const now=nowSec(),arrive=now+(+$('#travel').value||0)*60;
  const hit=d.windows.find(w=>arrive>=w[0]&&arrive<=w[1]);
  const unsure=d.state==='unknown'||d.state==='unsure'||!!d.timer.where||(d.state==='closed'&&!d.windows.some(w=>w[0]<=now&&w[1]>=now));
  $('#leave').textContent=unsure?T('Cannot predict right now','अभी अनुमान नहीं लग सकता'):hit?T(`Likely closed when you reach. It should open at ${clock(hit[1])}.`,`पहुँचने पर बंद हो सकता है। ${clock(hit[1])} पर खुलने का अनुमान।`):T('Likely open when you reach.','पहुँचने पर खुला रहने का अनुमान।');
  const cur=d.windows.find(w=>w[0]<=now&&w[1]>=now),from=cur?cur[1]:now,next=d.windows.find(w=>w[0]>from);
  $('#window').textContent=unsure?'':T('Next open time: ','अगला खुला समय: ')+(cur?clock(from):T('now','अभी'))+(next?` – ${clock(next[0])}`:'');
  $('#trust').textContent=d.confirmed?T(`Reported by ${d.confirmed} people, ${d.age} min ago`,`${d.confirmed} लोगों ने बताया, ${d.age} मिनट पहले`):d.source==='admin'?T('Set by admin','एडमिन द्वारा'):T('Estimate only','सिर्फ़ अनुमान');
  $('#altbox').hidden=!(d.state==='closed'&&d.alt);$('#alt').textContent=d.alt;
  $('#sosbox').hidden=!d.emergency.trim();
  $('#sos').replaceChildren(...d.emergency.split('\n').filter(Boolean).map(l=>{const[n,num='',side='']=l.split('|'),a=document.createElement('a');a.className='row';a.textContent=`${n} ${num} ${side}`;a.href='tel:'+num.replace(/[^\d+]/g,'');return a}));
}
$('#share').onclick=()=>data&&window.open('https://wa.me/?text='+encodeURIComponent(summary(data)+' '+location.href),'_blank');
document.querySelectorAll('[data-f]').forEach(b=>b.onclick=async()=>{
  if(!data)return;
  try{const r=await fetch(API,{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({feedback:b.dataset.f,shown:data.state})});
  $('#fmsg').textContent=r.ok?T('Thank you','धन्यवाद'):T('Please try later','बाद में कोशिश करें')}catch(e){$('#fmsg').textContent=T('No internet','इंटरनेट नहीं है')}});
let installer;
addEventListener('beforeinstallprompt',e=>{e.preventDefault();installer=e;$('#install').hidden=false});
$('#install').onclick=()=>installer&&installer.prompt();
let reminded='';
setInterval(()=>{const t=new Date().toTimeString().slice(0,5),day=new Date().toDateString();
  if(data&&t===$('#remind').value&&reminded!==day&&window.Notification&&Notification.permission==='granted'){reminded=day;notify('Siswan Dhala',summary(data))}},15000);
fetch(API+'?stats=1').then(r=>r.json()).then(h=>{
  if(!h.length)return;$('#busybox').hidden=false;
  $('#busy').replaceChildren(...h.map(x=>{const i=document.createElement('i');i.style.height=Math.max(3,x.pct)+'%';i.title=`${x.hour}:00, ${x.pct}%`;return i}));
}).catch(()=>{});
