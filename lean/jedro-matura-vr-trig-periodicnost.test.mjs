// node lean/jedro-matura-vr-trig-periodicnost.test.mjs
import { preveriPeriodicneResitve } from './jedro-matura-vr-trig-periodicnost.mjs';
function testTrig(){
 const result={total:0,drzi:0,ne_drzi:0,brez_sodbe:0,errors:[],sklopi:{}};
 const v=(zacetek,perioda)=>({zacetek:String(zacetek),perioda:String(perioda)});
 function check(name,input,e,oracle=null){
  result.total++;result.sklopi[name]=(result.sklopi[name]||0)+1;
  let got;try{got=preveriPeriodicneResitve(JSON.stringify(input));}catch(err){result.errors.push({name,error:String(err)});return;}
  if(Object.hasOwn(result,got.diagnostika))result[got.diagnostika]++;
  if(got.diagnostika!==e||!Array.isArray(got.dokazi)||got.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(got,k))||oracle&&!oracle(got))result.errors.push({name,input,e,got});
 }
 // Orakelj iz tabele v stopinjah. Na mreži izbranih celoštevilčnih faz
 // ni drugih rešitev: posebne vrednosti nastopajo le pri navedenih kotih.
 const sinValues={0:"0",30:"1/2",45:"sqrt2/2",60:"sqrt3/2",90:"1",120:"sqrt3/2",135:"sqrt2/2",150:"1/2",180:"0",210:"-1/2",225:"-sqrt2/2",240:"-sqrt3/2",270:"-1",300:"-sqrt3/2",315:"-sqrt2/2",330:"-1/2"};
 const cosValues={0:"1",30:"sqrt3/2",45:"sqrt2/2",60:"1/2",90:"0",120:"-1/2",135:"-sqrt2/2",150:"-sqrt3/2",180:"-1",210:"-sqrt3/2",225:"-sqrt2/2",240:"-1/2",270:"0",300:"1/2",315:"sqrt2/2",330:"sqrt3/2"};
 const tanValues={0:"0",30:"sqrt3/3",45:"1",60:"sqrt3",120:"-sqrt3",135:"-1",150:"-sqrt3/3"};
 const tables={sin:sinValues,cos:cosValues,tan:tanValues},mod=(a,b)=>(a%b+b)%b;
 for(const [funkcija,table] of Object.entries(tables))for(const vrednost of new Set(Object.values(table)))for(const a of [-2,-1,1,2])for(const b of [-30,0,45]){
  const period=funkcija==="tan"?180:360,step=period/Math.abs(a);
  const target=n=>table[mod(a*n+b,period)]===vrednost;
  // Polstopinjska mreža vsebuje vse rešitve za izbrane a in b.
  const phases=[];for(let n=0;n<2*step;n++)if(target(n/2))phases.push(n/2);
  const base=phases.map(s=>v(Number.isInteger(s)?s:2*s+"/2",step));
  const split=phases.flatMap(s=>[v(Number.isInteger(s)?s:2*s+"/2",2*step),v(Number.isInteger(s+step)?s+step:2*(s+step)+"/2",2*step)]);
  const shifted=phases.map(s=>v(Number.isInteger(s-step)?s-step:2*(s-step)+"/2",step));
  const input={funkcija,a:String(a),b:String(b),vrednost,enota:"stopinje",obmocje:"R"};
  const number=s=>{const [n,d="1"]=s.split("/");return Number(n)/Number(d);};
  const belongs=(branches,n)=>branches.some(t=>mod(n-number(t.zacetek),number(t.perioda))===0);
  const witness=(branches,got)=>{
   if(got.diagnostika==="drzi")return got.manjka===null&&got.dodatna===null;
   if(got.manjka===null&&got.dodatna===null)return false;
   return (got.manjka===null||target(number(got.manjka))&&!belongs(branches,number(got.manjka)))&&(got.dodatna===null||!target(number(got.dodatna))&&belongs(branches,number(got.dodatna)));
  };
  for(const [veje,e] of [[base,"drzi"],[split,"drzi"],[shifted,"drzi"],[[...base,base[0]],"drzi"],[base.slice(1),"ne_drzi"],[[...base,v(Number.isInteger(phases[0]+.5)?phases[0]+.5:2*(phases[0]+.5)+"/2",step)],"ne_drzi"],[base.map(t=>({...t,perioda:String(2*step)})),"ne_drzi"]]){
   check("posebni koti",{...input,veje},e,o=>witness(veje,o));
  }
 }
 const input={funkcija:"sin",a:"1",b:"0",vrednost:"0",enota:"pi",obmocje:"R"};
 check("pi",{...input,veje:[v(0,1)]},"drzi");
 check("pi",{...input,veje:[v(0,2),v(1,2)]},"drzi");
 check("pi",{...input,veje:[v(0,2)]},"ne_drzi");
 check("pi",{...input,veje:[v(0,"1/2")]},"ne_drzi");
 check("pi",{...input,funkcija:"cos",vrednost:"2/4",veje:[v("1/3",2),v("-1/3",2)]},"drzi");
 check("pi",{...input,funkcija:"cos",vrednost:"1/2",veje:[v("1/3",2)]},"ne_drzi");
 check("pi",{...input,funkcija:"tan",a:"-2",b:"1/3",vrednost:"sqrt3",veje:[v(0,"1/2")]},"drzi");
 check("pi",{...input,funkcija:"sin",a:"1/2",b:"1/6",vrednost:"1/2",veje:[v(0,4),v("4/3",4)]},"drzi");
 check("pi",{...input,funkcija:"tan",vrednost:"0",veje:[v("1/2",1)]},"ne_drzi");
 check("prazna",{...input,vrednost:"2",veje:[]},"drzi");
 check("prazna",{...input,funkcija:"cos",vrednost:"-5/4",veje:[v(0,1)]},"ne_drzi");
 for(const bad of [{a:"0"},{funkcija:"cot"},{vrednost:"1/3"},{vrednost:"0.5"},{enota:"rad"},{obmocje:"[0,2pi]"},{veje:[v(0,0)]},{veje:[v(0,-1)]},{veje:[v("1/0",1)]},{veje:Array(17).fill(v(0,1))},{veje:[v(0,"1/1000000")]},{veje:[v(0,999983)]},{veje:[{...v(0,1),holds:true}]}])
  check("nepodprto",{...input,veje:[v(0,1)],...bad},"brez_sodbe");
 return result;
}
const result=testTrig();
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
