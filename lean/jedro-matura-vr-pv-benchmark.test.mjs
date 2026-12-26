// Primerjava na ISTIH 122 odgovorih. Vidni ASCII in RACUN sta ustvarjena
// iz referenčnega AST (ne iz živega inštruktorja ali uporabniškega prikaza).
import { readFileSync } from 'node:fs';
import { createHash } from 'node:crypto';
import { novaTrditev } from '../public/preverjanje/trditev.js';
import { ucniPrimeri } from './jedro-matura-vr-ucni-primeri.mjs';
import { preveriIzvirneIntervale } from './jedro-matura-vr-domena-ast.mjs';
import { ustvariPVSenčniMost } from './jedro-matura-vr-pv-senca.mjs';
const binary={add:"+",sub:"-",mul:"*",div:"/",pow:"^"},rels={eq:"=",lt:"<",le:"<=",gt:">",ge:">="};
function render(t,style){
 if(t.op==="var"&&t.ime==="x")return "x";
 if(t.op==="rat"&&/^-?\d+(?:\/[1-9]\d*)?$/.test(t.vrednost))return "("+t.vrednost+")";
 if(t.op==="log")return style==="visible"?"log_("+render(t.args[0],style)+")("+render(t.args[1],style)+")":"log("+render(t.args[1],style)+","+render(t.args[0],style)+")";
 if(t.op==="sqrt")return "sqrt("+render(t.args[0],style)+")";
 if(t.op==="neg")return "-("+render(t.args[0],style)+")";
 if(Object.hasOwn(binary,t.op))return "("+render(t.args[0],style)+binary[t.op]+render(t.args[1],style)+")";
 throw Error("nepodprt izraz");
}
function endpoint(p){if(!p)throw Error("meja");if(p.q==="0")return p.p;const negative=p.q.startsWith("-"),q=negative?p.q.slice(1):p.q;return p.p+(negative?"-":"+")+q+"*sqrt("+p.d+")";}
function representation(r){
 const rel=rels[r.t.op];if(!rel)throw Error("relacija");
 const eq=rel==="=",f=render(r.t.args[0],"visible")+rel+render(r.t.args[1],"visible"),fm=render(r.t.args[0],"machine")+rel+render(r.t.args[1],"machine"),a=r.answer;
 let visible,machine;
 if(!a.length){visible="{}";machine="none";}
 else if(a.length===1&&a[0].levo===null&&a[0].desno===null){visible="R";machine="all";}
 else if(eq){
  const values=a.map(t=>{if(!t.zaprtoLevo||!t.zaprtoDesno||JSON.stringify(t.levo)!==JSON.stringify(t.desno))throw Error("nekoncna mnozica");return endpoint(t.levo);});
  visible="{"+values.join(",")+"}";machine=values.join(",");
 }else{
  visible=a.map(t=>{if(t.zaprtoLevo&&t.zaprtoDesno&&t.levo&&t.desno&&JSON.stringify(t.levo)===JSON.stringify(t.desno))return "{"+endpoint(t.levo)+"}";return (t.zaprtoLevo?"[":"(")+(t.levo===null?"-oo":endpoint(t.levo))+","+(t.desno===null?"oo":endpoint(t.desno))+(t.zaprtoDesno?"]":")");}).join(" U ");machine=visible;
 }
 return novaTrditev({id:r.id,vrsta:eq?"enacba":"neenacba",besedilo:f+"; x in "+visible,zapis:(eq?"resi":"neenacba")+": "+fm+" | x | "+machine});
}
function benchmarkPV(registry,source){
 const most=ustvariPVSenčniMost(registry,source),rows=ucniPrimeri(),out={odgovori:rows.length,ast:0,besedilni:0,niZapisa:0,brezSodbe:0,poPodrocjih:{},errors:[]};
 for(const r of rows){
  const p=out.poPodrocjih[r.topic]??={skupaj:0,ast:0,besedilni:0,niZapisa:0,brezSodbe:0};p.skupaj++;
  const e=r.truth?"drzi":"ne_drzi";
  const direct=preveriIzvirneIntervale(JSON.stringify({trditev:r.t,neznanka:"x",obmocje:"R",intervali:r.answer}));
  if(direct.diagnostika!=="brez_sodbe"){out.ast++;p.ast++;if(direct.diagnostika!==e)out.errors.push({id:r.id,problem:"AST",direct});}
  let t;try{t=representation(r);}catch{out.niZapisa++;p.niZapisa++;continue;}
  const got=most.preveri(t);
  if(got.diagnostika==="brez_sodbe"){out.brezSodbe++;p.brezSodbe++;}
  else{out.besedilni++;p.besedilni++;if(got.diagnostika!==e)out.errors.push({id:r.id,problem:"besedilni",got});}
  if(!Array.isArray(got.dokazi)||got.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(got,k)))out.errors.push({id:r.id,problem:"neupravicen dokaz"});
 }
 // Pin the fixture source, not a historically observed number of decisions.
 const fixture=readFileSync(new URL("./jedro-matura-vr-ucni-primeri.mjs",import.meta.url));
 const fixtureBlob=createHash("sha1").update("blob "+fixture.length+"\0").update(fixture).digest("hex");
 if(fixtureBlob!=="bedb24b89d99153937f33b201019ff4235b67dc9"||out.odgovori!==122||out.besedilni+out.niZapisa+out.brezSodbe!==out.odgovori)out.errors.push({problem:"spremenjen referencni nabor"});
 if(out.ast<110||out.ast>out.odgovori)out.errors.push({problem:"regresija AST pokritosti",minimum:110,dejansko:out.ast});
 if(out.besedilni<100)out.errors.push({problem:"regresija besedilne pokritosti",minimum:100,dejansko:out.besedilni});
 return out;
}
const registry=readFileSync(new URL("./jedro-matura-vr.json",import.meta.url),"utf8");
const source=readFileSync(new URL("./Evklid/Jedro/MaturaVR.lean",import.meta.url),"utf8");
const result=benchmarkPV(registry,source);
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
