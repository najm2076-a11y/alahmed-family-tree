(function(){
const URL_API='https://vqruuclzeztweqdryuyl.supabase.co';
const PUBLIC_KEY='ADD_PUBLISHABLE_KEY';
const load=()=>new Promise((ok,no)=>{
 if(window.supabase){ok();return}
 const s=document.createElement('script');
 s.src='https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2';
 s.onload=ok;s.onerror=no;document.head.appendChild(s);
});
function start(){
 const h=document.querySelector('header');if(!h)return;
 const b=document.createElement('button');b.textContent='⚙ إدارة الموقع';h.appendChild(b);
 b.onclick=()=>{alert('لوحة إدارة الموقع قيد الإعداد.');};
 load().then(()=>{window.familyAdminClient=window.supabase.createClient(URL_API,PUBLIC_KEY)}).catch(()=>{b.title='تعذر تحميل خدمة الإدارة'});
}
if(document.readyState==='loading')document.addEventListener('DOMContentLoaded',start);else start();
})();