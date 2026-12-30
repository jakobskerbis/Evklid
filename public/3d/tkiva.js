// Materiali tkiv za atlas telesa: ime materiala Z-Anatomy (atlas-strukture.json → material) → razred senčenja in barva.
// Razredov je malo (kost, hrustanec, zob, vlakna, ovojnica, mišica, vlažno tkivo, žila, živec, steklo, koža), barvo nosi
// vsak del posebej (barva primerka v BatchedMesh), zato je klicev risanja malo: plast × razred. Modeli imajo zapečeno
// okluzijo v pregibih (barva oglišč COLOR_0, siva 0,4–1): zatemni barvo in odboje okolja. Podrobnost površine (pore
// kosti, vlakna mišic in kit, mehka lisavost organov, pore kože) je proceduralni šum v senčilniku, brez tekstur; relief
// (motena normala iz odvodov višine) samo pri visoki kakovosti, na telefonu le barvna zrnatost. Kite, sklepni hrustanec,
// snopi mišic, žilice in režnjiči pljuč so v tkiva-vzorci.js.
import { THREE } from "./scena.js";
import { vzorecTkiva } from "./tkiva-vzorci.js";

// Razredi senčenja (MeshPhysicalMaterial). Pri nizki kakovosti brez sijaja (sheen) in laka (clearcoat): hitreje.
// Barva mišice, kosti in zoba je v celoti v tkiva-vzorci.js (b = 0). d = podrobnost: f = frekvenca šuma v ciklih na meter (x, y, z; vlakna so podolgovata po višini telesa), f2 = druga
// oktava, b = barvna zrnatost, r = moč reliefa, t = topel/hladen odtenek v velikih lisah, s = mehka presevnost na robu.
const RAZREDI = {
  kost: { roughness: 0.74, clearcoat: 0.05, clearcoatRoughness: 0.6, sheen: 0.15, sheenColor: "#fff1d6", sheenRoughness: 0.7, d: { f: [210, 210, 210], b: 0, r: 0.6 } },
  hrustanec: { roughness: 0.26, clearcoat: 0.5, clearcoatRoughness: 0.25, sheen: 0.6, sheenColor: "#d6e8ff", sheenRoughness: 0.4, d: { f: [60, 60, 60], b: 0.05, r: 0.12, s: 0.22 } },
  zob: { roughness: 0.16, clearcoat: 0.9, clearcoatRoughness: 0.12, d: { f: [300, 300, 300], b: 0, r: 0 } },
  vlakno: { roughness: 0.36, sheen: 1, sheenColor: "#ffffff", sheenRoughness: 0.3, clearcoat: 0.25, clearcoatRoughness: 0.3, d: { f: [900, 70, 900], b: 0.07, r: 0.55 } },
  ovojnica: { roughness: 0.3, sheen: 0.9, sheenColor: "#fff6ee", sheenRoughness: 0.35, clearcoat: 0.35, clearcoatRoughness: 0.25, prosojno: 0.34, robna: true, d: { f: [700, 90, 700], b: 0.05, r: 0.3 } },
  misica: { roughness: 0.5, sheen: 0.25, sheenColor: "#e8a598", sheenRoughness: 0.5, clearcoat: 0.22, clearcoatRoughness: 0.38, d: { f: [380, 380, 380], b: 0, r: 0.9, s: 0.05 } },
  // Srce (material mišice v plasti žil) nima podatka o vlaknih: progasti šum po položaju.
  srcnica: { roughness: 0.48, sheen: 0.4, sheenColor: "#e8a598", sheenRoughness: 0.4, clearcoat: 0.25, clearcoatRoughness: 0.35, d: { f: [380, 60, 380], b: 0.18, r: 0.8, s: 0.08 } },
  vlazno: { roughness: 0.34, clearcoat: 0.75, clearcoatRoughness: 0.16, sheen: 0.3, sheenColor: "#ffd0c8", sheenRoughness: 0.5, d: { f: [45, 45, 45], f2: 170, b: 0.09, r: 0.28, t: 0.04, s: 0.14 } },
  oporek: { roughness: 0.42, clearcoat: 0.45, clearcoatRoughness: 0.28, sheen: 0.3, sheenColor: "#ffe6c8", sheenRoughness: 0.5, d: { f: [45, 45, 45], f2: 170, b: 0.09, r: 0.22, t: 0.04, s: 0.14 } },
  sluznica: { roughness: 0.36, clearcoat: 0.7, clearcoatRoughness: 0.2, sheen: 0.3, sheenColor: "#ffd0c8", sheenRoughness: 0.5, d: { f: [45, 45, 45], f2: 170, b: 0.06, r: 0.28, t: 0.04, s: 0.14 } },
  pljuca: { roughness: 0.46, clearcoat: 0.5, clearcoatRoughness: 0.3, sheen: 0.3, sheenColor: "#ffd8d0", sheenRoughness: 0.5, d: { f: [95, 95, 95], f2: 420, b: 0.1, r: 0.4, t: 0.05, s: 0.14 } },
  // Žile: vlažen sijaj, a zmeren lak (tanke cevke bi sicer odbijale samo okolje in bile sive namesto modre/rdeče).
  zila: { roughness: 0.3, clearcoat: 0.45, clearcoatRoughness: 0.2, sheen: 0.15, sheenColor: "#ffd6d6", sheenRoughness: 0.4, d: { f: [120, 120, 120], b: 0.05, r: 0.12, s: 0.16 } },
  zivec: { roughness: 0.34, sheen: 0.9, sheenColor: "#fff2b8", sheenRoughness: 0.3, clearcoat: 0.35, clearcoatRoughness: 0.25, d: { f: [800, 80, 800], b: 0.06, r: 0.35 } },
  steklo: { roughness: 0.06, clearcoat: 1, clearcoatRoughness: 0.05, prosojno: 0.32 },
  // Pečica in oporek: tanka mrena; bleščeč lak bi črevo za njo prekril z mlečnim odsevom.
  mrena: { roughness: 0.38, sheen: 0.2, sheenColor: "#fff0d8", sheenRoughness: 0.5, clearcoat: 0.12, clearcoatRoughness: 0.3, prosojno: 0.4, robna: true, d: { f: [60, 60, 60], f2: 210, b: 0.16, r: 0.2 } },
  koza: { roughness: 0.55, sheen: 0.35, sheenColor: "#ffd9c7", sheenRoughness: 0.45, clearcoat: 0.08, clearcoatRoughness: 0.5, prosojno: 0.67, globina: true, d: { f: [420, 420, 420], f2: 1500, b: 0.04, r: 0.2, s: 0.1 } },
  lasje: { roughness: 0.6, sheen: 0.35, sheenColor: "#8a6a4c", sheenRoughness: 0.4, prosojno: 0.999, globina: true, d: { f: [900, 140, 900], b: 0.55, r: 0.8 } },
  oko: { roughness: 0.12, clearcoat: 1, clearcoatRoughness: 0.05, prosojno: 0.999, globina: true, d: { f: [300, 300, 300], b: 0, r: 0 } },
  zrklo: { roughness: 0.12, clearcoat: 1, clearcoatRoughness: 0.05, d: { f: [300, 300, 300], b: 0, r: 0 } }, // oko v plasti mišic (neprosojno)
};

const MISICE = {
  Abductor: "#b03a33", Adductor: "#9e2f2e", Biarticular: "#a93830", Depressor: "#a1342f", Diaphragm: "#9a2c2a",
  Extension: "#ad3b34", "Extension hand/foot": "#b1403a", "Extensor extremities": "#a73631", "External rotation": "#9f302d",
  Flexion: "#aa3532", "Flexion fingers": "#b4423b", "Flexion hand/foot": "#a3332f", Ingestion: "#b24b45",
  "Internal rotator": "#9c2e2b", Levator: "#a63a33", Masticator: "#a02f2c", "Orbicularis/Constrictor": "#b44a44",
  Phonation: "#b6524a", Superficial: "#a8362f", Trapezius: "#a3352f",
};

// Natančna imena materialov → [razred, barva]. Številke za imenom (Bone-3, Nerve-5) so odtenki iste skupine.
const TOCNO = {
  Bone: ["kost", "#e8dcc4"],
  Suture: ["kost", "#cdbd9b"],
  Teeth: ["zob", "#f3efe4"],
  "Teeth-roots": ["kost", "#e4d5b2"],
  Cartilage: ["hrustanec", "#cfd9d9"],
  Nail: ["zob", "#ead3c6"],
  Ligament: ["vlakno", "#d7d4c9"],
  Tendon: ["vlakno", "#e3e1d7"],
  "Articular capsule": ["vlakno", "#cbc3b3"],
  Bursa: ["hrustanec", "#c9d6dc"],
  Fat: ["vlazno", "#e6c463"],
  Fascia: ["ovojnica", "#e6d6c6"],
  Artery: ["zila", "#ad2a2b"],
  Vein: ["zila", "#3c5f9e"],
  // Pljučna arterija nosi kri brez kisika (modro), pljučne vene kri s kisikom (rdeče).
  "Pulmonary artery": ["zila", "#3a64b8"],
  "Pulmonary vein": ["zila", "#c9343a"],
  Nerve: ["zivec", "#e8c547"],
  Nucleus: ["vlazno", "#c98e9a"],
  "Nucleus (afferent fibers)": ["vlazno", "#7fa7d9"],
  "Nucleus (efferent fibers)": ["vlazno", "#d9776f"],
  Brain: ["vlazno", "#d9a6a3"],
  "Frontal lobe": ["vlazno", "#dcaaa3"],
  "Parietal lobe": ["vlazno", "#d3a2a8"],
  "Temporal lobe": ["vlazno", "#d8ab9f"],
  Insula: ["vlazno", "#cf9f9e"],
  "Interlobar sulci": ["vlazno", "#b98a88"],
  Cerebellum: ["vlazno", "#c8908c"],
  "Brain-Inner": ["vlazno", "#c9a8a2"],
  "White matter": ["vlazno", "#ece5d8"],
  LCR: ["steklo", "#9ccbea"],
  Eye: ["zob", "#f0ede6"],
  Cornea: ["steklo", "#dbeeff"],
  Iris: ["vlazno", "#5e7fa0"],
  Mucosa: ["sluznica", "#d88b8a"],
  "Mucosa of stomach": ["sluznica", "#d98a7c"],
  Gland: ["vlazno", "#d9a46c"],
  Organ: ["vlazno", "#b9564c"],
  Lymph: ["vlazno", "#78bd66"],
  Bronchi: ["hrustanec", "#e3bcb2"],
  Lung: ["pljuca", "#e6a19e"],
  Intestine: ["sluznica", "#d99a83"],
  Gallbladder: ["vlazno", "#5f9040"],
  Ductus: ["vlazno", "#a3bf5c"],
  Peritoneum: ["mrena", "#f0ddd2"],
  Mesentery: ["oporek", "#e2b886"], // oporek tankega črevesa: list maščevja, prekrit s potrebušnico
  Skin: ["koza", "#f6ad84"],
  "Skin-in": ["koza", "#f6ad84"],
  Black: ["lasje", "#3a2a1f"],
};

// Organi po imenu (material »Organ« je skupen): jetra, vranica, ledvica, srce …
const ORGANI = [
  [/liver|hepat/i, "#8f3c30"],
  [/spleen|splen/i, "#7d2e3b"],
  [/suprarenal/i, "#d3a052"], // skorja nadledvičnice je zlato rumena (maščobne kapljice)
  [/kidney|renal|ren\b/i, "#8b3a34"],
  [/heart|ventric|atri(um|al)|myocard/i, "#a8302e"],
  [/tongue/i, "#c8676a"],
  [/pancrea/i, "#dcae84"],
  [/thyroid|parathyroid/i, "#b8564e"],
  [/bladder/i, "#d9a08a"],
  [/esophag|oesophag|stomach|gastr/i, "#d4867a"],
  [/jejunum/i, "#df9086"],
  [/ileum/i, "#df9a8c"],
  [/colon|cecum|caecum|rectum|appendix|intestin|jejun|ile(um|al)|duoden/i, "#d99a83"],
  [/testis|epididym|penis|prostat|uter|ovar|vagin/i, "#d39a9a"],
];

// Odtenek iz imena (enak ob vsakem nalaganju): rahla razlika med sosednjimi deli iste skupine.
function hash(s) {
  let h = 2166136261;
  for (let i = 0; i < s.length; i++) h = Math.imul(h ^ s.charCodeAt(i), 16777619);
  return (h >>> 0) / 4294967295;
}

export function tkivo(row) {
  const mat = String(row.material || "");
  const osnova = mat.replace(/[-'"]+\d*'*$/, "").replace(/-\d+$/, "").trim();
  let razred = "vlazno";
  let barva = "#c08a80";
  if (MISICE[mat] || MISICE[osnova]) {
    razred = "misica";
    barva = MISICE[mat] || MISICE[osnova];
  } else if (TOCNO[mat]) [razred, barva] = TOCNO[mat];
  else if (TOCNO[osnova]) [razred, barva] = TOCNO[osnova];
  else if (/^Skin/.test(mat)) [razred, barva] = TOCNO.Skin;
  else if (row.sistem === "okostje" || /^Bone/.test(mat) || !mat) [razred, barva] = TOCNO.Bone;
  else if (row.sistem === "misice") [razred, barva] = ["misica", "#a8362f"];
  // Podatek o tkivu v barvi oglišč imajo plasti mišic in kosti (drugo_tkivo.mjs) ter opornjak tankega črevesa (žile, tanko_crevo.mjs); drugod je tam siva okluzija.
  if (razred === "misica" && row.sistem === "zivcevje") [razred, barva] = TOCNO.Ligament; // vlakna, ki nosijo lečo
  if (razred === "misica" && row.sistem !== "misice") razred = "srcnica";
  if (razred === "kost" && row.sistem === "zivcevje") [razred, barva] = TOCNO.Nerve; // podjezični živec ima v viru material kosti
  if (row.sistem === "organi") {
    const o = ORGANI.find(([re]) => re.test(row.ime || row.id || ""));
    if (o) barva = o[1];
  }
  // Odtenki: zaporedna številka materiala (Bone-3) in ime dela premakneta svetlost za nekaj odstotkov.
  const c = new THREE.Color(barva);
  const hsl = {};
  c.getHSL(hsl);
  const st = Number((mat.match(/-(\d+)/) || [])[1] || 0);
  const j = (hash(row.id || mat) - 0.5) * (razred === "kost" ? 0.035 : razred === "koza" ? 0 : 0.06) + (st && razred !== "koza" ? ((st % 5) - 2) * 0.012 : 0);
  c.setHSL(hsl.h + (razred === "misica" || razred === "srcnica" ? (hash(row.ime || "") - 0.5) * 0.012 : 0), hsl.s, Math.min(0.95, Math.max(0.05, hsl.l + j)));
  return { razred, barva: c };
}

// Skupni dodatek senčilnikom: podrobnost površine (prostorski šum), zapečena okluzija, prosojnost za zatemnitev in
// rentgen (rob se ob rentgenu poudari kot steklo). uAlfa: 1 = običajno; uRob: 0 … 1 (rentgen); uSvetlost: 1 = običajno,
// manj = zatemnjeno (ostali deli, ko je en izbran); uObroba: modra obroba izbranega dela.
const GLSL_SUM = `
float evkHash(vec3 p){ p = fract(p * 0.3183099 + vec3(0.1,0.2,0.3)); p *= 17.0; return fract(p.x * p.y * p.z * (p.x + p.y + p.z)); }
float evkSum(vec3 x){ vec3 i = floor(x); vec3 f = fract(x); f = f*f*(3.0-2.0*f);
  return mix(mix(mix(evkHash(i+vec3(0,0,0)),evkHash(i+vec3(1,0,0)),f.x), mix(evkHash(i+vec3(0,1,0)),evkHash(i+vec3(1,1,0)),f.x),f.y),
             mix(mix(evkHash(i+vec3(0,0,1)),evkHash(i+vec3(1,0,1)),f.x), mix(evkHash(i+vec3(0,1,1)),evkHash(i+vec3(1,1,1)),f.x),f.y), f.z); }
`;
const fl = (x) => (Number.isInteger(x) ? `${x}.0` : String(x));
const v3 = (a) => `vec3(${a.map(fl).join(", ")})`;

export function ustvariMaterial(razred, kakovost, skupno) {
  const r = RAZREDI[razred] || RAZREDI.vlazno;
  const visoka = kakovost === "visoka";
  const m = new THREE.MeshPhysicalMaterial({
    color: 0xffffff,
    roughness: r.roughness,
    metalness: 0,
    clearcoat: visoka || razred === "zob" || razred === "steklo" || razred === "zila" ? r.clearcoat || 0 : 0,
    clearcoatRoughness: r.clearcoatRoughness ?? 0.3,
    sheen: visoka ? r.sheen || 0 : 0,
    sheenColor: new THREE.Color(r.sheenColor || "#ffffff"),
    sheenRoughness: r.sheenRoughness ?? 0.5,
    envMapIntensity: 1,
    vertexColors: true, // zapečena okluzija (COLOR_0); atlas doda belo, kjer je model nima
  });
  m.userData.razred = razred;
  m.userData.osnovaProsojnost = r.prosojno ?? 1;
  if (r.robna || razred === "koza") {
    m.side = THREE.DoubleSide; // tanka opna in odprte ploskve kože (uhelj): vidni obe steni, smer normal ni pomembna
    m.userData.dvostransko = true;
  }
  if (r.prosojno) {
    m.transparent = true;
    m.opacity = r.prosojno;
    m.depthWrite = m.userData.globina = !!r.globina; // koža, lasje in oči pod vekami (koza-videz.js)
  }
  const uniforms = { uAlfa: skupno.uAlfa, uRob: skupno.uRob, uSvetlost: skupno.uSvetlost, uObroba: skupno.uObroba || { value: 0 }, uSnopi: { value: 16 } };
  m.userData.uSnopi = uniforms.uSnopi; // število mišičnih snopov, kadar del ni v BatchedMesh (izbrani del)
  const d = r.d || null;
  // Telefon: samo ena oktava barvne zrnatosti pri kosti in mišici (kot prej); računalnik: vse z reliefom.
  const vzorec = vzorecTkiva(razred, visoka);
  const zrno = d && (visoka || !!vzorec);
  const relief = zrno && visoka && d.r > 0;
  const f2 = visoka && d?.f2 ? d.f2 : 0;
  const f1 = d ? Math.max(...d.f) : 1;
  // Ko en slikovni element pokrije več kot ~pol cikla, šum zbledi proti povprečju (brez migotanja na daljavo).
  const visina = !d
    ? ""
    : `float evkFw = length(fwidth(vEvkPos));
       float evkGlad = 0.0;
       float evkLod = clamp(1.6 - evkFw * ${fl(f1)} * 1.8, 0.0, 1.0);
       float evkZ = ${d.b ? `mix(0.5, evkSum(vEvkPos * ${v3(d.f)}), evkLod)` : "0.5"}; // b = 0: višino določi vzorec
       ${f2 ? `evkZ = evkZ * 0.62 + mix(0.5, evkSum(vEvkPos * ${fl(f2)}), clamp(1.6 - evkFw * ${fl(f2)} * 2.4, 0.0, 1.0)) * 0.38;` : ""}
       ${vzorec}`;
  m.onBeforeCompile = (sh) => {
    Object.assign(sh.uniforms, uniforms);
    sh.vertexShader = sh.vertexShader
      .replace("#include <common>", "#include <common>\nvarying vec3 vEvkPos;\nvarying float vEvkAO;\nvarying vec3 vEvkT;\nvarying float vEvkN;\nuniform float uSnopi;")
      .replace(
        "#include <color_vertex>",
        // Barva oglišč ni barva, ampak podatek (R = okluzija, GBA = tkivo): v vColor gre samo barva dela.
        `#if defined( USE_COLOR ) || defined( USE_COLOR_ALPHA ) || defined( USE_BATCHING_COLOR )
          vColor = vec4( 1.0 );
        #endif
        vEvkN = uSnopi;
        #ifdef USE_BATCHING_COLOR
          vec4 evkBarva = getBatchingColor( getIndirectIndex( gl_DrawID ) );
          vColor.rgb = evkBarva.rgb;
          vEvkN = evkBarva.a;
        #endif
        vEvkAO = 1.0;
        vEvkT = vec3( 1.0 );
        #if defined( USE_COLOR_ALPHA )
          vEvkAO = color.r;
          vEvkT = color.gba;
        #elif defined( USE_COLOR )
          vEvkAO = color.r;
        #endif`,
      )
      .replace(
        "#include <project_vertex>",
        `#include <project_vertex>
        vec4 evkP = vec4( transformed, 1.0 );
        #ifdef USE_BATCHING
          evkP = batchingMatrix * evkP;
        #endif
        vEvkPos = ( modelMatrix * evkP ).xyz;`,
      );
    sh.fragmentShader = sh.fragmentShader
      .replace("#include <common>", `#include <common>\nvarying vec3 vEvkPos;\nvarying float vEvkAO;\nvarying vec3 vEvkT;\nvarying float vEvkN;\nuniform float uAlfa;\nuniform float uRob;\nuniform float uSvetlost;\nuniform float uObroba;\n${GLSL_SUM}`)
      .replace(
        "#include <color_fragment>",
        `#include <color_fragment>
        ${visina}
        diffuseColor.rgb *= mix( 1.0, vEvkAO, 0.75 ); // zapečena okluzija v barvi le 75 %
        ${zrno && d.b ? `diffuseColor.rgb *= 1.0 - ${fl(d.b)} * 0.5 + ${fl(d.b)} * evkZ;` : ""}
        ${zrno && d.t && visoka ? `float evkT = evkSum(vEvkPos * 9.0); diffuseColor.rgb *= mix(vec3(1.0), vec3(1.0 + ${fl(d.t)}, 1.0, 1.0 - ${fl(d.t * 1.6)}), evkT);` : ""}`,
      )
      .replace(
        "#include <roughnessmap_fragment>",
        `#include <roughnessmap_fragment>
        ${zrno ? "roughnessFactor = clamp(mix(roughnessFactor, 0.3, evkGlad) + (evkZ - 0.5) * 0.14 * (1.0 - evkGlad), 0.04, 1.0);" : ""}`,
      )
      .replace(
        "#include <normal_fragment_maps>",
        `#include <normal_fragment_maps>
        ${
          relief
            ? `{
          // Relief iz odvodov višine po zaslonu (kot bumpMap, a brez teksture): višina v metrih ~ moč / najvišja frekvenca,
          // tako je naklon (moč) neodvisen od velikosti zrn.
          float evkH = evkZ * ${(0.1 * d.r / Math.max(f1, f2 || 0)).toExponential(3)};
          vec3 evkDx = dFdx( -vViewPosition ); vec3 evkDy = dFdy( -vViewPosition );
          vec3 evkR1 = cross( evkDy, normal ); vec3 evkR2 = cross( normal, evkDx );
          float evkDet = dot( evkDx, evkR1 ) * faceDirection;
          vec3 evkG = sign( evkDet ) * ( dFdx( evkH ) * evkR1 + dFdy( evkH ) * evkR2 );
          normal = normalize( abs( evkDet ) * normal - evkG );
        }`
            : ""
        }`,
      )
      .replace(
        "#include <aomap_fragment>",
        `#include <aomap_fragment>
        {
          // Zapečena okluzija: barva je že zatemnjena (barva oglišč), tu še odboji okolja v pregibih.
          float evkNV = saturate( dot( geometryNormal, geometryViewDir ) );
          float evkSO = saturate( pow( evkNV + vEvkAO, exp2( -16.0 * material.roughness - 1.0 ) ) - 1.0 + vEvkAO );
          reflectedLight.indirectSpecular *= evkSO;
          reflectedLight.indirectDiffuse *= mix( 1.0, vEvkAO, 0.35 );
        }`,
      )
      .replace(
        "#include <opaque_fragment>",
        `float evkFr = 1.0 - abs(dot(normalize(normal), normalize(vViewPosition)));
        ${d?.s && visoka ? `outgoingLight += diffuseColor.rgb * ${fl(d.s)} * pow(evkFr, 1.6) * vEvkAO; // mehka presevnost na robu` : ""}
        ${r.robna ? "diffuseColor.a *= 0.14 + 0.86 * pow(evkFr, 2.0); // tanka ovojnica: prozorna od spredaj, mlečna ob robu" : ""}
        outgoingLight *= uSvetlost;
        outgoingLight += vec3(0.43, 0.61, 1.0) * pow(evkFr, 2.4) * uObroba;
        outgoingLight = mix(outgoingLight, outgoingLight * 0.35 + vec3(0.42, 0.6, 0.95) * pow(evkFr, 1.6) * 0.9, uRob);
        diffuseColor.a *= mix(uAlfa, 1.0, uRob * pow(evkFr, 2.2) * 0.85);
        #include <opaque_fragment>`,
      );
  };
  m.customProgramCacheKey = () => `evk-${razred}-${visoka ? "v" : "n"}`;
  return m;
}
