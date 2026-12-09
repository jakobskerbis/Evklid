// node lean/jedro-matura-vr-trig-intervali.test.mjs
import { preveriTrigInterval } from './jedro-matura-vr-trig-periodicnost.mjs';
function testTrigInterval(){
 const out={total:0,drzi:0,ne_drzi:0,brez_sodbe:0,errors:[],sklopi:{}};
 const interval=(levo,desno,zaprtoLevo=true,zaprtoDesno=true)=>({levo:String(levo),desno:String(desno),zaprtoLevo,zaprtoDesno});
 const base={funkcija:"sin",a:"1",b:"0",vrednost:"0",enota:"stopinje",obmocje:interval(0,360),resitve:["0","180","360"]};
 function check(name,input,e,oracle=null){
  out.total++;out.sklopi[name]=(out.sklopi[name]||0)+1;
  let got;try{got=preveriTrigInterval(JSON.stringify(input));}catch(err){out.errors.push({name,error:String(err)});return;}
  if(Object.hasOwn(out,got.diagnostika))out[got.diagnostika]++;
  if(got.diagnostika!==e||!Array.isArray(got.dokazi)||got.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(got,k))||oracle&&!oracle(got))out.errors.push({name,input,e,got});
 }
 // Orakelj iz posebnih kotov v stopinjah. Za a=±1,±2 in cele b
 // vsaka rešitev leži na polstopinjski mreži; enumeracija je popolna.
 const tables={
 sin:{0:"0",30:"1/2",45:"sqrt2/2",60:"sqrt3/2",90:"1",120:"sqrt3/2",135:"sqrt2/2",150:"1/2",180:"0",210:"-1/2",225:"-sqrt2/2",240:"-sqrt3/2",270:"-1",300:"-sqrt3/2",315:"-sqrt2/2",330:"-1/2"},
 cos:{0:"1",30:"sqrt3/2",45:"sqrt2/2",60:"1/2",90:"0",120:"-1/2",135:"-sqrt2/2",150:"-sqrt3/2",180:"-1",210:"-sqrt3/2",225:"-sqrt2/2",240:"-1/2",270:"0",300:"1/2",315:"sqrt2/2",330:"sqrt3/2"},
 tan:{0:"0",30:"sqrt3/3",45:"1",60:"sqrt3",120:"-sqrt3",135:"-1",150:"-sqrt3/3"}
 };
 const mod=(a,b)=>(a%b+b)%b,rat=n=>n%2===0?String(n/2):n+"/2";
 const num=s=>{const [n,d="1"]=s.split("/");return Number(n)/Number(d);};
 for(const [funkcija,table] of Object.entries(tables))for(const vrednost of new Set(Object.values(table)))for(const a of [-2,-1,1,2])for(const b of [-30,0,45]){
  const period=funkcija==="tan"?180:360;
  for(const [lo,hi] of [[-360,0],[-45,45],[0,360],[15,15]])for(const lc of [false,true])for(const rc of [false,true]){
   const domain=n=>(n>lo||n===lo&&lc)&&(n<hi||n===hi&&rc);
   const target=n=>domain(n)&&table[mod(a*n+b,period)]===vrednost;
   const want=[];
   for(let n=2*lo;n<=2*hi;n++)if(target(n/2))want.push(rat(n));
   const input={funkcija,a:String(a),b:String(b),vrednost,enota:"stopinje",obmocje:interval(lo,hi,lc,rc)};
   const options=[want,[...want].reverse(),[...want,...want.slice(0,1)],want.slice(1),[...want,String(hi+1)],[...want,rat(2*lo-1)]];
   for(const resitve of options){
    const unique=[...new Set(resitve.map(num))],expected=want.map(num),missing=expected.filter(v=>!unique.includes(v)),extra=unique.filter(v=>!expected.includes(v)),outside=extra.filter(v=>!domain(v));
    const same=(xs,ys)=>Array.isArray(xs)&&xs.length===ys.length&&xs.every(x=>ys.includes(num(x)));
    check("mreza",{...input,resitve},missing.length||extra.length?"ne_drzi":"drzi",o=>same(o.manjka,missing)&&same(o.dodatne,extra)&&same(o.zunajObmocja,outside)&&o.steviloResitev===want.length);
   }
  }
 }
 const pi={...base,enota:"pi",obmocje:interval(0,2,true,false),resitve:["0","1"]};
 check("pi",pi,"drzi");
 check("pi",{...pi,resitve:["0","1","2"]},"ne_drzi",o=>o.zunajObmocja[0]==="2");
 check("pi",{...pi,obmocje:interval(-2,0,false,true),resitve:["-1","0"]},"drzi");
 check("pi",{...pi,funkcija:"cos",vrednost:"1/2",obmocje:interval("-1/3","1/3"),resitve:["-1/3","1/3"]},"drzi");
 check("pi",{...pi,funkcija:"cos",vrednost:"1/2",obmocje:interval("-1/3","1/3",false,false),resitve:[]},"drzi");
 check("pi",{...pi,funkcija:"cos",vrednost:"1/2",obmocje:interval("-1/3","1/3",false,true),resitve:["1/3","2/6"]},"drzi");
 check("pi",{...pi,funkcija:"tan",a:"-2",b:"1/3",vrednost:"sqrt3",obmocje:interval(-1,1),resitve:["-1","-1/2","0","1/2","1"]},"drzi");
 check("pi",{...pi,a:"1/2",b:"1/6",vrednost:"1/2",obmocje:interval(0,4,true,false),resitve:["0","4/3"]},"drzi");
 check("pi",{...pi,funkcija:"tan",vrednost:"0",obmocje:interval(0,1),resitve:["0","1","1/2"]},"ne_drzi",o=>o.dodatne[0]==="1/2"&&!o.zunajObmocja.length);
 check("pi",{...pi,vrednost:"2",resitve:[]},"drzi");
 check("pi",{...pi,vrednost:"2",resitve:["0"]},"ne_drzi");
 check("pi",{...pi,obmocje:interval("99999999999","100000000000"),resitve:["99999999999","100000000000"]},"drzi");
 check("pi",{...pi,obmocje:interval("99999999999/100000000000","100000000001/100000000000"),resitve:["1"]},"drzi");
 for(const bad of [{a:"0"},{funkcija:"cot"},{vrednost:"1/3"},{enota:"rad"},{obmocje:"R"},{obmocje:interval(2,1)},{obmocje:interval(0,100000)},{resitve:["1/0"]},{resitve:Array(257).fill("0")},{obmocje:{...interval(0,1),zaprtoLevo:1}},{holds:true}])
  check("nepodprto",{...pi,...bad},"brez_sodbe");
 return out;
}
const result=testTrigInterval();
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
