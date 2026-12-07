// node lean/jedro-matura-vr-polinomska-analiza.test.mjs
import { preveriPolinomskoAnalizo } from './jedro-matura-vr-polinomska-analiza.mjs';
function testAnaliza(){
 const N=v=>({op:"rat",vrednost:String(v)}),x={op:"var",ime:"x"},O=(op,...args)=>({op,args});
 const add=(a,b)=>O("add",a,b),sub=(a,b)=>O("sub",a,b),mul=(a,b)=>O("mul",a,b),div=(a,b)=>O("div",a,b),pow=(a,b)=>O("pow",a,N(b));
 const mono=(a,n)=>n===0?N(a):mul(N(a),n===1?x:pow(x,n));
 const out={total:0,drzi:0,ne_drzi:0,brez_sodbe:0,errors:[],sklopi:{}};
 function test(name,vrsta,izraz,odgovor,e,extra={},oracle=null){
  const input={vrsta,izraz,odgovor,neznanka:"x",obmocje:"R",...extra};out.total++;out.sklopi[name]=(out.sklopi[name]||0)+1;
  let got;try{got=preveriPolinomskoAnalizo(JSON.stringify(input));}catch(err){out.errors.push({name,error:String(err)});return;}
  if(Object.hasOwn(out,got.diagnostika))out[got.diagnostika]++;
  if(got.diagnostika!==e||!Array.isArray(got.dokazi)||got.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(got,k))||oracle&&!oracle(got))out.errors.push({name,input,e,got});
 }
 // Odvod in primitivno funkcijo sestavimo z neposrednimi celoštevilskimi
 // formulami za monom. Ne uporabimo normalizatorja pod testom.
 for(const a of [-5,-1,0,1,3])for(let n=0;n<=15;n++){
  const f=mono(a,n),d=mono(a*n,Math.max(0,n-1)),F=mono(a+"/"+(n+1),n+1);
  test("monomi","odvod",f,d,"drzi");
  test("monomi","odvod",f,add(d,N(1)),"ne_drzi");
  test("monomi","primitivna",f,add(F,N(-7)),"drzi",{},o=>o.popolnostDruzine==="ni_presojana");
  test("monomi","primitivna",f,add(F,x),"ne_drzi");
  // Eksaktni usmerjeni integral z neodvisnim BigInt orakljem.
  for(const [lo,hi] of [[-2,3],[3,-2],[-1,1],[2,2]]){
   const numerator=BigInt(a)*(BigInt(hi)**BigInt(n+1)-BigInt(lo)**BigInt(n+1)),denominator=BigInt(n+1);
   const answer=N(numerator+"/"+denominator);
   const meji={spodnja:String(lo),zgornja:String(hi)};
   test("doloceni","doloceni",f,answer,"drzi",{meji});
   test("doloceni","doloceni",f,N((numerator+denominator)+"/"+denominator),"ne_drzi",{meji});
  }
 }
 for(const a of [-3,-1,1,2])for(const b of [-2,0,3])for(const c of [-2,1]){
  const u=add(mul(N(a),x),N(b)),v=add(x,N(c));
  // d[(ax+b)^2(x+c)] = 2a(ax+b)(x+c)+(ax+b)^2
  const f=mul(pow(u,2),v),d=add(mul(N(2*a),mul(u,v)),pow(u,2));
  test("produkt","odvod",f,d,"drzi");
  test("produkt","odvod",f,mul(N(2*a),mul(u,v)),"ne_drzi");
  const h=pow(u,4),hd=mul(N(4*a),pow(u,3));
  test("verizno","odvod",h,hd,"drzi");
  test("verizno","odvod",h,mul(N(4),pow(u,3)),a===1?"drzi":"ne_drzi");
 }
 const hand=[
 ["odvod",div(pow(x,3),N(3)),pow(x,2),"drzi"],
 ["odvod",pow(add(x,N("1/2")),2),add(mul(N(2),x),N(1)),"drzi"],
 ["odvod",pow(x,16),mul(N(16),pow(x,15)),"drzi"],
 ["odvod",pow(N(2),0),N(0),"drzi"],
 ["odvod",pow(x,0),N(0),"brez_sodbe"],
 ["odvod",pow(N(0),0),N(0),"brez_sodbe"],
 ["odvod",div(x,x),N(0),"brez_sodbe"],
 ["odvod",mul(N(0),div(N(1),x)),N(0),"brez_sodbe"],
 ["odvod",div(pow(x,2),sub(x,x)),N(0),"brez_sodbe"],
 ["odvod",pow(x,17),mul(N(17),pow(x,16)),"brez_sodbe"],
 ["odvod",pow(x,-1),O("neg",pow(x,-2)),"brez_sodbe"],
 ["odvod",O("sin",x),O("cos",x),"brez_sodbe"],
 ["odvod",O("sqrt",x),div(N(1),mul(N(2),O("sqrt",x))),"brez_sodbe"],
 ["primitivna",pow(x,2),div(pow(x,3),N(3)),"drzi"],
 ["primitivna",pow(x,2),add(div(pow(x,3),N(3)),N("17/5")),"drzi"],
 ["primitivna",pow(x,2),add(div(pow(x,3),N(3)),{op:"var",ime:"C"}),"brez_sodbe"],
 ["primitivna",N(0),N(7),"drzi"],
 ["primitivna",N(0),x,"ne_drzi"],
 ["primitivna",N(0),div(x,x),"brez_sodbe"],
 ["odvod",x,N(1),"drzi"],
 ["odvod",x,{op:"rat",vrednost:"1",izid:"dokazano"},"brez_sodbe"],
 ["odvod",x,{op:"var",ime:"y"},"brez_sodbe"]
 ];
 for(const [vrsta,f,g,e] of hand)test("rocni",vrsta,f,g,e);
 test("meje","doloceni",x,N("3/8"),"drzi",{meji:{spodnja:"1/2",zgornja:"1"}});
 test("meje","doloceni",x,N("-3/8"),"drzi",{meji:{spodnja:"1",zgornja:"1/2"}});
 test("meje","doloceni",x,N("0"),"drzi",{meji:{spodnja:"-1",zgornja:"1"}});
 test("meje","doloceni",x,N("1"),"ne_drzi",{meji:{spodnja:"-1",zgornja:"1"}});
 test("meje","doloceni",div(N(1),x),N(0),"brez_sodbe",{meji:{spodnja:"-1",zgornja:"1"}});
 test("meje","doloceni",x,N(0),"brez_sodbe",{meji:{spodnja:"1/0",zgornja:"1"}});
 test("meje","doloceni",x,x,"brez_sodbe",{meji:{spodnja:"0",zgornja:"1"}});
 test("nepodprto","odvod",x,N(1),"brez_sodbe",{obmocje:"x>0"});
 test("nepodprto","odvod",x,N(1),"brez_sodbe",{holds:true});
 return out;
}
const result=testAnaliza();
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
