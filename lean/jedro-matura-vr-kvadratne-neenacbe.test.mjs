// node lean/jedro-matura-vr-kvadratne-neenacbe.test.mjs
import { preveriKvadratneIntervale } from './jedro-matura-vr-kvadratne-neenacbe.mjs';
function testIntervale(){
 const out={total:0,drzi:0,ne_drzi:0,brez_sodbe:0,errors:[],sklopi:{}};
 const k=(p,q=0,d=0)=>({p:String(p),q:String(q),d:String(d)});
 const i=(levo,desno,zaprtoLevo=false,zaprtoDesno=false)=>({levo,desno,zaprtoLevo,zaprtoDesno});
 const all=[i(null,null)],point=x=>i(x,x,true,true),rs=["eq","ne","lt","le","gt","ge"];
 function run(name,input,expected,details={}){
  out.total++;out.sklopi[name]=(out.sklopi[name]||0)+1;
  let got;try{got=preveriKvadratneIntervale(input);}catch(e){out.errors.push({name,error:String(e)});return;}
  if(Object.hasOwn(out,got.diagnostika))out[got.diagnostika]++;
  if(got.diagnostika!==expected||!Array.isArray(got.dokazi)||got.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(got,k))||
    Object.entries(details).some(([p,v])=>v!==got[p]))out.errors.push({name,input,expected,got});
  return got;
 }
 function check(name,a,b,c,relacija,intervali,e,extra={}){
  return run(name,JSON.stringify({a:String(a),b:String(b),c:String(c),relacija,obmocje:"R",intervali,...extra}),e);
 }
 const truth=(rel,p)=>({eq:p===0,ne:p!==0,lt:p<0,le:p<=0,gt:p>0,ge:p>=0})[rel];
 // Ločen orakelj: celoštevilsko ovrednotenje P(n/2)*4; za celoštevilčne
 // meje -3..3 mreža vsebuje vsako mejo in vsako odprto območje.
 const member=(iv,n)=>iv.some(t=>{
  const l=t.levo===null?null:2*Number(t.levo.p),r=t.desno===null?null:2*Number(t.desno.p);
  return (l===null||n>l||n===l&&t.zaprtoLevo)&&(r===null||n<r||n===r&&t.zaprtoDesno);
 });
 const candidates=[[],all];
 for(let l=-3;l<=3;l++){
  const L=k(l);candidates.push([point(L)],[i(null,L)],[i(null,L,false,true)],[i(L,null)],[i(L,null,true,false)]);
  for(let r=l+1;r<=3;r++){
   const U=k(r);
   for(const lc of [false,true])for(const rc of [false,true])candidates.push([i(L,U,lc,rc)],[i(null,L,false,lc),i(U,null,rc,false)]);
   candidates.push([point(L),point(U)],[i(null,L),i(L,U),i(U,null)]);
  }
 }
 for(const a of [-2,1])for(const l of [-2,0,2])for(const r of [-2,0,2].filter(v=>v>=l))for(const rel of rs){
  const b=-a*(l+r),c=a*l*r;
  for(const iv of candidates){
   let loss=false,extra=false;
   for(let n=-8;n<=8;n++){
    const expected=truth(rel,a*n*n+2*b*n+4*c),actual=member(iv,n);
    loss||=expected&&!actual;extra||=!expected&&actual;
   }
   const o=check("celoštevilske meje",a,b,c,rel,iv,loss||extra?"ne_drzi":"drzi");
   if(o?.diagnostika!=="brez_sodbe"&&((o?.manjka?.length>0)!==loss||(o?.dodatne?.length>0)!==extra))out.errors.push({name:"smer razlike",a,b,c,rel,iv,o});
  }
 }
 // Konstante, linearne degeneracije, negativna diskriminanta.
 for(const a of [-2,0,1])for(const b of [-2,0,2])for(const c of [-2,0,2])for(const rel of rs){
  if(a!==0&&b!==0)continue;
  if(a!==0&&c*a<0)continue; // morebitne iracionalne meje so ločeno spodaj
  for(const iv of [[],all,[point(k(0))],[i(null,k(0))],[i(k(0),null,true,false)],[i(null,k(0)),i(k(0),null)]]){
   // pri izbranih parametrih so morebitne ničle celoštevilske (-1,0,1).
   let loss=false,extra=false;for(let n=-8;n<=8;n++){const e=truth(rel,a*n*n+2*b*n+4*c),v=member(iv,n);loss||=e&&!v;extra||=!e&&v;}
   check("degeneracije",a,b,c,rel,iv,loss||extra?"ne_drzi":"drzi");
  }
 }
 // Iz znanega razcepa a*((x-p)^2-q^2*d), d ni popoln kvadrat.
 for(const a of [-3,2])for(const p of [-2,0,3])for(const q of [1,2])for(const d of [2,3,5,7]){
  const b=-2*a*p,c=a*(p*p-q*q*d),L=k(p,-q,d),U=k(p,q,d),L2=k(p,-1,q*q*d),U2=k(p,1,q*q*d);
  const inside=[i(L,U)],insideClosed=[i(L2,U2,true,true)],outside=[i(null,L2),i(U2,null)],outsideClosed=[i(null,L,false,true),i(U,null,true,false)];
  check("iracionalne meje",a,b,c,"eq",[point(L2),point(U)],"drzi");
  check("iracionalne meje",a,b,c,"ne",[...outside,i(L,U)],"drzi");
  check("iracionalne meje",a,b,c,a>0?"lt":"gt",inside,"drzi");
  check("iracionalne meje",a,b,c,a>0?"le":"ge",insideClosed,"drzi");
  check("iracionalne meje",a,b,c,a>0?"gt":"lt",outside,"drzi");
  check("iracionalne meje",a,b,c,a>0?"ge":"le",outsideClosed,"drzi");
  check("iracionalne meje",a,b,c,a>0?"le":"ge",inside,"ne_drzi");
  check("iracionalne meje",a,b,c,a>0?"lt":"gt",insideClosed,"ne_drzi");
  check("iracionalne meje",a,b,c,"eq",[point(L),point(L2)],"ne_drzi");
  check("iracionalne meje",a,b,c,a>0?"lt":"gt",[i(L,k(p),false,true),i(k(p),U)],"drzi");
 }
 // Različna radikanda, racionalni zamik, prekrivanje in skoraj enake meje.
 check("primerjalnik",0,0,0,"eq",[i(null,k(0,1,2),false,true),i(k(0,1,3),null)],"ne_drzi");
 check("primerjalnik",0,0,0,"eq",[i(null,k(0,1,3)),i(k(0,1,2),null)],"drzi");
 check("primerjalnik",0,0,0,"eq",[i(null,k(1,1,2)),i(k(0,1,5),null)],"drzi"); // 1+√2>√5
 check("primerjalnik",0,0,0,"eq",[i(null,k(1,1,2)),i(k(0,1,6),null)],"ne_drzi");
 check("primerjalnik",0,0,0,"eq",[i(null,k(0,1,2)),i(k(0,1,2),null)],"ne_drzi");
 check("primerjalnik",0,0,0,"eq",[i(null,k(0,1,2),false,true),i(k(0,1,2),null)],"drzi");
 check("primerjalnik",1,0,-2,"eq",[point(k(0,1,2)),point(k(0,-1,"200000000000000001/100000000000000000"))],"ne_drzi");
 check("ulomki","1/2","1/30","-1/15","lt",[i(k("-2/5"),k("1/3"))],"drzi");
 check("ulomki",1,"-2/3","-1/9","le",[i(k("1/3","-1/3",2),k("1/3",1,"2/9"),true,true)],"drzi");
 for(const bad of [null,{},[],i(k(2),k(1)),i(k(1),k(1)),i(null,k(1),true,false),i(k(1),null,false,true),i(k(0,0,-1),null),i(k("1/0"),null),{...i(null,null),izid:"dokazano"}])
  check("neveljavno",1,0,-1,"lt",[bad],"brez_sodbe");
 check("neveljavno",1,0,-1,"lt",[],"brez_sodbe",{obmocje:"C"});
 check("neveljavno",1,0,-1,"lt",[],"brez_sodbe",{obmocje:"x>0"});
 check("neveljavno",1,0,-1,"foo",[],"brez_sodbe");
 check("neveljavno",1,0,-1,"lt",Array(17).fill(i(null,null)),"brez_sodbe");
 for(const bad of ["{","null","[]","{}",null," ".repeat(8193)])run("neveljavno",bad,"brez_sodbe");
 return out;
}
const result=testIntervale();
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
