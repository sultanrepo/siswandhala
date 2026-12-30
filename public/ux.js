// Clearer status, first-visit language, quick travel times, alerts and install prompt
(()=>{
const make=(tag,cls,text)=>{const e=document.createElement(tag);if(cls)e.className=cls;if(text)e.textContent=text;return e};
const button=(text,fn,cls)=>{const b=make('button',cls,text);b.type='button';b.onclick=fn;return b};

const go=make('p','go'),fresh=make('p','fresh');
$('#title').after(go);$('#detail').after(fresh);
let shown=null,isOld=false;
function paint(){
  if(!shown||(!data&&!isOld)){go.textContent=fresh.textContent='';return}
  const d=shown,t=d.timer,now=nowSec(),min=Math.max(1,Math.ceil((t.at-now)/60));
  const known=!isOld&&['open','soon','closed'].includes(d.state);
  go.textContent=!known?'':t.at>now&&t.mode==='closes'?T(`Closes in about ${dur(min)}`,`लगभग ${dur(min)} में बंद होगा`)
    :t.at>now&&t.mode==='opens'?T(`Opens in about ${dur(min)}`,`लगभग ${dur(min)} में खुलेगा`)
    :d.state==='closed'?T('Opening time not known yet','खुलने का समय अभी पता नहीं'):'';
  const age=Math.max(0,Math.floor((Date.now()/1000-(isOld?d.now:d.updated||d.now))/60));
  fresh.textContent=age<1?T('Updated just now','अभी अपडेट हुआ'):T(`Updated ${dur(age)} ago`,`${dur(age)} पहले अपडेट हुआ`);
}
const LABEL={'gate reporter':['Confirmed by gatekeeper','गेटमैन से पुष्टि'],admin:['Set by admin','एडमिन द्वारा'],'people at the gate':['Reported by people at the gate','फाटक पर मौजूद लोगों की रिपोर्ट'],'train position':['Estimated from train position','ट्रेन की स्थिति से अनुमान']};

// Alert hours (India time on the server, phone time in the page)
const card=make('section','card'),from=make('input'),to=make('input'),row=make('div','two'),note=make('small');
from.type=to.type='time';from.value=store('afrom')||'';to.value=store('ato')||'';
for(const [name,input] of [[T('From','कब से'),from],[T('To','कब तक'),to]]){const l=make('label','',name);l.append(input);row.append(l)}
note.textContent=T('Leave both empty for alerts all day.','पूरे दिन अलर्ट के लिए दोनों खाली रखें।');
const alerts=$('#alerts');alerts.before(card);card.append(make('h2','',T('Gate alerts','फाटक अलर्ट')),row,note,alerts);
const inHours=()=>{const a=from.value,b=to.value,n=new Date().toTimeString().slice(0,5);return !a||!b||(a<=b?n>=a&&n<=b:n>=a||n<=b)};
const PUSH='../api/push.php';
const send=async body=>{const r=await fetch(PUSH,{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(body)});if(!r.ok)throw 0};
const subscription=async()=>(await navigator.serviceWorker.ready).pushManager.getSubscription();
let pushed=false,pageOnly=false;
const label=()=>alerts.textContent=pushed?T('Alerts on. Tap to turn off.','अलर्ट चालू। बंद करने के लिए दबाएँ।'):pageOnly?T('Alerts on while this page is open','पेज खुला रहने तक अलर्ट चालू'):T('Turn on alerts','अलर्ट चालू करें');
const save=sub=>send({endpoint:sub.endpoint,from:from.value,to:to.value});
alerts.onclick=async()=>{
  alerts.disabled=true;
  try{
    if(await Notification.requestPermission()!=='granted')throw 'denied';
    if(pushed){const s=await subscription();if(s){await send({endpoint:s.endpoint,off:true});await s.unsubscribe()}pushed=pageOnly=false;on=false;label()}
    else try{
      const {key}=await (await fetch(PUSH)).json();
      const bytes=Uint8Array.from(atob(key.replace(/-/g,'+').replace(/_/g,'/')),c=>c.charCodeAt(0));
      const reg=await navigator.serviceWorker.ready;
      const s=await reg.pushManager.getSubscription()||await reg.pushManager.subscribe({userVisibleOnly:true,applicationServerKey:bytes});
      await save(s);pushed=true;pageOnly=false;on=false;label();
    }catch(e){pageOnly=true;label()}
  }catch(e){alerts.textContent=T('Alerts not allowed on this phone','इस फ़ोन पर अलर्ट की अनुमति नहीं')}
  alerts.disabled=false;
};
from.onchange=to.onchange=async()=>{store('afrom',from.value);store('ato',to.value);if(pushed)try{await save(await subscription())}catch(e){note.textContent=T('Could not save. Check your internet.','सेव नहीं हुआ। इंटरनेट जाँचें।')}};
if(window.PushManager&&navigator.serviceWorker)subscription().then(s=>{pushed=!!s;label()}).catch(()=>{});

const original=render;
render=(d,old)=>{
  if(pageOnly)on=inHours();
  original(d,old);shown=d;isOld=!!old;
  if(!old)$('#detail').textContent=T(...(LABEL[d.source]||['Estimated from train times','ट्रेन के समय से अनुमान']));
  paint();
};
setInterval(paint,1000);

$('#msg').before(make('small','',T('A second person must confirm before the status changes.','स्थिति बदलने से पहले दूसरे व्यक्ति की पुष्टि ज़रूरी है।')));

const travel=$('#travel'),chips=make('div','quick');
const mark=()=>[...chips.children].forEach(b=>b.classList.toggle('on',b.dataset.m===travel.value));
for(const m of ['5','10','15']){const b=button(m+' min',()=>{travel.value=m;travel.dispatchEvent(new Event('input'));mark()});b.dataset.m=m;chips.append(b)}
travel.hidden=true;travel.closest('label').after(chips);
if(!['5','10','15'].includes(travel.value)){travel.value='10';store('travel','10')}
mark();

if(!store('lang')){
  const box=make('div','chooser'),inner=make('div','card');
  const pick=code=>{store('lang',code);if(code==='hi')location.reload();else box.remove()};
  inner.append(make('h2','','Choose language / भाषा चुनें'),button('English',()=>pick('en')),button('हिन्दी',()=>pick('hi')));
  box.append(inner);document.body.append(box);
}

let visits=+store('visits')||0;
try{if(!sessionStorage.counted){sessionStorage.counted=1;store('visits',++visits)}}catch(e){}
addEventListener('beforeinstallprompt',e=>{
  if(visits<2||store('noinstall')||$('.invite'))return;
  const box=make('section','card invite'),row=make('div','two');
  row.append(button(T('Add','जोड़ें'),()=>{e.prompt();box.remove()}),button(T('Not now','अभी नहीं'),()=>{store('noinstall','1');box.remove()},'soft'));
  box.append(make('h2','',T('Add to home screen','होम स्क्रीन पर जोड़ें')),row);$('[data-pane=home]').append(box);
});
})();
