// Prerezan konec vidnega živca (oko.json tkiva.živec.konec { sredisce, os, polmer } v metrih; oko-dodelava.mjs,
// oko-r6.mjs). Na ravnem pokrovu konca: snopiči živčnih vlaken kot krem pike med svetlejšimi vezivnimi pretini, tanka
// mehka ovojnica, temnejša reža subarahnoidnega prostora in trda ovojnica kot ločen hladno siv vezivni obroč (krog r7:
// ocena r6 »siva osnova, zvezdast vzorec, duralni obroč iste bele barve kot skupni kitni obroč, le arterija«).
// a. ophthalmica (konec.arterija) leži v vidnem kanalu spodaj-zunaj ob živcu znotraj duralne ovojnice; konec.vena je
// drobna vena mehke ovojnice (pialni pletež) zraven nje. Brez osrednje arterije in vene mrežnice: ti vstopita v živec
// ≈ 10 mm za zrklom, konec pri vidnem kanalu ju nima.
// Številke žil so enotne spremenljivke (F, V iz materialTkiva): besedilo senčilnika je enako za vse vrednosti.

// prerezana žila: pika s temnejšo svetlino. art { smer (svet, v ravnini pokrova), kot (zasuk okoli osi, stopinje),
// r (oddaljenost od osi, delež polmera), velikost (delež polmera), barva }; ime: predpona enotnih spremenljivk
function zilaGLSL(art, R, F, V, ime, privzetaBarva) {
  const kot = ((art.kot ?? 0) * Math.PI) / 180;
  return `{ vec3 aS = normalize( vec3( ${F(`${ime}x`, art.smer[0])}, ${F(`${ime}y`, art.smer[1])}, ${F(`${ime}z`, art.smer[2])} ) );
              aS = aS * ${F(`${ime}c`, +Math.cos(kot).toFixed(5))} + cross( kA, aS ) * ${F(`${ime}s`, +Math.sin(kot).toFixed(5))};
              float ad = length( kR / ${R} - aS * ${F(`${ime}r`, art.r ?? 0.82)} ) / ${F(`${ime}v`, art.velikost ?? 0.08)};
              float aw = max( fwidth( ad ), 1e-3 );
              kc = mix( kc, ${V(`${ime}b`, art.barva || privzetaBarva)} * mix( 0.55, 1.0, smoothstep( 0.5, 0.85, ad ) ), 1.0 - smoothstep( 1.0 - aw, 1.0 + aw, ad ) ); }
            `;
}

export function arterijaKoncaGLSL(art, R, F, V) {
  return zilaGLSL(art, R, F, V, "orgKonA", "#9b2a22");
}

// fl: zapis števila v GLSL (organ.js); orgSum, orgCel: šum in celice iz skupnega dela senčilnika
export function konecZivcaGLSL(t, merilo, izh, F, V, fl) {
  const z = t.konec, R = fl(+(z.polmer * merilo).toFixed(6));
  const v3 = (a, smer = false) => `vec3( ${a.map((x, i) => fl(+(smer ? x : (x - izh[i]) * merilo).toFixed(5))).join(", ")} )`;
  // vena: smer arterije, zasukana za vena.kot okoli osi živca
  const vena = z.vena && z.arterija ? { ...z.vena, smer: z.arterija.smer } : null;
  return `{
          vec3 kA = normalize( ${v3(z.os, true)} ); vec3 kD = vOrgPos - ${v3(z.sredisce)};
          float ka = dot( kD, kA ); vec3 kR = kD - kA * ka; float kr = length( kR ) / ${R};
          if ( abs( ka ) < ${fl(+(0.00006 * merilo).toFixed(7))} && kr < 0.999 ) {
            float kw = max( fwidth( kr ), 1e-4 );
            vec3 cX = kR / ${fl(+(0.00036 * merilo).toFixed(6))};
            cX += 0.25 * vec3( orgSum( cX * 0.7 ), orgSum( cX * 0.7 + 3.0 ), 0.0 );
            vec3 ce = orgCel( cX );
            float kL = clamp( 1.6 - length( fwidth( cX ) ) * 2.0, 0.0, 1.0 );
            // snopič: okrogla pika okoli središča celice (ne zvezda iz robov celic), vmes vezivni pretini
            float snop = ( 1.0 - smoothstep( 0.26, 0.4, ce.x ) ) * kL;
            vec3 kc = vec3( 0.95, 0.90, 0.78 );
            kc = mix( kc, mix( vec3( 0.86, 0.77, 0.56 ), vec3( 0.90, 0.82, 0.62 ), ce.z ), snop );
            kc = mix( kc, vec3( 0.90, 0.84, 0.68 ), 1.0 - kL ); // od daleč enoten krem ton
            float pia = smoothstep( 0.74 - kw, 0.74 + kw, kr ) * ( 1.0 - smoothstep( 0.775 - kw, 0.775 + kw, kr ) );
            float sub = smoothstep( 0.775 - kw, 0.775 + kw, kr ) * ( 1.0 - smoothstep( 0.835 - kw, 0.835 + kw, kr ) );
            float dura = smoothstep( 0.835 - kw, 0.835 + kw, kr );
            kc = mix( kc, vec3( 0.97, 0.94, 0.88 ), pia );
            kc = mix( kc, vec3( 0.50, 0.38, 0.36 ), sub );
            kc = mix( kc, vec3( 0.74, 0.77, 0.82 ) * ( 0.93 + 0.14 * orgSum( vOrgPos * ${fl(+(1 / (0.00018 * merilo)).toPrecision(4))} ) ), dura );
            kc = mix( kc, kc * 0.86, smoothstep( 0.965 - kw, 0.99, kr ) ); // zunanji rob dure malo temnejši (ločen od obroča)
            ${z.arterija ? arterijaKoncaGLSL(z.arterija, R, F, V) : ""}${vena ? zilaGLSL(vena, R, F, V, "orgKonV", "#3c2a4a") : ""}diffuseColor.rgb = kc;
          }
        }`;
}
