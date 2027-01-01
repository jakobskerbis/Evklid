// Offline-only one-operation rational interface. Existing arithmetic remains untouched.
// The underlying reader already admits <=80 characters per rational operand,
// including numerator and denominator. No recursive AST enters this interface.
// The largest primitive power is |exponent|<=64, hence <=5120 decimal digits
// per component before gcd; multiplication/addition use at most 161 digits.
// The postcondition is explicit; it does not lower the prior supported range.
import { racionalniOrodja } from './jedro-matura-vr-preveri.mjs';
const MAX_LITERAL=80,MAX_DIGITS=5121;
const keys=(o,...k)=>o!==null&&typeof o==="object"&&!Array.isArray(o)&&Object.keys(o).length===k.length&&k.every(x=>Object.hasOwn(o,x));
const literal=s=>typeof s==="string"&&s.length<=MAX_LITERAL&&/^-?\d+(?:\/[1-9]\d*)?$/.test(s);
const binary=new Set(["add","sub","mul","div","pow","log","eq","ne","lt","le","gt","ge"]);
const unary=new Set(["neg","abs","sqrt"]);
export function omejenaRacionalnaOrodja(){
 const R=racionalniOrodja(Object.create(null));
 function read(s){if(!literal(s))throw Error("racionalni budget");return R.read(s);}
 function ev(t){
  if(!keys(t,"op","args")||!Array.isArray(t.args)||!(binary.has(t.op)&&t.args.length===2||unary.has(t.op)&&t.args.length===1))throw Error("racionalna pogodba");
  if(!t.args.every(a=>keys(a,"op","vrednost")&&a.op==="rat"&&literal(a.vrednost)))throw Error("racionalni budget");
  // The trusted evaluator itself checks the exponent before performing **.
  const got=R.ev(t);
  if(typeof got==="boolean")return got;
  if(!Array.isArray(got)||got.length!==2||got.some(v=>typeof v!=="bigint"||(v<0n?-v:v).toString().length>MAX_DIGITS))throw Error("racionalni vmesni rezultat");
  return got;
 }
 return Object.freeze({read,ev});
}
