// Strict output contract for offline analysis motors. No proof/status promotion.
const keys=(o,...k)=>o!==null&&typeof o==="object"&&!Array.isArray(o)&&Object.keys(o).length===k.length&&k.every(x=>Object.hasOwn(o,x));
const rat=s=>typeof s==="string"&&s.length<=8192&&/^-?\d+(?:\/[1-9]\d*)?$/.test(s);
const int=s=>typeof s==="string"&&s.length<=52&&/^-?\d+$/.test(s);
const rats=a=>Array.isArray(a)&&a.length>0&&a.length<=128&&a.every(rat);
const zero=s=>/^[-]?0+(?:\/[1-9]\d*)?$/.test(s);
const consistent=(g,isZero)=>g.diagnostika===(isZero?"drzi":"ne_drzi");
const parts=s=>{const [n,d="1"]=s.split("/");return [BigInt(n),BigInt(d)];};
const cmp=(s,t)=>{const [a,b]=parts(s),[c,d]=parts(t);return a*d-c*b;};
const domain=o=>keys(o,"levo","desno")&&[o.levo,o.desno].every(v=>v===null||rat(v)&&v.length<=37)&&(o.levo===null||o.desno===null||cmp(o.levo,o.desno)<0n);
const sameDomain=(a,b)=>domain(a)&&domain(b)&&["levo","desno"].every(k=>a[k]===null||b[k]===null?a[k]===b[k]:cmp(a[k],b[k])===0n);
import { preveriVerizniCertifikat } from './jedro-matura-vr-verizna-analiza.mjs';
export function veljavenAnaliticniIzid(name,kind,g,input){
 try{
 if(!g||typeof g!=="object"||!["drzi","ne_drzi","brez_sodbe"].includes(g.diagnostika)||!Array.isArray(g.dokazi)||g.dokazi.length!==0)return false;
 const common=["diagnostika","dokazi"];
 if(!["polinomski","eksponentno_trig","racionalno_log","verizni"].includes(name))return false;
 if(g.diagnostika==="brez_sodbe")return keys(g,...common,"razlog")&&g.razlog===({polinomski:"nepodprt_ali_nedefiniran_izraz",eksponentno_trig:"nepodprt_ali_nedefiniran_izraz",racionalno_log:"nepodprt_ali_nedefiniran_na_obmocju",verizni:"nepodprta_verizna_analiza"})[name];
 if(!["odvod","primitivna","doloceni"].includes(kind))return false;
 if(name==="verizni"){
  if(kind==="doloceni")return false;
  if(g.diagnostika==="drzi")return keys(g,...common,"metoda")&&g.metoda==="eksaktna_verizna_normalizacija"&&preveriVerizniCertifikat(input,g);
  if(!keys(g,...common,"metoda","tocka","meji","merilo")||g.metoda!=="strog_intervalni_protiprimer"||!["0","1","-1","1/2","-1/2","2","-2"].includes(g.tocka)||g.merilo!=="1000000000000000000"||!Array.isArray(g.meji)||g.meji.length!==2||!g.meji.every(int))return false;
  const [lo,hi]=g.meji.map(BigInt);return lo<=hi&&(lo>0n||hi<0n)&&lo>=-(10n**50n)&&hi<=10n**50n&&preveriVerizniCertifikat(input,g);
 }
 const primitive=kind==="primitivna",extra=primitive?["popolnostDruzine"]:[];
 if(primitive&&g.popolnostDruzine!=="ni_presojana")return false;
 if(name==="polinomski"){
  if(kind==="doloceni")return keys(g,...common,"obseg","razlikaKoeficientov","vrednost")&&g.obseg==="usmerjeni_doloceni_integral_R"&&rats(g.razlikaKoeficientov)&&g.razlikaKoeficientov.length===1&&rat(g.vrednost)&&consistent(g,g.razlikaKoeficientov.every(zero));
  return keys(g,...common,"obseg","razlikaKoeficientov",...extra)&&g.obseg===(primitive?"posamezna_primitivna_R":"enakost_odvoda_R")&&rats(g.razlikaKoeficientov)&&consistent(g,g.razlikaKoeficientov.every(zero));
 }
 if(kind==="doloceni")return false;
 if(name==="eksponentno_trig")return keys(g,...common,"obseg","razlikaClenov",...extra)&&g.obseg===(primitive?"posamezna_primitivna_R":"enakost_odvoda_R")&&Array.isArray(g.razlikaClenov)&&g.razlikaClenov.length<=128&&g.razlikaClenov.every(t=>keys(t,"a","b","n","u","v")&&[t.a,t.b,t.u,t.v].every(rat)&&Number.isInteger(t.n)&&t.n>=0&&t.n<=16&&(!zero(t.u)||!zero(t.v)))&&consistent(g,g.razlikaClenov.length===0);
 return keys(g,...common,"obseg","obmocje","razlikaStevca",...extra)&&g.obseg===(primitive?"posamezna_primitivna_na_odprtem_intervalu":"enakost_odvoda_na_odprtem_intervalu")&&sameDomain(g.obmocje,typeof input==="string"?JSON.parse(input).obmocje:input?.obmocje)&&rats(g.razlikaStevca)&&consistent(g,g.razlikaStevca.every(zero));
 }catch{return false;}
}
