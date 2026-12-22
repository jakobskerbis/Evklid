// node lean/jedro-matura-vr-domena-ast.test.mjs
import { preveriIzvirneRacionalneIntervale } from './jedro-matura-vr-domena-ast.mjs';
function testDomena(){
 const N=v=>({op:"rat",vrednost:String(v)}),X={op:"var",ime:"x"},O=(op,...args)=>({op,args});
 const k=(p,q=0,d=0)=>({p:String(p),q:String(q),d:String(d)});
 const iv=(levo,desno,zaprtoLevo=false,zaprtoDesno=false)=>({levo,desno,zaprtoLevo,zaprtoDesno});
 const all=[iv(null,null)],point=x=>iv(x,x,true,true),hole=x=>[iv(null,x),iv(x,null)],rs=["eq","ne","lt","le","gt","ge"];
 const out={total:0,drzi:0,ne_drzi:0,brez_sodbe:0,errors:[],sklopi:{}};
 function check(name,t,intervali,e,extra={}){
  const input={trditev:t,neznanka:"x",obmocje:"R",intervali,...extra};out.total++;out.sklopi[name]=(out.sklopi[name]||0)+1;
  let got;try{got=preveriIzvirneRacionalneIntervale(JSON.stringify(input));}catch(err){out.errors.push({name,error:String(err)});return;}
  if(Object.hasOwn(out,got.diagnostika))out[got.diagnostika]++;
  if(got.diagnostika!==e||!Array.isArray(got.dokazi)||got.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(got,k)))out.errors.push({name,input,e,got});
  return got;
 }
 const lin=a=>O("sub",X,N(a)),d=(a,b)=>O("div",a,b);
 const options=[[],all];
 for(const a of [-2,-1,0,1,2])options.push([point(k(a))],hole(k(a)),[iv(null,k(a))],[iv(null,k(a),false,true)],[iv(k(a),null)],[iv(k(a),null,true,false)]);
 for(const a of [-2,-1,0,1])for(const b of [-1,0,1,2].filter(v=>v>a))options.push([iv(k(a),k(b))],[iv(k(a),k(b),true,true)],[point(k(a)),point(k(b))],[iv(null,k(a)),iv(k(a),k(b)),iv(k(b),null)]);
 const member=(ivs,n)=>ivs.some(v=>(v.levo===null||n>2*Number(v.levo.p)||n===2*Number(v.levo.p)&&v.zaprtoLevo)&&(v.desno===null||n<2*Number(v.desno.p)||n===2*Number(v.desno.p)&&v.zaprtoDesno));
 const truth=(rel,p)=>({eq:p===0,ne:p!==0,lt:p<0,le:p<=0,gt:p>0,ge:p>=0})[rel];
 // Ločen orakelj iz originalnih faktorjev in domen. Vse meje so cela
 // števila -2..2; polovična mreža vsebuje vsako celico, ne približuje korenov.
 for(const a of [-2,0,2])for(const b of [-2,0,2])for(const rel of rs){
  const forms=[
   [O(rel,d(lin(a),lin(b)),N(0)),n=>n===2*b?null:(n-2*a)*(n-2*b)],
   [O(rel,d(d(lin(a),lin(b)),d(N(1),lin(b))),N(0)),n=>n===2*b?null:n-2*a],
   [O(rel,O("mul",N(0),d(N(1),lin(a))),N(0)),n=>n===2*a?null:0],
   [O(rel,O("pow",d(lin(a),lin(b)),N(0)),N(1)),n=>n===2*a||n===2*b?null:0],
   [O(rel,O("pow",lin(a),N(-1)),N(0)),n=>n===2*a?null:n-2*a]
  ];
  for(const [t,oracle] of forms)for(const opt of options){
   let loss=false,extra=false,domainError=false;
   for(let n=-6;n<=6;n++){
    const v=oracle(n),e=v!==null&&truth(rel,v),actual=member(opt,n);
    loss||=e&&!actual;extra||=!e&&actual;domainError||=v===null&&actual;
   }
   const o=check("celice",t,opt,loss||extra?"ne_drzi":"drzi");
   if(o?.diagnostika!=="brez_sodbe"&&((o?.manjka?.length>0)!==loss||(o?.dodatne?.length>0)!==extra||(o?.nedovoljene?.length>0)!==domainError))out.errors.push({name:"smer ali domena",t,opt,o});
  }
 }
 check("luknje",O("eq",d(O("sub",O("pow",X,N(2)),N(1)),lin(1)),O("add",X,N(1))),hole(k(1)),"drzi");
 check("luknje",O("eq",d(O("sub",O("pow",X,N(2)),N(1)),lin(1)),O("add",X,N(1))),all,"ne_drzi");
 check("luknje",O("eq",d(N(1),d(N(1),X)),X),hole(k(0)),"drzi");
 check("luknje",O("eq",d(N(1),d(N(1),X)),X),all,"ne_drzi");
 check("luknje",O("eq",O("sub",d(N(1),X),d(N(1),X)),N(0)),hole(k(0)),"drzi");
 check("luknje",O("eq",O("pow",X,N(0)),N(1)),hole(k(0)),"drzi");
 check("luknje",O("eq",O("pow",X,N(0)),N(1)),all,"ne_drzi");
 for(const v of [2,3,5,7]){
  const p=O("sub",O("pow",X,N(2)),N(v)),l=k(0,-1,v),u=k(0,1,v),domain=[iv(null,l),iv(l,u),iv(u,null)];
  check("iracionalne",O("eq",d(p,p),N(1)),domain,"drzi");
  check("iracionalne",O("eq",d(p,p),N(1)),all,"ne_drzi");
  check("iracionalne",O("eq",O("mul",N(0),d(N(1),p)),N(0)),domain,"drzi");
  check("iracionalne",O("eq",O("pow",p,N(0)),N(1)),domain,"drzi");
  check("iracionalne",O("lt",d(N(1),p),N(0)),[iv(l,u)],"drzi");
 }
 for(const t of [O("eq",d(N(1),O("sub",X,X)),N(0)),O("eq",O("pow",N(0),N(0)),N(1)),O("eq",O("pow",X,N(3)),N(0)),O("eq",O("mul",O("pow",X,N(2)),X),N(0)),O("eq",O("sqrt",X),N(0)),O("eq",{op:"var",ime:"y"},N(0)),O("eq",N("1/0"),N(0)),O("eq",{op:"var",ime:"x",holds:true},N(0))])
  check("nepodprto",t,[],"brez_sodbe");
 check("nepodprto",O("eq",X,N(0)),[point(k(0))],"brez_sodbe",{obmocje:"x>0"});
 check("nepodprto",O("eq",X,N(0)),[point(k(0))],"brez_sodbe",{izlocitve:[]});
 return out;
}
const result=testDomena();
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
