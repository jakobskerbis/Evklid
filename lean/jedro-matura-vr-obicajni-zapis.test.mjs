import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import {razcleniObicajniZapis,preveriObicajniZapis} from './jedro-matura-vr-obicajni-zapis.mjs';
import {ustvariSencniAdapter} from './jedro-matura-vr-adapter.mjs';
const ad=ustvariSencniAdapter(readFileSync(new URL('jedro-matura-vr.json',import.meta.url),'utf8'),readFileSync(new URL('Evklid/Jedro/MaturaVR.lean',import.meta.url),'utf8'));
const cases=[
  [
    "1/2+1/3=5/6",
    "drzi"
  ],
  [
    "1/2+1/3=4/6",
    "ne_drzi"
  ],
  [
    "2/3-1/6=0.5",
    "drzi"
  ],
  [
    "2/3*3/4=1/2",
    "brez_sodbe"
  ],
  [
    "(2/3)*(3/4)=1/2",
    "drzi"
  ],
  [
    "(2/3)/(4/5)=5/6",
    "drzi"
  ],
  [
    "sqrt((-3)^2)=3",
    "drzi"
  ],
  [
    "sqrt((-3)^2)=-3",
    "ne_drzi"
  ],
  [
    "sqrt(-3^2)=3",
    "brez_sodbe"
  ],
  [
    "sqrt(4*9)=6",
    "drzi"
  ],
  [
    "sqrt(4/9)=2/3",
    "drzi"
  ],
  [
    "sqrt(9)^2=9",
    "drzi"
  ],
  [
    "2^-3=0.125",
    "drzi"
  ],
  [
    "2^-3=1/4",
    "ne_drzi"
  ],
  [
    "log(2,8*2)=4",
    "drzi"
  ],
  [
    "log(1,8*2)=4",
    "brez_sodbe"
  ],
  [
    "log(2,4^-1)=-2",
    "drzi"
  ],
  [
    "1/0+1/3=1",
    "brez_sodbe"
  ],
  [
    "1/2+1/3=5/0",
    "brez_sodbe"
  ],
  [
    "1/2+1/3=5/6=1",
    "brez_sodbe"
  ],
  [
    "1/2+1/3=5/6\n",
    "brez_sodbe"
  ],
  [
    "1/2+1/3=5/6​",
    "brez_sodbe"
  ],
  [
    "1/2+1/3=5/6;",
    "brez_sodbe"
  ],
  [
    "2(3)=6",
    "brez_sodbe"
  ],
  [
    "1/2+1/3=0,8333",
    "brez_sodbe"
  ],
  [
    "1/2+1/3=0.8333",
    "ne_drzi"
  ],
  [
    "1 2=12",
    "brez_sodbe"
  ],
  [
    "1 .2=1.2",
    "brez_sodbe"
  ]
];
for(const [s,e] of cases){const r=preveriObicajniZapis(ad,s);assert.equal(r.diagnostika,e,s);assert.deepEqual(r.dokazi,[]);}
const structures=[["-3^2=0",[0],"neg"],["-3^2=0",[0,0],"pow"],["(-3)^2=0",[0],"pow"],["(-3)^2=0",[0,0],"rat"],["2^3^2=0",[0,1],"pow"],["1+2*3=0",[0,1],"mul"],["1/2/3=0",[0,0],"div"]];
for(const [s,path,e] of structures){const t=path.reduce((x,k)=>x?.args?.[k],razcleniObicajniZapis(s));assert.equal(t?.op,e,s);}
console.log('OK: 28 integracijskih in 7 strukturnih primerov');
