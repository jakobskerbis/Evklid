// node lean/jedro-matura-vr-racionalne-relacije.test.mjs
import { preveriRacionalneIntervale } from './jedro-matura-vr-kvadratne-neenacbe.mjs';
function testRacionalne(){
 const out={total:0,drzi:0,ne_drzi:0,brez_sodbe:0,errors:[],sklopi:{}};
 const k=(p,q=0,d=0)=>({p:String(p),q:String(q),d:String(d)});
 const i=(levo,desno,zaprtoLevo=false,zaprtoDesno=false)=>({levo,desno,zaprtoLevo,zaprtoDesno});
 const all=[i(null,null)],point=x=>i(x,x,true,true),rs=["eq","ne","lt","le","gt","ge"];
 const poly=(a,b,c)=>({a:String(a),b:String(b),c:String(c)});
 function check(name,num,den,relacija,intervali,e,extra={},details={}){
  const input={...num,imenovalec:den,izlocitve:[],relacija,obmocje:"R",intervali,...extra};
  out.total++;out.sklopi[name]=(out.sklopi[name]||0)+1;
  let got;try{got=preveriRacionalneIntervale(JSON.stringify(input));}catch(err){out.errors.push({name,error:String(err)});return;}
  if(Object.hasOwn(out,got.diagnostika))out[got.diagnostika]++;
  if(got.diagnostika!==e||!Array.isArray(got.dokazi)||got.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(got,k))||
    Object.entries(details).some(([p,v])=>v!==got[p]))out.errors.push({name,input,e,got});
  return got;
 }
 const truth=(rel,p)=>({eq:p===0,ne:p!==0,lt:p<0,le:p<=0,gt:p>0,ge:p>=0})[rel];
 const member=(iv,n)=>iv.some(t=>{
  const l=t.levo===null?null:2*Number(t.levo.p),r=t.desno===null?null:2*Number(t.desno.p);
  return (l===null||n>l||n===l&&t.zaprtoLevo)&&(r===null||n<r||n===r&&t.zaprtoDesno);
 });
 // Vsi dejanski in predlagani robovi so v {-2,0,2}; mreža vsebuje vsako celico.
 const polys=[poly(0,0,0),poly(0,0,1),poly(0,0,-1)];
 for(const a of [-1,1])for(const x of [-2,0,2]){
  polys.push(poly(0,a,-a*x));
  for(const y of [-2,0,2].filter(v=>v>=x))polys.push(poly(a,-a*(x+y),a*x*y));
 }
 const options=[[],all];
 for(const x of [-2,0,2]){
  const L=k(x);options.push([point(L)],[i(null,L)],[i(null,L,false,true)],[i(L,null)],[i(L,null,true,false)],[i(null,L),i(L,null)]);
 }
 for(const x of [-2,0,2])for(const y of [-2,0,2].filter(v=>v>x)){
  for(const l of [false,true])for(const u of [false,true])options.push([i(k(x),k(y),l,u)],[i(null,k(x),false,l),i(k(y),null,u,false)]);
  options.push([point(k(x)),point(k(y))]);
 }
 const eval4=(p,n)=>Number(p.a)*n*n+2*Number(p.b)*n+4*Number(p.c);
 // Izbrani pari vključujejo skupne in dvojne ničle ter konstantni števec/imenovalec.
 for(let ni=0;ni<polys.length;ni++)for(let di=1;di<polys.length;di++){
  if((ni+2*di)%4!==0&&ni!==di)continue;
  const num=polys[ni],den=polys[di],ex=(ni+di)%3===0?[k(0)]:[];
  for(const rel of rs)for(const iv of options){
   let loss=false,extra=false,invalid=false;
   for(let n=-6;n<=6;n++){
    const d=eval4(den,n),domain=d!==0&&(!ex.length||n!==0),actual=member(iv,n),expected=domain&&truth(rel,eval4(num,n)*d);
    loss||=expected&&!actual;extra||=!expected&&actual;invalid||=!domain&&actual;
   }
   const o=check("celoštevilske celice",num,den,rel,iv,loss||extra?"ne_drzi":"drzi",{izlocitve:ex});
   if(o?.diagnostika!=="brez_sodbe"&&((o?.manjka?.length>0)!==loss||(o?.dodatne?.length>0)!==extra||(o?.nedovoljene?.length>0)!==invalid))out.errors.push({name:"smer ali domena",num,den,rel,iv,o});
  }
 }
 const hole=x=>[i(null,x),i(x,null)];
 check("luknje",poly(1,0,-1),poly(0,1,-1),"eq",[point(k(-1))],"drzi");
 check("luknje",poly(1,0,-1),poly(0,1,-1),"eq",[point(k(-1)),point(k(1))],"ne_drzi");
 check("luknje",poly(0,0,0),poly(1,-2,1),"eq",hole(k(1)),"drzi");
 check("luknje",poly(0,0,0),poly(1,-2,1),"eq",all,"ne_drzi");
 check("luknje",poly(0,0,1),poly(1,-2,1),"gt",hole(k(1)),"drzi");
 check("luknje",poly(0,0,1),poly(1,-2,1),"ge",all,"ne_drzi");
 check("luknje",poly(0,0,0),poly(0,0,1),"eq",hole(k(1)),"drzi",{izlocitve:[k(1)]});
 check("luknje",poly(0,0,0),poly(0,0,1),"eq",all,"ne_drzi",{izlocitve:[k(1)]});
 check("luknje",poly(0,1,1),poly(0,0,1),"eq",[point(k(-1))],"ne_drzi",{izlocitve:[k(-1)]});
 check("luknje",poly(0,1,1),poly(0,0,1),"eq",[],"drzi",{izlocitve:[k(-1)]});
 for(const d of [2,3,5,7]){
  const L=k(0,-1,d),U=k(0,1,d),L2=k(0,"-1/2",4*d),U2=k(0,"1/2",4*d);
  const domain=[i(null,L),i(L,U),i(U,null)];
  check("iracionalne",poly(1,0,-d),poly(1,0,-d),"gt",domain,"drzi");
  check("iracionalne",poly(1,0,-d),poly(1,0,-d),"gt",all,"ne_drzi");
  check("iracionalne",poly(0,0,1),poly(1,0,-d),"lt",[i(L2,U2)],"drzi");
  check("iracionalne",poly(0,0,1),poly(1,0,-d),"le",[i(L2,U2,true,true)],"ne_drzi");
  check("iracionalne",poly(0,0,0),poly(0,0,1),"eq",domain,"drzi",{izlocitve:[L2,U2]});
 }
 check("neveljavno",poly(0,0,1),poly(0,0,0),"eq",[],"brez_sodbe");
 check("neveljavno",poly(0,0,1),poly(0,0,1),"eq",[], "brez_sodbe",{izlocitve:[null]});
 check("neveljavno",poly(0,0,1),poly(0,0,1),"eq",[], "brez_sodbe",{izlocitve:[k(0,0,-1)]});
 check("neveljavno",poly(0,0,1),poly(0,0,1),"eq",[], "brez_sodbe",{izlocitve:undefined});
 check("neveljavno",poly(0,0,1),poly(0,0,1),"eq",[], "brez_sodbe",{obmocje:"C"});
 check("neveljavno",poly(0,0,1),poly(0,0,1),"eq",[i(k(1),k(-1))], "brez_sodbe");
 return out;
}
const result=testRacionalne();
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
