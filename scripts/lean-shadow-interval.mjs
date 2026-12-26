// Offline-only normalization of an explicitly structured interval union.
// Never apply this to arbitrary prose or ambiguous decimal-comma input.
export function normalizeIntervalUnion(text) {
  if(typeof text!=="string"||text.length>600)throw Error("invalid interval input");
  if(["all","none","R","{}"].includes(text))return text;
  const endpoint=/^(?:-?oo|[+-]?\d+(?:\.\d+)?(?:\/[1-9]\d*)?)$/;
  return text.split(/\s+U\s+/).map(part=>{
    const m=/^([\[(])([^,]+),([^,]+)([\])])$/.exec(part.trim());
    if(!m)throw Error("ambiguous or unsupported interval");
    const a=m[2].trim(),b=m[3].trim();
    if(!endpoint.test(a)||!endpoint.test(b))throw Error("unsupported endpoint");
    if(a==="oo"||b==="-oo"||a==="-oo"&&m[1]!=="("||b==="oo"&&m[4]!==")")throw Error("invalid infinity boundary");
    return m[1]+a+", "+b+m[4];
  }).join(" U ");
}
