// Samostojni zaganjalnik celotnega namenskega JS nabora, brez produkcijskega zagona.
// node lean/jedro-matura-vr-integracijski-testi.mjs
import { readdirSync } from 'node:fs';
import { spawnSync } from 'node:child_process';
import { fileURLToPath } from 'node:url';

const root=new URL('./',import.meta.url),cwd=fileURLToPath(root);
const required=[
 'jedro-matura-vr-preveri.mjs',
 'jedro-matura-vr-adapter.test.mjs',
 'jedro-matura-vr-zapis.test.mjs',
 'jedro-matura-vr-obicajni-zapis.test.mjs',
 'jedro-matura-vr-afini-korak.test.mjs',
 'jedro-matura-vr-kvadratne-resitve.test.mjs',
 'jedro-matura-vr-kvadratne-adversarial.test.mjs',
 'jedro-matura-vr-kvadratne-neenacbe.test.mjs',
 'jedro-matura-vr-racionalne-relacije.test.mjs',
 'jedro-matura-vr-domena-ast.test.mjs',
 'jedro-matura-vr-korenske-relacije.test.mjs',
 'jedro-matura-vr-log-eksponent.test.mjs',
 'jedro-matura-vr-posebni-ast.test.mjs',
 'jedro-matura-vr-monotoni-adversarial.test.mjs',
 'jedro-matura-vr-ucni-benchmark.test.mjs',
 'jedro-matura-vr-trig-periodicnost.test.mjs',
 'jedro-matura-vr-trig-intervali.test.mjs',
 'jedro-matura-vr-polinomska-analiza.test.mjs',
 'jedro-matura-vr-eksponentno-trig-analiza.test.mjs',
 'jedro-matura-vr-racionalno-log-analiza.test.mjs',
 'jedro-matura-vr-analiza-adapter.test.mjs',
 'jedro-matura-vr-enotno-jedro.test.mjs',
 'jedro-matura-vr-pv-senca.test.mjs',
 'jedro-matura-vr-pv-relacije.test.mjs',
 'jedro-matura-vr-pv-analiza.test.mjs',
 'jedro-matura-vr-pv-benchmark.test.mjs',
 'jedro-matura-vr-pv-log-koreni.test.mjs',
 'jedro-matura-vr-kombinatorika.test.mjs',
 'jedro-matura-vr-verjetnost-statistika.test.mjs'
];
const actual=new Set(readdirSync(cwd,{withFileTypes:true}).filter(e=>e.isFile()).map(e=>e.name));
const missing=required.filter(name=>!actual.has(name));
if(missing.length){
 console.error('Manjkajo obvezni namenski preizkusi:',missing);
 process.exitCode=1;
}else{
 const scripts=[...required,...[...actual].filter(name=>/^jedro-matura-vr-.*\.test\.mjs$/.test(name)&&!required.includes(name)).sort()];
 const failed=[];
 for(const name of scripts){
  console.log('\n=== '+name+' ===');
  const result=spawnSync(process.execPath,[fileURLToPath(new URL(name,root))],{cwd,stdio:'inherit',timeout:180000});
  if(result.error||result.signal||result.status!==0){
   failed.push(name);console.error('NEUSPEH:',name,result.error?.message??result.signal??result.status);
  }
 }
 console.log(JSON.stringify({datoteke:scripts.length,uspesne:scripts.length-failed.length,neuspesne:failed}));
 if(failed.length)process.exitCode=1;
}
