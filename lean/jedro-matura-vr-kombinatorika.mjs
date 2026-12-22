// Isolated prototype, not a PV proof or production verifier.
// COM-001/004/005/006/007/008/009/010. COM-005 multiplicities are the full list.
// School-domain policy: n,k natural, k<=n for non-repeating selections.
// COM-007 requires n>=1; COM-010 uses shifted indices with k<n.
const LIMIT = 256;
const nat = x => Number.isSafeInteger(x) && x >= 0 && x <= LIMIT;
const fact = n => { let v=1n; for(let i=2;i<=n;i++) v*=BigInt(i); return v; };
const choose = (n,k) => { let v=1n; k=Math.min(k,n-k); for(let i=1;i<=k;i++) v=v*BigInt(n-k+i)/BigInt(i); return v; };
const unknown = reason => ({sodba:'brez_sodbe', razlog:reason});
// Closed claim: exact decimal-string count, never floating point or coercion.
// COM-009/010 evaluate one closed instance, not a proof of the identity.
export function preveriKombinatoriko(id, args, candidate) {
  if (!Array.isArray(args) || args.length>LIMIT || !args.every(nat) ||
      typeof candidate!=='string' || candidate.length>1000 || candidate.trim()!==candidate || !/^(0|[1-9][0-9]*)$/.test(candidate)) return unknown('neveljaven_ali_nepodprt_vnos');
  // Sparse arrays must not bypass validation via every().
  for(let i=0;i<args.length;i++) if(!Object.hasOwn(args,i)) return unknown('neveljaven_ali_nepodprt_vnos');
  const [n,k]=args; let v;
  switch(id) {
    case 'COM-001': case 'COM-004':
      if(args.length!==1) return unknown('ar_nost'); v=fact(n); break;
    case 'COM-005': {
      const total=args.reduce((a,b)=>a+b,0); if(total>LIMIT) return unknown('meja');
      v=fact(total); for(const m of args) v/=fact(m); break;
    }
    case 'COM-006': case 'COM-008': case 'COM-009':
      if(args.length!==2 || k>n) return unknown('domena');
      v=id==='COM-006'?fact(n)/fact(n-k):choose(n,id==='COM-009'?n-k:k); break;
    case 'COM-007':
      if(args.length!==2 || n===0) return unknown('domena'); v=BigInt(n)**BigInt(k); break;
    case 'COM-010':
      // Lean formulation: choose(n+1,k+1)=choose(n,k)+choose(n,k+1).
      if(args.length!==2 || n>=LIMIT || k>=n) return unknown('domena');
      v=choose(n,k)+choose(n,k+1); break;
    default: return unknown('nepodprto_pravilo');
  }
  return {sodba:v.toString()===candidate?'drzi':'ne_drzi', vrednost:v.toString()};
}
