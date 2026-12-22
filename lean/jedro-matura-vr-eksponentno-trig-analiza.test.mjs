// node lean/jedro-matura-vr-eksponentno-trig-analiza.test.mjs
import { preveriEksponentnoTrigAnalizo } from './jedro-matura-vr-eksponentno-trig-analiza.mjs';
function testAnaliza(){
 const N=v=>({op:"rat",vrednost:String(v)}),x={op:"var",ime:"x"},O=(op,...args)=>({op,args});
 const add=(a,b)=>O("add",a,b),sub=(a,b)=>O("sub",a,b),mul=(a,b)=>O("mul",a,b),div=(a,b)=>O("div",a,b),pow=(a,b)=>O("pow",a,N(b)),neg=a=>O("neg",a);
 const sin=a=>O("sin",a),cos=a=>O("cos",a),exp=a=>O("exp",a);
 const freq=a=>mul(N(a),x),S=a=>sin(freq(a)),C=a=>cos(freq(a)),E=a=>exp(freq(a));
 const out={total:0,drzi:0,ne_drzi:0,brez_sodbe:0,errors:[],sklopi:{}};
 function test(name,vrsta,izraz,odgovor,e,extra={}){
  const input={vrsta,izraz,odgovor,neznanka:"x",obmocje:"R",...extra};out.total++;out.sklopi[name]=(out.sklopi[name]||0)+1;
  let got;try{got=preveriEksponentnoTrigAnalizo(JSON.stringify(input));}catch(err){out.errors.push({name,error:String(err)});return;}
  if(Object.hasOwn(out,got.diagnostika))out[got.diagnostika]++;
  if(got.diagnostika!==e||!Array.isArray(got.dokazi)||got.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(got,k))||
   vrsta==="primitivna"&&got.diagnostika!=="brez_sodbe"&&got.popolnostDruzine!=="ni_presojana")out.errors.push({name,input,e,got});
 }
 function d(name,f,g){test(name,"odvod",f,g,"drzi");test(name,"odvod",f,add(g,N(1)),"ne_drzi");}
 function p(name,f,g){test(name,"primitivna",f,add(g,N(7)),"drzi");test(name,"primitivna",f,add(g,x),"ne_drzi");}
 // Expected expressions constructed by textbook differentiation and integration
 // formulas, not by the complex basis implementation.
 for(const a of [-4,-2,-1,1,2,3,"1/2","-2/3"]){
  const v=N(a),s=S(a),c=C(a),e=E(a);
  d("osnovni",s,mul(v,c));d("osnovni",c,neg(mul(v,s)));d("osnovni",e,mul(v,e));
  p("osnovni",s,neg(div(c,v)));p("osnovni",c,div(s,v));p("osnovni",e,div(e,v));
  for(let n=1;n<=4;n++){
   const u=n===1?x:pow(x,n),du=n===1?N(1):mul(N(n),pow(x,n-1));
   d("polinom krat funkcija",mul(u,e),add(mul(du,e),mul(mul(u,v),e)));
   d("polinom krat funkcija",mul(u,s),add(mul(du,s),mul(mul(u,v),c)));
   d("polinom krat funkcija",mul(u,c),sub(mul(du,c),mul(mul(u,v),s)));
  }
  p("integracija po delih",mul(x,e),sub(div(mul(x,e),v),div(e,pow(v,2))));
  p("integracija po delih",mul(x,s),add(neg(div(mul(x,c),v)),div(s,pow(v,2))));
  p("integracija po delih",mul(x,c),add(div(mul(x,s),v),div(c,pow(v,2))));
  d("identitete",add(pow(s,2),pow(c,2)),N(0));
 }
 for(const a of [-3,-1,0,1,2])for(const b of [-2,-1,0,1,3]){
  const e=E(a),s=S(b),c=C(b),A=N(a),B=N(b);
  d("mesani produkti",mul(e,s),mul(e,add(mul(A,s),mul(B,c))));
  d("mesani produkti",mul(e,c),mul(e,sub(mul(A,c),mul(B,s))));
  d("identitete",sub(mul(E(a),E(b)),E(a+b)),N(0));
  d("identitete",sub(S(a+b),add(mul(S(a),C(b)),mul(C(a),S(b)))),N(0));
  d("identitete",sub(C(a+b),sub(mul(C(a),C(b)),mul(S(a),S(b)))),N(0));
  if(a||b){
   const den=N(a*a+b*b);
   p("mesane primitive",mul(e,c),div(mul(e,add(mul(A,c),mul(B,s))),den));
   p("mesane primitive",mul(e,s),div(mul(e,sub(mul(A,s),mul(B,c))),den));
  }
 }
 d("rocni",sin(x),cos(x));
 d("rocni",pow(sin(x),3),mul(N(3),mul(pow(sin(x),2),cos(x))));
 d("rocni",div(exp(x),add(pow(sin(x),2),pow(cos(x),2))),exp(x));
 d("rocni",sub(sin(neg(x)),neg(sin(x))),N(0));
 d("rocni",sub(cos(neg(x)),cos(x)),N(0));
 p("rocni",mul(sin(x),cos(x)),div(pow(sin(x),2),N(2)));
 d("rocni",O("exp",sub(x,x)),N(0));
 d("rocni",O("sin",N(0)),N(0));
 d("rocni",O("cos",N(0)),N(0));
 for(const f of [div(x,x),div(N(1),sin(x)),mul(N(0),div(N(1),x)),pow(x,0),pow(N(0),0),pow(x,-1),sin(add(x,N(1))),exp(pow(x,2)),O("log",N(2),x),O("ln",x),O("tan",x),O("sqrt",x),{op:"var",ime:"y"},pow(x,17),sin({op:"var",ime:"x",holds:true})])
  test("nepodprto","odvod",f,N(0),"brez_sodbe");
 test("nepodprto","primitivna",exp(x),add(exp(x),{op:"var",ime:"C"}),"brez_sodbe");
 test("nepodprto","odvod",x,N(1),"brez_sodbe",{obmocje:"x>0"});
 test("nepodprto","odvod",x,N(1),"brez_sodbe",{holds:true});
 return out;
}
const result=testAnaliza();
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
