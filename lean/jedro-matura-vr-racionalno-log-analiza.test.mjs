// node lean/jedro-matura-vr-racionalno-log-analiza.test.mjs
import { preveriRacionalnoLogAnalizo } from './jedro-matura-vr-racionalno-log-analiza.mjs';
function testAnaliza(){
 const N=v=>({op:"rat",vrednost:String(v)}),x={op:"var",ime:"x"},O=(op,...args)=>({op,args});
 const add=(a,b)=>O("add",a,b),sub=(a,b)=>O("sub",a,b),mul=(a,b)=>O("mul",a,b),div=(a,b)=>O("div",a,b),pow=(a,b)=>O("pow",a,N(b)),ln=a=>O("ln",a),abs=a=>O("abs",a),neg=a=>O("neg",a);
 const range=(levo,desno)=>({levo:levo===null?null:String(levo),desno:desno===null?null:String(desno)});
 const all=range(null,null),out={total:0,drzi:0,ne_drzi:0,brez_sodbe:0,errors:[],sklopi:{}};
 function test(name,vrsta,izraz,odgovor,obmocje,e,extra={}){
  const input={vrsta,izraz,odgovor,neznanka:"x",obmocje,...extra};out.total++;out.sklopi[name]=(out.sklopi[name]||0)+1;
  let got;try{got=preveriRacionalnoLogAnalizo(JSON.stringify(input));}catch(err){out.errors.push({name,error:String(err)});return;}
  if(Object.hasOwn(out,got.diagnostika))out[got.diagnostika]++;
  if(got.diagnostika!==e||!Array.isArray(got.dokazi)||got.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(got,k))||
    got.diagnostika!=="brez_sodbe"&&(JSON.stringify(got.obmocje)!==JSON.stringify(obmocje)||vrsta==="primitivna"&&got.popolnostDruzine!=="ni_presojana"))out.errors.push({name,input,e,got});
 }
 // Orakelj iz pravil za (x-h)^n in ln|x-h|; različna odprta območja.
 for(const h of [-3,-1,0,1,3])for(const a of [-3,-1,1,2,"1/2"]){
  const u=sub(x,N(h)),A=N(a);
  for(const domain of [range(null,h),range(h,null),range(h-2,h),range(h,h+2)]){
   for(const n of [-3,-2,-1]){
    const f=mul(A,pow(u,n)),d=mul(mul(A,N(n)),pow(u,n-1));
    test("negativne potence","odvod",f,d,domain,"drzi");
    test("negativne potence","odvod",f,add(d,N(1)),domain,"ne_drzi");
   }
   const f=div(A,u),F=mul(A,ln(abs(u)));
   test("log primitive","primitivna",f,add(F,N(7)),domain,"drzi");
   test("log primitive","primitivna",f,add(F,x),domain,"ne_drzi");
   test("log primitive","primitivna",f,mul(A,ln(u)),domain,domain.levo!==null&&Number(domain.levo)>=h?"drzi":"brez_sodbe");
   test("log primitive","odvod",ln(abs(u)),div(N(1),u),domain,"drzi");
  }
  test("domena","odvod",div(A,u),neg(div(A,pow(u,2))),all,"brez_sodbe");
  test("domena","primitivna",div(A,u),mul(A,ln(abs(u))),range(h-1,h+1),"brez_sodbe");
  test("domena","odvod",div(u,u),N(0),all,"brez_sodbe");
  test("domena","odvod",div(u,u),N(0),range(h,null),"drzi");
 }
 for(const a of [-2,-1,1,2])for(const b of [-2,0,3])for(const c of [-2,1]){
  const u=add(mul(N(a),x),N(b)),v=add(x,N(c));
  // u/v derivative = (ac-b)/v²; only evaluate on domains excluding -c.
  const f=div(u,v),d=div(N(a*c-b),pow(v,2));
  for(const domain of [range(null,-c),range(-c,null)]){
   test("kolicnik","odvod",f,d,domain,"drzi");
   test("kolicnik","odvod",f,add(d,N(1)),domain,"ne_drzi");
  }
 }
 for(const h of [-2,0,3])for(const c of [1,2,5]){
  const u=sub(x,N(h)),q=add(pow(u,2),N(c)),d=div(mul(N(2),u),q);
  test("pozitivni kvadratni argument","odvod",ln(q),d,all,"drzi");
  test("pozitivni kvadratni argument","primitivna",d,ln(q),all,"drzi");
  test("pozitivni kvadratni argument","odvod",ln(q),neg(d),all,"ne_drzi");
  test("pozitivni kvadratni argument","primitivna",d,ln(neg(q)),all,"brez_sodbe");
  test("pozitivni kvadratni argument","primitivna",d,ln(abs(neg(q))),all,"drzi");
 }
 // Irrational poles are not silently rounded. sqrt(2) lies strictly between 1 and 2.
 const q=sub(pow(x,2),N(2)),f=div(mul(N(2),x),q),F=ln(abs(q));
 for(const [domain,e] of [[range(null,-2),"drzi"],[range(-1,1),"drzi"],[range(2,null),"drzi"],[range(1,2),"brez_sodbe"],[range(-2,-1),"brez_sodbe"],[all,"brez_sodbe"]])
  test("iracionalne meje","primitivna",f,F,domain,e);
 test("dvojna nicla","primitivna",div(N(2),x),ln(pow(x,2)),all,"brez_sodbe");
 test("dvojna nicla","primitivna",div(N(2),x),ln(pow(x,2)),range(null,0),"drzi");
 test("dvojna nicla","primitivna",div(N(2),x),ln(pow(x,2)),range(0,null),"drzi");
 // Both the submitted function and proposed derivative must be defined throughout.
 test("skrite luknje","odvod",x,div(x,x),all,"brez_sodbe");
 test("skrite luknje","odvod",mul(N(0),div(N(1),x)),N(0),all,"brez_sodbe");
 test("skrite luknje","primitivna",N(0),mul(N(0),ln(x)),all,"brez_sodbe");
 test("skrite luknje","primitivna",N(0),mul(N(0),ln(x)),range(0,null),"drzi");
 test("skrite luknje","odvod",div(N(1),div(N(1),x)),N(1),all,"brez_sodbe");
 test("skrite luknje","odvod",div(N(1),div(N(1),x)),N(1),range(0,null),"drzi");
 test("skrite luknje","odvod",pow(x,0),N(0),all,"brez_sodbe");
 test("skrite luknje","odvod",pow(x,0),N(0),range(0,null),"drzi");
 test("skrite luknje","odvod",ln(div(x,x)),N(0),all,"brez_sodbe");
 test("skrite luknje","odvod",ln(div(x,x)),N(0),range(0,null),"drzi");
 test("delni ulomki","primitivna",div(N(1),sub(pow(x,2),N(1))),div(sub(ln(abs(sub(x,N(1)))),ln(abs(add(x,N(1))))),N(2)),range(-1,1),"drzi");
 test("delni ulomki","primitivna",div(N(1),sub(pow(x,2),N(1))),div(sub(ln(abs(sub(x,N(1)))),ln(abs(add(x,N(1))))),N(2)),all,"brez_sodbe");
 test("nepodprto","odvod",mul(x,ln(x)),add(ln(x),N(1)),range(0,null),"brez_sodbe");
 test("nepodprto","odvod",ln(ln(x)),N(1),range(1,null),"brez_sodbe");
 test("nepodprto","odvod",ln(x),div(N(1),x),range(1,1),"brez_sodbe");
 test("nepodprto","odvod",ln(x),div(N(1),x),range(2,1),"brez_sodbe");
 test("nepodprto","odvod",ln(x),div(N(1),x),all,"brez_sodbe",{holds:true});
 test("nepodprto","odvod",x,N(1),range("1/0",null),"brez_sodbe");
 test("nepodprto","odvod",div(N(1),pow(x,3)),N(0),range(1,null),"brez_sodbe");
 test("nepodprto","odvod",O("sin",x),O("cos",x),all,"brez_sodbe");
 return out;
}
const result=testAnaliza();
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
