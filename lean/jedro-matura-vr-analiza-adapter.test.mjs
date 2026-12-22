// node lean/jedro-matura-vr-analiza-adapter.test.mjs
import { preveriAnalizo } from './jedro-matura-vr-analiza-adapter.mjs';
function testAdapter(){
 const N=v=>({op:"rat",vrednost:String(v)}),x={op:"var",ime:"x"},K={op:"var",ime:"C"},O=(op,...args)=>({op,args});
 const add=(a,b)=>O("add",a,b),sub=(a,b)=>O("sub",a,b),mul=(a,b)=>O("mul",a,b),div=(a,b)=>O("div",a,b),pow=(a,b)=>O("pow",a,N(b));
 const sin=a=>O("sin",a),cos=a=>O("cos",a),exp=a=>O("exp",a),ln=a=>O("ln",a),abs=a=>O("abs",a);
 const range=(levo,desno)=>({levo,desno}),parameter={ime:"C",obmocje:"R"};
 const out={total:0,drzi:0,ne_drzi:0,brez_sodbe:0,errors:[],sklopi:{}};
 function test(name,vrsta,izraz,odgovor,e,extra={},check=null){
  const input={vrsta,izraz,odgovor,neznanka:"x",obmocje:"R",...(vrsta==="druzina"?{parameter}:{}),...extra};
  out.total++;out.sklopi[name]=(out.sklopi[name]||0)+1;
  let got;try{got=preveriAnalizo(JSON.stringify(input));}catch(err){out.errors.push({name,error:String(err)});return;}
  if(Object.hasOwn(out,got.diagnostika))out[got.diagnostika]++;
  if(got.diagnostika!==e||!Array.isArray(got.dokazi)||got.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(got,k))||
   got.diagnostika!=="brez_sodbe"&&(!Array.isArray(got.motorji)||!got.motorji.length)||
   check&&!check(got))out.errors.push({name,input,e,got});
 }
 const full=g=>g.primitivnaPravilna===true&&g.popolnostDruzine==="vse",missing=g=>g.primitivnaPravilna===true&&g.razlog==="manjka_poljubna_konstanta",wrong=g=>g.primitivnaPravilna===false&&g.razlog==="napacna_primitivna";
 function examples(name,f,F,obmocje){
  const extra={obmocje};
  for(const candidate of [add(F,K),add(K,F),sub(F,K),sub(K,O("neg",F))])
   test(name,"druzina",f,candidate,"drzi",extra,full);
  test(name,"druzina",f,F,"ne_drzi",extra,missing);
  test(name,"druzina",f,add(F,N(7)),"ne_drzi",extra,missing);
  test(name,"druzina",f,add(add(F,x),K),"ne_drzi",extra,wrong);
  test(name,"primitivna",f,F,"drzi",extra,g=>g.popolnostDruzine==="ni_presojana");
  test(name,"druzina",f,mul(F,K),"brez_sodbe",extra);
 }
 for(const a of [-3,-1,1,2,"1/2"])for(const n of [1,2,3,4]){
  const f=mul(N(a),pow(x,n)),F=div(mul(N(a),pow(x,n+1)),N(n+1));
  examples("polinomi",f,F,"R");
  examples("omejeni polinomi",f,F,range("-2","3"));
 }
 for(const a of [-2,-1,1,2]){
  const u=mul(N(a),x);
  examples("eksponent",exp(u),div(exp(u),N(a)),"R");
  examples("sinus",sin(u),O("neg",div(cos(u),N(a))),"R");
  examples("kosinus",cos(u),div(sin(u),N(a)),"R");
 }
 for(const h of [-2,0,2]){
  const u=sub(x,N(h)),f=div(N(1),u),F=ln(abs(u));
  examples("logaritemske primitive",f,F,range(null,String(h)));
  examples("logaritemske primitive",f,F,range(String(h),null));
  test("domena","druzina",f,add(F,K),"brez_sodbe");
  test("domena","druzina",f,add(ln(u),K),"brez_sodbe",{obmocje:range(null,String(h))});
  test("domena","druzina",f,add(F,K),"brez_sodbe",{obmocje:range(String(h-1),String(h+1))});
 }
 test("nicelni integrand","druzina",N(0),K,"drzi",{},full);
 test("nicelni integrand","druzina",N(0),N(0),"ne_drzi",{},missing);
 test("nicelni integrand","druzina",N(0),sub(K,N(7)),"drzi",{},full);
 test("nepodprto","druzina",N(0),pow(K,2),"brez_sodbe");
 test("nepodprto","druzina",N(0),add(K,K),"brez_sodbe");
 test("nepodprto","druzina",N(0),sub(K,K),"brez_sodbe");
 test("nepodprto","druzina",N(0),add(N(0),K),"brez_sodbe",{parameter:{ime:"C",obmocje:"Z"}});
 test("nepodprto","druzina",N(0),add(N(0),K),"brez_sodbe",{parameter:{ime:"x",obmocje:"R"}});
 test("nepodprto","druzina",K,K,"brez_sodbe");
 test("nepodprto","druzina",N(0),K,"brez_sodbe",{obmocje:range("1","1")});
 test("nepodprto","druzina",N(0),K,"brez_sodbe",{obmocje:range("2","1")});
 test("nepodprto","druzina",N(0),K,"brez_sodbe",{obmocje:[range(null,"0"),range("0",null)]});
 test("nepodprto","druzina",N(0),{...K,holds:true},"brez_sodbe");
 test("nepodprto","druzina",N(0),K,"brez_sodbe",{holds:true});
 test("nepodprto","druzina",N(0),K,"brez_sodbe",{parameter:{ime:"C",obmocje:"R",complete:true}});
 test("nepodprto","druzina",N(0),add(div(x,x),K),"brez_sodbe");
 test("odvod","odvod",pow(x,2),mul(N(2),x),"drzi");
 test("odvod","odvod",pow(x,2),N(0),"ne_drzi",{obmocje:range("0","1")});
 test("odvod","odvod",exp(x),exp(x),"drzi",{obmocje:range("-1","1")});
 test("odvod","odvod",ln(x),div(N(1),x),"drzi",{obmocje:range("0",null)});
 test("odvod","odvod",ln(x),div(N(1),x),"brez_sodbe");
 test("doloceni","doloceni",x,N("3/2"),"drzi",{meji:{spodnja:"1",zgornja:"2"}});
 test("doloceni","doloceni",x,N("3/2"),"ne_drzi",{meji:{spodnja:"2",zgornja:"1"}});
 test("doloceni","doloceni",x,N("3/2"),"brez_sodbe",{obmocje:range("0","3"),meji:{spodnja:"1",zgornja:"2"}});
 return out;
}
const result=testAdapter();
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
