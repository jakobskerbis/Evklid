// Isolated exact arithmetic prototype. Not a formal proof or production verifier.
// All inputs are structured integer/fraction strings; no inferred assumptions.
// STA-005 requires an explicit all-maxima convention. STA-008/010 use population SD.
const LIMIT=64;
// Keep operands bounded; allow larger exact answers produced by those operands.
const INPUT_LIMIT=128, ANSWER_LIMIT=32768, LIST_LIMIT=2048;
const gcd=(a,b)=>{a=a<0n?-a:a; while(b){[a,b]=[b,a%b]}return a;};
function q(n,d=1n){if(d<=0n)throw Error('denominator');const g=gcd(n,d);return [n/g,d/g];}
function rational(s,limit,reduce=true){if(typeof s!=='string'||s.length>limit||!(/^(?:0|-?[1-9][0-9]*)(?:\/[1-9][0-9]*)?$/.test(s)))throw Error('rational');const [n,d='1']=s.split('/');return reduce?q(BigInt(n),BigInt(d)):[BigInt(n),BigInt(d)];}
const parse=s=>rational(s,INPUT_LIMIT), parseAnswer=s=>rational(s,ANSWER_LIMIT,false);
const add=(a,b)=>q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
const neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b));
const mul=(a,b)=>q(a[0]*b[0],a[1]*b[1]);
const div=(a,b)=>{if(b[0]===0n)throw Error('zero');return q(a[0]*b[1]*(b[0]<0n?-1n:1n),a[1]*(b[0]<0n?-b[0]:b[0]));};
const cmp=(a,b)=>{const x=a[0]*b[1]-b[0]*a[1];return x<0n?-1:x>0n?1:0;};
const Z=q(0n), O=q(1n), I=n=>q(BigInt(n));
const sum=a=>a.reduce(add,Z), avg=a=>div(sum(a),I(a.length));
// Exact second moment identity avoids repeatedly squaring a large common mean.
const variance=x=>sub(avg(x.map(v=>pow(v,2))),pow(avg(x),2));
const fmt=v=>v[1]===1n?String(v[0]):v.join('/');
const pow=(a,n)=>q(a[0]**BigInt(n),a[1]**BigInt(n));
const choose=(n,k)=>{let r=1n;for(let i=1;i<=k;i++)r=r*BigInt(n-i+1)/BigInt(i);return q(r);};
function list(a){if(!Array.isArray(a)||a.length===0||a.length>LIMIT)throw Error('list');let size=0;for(let i=0;i<a.length;i++){if(!Object.hasOwn(a,i)||typeof a[i]!=='string'||a[i].length>INPUT_LIMIT||(size+=a[i].length)>LIST_LIMIT)throw Error('list budget');}return Array.from(a,parse);}
function nat(n){if(!Number.isSafeInteger(n)||n<0||n>LIMIT)throw Error('natural');return n;}
function ar(a,n){if(a.length!==n)throw Error('arity');}
function counts(a){ar(a,4);const [n,x,y,z]=a.map(nat);if(!n||z>x||z>y||x+y-z>n)throw Error('events');return [n,x,y,z];}
function frac(x,n){return div(I(x),I(n));}
function probability(p){const v=parse(p);if(cmp(v,Z)<0||cmp(v,O)>0)throw Error('probability');return v;}
function value(id,a){
  switch(id){
    // Finite equally likely model only. The count of the event is supplied explicitly.
    case 'PRO-001':{
      ar(a,3);const n=nat(a[0]),x=nat(a[1]);if(!n||x>n)throw Error('events');
      if(a[2]==='empty'){if(x!==0)throw Error('event cardinality');return Z;}
      if(a[2]==='universe'){if(x!==n)throw Error('event cardinality');return O;}
      if(a[2]==='event')return frac(x,n);
      throw Error('axiom query');
    }
    // Standardization only: no numerical CDF or inferred distribution.
    case 'PRO-010':{
      ar(a,4);if(a[3]!=='z_score')throw Error('normal query');
      const x=parse(a[0]),mu=parse(a[1]),sd=parse(a[2]);
      if(cmp(sd,Z)<=0)throw Error('sigma');
      return div(sub(x,mu),sd);
    }
    case 'PRO-002':{ar(a,2);const [n,x]=a.map(nat);if(!n||x>n)throw Error('events');return frac(x,n);}
    case 'PRO-003': ar(a,1);return sub(O,probability(a[0]));
    case 'PRO-004':{const [n,x,y,z]=counts(a);return frac(x+y-z,n);}
    case 'PRO-005':{const [, ,y,z]=counts(a);if(!y)throw Error('conditional');return frac(z,y);}
    case 'PRO-006':{const [n,,,z]=counts(a);if(!a[2])throw Error('conditional');return frac(z,n);}
    case 'PRO-008': case 'PRO-009':{
      ar(a,id==='PRO-008'?3:2);const n=nat(a[0]),p=probability(a.at(-1)),r=sub(O,p);
      if(id==='PRO-009')return sub(O,pow(r,n));
      const k=nat(a[1]);if(k>n)throw Error('k');return mul(choose(n,k),mul(pow(p,k),pow(r,n-k)));
    }
    case 'STA-001':{ar(a,2);const f=list(a[0]);if(f.some(x=>x[1]!==1n||x[0]<0n))throw Error('frequencies');const i=nat(a[1]);if(i>=f.length||sum(f)[0]===0n)throw Error('frequency');return div(f[i],sum(f));}
    case 'STA-002':ar(a,1);return avg(list(a[0]));
    case 'STA-003':{ar(a,2);const x=list(a[0]),w=list(a[1]);if(x.length!==w.length||w.some(v=>cmp(v,Z)<0)||cmp(sum(w),Z)<=0)throw Error('weights');return div(sum(x.map((v,i)=>mul(v,w[i]))),sum(w));}
    case 'STA-004':{ar(a,1);const x=list(a[0]).sort(cmp),m=Math.floor(x.length/2);return x.length%2?x[m]:avg([x[m-1],x[m]]);}
    case 'STA-006':{ar(a,1);const x=list(a[0]).sort(cmp);return sub(x.at(-1),x[0]);}
    case 'STA-007':ar(a,1);return variance(list(a[0]));
    // Quartiles must already be supplied under a declared convention. No quartile inference.
    case 'STA-009':{ar(a,3);if(a[2]!=='supplied_quartiles')throw Error('convention');const x=parse(a[0]),y=parse(a[1]);if(cmp(x,y)>0)throw Error('quartiles');return sub(y,x);}
    case 'STA-011':{ar(a,2);const f=parse(a[0]),w=parse(a[1]);if(cmp(f,Z)<0||cmp(w,Z)<=0)throw Error('histogram');return div(f,w);}
    default:throw Error('unsupported');
  }
}
// A supported root claim is an exact rational or c*sqrt(r), with r>=0.
// Sign is checked independently of squaring; no floating point or expression evaluation.
function rootClaim(s,v){
  if(typeof s!=='string'||s.length>ANSWER_LIMIT||cmp(v,Z)<0)throw Error('root');
  const m=/^(-?)(?:(\d+(?:\/[1-9]\d*)?)\*)?sqrt\(([^()]*)\)$/.exec(s);
  let c,r;
  if(m){c=parseAnswer((m[1]||'')+(m[2]||'1'));r=parseAnswer(m[3]);if(cmp(r,Z)<0)throw Error('radicand');}
  else {c=parseAnswer(s);r=O;}
  return (cmp(c,Z)>=0||cmp(r,Z)===0)&&cmp([c[0]*c[0]*r[0],c[1]*c[1]*r[1]],v)===0;
}
function rootResult(candidate,v){
  const rendered='sqrt('+fmt(v)+')';
  if(rendered.length>ANSWER_LIMIT)throw Error('answer budget');
  return {sodba:rootClaim(candidate,v)?'drzi':'ne_drzi',vrednost:rendered};
}
function modeResult(a,candidate){
  ar(a,2);
  if(a[1]!=='all_maxima')throw Error('mode convention');
  const x=list(a[0]),freq=new Map();
  for(const v of x){const k=fmt(v);freq.set(k,(freq.get(k)||0)+1);}
  const max=Math.max(...freq.values());
  const modes=[...freq].filter(([,n])=>n===max).map(([v])=>parse(v)).sort(cmp).map(fmt);
  if(!Array.isArray(candidate)||candidate.length>LIMIT)throw Error('candidate list');
  const c=Array.from(candidate,parse).sort(cmp).map(fmt);
  if(new Set(c).size!==c.length)throw Error('duplicate candidate');
  return {sodba:c.length===modes.length&&c.every((v,i)=>v===modes[i])?'drzi':'ne_drzi',vrednost:modes};
}
function scalarResult(candidate,v){
  const rendered=fmt(v);
  if(rendered.length>ANSWER_LIMIT)throw Error('answer budget');
  return {sodba:cmp(parseAnswer(candidate),v)===0?'drzi':'ne_drzi',vrednost:rendered};
}
export function preveriVerjetnostStatistiko(id,args,candidate){
  try{
    if(!Array.isArray(args)||args.length>4)throw Error('args');
    for(let i=0;i<args.length;i++)if(!Object.hasOwn(args,i))throw Error('sparse');
    // Independence of two specified events, not mutual independence of a family.
    if(id==='PRO-007'){
      const [n,x,y,z]=counts(args);
      if(typeof candidate!=='boolean')throw Error('boolean claim');
      const independent=BigInt(z)*BigInt(n)===BigInt(x)*BigInt(y);
      return {sodba:candidate===independent?'drzi':'ne_drzi',vrednost:independent};
    }
    if(id==='STA-005')return modeResult(args,candidate);
    if(id==='STA-008'){ar(args,2);if(args[1]!=='variance')throw Error('SD convention');return rootResult(candidate,parse(args[0]));}
    if(id==='STA-010'){
      ar(args,4);const x=list(args[0]),a=parse(args[1]),b=parse(args[2]);
      if(args[3]==='population_sd')return rootResult(candidate,mul(pow(a,2),variance(x)));
      if(args[3]!=='mean')throw Error('transform convention');
      const v=add(mul(a,avg(x)),b);
      return scalarResult(candidate,v);
    }
    return scalarResult(candidate,value(id,args));
  }catch{return {sodba:'brez_sodbe'};}
}
