// Samostojni dodatni računski preizkusi kvadratnega preverjevalnika.
// node lean/jedro-matura-vr-kvadratne-adversarial.test.mjs
import { preveriKvadratneResitve } from './jedro-matura-vr-kvadratne-resitve.mjs';
function testKvadratneAdversarial(){
 const out={total:0,drzi:0,ne_drzi:0,brez_sodbe:0,napake:[],sklopi:{}};
 const k=(p,q=0,d=0)=>({p:String(p),q:String(q),d:String(d)});
 const finite=kandidati=>({tip:"koncna",kandidati});
 const all={tip:"vse",kandidati:[]};
 function check(sklop,a,b,c,r,expected,extra={},details={}){
  const v={a:String(a),b:String(b),c:String(c),obmocje:"R",resitve:r,...extra};
  run(sklop,JSON.stringify(v),expected,details);
 }
 function run(sklop,input,expected,details={}){
  out.total++;out.sklopi[sklop]=(out.sklopi[sklop]||0)+1;
  let got;try{got=preveriKvadratneResitve(input);}catch(e){out.napake.push({sklop,error:String(e)});return;}
  if(Object.hasOwn(out,got.diagnostika))out[got.diagnostika]++;
  if(got.diagnostika!==expected||!Array.isArray(got.dokazi)||got.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(got,k))||
   Object.entries(details).some(([key,val])=>JSON.stringify(got[key])!==JSON.stringify(val)))out.napake.push({sklop,input,expected,details,got});
 }
 // Iz znanih racionalnih faktorjev a*(x-r)*(x-s); ne iz diskriminante.
 for(const a of [-5,-2,1,3])for(let r=-6;r<=6;r++)for(let s=r;s<=6;s++){
  const b=-a*(r+s),c=a*r*s,roots=r===s?[k(r)]:[k(r),k(s)],kind=r===s?"ena":"dve";
  check("racionalni",a,b,c,finite(roots),"drzi",{},{pricakovano:kind,manjka:[],dodatne:[],podvojene:[]});
  check("racionalni",a,b,c,finite([...roots].reverse()),"drzi",{},{pricakovano:kind});
  check("racionalni",a,b,c,finite([...roots,k(r)]),"drzi",{},{podvojene:[roots.length]});
  check("racionalni",a,b,c,finite([...roots,k(s+1)]),"ne_drzi",{},{dodatne:[roots.length],manjka:[]});
  check("racionalni",a,b,c,finite(roots.slice(0,-1)),"ne_drzi",{},{manjka:[r===s?"edina":"desno_od_temena"],dodatne:[]});
  check("racionalni",a,b,c,finite([]),"ne_drzi",{},{pricakovano:kind});
  check("racionalni",a,b,c,all,"ne_drzi",{},{trditev_vse_napacna:true});
 }
 // Iz identitete a*((x-p)^2-q^2*d). d ni popoln kvadrat.
 for(const a of [-3,2])for(const p of [-4,-1,0,2,5])for(const q of [1,2,3])for(const d of [2,3,5,6,7,10,11,13]){
  const b=-2*a*p,c=a*(p*p-q*q*d),lo=k(p,-q,d),hi=k(p,q,d);
  check("iracionalni",a,b,c,finite([lo,hi]),"drzi",{},{pricakovano:"dve",manjka:[],dodatne:[]});
  check("iracionalni",a,b,c,finite([hi,k(p,1,q*q*d),lo]),"drzi",{},{podvojene:[1]});
  check("iracionalni",a,b,c,finite([lo,k(p,-1,q*q*d)]),"ne_drzi",{},{podvojene:[1],manjka:["desno_od_temena"]});
  check("iracionalni",a,b,c,finite([hi]),"ne_drzi",{},{manjka:["levo_od_temena"]});
  check("iracionalni",a,b,c,finite([lo,hi,k(p)]),"ne_drzi",{},{dodatne:[2]});
  check("iracionalni",a,b,c,finite([lo,k(p,q,d+1)]),"ne_drzi",{},{dodatne:[1],manjka:["desno_od_temena"]});
 }
 // a*((x-p)^2+d) nikoli nima realnih ničel, tudi za a<0.
 for(const a of [-4,-1,1,3])for(const p of [-3,0,2])for(const d of [1,2,5]){
  const b=-2*a*p,c=a*(p*p+d);
  check("brez_realnih",a,b,c,finite([]),"drzi",{},{pricakovano:"prazna"});
  check("brez_realnih",a,b,c,finite([k(p),k(p,1,d)]),"ne_drzi",{},{dodatne:[0,1]});
  check("brez_realnih",a,b,c,all,"ne_drzi");
 }
 for(const b of [-3,-1,1,2])for(const c of [-4,0,3]){
  const x=b>0?k((-c)+"/"+b):k(c+"/"+(-b));
  check("degeneracije",0,b,c,finite([x]),"drzi",{},{pricakovano:"ena"});
  check("degeneracije",0,b,c,finite([]),"ne_drzi",{},{manjka:["edina"]});
  check("degeneracije",0,b,c,all,"ne_drzi");
 }
 check("degeneracije",0,0,0,all,"drzi",{},{pricakovano:"vse"});
 check("degeneracije",0,0,0,finite([k(0),k(1)]),"ne_drzi",{},{manjka:["vse_realne"]});
 check("degeneracije",0,0,1,finite([]),"drzi",{},{pricakovano:"prazna"});
 check("degeneracije",0,0,1,finite([k(0)]),"ne_drzi",{},{dodatne:[0]});
 // Netrivialni racionalni koeficienti: (1/2)*(x-1/3)*(x+2/5).
 check("ulomki","1/2","1/30","-1/15",finite([k("1/3"),k("-2/5")]),"drzi");
 // (x-1/3)^2-2/9; isti iracionalni koren v dveh predstavitvah.
 check("ulomki",1,"-2/3","-1/9",finite([k("1/3","-1/3",2),k("1/3",1,"2/9")]),"drzi");
 check("ulomki",1,"-2/3","-1/9",finite([k("1/3","1/3",2),k("1/3",1,"2/9")]),"ne_drzi",{},{podvojene:[1],manjka:["levo_od_temena"]});
 check("ulomki",1,0,-1,finite([k(0,2,"1/4"),k(0,-2,"1/4")]),"drzi");
 check("ulomki",1,0,0,finite([k(0,17,0)]),"drzi");
 check("ulomki",1,0,0,finite([k(0,0,11)]),"drzi");
 check("ulomki",1,0,-2,finite([k(0,1,2),k(0,-1,"200000000000000001/100000000000000000")]),"ne_drzi");
 for(const bad of [null,[],{},k(0,0,-1),k(0,1,-1),k("1/0"),k("1.0"),{...k(1),izid:"dokazano"}])
  check("neveljavno",1,0,-1,finite([bad]),"brez_sodbe");
 check("neveljavno",1,0,-1,finite([k(1),k(-1)]),"brez_sodbe",{obmocje:"C"});
 check("neveljavno",1,0,-1,finite([k(1),k(-1)]),"brez_sodbe",{obmocje:"x>0"});
 check("neveljavno",1,0,-1,{tip:"vse",kandidati:[k(1)]},"brez_sodbe");
 check("neveljavno",1,0,-1,finite(Array.from({length:17},()=>k(1))),"brez_sodbe");
 check("neveljavno",1,0,-1,finite([]),"brez_sodbe",{a:"1/0"});
 check("neveljavno",1,0,-1,finite([]),"brez_sodbe",{dokaz:"fake"});
 for(const bad of ["{","null","[]","{}",null," ".repeat(8193)])run("neveljavno",bad,"brez_sodbe");
 return out;
}
const result=testKvadratneAdversarial();
console.log(JSON.stringify(result,null,2));
if(result.napake.length)process.exitCode=1;
