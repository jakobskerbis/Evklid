// Izoliran senčni parser običajnega ASCII zapisa; ni produkcijski parser.
// Standardna prioriteta: potence (desno asociativne), unarni minus, množenje/deljenje, vsota/razlika.
// Decimalna pika je natančen racionalni literal; decimalna vejica, implicitno množenje, LaTeX in Unicode niso podprti.
export function razcleniObicajniZapis(s){
 if(typeof s!=="string"||s.length>1024||/[^0-9a-z().,+*/^=\- \t]/.test(s))return null;
 const ts=s.match(/\d+(?:\.\d+)?|[a-z]+|[()+*/^=,\-]/g)||[];
 if(ts.length>128||ts.join("")!==s.replace(/[ \t]/g,""))return null;
 let i=0,n=0;
 const N=v=>{if(!/^-?\d{1,18}(?:\/[1-9]\d{0,17})?$/.test(v)||++n>64)throw Error();return {op:"rat",vrednost:v};};
 const O=(op,...args)=>{if(++n>64)throw Error();return {op,args};};
 const take=t=>{if(ts[i++]!==t)throw Error();};
 const int=t=>t?.op==="rat"&&/^-?\d{1,18}$/.test(t.vrednost);
 function decimal(t){
  if(!t.includes("."))return N(t);
  const [a,b]=t.split(".");if(a.length+b.length>18||b.length>17)throw Error();
  let x=BigInt(a+b),y=10n**BigInt(b.length),u=x,v=y;
  while(v){const r=u%v;u=v;v=r;}x/=u;y/=u;
  return N(String(x)+(y===1n?"":"/"+y));
 }
 const ops={"+":["add",1],"-":["sub",1],"*":["mul",2],"/":["div",2],"^":["pow",4]};
 function expr(min,d){
  if(d>20)throw Error();let a;const t=ts[i++];
  if(t==="-"){const b=expr(3,d+1);a=b.op==="rat"?N(b.vrednost.startsWith("-")?b.vrednost.slice(1):"-"+b.vrednost):O("neg",b);}
  else if(/^\d+(?:\.\d+)?$/.test(t||""))a=decimal(t);
  else if(t==="("){a=expr(0,d+1);take(")");}
  else if(["sqrt","abs","neg","log","rat"].includes(t)){
   take("(");const x=expr(0,d+1);
   if(t==="log"||t==="rat"){take(",");const y=expr(0,d+1);
    if(t==="log")a=O(t,x,y);else{if(!int(x)||!int(y)||BigInt(y.vrednost)<=0n)throw Error();a=N(String(BigInt(x.vrednost))+"/"+String(BigInt(y.vrednost)));}
   }else a=O(t,x);take(")");
  }else throw Error();
  while(Object.hasOwn(ops,ts[i])){
   const [op,p]=ops[ts[i]];if(p<min)break;i++;const b=expr(op==="pow"?p:p+1,d+1);a=O(op,a,b);
  }return a;
 }
 try{
  let a=expr(0,0);take("=");let b=expr(0,0);if(i!==ts.length)return null;
  // Only top-level negative integer power uses the adapter's explicit neg(n) pattern.
  if(a.op==="pow"&&int(a.args[1])&&BigInt(a.args[1].vrednost)<0n)a=O("pow",a.args[0],O("neg",N(String(-BigInt(a.args[1].vrednost)))));
  // Exact nonzero integer fraction on the answer side.
  if(b.op==="div"&&b.args.every(int)&&BigInt(b.args[1].vrednost)!==0n){let x=BigInt(b.args[0].vrednost),y=BigInt(b.args[1].vrednost);if(y<0n){x=-x;y=-y;}b=N(String(x)+"/"+String(y));}
  const eq=O("eq",a,b);
  function depth(t,d){return d<=10&&(!t.args||t.args.every(x=>depth(x,d+1)));}
  return depth(eq,0)?eq:null;
 }catch{return null;}
}

export function preveriObicajniZapis(ad,s){const ast=razcleniObicajniZapis(s);return ast?ad.preveri(JSON.stringify(ast)):{diagnostika:"brez_sodbe",razlog:"nepodprt_zapis",dokazi:[]};}
