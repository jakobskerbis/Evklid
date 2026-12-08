// Enotni senčni vmesnik. Noben izid ni produkcijski PV status ali Lean dokaz.
// Zunanja pogodba JSON {verzija:1,vrsta,vhod}; vrste so izrecne, ne ugibamo.
// Register in Lean izvor sta zaupanja vredna lokalna vira ob inicializaciji.
import { ustvariSencniAdapter } from './jedro-matura-vr-adapter.mjs';
import { preveriAfiniKorak } from './jedro-matura-vr-afini-korak.mjs';
import { preveriKvadratneResitve } from './jedro-matura-vr-kvadratne-resitve.mjs';
import { preveriIzvirneIntervale } from './jedro-matura-vr-domena-ast.mjs';
import { preveriPeriodicneResitve, preveriTrigInterval } from './jedro-matura-vr-trig-periodicnost.mjs';
import { preveriAnalizo } from './jedro-matura-vr-analiza-adapter.mjs';
import {veljavenAnaliticniIzid} from './jedro-matura-vr-analiza-izid.mjs';
import { preveriEksponentnoTrigAnalizo } from './jedro-matura-vr-eksponentno-trig-analiza.mjs';
const keys=(o,...k)=>o!==null&&typeof o==="object"&&!Array.isArray(o)&&Object.keys(o).length===k.length&&k.every(x=>Object.hasOwn(o,x));
const unknown=razlog=>({diagnostika:"brez_sodbe",razlog,dokazi:[]});
// JSON.parse sam prepiše ponovljene ključe. Zavrnemo dvoumne ovojnice in
// tudi podvojene ključe znotraj AST (vključno z ubežnimi zapisi imen).
function strictParse(s){
 const obj=JSON.parse(s);
 const tokens=s.match(/"(?:\\.|[^"\\])*"|[{}\[\]:,]|[^\s{}\[\]:,"]+/g)||[];
 const stack=[];
 for(let i=0;i<tokens.length;i++){
  const t=tokens[i];
  if(t==="{")stack.push(new Set());
  else if(t==="[")stack.push(null);
  else if(t==="}"||t==="]")stack.pop();
  else if(t[0]==='"'&&tokens[i+1]===":"){
   const set=stack.at(-1),key=JSON.parse(t);
   if(!set||set.has(key))throw Error("podvojen kljuc");
   set.add(key);
  }
  if(stack.length>32)throw Error("prevelika globina");
 }
 return obj;
}
const forbidden=new Set(["holds","how","complete","izid","dokaz","lean_izrek","statusTrditve","odobreno_za_runtime"]);
function safeOutput(t,d=0){
 if(d>24)throw Error("izid");
 if(typeof t==="number"&&!Number.isFinite(t))throw Error("nefinite number");
 if(t===null||typeof t!=="object")return;
 for(const [k,v] of Object.entries(t)){
  if(forbidden.has(k)||k==="dokazi"&&(!Array.isArray(v)||v.length))throw Error("neupravicen dokaz");
  safeOutput(v,d+1);
 }
}
export function ustvariMatematicnoJedro(registryJson,leanSource){
 const arithmetic=ustvariSencniAdapter(registryJson,leanSource);
 const routes=Object.freeze({
  racun:arithmetic.preveri,
  afini_korak:json=>{
   const x=JSON.parse(json);
   if(!keys(x,"prej","potem","neznanka","obmocje")||x.obmocje!=="R")return unknown("nepodprto_obmocje");
   // Starejša interna pogodba afinega motorja uporablja prazen niz za R.
   return preveriAfiniKorak(JSON.stringify({...x,obmocje:""}));
  },
  kvadratne_resitve:preveriKvadratneResitve,
  intervali:preveriIzvirneIntervale,
  trig_periodicno:preveriPeriodicneResitve,
  trig_interval:preveriTrigInterval,
  identiteta:json=>{const x=JSON.parse(json);if(!keys(x,"izraz","odgovor","neznanka","obmocje")||x.obmocje!=="R")return unknown("nepodprta_identiteta");const input=JSON.stringify({vrsta:"identiteta",...x});const got=preveriEksponentnoTrigAnalizo(input);return veljavenAnaliticniIzid("eksponentno_trig","identiteta",got,input)?got:unknown("neveljaven_izid_motorja");},
  analiza:preveriAnalizo
 });
 function preveri(json){
  if(typeof json!=="string"||json.length>8192)return unknown("neveljaven_vhod");
  try{
   const x=strictParse(json);
   if(!keys(x,"verzija","vrsta","vhod")||x.verzija!==1||typeof x.vrsta!=="string"||!Object.hasOwn(routes,x.vrsta)||!x.vhod||typeof x.vhod!=="object"||Array.isArray(x.vhod))return unknown("nepodprta_pogodba");
   const got=routes[x.vrsta](JSON.stringify(x.vhod));
   if(!got||!["drzi","ne_drzi","brez_sodbe"].includes(got.diagnostika)||!Array.isArray(got.dokazi)||got.dokazi.length)return unknown("neveljaven_izid");
   safeOutput(got);
   const {diagnostika,dokazi,...podrobnosti}=got;
   return {diagnostika,vrsta:x.vrsta,verzija:1,podrobnosti,dokazi:[]};
  }catch{return unknown("nepodprt_ali_neveljaven_vhod");}
 }
 return Object.freeze({preveri,verzija:1,vrste:Object.freeze(Object.keys(routes)),racunskeDruzine:arithmetic.steviloDruzin});
}
