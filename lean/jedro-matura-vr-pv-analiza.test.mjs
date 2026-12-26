// node lean/jedro-matura-vr-pv-analiza.test.mjs
import { readFileSync } from 'node:fs';
import { novaTrditev, izidTrditve } from '../public/preverjanje/trditev.js';
import { ustvariPVSenčniMost } from './jedro-matura-vr-pv-senca.mjs';
function testAnalizaPV(registry,source){
 const most=ustvariPVSenčniMost(registry,source),out={total:0,drzi:0,ne_drzi:0,brez_sodbe:0,errors:[],sklopi:{}};
 function test(name,p,e,cmp="ni_primerljivo"){
  const t=Object.freeze(novaTrditev({id:"a1",...p})),before=JSON.stringify(t),old=izidTrditve(t);
  out.total++;out.sklopi[name]=(out.sklopi[name]||0)+1;
  let got;try{got=most.preveri(t);}catch(err){out.errors.push({name,error:String(err)});return;}
  if(Object.hasOwn(out,got.diagnostika))out[got.diagnostika]++;
  if(got.diagnostika!==e||got.primerjava!==cmp||got.obstojeciStatus!==old||!Array.isArray(got.dokazi)||got.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(got,k))||before!==JSON.stringify(t))out.errors.push({name,p,e,cmp,got});
 }
 const diff=(f,g)=>({vrsta:"odvod",besedilo:"diff("+f+",x)="+g+"; x in R",zapis:"odvod: "+f+" | x | "+g});
 const integral=(f,g,family=false)=>({vrsta:"integral",besedilo:"int("+f+",x)="+g+"; x in R"+(family?"; C in R":""),zapis:"integral: "+f+" | x | "+g});
 const definite=(f,l,h,g)=>({vrsta:"integral",besedilo:"int("+f+",x,"+l+","+h+")="+g+"; x in R",zapis:"integral: "+f+" | x | "+l+" | "+h+" | "+g});
 const trig=(eq,v)=>({vrsta:"enacba",besedilo:eq+"; x in "+(v==="none"?"{}":"{"+v+"}")+"; k in Z",zapis:"resi: "+eq+" | x | "+v});
 for(const a of [-3,-1,1,2,4])for(let n=1;n<=5;n++){
  const f=a+"*x^"+n,g=(a*n)+"*"+(n===1?"1":"x^"+(n-1)),F=a+"*x^"+(n+1)+"/"+(n+1);
  test("polinomi",diff(f,g),"drzi");
  test("polinomi",diff(f,g+"+1"),"ne_drzi");
  test("polinomi",integral(f,F),"drzi");
  test("polinomi",integral(f,F+"+C",true),"drzi");
  test("polinomi",integral(f,F+"+x+C",true),"ne_drzi");
  const p=diff(f,g);test("polinomi",{...p,zapis:p.zapis+"+1"},"brez_sodbe");
 }
 for(const a of [-2,-1,1,2]){
  const u=a+"*x";
  test("transcendentne",diff("sin("+u+")",a+"*cos("+u+")"),"drzi");
  test("transcendentne",diff("cos("+u+")",a+"*sin("+u+")"),"ne_drzi");
  test("transcendentne",diff("exp("+u+")",a+"*exp("+u+")"),"drzi");
  test("transcendentne",integral("exp("+u+")","exp("+u+")/"+a+"+C",true),"drzi");
 }
 for(const a of [-2,-1,1,2])for(const [l,h] of [[-1,2],[2,-1],[0,2],[1,1]]){
  const n=a*(h*h-l*l),f=a+"*x";
  test("doloceni",definite(f,l,h,n+"/2"),"drzi");
  test("doloceni",definite(f,l,h,(n+2)+"/2"),"ne_drzi");
 }
 test("robovi",diff("ln(x^2+1)","2*x/(x^2+1)"),"drzi");
 test("robovi",diff("ln(x)","1/x"),"brez_sodbe");
 test("robovi",integral("1/x","ln(abs(x))+C",true),"brez_sodbe");
 test("robovi",integral("exp(x)*cos(x)","exp(x)*(sin(x)+cos(x))/2+C",true),"drzi");
 const branches="1/3*pi+2*k*pi,-1/3*pi+2*k*pi";
 test("periodicne",trig("cos(x)=1/2",branches),"drzi");
 test("periodicne",trig("cos(x)=1/2","1/3*pi+2*k*pi"),"ne_drzi");
 test("periodicne",trig("cos(x)=1/2",branches+",0*pi+2*k*pi"),"ne_drzi");
 test("periodicne",trig("sin(x)=0","0*pi+1*k*pi"),"drzi");
 test("periodicne",trig("sin(x)=0","0*pi+2*k*pi"),"ne_drzi");
 test("periodicne",trig("sin(2*x)=0","0*pi+1/2*k*pi"),"drzi");
 test("periodicne",trig("tan(-2*x)=0","0*pi+1/2*k*pi"),"drzi");
 test("periodicne",trig("tan(x)=0","1/2*pi+1*k*pi"),"ne_drzi");
 test("periodicne",trig("cos(x)=2","none"),"drzi");
 test("periodicne",trig("cos(x)=2","0*pi+2*k*pi"),"ne_drzi");
 // Ordinary exact periodic forms: equivalent coefficients, never guessed.
 for(const [eq,v,e] of [
  ["sin(x)=0","k*pi","drzi"],["sin(x)=0","2*k*pi","ne_drzi"],
  ["cos(x)=0","pi/2+k*pi","drzi"],["cos(x)=0","k*pi","ne_drzi"],
  ["tan(x)=0","k*pi","drzi"],["tan(x)=0","2*k*pi","ne_drzi"],
  ["sin(2*x)=0","k*pi/2","drzi"],["sin(2*x)=0","k*pi","ne_drzi"],
  ["cos(2*x)=1","k*pi","drzi"],["cos(2*x)=1","2*k*pi","ne_drzi"],
  ["sin(x)=1","pi/2+2*k*pi","drzi"],["sin(x)=1","pi/2+k*pi","ne_drzi"],
  ["sin(x)=-1","-pi/2+2*k*pi","drzi"],["sin(x)=-1","pi/2+2*k*pi","ne_drzi"],
  ["cos(x)=-1","pi+2*k*pi","drzi"],["cos(x)=-1","2*k*pi","ne_drzi"],
  ["tan(x)=1","pi/4+k*pi","drzi"],["tan(x)=1","pi/4+2*k*pi","ne_drzi"],
  ["sin(x)=1/2","pi/6+2*k*pi,5*pi/6+2*k*pi","drzi"],["sin(x)=1/2","pi/6+2*k*pi","ne_drzi"],
  ["cos(x)=1/2","pi/3+2*k*pi,-pi/3+2*k*pi","drzi"],["cos(x)=1/2","pi/3+2*k*pi","ne_drzi"],
  ["sin(3*x)=0","k*pi/3","drzi"],["sin(3*x)=0","2*k*pi/3","ne_drzi"],
  ["cos(3*x)=0","pi/6+k*pi/3","drzi"]
 ])test("periodicne-obicajne",trig(eq,v),e);
 test("periodicne-obicajne",{...trig("sin(3*x)=0","k*pi/3"),zapis:"resi: sin(3*x)=0 | x | 0*pi+1/3*k*pi"},"drzi");
 test("periodicne-obicajne",{...trig("sin(3*x)=0","k*pi/3"),zapis:"resi: sin(3*x)=0 | x | 2*k*pi/3"},"brez_sodbe");
 for(const v of ["k*pi/0","-k*pi","k*pi/3+pi","1 2*k*pi","k*p i","k*pi/3/2","pi/2+0*k*pi","pi/2+1*k*pi+pi","k*pi/1000000000000","k*pi/2.5","k*pi/(2)"])test("periodicne-nepodprto",trig("sin(x)=0",v),"brez_sodbe");
 // Explicit universally quantified identity (not a reclassification of old racun fixtures).
 const identity=(eq)=>({vrsta:"identiteta",besedilo:eq+"; x in R",zapis:"identiteta: "+eq+" | x | R"});
 for(const [eq,truth] of [
 ["sin(x)^2+cos(x)^2=1","drzi"],["sin(x)^2+cos(x)^2=0","ne_drzi"],
 ["(x+1)^2=x^2+2*x+1","drzi"],["(x+1)^2=x^2+1","ne_drzi"],
 ["(x-1)*(x+1)=x^2-1","drzi"],["(x-1)*(x+1)=x^2+1","ne_drzi"],
 ["exp(x)*exp(-x)=1","drzi"],["exp(x)*exp(-x)=exp(2*x)","ne_drzi"],
 ["cos(-x)=cos(x)","drzi"],["cos(-x)=-cos(x)","ne_drzi"],
 ["sin(-x)=-sin(x)","drzi"],["sin(-x)=sin(x)","ne_drzi"],
 ["abs(x)^2=x^2","drzi"],["abs(x)^2=x","ne_drzi"],
 ["sin(2*x)=2*sin(x)*cos(x)","drzi"],["sin(2*x)=sin(x)*cos(x)","ne_drzi"],
 ["cos(2*x)=cos(x)^2-sin(x)^2","drzi"],["cos(2*x)=cos(x)^2+sin(x)^2","ne_drzi"],
 ["(2*x+3)-(x-2)=x+5","drzi"],["(2*x+3)-(x-2)=x+1","ne_drzi"],
 ["x=0","ne_drzi"],["x^3-x=x*(x^2-1)","drzi"]
 ])test("identiteta-R",identity(eq),truth);
 for(const eq of ["x/x=1","0*(1/x)=0","abs(1/x)^2=1/x^2","x^0=1","sqrt(x)^2=x","ln(x)-ln(x)=0","sin(x+1)=sin(x+1)"])test("identiteta-varnost",identity(eq),"brez_sodbe");
 test("identiteta-varnost",{...identity("x=x"),besedilo:"x=x"},"brez_sodbe");
 test("identiteta-varnost",{...identity("x=x"),zapis:"identiteta: x=0 | x | R"},"brez_sodbe");
 test("identiteta-varnost",{...identity("x=x"),vrsta:"racun"},"brez_sodbe");
 test("identiteta-varnost",{...identity("x=x"),obmocje:"x>0"},"brez_sodbe");
 test("identiteta-varnost",{...identity("x=x"),zapis:"identiteta: x=x | x | C"},"brez_sodbe");
 // Absolute value: affine argument, rational threshold, complete real solution set.
 const absRel=(eq,sol,ineq=false,machine=sol)=>({vrsta:ineq?"neenacba":"enacba",besedilo:eq+"; x in "+sol,zapis:(ineq?"neenacba: ":"resi: ")+eq+" | x | "+machine});
 for(const [eq,sol,mach,e] of [
 ["abs(x)=3","{-3,3}","-3,3","drzi"],["abs(x)=3","{3}","3","ne_drzi"],
 ["abs(x)=-1","{}","none","drzi"],["abs(x)=-1","{-1,1}","-1,1","ne_drzi"],
 ["abs(2*x-1)=3","{-1,2}","-1,2","drzi"],["3=abs(2*x-1)","{-1,2}","-1,2","drzi"],
 ["abs(x)=0","{0}","0","drzi"],["abs(x)=0","{}","none","ne_drzi"],
 ["abs(2*x-1)=1/2","{1/4,3/4}","1/4,3/4","drzi"],
 ["abs(0*x+2)=2","R","all","drzi"],["abs(0*x+2)=1","{}","none","drzi"]
 ])test("abs-enacbe",absRel(eq,sol,false,mach),e);
 for(const [eq,sol,mach,e] of [
 ["abs(x)<2","(-2,2)","(-2,2)","drzi"],["abs(x)<2","(0,2)","(0,2)","ne_drzi"],
 ["abs(x)>=1","(-oo,-1] U [1,oo)","(-oo,-1] U [1,oo)","drzi"],["abs(x)>=1","(-1,1)","(-1,1)","ne_drzi"],
 ["abs(x)<0","{}","none","drzi"],["abs(x)<=0","{0}","{0}","drzi"],
 ["abs(x)>0","(-oo,0) U (0,oo)","(-oo,0) U (0,oo)","drzi"],
 ["abs(x)>=0","R","all","drzi"],["abs(x)<-1","{}","none","drzi"],
 ["abs(x)>-1","R","all","drzi"],["-1<abs(x)","R","all","drzi"],
 ["abs(2*x-1)<=3","[-1,2]","[-1,2]","drzi"],["3>=abs(2*x-1)","[-1,2]","[-1,2]","drzi"]
 ])test("abs-neenacbe",absRel(eq,sol,true,mach),e);
 for(const eq of ["abs(1/x)=1","abs(0*(1/x))=-1","abs(x^2)=1","abs(x)=x","abs(sqrt(x))=1","abs(x)^2=1"])test("abs-nepodprto",absRel(eq,"{} ",false,"none"),"brez_sodbe");
 test("abs-nepodprto",{...absRel("abs(x)=3","{-3,3}",false,"-3,3"),zapis:"resi: abs(x)=2 | x | -3,3"},"brez_sodbe");
 test("abs-nepodprto",{...absRel("abs(x)=3","{-3,3}",false,"-3,3"),obmocje:"x>0"},"brez_sodbe");
 // Exact higher-degree root completeness; no approximate root finding.
 for(const [eq,sol,mach,e] of [
 ["x^3=8","{2}","2","drzi"],["x^3=8","{-2,2}","-2,2","ne_drzi"],
 ["x^4=16","{-2,2}","-2,2","drzi"],["x^4=16","{2}","2","ne_drzi"],
 ["x*(x-1)*(x+1)=0","{-1,0,1}","-1,0,1","drzi"],["x*(x-1)*(x+1)=0","{-1,1}","-1,1","ne_drzi"],
 ["x^4-5*x^2+4=0","{-2,-1,1,2}","-2,-1,1,2","drzi"],["x^4-5*x^2+4=0","{-2,1,2}","-2,1,2","ne_drzi"],
 ["(x-2)^4=0","{2}","2","drzi"],["(x-2)^4=0","{2,2}","2,2","drzi"],
 ["(x-2)^2*(x+3)^3=0","{-3,2}","-3,2","drzi"],
 ["(x-2)^2*(x+3)^3=0","{-3}","-3","ne_drzi"],
 ["x^4+1=0","{}","none","drzi"],["x^4+1=0","{0}","0","ne_drzi"],
 ["(x^2-2)*(x-1)=0","{1}","1","ne_drzi"],
 ["x^3=2","{}","none","ne_drzi"],["(2*x-1)^3=0","{1/2}","1/2","drzi"],
 ["(x^2+1)^2=0","{}","none","drzi"],["x^16=1","{-1,1}","-1,1","drzi"]
 ])test("polinomi-visje-stopnje",absRel(eq,sol,false,mach),e);
 for(const eq of ["x^17=1","x^3/x=0","x^3+0*(1/x)=0","x^3+x^0=0","x^3=2"]) {
  const sol=eq==="x^3=2"?"{sqrt(2)}":"{}";
  test("polinomi-visje-nepodprto",absRel(eq,sol,false,eq==="x^3=2"?"sqrt(2)":"none"),"brez_sodbe");
 }
 test("polinomi-visje-nepodprto",{...absRel("x^3=8","{2}",false,"2"),zapis:"resi: x^3=9 | x | 2"},"brez_sodbe");
 // Natural log and exp: exact reductions preserving original real domain.
 for(const [eq,sol,mach,e] of [
 ["exp(x)=1","{0}","0","drzi"],["exp(x)=1","{1}","1","ne_drzi"],
 ["ln(x)=0","{1}","1","drzi"],["ln(x)=0","{0}","0","ne_drzi"],
 ["ln(x)=ln(2)","{2}","2","drzi"],["ln(x)=ln(2)","{-2,2}","-2,2","ne_drzi"],
 ["ln(x-2)=0","{3}","3","drzi"],["ln(x-2)=0","{1,3}","1,3","ne_drzi"],
 ["ln(x^2)=0","{-1,1}","-1,1","drzi"],["ln(x^2)=0","{1}","1","ne_drzi"],
 ["exp(x)=0","{}","none","drzi"],["exp(x)=-1","{}","none","drzi"],
 ["0=ln(2*x)","{1/2}","1/2","drzi"],
 ["exp(x^2)=exp(4)","{-2,2}","-2,2","drzi"],
 ["ln(x-1)=ln(x-2)","{}","none","drzi"]
 ])test("ln-exp-enacbe",absRel(eq,sol,false,mach),e);
 for(const [eq,sol,mach,e] of [
 ["ln(x)<0","(0,1)","(0,1)","drzi"],["ln(x)<0","(-oo,1)","(-oo,1)","ne_drzi"],
 ["exp(x)<=1","(-oo,0]","(-oo,0]","drzi"],["exp(x)<=1","(-oo,0)","(-oo,0)","ne_drzi"],
 ["ln(x)>=ln(2)","[2,oo)","[2,oo)","drzi"],["ln(x)>=ln(2)","(2,oo)","(2,oo)","ne_drzi"],
 ["ln(x^2)>=0","(-oo,-1] U [1,oo)","(-oo,-1] U [1,oo)","drzi"],
 ["ln(x^2)<0","(-1,0) U (0,1)","(-1,0) U (0,1)","drzi"],
 ["ln(x)>=ln(x)","(0,oo)","(0,oo)","drzi"],
 ["exp(x)>0","R","all","drzi"],["0>exp(x)","{}","none","drzi"],
 ["1>=exp(-x)","[0,oo)","[0,oo)","drzi"]
 ])test("ln-exp-neenacbe",absRel(eq,sol,true,mach),e);
 for(const eq of ["exp(x)=2","ln(x)=1","ln(x/x)=0","exp(1/x)=0","exp(0*(1/x))=-1"])test("ln-exp-nepodprto",absRel(eq,"{}",false,"none"),"brez_sodbe");
 test("ln-exp-nepodprto",{...absRel("ln(x)=0","{1}",false,"1"),zapis:"resi: ln(x)=1 | x | 1"},"brez_sodbe");
 // Complete interval solution sets and restricted inverse identities.
 for(const [eq,sol,mach,e] of [
 ["x/x=1","(-oo,0) U (0,oo)","(-oo,0) U (0,oo)","drzi"],
 ["x/x=1","R","all","ne_drzi"],["x/x=1","(0,oo)","(0,oo)","ne_drzi"],
 ["(x-1)/(x-1)=1","(-oo,1) U (1,oo)","(-oo,1) U (1,oo)","drzi"],
 ["sqrt(x^2)=x","[0,oo)","[0,oo)","drzi"],
 ["sqrt(x^2)=x","(0,oo)","(0,oo)","ne_drzi"],
 ["sqrt(x+4)=sqrt(x)","{}","none","drzi"],
 ["sqrt(x+4)=sqrt(x)","{0}","0","ne_drzi"],
 ["sqrt(x^2)=abs(x)","R","all","drzi"],
 ["sqrt(x^2)=abs(x)","[0,oo)","[0,oo)","ne_drzi"],
 ["abs(x-2)=sqrt((2-x)^2)","R","all","drzi"],
 ["ln(exp(x))=x","R","all","drzi"],["ln(exp(x))=x","(0,oo)","(0,oo)","ne_drzi"],
 ["ln(exp(x))=x","{}","none","ne_drzi"],
 ["exp(ln(x))=x","(0,oo)","(0,oo)","drzi"],["exp(ln(x))=x","R","all","ne_drzi"],
 ["exp(ln(x))=x","{}","none","ne_drzi"],
 ["exp(ln(x^2))=x^2","(-oo,0) U (0,oo)","(-oo,0) U (0,oo)","drzi"],
 ["sqrt(x)=sqrt(x)","[0,oo)","[0,oo)","drzi"],
 ["ln(exp(2*x))=x","{0}","0","drzi"],
 ["x=ln(exp(x))","R","all","drzi"],
 ["x=exp(ln(x))","(0,oo)","(0,oo)","drzi"]
 ])test("domena-intervali-inverz",absRel(eq,sol,false,mach),e);
 for(const eq of ["ln(exp(1/x))=1/x","exp(ln(x/x))=1","sqrt(x)=sqrt(x^2)","sqrt((1/x)^2)=abs(1/x)","exp(ln(x))=2*x"])test("domena-nepodprto",absRel(eq,"{}",false,"none"),"brez_sodbe");
 test("domena-nepodprto",absRel("x/x=1","(-oo,0) U (0,oo)",false,"all"),"brez_sodbe");
 test("domena-nepodprto",absRel("sqrt(x^2)=x","[0,oo]",false,"[0,oo]"),"brez_sodbe");
 test("domena-nepodprto",absRel("x=x","(1,0)",false,"(1,0)"),"brez_sodbe");
 // Composition: exact chain-rule matches; false requires certified witness.
 for(const [f,g,truth] of [
 ["cos(x^2)","-2*x*sin(x^2)","drzi"],["cos(x^2)","-sin(x^2)","ne_drzi"],
 ["exp(x^2)","2*x*exp(x^2)","drzi"],["exp(x^2)","exp(x^2)","ne_drzi"],
 ["sin(x+1)","cos(x+1)","drzi"],["sin(x+1)","cos(x)","ne_drzi"],
 ["sin(exp(x))","exp(x)*cos(exp(x))","drzi"],["sin(exp(x))","cos(exp(x))","ne_drzi"],
 ["exp(sin(x))","cos(x)*exp(sin(x))","drzi"],["exp(sin(x))","exp(sin(x))","ne_drzi"],
 ["cos(3*x+1)","-3*sin(3*x+1)","drzi"],["cos(3*x+1)","-sin(3*x+1)","ne_drzi"],
 ["sin((x+1)^2)","2*(x+1)*cos(x^2+2*x+1)","drzi"]
 ])test("verizni-odvodi",diff(f,g),truth);
 for(const [f,g,truth] of [
 ["2*x*exp(x^2)","exp(x^2)","drzi"],["2*x*exp(x^2)","exp(x^2)/2","ne_drzi"],
 ["2*x*cos(x^2)","sin(x^2)","drzi"],["2*x*cos(x^2)","cos(x^2)","ne_drzi"],
 ["2*x*sin(x^2)","-cos(x^2)","drzi"],["2*x*sin(x^2)","cos(x^2)","ne_drzi"],
 ["cos(x+1)","sin(x+1)","drzi"],["cos(x+1)","sin(x)","ne_drzi"]
 ])test("verizni-integrali",integral(f,g),truth);
 test("verizni-integrali",integral("2*x*exp(x^2)","exp(x^2)+C",true),"drzi");
 for(const f of ["sin(1/x)","exp(ln(x))","sin(0*(1/x))","exp(x^0)","cos(sqrt(x))","sin(x^17)"])test("verizni-varnost",diff(f,"0"),"brez_sodbe");
 test("verizni-varnost",{...diff("sin(x^2)","2*x*cos(x^2)"),zapis:"odvod: sin(x^2) | x | cos(x^2)"},"brez_sodbe");
 // Odd powers: strict monotonicity, exact rational thresholds, original domains.
 for(const [eq,sol,mach,e] of [
 ["x^3<8","(-oo,2)","(-oo,2)","drzi"],
 ["x^3<8","(-oo,8)","(-oo,8)","ne_drzi"],
 ["x^3<=8","(-oo,2]","(-oo,2]","drzi"],
 ["x^3<=8","(-oo,2)","(-oo,2)","ne_drzi"],
 ["x^3>-8","(-2,oo)","(-2,oo)","drzi"],
 ["x^3>=-8","[-2,oo)","[-2,oo)","drzi"],
 ["8>x^3","(-oo,2)","(-oo,2)","drzi"],
 ["-8>=x^3","(-oo,-2]","(-oo,-2]","drzi"],
 ["(2*x-1)^5<=32","(-oo,3/2]","(-oo,3/2]","drzi"],
 ["(2*x-1)^5<=32","(-oo,3/2)","(-oo,3/2)","ne_drzi"],
 ["x^3<1/8","(-oo,1/2)","(-oo,1/2)","drzi"],
 ["x^3>=-1/8","[-1/2,oo)","[-1/2,oo)","drzi"],
 ["(x^2)^3<8","(-sqrt(2),sqrt(2))","(-sqrt(2),sqrt(2))","drzi"],
 ["x^3<(2*x+1)^3","(-1,oo)","(-1,oo)","drzi"],
 ["x^15>=0","[0,oo)","[0,oo)","drzi"],
 ["(x+1)^3<(x+1)^3","{}","none","drzi"],
 ["(x+1)^3<=(x+1)^3","R","all","drzi"]
 ])test("lihe-potence",absRel(eq,sol,true,mach),e);
 for(const eq of ["x^3<2","x^17<1","(1/x)^3<8","(0*(1/x))^3<8","(x^0)^3<8","x^3<x^5"])test("lihe-potence-varnost",absRel(eq,"{}",true,"none"),"brez_sodbe");
 test("lihe-potence-varnost",{...absRel("x^3<8","(-oo,2)",true),zapis:"neenacba: x^3<27 | x | (-oo,2)"},"brez_sodbe");
 // JEDRO-REV-002: the visible quantifier must have identical meaning for every allowed whitespace.
 for(const ws of [""," ","  ","\t"," \t "]){
  const suffix=";"+ws+"C in R";
  const single=integral("x","x^2/2");
  const full=integral("x","x^2/2+C");
  test("JEDRO-REV-002",{...single,besedilo:single.besedilo+suffix},"brez_sodbe");
  test("JEDRO-REV-002",{...full,besedilo:full.besedilo+suffix},"drzi");
  const wrong=integral("x","x^2/2+x+C");
  test("JEDRO-REV-002",{...wrong,besedilo:wrong.besedilo+suffix},"ne_drzi");
  test("JEDRO-REV-002",{...full,besedilo:full.besedilo+suffix,zapis:single.zapis},"brez_sodbe");
  const d=diff("x","1");test("JEDRO-REV-002",{...d,besedilo:d.besedilo+suffix},"brez_sodbe");
  const i=definite("x","0","2","2");test("JEDRO-REV-002",{...i,besedilo:i.besedilo+suffix},"brez_sodbe");
 }
 test("JEDRO-REV-002",integral("x","x^2/2"),"drzi");
 const proof={motor:"algebra",holds:true,how:"exact",complete:"na"};
 test("status",{...diff("x","1"),dokazi:[proof]},"drzi","ujemanje");
 test("status",{...diff("x","2"),dokazi:[proof]},"ne_drzi","neskladje");
 test("status",{...integral("x","x^2/2+C",true),dokazi:[proof]},"drzi");
 for(const p of [
  {...diff("x","1"),zapis:"odvod: x | x | 1 | 2"},
  {...diff("x","1"),besedilo:"diff(x,y)=1; x in R"},
  {...diff("x","1"),zapis:"odvod: x | y | 1"},
  {...diff("x","1"),besedilo:"diff(x,x)=1; x in R; C in R"},
  {...diff("x","1"),obmocje:"x>0"},
  diff("2x","2"),diff("x^2","2.0*x"),diff("log(x)","1/x"),
  integral("x","x^2/2+C"),integral("x","x^2/2",true),
  integral("x","x^2/2+C^2",true),
  {...integral("x","x^2/2+C",true),zapis:"integral: x | x | x^2/2"},
  {...definite("x","0","2","2"),zapis:"integral: x | x | 2 | 0 | 2"},
  {...trig("cos(x)=1/2",branches),besedilo:"cos(x)=1/2; x in {"+branches+"}"},
  {...trig("cos(x)=1/2",branches),zapis:"resi: cos(2*x)=1/2 | x | "+branches},
  {...trig("cos(x)=1/2",branches),zapis:"resi: cos(x)=1/2 | x | 1/3*pi+2*k*pi"},
  {...trig("cos(x)=1/2",branches),besedilo:"cos(x)=1/2; x in {"+branches+"}; k in R"},
  trig("sin(x)=0","0*pi+0*k*pi"),trig("sin(x)=0","0*pi+1*n*pi"),
  trig("sin(x)=0","0*pi+1*k*pi\n")
 ])test("nepodprto",p,"brez_sodbe");
 return out;
}
const registry=readFileSync(new URL("./jedro-matura-vr.json",import.meta.url),"utf8");
const source=readFileSync(new URL("./Evklid/Jedro/MaturaVR.lean",import.meta.url),"utf8");
const result=testAnalizaPV(registry,source);
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
