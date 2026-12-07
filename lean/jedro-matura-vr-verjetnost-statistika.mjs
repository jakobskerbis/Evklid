// Isolated exact arithmetic prototype. Not a formal proof or production verifier.
// All inputs are structured canonical integer/fraction strings; no inferred assumptions.
const LIMIT=64;
const gcd=(a,b)=>{a=a<0n?-a:a; while(b){[a,b]=[b,a%b]}return a;};
function q(n,d=1n){if(d<=0n)throw Error('denominator');const g=gcd(n,d);return [n/g,d/g];}
function parse(s){if(typeof s!=='string'||s.length>128||!(/^(?:0|-?[1-9][0-9]*)(?:\/[1-9][0-9]*)?$/.test(s)))throw Error('rational');const [n,d='1']=s.split('/');return q(BigInt(n),BigInt(d));}
const add=(a,b)=>q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
const neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b));
const mul=(a,b)=>q(a[0]*b[0],a[1]*b[1]);
const div=(a,b)=>{if(b[0]===0n)throw Error('zero');return q(a[0]*b[1]*(b[0]<0n?-1n:1n),a[1]*(b[0]<0n?-b[0]:b[0]));};
const cmp=(a,b)=>{const x=a[0]*b[1]-b[0]*a[1];return x<0n?-1:x>0n?1:0;};
const Z=q(0n), O=q(1n), I=n=>q(BigInt(n));
const sum=a=>a.reduce(add,Z), avg=a=>div(sum(a),I(a.length));
const pow=(a,n)=>q(a[0]**BigInt(n),a[1]**BigInt(n));
const choose=(n,k)=>{let r=1n;for(let i=1;i<=k;i++)r=r*BigInt(n-i+1)/BigInt(i);return q(r);};
function list(a){if(!Array.isArray(a)||a.length===0||a.length>LIMIT)throw Error('list');return Array.from(a,parse);}
function nat(n){if(!Number.isSafeInteger(n)||n<0||n>LIMIT)throw Error('natural');return n;}
function ar(a,n){if(a.length!==n)throw Error('arity');}
function counts(a){ar(a,4);const [n,x,y,z]=a.map(nat);if(!n||z>x||z>y||x+y-z>n)throw Error('events');return [n,x,y,z];}
function frac(x,n){return div(I(x),I(n));}
function probability(p){const v=parse(p);if(cmp(v,Z)<0||cmp(v,O)>0)throw Error('probability');return v;}
function value(id,a){
  switch(id){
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
    case 'STA-007':{ar(a,1);const x=list(a[0]),m=avg(x);return avg(x.map(v=>pow(sub(v,m),2)));}
    // Quartiles must already be supplied under a declared convention. No quartile inference.
    case 'STA-009':{ar(a,3);if(a[2]!=='supplied_quartiles')throw Error('convention');const x=parse(a[0]),y=parse(a[1]);if(cmp(x,y)>0)throw Error('quartiles');return sub(y,x);}
    case 'STA-011':{ar(a,2);const f=parse(a[0]),w=parse(a[1]);if(cmp(f,Z)<0||cmp(w,Z)<=0)throw Error('histogram');return div(f,w);}
    default:throw Error('unsupported');
  }
}
export function preveriVerjetnostStatistiko(id,args,candidate){
  try{
    if(!Array.isArray(args)||args.length>4)throw Error('args');
    for(let i=0;i<args.length;i++)if(!Object.hasOwn(args,i))throw Error('sparse');
    const c=parse(candidate),v=value(id,args);
    return {sodba:cmp(c,v)===0?'drzi':'ne_drzi',vrednost:v[1]===1n?String(v[0]):v.join('/')};
  }catch{return {sodba:'brez_sodbe'};}
}
