// Skupni gradnik 3D prizorov (docs/3d.md): izrisovalnik z varčno ločljivostjo, studijska svetloba (PMREM iz
// RoomEnvironment ali, za organe, iz studijskega HDRI), filmska preslikava tonov, vrtenje z dušenjem in prsti, izbira s tapom, mehak prelet kamere,
// barvne točke (ostanejo pripete, skrijejo se za predmeti in za kamero), oznaka ob točki, merilo, samodejna
// kakovost po napravi (šibek telefon: manjša ločljivost, brez dragih učinkov) in risanje samo ob spremembi.
// Uvozi gredo po polni poti (/vendor/three/…), zato modul deluje tudi v glavni aplikaciji brez importmap.
import * as THREE from "/vendor/three/build/three.module.js";
import { OrbitControls } from "/vendor/three/examples/jsm/controls/OrbitControls.js";
import { RoomEnvironment } from "/vendor/three/examples/jsm/environments/RoomEnvironment.js";
import { zavrtiOkoli } from "./vrtenje.js";
import { kakovostNaprave, locljivostPlatna, vzorciMSAA as vzorciZaTocke, naDotik, gostotaMirne, merilecOkvirja, MIRNO_MS } from "./modeli.js";
import { t } from "/i18n.js";

export { THREE };

const shramba = {
  get(k) {
    try {
      return localStorage.getItem(k);
    } catch {
      return null;
    }
  },
  set(k, v) {
    try {
      localStorage.setItem(k, v);
    } catch {}
  },
};

// Manj gibanja (sistemska nastavitev): brez samodejnega vrtenja, preleti so takojšnji.
export const gibanje = () => !(typeof matchMedia === "function" && matchMedia("(prefers-reduced-motion: reduce)").matches);

// Kakovost (»visoka« samo na računalniku brez zaslona na dotik) in meja točk platna: modeli.js (brez three.js, zato jo
// preveri test v Node).
export { kakovostNaprave };

// Studijski videz organov (IBL iz HDRI, moker lak, presevnost): povsod razen na šibkih napravah (deviceMemory ≤ 2,
// varčevanje s podatki, varčni način aplikacije »lite«). Tam ostanejo RoomEnvironment in prejšnji materiali.
// Ročna izbira: ?studio=0|1 ali shramba evklid.3d.studio.
export function studioNaprave() {
  const q = typeof location !== "undefined" ? new URLSearchParams(location.search).get("studio") : null;
  const izbrana = q ?? shramba.get("evklid.3d.studio");
  if (izbrana === "0" || izbrana === "1") return izbrana === "1";
  const nav = typeof navigator !== "undefined" ? navigator : {};
  if (nav.deviceMemory > 0 && nav.deviceMemory <= 2) return false;
  if (nav.connection?.saveData === true) return false;
  try {
    if (document.documentElement.classList.contains("lite") || window.parent?.document?.documentElement.classList.contains("lite")) return false;
  } catch {} // okvir z drugega izvora
  return true;
}
// Poly Haven »Studio Small 09« (Sergej Majboroda, CC0 1.0), pomanjšan na 512 × 256 (≈ 0,5 MB); viri.json »polyhaven-studio«.
const STUDIO_HDR = new URL("./modeli/okolje/studio_small_09_512.hdr", import.meta.url).href;

// Lepe dolžine za merilo: 1, 2, 5 × 10^k v primerni enoti, z decimalno vejico.
const ENOTE = [
  [1e3, "km"],
  [1, "m"],
  [1e-2, "cm"],
  [1e-3, "mm"],
  [1e-6, "µm"],
  [1e-9, "nm"],
  [1e-12, "pm"],
];
export function lepaDolzina(maks) {
  if (!(maks > 0)) return null;
  const p = 10 ** Math.floor(Math.log10(maks));
  const n = [5, 2, 1].map((k) => k * p).find((v) => v <= maks) || p;
  const [f, e] = ENOTE.find(([f]) => n >= f * 0.999) || ENOTE[ENOTE.length - 1];
  const v = Math.round((n / f) * 1000) / 1000;
  return { m: n, oznaka: `${stevilkaMerila(v)} ${e}` };
}
// 0,5 · 200 · 50 000 · 5 milijard (jezik strani; »5000000000 km« v Sončnem sistemu ni berljivo)
export function stevilkaMerila(v, jezik = typeof document !== "undefined" && document.documentElement.lang ? document.documentElement.lang : "sl") {
  if (v >= 1e6) {
    try {
      return new Intl.NumberFormat(jezik, { notation: "compact", compactDisplay: "long" }).format(v);
    } catch {} // star brskalnik ali neznana oznaka jezika: s presledki
  }
  return v >= 1e4 ? String(v).replace(/\B(?=(\d{3})+$)/g, "\u00a0") : String(v).replace(".", ",");
}

// Gumb za preklop načina vrtenja (orodja odra v pregledovalniku in atlasu): ikona in napis kažeta trenutni način.
export function poveziGumbVrtenja(b, kit, icon, t) {
  const IKONA = { prosto: "rotate-3d", pokoncno: "globe", hoja: "gamepad-2" };
  const NAPIS = { prosto: "a3.rotFree", pokoncno: "a3.rotUpright", hoja: "a3.rotWalk" };
  const NASLEDNJI = { prosto: "pokoncno", pokoncno: "hoja", hoja: "prosto" };
  const oder = kit.canvas.parentElement;
  // Gumba Naprej/Nazaj na odru (držiš, da hodiš): za dotik, kjer ni tipkovnice; vidna le pri hoji.
  const pad = document.createElement("div");
  pad.className = "k3-hoja";
  for (const [smer, kljuc] of [[1, "a3.walkForward"], [-1, "a3.walkBack"]]) {
    const g = document.createElement("button");
    g.type = "button";
    g.className = "k3-hoja-gumb" + (smer > 0 ? " naprej" : "");
    g.innerHTML = icon("chevron-down");
    g.setAttribute("aria-label", t(kljuc));
    g.title = t(kljuc);
    g.addEventListener("pointerdown", (e) => {
      e.preventDefault();
      g.setPointerCapture?.(e.pointerId);
      kit.hodi(smer);
    });
    for (const ev of ["pointerup", "pointercancel", "lostpointercapture"]) g.addEventListener(ev, () => kit.hodi(0));
    g.addEventListener("contextmenu", (e) => e.preventDefault());
    pad.append(g);
  }
  oder?.append(pad);
  const osvezi = () => {
    const n = kit.nacinVrtenja();
    b.innerHTML = icon(IKONA[n]);
    const l = t(NAPIS[n]);
    b.setAttribute("aria-label", l);
    b.title = l;
    pad.hidden = n !== "hoja";
  };
  let sporocilo = null;
  b.addEventListener("click", () => {
    kit.nacinVrtenja(NASLEDNJI[kit.nacinVrtenja()]);
    osvezi();
    // Telefon nima lebdečega napisa: kratko obvestilo z imenom novega načina (brez »preklopi na …«), pri hoji še navodilo.
    const n = kit.nacinVrtenja();
    sporocilo?.remove();
    sporocilo = document.createElement("div");
    sporocilo.className = "k3-vrtenje-sporocilo";
    sporocilo.setAttribute("role", "status");
    sporocilo.textContent = n === "hoja" ? t("a3.walkHint") : b.title.replace(/\s*[（(].*$/, "");
    (oder || document.body).append(sporocilo);
    const el = sporocilo;
    setTimeout(() => el.remove(), n === "hoja" ? 3500 : 1600);
  });
  osvezi();
}

// Način vrtenja, ki ga uporabnik izbere v kateremkoli 3D modelu: »prosto« (v vse smeri, čez vrh), »pokoncno« (okoli
// navpične osi) ali »hoja« (prvoosebno premikanje). Brez izbire ima vsak oder svoj privzeti način (modeli prosto, atlas pokončno).
const KLJUC_NACINA = "evklid.3d.vrtenje";
const NACINI = ["prosto", "pokoncno", "hoja"];
export function shranjenNacin() {
  try {
    const v = localStorage.getItem(KLJUC_NACINA);
    return NACINI.includes(v) ? v : null;
  } catch {
    return null;
  }
}

export function ustvariSceno(el, opts = {}) {
  const kakovost = opts.kakovost || kakovostNaprave();
  const visoka = kakovost === "visoka";
  const dotik = naDotik(); // meja točk in brez MSAA samo na tablici in telefonu (modeli.js locljivostPlatna)
  const gib = opts.gibanje ?? gibanje();
  el.classList.add("k3-oder");
  const canvas = document.createElement("canvas");
  canvas.className = "k3-platno";
  canvas.tabIndex = 0;
  if (opts.oznaka) canvas.setAttribute("aria-label", opts.oznaka);
  const plast = document.createElement("div");
  plast.className = "k3-plast";
  const tockeEl = document.createElement("div");
  tockeEl.className = "k3-tocke";
  plast.append(tockeEl);
  el.append(canvas, plast);

  // Ozadje nariše CSS (barva odra pod prosojnim platnom), ne WebGL: tako je barva točno ista z učinki (GTAO) ali
  // brez njih (prej je kompozitor barvo brisanja dvakrat pretvoril v sRGB: 0x0e131c → rgb(53,66,87)), oder ima lahko
  // mehak prelivni sij, platno pa riše samo predmete (premultiplicirana prosojnost, robovi gladki prek ozadja).
  let renderer;
  try {
    renderer = new THREE.WebGLRenderer({ canvas, antialias: true, powerPreference: "high-performance", alpha: true, premultipliedAlpha: true, stencil: false });
  } catch (err) {
    // Brez WebGL (izklopljen v brskalniku, star gonilnik): klicatelj pokaže a3.noWebgl namesto »Preveri povezavo«.
    throw Object.assign(new Error("WebGL ni na voljo", { cause: err }), { koda: "webgl" });
  }
  renderer.outputColorSpace = THREE.SRGBColorSpace;
  renderer.toneMapping = THREE.ACESFilmicToneMapping;
  renderer.toneMappingExposure = opts.osvetlitev ?? 0.95;
  renderer.setClearColor(0x000000, 0);
  el.style.backgroundColor = `#${new THREE.Color(opts.ozadje ?? 0x0e131c).getHexString()}`;
  renderer.localClippingEnabled = true;
  const najvecjaLocljivost = Math.min(window.devicePixelRatio || 1, visoka ? 2 : 1.5);
  let locljivost = najvecjaLocljivost; // želena gostota; dejanska je lahko nižja zaradi meje točk (locljivostPlatna)
  let gostota = locljivost;
  renderer.setPixelRatio(gostota);

  const scene = new THREE.Scene();
  let pmrem = new THREE.PMREMGenerator(renderer);
  let okoljeRT = pmrem.fromScene(new RoomEnvironment(), 0.04); // ob obnovi konteksta WebGL nova (obnoviKontekst)
  let okolje = okoljeRT.texture;
  const jakostSobe = opts.okolje ?? 0.72;
  let aktivnoOkolje = okolje; // RoomEnvironment ali studijski HDRI (nastaviOkolje)
  let studio = null; // { tex, rt, jakost } ali obljuba med nalaganjem
  // Cilj izrisa PMREM sprostimo skupaj z njegovo teksturo (dispose teksture sam ne sprosti cilja).
  const sprostiRT = (rt) => {
    rt?.texture.dispose();
    rt?.dispose();
  };
  scene.environment = okolje;
  scene.environmentIntensity = jakostSobe;
  // Rahla usmerjena luč od zgoraj spredaj: oblika dobi globino tudi brez senc.
  const luc = new THREE.DirectionalLight(0xfff4e8, 0.75);
  luc.position.set(0.6, 1.4, 1.2);
  const luc2 = new THREE.DirectionalLight(0xbfd4ff, 0.3);
  luc2.position.set(-1, 0.4, -1);
  scene.add(luc, luc2);
  // Model s svojo osvetlitvijo (zgradi vrne luci: false, npr. Sonce v vesolju): brez okolja in lastnih luči kompleta.
  function nastaviLuci(vklop) {
    scene.environment = vklop ? aktivnoOkolje : null;
    luc.visible = luc2.visible = !!vklop;
    narisi();
  }
  // Okolje modela: "studio" = HDRI s softboksi (mehki dolgi odsevi na laku), sicer RoomEnvironment. HDRI se naloži
  // enkrat na prizor; do takrat (ali ob napaki) ostane soba. Vrne obljubo, ki se razreši, ko je okolje nastavljeno.
  function nastaviOkolje(vrsta) {
    const uporabi = (tex, jakost) => {
      if (unicen) return;
      const luci = scene.environment !== null;
      aktivnoOkolje = tex;
      scene.environmentIntensity = jakost;
      if (luci) scene.environment = tex;
      narisi();
    };
    if (vrsta !== "studio") return Promise.resolve(uporabi(okolje, jakostSobe));
    if (!studio) {
      studio = import("/vendor/three/examples/jsm/loaders/HDRLoader.js")
        .then(({ HDRLoader }) => new HDRLoader().setDataType(THREE.HalfFloatType).loadAsync(STUDIO_HDR))
        .then((hdr) => {
          hdr.mapping = THREE.EquirectangularReflectionMapping;
          const rt = unicen ? null : pmrem.fromEquirectangular(hdr);
          hdr.dispose();
          return (studio = { tex: rt?.texture ?? null, rt, jakost: opts.okoljeStudio ?? 0.7 });
        })
        .catch((err) => {
          console.warn("studijsko okolje:", err);
          return (studio = { tex: okolje, jakost: jakostSobe });
        });
    }
    return Promise.resolve(studio).then((s) => {
      if (s.tex) uporabi(s.tex, s.jakost);
    });
  }

  const camera = new THREE.PerspectiveCamera(opts.fov ?? 35, 1, 0.01, 200);
  camera.position.set(0, 0, 3.6);
  const controls = new OrbitControls(camera, canvas);
  // Preizkusi (scripts/atlas/posnetki-organa.cjs MERE=1: merilne črte čez prerez): kamera in scena, samo s ?preizkus=1
  if (typeof location !== "undefined" && /[?&]preizkus=1(&|$)/.test(location.search)) globalThis.__scena = { camera, scene, canvas, renderer };
  controls.enableDamping = gib;
  controls.dampingFactor = 0.09;
  controls.rotateSpeed = 0.85;
  controls.zoomSpeed = 1.1;
  controls.panSpeed = 0.9;
  controls.screenSpacePanning = true;
  controls.zoomToCursor = true;
  controls.touches = { ONE: THREE.TOUCH.ROTATE, TWO: THREE.TOUCH.DOLLY_PAN };

  let dirty = true;
  const narisi = () => (dirty = true);
  // Prevajanje senčilnikov pred prvim izrisom novega modela (prenosnik z Windows, j 25. 11.: »počasno je nalaganje
  // modelov«). Organ ima do ~27 programov (vsako tkivo svoj); prvi izris jih je prevajal enega za drugim in ves ta čas
  // držal stran. compileAsync jih pošlje gonilniku hkrati (KHR_parallel_shader_compile: vzporedno na več jedrih, stran
  // med tem teče), izris počaka, da so nared. Videz je enak, samo vrstni red dela je drug. Brez razširitve (ali ob
  // napaki) three počaka na programe po vrsti kot prej. Vrne obljubo, ko lahko rišemo.
  let pripravljam = 0;
  function pripravi() {
    if (unicen || typeof renderer.compileAsync !== "function") return Promise.resolve();
    pripravljam++;
    const konec = () => {
      pripravljam = Math.max(0, pripravljam - 1);
      narisi();
    };
    // Varovalka: če gonilnik nikoli ne javi konca, po 20 s rišemo vseeno (kot prej, prvi izris počaka na prevajanje).
    // Z okluzijo (GTAO) riše composer v svoj cilj (brez preslikave tonov): programi morajo biti za isti cilj.
    const prejCilj = renderer.getRenderTarget();
    renderer.setRenderTarget(aoVkljucen && composer ? composer.readBuffer : null);
    // three prevede tudi skrite dele (pokrovi reza, skrite plasti); ti se prevedejo šele, ko se pokažejo (kot prej),
    // zato jim material za čas klica odvzamemo: tako je dela točno toliko kot pri prvem izrisu, le hkrati.
    const vidni = new Set();
    scene.traverseVisible((o) => vidni.add(o));
    const skriti = [];
    scene.traverse((o) => {
      if (!o.material) return;
      const m = Array.isArray(o.material) ? o.material.some((x) => x.visible) : o.material.visible;
      if (!vidni.has(o) || !m) skriti.push([o, o.material]);
    });
    let p;
    try {
      for (const [o] of skriti) o.material = null;
      p = renderer.compileAsync(scene, camera).catch((err) => console.warn("3D senčilniki:", err));
    } catch (err) {
      // compile() teče takoj (pred obljubo): napaka (npr. onBeforeCompile) ne sme za vedno ustaviti risanja
      console.warn("3D senčilniki:", err);
      p = Promise.resolve();
    } finally {
      for (const [o, m] of skriti) o.material = m;
      renderer.setRenderTarget(prejCilj);
    }
    return Promise.race([p, new Promise((r) => setTimeout(r, 20000))]).then(konec);
  }
  controls.addEventListener("change", narisi);

  // Prosto vrtenje (opts.prostoVrtenje, j 4. 11.: »okoli točke, ne osi«): model se obrača okoli središča v vse smeri
  // kot krogla v roki (brez zaklenjene navpične osi in brez ustavljanja na polu). Kamera kroži okoli controls.target,
  // njen »gor« se vrti z njo; OrbitControls ostane za povečavo in premik (dva prsta, desna tipka).
  // Način izbere uporabnik z gumbom (nacinVrtenja, shranjen na napravi za vse modele); brez izbire velja opts.
  // »hoja«: prvoosebni pogled (vlečenje gleda okoli, premik s tipkami W A S D / puščicami, gumbi Naprej/Nazaj, kolešček
  // in dva prsta), kamera gre lahko tudi v notranjost. OrbitControls je takrat izklopljen; cilj ostane pred kamero.
  let nacin = shranjenNacin() || (opts.prostoVrtenje === true ? "prosto" : "pokoncno");
  let prosto = nacin === "prosto";
  const vztr = { x: 0, y: 0 }; // hitrost po spustu (rad/s), pojema
  function zavrti(kotX, kotY) {
    zavrtiOkoli(THREE, camera.position, camera.up, controls.target, kotX, kotY);
    camera.lookAt(controls.target);
    narisi();
  }
  const prsti = new Map(); // prsti / leva tipka na platnu (id → zadnji položaj)
  // En prst pri prostem vrtenju: OrbitControls brez stanja (ne ROTATE): pri enableRotate = false bi po dvigu enega od
  // dveh prstov ostal v stanju povečave in ob vsakem premiku preostalega prsta vrgel napako (_handleTouchMoveDolly).
  const enPrst = controls.touches.ONE;
  const uporabiNacin = () => {
    controls.enabled = nacin !== "hoja";
    controls.enableRotate = nacin === "pokoncno";
    controls.touches.ONE = nacin === "pokoncno" ? enPrst : null;
  };
  uporabiNacin();
  {
    let zadnjiCas = 0;
    let pot = 0; // pot od pritiska (px): tap (< 7 px, kot naTap) ne zavrti naprej
    canvas.addEventListener("pointerdown", (e) => {
      if (nacin === "pokoncno" || (e.pointerType === "mouse" && e.button !== 0)) return;
      prsti.set(e.pointerId, { x: e.clientX, y: e.clientY });
      // OrbitControls je v hoji izklopljen in ne zajame kazalca: brez zajema bi spust zunaj platna ostal neopažen
      try {
        canvas.setPointerCapture(e.pointerId);
      } catch {}
      vztr.x = vztr.y = 0;
      pot = 0;
      zadnjiCas = performance.now();
    });
    canvas.addEventListener("pointermove", (e) => {
      const p = prsti.get(e.pointerId);
      if (!p) return;
      if (e.pointerType === "mouse" && e.buttons === 0) return void prsti.delete(e.pointerId); // spust smo zgrešili
      const dx = e.clientX - p.x;
      const dy = e.clientY - p.y;
      const razmik = () => { const [a, b] = [...prsti.values()]; return Math.hypot(a.x - b.x, a.y - b.y); };
      const prej = nacin === "hoja" && prsti.size === 2 ? razmik() : 0;
      // Položaj se osveži tudi med povečavo z dvema prstoma in med preletom: ko ostane en prst, ni skoka.
      p.x = e.clientX;
      p.y = e.clientY;
      if (let_) return;
      if (nacin === "hoja") {
        // en prst gleda okoli (prijem: pogled sledi prstu), razpiranje dveh prstov premika naprej
        if (prsti.size === 2) premakni(((razmik() - prej) * 4 * hitrostHoje()) / Math.max(1, canvas.clientHeight), 0, 0);
        else if (prsti.size === 1) {
          const k = (camera.fov * Math.PI) / 180 / Math.max(1, canvas.clientHeight);
          zavrtiPogled(dx * k, dy * k);
        }
        return;
      }
      if (prsti.size !== 1) return; // dva prsta: povečava (OrbitControls)
      pot += Math.hypot(dx, dy);
      const k = (2 * Math.PI * controls.rotateSpeed) / Math.max(1, canvas.clientHeight);
      const kx = dx * k;
      const ky = dy * k;
      zavrti(kx, ky);
      const now = performance.now();
      const dt = Math.max(0.008, (now - zadnjiCas) / 1000);
      zadnjiCas = now;
      vztr.x = kx / dt;
      vztr.y = ky / dt;
    });
    const spusti = (e) => {
      if (!prsti.delete(e.pointerId)) return;
      // Zastarel poteg (prst je obstal pred spustom), tap ali spust enega od dveh prstov ne zavrti naprej.
      if (!gib || prsti.size || pot < 7 || performance.now() - zadnjiCas > 90) vztr.x = vztr.y = 0;
    };
    canvas.addEventListener("pointerup", spusti);
    canvas.addEventListener("pointercancel", spusti);
  }
  // ---- hoja ----
  let vhodHoje = null; // pogled ob vstopu v hojo (cilj, razdalja), da se ob izhodu vrnemo ven
  const OS_Y = new THREE.Vector3(0, 1, 0);
  const _hSmer = new THREE.Vector3();
  const _hDesno = new THREE.Vector3();
  const _hNova = new THREE.Vector3();
  const tipke = new Set(); // držane tipke za hojo
  let gumbHoje = 0; // gumb Naprej (1) / Nazaj (−1) na odru
  const hitrostHoje = () => fitRazdalja(1) * 0.35; // enot na sekundo (prizor ima polmer ~1)
  // Desni vektor kamere (v _hDesno); pri pogledu natanko navpično (križni produkt 0) vzame desno os kamere, ne NaN.
  function desnoOd(smer) {
    _hDesno.crossVectors(smer, OS_Y);
    if (_hDesno.lengthSq() < 1e-8) _hDesno.set(1, 0, 0).applyQuaternion(camera.quaternion);
    _hDesno.normalize();
  }
  function zavrtiPogled(yaw, pitch) {
    const L = Math.max(1e-3, camera.position.distanceTo(controls.target));
    camera.getWorldDirection(_hSmer).applyAxisAngle(OS_Y, yaw);
    desnoOd(_hSmer);
    _hNova.copy(_hSmer).applyAxisAngle(_hDesno, pitch);
    if (Math.abs(_hNova.y) < 0.995 || Math.abs(_hNova.y) < Math.abs(_hSmer.y)) _hSmer.copy(_hNova); // ne čez navpičnico
    camera.up.copy(OS_Y);
    controls.target.copy(camera.position).addScaledVector(_hSmer, L);
    camera.lookAt(controls.target);
    narisi();
  }
  function premakni(naprej, vstran, gor) {
    camera.getWorldDirection(_hSmer);
    desnoOd(_hSmer);
    _hNova.set(0, 0, 0).addScaledVector(_hSmer, naprej).addScaledVector(_hDesno, vstran).addScaledVector(OS_Y, gor);
    camera.position.add(_hNova);
    controls.target.add(_hNova);
    narisi();
  }
  const ima = (...k) => k.some((x) => tipke.has(x));
  function korakHoje(dt) {
    if (nacin !== "hoja" || let_) return false;
    const n = gumbHoje + (ima("w", "arrowup") ? 1 : 0) - (ima("s", "arrowdown") ? 1 : 0);
    const st = (ima("d") ? 1 : 0) - (ima("a") ? 1 : 0);
    const g = (ima("e") ? 1 : 0) - (ima("q") ? 1 : 0);
    const zavoj = (ima("arrowleft") ? 1 : 0) - (ima("arrowright") ? 1 : 0);
    if (!n && !st && !g && !zavoj) return false;
    let_ = null; // premik prekine prelet
    if (zavoj) zavrtiPogled(zavoj * 1.4 * dt, 0);
    const v = hitrostHoje() * dt;
    if (n || st || g) premakni(n * v, st * v, g * v);
    return true;
  }
  // W A S D Q E po legi tipke (e.code), da delujejo tudi v cirilici, arabščini, tajščini …
  const KODE = { KeyW: "w", KeyA: "a", KeyS: "s", KeyD: "d", KeyQ: "q", KeyE: "e" };
  const tipkaHoje = (e) => KODE[e.code] || String(e.key).toLowerCase();
  const HOJA_TIPKE = new Set(["w", "a", "s", "d", "q", "e", "arrowup", "arrowdown", "arrowleft", "arrowright"]);
  canvas.addEventListener("keyup", (e) => tipke.delete(tipkaHoje(e)));
  canvas.addEventListener("blur", () => tipke.clear());
  canvas.addEventListener(
    "wheel",
    (e) => {
      if (nacin !== "hoja") return;
      e.preventDefault();
      // sledilna ploščica pošlje veliko majhnih dogodkov: korak sorazmeren z deltaY (100 px ≈ en zarez koleščka)
      const d = e.deltaMode === 1 ? e.deltaY * 16 : e.deltaMode === 2 ? e.deltaY * 400 : e.deltaY;
      premakni((-Math.max(-100, Math.min(100, d)) / 100) * hitrostHoje() * 0.25, 0, 0);
    },
    { passive: false },
  );

  function korakVztrajnosti(dt) {
    // Vztrajnost teče šele po spustu (med vlečenjem kamero vodi prst).
    if (!prosto || prsti.size || (!vztr.x && !vztr.y)) return false;
    zavrti(vztr.x * dt, vztr.y * dt);
    const f = Math.exp(-dt * 6);
    vztr.x *= f;
    vztr.y *= f;
    if (Math.hypot(vztr.x, vztr.y) < 0.02) vztr.x = vztr.y = 0;
    return true;
  }
  // Ponastavitev: kamera spet pokonci (opts pokonci pri poleti).
  const pokonciUp = new THREE.Vector3(0, 1, 0);

  // Učinki samo pri visoki kakovosti (zaostrovanje okluzije v pregibih), naložijo se po potrebi. Vrstni red:
  // 1) neprosojni predmeti v ciljno sliko, 2) GTAO iz njihove globine in normal, 3) okluzija se zmnoži v isto sliko,
  // 4) prosojni, aditivni, črte, točke in napisi (sprite) se narišejo šele po okluziji (globina iz koraka 1 ostane),
  // zato jih GTAO ne potemni in ne mečejo lažnih senc, 5) preslikava tonov in sRGB (OutputPass) na nepremultiplicirani
  // barvi. Prozorno ozadje (alfa 0) ostane prozorno: oder pod platnom pokaže pravo barvo.
  let composer = null;
  let gtao = null;
  let aoVkljucen = false;
  const prosojen = (o) => {
    if (o.isSprite || o.isPoints || o.isLine) return true;
    const m = o.material;
    if (!m) return false;
    // Dvostranske ploskve (trakovi beljakovine, opne) nimajo prostornine za okluzijo: rišejo se po GTAO, nepotemnjene.
    const p = (x) => x.transparent || x.blending !== THREE.NormalBlending || x.side === THREE.DoubleSide;
    return Array.isArray(m) ? m.some(p) : p(m);
  };
  const prosojni = [];
  const neprosojni = [];
  function razvrsti() {
    prosojni.length = 0;
    neprosojni.length = 0;
    scene.traverseVisible((o) => {
      if (o.isMesh || o.isSprite || o.isPoints || o.isLine) (prosojen(o) ? prosojni : neprosojni).push(o);
    });
  }
  const vidni = (seznam, v) => {
    for (const o of seznam) o.visible = v;
  };
  async function pripraviAO(polmer = 0.25, { moc = 0.85 } = {}) {
    if (!visoka || composer) return;
    try {
      const [{ EffectComposer }, { RenderPass }, { GTAOPass }, { OutputPass }, { Pass, FullScreenQuad }, { OutputShader }] = await Promise.all([
        import("/vendor/three/examples/jsm/postprocessing/EffectComposer.js"),
        import("/vendor/three/examples/jsm/postprocessing/RenderPass.js"),
        import("/vendor/three/examples/jsm/postprocessing/GTAOPass.js"),
        import("/vendor/three/examples/jsm/postprocessing/OutputPass.js"),
        import("/vendor/three/examples/jsm/postprocessing/Pass.js"),
        import("/vendor/three/examples/jsm/shaders/OutputShader.js"),
      ]);
      if (unicen) return;
      class NeprosojniPass extends RenderPass {
        render(r, writeBuffer, readBuffer, dt, mask) {
          razvrsti();
          vidni(prosojni, false);
          r.setClearColor(0x000000, 0);
          super.render(r, writeBuffer, readBuffer, dt, mask);
          vidni(prosojni, true);
        }
      }
      class OkluzijaPass extends GTAOPass {
        render(r, writeBuffer, readBuffer) {
          vidni(prosojni, false);
          super.render(r, writeBuffer, readBuffer);
          vidni(prosojni, true);
        }
      }
      class ProsojniPass extends Pass {
        constructor() {
          super();
          this.needsSwap = false;
          this.kvad = new FullScreenQuad(gtao.blendMaterial);
        }
        render(r, _writeBuffer, readBuffer) {
          const ac = r.autoClear;
          r.autoClear = false;
          r.setRenderTarget(readBuffer);
          gtao.blendMaterial.uniforms.intensity.value = gtao.blendIntensity;
          gtao.blendMaterial.uniforms.tDiffuse.value = gtao.pdRenderTarget.texture;
          this.kvad.render(r);
          if (prosojni.length) {
            vidni(neprosojni, false);
            r.render(scene, camera);
            vidni(neprosojni, true);
          }
          r.autoClear = ac;
        }
        dispose() {
          this.kvad.dispose();
        }
      }
      const rt = new THREE.WebGLRenderTarget(1, 1, { type: THREE.HalfFloatType, samples: vzorciMSAA() });
      composer = new EffectComposer(renderer, rt);
      composer.addPass(new NeprosojniPass(scene, camera));
      gtao = new OkluzijaPass(scene, camera, 1, 1);
      gtao.output = GTAOPass.OUTPUT.Off;
      gtao.needsSwap = false;
      gtao.updateGtaoMaterial({ radius: polmer, distanceExponent: 1.4, thickness: 1.2, scale: 1, samples: 12 });
      gtao.updatePdMaterial({ lumaPhi: 10, depthPhi: 2, normalPhi: 3, radius: 6, rings: 2, samples: 12 });
      gtao.blendIntensity = moc;
      composer.addPass(gtao);
      composer.addPass(new ProsojniPass());
      const izhod = new OutputPass();
      // Preslikava tonov na nepremultiplicirani barvi (robovi in prosojni predmeti nad prozornim ozadjem), nato spet premultiplicirano.
      const vir = "gl_FragColor = texture2D( tDiffuse, vUv );";
      if (OutputShader.fragmentShader.includes(vir)) {
        izhod.material.fragmentShader = OutputShader.fragmentShader
          .replace(vir, `${vir}\n float evkA = clamp( gl_FragColor.a, 0.0, 1.0 );\n gl_FragColor.rgb /= max( evkA, 1e-3 );`)
          .replace(/\}\s*$/, " gl_FragColor = vec4( gl_FragColor.rgb * evkA, evkA );\n}");
      }
      composer.addPass(izhod);
      velikost(true);
      aoVkljucen = true;
      narisi();
      // Z okluzijo riše composer v svoj cilj (drugi programi): prevedemo jih hkrati, ne enega za drugim ob izrisu.
      pripravi();
    } catch (err) {
      console.warn("3D: okluzija ni na voljo", err);
      composer = null;
    }
  }
  const nastaviAO = (on) => {
    const prej = aoVkljucen;
    aoVkljucen = !!(on && composer);
    if (prej !== aoVkljucen) narisi();
  };

  let w = 0;
  let h = 1;
  let zamikZg = 0;
  const vzorciMSAA = (g = gostota) => vzorciZaTocke(w * h * g * g, dotik);
  // prisilno: nov composer ali ločljivost; sicer brez dela, če se velikost odra ni spremenila (posodobiVelikost ob izbiri)
  function velikost(prisilno = false) {
    const r = el.getBoundingClientRect();
    const nw = Math.max(1, Math.round(r.width));
    const nh = Math.max(1, Math.round(r.height));
    if (nw === w && nh === h && prisilno !== true) return;
    w = nw;
    h = nh;
    gostota = locljivostPlatna(locljivost, w, h, kakovost, dotik);
    nastaviGostoto(gostota);
    camera.aspect = w / h;
    // zamik slike navzdol (px): na telefonu lebdijo gumbi in stikala organa levo zgoraj čez oder; model narišemo nižje in
    // malo manjšega (zgornji del navidezno višje slike), da jih ne prekrije (ocena srca n7). Žarki izbire to upoštevajo.
    if (zamikZg > 0 && h > 200) camera.setViewOffset(w, h + 2 * zamikZg, 0, 0, w, h);
    else camera.clearViewOffset();
    camera.updateProjectionMatrix();
    narisi();
  }
  // Velikost platna pri gostoti g: `gostota` med premikanjem ali višja za mirno sliko (`ostra`). Sprememba platno
  // počisti, zato mora izris slediti v istem klicu rAF (zanka).
  let ostra = false;
  function nastaviGostoto(g) {
    ostra = g !== gostota;
    renderer.setPixelRatio(g);
    renderer.setSize(w, h, false);
    if (composer) {
      // Veliko platno: brez MSAA (štirikrat manj pomnilnika); vzorci se uporabijo ob ponovni pripravi ciljev v setSize.
      const n = vzorciMSAA(g);
      if (composer.renderTarget1.samples !== n) {
        composer.renderTarget1.samples = composer.renderTarget2.samples = n;
        composer.renderTarget1.dispose();
        composer.renderTarget2.dispose();
      }
      composer.setPixelRatio(g);
      composer.setSize(w, h);
    }
  }
  const ro = new ResizeObserver(() => velikost());
  ro.observe(el);
  velikost();

  // Prelet kamere: cilj in položaj se mehko premakneta (ease in-out); pri manj gibanja takoj.
  let let_ = null;
  // Razdalja, pri kateri krogla s polmerom `polmer` cela pade v ožji od obeh zornih kotov (pokončen telefon: vodoravni).
  const fitRazdalja = (polmer) => {
    const navp = THREE.MathUtils.degToRad(camera.fov / 2);
    const vodo = Math.atan(Math.tan(navp) * camera.aspect);
    return (polmer / Math.sin(Math.min(navp, vodo))) * 1.08;
  };
  function poleti(sredisce, polmer, { smer = null, trajanje = 0.85, razdalja = null, pokonci = false } = {}) {
    const cilj = new THREE.Vector3().copy(sredisce);
    vztr.x = vztr.y = 0;
    const odUp = camera.up.clone();
    const s = (smer ? new THREE.Vector3().copy(smer) : camera.position.clone().sub(controls.target)).normalize();
    const doUp = pokonci ? pokonciUp.clone() : odUp.clone();
    // Prosto vrtenje: »gor« se zavrti skupaj s smerjo pogleda (togo, kot pri vlečenju), da pri preletu k delu ne obvisi
    // vzporedno s pogledom (kader bi se prevrnil, vodoravni poteg bi kader le kotalil).
    if (prosto && !pokonci) doUp.applyQuaternion(new THREE.Quaternion().setFromUnitVectors(camera.position.clone().sub(controls.target).normalize(), s)).normalize();
    const d = razdalja ?? fitRazdalja(polmer);
    if (nacin === "hoja") vhodHoje = { cilj: cilj.clone(), d }; // prelet ali Ponastavi med hojo: izhod se vrne sem
    const poz = cilj.clone().addScaledVector(s, d);
    if (!gib || trajanje <= 0) {
      controls.target.copy(cilj);
      camera.position.copy(poz);
      camera.up.copy(doUp);
      let_ = null;
      controls.update();
      narisi();
      return;
    }
    let_ = { t: 0, trajanje, odC: controls.target.clone(), doC: cilj, odP: camera.position.clone(), doP: poz, doUp, q: null };
    if (!odUp.equals(doUp)) {
      // Pokončenje: usmerjenost kamere (smer pogleda in »gor« skupaj) po najkrajši poti (slerp). Linearni »gor« bi se pri
      // kameri na glavo (in pogledu z nasprotne strani) v sredini sesul v nič in kader bi se v enem koraku prevrnil.
      const m = new THREE.Matrix4();
      const odQ = new THREE.Quaternion().setFromRotationMatrix(m.lookAt(camera.position, controls.target, odUp));
      const doQ = new THREE.Quaternion().setFromRotationMatrix(m.lookAt(poz, cilj, doUp));
      let_.q = { odQ, doQ };
    }
    narisi();
  }
  function korakLeta(dt) {
    if (!let_) return false;
    let_.t = Math.min(1, let_.t + dt / let_.trajanje);
    const x = let_.t;
    const e = x < 0.5 ? 4 * x * x * x : 1 - (-2 * x + 2) ** 3 / 2;
    controls.target.lerpVectors(let_.odC, let_.doC, e);
    // Položaj: po krogli okoli cilja, da kamera ne zareže skozi telo.
    const a = let_.odP.clone().sub(let_.odC);
    const b = let_.doP.clone().sub(let_.doC);
    const la = a.length();
    const lb = b.length();
    let smer;
    if (let_.q) {
      const q = new THREE.Quaternion().slerpQuaternions(let_.q.odQ, let_.q.doQ, e);
      smer = new THREE.Vector3(0, 0, 1).applyQuaternion(q);
      if (let_.t >= 1) camera.up.copy(let_.doUp);
      else camera.up.set(0, 1, 0).applyQuaternion(q);
    } else smer = a.normalize().lerp(b.normalize(), e).normalize();
    camera.position.copy(controls.target).addScaledVector(smer, la + (lb - la) * e);
    if (let_.t >= 1) let_ = null;
    return true;
  }
  // Preklop načina: v pokončnem se kamera gladko postavi pokonci (OrbitControls kroži okoli navpične osi).
  function nacinVrtenja(nov) {
    if (nov === undefined) return nacin;
    if (!NACINI.includes(nov)) return nacin;
    try {
      localStorage.setItem(KLJUC_NACINA, nov);
    } catch {}
    if (nov === nacin) return nov;
    const izHoje = nacin === "hoja";
    nacin = nov;
    prosto = nov === "prosto";
    vztr.x = vztr.y = 0;
    prsti.clear();
    tipke.clear();
    gumbHoje = 0;
    uporabiNacin();
    if (nacin === "hoja") {
      vhodHoje = { cilj: controls.target.clone(), d: camera.position.distanceTo(controls.target) };
      // Vstop v hojo: »gor« vodoravno, pogled ne natanko navpično (sicer bi bil desni vektor nedoločen).
      camera.getWorldDirection(_hSmer);
      _hSmer.y = Math.max(-0.99, Math.min(0.99, _hSmer.y));
      _hSmer.normalize();
      const L = Math.max(1e-3, camera.position.distanceTo(controls.target));
      camera.up.copy(OS_Y);
      controls.target.copy(camera.position).addScaledVector(_hSmer, L);
      camera.lookAt(controls.target);
    }
    if (izHoje && vhodHoje) {
      // Iz hoje nazaj k pogledu od zunaj: isti cilj in razdalja kot ob vstopu, smer od tam, kjer si zdaj.
      const smer = camera.position.clone().sub(vhodHoje.cilj);
      if (smer.lengthSq() < 1e-6) camera.getWorldDirection(smer).negate();
      poleti(vhodHoje.cilj, 1, { smer, razdalja: vhodHoje.d, pokonci: !prosto, trajanje: 0.6 });
      vhodHoje = null;
    } else if (!prosto) poleti(controls.target, 1, { razdalja: camera.position.distanceTo(controls.target), pokonci: true, trajanje: 0.5 });
    narisi();
    return nov;
  }
  const obrni = (az, pol) => {
    if (prosto) {
      let_ = null; // tipka prekine prelet (kot dotik), sicer bi prelet premikal kamero, puščica pa njen »gor«
      return zavrti(az, pol);
    }
    controls.rotateLeft(az);
    controls.rotateUp(pol);
    controls.update();
    narisi();
  };
  const priblizaj = (k) => {
    if (nacin === "hoja") return premakni((k > 1 ? 1 : -1) * hitrostHoje() * 0.6, 0, 0); // gumba +/− stopita naprej/nazaj
    // OrbitControls: dollyOut(k) kamero približa (polmer / k), dollyIn(k) oddalji (polmer · k); k > 1 je »+«.
    if (k > 1) controls.dollyOut(k);
    else controls.dollyIn(1 / k);
    controls.update();
    narisi();
  };
  // Tipkovnica na platnu: puščice vrtijo, + in − približata, Home ponastavi pogled (opts.ponastavi).
  canvas.addEventListener("keydown", (e) => {
    const k = e.key;
    if (nacin === "hoja" && HOJA_TIPKE.has(tipkaHoje(e)) && !e.ctrlKey && !e.metaKey && !e.altKey) {
      tipke.add(tipkaHoje(e));
      e.preventDefault();
      return;
    }
    const s = Math.PI / 18;
    if (k === "ArrowLeft") obrni(s, 0);
    else if (k === "ArrowRight") obrni(-s, 0);
    else if (k === "ArrowUp") obrni(0, s);
    else if (k === "ArrowDown") obrni(0, -s);
    else if (k === "+" || k === "=") priblizaj(1.2);
    else if (k === "-" || k === "_") priblizaj(1 / 1.2);
    else if (k === "Home" && opts.ponastavi) opts.ponastavi();
    else return;
    e.preventDefault();
  });

  // Tap (kratek dotik brez vlečenja) za izbiro; vlečenje vrti.
  const tapi = new Set();
  let dol = null;
  canvas.addEventListener("pointerdown", (e) => {
    dol = { x: e.clientX, y: e.clientY, t: performance.now(), id: e.pointerId, vec: false };
    let_ = null; // dotik prekine prelet
  });
  canvas.addEventListener("pointermove", (e) => {
    if (dol && e.pointerId !== dol.id) dol.vec = true; // drugi prst: povečava, ne tap
  });
  canvas.addEventListener("pointerup", (e) => {
    if (!dol || e.pointerId !== dol.id) return;
    const d = Math.hypot(e.clientX - dol.x, e.clientY - dol.y);
    const ok = !dol.vec && d < 7 && performance.now() - dol.t < 600;
    dol = null;
    if (!ok) return;
    const r = canvas.getBoundingClientRect();
    const ndc = new THREE.Vector2(((e.clientX - r.left) / r.width) * 2 - 1, -((e.clientY - r.top) / r.height) * 2 + 1);
    for (const f of tapi) f(ndc, e);
  });
  const naTap = (f) => (tapi.add(f), () => tapi.delete(f));

  const raycaster = new THREE.Raycaster();
  raycaster.camera = camera; // zakritje točk (raycaster.set brez kamere): Sprite.raycast potrebuje kamero
  // Točke (oblak elektronov, pike orbital) zadene samo tap blizu točke: privzeti prag 1 je pri modelu s polmerom 1 cel model.
  raycaster.params.Points.threshold = 0.02;
  const vidnaVeja = (o) => {
    for (let x = o; x; x = x.parent) if (!x.visible) return false;
    return true;
  };
  function zadetki(ndc, objekti, filter = null) {
    raycaster.setFromCamera(ndc, camera);
    // Najbližji zadetek prvi (mreže lahko imajo svoj raycast, ki doda zadetke v poljubnem vrstnem redu).
    // Raycaster three.js zadene tudi skrite mreže (visible = false), npr. skrit pokrov izreza celične membrane, ki bi
    // prestregel vsak dotik (j, 4. 11.). Takih ne štejemo; nevidni ročaji (vidna mreža, material visible: false) ostanejo.
    const vsi = raycaster.intersectObjects(objekti, true).filter((h) => vidnaVeja(h.object)).sort((a, b) => a.distance - b.distance);
    return filter ? vsi.filter(filter) : vsi;
  }

  // Barvne točke: gumbi v plasti nad platnom; ostanejo pripete na točko v prostoru.
  let tocke = [];
  let zakrivala = () => [];
  let tockaOb = null;
  let stevecZakritja = 0;
  function nastaviTocke(seznam, { ob = null, zakriva = null } = {}) {
    tockeEl.replaceChildren();
    tockaOb = ob;
    if (zakriva) zakrivala = zakriva;
    tocke = seznam.map((t) => {
      const b = document.createElement("button");
      b.type = "button";
      b.className = "k3-tocka";
      b.style.setProperty("--barva", t.barva || "#6E9BFF");
      b.setAttribute("aria-label", t.ime || t.id);
      b.title = t.ime || "";
      b.tabIndex = -1; // s tipkovnico gre izbira prek seznama delov
      b.addEventListener("click", (e) => {
        e.stopPropagation();
        tockaOb?.(t.id);
      });
      tockeEl.append(b);
      return { ...t, el: b, zakrita: false, v: new THREE.Vector3() };
    });
    stevecZakritja = 0;
    narisi();
  }
  const izbranaTocka = (id) => {
    for (const t of tocke) t.el.classList.toggle("on", t.id === id);
  };
  const _p = new THREE.Vector3();
  const _smer = new THREE.Vector3();
  function postaviTocke() {
    if (!tocke.length && !oznaka) return;
    const preveri = ++stevecZakritja % 6 === 0;
    const ovire = preveri ? zakrivala() : null;
    for (const t of tocke) {
      const svet = typeof t.pos === "function" ? t.pos(t.v) : t.v.copy(t.pos);
      _p.copy(svet).project(camera);
      const zadaj = _p.z > 1 || _p.z < -1;
      const x = (_p.x * 0.5 + 0.5) * w;
      const y = (-_p.y * 0.5 + 0.5) * h;
      if (preveri && ovire?.length && !zadaj) {
        _smer.copy(svet).sub(camera.position);
        const d = _smer.length();
        raycaster.set(camera.position, _smer.normalize());
        raycaster.far = d;
        const hit = raycaster.intersectObjects(ovire, true).find((h) => vidnaVeja(h.object));
        raycaster.far = Infinity;
        t.zakrita = !!hit && hit.distance < d - Math.max(0.02, d * 0.015);
      }
      t.x = x;
      t.y = y;
      t.vidna = !(zadaj || x < -20 || y < -20 || x > w + 20 || y > h + 20);
      t.el.classList.toggle("skrita", !t.vidna);
      t.el.classList.toggle("zakrita", !zadaj && t.zakrita);
    }
    razmakniTocke();
    if (oznaka) {
      const t = tocke.find((x) => x.id === oznaka.id);
      const pos = t ? t.v : oznaka.pos;
      _p.copy(pos).project(camera);
      const x = (_p.x * 0.5 + 0.5) * w;
      const y = (-_p.y * 0.5 + 0.5) * h;
      // Oznaka izbranega dela ostane vidna, tudi ko se točka med vrtenjem skrije za predmet (j, 4. 11.: do dotika).
      const vidna = _p.z <= 1;
      const desno = x < w * 0.6;
      oznaka.el.classList.toggle("levo", !desno);
      // Kartica ostane cela na odru (ozek telefon, gumb »Poglej pod povečavo«).
      const cw = oznaka.el.offsetWidth, ch = oznaka.el.offsetHeight;
      const lx = Math.min(Math.max(8, desno ? x + 16 : x - 16 - cw), Math.max(8, w - cw - 8));
      const ly = Math.min(Math.max(y, ch / 2 + 8), Math.max(ch / 2 + 8, h - ch / 2 - 8));
      oznaka.el.style.transform = `translate(${desno ? lx : lx + cw}px, ${ly}px)`;
      oznaka.el.classList.toggle("skrita", !vidna);
    }
  }
  // Točke, ki se prekrivajo, razmaknemo navpično (od zgoraj navzdol, največ 36 px od prave lege).
  const RAZMIK = 26;
  function razmakniTocke() {
    const vidne = tocke.filter((t) => t.vidna && !t.zakrita).sort((a, b) => a.y - b.y);
    const postavljene = [];
    for (const t of vidne) {
      let y = t.y;
      for (let i = 0; i < 4; i++) {
        const trk = postavljene.find((p) => Math.abs(p.x - t.x) < RAZMIK && Math.abs(p.yy - y) < RAZMIK);
        if (!trk) break;
        y = trk.yy + RAZMIK;
      }
      t.yy = Math.min(y, t.y + 36);
      postavljene.push(t);
    }
    for (const t of tocke) {
      const y = t.vidna && !t.zakrita ? t.yy : t.y;
      t.el.style.transform = `translate(${t.x}px, ${y}px)`;
      t.el.classList.toggle("razmaknjena", y - t.y > 1);
    }
  }
  if (opts.preveriZakritje === false) zakrivala = () => [];

  // Oznaka ob točki (ime in kratek opis), sledi točki ob vrtenju.
  let oznaka = null;
  function pokaziOznako(id, naslov, opis, pos = null) {
    oznaka?.el.remove();
    oznaka = null;
    if (!naslov) return narisi();
    const d = document.createElement("div");
    d.className = "k3-oznaka";
    d.setAttribute("role", "status");
    const b = document.createElement("b");
    b.textContent = naslov;
    d.append(b);
    if (opis) {
      const s = document.createElement("span");
      s.textContent = opis;
      d.append(s);
    }
    plast.append(d);
    oznaka = { id, el: d, pos: pos ? new THREE.Vector3().copy(pos) : new THREE.Vector3() };
    narisi();
    return d; // pregledovalnik doda gumb (»Poglej pod povečavo«)
  }

  // Merilo: črta prave dolžine na globini cilja; merilo.m je prava velikost dolžine `enota` v svetu.
  let merilo = null;
  let meriloEl = null;
  function nastaviMerilo(m, enota = 2) {
    // Model z merilom kot funkcijo ga pošlje vsakih 250 ms: brez spremembe ne rišemo (mirna slika, baterija).
    const enako = !!meriloEl && merilo?.m === m?.m && merilo?.enota === enota;
    merilo = m && m.m > 0 ? { m: m.m, enota } : null;
    if (!merilo) {
      meriloEl?.remove();
      meriloEl = null;
      return;
    }
    if (!meriloEl) {
      meriloEl = document.createElement("div");
      meriloEl.className = "k3-merilo";
      meriloEl.innerHTML = '<span class="k3-merilo-crta"></span><span class="k3-merilo-napis"></span>';
      plast.append(meriloEl);
    }
    if (!enako) narisi();
  }
  function posodobiMerilo() {
    if (!merilo || !meriloEl) return;
    const d = camera.position.distanceTo(controls.target);
    // zamik slike (telefon, setViewOffset): zorni kot zajame navidezno višino h + 2·zamik, na zaslonu je izrez 1 : 1, zato
    // piksli na enoto sledijo navidezni višini (ocena srca n10: merilo na telefonu ≈ 1,3× prekratko)
    const hv = camera.view?.enabled ? camera.view.fullHeight : h;
    const pxNaEnoto = hv / 2 / (Math.tan(THREE.MathUtils.degToRad(camera.fov / 2)) * d);
    const mNaEnoto = merilo.m / merilo.enota;
    const maksPx = Math.min(140, w * 0.3);
    const l = lepaDolzina((maksPx / pxNaEnoto) * mNaEnoto);
    if (!l) return;
    const px = (l.m / mNaEnoto) * pxNaEnoto;
    meriloEl.firstChild.style.width = `${px.toFixed(1)}px`;
    meriloEl.lastChild.textContent = l.oznaka;
  }

  // Zanka: riše samo ob spremembi (baterija), stalno samo med animacijo ali preletom.
  const koraki = new Set();
  let stalno = 0;
  let unicen = false;
  let zadnji = performance.now();
  let raf = 0;
  const casi = [];
  let prejRisal = false;
  let stevec = 0;
  let mirujeOd = 0; // čas zadnjega risanja; 0 = ni bilo še nič narisano ali je mirna slika že opravljena
  const merilec = merilecOkvirja();
  const izrisi = (dt) => (aoVkljucen && composer ? composer.render(dt) : renderer.render(scene, camera));
  // Po MIRNO_MS brez risanja en sam okvir z večjo gostoto (modeli.js gostotaMirne); ne šteje v samodejno kakovost.
  function narisiMirno(dt) {
    // __scena.mejaMirneMs: samo s ?preizkus=1 (SwiftShader je prepočasen za mejo, ki velja na napravah)
    const g = gostotaMirne({ dpr: window.devicePixelRatio, w, h, kakovost, dotik, gostota, casOkvirja: merilec.cas(), mejaMs: globalThis.__scena?.mejaMirneMs });
    if (!g) return;
    nastaviGostoto(g);
    izrisi(dt);
  }
  function zanka(now) {
    raf = requestAnimationFrame(zanka);
    const razmik = now - zadnji;
    const dt = Math.min(0.1, Math.max(0, (now - zadnji) / 1000)); // prvi okvir: čas iz rAF je lahko pred zadnji
    zadnji = now;
    if (++stevec % 60 === 0 && !el.isConnected) return unici();
    if (izgubljen) return; // brez konteksta ni risanja (obnoviKontekst nastavi dirty)
    if (prejRisal) merilec.dodaj(razmik); // tudi po posameznem okvirju (dotik); približek, saj razmik ne zajame vedno vsega dela grafične kartice
    let risi = dirty;
    if (korakLeta(dt)) {
      risi = true;
      if (nacin === "hoja") camera.lookAt(controls.target); // OrbitControls je izklopljen: kamero obrne sam
    }
    if (korakVztrajnosti(dt)) risi = true;
    if (korakHoje(dt)) risi = true;
    if (nacin !== "hoja" && controls.update(dt)) risi = true;
    for (const f of koraki) if (f(dt, now / 1000) !== false) risi = true;
    if (stalno > 0) risi = true;
    if (!risi) {
      prejRisal = false;
      if (mirujeOd && now - mirujeOd >= MIRNO_MS && !pripravljam && !document.hidden) {
        mirujeOd = 0;
        narisiMirno(dt);
      }
      return;
    }
    // Senčilniki novega modela se še prevajajo (pripravi): risanje bi čakalo nanje in ustavilo stran, zato počakamo.
    if (pripravljam > 0) {
      prejRisal = false;
      return;
    }
    dirty = false;
    mirujeOd = now;
    const poOstri = ostra;
    if (ostra) nastaviGostoto(gostota);
    izrisi(dt);
    postaviTocke();
    posodobiMerilo();
    // Samodejna kakovost: ob počasnem risanju najprej brez okluzije, nato nižja ločljivost.
    if (prejRisal) {
      casi.push(dt);
      if (casi.length >= 40) {
        const avg = casi.reduce((a, b) => a + b, 0) / casi.length;
        casi.length = 0;
        if (avg > 0.026) {
          if (aoVkljucen) {
            aoVkljucen = false;
            composer = null;
          } else if (gostota > 1) {
            locljivost = Math.max(1, gostota - 0.25);
            velikost(true);
          }
        }
      }
    }
    prejRisal = !poOstri; // okvir po ostri sliki vključuje menjavo velikosti platna: ne šteje v čase
  }
  raf = requestAnimationFrame(zanka);

  // Izgubljen kontekst WebGL (iPad po menjavi aplikacije ali ob pomanjkanju pomnilnika): three.js sam pokliče
  // preventDefault, da se kontekst lahko obnovi; brez tega ostane oder črn. Do obnove ne rišemo; če traja, kartica z
  // »Znova naloži«. Ob obnovi three.js znova naloži geometrije in teksture, okolja (PMREM, studijski HDRI) pa so bila
  // izrisana v grafični pomnilnik in jih moramo narediti znova.
  let izgubljen = false;
  let karticaIzgube = null;
  let rokKartice = 0;
  function obIzgubi(e) {
    e.preventDefault();
    if (unicen) return;
    izgubljen = true;
    clearTimeout(rokKartice);
    rokKartice = setTimeout(() => {
      if (!izgubljen || unicen || karticaIzgube) return;
      karticaIzgube = document.createElement("div");
      karticaIzgube.className = "k3-nalaganje napaka k3-izguba";
      karticaIzgube.setAttribute("role", "status");
      const p = document.createElement("p");
      p.textContent = t("a3.contextLost");
      const b = document.createElement("button");
      b.type = "button";
      b.className = "a3-pill a3-mali";
      b.textContent = t("a3.reload");
      b.addEventListener("click", () => location.reload());
      karticaIzgube.append(p, b);
      el.append(karticaIzgube);
    }, 600);
  }
  function obnoviKontekst() {
    if (unicen) return;
    izgubljen = false;
    clearTimeout(rokKartice);
    karticaIzgube?.remove();
    karticaIzgube = null;
    const bilStudio = !!studio?.tex && aktivnoOkolje === studio.tex && studio.tex !== okolje;
    const staro = { pmrem, okoljeRT, studioRT: studio?.rt };
    pmrem = new THREE.PMREMGenerator(renderer); // stari je imel vire v izgubljenem kontekstu
    okoljeRT = pmrem.fromScene(new RoomEnvironment(), 0.04);
    okolje = okoljeRT.texture;
    studio = null;
    aktivnoOkolje = okolje;
    if (scene.environment) scene.environment = okolje;
    if (bilStudio) nastaviOkolje("studio");
    // Stare predmete sprostimo (njihovi viri GPU so z izgubljenim kontekstom že izginili, ostali so poslušalci in
    // zapisi v izrisovalniku); napaka pri tem ne sme ustaviti obnove.
    try {
      sprostiRT(staro.studioRT);
      sprostiRT(staro.okoljeRT);
      staro.pmrem.dispose();
    } catch (err) {
      console.warn("3d: sprostitev po obnovi konteksta:", err);
    }
    casi.length = 0;
    merilec.pobrisi();
    prejRisal = false;
    velikost(true);
    narisi();
  }
  canvas.addEventListener("webglcontextlost", obIzgubi);
  canvas.addEventListener("webglcontextrestored", obnoviKontekst);
  // Med preletom ali animacijo tudi vrstica s točkami teče gladko.
  const naKorak = (f) => (koraki.add(f), () => koraki.delete(f));
  const stalnoRisi = (on) => {
    stalno = Math.max(0, stalno + (on ? 1 : -1));
    narisi();
  };

  function unici() {
    if (unicen) return;
    unicen = true;
    cancelAnimationFrame(raf);
    clearTimeout(rokKartice);
    canvas.removeEventListener("webglcontextlost", obIzgubi);
    canvas.removeEventListener("webglcontextrestored", obnoviKontekst);
    ro.disconnect();
    controls.dispose();
    sprostiRT(okoljeRT);
    sprostiRT(studio?.rt);
    pmrem.dispose();
    composer?.dispose?.();
    renderer.dispose();
    renderer.forceContextLoss?.();
    canvas.remove();
    plast.remove();
    opts.obUnicenju?.();
  }

  return {
    THREE,
    nastaviLuci,
    nastaviOkolje,
    luci: [luc, luc2], // ključna in zadnja luč kompleta (atlas jima prilagodi smer in moč)
    kakovost,
    gibanje: gib,
    renderer,
    scene,
    camera,
    controls,
    canvas,
    plast,
    narisi,
    pripravi,
    poleti,
    nacinVrtenja,
    hodi: (n) => (gumbHoje = Math.sign(n) || 0),
    fitRazdalja,
    zamikZgoraj(px) {
      zamikZg = Math.max(0, px | 0);
      velikost(true);
    },
    obrni,
    priblizaj,
    naTap,
    zadetki,
    raycaster,
    nastaviTocke,
    izbranaTocka,
    pokaziOznako,
    nastaviMerilo,
    pripraviAO,
    nastaviAO,
    naKorak,
    stalnoRisi,
    get aoVkljucen() {
      return aoVkljucen;
    },
    get unicen() {
      return unicen;
    },
    get velikost() {
      return { w, h };
    },
    // prelet kamere (poleti) še teče
    get leti() {
      return !!let_;
    },
    get izgubljen() {
      return izgubljen;
    },
    posodobiVelikost: () => velikost(), // takoj po spremembi postavitve (okno dela ob odru), pred kadriranjem
    unici,
  };
}
