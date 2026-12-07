// node lean/jedro-matura-vr-pv-log-koreni.test.mjs
import { readFileSync } from 'node:fs';
import { novaTrditev, izidTrditve } from '../public/preverjanje/trditev.js';
import { ustvariPVSenčniMost } from './jedro-matura-vr-pv-senca.mjs';
function testLogKoreni(registry,source){
 const most=ustvariPVSenčniMost(registry,source);
 const out={total:0,drzi:0,ne_drzi:0,brez_sodbe:0,errors:[],sklopi:{}};
 function test(name,p,e){
  const t=Object.freeze(novaTrditev({id:"lk1",...p})),before=JSON.stringify(t),old=izidTrditve(t);
  out.total++;out.sklopi[name]=(out.sklopi[name]||0)+1;
  let got;try{got=most.preveri(t);}catch(err){out.errors.push({name,error:String(err)});return;}
  if(Object.hasOwn(out,got.diagnostika))out[got.diagnostika]++;
  if(got.diagnostika!==e||got.obstojeciStatus!==old||got.primerjava!=="ni_primerljivo"||!Array.isArray(got.dokazi)||got.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(got,k))||before!==JSON.stringify(t))out.errors.push({name,p,e,got});
 }
 const eq=(v,m,a,b=a,x="x")=>({vrsta:"enacba",besedilo:v+"; "+x+" in "+(a==="none"?"{}":"{"+a+"}"),zapis:"resi: "+m+" | "+x+" | "+b});
 const ineq=(v,m,a,b=a)=>({vrsta:"neenacba",besedilo:v+"; x in "+a,zapis:"neenacba: "+m+" | x | "+b});
 // Orakelj iz inverzne potence, pri majhnih celih osnovah eksaktna aritmetika.
 for(const [a,b] of [[2,1],[3,1],[1,2],[1,3]])for(const h of [-2,0,3])for(const j of [-2,-1,0,1,2]){
  const n=j<0?b**(-j):a**j,d=j<0?a**(-j):b**j;
  const x=(h*d+n)+"/"+d,wrong=(h*d+n+d)+"/"+d;
  const u="x-("+h+")",base=a+"/"+b,L="log_("+base+")("+u+")",M="log("+u+","+base+")";
  test("log enacbe",eq(L+"="+j,M+"="+j,x),"drzi");
  test("log enacbe",eq(L+"="+j,M+"="+j,wrong),"ne_drzi");
  test("log enacbe",eq(L+"="+j,M+"="+j,x,wrong),"brez_sodbe");
  test("log osnova",eq(L+"="+j,"log("+base+","+u+")="+j,x),"brez_sodbe");
  for(const [rel,strict,less] of [["<",true,true],["<=",false,true],[">",true,false],[">=",false,false]]){
   const left=(a>b)===less;
   const good=left?"("+h+","+x+(strict?")":"]"):(strict?"(":"[")+x+",oo)";
   const bad=left?"("+h+","+x+(strict?"]":")"):(strict?"[":"(")+x+",oo)";
   test("log neenacbe",ineq(L+rel+j,M+rel+j,good),"drzi");
   test("log neenacbe",ineq(L+rel+j,M+rel+j,bad),"ne_drzi");
  }
 }
 for(const p of [-3,0,2])for(const q of [1,2])for(const d of [2,3,5]){
  const u="(x-("+p+"))^2",rel=u+"="+q*q*d;
  const lo=p+"-"+q+"*sqrt("+d+")",hi=p+"+"+q+"*sqrt("+d+")";
  test("koreni",eq(rel,rel,lo+","+hi),"drzi");
  test("koreni",eq(rel,rel,lo),"ne_drzi");
  test("koreni",eq(rel,rel,lo+","+hi+","+p),"ne_drzi");
  test("koreni",eq(rel,rel,lo+","+hi,hi),"brez_sodbe");
  test("korenski intervali",ineq(u+">="+q*q*d,u+">="+q*q*d,"(-oo,"+lo+"] U ["+hi+",oo)"),"drzi");
  test("korenski intervali",ineq(u+">="+q*q*d,u+">="+q*q*d,"(-oo,"+lo+") U ("+hi+",oo)"),"ne_drzi");
 }
 test("robovi",eq("x^2=2","x^2=2","-sqrt(2),sqrt(2)","0-1*sqrt(2),0+1*sqrt(2)"),"drzi");
 test("robovi",eq("2*x^2=1","2*x^2=1","-sqrt(1/2),sqrt(1/2)"),"drzi");
 test("robovi",eq("4*x^2=2","4*x^2=2","-1/2*sqrt(2),1/2*sqrt(2)"),"drzi");
 test("robovi",eq("log_2(x)=3","log(x,2)=3","8"),"drzi");
 test("robovi",eq("log_2(x)=3","log(2,x)=3","8"),"brez_sodbe");
 test("robovi",eq("log(x,2)=3","log(x,2)=3","8"),"brez_sodbe");
 test("robovi",eq("log_2(x)=3","log_2(x)=3","8"),"brez_sodbe");
 test("robovi",eq("log_1(x)=0","log(x,1)=0","none"),"brez_sodbe");
 test("robovi",eq("log_0(x)=0","log(x,0)=0","none"),"brez_sodbe");
 test("robovi",eq("log_(-2)(x)=0","log(x,-2)=0","none"),"brez_sodbe");
 test("robovi",eq("log_2(x/x)=0","log(x/x,2)=0","none"),"brez_sodbe");
 test("robovi",eq("log_2(x)=1/2","log(x,2)=1/2","sqrt(2)"),"brez_sodbe");
 test("robovi",eq("log_2(x)=log_2(3-x)","log(x,2)=log(3-x,2)","3/2"),"drzi");
 test("robovi",ineq("log_2(x^2-1)>0","log(x^2-1,2)>0","(-oo,-sqrt(2)) U (sqrt(2),oo)"),"drzi");
 for(const bad of ["sqrt(-2)","1+-sqrt(2)","1++sqrt(2)","1 2*sqrt(2)","sqrt(2)+1","sqrt(2/0)","sqrt(2)*sqrt(3)","sqrt(2.0)","sqrt(2)\n","1/0*sqrt(2)"])
  test("neveljavno",eq("x^2=2","x^2=2",bad),"brez_sodbe");
 for(const x of ["e","i","z","w"])test("neveljavno",eq(x+"=1",x+"=1","1","1",x),"brez_sodbe");
 return out;
}
const registry=readFileSync(new URL("./jedro-matura-vr.json",import.meta.url),"utf8");
const source=readFileSync(new URL("./Evklid/Jedro/MaturaVR.lean",import.meta.url),"utf8");
const result=testLogKoreni(registry,source);
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
