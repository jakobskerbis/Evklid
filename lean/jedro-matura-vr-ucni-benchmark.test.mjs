// Ročno zasnovani učni benchmark; ni slepi nabor RIC ali meritev inštruktorja.
// node lean/jedro-matura-vr-ucni-benchmark.test.mjs
import { preveriIzvirneIntervale } from './jedro-matura-vr-domena-ast.mjs';
function benchmark(){
 const N=v=>({op:"rat",vrednost:String(v)}),x={op:"var",ime:"x"},O=(op,...args)=>({op,args});
 const add=(a,b)=>O("add",a,b),sub=(a,b)=>O("sub",a,b),mul=(a,b)=>O("mul",a,b),div=(a,b)=>O("div",a,b),pow=(a,b)=>O("pow",a,b),sqrt=a=>O("sqrt",a),log=(a,b)=>O("log",N(a),b),eq=(a,b)=>O("eq",a,b),p2=a=>pow(a,N(2));
 const k=(p,q=0,d=0)=>({p:String(p),q:String(q),d:String(d)}),i=(l,r,lc=false,rc=false)=>({levo:l,desno:r,zaprtoLevo:lc,zaprtoDesno:rc});
 const P=(...v)=>v.map(t=>{const a=typeof t==="object"?t:k(t);return i(a,a,true,true)}),L=(v,closed=false)=>[i(null,k(v),false,closed)],U=(v,closed=false)=>[i(k(v),null,closed,false)],B=(a,b,lc=false,rc=false)=>[i(k(a),k(b),lc,rc)],H=v=>[...L(v),...U(v)],ALL=[i(null,null)],EMPTY=[];
 const rows=[];
 function task(id,topic,text,t,correct,wrong,supported=true){
  rows.push({id,topic,text,t,answer:correct,truth:true,supported});
  wrong.forEach((answer,j)=>rows.push({id:id+"-n"+(j+1),topic,text,t,answer,truth:false,supported}));
 }
 // Različne strukture in tipične napačne rešitve; ne kartezični produkt.
 task("L01","linearne","3x-7=8",eq(sub(mul(N(3),x),N(7)),N(8)),P(5),[P(-5),P("1/3")]);
 task("L02","linearne","-2x+3<=7",O("le",add(mul(N(-2),x),N(3)),N(7)),U(-2,true),[L(-2,true),U(-2)]);
 task("L03","linearne","(x-1)/3+(x+2)/2=4",eq(add(div(sub(x,N(1)),N(3)),div(add(x,N(2)),N(2))),N(4)),P(4),[P("14/5"),P(5)]);
 task("L04","linearne","2(x-3)=2x-6",eq(mul(N(2),sub(x,N(3))),sub(mul(N(2),x),N(6))),ALL,[EMPTY,P(0)]);
 task("L05","linearne","0x+4<3",O("lt",add(mul(N(0),x),N(4)),N(3)),EMPTY,[ALL,P(0)]);
 task("L06","linearne","x/(-3)>2",O("gt",div(x,N(-3)),N(2)),L(-6),[U(-6),L(-6,true)]);
 task("Q01","kvadratne","x²-5x+6=0",eq(add(sub(p2(x),mul(N(5),x)),N(6)),N(0)),P(2,3),[P(2),P(2,3,-3)]);
 task("Q02","kvadratne","(x-3)²<=0",O("le",p2(sub(x,N(3))),N(0)),P(3),[EMPTY,L(3,true)]);
 task("Q03","kvadratne","-x²+4>0",O("gt",sub(N(4),p2(x)),N(0)),B(-2,2),[[...L(-2),...U(2)],B(-2,2,true,true)]);
 task("Q04","kvadratne","x²+1=0",eq(add(p2(x),N(1)),N(0)),EMPTY,[P(-1,1)]);
 task("Q05","kvadratne","x²=3",eq(p2(x),N(3)),P(k(0,-1,3),k(0,1,3)),[P(k(0,1,3)),P("1732/1000","-1732/1000")]);
 task("Q06","kvadratne","x²-2x+1!=0",O("ne",add(sub(p2(x),mul(N(2),x)),N(1)),N(0)),H(1),[ALL,EMPTY]);
 task("R01","racionalne","(x²-1)/(x-1)=x+1",eq(div(sub(p2(x),N(1)),sub(x,N(1))),add(x,N(1))),H(1),[ALL,P(1)]);
 task("R02","racionalne","1/(x-2)>0",O("gt",div(N(1),sub(x,N(2))),N(0)),U(2),[U(2,true),L(2)]);
 task("R03","racionalne","(x-1)/(x+2)<=0",O("le",div(sub(x,N(1)),add(x,N(2))),N(0)),B(-2,1,false,true),[B(-2,1,true,true),B(-2,1)]);
 task("R04","racionalne","1/(1/x)=x",eq(div(N(1),div(N(1),x)),x),H(0),[ALL,EMPTY]);
 task("R05","racionalne","(x²-2)/(x²-2)=1",eq(div(sub(p2(x),N(2)),sub(p2(x),N(2))),N(1)),[i(null,k(0,-1,2)),i(k(0,-1,2),k(0,1,2)),i(k(0,1,2),null)],[ALL]);
 task("R06","racionalne","1/x+1/(x-1)=0",eq(add(div(N(1),x),div(N(1),sub(x,N(1)))),N(0)),P("1/2"),[P(0,1,"1/2"),P(2)]);
 task("K01","korenske","sqrt(x+2)=x",eq(sqrt(add(x,N(2))),x),P(2),[P(-1,2),P(-1)]);
 task("K02","korenske","sqrt(x-1)<=2",O("le",sqrt(sub(x,N(1))),N(2)),B(1,5,true,true),[L(5,true),B(1,5)]);
 task("K03","korenske","sqrt(x²)=x",eq(sqrt(p2(x)),x),U(0,true),[ALL,U(0)]);
 task("K04","korenske","sqrt(x²-2)>-1",O("gt",sqrt(sub(p2(x),N(2))),N(-1)),[i(null,k(0,-1,2),false,true),i(k(0,1,2),null,true,false)],[ALL,EMPTY]);
 task("K05","korenske","sqrt(2x+1)=3",eq(sqrt(add(mul(N(2),x),N(1))),N(3)),P(4),[P(1),P(-4,4)]);
 task("K06","korenske","sqrt(x²-2)=1",eq(sqrt(sub(p2(x),N(2))),N(1)),P(k(0,-1,3),k(0,1,3)),[P(k(0,1,3)),P(-1,1)]);
 task("E01","eksponentne","2^(x+1)=8",eq(pow(N(2),add(x,N(1))),N(8)),P(2),[P(3),P(-2)]);
 task("E02","eksponentne","(1/2)^x>=4",O("ge",pow(N("1/2"),x),N(4)),L(-2,true),[U(-2,true),L(-2)]);
 task("E03","eksponentne","3^(x²)=3^4",eq(pow(N(3),p2(x)),pow(N(3),N(4))),P(-2,2),[P(2),P(-4,4)]);
 task("E04","eksponentne","2^x>0",O("gt",pow(N(2),x),N(0)),ALL,[U(0),EMPTY]);
 task("E05","eksponentne","1^x=2",eq(pow(N(1),x),N(2)),EMPTY,[ALL,P(2)]);
 task("E06","eksponentne","4<=2^(x-1)",O("le",N(4),pow(N(2),sub(x,N(1)))),U(3,true),[L(3,true),U(3)]);
 task("G01","logaritemske","log_2(x-3)=2",eq(log(2,sub(x,N(3))),N(2)),P(7),[P(5),P(-1,7)]);
 task("G02","logaritemske","log_(1/2)(x+1)<0",O("lt",log("1/2",add(x,N(1))),N(0)),U(0),[B(-1,0),U(0,true)]);
 task("G03","logaritemske","log_2(x²)=2",eq(log(2,p2(x)),N(2)),P(-2,2),[P(2),P(-4,4)]);
 task("G04","logaritemske","log_2(x-1)=log_2(3-x)",eq(log(2,sub(x,N(1))),log(2,sub(N(3),x))),P(2),[P(1,2,3),EMPTY]);
 task("G05","logaritemske","log_2(x-1)<=log_2(x+2)",O("le",log(2,sub(x,N(1))),log(2,add(x,N(2)))),U(1),[ALL,U(1,true)]);
 task("G06","logaritemske","log_3(x²-1)>0",O("gt",log(3,sub(p2(x),N(1))),N(0)),[i(null,k(0,-1,2)),i(k(0,1,2),null)],[H(1),[i(null,k(0,-1,2),false,true),i(k(0,1,2),null,true,false)]]);
 // Znano pravilni in napačni odgovori tudi izven podprtega obsega.
 task("U01","nepodprte","x³=8",eq(pow(x,N(3)),N(8)),P(2),[P(-2)],false);
 task("U02","nepodprte","sqrt(x)=sqrt(x)",eq(sqrt(x),sqrt(x)),U(0,true),[ALL],false);
 task("U03","nepodprte","log_2(x/x)=0",eq(log(2,div(x,x)),N(0)),H(0),[ALL],false);
 task("U04","nepodprte","2^x=3^x",eq(pow(N(2),x),pow(N(3),x)),P(0),[P(1)],false);
 task("U05","nepodprte","log_2(x)=1/2",eq(log(2,x),N("1/2")),P(k(0,1,2)),[P(2)],false);
 task("U06","nepodprte","|x|=2",eq(O("abs",x),N(2)),P(-2,2),[P(2)],false);
 task("U07","nepodprte","sqrt(x)+sqrt(x)=2",eq(add(sqrt(x),sqrt(x)),N(2)),P(1),[P(4)],false);
 task("U08","nepodprte","1/(x³-1)=0",eq(div(N(1),sub(pow(x,N(3)),N(1))),N(0)),EMPTY,[P(1)],false);
 const out={naloge:new Set(rows.map(r=>r.id.replace(/-n\d+$/,""))).size,odgovori:rows.length,poPodrocjih:{},errors:[],brezSodbe:[],latencyMs:[]};
 for(const r of rows){
  const start=performance.now();
  const got=preveriIzvirneIntervale(JSON.stringify({trditev:r.t,neznanka:"x",obmocje:"R",intervali:r.answer}));
  out.latencyMs.push(performance.now()-start);
  const p=out.poPodrocjih[r.topic]??={skupaj:0,pravilni:0,napacni:0,potrjeniPravilni:0,zavrnjeniNapacni:0,napacnePotrditve:0,lazneZavrnitve:0,brezSodbe:0};
  p.skupaj++;p[r.truth?"pravilni":"napacni"]++;
  if(got.diagnostika==="brez_sodbe"){p.brezSodbe++;out.brezSodbe.push(r.id);}
  else if(got.diagnostika==="drzi")p[r.truth?"potrjeniPravilni":"napacnePotrditve"]++;
  else if(got.diagnostika==="ne_drzi")p[r.truth?"lazneZavrnitve":"zavrnjeniNapacni"]++;
  else out.errors.push({id:r.id,got});
  if(!Array.isArray(got.dokazi)||got.dokazi.length||["holds","how","complete","izid","dokaz"].some(k=>Object.hasOwn(got,k)))out.errors.push({id:r.id,problem:"neupravicen dokaz",got});
  if(got.diagnostika!=="brez_sodbe"&&got.diagnostika!==(r.truth?"drzi":"ne_drzi"))out.errors.push({id:r.id,text:r.text,truth:r.truth,got});
  if(r.supported&&got.diagnostika==="brez_sodbe")out.errors.push({id:r.id,problem:"regresija pricakovane pokritosti"});
 }
 const times=out.latencyMs.sort((a,b)=>a-b);
 delete out.latencyMs;
 out.latencaMs={p50:times[Math.floor(times.length*.5)],p95:times[Math.floor(times.length*.95)],max:times.at(-1),opomba:"samo izolirani JS, brez modela, omrezja ali UI"};
 return out;
}
const result=benchmark();
console.log(JSON.stringify(result,null,2));
if(result.errors.length)process.exitCode=1;
