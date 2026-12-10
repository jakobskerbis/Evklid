import assert from 'node:assert/strict';
import {omejenaRacionalnaOrodja} from './jedro-matura-vr-omejena-racionalna.mjs';
const R=omejenaRacionalnaOrodja(),N=v=>({op:"rat",vrednost:v}),O=(op,...args)=>({op,args});
let total=0;
function reject(f){assert.throws(f);total++;}
for(const v of [3,[3],{},null,true,false,"3.0","3/0","3e0","3 ","9".repeat(81)]){reject(()=>R.read(v));reject(()=>R.ev(O("add",N(v),N("1"))));}
for(const v of ["65","-65","1/2"])reject(()=>R.ev(O("pow",N("9"),N(v))));
reject(()=>R.ev(O("pow",O("pow",N("9"),N("64")),N("64"))));
reject(()=>R.ev(O("add",N("1"))));
reject(()=>R.ev(O("add",N("1"),N("2"),N("3"))));
for(const n of [1,2,12,16,64]){
 const a="9".repeat(80),got=R.ev(O("pow",N(a),N(String(n))));
 assert.equal(got[0],BigInt(a)**BigInt(n));assert.equal(got[1],1n);assert.ok(got[0].toString().length<=5121);total++;
}
console.log(JSON.stringify({kind:"bounded-rational-development",total}));
