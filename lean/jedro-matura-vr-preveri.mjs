// Namenski offline pregled osnutka; ne produkcijski preverjevalnik in ne Lean elaborator.
import { readFileSync } from 'node:fs';
import { createHash } from 'node:crypto';
import { pathToFileURL } from 'node:url';
function leanMost(p){
 const ast=p.predlog_runtime.matematicni_ast,env=p.predlog_runtime.domene,base=p.lean_izrek.split(".").pop();
 const branches=ast.razlicica===1?[{...ast,id:"glavna"}]:ast.veje;
 const op={add:"+",sub:"-",mul:"*",div:"/",eq:"=",ne:"≠",lt:"<",le:"≤",gt:">",ge:"≥",iff:"↔",implies:"→",or:"∨",and:"∧"};
 const funcs={sqrt:"Real.sqrt",abs:null,ln:"Real.log",sin:"Real.sin",cos:"Real.cos",tan:"Real.tan",asin:"Real.arcsin",acos:"Real.arccos",atan:"Real.arctan"};
 function expr(t,scope){
  if(t.op==="var"){const dom=scope[t.ime];if(!dom)throw Error("unbound "+t.ime);return dom==="N"||dom==="Z"?`(${t.ime} : ℝ)`:t.ime;}
  if(t.op==="rat"){const [a,b]=t.vrednost.split("/");return b?`((${a} : ℝ) / ${b})`:`(${a} : ℝ)`;}
  if(t.op==="pi")return "Real.pi";
  if(t.op==="exists"||t.op==="lambda"){
   const {ime,domena}=t.vezava,ty={R:"ℝ",Z:"ℤ"}[domena];if(!ty)throw Error("binder");
   const body=expr(t.args[0],{...scope,[ime]:domena});
   return t.op==="exists"?`(∃ ${ime} : ${ty}, ${body})`:`(fun ${ime} : ${ty} => ${body})`;
  }
  const a=t.args?.map(v=>expr(v,scope));
  if(Object.hasOwn(op,t.op))return `(${a[0]} ${op[t.op]} ${a[1]})`;
  if(t.op==="neg")return `(-${a[0]})`;
  if(t.op==="abs")return `|${a[0]}|`;
  if(Object.hasOwn(funcs,t.op))return `(${funcs[t.op]} ${a[0]})`;
  if(t.op==="apply")return `(${a[0]} ${a[1]})`;
  if(t.op==="has_deriv_at")return `(HasDerivAt ${a[0]} ${a[1]} ${a[2]})`;
  if(t.op==="log")return `(Real.logb ${a[0]} ${a[1]})`;
  if(t.op==="pow"){
   // Explicit school exponent sorts, not inferred from the real-valued tree.
   const e=t.args[1];
   if(p.id==="POW-005"){
    if(e.op==="rat"&&e.vrednost==="0")return `(${a[0]} ^ (0 : ℤ))`;
    if(e.op==="neg"&&e.args[0].op==="var"&&scope[e.args[0].ime]==="N")return `(${a[0]} ^ (-(${e.args[0].ime} : ℤ)))`;
    if(e.op==="var"&&scope[e.ime]==="N")return `(${a[0]} ^ ${e.ime})`;
    throw Error("power sort");
   }
   return `(${a[0]} ^ ${a[1]})`;
  }
  throw Error("operator "+t.op);
 }
 function proof(v){
  const b=v.id, call=`${base} ${Object.keys(env).filter(k=>!(k==="k"&&["FUN-056","FUN-057","FUN-058"].includes(p.id))).join(" ")}`;
  const projection=(n)=>`${"("+call+")"+n}`;
  const pr={lt:".2.2.1",le:".2.2.2",gt:".1",ge:".2.1"};
  if(/^NUM-01[3-8]$/.test(p.id))return `exact ${call} ${v.pogoji.map((_,i)=>"h"+i).join(" ")}`;
  switch(p.id){
   case "ALG-012":return b==="pristevanje"?`exact ${projection(".1")}`:`exact ${projection(".2")} h0`;
   case "ALG-013":return b==="nenicelni"?`simpa only [zero_sub] using ${projection(".1")} h0`:`exact ${projection(".2")} h0`;
   case "ALG-014":{
    if(b==="pristevanje_lt")return `exact ${projection(".1")}`;
    if(b==="pristevanje_le")return `exact ${projection(".2.1")}`;
    const q=b.includes("_poz_")?".2.2.1":".2.2.2",r=b.endsWith("_lt")?".1":".2";
    return `exact (${projection(q)} h0)${r}`;
   }
   case "ALG-015":{
    const [sign,rel]=b.split("_"),q={poz:".1",neg:".2.1",nic:".2.2"}[sign];
    const term=`(${projection(q)} h0)${pr[rel]}`;
    return sign==="nic"?`exact ${term}`:`simpa only [zero_sub] using ${term}`;
   }
   case "ALG-016":return b==="naprej"?`simpa only [pow_two] using ${projection(".1")}`:`simpa only [pow_two, zero_sub] using ${projection(".2")}`;
   case "ALG-017":return `exact ${call} h0 h1`;
   case "ALG-018":{
    const [sign,rel]=b.split("_");
    const q={gt:".1",lt:".2.1",ge:".2.2.1",le:".2.2.2"}[rel];
    const nz=sign==="poz"?"ne_of_gt h0":"ne_of_lt h0";
    if(b==="poz_gt")return `simpa only [h0, not_lt_of_ge (le_of_lt h0), and_true, and_false, or_false] using (${call} (${nz}))${q}`;
    return `simpa [h0, not_lt_of_ge (le_of_lt h0)] using (${call} (${nz}))${q}`;
   }
   case "POW-005":return `exact (${call} h0)${b==="negativna"?".2":".1"}`;
   case "POW-006":return `simpa only [pow_two] using ${call} h0`;
   case "POW-007":return `simpa only [pow_two] using ${call}`;
   case "POW-008":case "POW-009":return `exact ${call} h0 h1`;
   case "POW-013":return `simpa only [h0, true_and, pow_two] using ${call}`;
   case "FUN-017":{
    const q={realni:".1",dvojna:".2.1",brez_realnih:".2.2.1"}[b];
    return `simpa only [pow_two] using (${call} h0)${q} (by simpa only [pow_two] using h1)`;
   }
   case "FUN-024":case "FUN-027":return `exact ${call} h0 h1 h2`;
   case "FUN-025":case "FUN-026":return `exact ${call} h0 h1 h2 h3`;
   case "FUN-037":return `exact ${call} h0 h1`;
   case "FUN-056":case "FUN-057":return b==="periodicni"?`exact ${projection(".1")} h0 h1`:`exact ${projection(".2")} h0`;
   case "FUN-058":return `rw [← ${call}]\n  simp [h0]`;
   case "DER-006":return `simpa only [pow_two] using ${base} h0 h1 h2`;
   case "INT-004":return `exact ${call} h0`;
   default:throw Error(p.id);
  }
 }
 const bind=Object.entries(env).filter(([k])=>!(k==="k"&&["FUN-056","FUN-057","FUN-058"].includes(p.id))).map(([k,dom])=>`(${k} : ${{R:"ℝ",N:"ℕ",Z:"ℤ",R_to_R:"ℝ → ℝ"}[dom]})`).join(" ");
 return branches.map(v=>`-- ${p.id}/${v.id}\nexample ${bind}${v.pogoji.map((h,i)=>` (h${i} : ${expr(h,env)})`).join("")} : ${expr(v.trditev,env)} := by\n  ${proof(v)}`).join("\n\n");
}
function bridgeBlock(d){
 const parts=d.pravila.filter(p=>p.predlog_runtime?.matematicni_ast).map(leanMost);
 return "-- JEDRO_AST_MOST_ZACETEK\nsection\n\n"+parts.join("\n\n")+"\n\nend\n-- JEDRO_AST_MOST_KONEC";
}
function preveriMost(d,source){
 const errors=[],start="-- JEDRO_AST_MOST_ZACETEK",end="-- JEDRO_AST_MOST_KONEC";
 const count=(d.pravila.filter(p=>p.predlog_runtime?.matematicni_ast)).length;
 if(count!==30||d.meta.predpregled.ast_skupaj!==30)errors.push("manjkajoci AST");
 try{
  const generated=bridgeBlock(d),a=source.indexOf(start),b=source.indexOf(end);
  if(a<0||b<a||source.lastIndexOf(start)!==a||source.lastIndexOf(end)!==b||source.slice(a,b+end.length)!==generated)errors.push("AST/Lean most ni usklajen z registrom");
  if((generated.match(/^example /gm)||[]).length!==61||d.meta.predpregled.ast_most_primeri!==61)errors.push("napacno stevilo vej mostu");
 }catch(e){errors.push("most ni prevedljiv: "+String(e.message));}
 return errors;
}
function testMost(d,src){
 const cases=[
 ["spremenjen operand v tipizirani trditvi",x=>{x.pravila.find(p=>p.id==="NUM-013").predlog_runtime.matematicni_ast.trditev.args[1]={op:"rat",vrednost:"1"};}],
 ["odstranjen pogoj",x=>{x.pravila.find(p=>p.id==="POW-008").predlog_runtime.matematicni_ast.veje[0].pogoji.pop();}],
 ["odstranjena algebrajska veja",x=>{x.pravila.find(p=>p.id==="ALG-015").predlog_runtime.matematicni_ast.veje.pop();}],
 ["manjka AST",x=>{x.pravila.find(p=>p.id==="FUN-025").predlog_runtime.matematicni_ast=null;}],
 ["spremenjen tip vezane spremenljivke",x=>{x.pravila.find(p=>p.id==="FUN-056").predlog_runtime.matematicni_ast.veje[0].trditev.args[1].vezava.domena="R";}],
 ["spremenjena derivacija",x=>{x.pravila.find(p=>p.id==="INT-004").predlog_runtime.matematicni_ast.veje[0].trditev.args[1]={op:"rat",vrednost:"0"};}]
 ];
 const results=cases.map(([name,mutate])=>{const x=JSON.parse(JSON.stringify(d));mutate(x);return {name,uspeh:preveriMost(x,src).length>0};});
 results.push({name:"odstranjen izvorni dokaz",uspeh:preveriMost(d,src.replace("exact num_013 a b c d h0 h1","exact num_014 a b c d h0 h1")).length>0});
 results.push({name:"podvojena oznaka mostu",uspeh:preveriMost(d,src+"\n-- JEDRO_AST_MOST_ZACETEK").length>0});
 return results;
}
function pogodba(p){
 const V=ime=>({op:"var",ime}),R=vrednost=>({op:"rat",vrednost:String(vrednost)}),O=(op,...args)=>({op,args}),Z=R(0),I=R(1);
 const [a,b,c,x,y,q,t,g,f,u,v]=["a","b","c","x","y","q","s","g","f","u","v"].map(V);
 const cmp=(op,a,b=Z)=>O(op,a,b),ne=a=>cmp("ne",a),ge=a=>cmp("ge",a),gt=a=>cmp("gt",a),lt=a=>cmp("lt",a),eq=a=>cmp("eq",a);
 const D=O("sub",O("mul",b,b),O("mul",O("mul",R(4),a),c)),L=[gt(a),cmp("ne",a,I),gt(x)],rels=["lt","le","gt","ge"],GX=O("apply",g,x);
 const domains={
 "NUM-013":"a:R b:R c:R d:R","NUM-014":"a:R b:R c:R d:R","NUM-015":"a:R b:R c:R d:R","NUM-016":"a:R b:R c:R d:R","NUM-017":"a:R b:R c:R","NUM-018":"a:R b:R c:R d:R",
 "ALG-012":"a:R b:R c:R","ALG-013":"a:R b:R x:R","ALG-014":"a:R b:R c:R","ALG-015":"a:R b:R x:R","ALG-016":"a:R b:R","ALG-017":"p:R q:R r:R s:R","ALG-018":"p:R q:R",
 "POW-005":"a:R n:N","POW-006":"a:R","POW-007":"x:R","POW-008":"a:R b:R","POW-009":"a:R b:R","POW-013":"u:R v:R",
 "FUN-017":"a:R b:R c:R x:R","FUN-024":"a:R x:R y:R","FUN-025":"a:R x:R y:R","FUN-026":"a:R x:R y:R","FUN-027":"a:R x:R n:R","FUN-037":"p:R_to_R q:R_to_R g:R_to_R x:R","FUN-056":"a:R x:R k:Z","FUN-057":"a:R x:R k:Z","FUN-058":"a:R x:R k:Z","DER-006":"f:R_to_R g:R_to_R u:R v:R x:R","INT-004":"C:R x:R"
 }[p.id];
 const guards={
 "NUM-013":{glavna:[ne(b),ne(V("d"))]},"NUM-014":{glavna:[ne(b),ne(V("d"))]},"NUM-015":{glavna:[ne(b),ne(V("d"))]},"NUM-016":{glavna:[ne(b),ne(c),ne(V("d"))]},"NUM-017":{glavna:[ne(b),ne(c)]},"NUM-018":{glavna:[ne(b),ne(V("d"))]},
 "ALG-012":{pristevanje:[],mnozenje:[ne(c)]},"ALG-013":{nenicelni:[ne(a)],nicelni:[eq(a)]},
 "ALG-014":Object.fromEntries(["lt","le"].flatMap(r=>[["pristevanje_"+r,[]],["mnozenje_poz_"+r,[gt(c)]],["mnozenje_neg_"+r,[lt(c)]]])),
 "ALG-015":Object.fromEntries(["poz","neg","nic"].flatMap(sign=>rels.map(r=>[sign+"_"+r,[sign==="poz"?gt(a):sign==="neg"?lt(a):eq(a)]]))),
 "ALG-016":{naprej:[],obe_veji:[]},"ALG-017":{krizni_produkt:[ne(q),ne(t)]},
 "ALG-018":Object.fromEntries(["poz","neg"].flatMap(sign=>rels.map(r=>[sign+"_"+r,[sign==="poz"?gt(q):lt(q)]]))),
 "POW-005":{negativna:[ne(a)],nicelna:[ne(a)]},"POW-006":{kvadrat_korena:[ge(a)]},"POW-007":{koren_kvadrata:[]},"POW-008":{produkt:[ge(a),ge(b)]},"POW-009":{kolicnik:[ge(a),gt(b)]},"POW-013":{iracionalna:[ge(u)]},
 "FUN-017":{realni:[ne(a),ge(D)],dvojna:[ne(a),eq(D)],brez_realnih:[ne(a),lt(D)]},
 "FUN-024":{definicija:L},"FUN-025":{produkt:[...L,gt(y)]},"FUN-026":{kolicnik:[...L,gt(y)]},"FUN-027":{potenca:L},
 "FUN-037":{krajsanje:[ne(O("apply",q,x)),ne(GX)]},
 "FUN-056":{periodicni:[cmp("ge",a,R(-1)),cmp("le",a,I)],brez_resitev:[cmp("gt",O("abs",a),I)]},
 "FUN-057":{periodicni:[cmp("ge",a,R(-1)),cmp("le",a,I)],brez_resitev:[cmp("gt",O("abs",a),I)]},
 "FUN-058":{periodicni:[ne(O("cos",x))]},
 "DER-006":{kolicnik:[O("has_deriv_at",f,u,x),O("has_deriv_at",g,v,x),ne(GX)]},
 "INT-004":{lokalna_primitiva:[ne(x)]}
 }[p.id];
 if(!domains||!guards)return null;
 return {domains:Object.fromEntries(domains.split(" ").map(x=>x.split(":"))),guards};
}
function pogodbeneNapake(p){
 const ast=p.predlog_runtime?.matematicni_ast,expected=pogodba(p);
 if(!ast)return expected?["manjka pogodba "+p.id]:[];
 if(!expected)return ["neznana pogodba "+p.id];
 const errors=[],canonical=x=>JSON.stringify(x,Object.keys(x||{}).sort());
 const actual=p.predlog_runtime.domene;
 if(!actual||canonical(actual)!==canonical(expected.domains))errors.push("neskladne domene "+p.id);
 const branches=ast.razlicica===1?[{...ast,id:"glavna"}]:ast.veje;
 if(!Array.isArray(branches))return [...errors,"manjkajo veje "+p.id];
 if(JSON.stringify(branches.map(b=>b.id).sort())!==JSON.stringify(Object.keys(expected.guards).sort()))errors.push("neskladne veje "+p.id);
 for(const b of branches){
  if(JSON.stringify(b.pogoji)!==JSON.stringify(expected.guards[b.id]))errors.push("neskladni pogodbeni pogoji "+p.id+"/"+b.id);
  const op=p.id==="ALG-016"&&b.id==="naprej"?"implies":p.id==="FUN-017"&&b.id==="brez_realnih"||["FUN-056","FUN-057"].includes(p.id)&&b.id==="brez_resitev"?"ne":["DER-006","INT-004"].includes(p.id)?"has_deriv_at":["NUM-018","POW-013","FUN-017","FUN-024","FUN-056","FUN-057","FUN-058"].includes(p.id)||p.id.startsWith("ALG-")?"iff":"eq";
  if(b.trditev?.op!==op)errors.push("neskladna smer ali relacija "+p.id+"/"+b.id);
 }
 return errors;
}
function testPogodbe(d){
 const result={veje:0,mutacije:0,napake:[]};
 for(const p of d.pravila.filter(p=>p.predlog_runtime?.matematicni_ast)){
  const ast=p.predlog_runtime.matematicni_ast,bs=ast.razlicica===1?[{...ast,id:"glavna"}]:ast.veje;
  result.napake.push(...pogodbeneNapake(p));
  for(let i=0;i<bs.length;i++){
   result.veje++;
   for(const action of ["guard","relation"]){
    const cp=JSON.parse(JSON.stringify(p)),a=cp.predlog_runtime.matematicni_ast,b=a.razlicica===1?a:a.veje[i];
    if(action==="guard"){if(b.pogoji.length)b.pogoji.pop();else b.pogoji.push({op:"eq",args:[{op:"rat",vrednost:"0"},{op:"rat",vrednost:"1"}]});}
    else b.trditev.op=b.trditev.op==="iff"?"implies":"iff";
    result.mutacije++;if(!pogodbeneNapake(cp).length)result.napake.push(p.id+"/"+bs[i].id+"/"+action);
   }
  }
  const cp=JSON.parse(JSON.stringify(p)),k=Object.keys(cp.predlog_runtime.domene)[0];cp.predlog_runtime.domene[k]="Z";result.mutacije++;if(!pogodbeneNapake(cp).length)result.napake.push(p.id+"/domain");
 }
 return result;
}
function pricaVeje(p,b){
 const vars={...p.predlog_runtime.domene};
 const guards=b.pogoji;
 if(!guards.length)return {veja:b.id,status:"brez_predpostavk"};
 const vals=Object.fromEntries(Object.entries(vars).map(([v,t])=>[v,t==="R_to_R"?"identity":"1"]));
 const ops={add:"+",sub:"-",mul:"*",div:"/",eq:"=",ne:"≠",lt:"<",le:"≤",gt:">",ge:"≥",and:"∧"};
 if(p.id==="ALG-013"&&b.id==="nicelni")vals.a="0";
 if(p.id==="ALG-014"&&b.id.includes("_neg_"))vals.c="-1";
 if(p.id==="ALG-015")vals.a=b.id.startsWith("nic_")?"0":b.id.startsWith("neg_")?"-1":"1";
 if(p.id==="ALG-018"&&b.id.startsWith("neg_"))vals.q="-1";
 if(p.id==="FUN-017"){vals.a="1";vals.b="0";vals.c=b.id==="realni"?"-1":b.id==="dvojna"?"0":"1";}
 if(["FUN-024","FUN-025","FUN-026","FUN-027"].includes(p.id))vals.a="2";
 if(["FUN-056","FUN-057"].includes(p.id))vals.a=b.id==="brez_resitev"?"2":"0";
 if(p.id==="FUN-058")vals.x="0";
 // Both functions are the identity; at 1 the denominator is nonzero and both derivatives are 1.
 function render(t){
  if(t.op==="var"){if(!Object.hasOwn(vals,t.ime))throw Error("unbound "+t.ime);return vars[t.ime]==="R_to_R"?"(fun t : ℝ => t)":`(${vals[t.ime]} : ℝ)`;}
  if(t.op==="rat"){if(!/^-?\d+$/.test(t.vrednost))throw Error("unsupported constant");return `(${t.vrednost} : ℝ)`;}
  const a=t.args?.map(render);
  if(Object.hasOwn(ops,t.op))return `(${a[0]} ${ops[t.op]} ${a[1]})`;
  if(t.op==="abs")return `|${a[0]}|`;
  if(t.op==="cos")return `(Real.cos ${a[0]})`;
  if(t.op==="apply")return `(${a[0]} ${a[1]})`;
  if(t.op==="has_deriv_at")return `(HasDerivAt ${a[0]} ${a[1]} ${a[2]})`;
  throw Error("unsupported guard "+t.op);
 }
 function test(t){
  if(t.op==="var")return vars[t.ime]==="R_to_R"?{fn:"id"}:BigInt(vals[t.ime]);
  if(t.op==="rat")return BigInt(t.vrednost);
  const a=t.args.map(test),x=a[0],y=a[1];
  switch(t.op){case "add":return x+y;case "sub":return x-y;case "mul":return x*y;case "eq":return x===y;case "ne":return x!==y;case "lt":return x<y;case "le":return x<=y;case "gt":return x>y;case "ge":return x>=y;case "abs":return x<0n?-x:x;case "apply":if(x.fn==="id")return y;break;case "cos":if(x===0n)return 1n;break;case "has_deriv_at":if(x.fn==="id")return y===1n;break;}
  throw Error("unsupported test "+t.op);
 }
 if(!guards.every(t=>test(t)===true))throw Error("unsatisfied witness "+p.id+"/"+b.id);
 const prop=guards.map(render).join(" ∧ ");
 const proof=p.id==="DER-006"?"  exact ⟨hasDerivAt_id (1 : ℝ), hasDerivAt_id (1 : ℝ), by norm_num⟩":"  norm_num";
 return {veja:b.id,status:"pripravljena_lean_prica",prireditve:vals,lean:`-- ${p.id}/${b.id}\nexample : ${prop} := by\n${proof}`};
}
function priceBlock(d){
 const examples=[];
 for(const p of d.pravila.filter(p=>p.predlog_runtime?.matematicni_ast)){
  const a=p.predlog_runtime.matematicni_ast,bs=a.razlicica===1?[{...a,id:"glavna"}]:a.veje;
  for(const b of bs){const w=pricaVeje(p,b);if(w.lean)examples.push(w.lean);}
 }
 return "-- JEDRO_AST_PRICE_ZACETEK\nsection\n\n"+examples.join("\n\n")+"\n\nend\n-- JEDRO_AST_PRICE_KONEC";
}
function preveriPrice(d,source){
 const errors=[];let total=0,closed=0,unconditional=0;
 for(const p of d.pravila.filter(p=>p.predlog_runtime?.matematicni_ast)){
  const a=p.predlog_runtime.matematicni_ast,bs=a.razlicica===1?[{...a,id:"glavna"}]:a.veje;
  try{const expected=bs.map(b=>pricaVeje(p,b));total+=expected.length;closed+=expected.filter(w=>w.lean).length;unconditional+=expected.filter(w=>!w.lean).length;if(JSON.stringify(expected)!==JSON.stringify(p.predlog_runtime.price_vej))errors.push("neskladne price "+p.id);}
  catch(e){errors.push(String(e.message));}
 }
 try{const block=priceBlock(d),a=source.indexOf("-- JEDRO_AST_PRICE_ZACETEK"),b=source.indexOf("-- JEDRO_AST_PRICE_KONEC");if(a<0||b<a||source.slice(a,b+"-- JEDRO_AST_PRICE_KONEC".length)!==block)errors.push("neskladen blok pric");}catch(e){errors.push(String(e.message));}
 if(total!==61||closed+unconditional!==61)errors.push("nepopoln popis pric");
 return {total,closed,unconditional,errors};
}
function astV3Napake(p){
 const ast=p.predlog_runtime?.matematicni_ast,errors=[],env={...p.predlog_runtime.domene};
 const expected={"POW-005":["negativna","nicelna"],"POW-006":["kvadrat_korena"],"POW-007":["koren_kvadrata"],"POW-008":["produkt"],"POW-009":["kolicnik"],"POW-013":["iracionalna"],"FUN-017":["realni","dvojna","brez_realnih"],"FUN-024":["definicija"],"FUN-025":["produkt"],"FUN-026":["kolicnik"],"FUN-027":["potenca"],"FUN-037":["krajsanje"],"FUN-056":["periodicni","brez_resitev"],"FUN-057":["periodicni","brez_resitev"],"FUN-058":["periodicni"],"DER-006":["kolicnik"],"INT-004":["lokalna_primitiva"]}[p.id];
 function type(t,scope,depth=0){
  if(!t||typeof t!=="object"||depth>32)return "bad";
  if(t.op==="var")return Object.hasOwn(scope,t.ime)?(scope[t.ime]==="R_to_R"?"fn":["R","N","Z"].includes(scope[t.ime])?"num":"bad"):"bad";
  if(t.op==="rat")return typeof t.vrednost==="string"&&t.vrednost.length<=80&&/^-?\d+(?:\/[1-9]\d*)?$/.test(t.vrednost)?"num":"bad";
  if(t.op==="pi")return "num";
  if(!Array.isArray(t.args))return "bad";
  if(t.op==="exists"||t.op==="lambda"){
   const b=t.vezava;
   if(!b||!["R","Z"].includes(b.domena)||! /^[a-z][a-z0-9_]*$/.test(b.ime)||t.args.length!==1)return "bad";
   const local={...scope,[b.ime]:b.domena};
   const ty=type(t.args[0],local,depth+1);
   return t.op==="exists"&&ty==="bool"?"bool":t.op==="lambda"&&b.domena==="R"&&ty==="num"?"fn":"bad";
  }
  const tys=t.args.map(a=>type(a,scope,depth+1)).join(",");
  if(["add","sub","mul","div","pow","log"].includes(t.op)&&tys==="num,num")return "num";
  if(["neg","abs","sqrt","ln","sin","cos","tan","asin","acos","atan"].includes(t.op)&&tys==="num")return "num";
  if(["eq","ne","lt","le","gt","ge"].includes(t.op)&&tys==="num,num")return "bool";
  if(["and","or","iff","implies"].includes(t.op)&&tys==="bool,bool")return "bool";
  if(t.op==="apply"&&tys==="fn,num")return "num";
  if(t.op==="has_deriv_at"&&tys==="fn,num,num")return "bool";
  return "bad";
 }
 if(!expected||ast.razlicica!==3||ast.odobreno!==false||ast.lean_izrek!==p.lean_izrek||!Array.isArray(ast.veje)){return ["neveljaven AST v3 "+p.id];}
 if(JSON.stringify(ast.veje.map(v=>v.id).sort())!==JSON.stringify(expected.slice().sort()))errors.push("manjkajoca ali podvojena veja "+p.id);
 const symbolic=["FUN-037","FUN-056","FUN-057","FUN-058","DER-006","INT-004"].includes(p.id);
 for(const b of ast.veje){
  if(b.motor!==(symbolic?"simbolni":"racionalni_delni")||!Array.isArray(b.pogoji)||b.pogoji.some(t=>type(t,env)!=="bool")||type(b.trditev,env)!=="bool")errors.push("neveljavna veja "+p.id+"/"+b.id);
 }
 return errors;
}
function astNapake(p){
 const ast=p.predlog_runtime?.matematicni_ast;
 if(ast===null||ast===undefined)return [];
 if(ast.razlicica===3)return astV3Napake(p);
 const napake=[],vars=p.predlog_runtime.domene,arith=["add","sub","mul","div"];
 function tip(t,depth=0){
  if(!t||typeof t!=="object"||depth>32)return "bad";
  if(t.op==="var")return vars&&Object.hasOwn(vars,t.ime)&&vars[t.ime]==="R"?"rat":"bad";
  if(t.op==="rat")return typeof t.vrednost==="string"&&/^-?\d+(?:\/[1-9]\d*)?$/.test(t.vrednost)&&t.vrednost.length<=80?"rat":"bad";
  if(!Array.isArray(t.args)||t.args.length!==2)return "bad";
  const [a,b]=t.args.map(x=>tip(x,depth+1));
  if(arith.includes(t.op)&&a==="rat"&&b==="rat")return "rat";
  if(["eq","ne","lt","le","gt","ge"].includes(t.op)&&a==="rat"&&b==="rat")return "bool";
  if(["iff","implies","or","and"].includes(t.op)&&a==="bool"&&b==="bool")return "bool";
  return "bad";
 }
 if(ast.odobreno!==false||ast.lean_izrek!==p.lean_izrek)napake.push("neveljaven AST ali odobritev "+p.id);
 const expected=(p.predlog_runtime.glavna_veja?.predpostavke||[]).map(g=>({op:g.op,args:[{op:"var",ime:g.levo},{op:"rat",vrednost:g.desno?.vrednost}]}));
 function valid(v){return v&&Array.isArray(v.pogoji)&&v.pogoji.every(t=>tip(t)==="bool")&&tip(v.trditev)==="bool";}
 if(ast.razlicica===1){
  if(!/^NUM-01[3-8]$/.test(p.id)||!valid(ast))napake.push("neveljaven tip AST "+p.id);
  if(JSON.stringify(ast.pogoji)!==JSON.stringify(expected))napake.push("neskladni pogoji AST "+p.id);
 }else if(ast.razlicica===2){
  const rs=["lt","le","gt","ge"], signs=["poz","neg","nic"];
  const wanted={"ALG-012":["pristevanje","mnozenje"],"ALG-013":["nenicelni","nicelni"],"ALG-014":["pristevanje_lt","pristevanje_le","mnozenje_poz_lt","mnozenje_poz_le","mnozenje_neg_lt","mnozenje_neg_le"],"ALG-015":signs.flatMap(s=>rs.map(r=>s+"_"+r)),"ALG-016":["naprej","obe_veji"],"ALG-017":["krizni_produkt"],"ALG-018":signs.slice(0,2).flatMap(s=>rs.map(r=>s+"_"+r))}[p.id];
  if(!wanted||!Array.isArray(ast.veje)||ast.veje.some(v=>!valid(v))||JSON.stringify(ast.veje.map(v=>v.id).sort())!==JSON.stringify(wanted.slice().sort()))napake.push("neveljavne ali manjkajoce veje "+p.id);
  if(JSON.stringify(ast.veje?.[0]?.pogoji)!==JSON.stringify(expected))napake.push("neskladni pogoji glavne veje "+p.id);
 }else napake.push("neznana razlicica AST "+p.id);
 return napake;
}
function racionalniOrodja(values){
 function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b!==0n){const t=a%b;a=b;b=t;}return a;}
 function rat(n,d){if(d===0n)throw Error("domena");if(d<0n){n=-n;d=-d;}const g=gcd(n,d);return [n/g,d/g];}
 function read(x){if(typeof x!=="string"||x.length>80||! /^-?\d+(?:\/[1-9]\d*)?$/.test(x))throw Error("neznano");const [n,d="1"]=x.split("/");return rat(BigInt(n),BigInt(d));}
 function power(a,b){const [n,d]=a,[m,e]=b;if(e!==1n||m>64n||m< -64n)throw Error("neznano");if(n===0n&&m<=0n)throw Error("domena");return m<0n?rat(d**(-m),n**(-m)):rat(n**m,d**m);}
 function isqrt(n){if(n<0n)throw Error("domena");if(n<2n)return n;let a=n,b=(a+1n)/2n;while(b<a){a=b;b=(a+n/a)/2n;}if(a*a!==n)throw Error("neznano");return a;}
 function ev(t){
  if(t.op==="var"){if(!Object.hasOwn(values,t.ime))throw Error("neznano");return read(values[t.ime]);}
  if(t.op==="rat")return read(t.vrednost);
  if(!["add","sub","mul","div","pow","log","neg","abs","sqrt","eq","ne","lt","le","gt","ge","iff","implies","and","or"].includes(t.op))throw Error("neznano");
  const a=ev(t.args[0]);
  if(t.op==="neg")return [-a[0],a[1]];
  if(t.op==="abs")return [a[0]<0n?-a[0]:a[0],a[1]];
  if(t.op==="sqrt")return rat(isqrt(a[0]),isqrt(a[1]));
  const b=ev(t.args[1]);
  if(t.op==="iff")return a===b;
  if(t.op==="implies")return !a||b;
  if(t.op==="or")return a||b;
  if(t.op==="and")return a&&b;
  const [n,d]=a,[m,e]=b;
  switch(t.op){
   case "add":return rat(n*e+m*d,d*e);case "sub":return rat(n*e-m*d,d*e);case "mul":return rat(n*m,d*e);case "div":return rat(n*e,d*m);
   case "pow":return power(a,b);
   case "log":{if(n<=0n||n===d||m<=0n)throw Error("domena");for(let j=-12;j<=12;j++){const v=power(a,[BigInt(j),1n]);if(v[0]===m&&v[1]===e)return [BigInt(j),1n];}throw Error("neznano");}
   case "eq":return n===m&&d===e;case "ne":return n!==m||d!==e;case "lt":return n*e<m*d;case "le":return n*e<=m*d;case "gt":return n*e>m*d;case "ge":return n*e>=m*d;default:throw Error("neznano");
  }
 }
 return {read,ev};
}
function racunAST(p,values,veja=null){
 const {read,ev}=racionalniOrodja(values);
 try{
  if(astNapake(p).length)return "brez_sodbe";
  const ast=p.predlog_runtime.matematicni_ast;if(!ast)return "brez_sodbe";
  const rule=ast.razlicica===1?ast:ast.veje.find(v=>v.id===veja);if(!rule||rule.motor==="simbolni")return "brez_sodbe";
  for(const [k,dom] of Object.entries(p.predlog_runtime.domene)){if(!Object.hasOwn(values,k)||dom==="R_to_R")return "brez_sodbe";const [n,d]=read(values[k]);if((dom==="N"||dom==="Z")&&d!==1n||dom==="N"&&n<0n)return "brez_sodbe";}
  if(!rule.pogoji.every(t=>ev(t)===true))return ast.razlicica===1?"neveljavna_domena":"pogoj_ne_drzi";
  return ev(rule.trditev)===true?"drzi":"ne_drzi";
 }catch(e){return e.message==="domena"?"neveljavna_domena":"brez_sodbe";}
}
function testV3(d){
 const cases=[
 ["POW-005","negativna",{a:"-2",n:"3"},"drzi"],["POW-005","negativna",{a:"0",n:"2"},"pogoj_ne_drzi"],["POW-005","negativna",{a:"2",n:"-1"},"brez_sodbe"],["POW-005","nicelna",{a:"-2",n:"0"},"drzi"],["POW-005","nicelna",{a:"0",n:"0"},"pogoj_ne_drzi"],
 ["POW-006","kvadrat_korena",{a:"9/4"},"drzi"],["POW-006","kvadrat_korena",{a:"-1"},"pogoj_ne_drzi"],["POW-006","kvadrat_korena",{a:"2"},"brez_sodbe"],["POW-006","kvadrat_korena",{a:"0"},"drzi"],
 ["POW-007","koren_kvadrata",{x:"-3/2"},"drzi"],["POW-007","koren_kvadrata",{x:"0"},"drzi"],
 ["POW-008","produkt",{a:"4",b:"9"},"drzi"],["POW-008","produkt",{a:"-1",b:"-1"},"pogoj_ne_drzi"],["POW-008","produkt",{a:"2",b:"8"},"brez_sodbe"],["POW-008","produkt",{a:"0",b:"4"},"drzi"],
 ["POW-009","kolicnik",{a:"4",b:"9"},"drzi"],["POW-009","kolicnik",{a:"0",b:"0"},"pogoj_ne_drzi"],["POW-009","kolicnik",{a:"0",b:"9"},"drzi"],
 ["POW-013","iracionalna",{u:"4",v:"-2"},"drzi"],["POW-013","iracionalna",{u:"4",v:"2"},"drzi"],["POW-013","iracionalna",{u:"-1",v:"0"},"pogoj_ne_drzi"],["POW-013","iracionalna",{u:"0",v:"0"},"drzi"],
 ["FUN-017","realni",{a:"1",b:"0",c:"-1",x:"-1"},"drzi"],["FUN-017","realni",{a:"1",b:"0",c:"-1",x:"1"},"drzi"],["FUN-017","realni",{a:"1",b:"0",c:"-1",x:"2"},"drzi"],["FUN-017","realni",{a:"0",b:"2",c:"1",x:"1"},"pogoj_ne_drzi"],["FUN-017","realni",{a:"1",b:"0",c:"-2",x:"0"},"brez_sodbe"],["FUN-017","dvojna",{a:"1",b:"2",c:"1",x:"-1"},"drzi"],["FUN-017","brez_realnih",{a:"1",b:"0",c:"1",x:"0"},"drzi"],
 ["FUN-024","definicija",{a:"2",x:"8",y:"3"},"drzi"],["FUN-024","definicija",{a:"1",x:"8",y:"3"},"pogoj_ne_drzi"],["FUN-024","definicija",{a:"2",x:"3",y:"1"},"brez_sodbe"],["FUN-024","definicija",{a:"1/2",x:"1",y:"0"},"drzi"],
 ["FUN-025","produkt",{a:"2",x:"8",y:"2"},"drzi"],["FUN-025","produkt",{a:"2",x:"-8",y:"-2"},"pogoj_ne_drzi"],
 ["FUN-026","kolicnik",{a:"2",x:"8",y:"2"},"drzi"],["FUN-026","kolicnik",{a:"2",x:"-8",y:"-2"},"pogoj_ne_drzi"],
 ["FUN-027","potenca",{a:"2",x:"4",n:"-1"},"drzi"],["FUN-027","potenca",{a:"2",x:"-2",n:"2"},"pogoj_ne_drzi"],["FUN-027","potenca",{a:"2",x:"4",n:"1/2"},"brez_sodbe"],
 ["FUN-037","krajsanje",{x:"0"},"brez_sodbe"],["FUN-056","periodicni",{a:"0",x:"0"},"brez_sodbe"],["FUN-057","brez_resitev",{a:"2",x:"0"},"brez_sodbe"],["FUN-058","periodicni",{a:"0",x:"0"},"brez_sodbe"],["DER-006","kolicnik",{x:"0"},"brez_sodbe"],["INT-004","lokalna_primitiva",{x:"0",C:"0"},"brez_sodbe"]
 ];
 const out={primeri:0,drzi:0,pogoj_ne_drzi:0,brez_sodbe:0,ne_drzi:0,napake:[],mutacije:0};
 const get=id=>d.pravila.find(p=>p.id===id);
 function check(id,branch,v,expected,custom=null){const got=racunAST(custom||get(id),v,branch);out.primeri++;if(Object.hasOwn(out,got))out[got]++;if(got!==expected)out.napake.push({id,branch,v,expected,got});}
 for(const e of cases)check(...e);
 for(const a of ["-4","-1","0","1","4","9/4"])for(const n of ["0","1","2","3"]){check("POW-005","negativna",{a,n},a==="0"?"pogoj_ne_drzi":"drzi");check("POW-005","nicelna",{a,n},a==="0"?"pogoj_ne_drzi":"drzi");}
 for(const x of ["-5/2","-1/3","-1","0","1","2/3","3"])check("POW-007","koren_kvadrata",{x},"drzi");
 for(const a of ["-1","0","1","4","9/4"])for(const b of ["-1","0","1","4","9/4"]){
  check("POW-008","produkt",{a,b},a.startsWith("-")||b.startsWith("-")?"pogoj_ne_drzi":"drzi");
  check("POW-009","kolicnik",{a,b},a.startsWith("-")||b.startsWith("-")||b==="0"?"pogoj_ne_drzi":"drzi");
 }
 for(const p of d.pravila.filter(p=>p.predlog_runtime?.matematicni_ast?.razlicica===3)){
  const q=JSON.parse(JSON.stringify(p));q.predlog_runtime.matematicni_ast.veje.pop();out.mutacije++;if(!astV3Napake(q).length)out.napake.push({id:p.id,mutation:"missing branch"});
  const r=JSON.parse(JSON.stringify(p));r.predlog_runtime.matematicni_ast.veje[0].trditev={op:"var",ime:"unbound"};out.mutacije++;if(!astV3Napake(r).length)out.napake.push({id:p.id,mutation:"type"});
 }
 // A false but well-typed proposed identity is not a proof.
 const q=JSON.parse(JSON.stringify(get("POW-007")));q.predlog_runtime.matematicni_ast.veje[0].trditev.args[1]={op:"var",ime:"x"};check("POW-007","koren_kvadrata",{x:"-3"},"ne_drzi",q);
 return out;
}
function testAlgebra(d){
 const out={primeri:0,veljavni:0,pogoj_ne_drzi:0,napake:[],po_pravilih:{},dodatni:0};
 const vals=["-2","-1","0","1","2"],fractions=["-3/2","-1/3","0","2/3","5/2"];
 const sign=s=>s==="0"?0:s.startsWith("-")?-1:1;
 // Independent guard oracle based on the school-case classification, not the AST.
 function applicable(id,branch,v){
  switch(id){case "ALG-012":return branch==="pristevanje"||sign(v.c)!==0;
   case "ALG-013":return branch==="nicelni"?sign(v.a)===0:sign(v.a)!==0;
   case "ALG-014":return branch.startsWith("pristevanje")||(branch.includes("_poz_")?sign(v.c)>0:sign(v.c)<0);
   case "ALG-015":return branch.startsWith("poz_")?sign(v.a)>0:branch.startsWith("neg_")?sign(v.a)<0:sign(v.a)===0;
   case "ALG-016":return true;
   case "ALG-017":return sign(v.q)!==0&&sign(v.s)!==0;
   case "ALG-018":return branch.startsWith("poz_")?sign(v.q)>0:sign(v.q)<0;
   default:throw Error("id");}
 }
 for(const p of d.pravila.filter(p=>p.predlog_runtime?.matematicni_ast?.razlicica===2)){
  const keys=Object.keys(p.predlog_runtime.domene),bs=p.predlog_runtime.matematicni_ast.veje,row={primeri:0,veljavni:0,pogoj_ne_drzi:0};
  function grid(set,idx=0,v={}){if(idx!==keys.length){for(const value of set)grid(set,idx+1,{...v,[keys[idx]]:value});return;}
   for(const b of bs){const expected=applicable(p.id,b.id,v)?"drzi":"pogoj_ne_drzi";const got=racunAST(p,v,b.id);out.primeri++;row.primeri++;if(got!==expected)out.napake.push({id:p.id,veja:b.id,v,expected,got});if(got==="drzi"){out.veljavni++;row.veljavni++;}else if(got==="pogoj_ne_drzi"){out.pogoj_ne_drzi++;row.pogoj_ne_drzi++;}}
  }
  grid(vals);grid(fractions);out.po_pravilih[p.id]=row;
  const copy=()=>JSON.parse(JSON.stringify(p)),known=Object.fromEntries(keys.map(k=>[k,"1"])),id=bs[0].id;
  for(const [label,mut] of [["manjka veja",(q,v)=>q.predlog_runtime.matematicni_ast.veje.pop()],["neznan operator",(q,v)=>q.predlog_runtime.matematicni_ast.veje[0].trditev.op="eval"],["manjka vrednost",(q,v)=>delete v[keys[0]]]]){
   const q=copy(),v={...known};mut(q,v);const got=racunAST(q,v,id);out.dodatni++;if(got!=="brez_sodbe")out.napake.push({id:p.id,label,got});
  }
 }
 // Counterexamples to three specifically incorrect transformations. They must be rejected,
 // even though the mutated tree is type-correct.
 const cases=[
 ["ALG-014","mnozenje_neg_lt",{a:"1",b:"2",c:"-1"},v=>{v.trditev.args[1].op="lt";}],
 ["ALG-016","obe_veji",{a:"-3",b:"3"},v=>{v.trditev.args[1]=v.trditev.args[1].args[0];}],
 ["ALG-015","neg_lt",{a:"-1",b:"1",x:"2"},v=>{v.trditev.args[1].op="lt";}]
 ];
 for(const [id,bid,values,mut] of cases){const p=JSON.parse(JSON.stringify(d.pravila.find(p=>p.id===id)));mut(p.predlog_runtime.matematicni_ast.veje.find(v=>v.id===bid));const got=racunAST(p,values,bid);out.dodatni++;if(got!=="ne_drzi")out.napake.push({id,bid,got});}
 return out;
}
function testUlomki(d){
 const out={primeri:0,veljavni:0,neveljavna_domena:0,napake:[],po_pravilih:{},dodatni:0};
 const vals=["-2","-1","0","1","2"], fractions=["-3/2","-1/3","0","2/3","5/2"];
 for(const p of d.pravila.filter(p=>p.predlog_runtime?.matematicni_ast?.razlicica===1)){
  const keys=Object.keys(p.predlog_runtime.domene),row={primeri:0,veljavni:0,neveljavna_domena:0};
  function check(v){
   const zero=k=>v[k]==="0";
   const invalid=zero("b")||(p.id!=="NUM-017"&&zero("d"))||(["NUM-016","NUM-017"].includes(p.id)&&zero("c"));
   const expected=invalid?"neveljavna_domena":"drzi";
   const got=racunAST(p,v);out.primeri++;row.primeri++;
   if(got!==expected)out.napake.push({id:p.id,v,expected,got});
   if(got==="drzi"){out.veljavni++;row.veljavni++;}else if(got==="neveljavna_domena"){out.neveljavna_domena++;row.neveljavna_domena++;}
  }
  function grid(set,idx=0,v={}){if(idx===keys.length){check(v);return;}for(const value of set)grid(set,idx+1,{...v,[keys[idx]]:value});}
  grid(vals);grid(fractions);out.po_pravilih[p.id]=row;
  const known=Object.fromEntries(keys.map(k=>[k,"1"]));
  for(const [label,mut,expected] of [
   ["manjka vrednost",(q,v)=>delete v.b,"brez_sodbe"],
   ["neveljaven zapis",(q,v)=>v.b="1/0","brez_sodbe"],
   ["manjka pogoj",(q,v)=>q.predlog_runtime.matematicni_ast.pogoji.pop(),"brez_sodbe"],
   ["neveljaven operator",(q,v)=>q.predlog_runtime.matematicni_ast.trditev.op="eval","brez_sodbe"],
   ["lažna trditev",(q,v)=>{q.predlog_runtime.matematicni_ast.trditev={op:"eq",args:[{op:"rat",vrednost:"1"},{op:"rat",vrednost:"2"}]};},"ne_drzi"]
  ]){const q=JSON.parse(JSON.stringify(p)),v={...known};mut(q,v);const got=racunAST(q,v);out.dodatni++;if(got!==expected)out.napake.push({id:p.id,label,expected,got});}
 }
 return out;
}
function preglej(d,src,preveriKandidata=null){
 const errors=[],prefix="Evklid.Jedro.MaturaVR.",registry=new Map(),ids=new Set(),candidates=new Set();
 const declarations=[...src.matchAll(/^theorem\s+([A-Za-z0-9_']+)\s/gm)].map(x=>prefix+x[1]);
 const fail=x=>errors.push(x);
 if(!Array.isArray(d.pravila))return {errors:["pravila niso seznam"]};
 if(new Set(declarations).size!==declarations.length)fail("podvojena deklaracija v viru");
 for(const p of d.pravila){
  if(typeof p.id!=="string"||!/^[A-Z]+-\d{3}$/.test(p.id)||ids.has(p.id))fail("neveljaven/podvojen ID "+p.id);ids.add(p.id);
  if(p.predpregled?.pregledani_podpis!==p.formalni_tip)fail("zastarel predpregled "+p.id);
  const review=p.predpregled?.vsebinski_zapis;
  if(!review)fail("manjka vsebinski zapis "+p.id);
  if(review){
   if(p.predpregled.status!=="avtorski_predpregled_podpisa"||!["ustreza","ustreza_z_opombo","delno"].includes(review.ocena)||!review.opomba||review.pregledana_trditev!==p.trditev||review.pregledani_pogoji!==p.pogoji||JSON.stringify(review.pregledani_dodatni_podpisi)!==JSON.stringify([...(p.dodatni_podpisi||[]),...(p.dopolnitve_osnutka||[])].map(e=>({lean_izrek:e.lean_izrek,formalni_tip:e.formalni_tip}))))fail("zastarel vsebinski zapis "+p.id);
  }
  if(p.vsebinsko_ujemanje!=="ni_potrjeno")fail("neupravičen status vsebine "+p.id);
  if(p.predpregled?.neodvisni_pregled!=="ni_izveden")fail("neupravičen neodvisni pregled "+p.id);
  const extra=p.dodatni_podpisi||[];
  if(JSON.stringify((p.dodatni_izreki||[]).slice().sort())!==JSON.stringify(extra.map(x=>x.lean_izrek).sort()))fail("dodatni podpisi "+p.id);
  for(const entry of [p,...extra,...(p.dopolnitve_osnutka||[])]){
   const name=entry.lean_izrek;
   if(typeof name!=="string"||!name.startsWith(prefix)||!/^[A-Za-z0-9_']+$/.test(name.slice(prefix.length))){fail("neveljavno ime "+p.id);continue;}
   if(registry.has(name))fail("podvojena referenca "+name);registry.set(name,p.id);
   if(entry.odobreno_za_runtime!==false||entry.vsebinsko_ujemanje!=="ni_potrjeno")fail("neodobren osnutek "+name);
   if(typeof entry.formalni_tip!=="string"||!entry.formalni_tip.trim()||!src.includes("theorem "+name.slice(prefix.length)+" "+entry.formalni_tip+" := "))fail("manjka/zastarel podpis "+name);
  }
  for(const name of p.kandidati_izrekov||[]){if(typeof name!=="string"||!/^Evklid\.Lekcije\.[\w']+\.[\w']+\.[\w']+$/.test(name))fail("neveljaven kandidat "+p.id+": "+name);else candidates.add(name);}
  const s=p.predlog_runtime;
  if(s){
   if(s.odobreno!==false||s.status!=="osnutek_neizveden")fail("neodobrena runtime specifikacija "+p.id);
   errors.push(...astNapake(p),...pogodbeneNapake(p));
   if(!s.domene||!s.glavna_veja||!Array.isArray(s.glavna_veja.predpostavke))fail("nepopoln predlog "+p.id);
   for(const g of s.glavna_veja?.predpostavke||[])if(!["eq","ne","lt","le","gt","ge","has_deriv_at"].includes(g.op))fail("neznan operator predpostavke "+p.id);
   if(!Array.isArray(s.primeri)||s.primeri.length!==3||!["pozitivni","negativni","robni"].every(k=>s.primeri.some(x=>x.vrsta===k&&x.status==="opis_neizvedeno")))fail("nepopolni testni opisi "+p.id);
   for(const e of s.prica_lean||[])if(typeof e!=="string"||!e.startsWith("example")||!src.includes(e))fail("manjka navedena priča "+p.id);
  }
 }
 for(const name of declarations)if(!registry.has(name))fail("neevidentirana deklaracija "+name);
 for(const name of registry.keys())if(!declarations.includes(name))fail("neobstoječa deklaracija "+name);
 if(d.meta.stevilo!==ids.size)fail("napačno število družin");
 const overview=d.meta.predpregled.vsebinski_skupaj;
 const totals={ustreza:0,ustreza_z_opombo:0,delno:0};
 for(const p of d.pravila){
  const k=p.predpregled?.vsebinski_zapis?.ocena;
  if(Object.hasOwn(totals,k))totals[k]++;
 }
 if(!overview||overview.druzine!==ids.size||overview.neodvisni_pregled!=="ni_izveden"||
  Object.keys(totals).some(k=>overview.ocena?.[k]!==totals[k])||
  Object.values(totals).reduce((a,b)=>a+b,0)!==ids.size||
  Object.keys(overview.ocena||{}).length!==3)fail("neskladni števci vsebinskega predpregleda");
 if(d.meta.predpregled.avtorski_predpregled_podpisa!==d.pravila.filter(p=>p.predpregled?.status==="avtorski_predpregled_podpisa").length)fail("napačno število predpregledov");
 if(d.meta.stats.razlicni_kandidati!==candidates.size)fail("napačno število kandidatov");
 if(d.meta.predpregled.predlogi_runtime!==d.pravila.filter(p=>p.predlog_runtime).length)fail("napačno število predlogov");
 if(preveriKandidata)for(const name of candidates)if(!preveriKandidata(name))fail("kandidat ni najden v viru "+name);
 return {errors,druzine:ids.size,deklaracije:declarations.length,kandidati:candidates.size,predlogi:d.pravila.filter(p=>p.predlog_runtime).length,preverjeni_kandidati:preveriKandidata?candidates.size:0};
}
function samopreizkus(d,src){
 const cases=[
 ["podvojen ID",x=>{x.pravila[1].id=x.pravila[0].id;}],
 ["manjkajoča deklaracija",x=>{x.pravila.shift();}],
 ["zastarel podpis",x=>{x.pravila[0].formalni_tip+=" ";}],
 ["neodobreno pravilo",x=>{x.pravila[0].odobreno_za_runtime=true;}],
 ["lažna recenzija",x=>{x.pravila[0].vsebinsko_ujemanje="potrjeno";}],
 ["neobstoječa referenca",x=>{x.pravila[0].lean_izrek="Evklid.Jedro.MaturaVR.ne_obstaja";}],
 ["manjkajoči dodatni podpis",x=>{delete x.pravila.find(p=>p.dodatni_podpisi).dodatni_podpisi;}],
 ["aktiviran runtime",x=>{x.pravila.find(p=>p.predlog_runtime).predlog_runtime.odobreno=true;}],
 ["manjkajoča priča",x=>{x.pravila.find(p=>p.predlog_runtime).predlog_runtime.prica_lean.push("example := ne_obstaja");}],
 ["manjkajoči robni primer",x=>{x.pravila.find(p=>p.predlog_runtime).predlog_runtime.primeri.pop();}],
 ["zastarel predpregled",x=>{x.pravila[0].predpregled.pregledani_podpis="spremenjen";}],
 ["neznan pogoj",x=>{x.pravila.find(p=>p.predlog_runtime).predlog_runtime.glavna_veja.predpostavke.push({op:"unknown"});}],
 ["odstranjen vsebinski zapis",x=>{delete x.pravila[0].predpregled.vsebinski_zapis;}],
 ["odstranjen povzetek predpregleda",x=>{delete x.meta.predpregled.vsebinski_skupaj;}],
 ["napačen števec vsebine",x=>{x.meta.predpregled.vsebinski_skupaj.ocena.ustreza++;}],
 ["neupravičeno neodvisen povzetek",x=>{x.meta.predpregled.vsebinski_skupaj.neodvisni_pregled="potrjeno";}],
 ["zastareli dodatni podpisi",x=>{x.pravila.find(p=>p.predpregled.vsebinski_zapis.pregledani_dodatni_podpisi.length).predpregled.vsebinski_zapis.pregledani_dodatni_podpisi.pop();}],
 ["zastarela šolska trditev",x=>{x.pravila[0].trditev+=" (spremenjeno)";}]
 ];
 return cases.map(([name,mutate])=>{const copy=JSON.parse(JSON.stringify(d));mutate(copy);return {name,uspeh:preglej(copy,src).errors.length>0};});
}
export { racunAST, racionalniOrodja, preglej, preveriMost, preveriPrice, pogodbeneNapake };

// Import iz izoliranega adapterja ne zažene CLI ali bere datotek.
if(process.argv[1] && import.meta.url === pathToFileURL(process.argv[1]).href){
const root=new URL('./',import.meta.url);
const source=readFileSync(new URL('Evklid/Jedro/MaturaVR.lean',root),'utf8');
const json=readFileSync(new URL('jedro-matura-vr.json',root),'utf8');
const data=JSON.parse(json);
const cache=new Map();
function kandidat(name){
 const parts=name.split('.'), decl=parts.pop(), path=parts.join('/')+'.lean';
 if(!cache.has(path)){try{cache.set(path,readFileSync(new URL(path,root),'utf8'));}catch{cache.set(path,'');}}
 return cache.get(path).split(/\r?\n/).some(line=>new RegExp('^\\s*(?:(?:private|protected|noncomputable)\\s+)*(?:theorem|lemma)\\s+'+decl.replace(/[$]/g,'\\$')+'(?:\\s|:|$)').test(line));
}
const result=preglej(data,source,process.argv.includes('--kandidati')?kandidat:null);
result.errors.push(...preveriMost(data,source));
const most=testMost(data,source);
const pogodbe=testPogodbe(data);
const price=preveriPrice(data,source);
const tests=samopreizkus(data,source);
const ulomki=testUlomki(data);
const algebra=testAlgebra(data);
const nadaljevanje=testV3(data);
console.log(JSON.stringify({...result,sha256_lean:createHash('sha256').update(source).digest('hex'),sha256_json:createHash('sha256').update(json).digest('hex'),samopreizkus:tests,ulomki,algebra,nadaljevanje,most,pogodbe,price},null,2));
if(result.errors.length||tests.some(t=>!t.uspeh)||ulomki.napake.length||algebra.napake.length||nadaljevanje.napake.length||most.some(t=>!t.uspeh)||pogodbe.napake.length||price.errors.length)process.exitCode=1;

}
