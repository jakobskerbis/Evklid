// node lean/jedro-matura-vr-kvadratne-resitve.test.mjs
import { preveriKvadratneResitve } from './jedro-matura-vr-kvadratne-resitve.mjs';
function testKvadratne(){
 const Q=(p,q=0,d=0)=>({p:String(p),q:String(q),d:String(d)});
 const out={total:0,drzi:0,ne_drzi:0,brez_sodbe:0,errors:[]};
 function run(name,input,e,oracle=null){
  out.total++;
  const r=preveriKvadratneResitve(input);
  if(r.diagnostika!==e||!Array.isArray(r.dokazi)||r.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(r,k))||oracle&&!oracle(r))out.errors.push({name,input,e,r});
  if(Object.hasOwn(out,r.diagnostika))out[r.diagnostika]++;
 }
 function check(name,a,b,c,k,e,oracle=null,extra={}){
  run(name,JSON.stringify({a:String(a),b:String(b),c:String(c),obmocje:"R",resitve:{tip:"koncna",kandidati:k},...extra}),e,oracle);
 }
 // Neodvisni orakelj iz faktorizacije a*(x-u)*(x-v).
 for(const a of [-3,-1,1,2])for(let u=-4;u<=4;u++)for(let v=u;v<=4;v++){
  const b=-a*(u+v),c=a*u*v,ks=u===v?[Q(u)]:[Q(u),Q(v)],exp=u===v?"ena":"dve";
  check("vse ničle",a,b,c,ks,"drzi",r=>r.pricakovano===exp&&r.manjka.length===0&&r.dodatne.length===0);
  check("prazna",a,b,c,[],"ne_drzi",r=>r.manjka.length===ks.length);
  check("tuja",a,b,c,[...ks,Q(v+1)],"ne_drzi",r=>r.dodatne.length===1&&r.dodatne[0]===ks.length&&r.manjka.length===0);
  check("ponovljena",a,b,c,[...ks,Q(u)],"drzi",r=>r.podvojene.length===1&&r.manjka.length===0);
  if(u!==v){
   check("manjka desna",a,b,c,[Q(u)],"ne_drzi",r=>r.manjka.join()==="desno_od_temena");
   check("manjka leva",a,b,c,[Q(v),Q(v)],"ne_drzi",r=>r.manjka.join()==="levo_od_temena"&&r.podvojene.join()==="1");
  }
 }
 // a*((x-h)^2-d)=0 za neskladne radikande, tudi enakovredne predstavitve.
 for(const a of [-2,1,3])for(const h of [-3,0,2])for(const d of [2,3,5,6,7,10,11,13]){
  const b=-2*a*h,c=a*(h*h-d),l=Q(h,-1,d),u=Q(h,1,d);
  check("iracionalna oba",a,b,c,[l,u],"drzi",r=>r.pricakovano==="dve");
  check("iracionalna samo desna",a,b,c,[u],"ne_drzi",r=>r.manjka.join()==="levo_od_temena");
  check("enaka desna veja",a,b,c,[u,Q(h,"1/2",4*d)],"ne_drzi",r=>r.podvojene.join()==="1"&&r.manjka.join()==="levo_od_temena");
  check("nasprotni predznak q",a,b,c,[Q(h,"-1/3",9*d),u],"drzi");
  check("napačen radikand",a,b,c,[l,Q(h,1,d+1)],"ne_drzi",r=>r.dodatne.join()==="1"&&r.manjka.join()==="desno_od_temena");
 }
 // Negativna diskriminanta iz a*((x-h)^2+d).
 for(const a of [-2,1,3])for(const h of [-2,0,3])for(const d of [1,2,5]){
  check("brez realnih",a,-2*a*h,a*(h*h+d),[],"drzi",r=>r.pricakovano==="prazna");
  check("lažna realna",a,-2*a*h,a*(h*h+d),[Q(h)],"ne_drzi",r=>r.dodatne.join()==="0");
 }
 for(const b of [-3,-1,1,2])for(const x of [-3,0,2]){
  check("linearna",0,b,-b*x,[Q(x)],"drzi");
  check("linearna napačna",0,b,-b*x,[Q(x+1)],"ne_drzi",r=>r.manjka.join()==="edina"&&r.dodatne.join()==="0");
 }
 const hand=[
  ["vse",0,0,0,[],"drzi",r=>r.pricakovano==="vse",{resitve:{tip:"vse",kandidati:[]}}],
  ["končno namesto vseh",0,0,0,[Q(1)],"ne_drzi",r=>r.manjka.join()==="vse_realne"],
  ["vse namesto prazne",0,0,2,[],"ne_drzi",r=>r.trditev_vse_napacna,{resitve:{tip:"vse",kandidati:[]}}],
  ["konstantna protislovna",0,0,2,[],"drzi"],
  ["racionalni koeficienti","1/2","-3/2",1,[Q(1),Q(2)],"drzi"],
  ["racionalni radikand",2,0,-1,[Q(0,1,"1/2"),Q(0,"-1/2",2)],"drzi"],
  ["popolni kvadrat",1,0,-4,[Q(0,1,4),Q(-2)],"drzi"],
  ["dvojna ničla alternativno",1,-4,4,[Q(0,1,4),Q(2)],"drzi",r=>r.podvojene.join()==="1"],
  ["kvadrat racionalnega ulomka",4,0,-1,[Q(0,1,"1/4"),Q("-1/2")],"drzi"],
  ["približek ni koren",1,0,-2,[Q(0,-1,2),Q("141421356/100000000")],"ne_drzi",r=>r.dodatne.join()==="1"],
  ["negativni radikand tudi pri q=0",1,0,-1,[Q(1,0,-1)],"brez_sodbe"],
  ["neznano območje",1,0,-1,[Q(1),Q(-1)],"brez_sodbe",null,{obmocje:"C"}],
  ["neveljaven ulomek",1,0,-1,[Q("1/0")],"brez_sodbe"],
  ["prevelika lista",1,0,-1,Array(17).fill(Q(1)),"brez_sodbe"],
  ["neveljavni koeficient","1e3",0,-1,[],"brez_sodbe"],
  ["dodaten atribut",1,0,-1,[{...Q(1),holds:true}],"brez_sodbe"]
 ];
 for(const h of hand)check(...h);
 for(const bad of ["{","null","[]","{}",null," ".repeat(8193)])run("neveljaven JSON",bad,"brez_sodbe");
 return out;
}
const result=testKvadratne();
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
