// Independent algebraic replay for the total analytic chain certificate.
// Different polynomial representation (sorted factor arrays encoded as JSON),
// separate derivative traversal, shared bounded rational arithmetic only.
// Equality of the normalized difference is a sufficient exact identity;
// nonempty difference is NOT by itself a proof of inequality.
import {omejenaRacionalnaOrodja} from './jedro-matura-vr-omejena-racionalna.mjs';
const R=omejenaRacionalnaOrodja(),Z=[0n,1n],I=[1n,1n],empty="[]";
const str=([n,d])=>String(n)+(d===1n?"":"/"+d);
const op=(name,a,b)=>R.ev({op:name,args:[a,b].map(x=>({op:"rat",vrednost:str(x)}))});
const neg=([n,d])=>[-n,d];
const keys=(o,...k)=>o!==null&&typeof o==="object"&&!Array.isArray(o)&&Object.keys(o).length===k.length&&k.every(x=>Object.hasOwn(o,x));
export function neodvisnaVeriznaNicla(x){
 try{
  let budget=40000,nodes=128;const intern=new Map();
  const make=c=>c[0]===0n?new Map():new Map([[empty,c]]);
  const one=()=>make(I);
  function put(m,k,c){
   if(--budget<0)throw Error("budget");
   const q=op("add",m.get(k)??Z,c);
   if(q[0]===0n)m.delete(k);else m.set(k,q);
   if(m.size>128||str(q).length>80)throw Error("size");
  }
  function sum(a,b,subtract=false){
   const m=new Map(a);
   for(const [k,c] of b)put(m,k,subtract?neg(c):c);
   return m;
  }
  function product(a,b){
   const m=new Map();
   for(const [k,c] of a)for(const [l,d] of b){
    const f=JSON.parse(k).concat(JSON.parse(l)).sort((a,b)=>a-b);
    if(f.length>16)throw Error("degree");
    put(m,JSON.stringify(f),op("mul",c,d));
   }
   return m;
  }
  const scale=(m,c)=>product(m,make(c));
  function constant(m){
   if(m.size===0)return Z;
   if(m.size!==1||!m.has(empty))throw Error("not constant");
   return m.get(empty);
  }
  function pow(m,n){
   let a=one();
   for(let i=0;i<n;i++)a=product(a,m);
   return a;
  }
  function atom(name,m){
   if(m.size===0)return name==="sin"?new Map():one();
   const key=JSON.stringify([name,[...m].sort(([a],[b])=>a<b?-1:a>b?1:0).map(([k,c])=>[k,str(c)])]);
   if(key.length>8192)throw Error("atom size");
   if(!intern.has(key)){
    if(intern.size>=63)throw Error("atoms");
    intern.set(key,intern.size+1);
   }
   return new Map([[JSON.stringify([intern.get(key)]),I]]);
  }
  // Walk the AST independently of the primary engine. Store a value and
  // derivative for each subtree; evaluate derivative rules with polynomial
  // operations using independently interned atom identities.
  function visit(t,depth=0){
   if(depth>10||--nodes<0||!t||typeof t.op!=="string")throw Error("AST");
   if(t.op==="rat"&&keys(t,"op","vrednost")&&typeof t.vrednost==="string"&&/^-?\d{1,18}(?:\/[1-9]\d{0,17})?$/.test(t.vrednost))return {v:make(R.read(t.vrednost)),d:new Map()};
   if(t.op==="var"&&keys(t,"op","ime")&&t.ime===x.neznanka)return {v:new Map([["[0]",I]]),d:one()};
   if(!keys(t,"op","args")||!Array.isArray(t.args))throw Error("AST");
   const kind=t.op;
   if(["neg","sin","cos","exp"].includes(kind)&&t.args.length===1){
    const a=visit(t.args[0],depth+1);
    if(kind==="neg")return {v:scale(a.v,neg(I)),d:scale(a.d,neg(I))};
    const v=atom(kind,a.v);
    const outer=kind==="sin"?atom("cos",a.v):kind==="cos"?scale(atom("sin",a.v),neg(I)):v;
    return {v,d:product(a.d,outer)};
   }
   if(!["add","sub","mul","div","pow"].includes(kind)||t.args.length!==2)throw Error("operation");
   const a=visit(t.args[0],depth+1);
   if(kind==="pow"){
    const e=t.args[1];
    if(!keys(e,"op","vrednost")||e.op!=="rat"||typeof e.vrednost!=="string"||!/^(?:[0-9]|1[0-6])$/.test(e.vrednost))throw Error("power");
    const n=Number(e.vrednost);
    if(n===0){if(constant(a.v)[0]===0n)throw Error("domain");return {v:one(),d:new Map()};}
    const low=pow(a.v,n-1);
    return {v:product(low,a.v),d:scale(product(a.d,low),[BigInt(n),1n])};
   }
   const b=visit(t.args[1],depth+1);
   if(kind==="add"||kind==="sub")return {v:sum(a.v,b.v,kind==="sub"),d:sum(a.d,b.d,kind==="sub")};
   if(kind==="mul")return {v:product(a.v,b.v),d:sum(product(a.v,b.d),product(a.d,b.v))};
   const c=constant(b.v);
   if(c[0]===0n)throw Error("domain");
   const inv=op("div",I,c);
   return {v:scale(a.v,inv),d:scale(a.d,inv)};
  }
  const a=visit(x.izraz),b=visit(x.odgovor);
  return sum(x.vrsta==="odvod"?a.d:a.v,x.vrsta==="odvod"?b.v:b.d,true).size===0;
 }catch{return null;}
}
