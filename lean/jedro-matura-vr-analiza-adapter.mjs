// Enotni senčni analitični adapter. Ne izdaja produkcijskih PV dokazov.
// Polna družina primitivnih funkcij le na povezanem nepraznem odprtem intervalu.
// Zapis družine: F(x) + C, C + F(x), F(x) - C, C - F(x) ali C;
// parameter je izrecno kvantificiran po R. Ni ugibanja o pomenu črke C.
import { omejenaRacionalnaOrodja } from './jedro-matura-vr-omejena-racionalna.mjs';
import { preveriPolinomskoAnalizo } from './jedro-matura-vr-polinomska-analiza.mjs';
import { preveriVeriznoAnalizo } from './jedro-matura-vr-verizna-analiza.mjs';
import { preveriEksponentnoTrigAnalizo } from './jedro-matura-vr-eksponentno-trig-analiza.mjs';
import { preveriRacionalnoLogAnalizo } from './jedro-matura-vr-racionalno-log-analiza.mjs';
import { veljavenAnaliticniIzid } from './jedro-matura-vr-analiza-izid.mjs';
const R=omejenaRacionalnaOrodja();
const keys=(o,...k)=>o!==null&&typeof o==="object"&&!Array.isArray(o)&&Object.keys(o).length===k.length&&k.every(x=>Object.hasOwn(o,x));
const literal=/^-?\d{1,18}(?:\/[1-9]\d{0,17})?$/;
const unknown=(razlog="nepodprt_ali_neveljaven_vhod")=>({diagnostika:"brez_sodbe",razlog,dokazi:[]});
const N=v=>({op:"rat",vrednost:v});
const isVar=(t,name)=>keys(t,"op","ime")&&t.op==="var"&&t.ime===name;
function domain(o){
 if(o==="R")return {levo:null,desno:null};
 if(!keys(o,"levo","desno"))throw Error("domena");
 for(const v of [o.levo,o.desno])if(v!==null&&(typeof v!=="string"||!literal.test(v)))throw Error("meja");
 if(o.levo!==null&&o.desno!==null){const l=R.read(o.levo),h=R.read(o.desno);if(l[0]*h[1]>=h[0]*l[1])throw Error("prazna domena");}
 return o;
}
function contains(t,name,d=0){
 if(d>12||!t||typeof t!=="object")throw Error("AST");
 if(t.op==="var"&&t.ime===name)return true;
 return Array.isArray(t.args)&&t.args.some(a=>contains(a,name,d+1));
}
function family(t,name){
 if(isVar(t,name))return {base:N("0"),free:true};
 if(keys(t,"op","args")&&["add","sub"].includes(t.op)&&Array.isArray(t.args)&&t.args.length===2){
  const [a,b]=t.args;
  if(isVar(b,name)&&!contains(a,name))return {base:a,free:true};
  if(isVar(a,name)&&!contains(b,name))return {base:t.op==="sub"?{op:"neg",args:[b]}:b,free:true};
 }
 if(contains(t,name))throw Error("nepodprta druzina");
 return {base:t,free:false};
}
// Vse motorje vprašamo v njihovem dovoljenem obsegu. Neskladje pomeni varno
// odpoved. Globalna enakost oziroma neenakost podprtih analitičnih funkcij
// velja tudi kot enakost oziroma neenakost na vsakem nepraznem odprtem intervalu.
function dispatch(x,o,engines){
 const base={vrsta:x.vrsta,izraz:x.izraz,odgovor:x.odgovor,neznanka:x.neznanka};
 const global=JSON.stringify({...base,obmocje:"R",...(x.vrsta==="doloceni"?{meji:x.meji}:{})});
 const calls=[["polinomski",engines.polinomski,global]];
 if(x.vrsta!=="doloceni")calls.push(["eksponentno_trig",engines.eksponentno_trig,global],["racionalno_log",engines.racionalno_log,JSON.stringify({...base,obmocje:o})]);
 const results=[];
 for(const [name,fn,input] of calls){
  const got=fn(input);
  if(!veljavenAnaliticniIzid(name,x.vrsta,got,input))return unknown("neveljaven_izid_motorja");
  if(got.diagnostika!=="brez_sodbe")results.push({name,got});
 }
 // Fallback only for total analytic functions. Their nonidentity on R
 // implies nonidentity on every nonempty open interval (identity theorem).
 if(!results.length&&x.vrsta!=="doloceni"){
  const got=engines.verizni(global);
  if(!veljavenAnaliticniIzid("verizni",x.vrsta,got,global))return unknown("neveljaven_izid_motorja");
  if(got.diagnostika!=="brez_sodbe")results.push({name:"verizni",got});
 }
 if(!results.length)return unknown("noben_motor_ne_presodi");
 if(results.some(r=>r.got.diagnostika!==results[0].got.diagnostika))return unknown("neskladje_motorjev");
 return {diagnostika:results[0].got.diagnostika,motorji:results.map(r=>r.name),obseg:x.vrsta==="doloceni"?"usmerjeni_doloceni_integral_R":x.vrsta==="odvod"?"enakost_odvoda_na_obmocju":"posamezna_primitivna_na_obmocju",obmocje:x.obmocje,...(x.vrsta==="primitivna"?{popolnostDruzine:"ni_presojana"}:{}),...(x.vrsta==="doloceni"?{vrednost:results[0].got.vrednost,razlikaKoeficientov:results[0].got.razlikaKoeficientov}:{}),dokazi:[]};
}
const defaultEngines=Object.freeze({polinomski:preveriPolinomskoAnalizo,eksponentno_trig:preveriEksponentnoTrigAnalizo,racionalno_log:preveriRacionalnoLogAnalizo,verizni:preveriVeriznoAnalizo});
export function preveriAnalizo(json){return dispatchRequest(json,defaultEngines);}
// Offline fault-injection seam. Not reachable from JSON or public runtime.
export function preveriAnalizoTest(json,engines){return dispatchRequest(json,engines);}
function dispatchRequest(json,engines){
 if(typeof json!=="string"||json.length>8192)return unknown();
 try{
  const x=JSON.parse(json),kind=x?.vrsta;
  if(!["odvod","primitivna","doloceni","druzina"].includes(kind)||!(kind==="druzina"?keys(x,"vrsta","izraz","odgovor","neznanka","obmocje","parameter"):kind==="doloceni"?keys(x,"vrsta","izraz","odgovor","neznanka","obmocje","meji"):keys(x,"vrsta","izraz","odgovor","neznanka","obmocje"))||typeof x.neznanka!=="string"||!/^[a-z][a-z0-9_]{0,15}$/.test(x.neznanka))return unknown();
  const o=domain(x.obmocje);
  // Določeni integrali so zaenkrat podprti le v totalnem polinomskem motorju.
  if(kind==="doloceni"&&x.obmocje!=="R")return unknown("nepodprto_obmocje_integrala");
  if(kind!=="druzina")return dispatch(x,o,engines);
  const p=x.parameter;
  if(!keys(p,"ime","obmocje")||p.obmocje!=="R"||typeof p.ime!=="string"||!/^[A-Za-z][A-Za-z0-9_]{0,15}$/.test(p.ime)||p.ime===x.neznanka||contains(x.izraz,p.ime))return unknown("neveljaven_parameter");
  const f=family(x.odgovor,p.ime);
  const result=dispatch({...x,vrsta:"primitivna",odgovor:f.base},o,engines);
  if(result.diagnostika==="brez_sodbe")return result;
  const valid=result.diagnostika==="drzi";
  // Na povezanem intervalu se katerikoli dve primitivni funkciji razlikujeta
  // za konstanto. ±C z C∈R pokrije vse konstante, fiksni odgovor pa ne.
  return {...result,diagnostika:valid&&f.free?"drzi":"ne_drzi",obseg:"druzina_primitivnih_na_povezanem_obmocju",primitivnaPravilna:valid,popolnostDruzine:valid&&f.free?"vse":"nepopolna",razlog:!valid?"napacna_primitivna":!f.free?"manjka_poljubna_konstanta":"poljubna_realna_konstanta",dokazi:[]};
 }catch{return unknown();}
}
