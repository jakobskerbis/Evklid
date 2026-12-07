// Omejeni, izrecni vidni zapisi analize in periodičnih rešitev.
// Ne uporablja se za prosto besedilo, LaTeX ali ugibanje o domeni.
import { relacija } from './jedro-matura-vr-pv-relacije.mjs';
const rat=/^-?\d{1,18}(?:\/[1-9]\d{0,17})?$/;
const N=v=>({op:"rat",vrednost:v});
const same=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
function expr(s,x){const t=relacija(s+"=0",x,true);if(!t||t.op!=="eq"||!same(t.args[1],N("0")))throw Error("izraz");return t.args[0];}
function split(s){let depth=0,start=0;const out=[];for(let i=0;i<s.length;i++){if(s[i]==="(")depth++;else if(s[i]===")")depth--;else if(s[i]===","&&depth===0){out.push(s.slice(start,i).trim());start=i+1;}if(depth<0)throw Error("oklepaj");}if(depth!==0)throw Error("oklepaj");out.push(s.slice(start).trim());return out;}
function bounds(t){return typeof t.besedilo==="string"&&typeof t.zapis==="string"&&t.besedilo.length<=2048&&t.zapis.length<=2048&&!/[\r\n]/.test(t.besedilo+t.zapis);}
export function zahtevaAnalize(t){
 try{
  if(!bounds(t)||!["odvod","integral"].includes(t.vrsta))return null;
  const v=/^(diff|int)\((.+)\)[ \t]*=[ \t]*([^;]+);[ \t]*([a-z]) in R(?:;[ \t]*C in R)?$/.exec(t.besedilo);
  const m=/^(odvod|diff|derivative|integral|int):[ \t]*(.+)$/.exec(t.zapis);
  if(!v||!m)return null;
  const x=v[4],a=split(v[2]),b=m[2].split("|").map(s=>s.trim());
  const family=t.besedilo.endsWith("; C in R"),der=t.vrsta==="odvod";
  if(der!==(v[1]==="diff")||der!==["odvod","diff","derivative"].includes(m[1])||a[1]!==x||b[1]!==x)return null;
  const definite=!der&&a.length===4;
  if(a.length!==(definite?4:2)||b.length!==(definite?5:3)||family&&(der||definite))return null;
  const f=expr(a[0],x);if(!same(f,expr(b[0],x)))return null;
  let g,other,parameter;
  if(family){
   const parseFamily=s=>{const z=/^(.+)[ \t]*\+[ \t]*C[ \t]*$/.exec(s);if(!z)throw Error("konstanta");return {op:"add",args:[expr(z[1],x),{op:"var",ime:"C"}]};};
   g=parseFamily(v[3]);other=parseFamily(b[2]);parameter={ime:"C",obmocje:"R"};
  }else{g=expr(v[3],x);other=expr(b.at(-1),x);}
  if(!same(g,other))return null;
  let meji;
  if(definite){if(![a[2],a[3],b[2],b[3]].every(s=>rat.test(s))||a[2]!==b[2]||a[3]!==b[3])return null;meji={spodnja:a[2],zgornja:a[3]};}
  return {verzija:1,vrsta:"analiza",vhod:{vrsta:der?"odvod":definite?"doloceni":family?"druzina":"primitivna",izraz:f,odgovor:g,neznanka:x,obmocje:"R",...(parameter?{parameter}:{}),...(meji?{meji}:{})}};
 }catch{return null;}
}
// Posebne vrednosti in faza a*x, racionalni a. Samo radiani, zapis
// vej p*pi+q*k*pi, izrecno k in Z, x in R. Ne podpiramo končnih intervalov
// v solve pogodbi, saj ta nima eksplicitne omejitve intervala.
function trigEquation(s,x){
 const m=/^(sin|cos|tan)\(([a-z]|-?[0-9]+(?:\/[1-9][0-9]*)?\*[a-z])\)[ \t]*=[ \t]*(-?[0-9]+(?:\/[1-9][0-9]*)?)[ \t]*$/.exec(s.trim());
 if(!m)return null;
 const a=m[2]===x?"1":m[2].endsWith("*"+x)?m[2].slice(0,-2):null;
 if(!a||!rat.test(a)||!rat.test(m[3]))return null;
 return {funkcija:m[1],a,b:"0",vrednost:m[3],enota:"pi",obmocje:"R"};
}
function branches(s,visible){
 s=s.trim();if(s===(visible?"{}":"none"))return [];
 if(visible){if(!/^\{[^{}]+\}$/.test(s))throw Error("mnozica");s=s.slice(1,-1);}
 return s.split(",").map(b=>{const m=/^(-?\d+(?:\/[1-9]\d*)?)\*pi[ \t]*\+[ \t]*(\d+(?:\/[1-9]\d*)?)\*k\*pi$/.exec(b.trim());if(!m||!rat.test(m[1])||!rat.test(m[2]))throw Error("veja");return {zacetek:m[1],perioda:m[2]};});
}
export function zahtevaTrig(t){
 try{
  if(!bounds(t)||t.vrsta!=="enacba")return null;
  const v=/^([^;]+);[ \t]*([a-z]) in ([^;]+);[ \t]*k in Z$/.exec(t.besedilo);
  const m=/^(?:resi|solve):[ \t]*([^|]+)\|[ \t]*([a-z])[ \t]*\|([^|]+)$/.exec(t.zapis);
  if(!v||!m||v[2]!==m[2]||v[2]==="k")return null;
  const a=trigEquation(v[1],v[2]),b=trigEquation(m[1],m[2]);
  if(!a||!same(a,b))return null;
  const va=branches(v[3],true),vb=branches(m[3],false);
  if(va.length>16||!same(va,vb))return null;
  return {verzija:1,vrsta:"trig_periodicno",vhod:{...a,veje:va}};
 }catch{return null;}
}
