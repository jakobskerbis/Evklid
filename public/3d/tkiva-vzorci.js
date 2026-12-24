// Vzorci tkiv za atlas telesa: kaj se vidi na površini mišice, kosti, zoba, sluznice in pljuč (GLSL, brez tekstur).
// Podatek o tkivu je v barvi oglišč (scripts/atlas/telo/drugo_tkivo.mjs): vEvkT.z = delež osnovnega tkiva (0 = kita,
// sklepni hrustanec, zobna korenina); pri mišici vEvkT.xy = prečni koordinati vlaken in vEvkN = število snopov, pri kosti vEvkT.x = 0 na šivu.
// Vsak vzorec sme spremeniti diffuseColor, evkZ (višina reliefa, 0–1) in evkGlad (0 = hrapavost razreda, 1 = gladko).
// Vsak vzorec ima lahko in polno različico: telefon dobi prave barve tkiv in snope, računalnik še fina vlakna in relief.

const KITA = "vec3(0.76, 0.73, 0.65)";
const HRUSTANEC = "vec3(0.77, 0.78, 0.74)";
const KORENINA = "vec3(0.72, 0.60, 0.40)";

// Mišica: snopi (perimizij) tečejo od kite do kite; vsak snop ima svoj odtenek, med njimi so svetle črte veziva.
const misica = (polno) => `
  float evkKita = 1.0 - vEvkT.z;
  vec2 evkUV = (vEvkT.xy - 0.50196) * vEvkN; // 1 = en snop
  float evkVelik = evkSum(vEvkPos * 14.0);
  float evkW = evkUV.x + evkUV.y * 0.7 + 0.9 * evkSum(vec3(evkUV * 0.45, 3.0)) + 0.35 * evkVelik;
  float evkFv = fwidth(evkW);
  float evkLodS = clamp(1.7 - evkFv * 2.6, 0.0, 1.0);
  float evkF = fract(evkW);
  float evkSnop = evkHash(vec3(floor(evkW), 7.0, 3.0));
  float evkRob = mix(0.8, smoothstep(0.0, 0.26, min(evkF, 1.0 - evkF)), evkLodS);
  float evkVl = 0.5;
  ${polno ? `evkVl = 0.6 * mix(0.5, evkSum(vec3(evkUV * vec2(7.0, 5.0), 1.0) + vEvkPos * 16.0), clamp(1.7 - evkFv * 8.0, 0.0, 1.0))
        + 0.4 * mix(0.5, evkSum(vec3(evkUV * vec2(19.0, 13.0), 5.0) + vEvkPos * 24.0), clamp(1.7 - evkFv * 21.0, 0.0, 1.0));` : ""}
  // prehod v kito ni ravna črta: snopi segajo različno daleč, vlakna se prepletajo
  float evkK = smoothstep(0.30, 0.62, evkKita + (evkSnop - 0.5) * 0.3 * evkLodS + (evkVl - 0.5) * 0.35);
  // odtenki skupin so zbližani: mišica je temno rdeča, ne oranžna
  vec3 evkMeso = mix(diffuseColor.rgb, vec3(0.36, 0.045, 0.040), 0.45) * vec3(0.80, 0.70, 0.72);
  evkMeso *= (1.0 + (mix(0.5, evkSnop, evkLodS) - 0.5) * 0.22) * (0.70 + 0.60 * evkVl) * (0.86 + 0.28 * evkVelik);
  float evkVez = (1.0 - evkRob) * smoothstep(0.35, 0.75, ${polno ? "evkSum(vEvkPos * 31.0 + evkSnop * 5.0)" : "fract(evkVelik + evkSnop)"});
  evkMeso = mix(evkMeso * (0.72 + 0.28 * evkRob), evkMeso * 0.6 + vec3(0.13, 0.075, 0.06), evkVez * 0.55);
  vec3 evkKitaB = ${KITA} * (0.80 + 0.40 * evkVl) * (0.93 + 0.07 * evkRob);
  diffuseColor.rgb = mix(evkMeso, evkKitaB, evkK);
  evkZ = mix(0.55 * evkRob + 0.45 * evkVl, 0.35 + 0.3 * evkVl, evkK);
  evkGlad = evkK * 0.4;`;

// Kost: tople lise, pore in rjavkaste vdolbine; na sklepih gladek, bisern hrustanec; ob šivih lobanje temnejša nit.
const kost = (polno) => `
  float evkLise = evkSum(vEvkPos * 26.0);
  float evkZrna = mix(0.5, evkSum(vEvkPos * 210.0), clamp(1.6 - evkFw * 380.0, 0.0, 1.0));
  ${polno ? `float evkPore = mix(0.0, smoothstep(0.7, 0.9, evkSum(vEvkPos * 1100.0)), clamp(1.5 - evkFw * 2200.0, 0.0, 1.0)) * smoothstep(0.35, 0.7, evkLise);
  evkLise = 0.6 * evkLise + 0.4 * evkSum(vEvkPos * 75.0);` : "float evkPore = 0.0;"}
  float evkH = smoothstep(0.35, 0.65, 1.0 - vEvkT.z + (evkZrna - 0.5) * 0.12);
  float evkVdolb = 1.0 - smoothstep(0.5, 1.0, vEvkAO);
  vec3 evkKostB = diffuseColor.rgb * mix(vec3(0.80, 0.71, 0.57), vec3(1.0, 0.98, 0.94), evkLise) * (0.93 + 0.14 * evkZrna);
  evkKostB = mix(evkKostB, evkKostB * vec3(0.74, 0.60, 0.44), evkVdolb * 0.75);
  evkKostB *= 1.0 - 0.34 * evkPore;
  evkKostB = mix(evkKostB, evkKostB * vec3(0.50, 0.38, 0.27), smoothstep(0.25, 0.7, 1.0 - vEvkT.x) * (0.55 + 0.45 * evkZrna));
  diffuseColor.rgb = mix(evkKostB, ${HRUSTANEC} * (0.97 + 0.06 * evkLise), evkH);
  evkZ = mix(0.45 * evkLise + 0.55 * evkZrna - 0.6 * evkPore, 0.5, evkH);
  evkGlad = evkH;`;

const zob = () => `
  diffuseColor.rgb = mix(diffuseColor.rgb, ${KORENINA} * (0.9 + 0.2 * evkSum(vEvkPos * 300.0)), smoothstep(0.35, 0.65, 1.0 - vEvkT.z));
  evkGlad = 0.0;`;

// Tanke razvejane žilice: grebeni dveh oktav šuma, debelejše in tanjše veje.
const zilice = (f, moc) => `{
    vec3 q = vEvkPos * ${f.toFixed(1)}; q += (vec3(evkSum(q * 0.9), evkSum(q * 0.9 + 17.0), evkSum(q * 0.9 + 31.0)) - 0.5) * 1.3;
    float l1 = clamp(1.7 - evkFw * ${(f * 9).toFixed(1)}, 0.0, 1.0);
    float a = abs(evkSum(q) - 0.5), b = abs(evkSum(q * 2.7 + 5.0) - 0.5);
    float z = max((1.0 - smoothstep(0.0, 0.05, a)) * smoothstep(0.35, 0.6, evkSum(q * 0.6 + 9.0)), 0.6 * (1.0 - smoothstep(0.0, 0.05, b)) * smoothstep(0.4, 0.65, evkSum(q * 0.8 + 40.0)));
    diffuseColor.rgb = mix(diffuseColor.rgb, vec3(0.36, 0.045, 0.04), z * l1 * ${moc.toFixed(2)});
  }`;

// Sluznica, črevo, želodec: rahle lise in žilice. Pljuča: režnjiči (večkotniki) s temnejšimi stiki.
const sluznica = () => `
  diffuseColor.rgb *= 0.90 + 0.20 * evkSum(vEvkPos * 38.0);
  ${zilice(55, 0.7)}`;
const pljuca = () => `
  {
    vec3 q = vEvkPos * 150.0; q += (vec3(evkSum(q * 0.7), evkSum(q * 0.7 + 13.0), evkSum(q * 0.7 + 29.0)) - 0.5) * 1.2; vec3 c = floor(q); float d1 = 9.0, d2 = 9.0, h1 = 0.0;
    for (int i = -1; i <= 1; i++) for (int j = -1; j <= 1; j++) for (int k = -1; k <= 1; k++) {
      vec3 e = c + vec3(i, j, k); float h = evkHash(e);
      float d = length(e + 0.15 + 0.7 * vec3(h, evkHash(e + 11.0), evkHash(e + 23.0)) - q);
      if (d < d1) { d2 = d1; d1 = d; h1 = h; } else if (d < d2) d2 = d;
    }
    float l = clamp(1.6 - evkFw * 300.0, 0.0, 1.0);
    float r = 1.0 - smoothstep(0.0, 0.16, d2 - d1);
    diffuseColor.rgb *= 1.0 + (h1 - 0.5) * 0.12 * l;
    diffuseColor.rgb = mix(diffuseColor.rgb, vec3(0.33, 0.13, 0.13), r * 0.13 * l);
    evkZ = mix(evkZ, 1.0 - r, 0.35 * l);
  }`;

// Koža: rahla rdečica in pegasta polt v velikih, mehkih lisah.
const koza = () => `
  { float a = evkSum(vEvkPos * 11.0), b = evkSum(vEvkPos * 60.0);
    diffuseColor.rgb *= mix(vec3(1.04, 0.90, 0.85), vec3(1.0, 1.02, 1.0), 0.6 * a + 0.4 * b);
    diffuseColor.rgb *= mix(vec3(0.80, 0.56, 0.48), vec3(1.0), smoothstep(0.35, 0.9, vEvkAO)); }`;

// Zrklo pod kožo (koza-videz.js): vEvkT je smer oglišča; naprej (+z) šarenica z zenico in temnim robom.
const oko = () => `
  { vec3 q = normalize(vEvkT * 2.0 - 1.0); float r = q.z > 0.0 ? length(q.xy) : 1.0; float w = max(fwidth(r), 0.004);
    float a = atan(q.y, q.x); float zarki = evkSum(vec3(a * 14.0, r * 9.0, 2.0));
    vec3 sarenica = mix(vec3(0.16, 0.085, 0.035), vec3(0.30, 0.19, 0.09), zarki) * (1.0 - 0.75 * smoothstep(0.40, 0.49, r));
    vec3 belo = mix(vec3(0.80, 0.77, 0.73), vec3(0.72, 0.52, 0.47), smoothstep(0.6, 1.0, r));
    diffuseColor.rgb = mix(mix(vec3(0.008), sarenica, smoothstep(0.17 - w, 0.17 + w, r)), belo, smoothstep(0.49 - w, 0.49 + w, r)); }`;

const VZORCI = { misica, kost, zob, sluznica, pljuca, koza, oko };
// Na telefonu ostanejo dražji vzorci organov izklopljeni.
const SAMO_POLNO = new Set(["sluznica", "pljuca"]);

export function vzorecTkiva(razred, polno) {
  const v = VZORCI[razred];
  return v && (polno || !SAMO_POLNO.has(razred)) ? v(polno) : "";
}
