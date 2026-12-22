// Izoliran poskus vezave izvirnega zapisa na AST. NI parser LaTeX/RACUN.
// Vsaka binarna operacija mora biti v oklepajih. -3 je negativen literal,
// neg(3) je eksplicitna negacija. rat(n,d) je racionalni literal, (n/d) deljenje.
// log(b,x) je logaritem z osnovo b. Brez Unicode, decimalnih števil in implicitnega množenja.
// Uspešen parse ne pomeni matematične pravilnosti ali povezave z dejanskim UI.
export function razcleniZapis(source){
 if(typeof source!=="string"||source.length>1024||!/^[0-9a-z()+*/^=,\- \t]+$/.test(source))return null;
 const tokens=source.match(/[0-9]+|[a-z]+|[()+*/^=,\-]/g)||[];
 if(tokens.length>128)return null;
 let i=0, nodes=0;
 const take=x=>{if(tokens[i]!==x)throw Error("syntax");i++;};
 const N=v=>{if(!/^-?\d{1,18}$/.test(v))throw Error("literal");if(++nodes>64)throw Error("nodes");return {op:"rat",vrednost:v};};
 const O=(op,...args)=>{if(++nodes>64)throw Error("nodes");return {op,args};};
 // Only explicitly parenthesized binary operations; no implicit multiplication or precedence guesses.
 function expr(depth=0){
  if(depth>10)throw Error("depth");
  const t=tokens[i++];
  if(/^\d+$/.test(t||""))return N(t);
  if(t==="-"){
   const n=tokens[i++];
   if(!/^\d+$/.test(n||""))throw Error("negative literal");
   return N("-"+n);
  }
  if(t==="("){
   const a=expr(depth+1), op=tokens[i++];
   const ops={"+":"add","-":"sub","*":"mul","/":"div","^":"pow"};
   if(!Object.hasOwn(ops,op))throw Error("operator");
   const b=expr(depth+1);take(")");
   return O(ops[op],a,b);
  }
  if(["sqrt","abs","neg","log","rat"].includes(t)){
   take("(");const a=expr(depth+1);
   if(t==="log"||t==="rat"){
    take(",");const b=expr(depth+1);take(")");
    if(t==="log")return O(t,a,b);
    if(a.op!=="rat"||b.op!=="rat"||!/^-?\d{1,18}$/.test(a.vrednost)||!/^[1-9]\d{0,17}$/.test(b.vrednost))throw Error("rational literal");
    return {op:"rat",vrednost:a.vrednost+"/"+b.vrednost};
   }
   take(")");return O(t,a);
  }
  throw Error("syntax");
 }
 try{const a=expr();take("=");const b=expr();if(i!==tokens.length)return null;return O("eq",a,b);}catch{return null;}
}

export function preveriZapis(adapter,source){
 const ast=razcleniZapis(source);
 return ast?adapter.preveri(JSON.stringify(ast)):{diagnostika:"brez_sodbe",razlog:"nepodprt_zapis",dokazi:[]};
}
