// Ozek ASCII presek vidnih relacij in ukazov RACUN. Izvirni AST pred
// poenostavitvijo; brez decimalnih vejic in implicitnega množenja.
// Vidni log_(b)(u) in strojni log(u,b) sta namensko ločeni konvenciji.
const rels={"=":"eq","<":"lt","<=":"le",">":"gt",">=":"ge"};
const literal=/^-?\d{1,18}(?:\/[1-9]\d{0,17})?$/;
const N=v=>({op:"rat",vrednost:v});
export function relacija(s,x,analiza=false,logStyle=null){
 if(typeof s!=="string"||s.length>1024||! /^[0-9a-z_(),+*/^=<>\- \t]+$/.test(s)||!/^[a-z]$/.test(x)||["e","i","z","w"].includes(x))return null;
 const ts=s.match(/log_|\d+|[a-z]+|<=|>=|[(),+*/^=<>\-]/g)||[];
 if(ts.length>128||ts.join("")!==s.replace(/[ \t]/g,""))return null;
 let i=0,n=0;
 const node=t=>{if(++n>64)throw Error();return t;};
 const O=(op,...args)=>node({op,args});
 const ops={"+":["add",1],"-":["sub",1],"*":["mul",2],"/":["div",2],"^":["pow",4]};
 function expr(min,d){
  if(d>10)throw Error();let a;const t=ts[i++];
  if(t==="-"){const b=expr(3,d+1);a=b.op==="rat"?node(N(b.vrednost.startsWith("-")?b.vrednost.slice(1):"-"+b.vrednost)):O("neg",b);}
  else if(/^\d{1,18}$/.test(t??""))a=node(N(t));
  else if(t===x)a=node({op:"var",ime:x});
  else if(t==="log_"&&logStyle==="visible"){
   let b;if(ts[i]==="("){i++;b=expr(0,d+1);if(ts[i++]!==")")throw Error();}
   else{const v=ts[i++];if(!/^\d{1,18}$/.test(v??""))throw Error();b=node(N(v));}
   if(ts[i++]!=="(")throw Error();const arg=expr(0,d+1);if(ts[i++]!==")")throw Error();a=O("log",b,arg);
  }else if(t==="log"&&logStyle==="machine"){
   if(ts[i++]!=="(")throw Error();const arg=expr(0,d+1);if(ts[i++]!==",")throw Error();const b=expr(0,d+1);if(ts[i++]!==")")throw Error();a=O("log",b,arg);
  }
  else if(t==="("||["sqrt","abs","ln","exp"].includes(t)||analiza&&["sin","cos"].includes(t)){
   if(t!=="("&&ts[i++]!=="(")throw Error();
   a=expr(0,d+1);if(ts[i++]!==")")throw Error();
   if(t!=="(")a=O(t,a);
  }else throw Error();
  while(Object.hasOwn(ops,ts[i])){
   const [op,p]=ops[ts[i]];if(p<min)break;i++;a=O(op,a,expr(op==="pow"?p:p+1,d+1));
  }return a;
 }
 try{const a=expr(0,0),op=rels[ts[i++]],b=expr(0,0);if(!op||i!==ts.length)return null;
  const t=O(op,a,b);const depth=(v,d)=>d<=10&&(!v.args||v.args.every(z=>depth(z,d+1)));return depth(t,0)?t:null;
 }catch{return null;}
}
function canonical(s){
 s=s.trim();if(!literal.test(s))throw Error("racionalna meja");
 let [n,d="1"]=s.split("/").map(BigInt);if(typeof d==="string")d=BigInt(d);
 let a=n<0n?-n:n,b=d;while(b)[a,b]=[b,a%b];
 return String(n/a)+(d/a===1n?"":"/"+String(d/a));
}
// En sam realni kvadratni koren. Ne odstranjujemo presledkov med številkami.
// Podprti so sqrt(d), -sqrt(d), q*sqrt(d), p ± q*sqrt(d) z racionalnimi p,q,d.
const k=s=>{
 s=s.trim();if(literal.test(s))return {p:canonical(s),q:"0",d:"0"};
 const unsigned="\\d{1,18}(?:/[1-9]\\d{0,17})?",signed="-?"+unsigned;
 const m=new RegExp("^(?:("+signed+")[ \\t]*([+-])[ \\t]*)?("+signed+"[ \\t]*\\*[ \\t]*|[+-]?)sqrt\\(("+unsigned+")\\)$").exec(s);
 if(!m)throw Error("iracionalna meja");
 const p=canonical(m[1]??"0"),factor=m[3].trim().replace(/\*$/,"").trim();
 // Po binarnem + ali - je koeficient nenegativen (brez dvojnega predznaka).
 if(m[2]&&factor.startsWith("-")||m[2]&&factor==="+")throw Error("predznak");
 let q=canonical(factor===""||factor==="+"?"1":factor==="-"?"-1":factor);
 if(m[2]==="-")q=canonical(q==="0"?"0":"-"+q);
 return {p,q,d:canonical(m[4])};
};
const point=s=>{const a=k(s);return {levo:a,desno:a,zaprtoLevo:true,zaprtoDesno:true};};
const full=()=>[{levo:null,desno:null,zaprtoLevo:false,zaprtoDesno:false}];
function set(s,eq,visible){
 s=s.trim();if(s==="R"||!visible&&s==="all")return full();
 if(s==="{}"||!visible&&s==="none")return [];
 // Equations may have interval solution sets (identities or restricted domains).
 // Only explicit bracketed interval grammar, never infer a set from prose.
 if(eq&&!/^[\[(]/.test(s)&&!/[ \t]+U[ \t]+/.test(s)){
  const m=/^\{([^{}]+)\}$/.exec(s);
  if(visible&&!m||!visible&&m)throw Error("koncna mnozica");
  return (m?m[1]:s).split(",").map(point);
 }
 const out=[];
 for(const raw of s.split(/[ \t]+U[ \t]+/)){
  const p=raw.trim(),m=/^([\[(])([^,]+),([^,]+)([\])])$/.exec(p);
  if(m){
   const l=m[2].trim(),h=m[3].trim(),lc=m[1]==="[",rc=m[4]==="]";
   if(l==="-oo"&&lc||h==="oo"&&rc)throw Error("neskoncnost");
   out.push({levo:l==="-oo"?null:k(l),desno:h==="oo"?null:k(h),zaprtoLevo:lc,zaprtoDesno:rc});
  }else if(/^\{[^{}]+\}$/.test(p))out.push(...p.slice(1,-1).split(",").map(point));
  else throw Error("interval");
 }
 return out;
}
// Ujemanje AST, neznanke in eksaktnih kandidatov. Namenoma strogo
// ujemanje vrstnega reda intervalov; drugačni enakovredni zapisi -> brez sodbe.
export function zahtevaRelacije(t){
 try{
  if(typeof t.besedilo!=="string"||typeof t.zapis!=="string"||t.besedilo.length>2048||t.zapis.length>2048||/[\r\n]/.test(t.besedilo+t.zapis))return null;
  const eq=t.vrsta==="enacba";
  if(!eq&&t.vrsta!=="neenacba")return null;
  const v=/^([^;]+);[ \t]*([a-z])[ \t]+in[ \t]+([^;\r\n]+)$/.exec(t.besedilo);
  const m=/^(resi|solve|neenacba|ineq):[ \t]*([^|]+)\|[ \t]*([a-z])[ \t]*\|([^|\r\n]+)$/.exec(t.zapis);
  if(!v||!m||v[2]!==m[3]||eq!==["resi","solve"].includes(m[1]))return null;
  const x=v[2],a=relacija(v[1],x,false,"visible"),b=relacija(m[2],x,false,"machine");
  if(!a||!b||(a.op==="eq")!==eq||JSON.stringify(a)!==JSON.stringify(b))return null;
  const ia=set(v[3],eq,true),ib=set(m[4],eq,false);
  if(ia.length>16||JSON.stringify(ia)!==JSON.stringify(ib))return null;
  return {verzija:1,vrsta:"intervali",vhod:{trditev:a,neznanka:x,obmocje:"R",intervali:ia}};
 }catch{return null;}
}
// Korak je tu izrecno ekvivalenca (ne enosmerna posledica); uporabnik mora
// videti obe relaciji, simbol <=> in neznanko. Oba AST sta enaka strojnemu zapisu.
export function zahtevaKoraka(t){
 try{
  if(typeof t.besedilo!=="string"||typeof t.zapis!=="string"||t.besedilo.length>2048||t.zapis.length>2048||/[\r\n]/.test(t.besedilo+t.zapis))return null;
  const v=/^([^;]+?)[ \t]*<=>[ \t]*([^;]+);[ \t]*([a-z])[ \t]+in[ \t]+R$/.exec(t.besedilo);
  const m=/^korak:[ \t]*([^|]+)\|([^|]+)\|[ \t]*([a-z])[ \t]*\|[ \t]*R[ \t]*$/.exec(t.zapis);
  if(!v||!m||v[3]!==m[3])return null;
  const x=v[3],a=relacija(v[1],x),b=relacija(v[2],x),c=relacija(m[1],x),d=relacija(m[2],x);
  if(!a||!b||JSON.stringify(a)!==JSON.stringify(c)||JSON.stringify(b)!==JSON.stringify(d))return null;
  return {verzija:1,vrsta:"afini_korak",vhod:{prej:a,potem:b,neznanka:x,obmocje:"R"}};
 }catch{return null;}
}
