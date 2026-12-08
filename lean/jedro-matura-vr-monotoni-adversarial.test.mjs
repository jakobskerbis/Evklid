// node lean/jedro-matura-vr-monotoni-adversarial.test.mjs
import { preveriIzvirneIntervale } from './jedro-matura-vr-domena-ast.mjs';
function testMonotoniAdversarial(){
 const N=v=>({op:"rat",vrednost:String(v)}),X={op:"var",ime:"x"},O=(op,...args)=>({op,args});
 const k=(p,q=0,d=0)=>({p:String(p),q:String(q),d:String(d)});
 const iv=(levo,desno,zaprtoLevo=false,zaprtoDesno=false)=>({levo,desno,zaprtoLevo,zaprtoDesno});
 const all=[iv(null,null)],point=x=>iv(x,x,true,true),hole=x=>[iv(null,x),iv(x,null)],rs=["eq","ne","lt","le","gt","ge"];
 const flip={eq:"eq",ne:"ne",lt:"gt",le:"ge",gt:"lt",ge:"le"};
 const out={total:0,drzi:0,ne_drzi:0,brez_sodbe:0,errors:[],sklopi:{}};
 function check(name,t,intervali,e,extra={},details={}){
  const input={trditev:t,neznanka:"x",obmocje:"R",intervali,...extra};out.total++;out.sklopi[name]=(out.sklopi[name]||0)+1;
  let got;try{got=preveriIzvirneIntervale(JSON.stringify(input));}catch(err){out.errors.push({name,error:String(err)});return;}
  if(Object.hasOwn(out,got.diagnostika))out[got.diagnostika]++;
  if(got.diagnostika!==e||!Array.isArray(got.dokazi)||got.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(got,k))||
    Object.entries(details).some(([p,v])=>v!==got[p]))out.errors.push({name,input,e,got});
  return got;
 }
 const truth=(rel,p)=>({eq:p===0,ne:p!==0,lt:p<0,le:p<=0,gt:p>0,ge:p>=0})[rel];
 const opts=[[],all];
 for(let a=-2;a<=2;a++){
  const L=k(a);opts.push([point(L)],hole(L),[iv(null,L)],[iv(null,L,false,true)],[iv(L,null)],[iv(L,null,true,false)]);
  for(let b=a+1;b<=2;b++){
   const U=k(b);for(const l of [false,true])for(const u of [false,true])opts.push([iv(L,U,l,u)],[iv(null,L,false,l),iv(U,null,u,false)]);
   opts.push([point(L),point(U)]);
  }
 }
 const member=(iv,n)=>iv.some(t=>(t.levo===null||n>2*Number(t.levo.p)||n===2*Number(t.levo.p)&&t.zaprtoLevo)&&(t.desno===null||n<2*Number(t.desno.p)||n===2*Number(t.desno.p)&&t.zaprtoDesno));
 function cells(name,t,oracle,opt){
  let loss=false,extra=false,domainError=false;
  for(let n=-6;n<=6;n++){
   const v=oracle(n),e=v!==null&&v,a=member(opt,n);loss||=e&&!a;extra||=!e&&a;domainError||=v===null&&a;
  }
  const o=check(name,t,opt,loss||extra?"ne_drzi":"drzi");
  if(o?.diagnostika!=="brez_sodbe"&&((o?.manjka?.length>0)!==loss||(o?.dodatne?.length>0)!==extra||(o?.nedovoljene?.length>0)!==domainError))out.errors.push({name:"smer ali domena",t,opt,o});
 }
 const lin=a=>O("sub",X,N(a)),pow=(b,t)=>O("pow",b,t),log=(b,t)=>O("log",b,t);
 // Pri izbranih celoštevilčnih mejah mreža vsebuje vsako celico.
 // Orakelj iz monotonosti in izvirne domene, ne iz normalizacije adapterja.
 for(const base of ["2","1/2","1"])for(const r of [-2,0,2])for(const rel of rs)for(const opt of opts){
  const b=N(base),s=base==="2"?1:base==="1/2"?-1:0,L=pow(b,X),U=pow(b,N(r));
  cells("eksponent",O(rel,L,U),n=>truth(rel,s*(n-2*r)),opt);
  cells("eksponent obrnjeno",O(flip[rel],U,L),n=>truth(rel,s*(n-2*r)),opt);
 }
 // Primerjava log(x+2) in log(2-x) -> domena (-2,2), presek pri 0.
 for(const base of ["3","1/3"])for(const rel of rs)for(const opt of opts){
  const b=N(base),s=base==="3"?1:-1,L=log(b,O("add",X,N(2))),U=log(b,O("sub",N(2),X));
  const oracle=n=>n<=-4||n>=4?null:truth(rel,s*n);
  cells("log oba argumenta",O(rel,L,U),oracle,opt);
  cells("log obrnjeno",O(flip[rel],U,L),oracle,opt);
 }
 // log_b(x+2) proti 0 in 1, natančna monotonost.
 for(const base of ["2","1/2"])for(const rel of rs)for(const opt of opts){
  const s=base==="2"?1:-1,L=log(N(base),O("add",X,N(2)));
  cells("log konstanta",O(rel,L,N(0)),n=>n<=-4?null:truth(rel,s*(n+2)),opt);
 }
 // sqrt(x+2) proti x: domena x>=-2, presek pri 2, tuja rešitev -1.
 for(const rel of rs)for(const opt of opts){
  const L=O("sqrt",O("add",X,N(2))),oracle=n=>n< -4?null:truth(rel,n<4?1:n===4?0:-1);
  cells("koren obrnjeno",O(flip[rel],X,L),oracle,opt);
 }
 const half=O("div",N(1),N(2)),two=O("div",N(4),N(2));
 check("eksaktne konstante",O("eq",pow(half,X),N("1/4")),[point(k(2))],"drzi");
 check("eksaktne konstante",O("eq",N(8),pow(two,X)),[point(k(3))],"drzi");
 check("eksaktne konstante",O("lt",N(0),pow(N(2),X)),all,"drzi");
 check("eksaktne konstante",O("le",pow(N("1/2"),X),N(0)),[],"drzi");
 check("eksaktne konstante",O("eq",pow(N(1),X),N(1)),all,"drzi");
 check("eksaktne konstante",O("eq",pow(N(1),X),N(2)),[],"drzi");
 check("eksaktne konstante",O("eq",log(N(2),X),N(-1)),[point(k("1/2"))],"drzi");
 check("eksaktne konstante",O("eq",N(2),log(N("1/2"),X)),[point(k("1/4"))],"drzi");
 check("eksaktne konstante",O("gt",log(N("1/2"),X),N(0)),[iv(k(0),k(1))],"drzi");
 check("eksaktne konstante",O("eq",log(N(2),O("pow",X,N(2))),N(1)),[point(k(0,-1,2)),point(k(0,1,2))],"drzi");
 check("eksaktne konstante",O("eq",O("sqrt",O("pow",X,N(2))),N(1)),[point(k(-1)),point(k(1))],"drzi");
 check("eksaktne konstante",O("eq",log(N(2),O("div",X,N(2))),N(0)),[point(k(2))],"drzi");
 // Varnostna odpoved pri domenah, ki jih posebne veje ne morejo ohraniti.
 for(const H of [O("div",X,X),O("mul",N(0),O("div",N(1),X)),O("pow",X,N(0)),O("div",N(1),O("div",N(1),X))]){
  check("skrite luknje",O("eq",log(N(2),H),N(0)),all,"brez_sodbe");
  check("skrite luknje",O("eq",pow(N(2),H),N(2)),all,"brez_sodbe");
  check("skrite luknje",O("eq",O("sqrt",H),N(1)),all,"brez_sodbe");
  check("skrite luknje",O("eq",pow(O("add",N(1),H),X),N(2)),all,"brez_sodbe");
  check("skrite luknje",O("eq",log(O("add",N(1),H),X),N(0)),all,"brez_sodbe");
 }
 for(const base of ["0","-1","1"]){
  check("neveljavne osnove",O("eq",log(N(base),X),N(0)),all,"brez_sodbe");
  if(base!=="1")check("neveljavne osnove",O("eq",pow(N(base),X),N(1)),all,"brez_sodbe");
 }
 check("nepodprto",O("eq",pow(N(2),X),N(3)),[],"brez_sodbe");
 check("nepodprto",O("eq",log(N(2),X),N("1/2")),[],"brez_sodbe");
 check("nepodprto",O("eq",log(N(2),X),log(N(3),X)),[],"brez_sodbe");
 check("nepodprto",O("eq",pow(N(2),X),pow(N(3),X)),[],"brez_sodbe");
 check("nepodprto",O("eq",log(N(2),O("sqrt",X)),N(0)),[],"brez_sodbe");
 check("nepodprto",O("eq",O("sqrt",X),O("pow",X,N(2))),[],"brez_sodbe");
 check("nepodprto",O("eq",log(N(2),X),N(0)),[point(k(1))],"brez_sodbe",{obmocje:"C"});
 check("nepodprto",O("eq",log(N(2),X),N(0)),[point(k(1))],"brez_sodbe",{izlocitve:[]});
 // COV-REV-001: eksponent lihe potence mora biti niz; drugi tipi JSON brez sodbe.
 const lt2=[iv(null,k(2))],gt2=[iv(k(2),null)];
 check("eksponent-tip",O("lt",O("pow",X,N(3)),N(8)),lt2,"drzi");
 check("eksponent-tip",O("gt",N(8),O("pow",X,N(3))),lt2,"drzi");
 for(const v of [3,[3],["3"],{vrednost:"3"},true,false,null,3.5,-3,[],{},"3.0","03"," 3","3 ","3e0","","NaN","3/0","3x","3\n"]){
  const E={op:"rat",vrednost:v};
  check("eksponent-tip",O("lt",O("pow",X,E),N(8)),lt2,"brez_sodbe");
  check("eksponent-tip",O("gt",N(8),O("pow",X,E)),lt2,"brez_sodbe");
  check("eksponent-tip",O("gt",O("pow",X,E),N(8)),gt2,"brez_sodbe");
  check("eksponent-tip",O("lt",O("pow",X,E),O("pow",X,E)),[],"brez_sodbe");
 }
 return out;
}
const result=testMonotoniAdversarial();
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
