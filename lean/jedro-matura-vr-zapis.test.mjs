// node lean/jedro-matura-vr-zapis.test.mjs
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import {razcleniZapis,preveriZapis} from './jedro-matura-vr-zapis.mjs';
import {ustvariSencniAdapter} from './jedro-matura-vr-adapter.mjs';
const cases=[
  [
    "((1/2)+(1/3))=rat(5,6)",
    true
  ],
  [
    "sqrt((-3^2))=3",
    true
  ],
  [
    "(2^neg(3))=rat(1,8)",
    true
  ],
  [
    "log(2,(8*2))=4",
    true
  ],
  [
    "(1/0)=0",
    true
  ],
  [
    "1+2=3",
    false
  ],
  [
    "1=1=1",
    false
  ],
  [
    "1 2=12",
    false
  ],
  [
    "1.2=rat(6,5)",
    false
  ],
  [
    "1=1\n",
    false
  ],
  [
    "1=1x",
    false
  ],
  [
    "(1)=1",
    false
  ],
  [
    "rat(1,0)=0",
    false
  ],
  [
    "rat(1,-2)=0",
    false
  ],
  [
    "rat(rat(1,2),3)=0",
    false
  ],
  [
    "1=1;alert(1)",
    false
  ],
  [
    "1=1234567890123456789",
    false
  ],
  [
    "1=1​",
    false
  ],
  [
    "- 2= -2",
    true
  ],
  [
    "(1+2)=3",
    true
  ]
];
for(const [s,e] of cases)assert.equal(Boolean(razcleniZapis(s)),e,s);
assert.deepEqual(razcleniZapis(cases[0][0]),{"op":"eq","args":[{"op":"add","args":[{"op":"div","args":[{"op":"rat","vrednost":"1"},{"op":"rat","vrednost":"2"}]},{"op":"div","args":[{"op":"rat","vrednost":"1"},{"op":"rat","vrednost":"3"}]}]},{"op":"rat","vrednost":"5/6"}]});
const ad=ustvariSencniAdapter(readFileSync(new URL('jedro-matura-vr.json',import.meta.url),'utf8'),readFileSync(new URL('Evklid/Jedro/MaturaVR.lean',import.meta.url),'utf8'));
const integrations=[['((1/2)+(1/3))=rat(5,6)','drzi'],['((1/2)+(1/3))=rat(4,6)','ne_drzi'],['((1/0)+(1/3))=0','brez_sodbe'],['sqrt((-3^2))=3','drzi'],['sqrt((-3^2))=-3','ne_drzi'],['(2^neg(3))=rat(1,8)','drzi'],['log(2,(8*2))=4','drzi'],['log(1,(8*2))=4','brez_sodbe'],['1+2=3','brez_sodbe']];
for(const [s,e] of integrations){const r=preveriZapis(ad,s);assert.equal(r.diagnostika,e,s);assert.deepEqual(r.dokazi,[]);}
console.log('OK: '+cases.length+' parser + '+integrations.length+' integration cases');
