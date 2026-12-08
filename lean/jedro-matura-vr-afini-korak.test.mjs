// node lean/jedro-matura-vr-afini-korak.test.mjs
import { preveriAfiniKorak } from './jedro-matura-vr-afini-korak.mjs';
function testAfini(){
 const N=v=>({op:"rat",vrednost:String(v)}),X={op:"var",ime:"x"},O=(op,...args)=>({op,args});
 const p=(a,b,op)=>O(op,O("add",O("mul",N(a),X),N(b)),N(0));
 const out={total:0,drzi:0,ne_drzi:0,brez_sodbe:0,errors:[]};
 function check(name,prej,potem,e,extra={},oracle=null){
  const input={prej,potem,neznanka:"x",obmocje:"",...extra};
  run(name,JSON.stringify(input),e,oracle);
 }
 function run(name,input,e,oracle=null){
  out.total++;
  const r=preveriAfiniKorak(input);
  if(r.diagnostika!==e||!Array.isArray(r.dokazi)||r.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(r,k)))out.errors.push({name,input,e,r});
  if(Object.hasOwn(out,r.diagnostika))out[r.diagnostika]++;
  if(oracle&&!oracle(r))out.errors.push({name:"napačna smer ali priča",input,r});
 }
 // Neodvisni orakelj na izrecno zgrajenih tipih množic. Meje so cela števila,
 // zato sta tip in meja enoličen opis; to ni vzorčenje točk.
 const sets=[{k:"vse",v:O("eq",N(0),N(0))},{k:"prazna",v:O("eq",N(0),N(1))}];
 const rs=["eq","ne","lt","le","gt","ge"],rev={eq:"eq",ne:"ne",lt:"gt",le:"ge",gt:"lt",ge:"le"};
 for(const root of [-3,-1,0,1,3])for(const k of rs)sets.push({k,root,v:O(k,X,N(root))});
 for(const s of sets)for(const t of sets)for(const scale of [-3,-1,1,2]){
  const lhs=s.root===undefined?(s.k==="vse"?p(0,0,"eq"):p(0,scale,"eq")):p(scale,-scale*s.root,scale<0?rev[s.k]:s.k);
  // Neodvisni orakelj: mreža vsebuje vsako celo mejo in vsaj eno točko
  // vsakega odprtega območja izbranih petih celih mej.
  function member(set,n,d=1n){
   if(set.k==="vse")return true;if(set.k==="prazna")return false;
   const a=n-BigInt(set.root)*d;
   return {eq:a===0n,ne:a!==0n,lt:a<0n,le:a<=0n,gt:a>0n,ge:a>=0n}[set.k];
  }
  let loss=false,extra=false;
  for(let n=-8n;n<=8n;n++){const a=member(s,n,2n),b=member(t,n,2n);loss||=a&&!b;extra||=!a&&b;}
  function witness(v,lost){
   if(typeof v!=="string")return false;
   try{
    const parts=v.split("/");if(parts.length>2||parts.some(p=>!p.length))return false;
    const n=BigInt(parts[0]),den=parts.length===2?BigInt(parts[1]):1n;
    if(den<=0n)return false;
    return lost?member(s,n,den)&&!member(t,n,den):!member(s,n,den)&&member(t,n,den);
   }catch{return false;}
  }
  const rel=loss?(extra?"neprimerljivi":"zozitev"):(extra?"razsiritev":"enaki");
  check("mnozici",lhs,t.v,s.k===t.k&&s.root===t.root?"drzi":"ne_drzi",{},r=>
   r.razmerje===rel&&(loss?witness(r.izgubljena,true):r.izgubljena===null)&&(extra?witness(r.dodatna,false):r.dodatna===null));
 }
 // Izčrpni ničelni koeficient za vseh šest relacij in tri predznake.
 for(const b of [-2,0,2])for(const k of rs){
  const truth={eq:b===0,ne:b!==0,lt:b<0,le:b<=0,gt:b>0,ge:b>=0}[k];
  check("nicelni koeficient",p(0,b,k),sets[truth?0:1].v,"drzi");
  check("nicelni koeficient napacno",p(0,b,k),sets[truth?1:0].v,"ne_drzi");
 }
 const hand=[
  ["ulomki",O("eq",O("add",O("mul",N("1/3"),X),N("1/2")),N(1)),O("eq",X,N("3/2")),"drzi"],
  ["ulomki in predznak",O("le",O("div",X,N("-2/3")),N(3)),O("ge",X,N(-2)),"drzi"],
  ["negacija",O("gt",O("neg",X),N(3)),O("lt",X,N(-3)),"drzi"],
  ["obe strani",O("eq",O("add",O("mul",N(2),X),N(4)),O("sub",X,N(1))),O("eq",X,N(-5)),"drzi"],
  ["odprta/zaprta meja",O("gt",X,N(1)),O("ge",X,N(1)),"ne_drzi"],
  ["razlicni racionalni meji",O("eq",X,N("1/3")),O("eq",X,N("333/1000")),"ne_drzi"],
  ["enaki meji",O("eq",X,N("6/8")),O("eq",X,N("3/4")),"drzi"],
  ["oklepi",O("eq",O("mul",N(2),O("add",X,N(3))),N(10)),O("eq",X,N(2)),"drzi"],
  ["iznicenje",O("eq",O("sub",X,X),N(0)),sets[0].v,"drzi"],
  ["konstanten imenovalec",O("eq",O("div",X,O("add",N(1),N(2))),N(3)),O("eq",X,N(9)),"drzi"],
  ["nic v imenovalcu",O("eq",O("div",X,N(0)),N(0)),sets[0].v,"brez_sodbe"],
  ["izvirna domena",O("eq",O("div",X,X),N(1)),sets[0].v,"brez_sodbe"],
  ["izvirna domena krat nic",O("eq",O("mul",N(0),O("div",N(1),X)),N(0)),sets[0].v,"brez_sodbe"],
  ["nelinearen produkt",O("eq",O("mul",X,X),N(1)),O("eq",X,N(1)),"brez_sodbe"],
  ["druga neznanka",O("eq",{op:"var",ime:"y"},N(1)),O("eq",X,N(1)),"brez_sodbe"],
  ["koren",O("eq",O("sqrt",X),N(1)),O("eq",X,N(1)),"brez_sodbe"],
  ["neznana relacija",O("or",O("eq",X,N(1)),O("eq",X,N(2))),O("eq",X,N(1)),"brez_sodbe"],
  ["nedovoljen atribut",{...O("eq",X,N(1)),izid:"dokazano"},O("eq",X,N(1)),"brez_sodbe"],
  ["neveljaven ulomek",O("eq",X,N("1/0")),O("eq",X,N(1)),"brez_sodbe"],
  ["neveljaven tip",O("eq",{op:{toString:0}},N(1)),O("eq",X,N(1)),"brez_sodbe"]
 ];
 for(const [name,a,b,e] of hand)check(name,a,b,e);
 check("omejeno obmocje",O("eq",X,N(1)),O("eq",X,N(1)),"brez_sodbe",{obmocje:"x>0"});
 check("neznanka ni niz",O("eq",X,N(1)),O("eq",X,N(1)),"brez_sodbe",{neznanka:1});
 let deep=X;for(let i=0;i<12;i++)deep=O("neg",deep);
 check("globina",O("eq",deep,N(1)),O("eq",X,N(1)),"brez_sodbe");
 for(const bad of ["{","null","[]","{}",null," ".repeat(8193)])run("neveljaven vhod",bad,"brez_sodbe");
 return out;
}
const result=testAfini();
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
