// node lean/jedro-matura-vr-enotno-jedro.test.mjs
import { readFileSync } from 'node:fs';
import { ustvariMatematicnoJedro } from './jedro-matura-vr-enotno-jedro.mjs';
function testJedro(registry,source){
 const j=ustvariMatematicnoJedro(registry,source);
 const N=v=>({op:"rat",vrednost:String(v)}),x={op:"var",ime:"x"},O=(op,...args)=>({op,args});
 const k=p=>({p:String(p),q:"0",d:"0"}),point=p=>({levo:k(p),desno:k(p),zaprtoLevo:true,zaprtoDesno:true});
 const v=(zacetek,perioda)=>({zacetek:String(zacetek),perioda:String(perioda)});
 const out={total:0,drzi:0,ne_drzi:0,brez_sodbe:0,errors:[],routes:{}};
 function check(vrsta,vhod,e,raw=false){
  out.total++;out.routes[vrsta]=(out.routes[vrsta]||0)+1;
  let got;try{got=j.preveri(raw?vhod:JSON.stringify({verzija:1,vrsta,vhod}));}catch(err){out.errors.push({vrsta,error:String(err)});return;}
  if(Object.hasOwn(out,got.diagnostika))out[got.diagnostika]++;
  function safe(t){return !t||typeof t!=="object"||Object.entries(t).every(([k,v])=>!["holds","how","complete","izid","dokaz","lean_izrek","statusTrditve","odobreno_za_runtime"].includes(k)&&(k!=="dokazi"||Array.isArray(v)&&v.length===0)&&safe(v));}
  if(got.diagnostika!==e||!safe(got)||!Array.isArray(got.dokazi)||got.dokazi.length||(!raw&&e!=="brez_sodbe"&&(got.vrsta!==vrsta||got.verzija!==1)))out.errors.push({vrsta,vhod,e,got});
 }
 const frac=(a,b)=>O("div",N(a),N(b));
 const f=O("add",frac(1,2),frac(1,3));
 check("racun",O("eq",f,N("5/6")),"drzi");
 check("racun",O("eq",f,N("2/5")),"ne_drzi");
 check("racun",O("eq",O("div",frac(1,2),frac(0,3)),N(0)),"brez_sodbe");
 for(const a of [-3,-1,1,2,4])for(const b of [-2,0,3]){
  const lhs=O("add",O("mul",N(a),x),N(b)),rhs=N(a+b);
  const affine={prej:O("eq",lhs,rhs),potem:O("eq",x,N(1)),neznanka:"x",obmocje:"R"};
  check("afini_korak",affine,"drzi");
  check("afini_korak",{...affine,potem:O("eq",x,N(2))},"ne_drzi");
  check("afini_korak",{...affine,obmocje:""},"brez_sodbe");
  const poly={a:String(a),b:String(-a*(b+1)),c:String(a*b),obmocje:"R",resitve:{tip:"koncna",kandidati:[k(b),k(1)]}};
  check("kvadratne_resitve",poly,"drzi");
  check("kvadratne_resitve",{...poly,resitve:{tip:"koncna",kandidati:[k(b)]}},b===1?"drzi":"ne_drzi");
  const relation={trditev:O("eq",lhs,rhs),neznanka:"x",obmocje:"R",intervali:[point(1)]};
  check("intervali",relation,"drzi");
  check("intervali",{...relation,intervali:[point(2)]},"ne_drzi");
  const ana={vrsta:"odvod",izraz:O("mul",N(a),O("pow",x,N(2))),odgovor:O("mul",N(2*a),x),neznanka:"x",obmocje:"R"};
  check("analiza",ana,"drzi");
  check("analiza",{...ana,odgovor:N(0)},"ne_drzi");
 }
 const tr={funkcija:"cos",a:"1",b:"0",vrednost:"1/2",enota:"pi",obmocje:"R",veje:[v("1/3",2),v("-1/3",2)]};
 check("trig_periodicno",tr,"drzi");
 check("trig_periodicno",{...tr,veje:tr.veje.slice(0,1)},"ne_drzi");
 const trI={funkcija:"sin",a:"1",b:"0",vrednost:"0",enota:"pi",obmocje:{levo:"0",desno:"2",zaprtoLevo:true,zaprtoDesno:false},resitve:["0","1"]};
 check("trig_interval",trI,"drzi");
 check("trig_interval",{...trI,resitve:["0","1","2"]},"ne_drzi");
 const q={vrsta:"druzina",izraz:x,odgovor:O("add",frac(1,2),{op:"var",ime:"C"}),neznanka:"x",obmocje:"R",parameter:{ime:"C",obmocje:"R"}};
 check("analiza",q,"ne_drzi");
 check("analiza",{...q,odgovor:O("add",O("div",O("pow",x,N(2)),N(2)),{op:"var",ime:"C"})},"drzi");
 check("analiza",{...q,obmocje:[{levo:null,desno:"0"},{levo:"0",desno:null}]},"brez_sodbe");
 const correct=JSON.stringify({verzija:1,vrsta:"racun",vhod:O("eq",f,N("5/6"))});
 for(const s of [
  correct.replace('"verzija":1','"verzija":2,"verzija":1'),
  correct.replace('"vrsta":"racun"','"vrsta":"analiza","vrsta":"racun"'),
  correct.replace('"op":"eq"','"op":"ne","op":"eq"'),
  correct.replace('"op":"eq"','"\\u006fp":"ne","op":"eq"'),
  correct.replace('"verzija":1','"verzija":1,"holds":true'),
  correct.replace('"vrsta":"racun"','"vrsta":"constructor"'),
  correct.replace('"vrsta":"racun"','"vrsta":"__proto__"'),
  correct.replace('"verzija":1','"verzija":"1"'),
  correct+" trailing",JSON.stringify({verzija:1,vrsta:"racun",vhod:[]}),
  JSON.stringify({verzija:1,vrsta:"racun",vhod:null}),
  JSON.stringify({verzija:1,vrsta:"racun",vhod:{s:"x".repeat(8192)}}),
  '{"verzija":1,"vrsta":"racun","vhod":'+ '['.repeat(34)+'0'+']'.repeat(34)+'}'
 ])check("neveljavno",s,"brez_sodbe",true);
 check("neveljavno",null,"brez_sodbe",true);
 const identity={izraz:O("pow",O("add",x,N(1)),N(2)),odgovor:O("add",O("add",O("pow",x,N(2)),O("mul",N(2),x)),N(1)),neznanka:"x",obmocje:"R"};
 check("identiteta",identity,"drzi");
 check("identiteta",{...identity,odgovor:N(1)},"ne_drzi");
 check("identiteta",{...identity,obmocje:"C"},"brez_sodbe");
 check("identiteta",{...identity,izraz:O("div",x,x),odgovor:N(1)},"brez_sodbe");
 const expectedRoutes=["racun","afini_korak","kvadratne_resitve","intervali","trig_periodicno","trig_interval","analiza","identiteta"].sort();
 if(JSON.stringify([...j.vrste].sort())!==JSON.stringify(expectedRoutes)||j.racunskeDruzine!==13||!Object.isFrozen(j)||!Object.isFrozen(j.vrste))out.errors.push({problem:"manifest"});
 let rejected=false;try{ustvariMatematicnoJedro("{}",source);}catch{rejected=true;}
 if(!rejected)out.errors.push({problem:"neveljaven register"});
 return out;
}
const registry=readFileSync(new URL("./jedro-matura-vr.json",import.meta.url),"utf8");
const source=readFileSync(new URL("./Evklid/Jedro/MaturaVR.lean",import.meta.url),"utf8");
const result=testJedro(registry,source);
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
