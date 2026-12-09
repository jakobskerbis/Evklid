// node lean/jedro-matura-vr-korenske-relacije.test.mjs
import { preveriKorenskeIntervale } from './jedro-matura-vr-kvadratne-neenacbe.mjs';
function testKorenske(){
 const out={total:0,drzi:0,ne_drzi:0,brez_sodbe:0,errors:[],sklopi:{}};
 const k=(p,q=0,d=0)=>({p:String(p),q:String(q),d:String(d)});
 const i=(levo,desno,zaprtoLevo=false,zaprtoDesno=false)=>({levo,desno,zaprtoLevo,zaprtoDesno});
 const all=[i(null,null)],point=x=>i(x,x,true,true),rs=["eq","ne","lt","le","gt","ge"];
 function check(name,a,b,c,v,w,relacija,intervali,e,extra={}){
  const input={a:String(a),b:String(b),c:String(c),desna:{b:String(v),c:String(w)},relacija,obmocje:"R",intervali,...extra};
  out.total++;out.sklopi[name]=(out.sklopi[name]||0)+1;
  let got;try{got=preveriKorenskeIntervale(JSON.stringify(input));}catch(err){out.errors.push({name,error:String(err)});return;}
  if(Object.hasOwn(out,got.diagnostika))out[got.diagnostika]++;
  if(got.diagnostika!==e||!Array.isArray(got.dokazi)||got.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(got,k)))out.errors.push({name,input,e,got});
  return got;
 }
 const truth=(rel,p)=>({eq:p===0,ne:p!==0,lt:p<0,le:p<=0,gt:p>0,ge:p>=0})[rel];
 const options=[[],all];
 for(let a=-3;a<=4;a++){
  const L=k(a);options.push([point(L)],[i(null,L)],[i(null,L,false,true)],[i(L,null)],[i(L,null,true,false)],[i(null,L),i(L,null)]);
  for(let b=a+1;b<=4;b++){
   const U=k(b);for(const l of [false,true])for(const u of [false,true])options.push([i(L,U,l,u)],[i(null,L,false,l),i(U,null,u,false)]);
   options.push([point(L),point(U)]);
  }
 }
 const member=(iv,n)=>iv.some(t=>(t.levo===null||n>2*Number(t.levo.p)||n===2*Number(t.levo.p)&&t.zaprtoLevo)&&(t.desno===null||n<2*Number(t.desno.p)||n===2*Number(t.desno.p)&&t.zaprtoDesno));
 // Ločeni orakelj iz sqrt((x-p)^2)=|x-p|, brez kvadriranja desne strani.
 // Pri desni strani konstanti v [-2,2] so vsi robovi celi.
 for(const p of [-1,0,1])for(const w of [-2,-1,0,1,2])for(const rel of rs)for(const opt of options){
  let loss=false,extra=false;
  for(let n=-8;n<=10;n++){
   const e=truth(rel,Math.abs(n-2*p)-2*w),a=member(opt,n);loss||=e&&!a;extra||=!e&&a;
  }
  const o=check("absolutna vrednost",1,-2*p,p*p,0,w,rel,opt,loss||extra?"ne_drzi":"drzi");
  if(o?.diagnostika!=="brez_sodbe"&&((o?.manjka?.length>0)!==loss||(o?.dodatne?.length>0)!==extra||o?.nedovoljene?.length!==0))out.errors.push({name:"smer",o});
 }
 // sqrt(x-p) primerjamo s konstanto; meje p in p+w² so cele.
 // Neodvisno pričakovano območje iz monotonosti korena.
 for(const p of [-2,0])for(const w of [-1,0,1,2])for(const rel of rs)for(const opt of options){
  let loss=false,extra=false,domainError=false;
  for(let n=-8;n<=10;n++){
   const domain=n>=2*p,cmp=w<0?1:Math.sign(n-2*(p+w*w));
   const e=domain&&truth(rel,cmp),a=member(opt,n);loss||=e&&!a;extra||=!e&&a;domainError||=!domain&&a;
  }
  const o=check("linearna domena",0,1,-p,0,w,rel,opt,loss||extra?"ne_drzi":"drzi");
  if(o?.diagnostika!=="brez_sodbe"&&((o?.manjka?.length>0)!==loss||(o?.dodatne?.length>0)!==extra||(o?.nedovoljene?.length>0)!==domainError))out.errors.push({name:"domena",o});
 }
 // sqrt(x²)=x iff x>=0; sqrt(x²)=-x iff x<=0.
 for(const v of [-1,1])for(const rel of rs)for(const opt of options){
  let loss=false,extra=false;
  for(let n=-8;n<=10;n++){const e=truth(rel,Math.abs(n)-v*n),a=member(opt,n);loss||=e&&!a;extra||=!e&&a;}
  check("spremenljiva desna",1,0,0,v,0,rel,opt,loss||extra?"ne_drzi":"drzi");
 }
 check("tuji koreni",0,1,2,1,0,"eq",[point(k(2))],"drzi");
 check("tuji koreni",0,1,2,1,0,"eq",[point(k(-1)),point(k(2))],"ne_drzi");
 check("tuji koreni",0,1,2,1,0,"lt",[i(k(2),null)],"drzi");
 check("tuji koreni",0,1,2,1,0,"ge",[i(k(-2),k(2),true,true)],"drzi");
 // sqrt(x²-2) = 1 iff x=±sqrt(3); radikand>=0 iff |x|>=sqrt(2).
 for(const d of [2,3,5,7]){
  const L=k(0,-1,d),U=k(0,1,d),A=k(0,-1,d+1),B=k(0,1,d+1);
  check("iracionalne",1,0,-d,0,1,"eq",[point(A),point(B)],"drzi");
  check("iracionalne",1,0,-d,0,1,"eq",[point(A)],"ne_drzi");
  check("iracionalne",1,0,-d,0,1,"lt",[i(A,L,false,true),i(U,B,true,false)],"drzi");
  check("iracionalne",1,0,-d,0,-1,"gt",[i(null,L,false,true),i(U,null,true,false)],"drzi");
  check("iracionalne",1,0,-d,0,-1,"gt",all,"ne_drzi");
  check("iracionalne",1,0,-d,0,0,"eq",[point(L),point(U)],"drzi");
 }
 check("degeneracije",0,0,-1,0,0,"ne",[],"drzi");
 check("degeneracije",0,0,-1,0,0,"ne",all,"ne_drzi");
 check("degeneracije",0,0,0,0,0,"eq",all,"drzi");
 check("degeneracije",0,0,4,0,-2,"eq",[],"drzi");
 check("degeneracije",0,0,4,0,2,"eq",all,"drzi");
 check("ulomki",0,"1/2","1/2",0,"1/2","eq",[point(k("-1/2"))],"drzi");
 for(const bad of [{desna:{b:"1/0",c:"0"}},{desna:{a:"1",b:"0",c:"0"}},{obmocje:"C"},{relacija:"foo"},{intervali:[i(k(1),k(0))]},{desna:null},{desna:undefined}])
  check("neveljavno",1,0,0,1,0,"eq",[],"brez_sodbe",bad);
 return out;
}
const result=testKorenske();
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
