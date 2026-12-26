// node lean/jedro-matura-vr-posebni-ast.test.mjs
import { preveriIzvirneIntervale } from './jedro-matura-vr-domena-ast.mjs';
function testPosebne(){
 const N=v=>({op:"rat",vrednost:String(v)}),X={op:"var",ime:"x"},O=(op,...args)=>({op,args});
 const k=(p,q=0,d=0)=>({p:String(p),q:String(q),d:String(d)});
 const iv=(levo,desno,zaprtoLevo=false,zaprtoDesno=false)=>({levo,desno,zaprtoLevo,zaprtoDesno});
 const all=[iv(null,null)],point=x=>iv(x,x,true,true),hole=x=>[iv(null,x),iv(x,null)],rs=["eq","ne","lt","le","gt","ge"];
 const flip={eq:"eq",ne:"ne",lt:"gt",le:"ge",gt:"lt",ge:"le"};
 const out={total:0,drzi:0,ne_drzi:0,brez_sodbe:0,errors:[],sklopi:{}};
 function check(name,t,intervali,e,extra={}){
  const input={trditev:t,neznanka:"x",obmocje:"R",intervali,...extra};out.total++;out.sklopi[name]=(out.sklopi[name]||0)+1;
  let got;try{got=preveriIzvirneIntervale(JSON.stringify(input));}catch(err){out.errors.push({name,error:String(err)});return;}
  if(Object.hasOwn(out,got.diagnostika))out[got.diagnostika]++;
  if(got.diagnostika!==e||!Array.isArray(got.dokazi)||got.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(got,k)))out.errors.push({name,input,e,got});
  return got;
 }
 const truth=(rel,p)=>({eq:p===0,ne:p!==0,lt:p<0,le:p<=0,gt:p>0,ge:p>=0})[rel];
 const options=[[],all];
 for(let a=-2;a<=5;a++){
  const L=k(a);options.push([point(L)],[iv(null,L)],[iv(null,L,false,true)],[iv(L,null)],[iv(L,null,true,false)],hole(L));
 }
 for(const a of [-2,0,1])for(const b of [1,2,4,5].filter(v=>v>a))
  options.push([iv(k(a),k(b))],[iv(k(a),k(b),true,true)]);
 const member=(ivs,n)=>ivs.some(v=>(v.levo===null||n>2*Number(v.levo.p)||n===2*Number(v.levo.p)&&v.zaprtoLevo)&&(v.desno===null||n<2*Number(v.desno.p)||n===2*Number(v.desno.p)&&v.zaprtoDesno));
 // Vsaka testna meja je cela in mreža ima predstavnika vsake odprte celice.
 // Pričakovani rezultati izhajajo iz monotonosti in izbranih znanih potenc.
 function matrix(name,t,rel,oracle){
  for(const opt of options){
   let loss=false,extra=false,domainError=false;
   for(let n=-6;n<=12;n++){
    const v=oracle(n),e=v!==null&&truth(rel,v),a=member(opt,n);
    loss||=e&&!a;extra||=!e&&a;domainError||=v===null&&a;
   }
   const o=check(name,t,opt,loss||extra?"ne_drzi":"drzi");
   if(o?.diagnostika!=="brez_sodbe"&&((o?.manjka?.length>0)!==loss||(o?.dodatne?.length>0)!==extra||(o?.nedovoljene?.length>0)!==domainError))out.errors.push({name:"smer ali domena",t,opt,o});
  }
 }
 for(const [a,dir,vals] of [[N(2),1,["1","2","4"]],[O("div",N(1),N(2)),-1,["1","1/2","1/4"]],[N(1),0,["1","1","1"]]])
  for(let m=0;m<3;m++)for(const rel of rs){
   const expr=O("pow",a,X);
   matrix("eksponent proti konstanti",O(rel,expr,N(vals[m])),rel,n=>dir*(n-2*m));
   matrix("obrnjena relacija",O(flip[rel],N(vals[m]),expr),rel,n=>dir*(n-2*m));
  }
 for(const [a,dir] of [[N(2),1],[N("1/2"),-1]])for(const shift of [0,1])for(const m of [1,2,4])for(const rel of rs){
  const t=m===1?0:m===2?dir:2*dir,arg=O("sub",X,N(shift));
  matrix("log proti konstanti",O(rel,O("log",a,arg),N(t)),rel,n=>n<=2*shift?null:dir*(n-2*(shift+m)));
 }
 check("posebni",O("eq",O("pow",N(2),X),N(8)),[point(k(3))],"drzi");
 check("posebni",O("eq",O("pow",N(2),X),N(3)),[],"brez_sodbe");
 check("posebni",O("gt",O("pow",N(2),X),N(-1)),all,"drzi");
 check("posebni",O("lt",N(0),O("pow",N(2),X)),all,"drzi");
 check("posebni",O("eq",O("pow",N(1),X),N(2)),[],"drzi");
 check("posebni",O("eq",O("pow",N(2),O("pow",X,N(2))),O("pow",N(2),N(2))),[point(k(0,-1,2)),point(k(0,1,2))],"drzi");
 check("posebni",O("lt",O("log",N("1/2"),X),N(-1)),[iv(k(2),null)],"drzi");
 check("posebni",O("eq",O("log",N(2),X),N(3)),[point(k(8))],"drzi");
 check("posebni",O("eq",O("log",N(2),O("sub",X,N(1))),O("log",O("div",N(4),N(2)),N(2))),[point(k(3))],"drzi");
 check("posebni",O("eq",X,O("sqrt",O("add",X,N(2)))),[point(k(2))],"drzi");
 check("posebni",O("eq",X,O("sqrt",O("add",X,N(2)))),[point(k(-1)),point(k(2))],"ne_drzi");
 check("posebni",O("le",N(1),O("sqrt",O("sub",O("pow",X,N(2)),N(2)))),[iv(null,k(0,-1,3),false,true),iv(k(0,1,3),null,true,false)],"drzi");
 check("racionalna regresija",O("eq",O("div",X,X),N(1)),hole(k(0)),"drzi");
 check("racionalna regresija",O("eq",O("pow",X,N(2)),N(1)),[point(k(-1)),point(k(1))],"drzi");
 check("racionalna regresija",O("eq",O("pow",N(-2),N(2)),N(4)),all,"drzi");
 check("korenska domena",O("eq",O("sqrt",X),O("sqrt",X)),[iv(k(0),null,true,false)],"drzi");
 check("korenska domena",O("eq",O("sqrt",X),O("sqrt",X)),[],"ne_drzi");
 check("korenska domena",O("eq",O("sqrt",X),O("sqrt",X)),all,"ne_drzi");
 check("korenska domena",O("eq",O("sqrt",X),O("sqrt",X)),[iv(k(0),null)],"ne_drzi");
 for(const t of [
  O("eq",O("log",N(1),X),N(2)),
  O("eq",O("log",N(-2),X),N(2)),
  O("eq",O("log",N(2),O("div",X,X)),N(0)),
  O("eq",O("log",N(2),X),N("1/2")),
  O("eq",O("log",N(2),X),O("log",N(3),X)),
  O("eq",O("pow",N(2),O("div",X,X)),N(2)),
  O("eq",O("pow",O("div",X,X),X),N(1)),
  O("eq",O("pow",N(2),X),O("pow",N(3),X)),
  O("eq",O("pow",N(-2),X),N(4)),
  O("eq",O("sqrt",O("div",X,X)),N(1)),
  O("eq",O("sqrt",X),O("pow",X,N(2))),
  O("eq",O("sqrt",O("pow",X,N(3))),N(0))
 ])check("nepodprto",t,[],"brez_sodbe");
 check("nepodprto",O("eq",O("log",N(2),X),N(1)),[point(k(2))],"brez_sodbe",{izlocitve:[]});
 return out;
}
const result=testPosebne();
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
