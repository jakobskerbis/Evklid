// node lean/jedro-matura-vr-pv-relacije.test.mjs
import { readFileSync } from 'node:fs';
import { novaTrditev, izidTrditve } from '../public/preverjanje/trditev.js';
import { ustvariPVSenčniMost } from './jedro-matura-vr-pv-senca.mjs';
function testRelacije(registry,source){
 const most=ustvariPVSenčniMost(registry,source);
 const out={total:0,drzi:0,ne_drzi:0,brez_sodbe:0,errors:[],sklopi:{}};
 function test(name,p,e,cmp="ni_primerljivo"){
  const t=novaTrditev({id:"r1",...p});
  Object.freeze(t);const before=JSON.stringify(t),old=izidTrditve(t);
  out.total++;out.sklopi[name]=(out.sklopi[name]||0)+1;
  let got;try{got=most.preveri(t);}catch(err){out.errors.push({name,error:String(err)});return;}
  if(Object.hasOwn(out,got.diagnostika))out[got.diagnostika]++;
  if(got.diagnostika!==e||got.primerjava!==cmp||got.obstojeciStatus!==old||!Array.isArray(got.dokazi)||got.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(got,k))||before!==JSON.stringify(t))out.errors.push({name,p,e,cmp,got});
 }
 const eq=(r,v,m=v)=>({vrsta:"enacba",besedilo:r+"; x in "+(v==="R"?"R":v==="none"?"{}":"{"+v+"}"),zapis:"resi: "+r+" | x | "+m});
 const ineq=(r,v,m=v)=>({vrsta:"neenacba",besedilo:r+"; x in "+v,zapis:"neenacba: "+r+" | x | "+m});
 const step=(a,b)=>({vrsta:"korak",besedilo:a+" <=> "+b+"; x in R",zapis:"korak: "+a+" | "+b+" | x | R"});
 for(const a of [-3,-1,1,2,4])for(const b of [-2,0,3])for(const root of [-2,0,2]){
  const lhs=a+"*x+("+b+")",r=lhs+"="+(a*root+b),p=eq(r,String(root));
  test("linearne",p,"drzi");
  test("linearne",eq(r,String(root+1)),"ne_drzi");
  test("linearne",eq(r,root+","+(root+1)),"ne_drzi");
  test("linearne",eq(r,"none"),"ne_drzi");
  test("linearne",{...p,zapis:p.zapis.replace(/\| x \| .+$/,"| x | "+(root+1))},"brez_sodbe");
  test("afini korak",step(r,"x="+root),"drzi");
  test("afini korak",step(r,"x="+(root+1)),"ne_drzi");
  for(const [rel,strict,less] of [["<",true,true],["<=",false,true],[">",true,false],[">=",false,false]]){
   const q=lhs+rel+(a*root+b),left=(a>0)===less;
   const good=left?"(-oo,"+root+(strict?")":"]"):(strict?"(":"[")+root+",oo)";
   const bad=left?"(-oo,"+root+(strict?"]":")"):(strict?"[":"(")+root+",oo)";
   test("neenacbe",ineq(q,good),"drzi");
   test("neenacbe",ineq(q,bad),"ne_drzi");
   test("neenacbe",ineq(q,"R","all"),"ne_drzi");
   test("neenacbe",{...ineq(q,good),zapis:ineq(q,bad).zapis},"brez_sodbe");
  }
 }
 for(const a of [-2,-1,1,3])for(const b of [-3,0,2]){
  const r="(x-("+a+"))*(x-("+b+"))=0",v=a+","+b;
  test("kvadratne",eq(r,v),"drzi");
  test("kvadratne",eq(r,String(a)),a===b?"drzi":"ne_drzi");
  test("kvadratne",eq(r,v+",7"),"ne_drzi");
 }
 test("robovi",eq("x^2+1=0","none"),"drzi");
 test("robovi",eq("x=x","R","all"),"drzi");
 test("robovi",eq("x/x=1","R","all"),"ne_drzi");
 test("robovi",eq("(x^2-1)/(x-1)=0","-1"),"drzi");
 test("robovi",eq("(x^2-1)/(x-1)=0","-1,1"),"ne_drzi");
 test("robovi",eq("sqrt(x+2)=x","2"),"drzi");
 test("robovi",eq("sqrt(x+2)=x","-1,2"),"ne_drzi");
 test("robovi",eq("2^x=8","3"),"drzi");
 test("robovi",eq("2*x=1","1/2","2/4"),"drzi");
 test("robovi",ineq("x^2>=1","(-oo,-1] U [1,oo)"),"drzi");
 test("robovi",ineq("x^2>=1","(-oo,-1) U (1,oo)"),"ne_drzi");
 test("robovi",ineq("1/x>0","(0,oo)"),"drzi");
 test("robovi",ineq("1/x>=0","[0,oo)"),"ne_drzi");
 test("robovi",ineq("x^2<=0","{0}"),"drzi");
 test("robovi",ineq("x^2<0","{}","none"),"drzi");
 test("robovi",ineq("x^2>=0","R","all"),"drzi");
 test("robovi",step("-2*x<4","x>-2"),"drzi");
 test("robovi",step("-2*x<4","x<-2"),"ne_drzi");
 const proof=(holds,complete="exact")=>({motor:"algebra",holds,how:"exact",complete});
 test("status",{...eq("x=1","1"),dokazi:[proof(true)]},"drzi","ujemanje");
 test("status",{...eq("x=1","2"),dokazi:[proof(true)]},"ne_drzi","neskladje");
 test("status",{...eq("x=1","1"),dokazi:[proof(false)]},"drzi","neskladje");
 test("status",{...eq("x=1","2"),dokazi:[proof(false)]},"ne_drzi","ujemanje");
 test("status",{...eq("x=1","1"),dokazi:[proof(true,"unknown")]},"drzi");
 test("status",{...step("x=1","x=2"),dokazi:[proof(true)]},"ne_drzi");
 for(const p of [
  {...eq("x=1","1"),besedilo:"x=2; x in {1}"},
  {...eq("x=1","1"),besedilo:"x=1; y in {1}"},
  {...eq("x=1","1"),besedilo:"x=1; x in {1,2}"},
  {...eq("x=1","1"),besedilo:"x=1; x in 1"},
  {...eq("x=1","1"),zapis:"resi: x=1 | x | 1 | R"},
  {...eq("x=1","1"),zapis:"neenacba: x=1 | x | 1"},
  {...eq("x=1","1"),obmocje:"x>0"},
  {...eq("x=1","1"),predpostavke:["x>0"]},
  {...eq("x=1","1"),prejsnji:"t0"},
  eq("2x=2","1"),eq("x=1.5","3/2"),eq("x=y","1"),eq("x=1=1","1"),
  eq("x=1","1/0"),eq("x=1","1","1.0"),
  ineq("x<1","[-oo,1)"),ineq("x>0","(0,oo]"),
  ineq("x>0","(1,0)"),ineq("x<1","(-oo,1) U [2,2)"),
  ineq("x>0","(0,oo)","(0,oo) U {1}"),
  {...step("x=1","x=1"),besedilo:"x=1 => x=1; x in R"},
  {...step("x=1","x=1"),zapis:"korak: x=1 | x=2 | x | R"},
  step("x^2=1","x=1"),step("x/x=1","1=1"),
  {...step("x=1","x=1"),zapis:"korak: x=1 | x=1 | x | x>0"}
 ])test("nepodprto",p,"brez_sodbe");
 return out;
}
const registry=readFileSync(new URL("./jedro-matura-vr.json",import.meta.url),"utf8");
const source=readFileSync(new URL("./Evklid/Jedro/MaturaVR.lean",import.meta.url),"utf8");
const result=testRelacije(registry,source);
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
