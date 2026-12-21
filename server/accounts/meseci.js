// Seštevanje mesecev po UTC brez prelivanja dneva (AUDIT-256): 31. 1. + 1 mesec = 28. (29.) 2., ne 3. 3.; 31. 3. − 1 mesec
// = 28. 2., ne 3. 3. Dan se omeji na zadnji dan ciljnega meseca, ura ostane. Tako kot Stripe računa konec obdobja
// mesečne naročnine (sidro 31. → 28. 2. → 31. 3.), kadar računamo od izvirnega sidra.
export function dodajMeseceUtc(t, k) {
  const d = new Date(t);
  if (!Number.isFinite(d.getTime())) return NaN;
  const dan = d.getUTCDate();
  d.setUTCDate(1);
  d.setUTCMonth(d.getUTCMonth() + k);
  const zadnji = new Date(Date.UTC(d.getUTCFullYear(), d.getUTCMonth() + 1, 0)).getUTCDate();
  d.setUTCDate(Math.min(dan, zadnji));
  return d.getTime();
}
