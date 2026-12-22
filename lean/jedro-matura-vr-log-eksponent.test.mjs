// node lean/jedro-matura-vr-log-eksponent.test.mjs
import { preveriEksponentneIntervale, preveriLogaritemskeIntervale } from './jedro-matura-vr-kvadratne-neenacbe.mjs';
function testMonotone(){
 const out={total:0,drzi:0,ne_drzi:0,brez_sodbe:0,errors:[],sklopi:{}};
 const k=(p,q=0,d=0)=>({p:String(p),q:String(q),d:String(d)});
 const iv=(levo,desno,zaprtoLevo=false,zaprtoDesno=false)=>({levo,desno,zaprtoLevo,zaprtoDesno});
 const all=[iv(null,null)],point=x=>iv(x,x,true,true),rs=["eq","ne","lt","le","gt","ge"];
 const poly=(a,b,c)=>({a:String(a),b:String(b),c:String(c)});
 function check(name,mode,u,v,osnova,relacija,intervali,e,extra={}){
  const input={...u,desna:v,osnova,relacija,obmocje:"R",intervali,...extra};out.total++;out.sklopi[name]=(out.sklopi[name]||0)+1;
  let got;try{got=(mode==="log"?preveriLogaritemskeIntervale:preveriEksponentneIntervale)(JSON.stringify(input));}catch(err){out.errors.push({name,error:String(err)});return;}
  if(Object.hasOwn(out,got.diagnostika))out[got.diagnostika]++;
  if(got.diagnostika!==e||!Array.isArray(got.dokazi)||got.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(got,k)))out.errors.push({name,input,e,got});
  return got;
 }
 const truth=(rel,p)=>({eq:p===0,ne:p!==0,lt:p<0,le:p<=0,gt:p>0,ge:p>=0})[rel];
 const options=[[],all];
 for(let a=-4;a<=4;a++){
  const L=k(a);options.push([point(L)],[iv(null,L)],[iv(null,L,false,true)],[iv(L,null)],[iv(L,null,true,false)],[iv(null,L),iv(L,null)]);
  for(let b=a+1;b<=4;b++){
   const U=k(b);options.push([iv(L,U)],[iv(L,U,true,true)],[iv(L,U,true,false)],[iv(L,U,false,true)],[point(L),point(U)],[iv(null,L),iv(U,null)],[iv(null,L,false,true),iv(U,null,true,false)]);
  }
 }
 const member=(iv,n)=>iv.some(t=>(t.levo===null||n>2*Number(t.levo.p)||n===2*Number(t.levo.p)&&t.zaprtoLevo)&&(t.desno===null||n<2*Number(t.desno.p)||n===2*Number(t.desno.p)&&t.zaprtoDesno));
 // Orakelj uporablja celoštevilsko vrednotenje originalnih argumentov na n/2.
 // Pri izbranih družinah so vse ničle argumentov in razlik v celoštevilčnih
 // mejah -4..4; mreža vsebuje vsako celico, ne približuje realnih ničel.
 const pairs=[];
 for(const a of [-2,0,2])for(const b of [-2,0,2]){
  pairs.push([poly(0,1,-a),poly(0,-1,b),n=>2*(n-2*a),n=>2*(2*b-n)]);
 }
 for(const p of [-2,0,2])for(const h of [0,1,2]){
  pairs.push([poly(1,-2*p,p*p),poly(0,0,h*h),n=>(n-2*p)**2,()=>4*h*h]);
 }
 for(const mode of ["exp","log"])for(const base of ["2","1/2"])for(const [u,v,U,V] of pairs)for(const rel of rs)for(const opt of options){
  let loss=false,extra=false,domainError=false;
  for(let n=-10;n<=10;n++){
   const a=U(n),b=V(n),domain=mode==="exp"||a>0&&b>0,e=domain&&truth(rel,(base==="2"?1:-1)*Math.sign(a-b)),actual=member(opt,n);
   loss||=e&&!actual;extra||=!e&&actual;domainError||=!domain&&actual;
  }
  const o=check("celice",mode,u,v,base,rel,opt,loss||extra?"ne_drzi":"drzi");
  if(o?.diagnostika!=="brez_sodbe"&&((o?.manjka?.length>0)!==loss||(o?.dodatne?.length>0)!==extra||(o?.nedovoljene?.length>0)!==domainError))out.errors.push({name:"smer ali domena",mode,base,u,v,rel,opt,o});
 }
 const X=poly(0,1,0),one=poly(0,0,1),two=poly(0,0,2),square=poly(1,0,0);
 // Robovi osnove 1, 0 in negativne osnove. Pri exp osnova 1 da konstantno 1.
 for(const rel of rs){
  const holds=truth(rel,0);
  check("osnova 1","exp",X,square,"1",rel,holds?all:[],"drzi");
  check("osnova 1","exp",X,square,"1",rel,holds?[]:all,"ne_drzi");
  check("osnova 1","log",X,square,"1",rel,[],"brez_sodbe");
 }
 for(const base of ["0","-1","1/0","1.5",null])for(const mode of ["log","exp"])
  check("neveljavno",mode,X,two,base,"eq",[],"brez_sodbe");
 // Iracionalne meje in stroga pozitivnost logaritemskih argumentov.
 for(const d of [2,3,5,7]){
  const L=k(0,-1,d),U=k(0,1,d),outside=[iv(null,L),iv(U,null)];
  check("iracionalne","exp",square,poly(0,0,d),"2","eq",[point(L),point(U)],"drzi");
  check("iracionalne","log",square,poly(0,0,d),"2","lt",[iv(L,k(0)),iv(k(0),U)],"drzi");
  check("iracionalne","log",square,poly(0,0,d),"2","lt",[iv(L,U)],"ne_drzi");
  check("iracionalne","log",square,poly(0,0,d),"1/2","lt",outside,"drzi");
  check("iracionalne","log",poly(1,0,-d),poly(1,0,-d),"2","eq",outside,"drzi");
  check("iracionalne","log",poly(1,0,-d),poly(1,0,-d),"2","eq",all,"ne_drzi");
 }
 check("obe domeni","log",X,poly(0,-1,0),"2","ne",[],"drzi");
 check("obe domeni","log",X,poly(0,-1,0),"2","ne",all,"ne_drzi");
 check("obe domeni","log",X,X,"2","eq",[iv(k(0),null)],"drzi");
 check("obe domeni","log",X,X,"2","eq",[iv(k(0),null,true,false)],"ne_drzi");
 check("obe domeni","log",poly(0,0,-1),one,"2","ne",[],"drzi");
 check("eksaktna osnova","exp",X,two,"100000000000000001/100000000000000000","lt",[iv(null,k(2))],"drzi");
 check("eksaktna osnova","log",X,two,"99999999999999999/100000000000000000","lt",[iv(k(2),null)],"drzi");
 check("ulomki","log",poly(0,"1/2","1/2"),one,"2","eq",[point(k(1))],"drzi");
 for(const bad of [{desna:null},{desna:{a:"0",b:"0",c:"1",d:"0"}},{obmocje:"C"},{relacija:"foo"},{intervali:[iv(k(1),k(0))]},{osnova:undefined}])
  check("neveljavno","log",X,two,"2","eq",[],"brez_sodbe",bad);
 return out;
}
const result=testMonotone();
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
