# Fotorealistični laboratorij: prizor »galvanski« (lab-galvanski, public/sim/lab-elektrokemija.js: labGalvanski; model
# lab-model-elektrokemija.js: GalvanBench, KOVINE, SOLI, BREME). Dve čaši z elektrodama, solni most (moker ali suh trak
# papirja, U-cev z agarjem), voltmeter in po izbiri porabnik z ampermetrom. Kovina, oksidna plast, prevleka, barva
# raztopine, vezava, lega gumbov in odčitka pridejo iz motorja (public/sim/foto-galvanski.js), slike so podlaga.
# Mere (mm): čaši 100 mL nizki (ISO 3819, Ø 50 × 70; CASA100), gladina 39 nad notranjim dnom (risba: 4,1 cm nad pultom);
# elektroda 15 × 90 × 1 (risba: trak 1,5 cm × 9 cm), stoji na dnu in je naslonjena na zadnji rob čaše; trak papirja
# 10 × 0,3; U-cev Ø 8 (steno polni agar); multimeter 82 × 158 × 38 kot v prizoru »krog«, na zadnji nogici (45°);
# krokodilska sponka 50 (vodnik Ø 3, polmer krivine ≥ 13), vtič 4 mm; upornik 0,5 W 9,0 × Ø 3,3; LED Ø 5; motorček Ø 24 × 30 (ocena).
import math
import bpy
import mathutils
import numpy as np
import lab_modeli as M
from lab_modeli import MM, CASA100, N_STEKLO, N_VODA, kvader, valj, vrtenina, cev, snov, kovina, svetilo, casa, \
    oznake_vrtenine, napis_na_valju, multimeter, gumb_multimetra, upornik
from lab_prizori import Pogled, studio, okvir_predmetov, telo
from prizor_prevodnost import nosilec, ploscica, prozorne_sence
from prizor_kovine import lomno, mreza

KOV = ["Mg", "Zn", "Fe", "Pb", "Cu", "Ag"]        # ključi KOVINE v modelu
XC = (-112.0, -17.0)                                # osi leve in desne čaše (y = 0)
GLADINA = 39.0                                      # mm nad notranjim dnom
LREF = 50.0                                         # mm: barvaRaztopine(c, 5) v motorju je barva pri 5 cm
EL = dict(w=15.0, l=90.0, d=1.0, y0=-9.0, nagib=25.6)   # spodnji rob na dnu pri y0, nagib nazaj na zadnji rob čaše
VM = (128.0, -34.0)                                 # voltmeter: sredina x, sprednji rob y
AM = (32.0, 200.0)                                  # ampermeter
PL = (-96.0, 262.0)                                 # ploščica porabnika
NAGIB = 45.0                                        # multimeter na zadnji nogici
KOT_S = math.radians(40)                             # naklon stranskih sponk (porabnik) navzgor od roba elektrode
KONCI = {}                                          # vodnik → krajišči kabla [mm]
UPORI = {"R100": 100, "R1k": 1000, "R10k": 10000, "R100k": 100000}



def poti_vodnikov():
    """Vmesne točke kablov [mm] med sponko in vtičem; zlepek C² jih poveže brez kolen. Točke je iz ročne skice poiskalo
    naključno iskanje, ki veča najmanjši polmer krivine (≥ RMIN); preverja jih galvanski()."""
    return {
        "vm-L-crna": [(-78, 70, 152), (-5, 72, 150), (38, 30, 78), (58, -21, 8), (90, -74, 4), (123, -112, 28), (136, -92, 73)],
        "vm-D-crna": [(3, 61, 145), (39, 41, 98), (56, -21, 7), (92, -73, 5), (123, -108, 29), (136, -91, 72)],
        "br-L-crna": [(-171, 74, 106), (-171, 141, 95), (-150, 214, 93), (-132, 244, 74)],
        "vm-L-rdeca": [(-78, 70, 152), (-5, 72, 150), (45, 30, 78), (66, -28, 7), (106, -77, 5), (139, -107, 29), (152, -92, 70)],
        "vm-D-rdeca": [(3, 62, 145), (42, 41, 98), (65, -28, 7), (107, -76, 5), (140, -105, 29), (152, -92, 69)],
        "br-L-rdeca": [(-171, 74, 106), (-171, 141, 95), (-150, 214, 93), (-132, 244, 74)],
        "br-D-rdeca": [(52, 65, 101), (62, 105, 100), (44, 143, 96)],
        "br-D-crna": [(56, 65, 100), (72, 105, 101), (60, 143, 96)],
        "br-am-rdeca": [(-49, 240, 72), (-30, 200, 35), (-16, 176, 46), (-2, 151, 81), (11, 153, 83)],
        "br-am-crna": [(-48, 240, 72), (-25, 200, 35), (-7, 176, 46), (11, 151, 81), (27, 153, 83)],
    }


# ---------------------------------------------------------------- snovi
def povrsina(ime, barva, hrap, madezi=None, kov=1.0, delez=0.5, raze=0.25, merilo=(260, 260, 60)):
    """Kovinska ploskev: obrušena ima fine vzdolžne raze (brusni papir), oksidirana neenakomerno prevleko (madezi = druga barva)."""
    m, nt, out = M._mat(ime)
    p = nt.nodes.new("ShaderNodeBsdfPrincipled")
    M._nastavi(p, **{"Base Color": tuple(barva) + (1,), "Roughness": hrap, "Metallic": kov})
    tc = nt.nodes.new("ShaderNodeTexCoord")
    if madezi:
        mp = nt.nodes.new("ShaderNodeMapping"); mp.inputs["Scale"].default_value = merilo
        no = nt.nodes.new("ShaderNodeTexNoise"); M._nastavi(no, Scale=1.0, Detail=6.0, Roughness=0.65)
        mr = nt.nodes.new("ShaderNodeMapRange"); mr.clamp = True
        M._nastavi(mr, **{"From Min": 0.62 - 0.35 * delez, "From Max": 0.80 - 0.35 * delez, "To Min": 0.0, "To Max": 1.0})
        mx = nt.nodes.new("ShaderNodeMix"); mx.data_type = "RGBA"
        mx.inputs[6].default_value = tuple(barva) + (1,); mx.inputs[7].default_value = tuple(madezi) + (1,)
        nt.links.new(tc.outputs["Object"], mp.inputs["Vector"]); nt.links.new(mp.outputs[0], no.inputs["Vector"])
        nt.links.new(no.outputs[0], mr.inputs["Value"]); nt.links.new(mr.outputs["Result"], mx.inputs[0])
        nt.links.new(mx.outputs[2], p.inputs["Base Color"])
    ms = nt.nodes.new("ShaderNodeMapping"); ms.inputs["Scale"].default_value = (2600, 2600, 45)
    nr = nt.nodes.new("ShaderNodeTexNoise"); M._nastavi(nr, Scale=1.0, Detail=3.0)
    bu = nt.nodes.new("ShaderNodeBump"); bu.inputs["Strength"].default_value = raze; bu.inputs["Distance"].default_value = 0.0001
    nt.links.new(tc.outputs["Object"], ms.inputs["Vector"]); nt.links.new(ms.outputs[0], nr.inputs["Vector"])
    nt.links.new(nr.outputs[0], bu.inputs["Height"]); nt.links.new(bu.outputs[0], p.inputs["Normal"])
    nt.links.new(p.outputs[0], out.inputs["Surface"])
    return m


# Obrušena kovina: odbojnost F0 (Fe, Pb, Cu, Ag po physicallybased.info iz optičnih konstant; Mg ocena, Zn
# modrikasto siv: vrednost iz iste zbirke 0,664/0,824/0,85 je bila na veliki ploskvi videti turkizna).
OBRUSENA = {"Mg": (0.84, 0.85, 0.86), "Zn": (0.68, 0.74, 0.77), "Fe": (0.531, 0.512, 0.496), "Pb": (0.632, 0.626, 0.641), "Cu": (0.955, 0.638, 0.538), "Ag": (0.962, 0.949, 0.922)}
# Oksidirana (neobrušena), ocena po fotografijah šolskih trakov: (barva, madeži, hrapavost, kovinskost, delež madežev).
OKSID = {"Mg": ((0.50, 0.50, 0.49), (0.30, 0.30, 0.29), 0.65, 0.45, 0.5), "Zn": ((0.42, 0.45, 0.47), (0.27, 0.29, 0.31), 0.55, 0.6, 0.5),
         "Fe": ((0.24, 0.215, 0.20), (0.20, 0.085, 0.035), 0.6, 0.5, 0.45), "Pb": ((0.20, 0.205, 0.22), (0.13, 0.135, 0.15), 0.62, 0.5, 0.5),
         "Cu": ((0.50, 0.24, 0.13), (0.24, 0.115, 0.07), 0.45, 0.75, 0.5), "Ag": ((0.62, 0.56, 0.44), (0.36, 0.29, 0.20), 0.38, 0.85, 0.4)}


def odsevna(ime, ior):
    """Samo odboj na gladki ploskvi (Fresnel), drugače prozorno: sloj »odsev« položi odboj stekla čez kovino in most. Samo ploskve,
    obrnjene h kameri, pred elektrodo (y < 10 mm); stena ima dve ploskvi, zato je odboj podvojen (žarki gredo tu naravnost skozi)."""
    m, nt, out = M._mat(ime)
    fr = nt.nodes.new("ShaderNodeFresnel"); fr.inputs["IOR"].default_value = ior
    ge = nt.nodes.new("ShaderNodeNewGeometry"); sx = nt.nodes.new("ShaderNodeSeparateXYZ")
    nt.links.new(ge.outputs["Position"], sx.inputs[0])
    def mat(op, x, y):
        n = nt.nodes.new("ShaderNodeMath"); n.operation = op; n.use_clamp = op == "MULTIPLY"
        for i, v in enumerate((x, y)):
            if isinstance(v, (int, float)):
                n.inputs[i].default_value = v
            else:
                nt.links.new(v, n.inputs[i])
        return n.outputs[0]
    f = mat("MULTIPLY", mat("MULTIPLY", fr.outputs[0], 2.0 if ior > 1.4 else 1.0), mat("MULTIPLY", mat("LESS_THAN", sx.outputs[1], 10 * MM), mat("SUBTRACT", 1.0, ge.outputs["Backfacing"])))
    gl = nt.nodes.new("ShaderNodeBsdfGlossy"); gl.inputs["Roughness"].default_value = 0.0
    tr = nt.nodes.new("ShaderNodeBsdfTransparent"); mx = nt.nodes.new("ShaderNodeMixShader")
    nt.links.new(f, mx.inputs[0]); nt.links.new(tr.outputs[0], mx.inputs[1]); nt.links.new(gl.outputs[0], mx.inputs[2])
    nt.links.new(mx.outputs[0], out.inputs["Surface"])
    return m


# ---------------------------------------------------------------- elektroda, most
def tocka_el(i, x, t, n=0.0):
    """Točka na elektrodi čaše i: x od osi, t od spodnjega roba navzgor, n nad sprednjo ploskvijo [mm, svetovno]."""
    a = math.radians(EL["nagib"])
    return (XC[i] + x, EL["y0"] + t * math.sin(a) - n * math.cos(a), CASA100["dno"] + 0.3 + t * math.cos(a) + n * math.sin(a))


def elektroda(ime, mat, zb, i=0):
    o = kvader(ime, EL["w"], EL["d"], EL["l"], mat, zb, (0, EL["d"] / 2, 0), posnetje=0.25, seg=2)
    for v in o.data.vertices:      # sprednja ploskev v ravnini y = 0, da je naslon na kotu natančen
        v.co.y += EL["d"] / 2 * MM
    o.location = [c * MM for c in tocka_el(i, 0, 0)]
    o.rotation_euler = (-math.radians(EL["nagib"]), 0, 0)
    return o


def trak_papirja(ime, mat, zb):
    """Trak filtrirnega papirja 10 mm: iz leve čaše navzgor ob steni, čez rob, rahlo povešen do roba desne in navzdol."""
    H, R = CASA100["h"], CASA100["d"] / 2
    xl, xd = XC[0], XC[1]
    pot = [(xl + 15.5, 9), (xl + 16, 25), (xl + 17, 45), (xl + 19.5, 62), (xl + 22.5, H + 0.6), (xl + 25.5, H + 2.6), (xl + 30, H + 1.4),
           ((xl + xd) / 2 - 8, H - 3.2), ((xl + xd) / 2 + 8, H - 3.2), (xd - 32, H + 1.0), (xd - 27, H + 2.2), (xd - 23, H + 0.4), (xd - 19.5, 62), (xd - 17, 45), (xd - 16, 25), (xd - 15.5, 9)]
    from prizor_prevodnost import catmull_rom
    p = catmull_rom([(x, 0, z) for x, z in pot], 8)
    vs, fs = [], []
    for k, (x, _, z) in enumerate(p):
        u = min(1.0, max(0.0, (z - 42.0) / 24.0)); u = u * u * (3 - 2 * u)      # nad robom leži prečno, v čaši je zasukan proti kameri
        fi = math.radians(28 + 62 * u) if x < (xl + xd) / 2 else math.pi - math.radians(28 + 62 * u)
        for w in (-5.0, -1.7, 1.7, 5.0):
            vs.append((x + w * math.cos(fi), w * math.sin(fi) + 0.25 * math.sin(k * 0.21), z + 0.12 * math.sin(k * 0.5 + w)))
        if k:
            for j in range(3):
                a = (k - 1) * 4 + j
                fs.append((a, a + 1, a + 5, a + 4))
    o = mreza(ime, vs, fs, mat, zb)
    m = o.modifiers.new("d", "SOLIDIFY"); m.thickness = 0.3 * MM; m.offset = 0
    return o


def ucev(ime, mat, zb, r=4.0):
    """U-cev Ø 8 mm, obrnjena, stoji na dnih obeh čaš; koncema sega 2 mm nad notranje dno."""
    xl, xd, zv, R = XC[0] + 16, XC[1] - 16, 92.0, 17.0
    z0 = CASA100["dno"] + 0.4
    p = [(xl, 0, z0), (xl, 0, z0 + 20), (xl, 0, zv - R)]
    p += [(xl + R - R * math.cos(k * math.pi / 24), 0, zv - R + R * math.sin(k * math.pi / 24)) for k in range(1, 13)]
    p += [(xd - R + R * math.sin(k * math.pi / 24), 0, zv - R + R * math.cos(k * math.pi / 24)) for k in range(0, 13)]
    p += [(xd, 0, z0 + 20), (xd, 0, z0)]
    return cev(ime, p, r, mat, zb, n=32, gladke=False)


# ---------------------------------------------------------------- multimeter na nogici
def nagnjen(ime, zb, x, y_spredaj, znak):
    """Multimeter, nagnjen za NAGIB na zadnji nogici; sprednji spodnji rob (posnetje 7 mm) se dotika pulta pri y_spredaj."""
    a = math.radians(NAGIB)
    e = bpy.data.objects.new(ime + "-nosilec", None)
    M.zbirka("nosilci").objects.link(e)
    yc, zc = -79 + 7, 7.0          # središče posnetja spodnjega roba v krajevnem sistemu
    T = (x, y_spredaj + 7 - (yc * math.cos(a) - zc * math.sin(a)), 7 - (yc * math.sin(a) + zc * math.cos(a)))
    e.matrix_world = mathutils.Matrix.Translation([c * MM for c in T]) @ mathutils.Matrix.Rotation(a, 4, "X")
    pred = set(bpy.data.objects)
    d = multimeter(ime, zb, 0, 0, znak)
    for o in set(bpy.data.objects) - pred:
        o.parent = e
    bpy.context.view_layer.update()
    sv = lambda p: tuple(e.matrix_world @ mathutils.Vector([c * MM for c in p]) / MM)
    # nogica: plošča od tečaja na hrbtni strani do pulta
    H = mathutils.Vector(sv((0, 30, 3))); F = mathutils.Vector((x, H.y + 46, 1.2))
    s_ = F - H
    n = kvader(ime + "-nogica", 56, 3, s_.length, snov("dmm-ohisje", (0.045, 0.05, 0.055)), zb, tuple(F), posnetje=1)
    n.rotation_euler = (math.atan2(H.y - F.y, H.z - F.z) * -1, 0, 0)
    return dict(e=e, sv=sv, lcd=[sv(p) for p in d["lcd"]], vticnice=d["vticnice"], gumb=d["gumb"])


def gumb(ime, zb, d, kot):
    for o in gumb_multimetra(ime, zb, d["gumb"], kot):
        o.parent = d["e"]


def vtic_v(ime, d, vt, barva, zb):
    """Vtič 4 mm, pravokotno v ploskev nagnjenega multimetra; vrne točke izstopa kabla (iz vtiča navzven)."""
    p = d["vticnice"][vt]
    m = snov("kabel-" + barva, {"rdeca": (0.58, 0.02, 0.02), "crna": (0.02, 0.02, 0.022)}[barva], 0.4, zrnatost=0.12, merilo=600)
    valj(ime, 4.5, 32, m, zb, p, os="z", posnetje=1.2, n=24).parent = d["e"]
    return [d["sv"]((p[0], p[1], p[2] + k)) for k in (31, 42)]


def vtic_z(ime, p, barva, zb):
    from prizor_prevodnost import vtic
    q = vtic(ime, p, barva, zb)
    return [q, (q[0], q[1], q[2] + 11)]


# ---------------------------------------------------------------- sponka, kabel
BARVA_PVC = {"rdeca": (0.58, 0.02, 0.02), "crna": (0.022, 0.022, 0.024)}
RMIN = 13.0      # mm: najmanjši dovoljeni polmer krivine silikonskega vodnika Ø 3 mm (večina jih ima 15–19)
KRIVINE = {}     # vodnik → najmanjši polmer krivine [mm]


def sponka(ime, zb, stik, os_x, os_z, reza, barva):
    """Krokodilska sponka 50 mm: žlebasti čeljusti iz pločevine, ki se od konice (3 mm) razširita do vzmeti (8 mm), nazobčana
    robova, vzmet z osjo in PVC-tulec z gubami. stik: točka med čeljustma 4 mm od konice; os_x: od konice proti kablu; os_z: proti
    kameri obrnjena čeljust. Vrne točko izstopa vodnika."""
    x = mathutils.Vector(os_x).normalized()
    e = nosilec(ime, zb, mathutils.Vector(stik) - 4 * x, os_x, os_z)
    jeklo = kovina("nikljano-jeklo", (0.70, 0.69, 0.66), 0.27)
    os_v, fi = 21.0, math.atan(max(0.3, reza) / 2 / 17.0)
    deli = []
    for znak in (-1, 1):
        vs, fs, n = [], [], 9
        xs = [0.45 * k for k in range(58)]                   # 0 … 25,65 mm; zobje s korakom 1,8 mm do 15 mm
        for k, a in enumerate(xs):
            pol = 1.5 + 2.6 * min(1.0, a / 17.0) ** 0.9      # polovična širina
            visina = 1.5 + 2.3 * min(1.0, a / 17.0)
            zob = 0.85 * abs(2 * ((a / 1.8) % 1.0) - 1) if a < 15.3 else 0.85
            konica = min(1.0, 0.55 + a / 1.6)
            for j in range(n):
                u = -1 + 2 * j / (n - 1)
                rob = abs(u) ** 4
                yy = pol * konica * u + math.copysign(rob * (0.85 - zob) * 0.4, u)      # zobje gledajo rahlo navzven, da so vidni s sprednje strani
                zz = visina * (1 - abs(u) ** 2.6) * konica + rob * zob * 0.9
                c, s_ = math.cos(-znak * fi), math.sin(-znak * fi)
                vs.append((os_v + (a - os_v) * c - znak * zz * s_, yy, (a - os_v) * s_ + znak * zz * c))
            if k:
                for j in range(n - 1):
                    q = (k - 1) * n + j
                    fs.append((q, q + 1, q + n + 1, q + n))
        o = mreza(f"{ime}-c{znak}", vs, fs, jeklo, zb)
        m = o.modifiers.new("d", "SOLIDIFY"); m.thickness = 0.45 * MM; m.offset = 0
        deli.append(o)
    deli.append(valj(f"{ime}-os", 1.0, 10.4, kovina("os-sponke", (0.55, 0.55, 0.55), 0.3), zb, (os_v, -5.2, 0), os="y", n=20))
    for k in range(5):
        deli.append(cev(f"{ime}-vzmet{k}", [(os_v + 2.3 * math.cos(t * math.pi / 10), -2.6 + 1.3 * k, 2.3 * math.sin(t * math.pi / 10)) for t in range(21)], 0.45, kovina("vzmet", (0.45, 0.45, 0.46), 0.35), zb, gladke=False))
    # tulec: eliptični prerezi, trije zadnji obročki so gibka zaščita kabla
    pvc = snov(f"pvc-{barva}", BARVA_PVC[barva], 0.42, zrnatost=0.1, merilo=700)
    prof = [(24.5, 4.3, 4.0), (24.3, 5.0, 4.7), (25.2, 5.4, 5.1), (31, 5.5, 5.2), (37, 5.0, 4.8), (42, 3.7, 3.6), (43.5, 3.3, 3.2)]
    for k in range(3):
        a = 44.3 + 2.1 * k; r = 3.2 - 0.3 * k
        prof += [(a, r - 0.45, r - 0.45), (a + 0.7, r - 0.45, r - 0.45), (a + 0.9, r, r), (a + 1.7, r - 0.05, r - 0.05)]
    prof += [(50.6, 2.1, 2.1), (50.6, 0.05, 0.05)]
    vs, fs, n = [], [], 28
    for k, (a, ry, rz) in enumerate(prof):
        vs += [(a, ry * math.cos(2 * math.pi * j / n), rz * math.sin(2 * math.pi * j / n)) for j in range(n)]
        if k:
            fs += [((k - 1) * n + j, (k - 1) * n + (j + 1) % n, k * n + (j + 1) % n, k * n + j) for j in range(n)]
    deli.append(mreza(f"{ime}-tulec", vs, fs, pvc, zb))
    for d in deli:
        d.parent = e
    return e.matrix_world @ mathutils.Vector((50 * MM, 0, 0)) / MM


def zlepek(tocke, t0, t1, n=16):
    """Kubični zlepek C² skozi točke z danima smerema na koncih (upogibna krivulja prožnega kabla, parameter = tetiva)."""
    P = np.array([tuple(p) for p in tocke], float); h_ = np.linalg.norm(np.diff(P, axis=0), axis=1); N = len(P)
    e = lambda v: np.array(tuple(v), float) / np.linalg.norm(np.array(tuple(v), float))
    A, B = np.zeros((N, N)), np.zeros((N, 3))
    A[0, 0] = A[-1, -1] = 1; B[0] = e(t0); B[-1] = e(t1)
    for i in range(1, N - 1):
        a, b = h_[i - 1], h_[i]
        A[i, i - 1:i + 2] = b, 2 * (a + b), a
        B[i] = 3 * (b * (P[i] - P[i - 1]) / a + a * (P[i + 1] - P[i]) / b)
    D = np.linalg.solve(A, B); out = [P[0]]
    for i in range(N - 1):
        for k in range(1, n + 1):
            u = k / n
            out.append((2 * u**3 - 3 * u**2 + 1) * P[i] + (u**3 - 2 * u**2 + u) * h_[i] * D[i] + (3 * u**2 - 2 * u**3) * P[i + 1] + (u**3 - u**2) * h_[i] * D[i + 1])
    return np.array(out)


def polmer_krivine(p):
    """Najmanjši polmer kroga skozi tri zaporedne točke [mm]."""
    a, b, c = p[:-2], p[1:-1], p[2:]
    ab, bc, ca = (np.linalg.norm(q, axis=1) for q in (b - a, c - b, a - c))
    S2 = np.linalg.norm(np.cross(b - a, c - a), axis=1)
    return float((ab * bc * ca / np.maximum(2 * S2, 1e-9)).min())


def kabel(ime, tocke, t0, t1, barva, zb, r=1.5):
    p = zlepek(tocke, t0, t1)
    p[:, 2] = np.maximum(p[:, 2], r + 0.05)
    KRIVINE[ime[4:]] = round(polmer_krivine(p), 1)
    assert KRIVINE[ime[4:]] >= RMIN, f"{ime}: polmer krivine {KRIVINE[ime[4:]]} mm"
    return cev(ime, [tuple(q) for q in p], r, snov("kabel-" + barva, BARVA_PVC[barva], 0.4, zrnatost=0.12, merilo=600), zb, gladke=False)


# ---------------------------------------------------------------- prizor
def galvanski():
    """Okno 400 × 346 (kot risba), ortografska kamera 28° nad vodoravnico, 1,1 enote/mm vodoravno."""
    studio(globina=(-420, 350), kljuc=1.0)
    zb = "stalno"
    C = CASA100
    Rc, dno = C["d"] / 2, C["dno"]
    emajl = snov("tisk-bel", (0.9, 0.9, 0.88), 0.5)
    for i, x in enumerate(XC):
        _, _, tek, _ = casa(f"casa{i}", GLADINA, "casi", (x, 0, 0), mere=C)
        for V in (20, 40, 60, 80):      # približne oznake kot v risbi (19,6 mL na cm višine)
            hh = dno + V * 1000 / (math.pi * (Rc - C["stena"]) ** 2)
            oznake_vrtenine(f"casa{i}-crta{V}", [(hh, Rc, 8.0 if V % 40 == 0 else 5.0)], emajl, "casi", (x, 0, 0), sredina=-math.pi / 2 - 0.95)
            if V % 40 == 0:
                napis_na_valju(f"casa{i}-st{V}", str(V), Rc, hh + 0.4, emajl, velikost=3.0, zb="casi", premik=(x, 0, 0), kot=-math.pi / 2 - 0.95 + 8.0 / Rc)
        napis_na_valju(f"casa{i}-napis", "100 mL", Rc, 54, emajl, velikost=3.8, zb="casi", premik=(x, 0, 0), kot=-math.pi / 2 - 0.35)
        casa(f"lom-casa{i}", GLADINA, "lom-casi" if i else "lom-casa", (x, 0, 0), mere=C)
    # leva čaša posebej (elektroda) in obe (most): »lom-casa« je leva, »lom-casi« desna
    lomno("lom-casa"); lomno("lom-casi")
    telo("deb-telo", tek, LREF, "deb-casa", (XC[0], 0, 0))
    # odboj stekla in gladine leve čaše (sloj »odsev«)
    ods, odv = odsevna("odsevno-steklo", N_STEKLO), odsevna("odsevna-voda", N_VODA)
    casa("ods-casa", GLADINA, "odsev", (XC[0], 0, 0), mere=C)
    for o in M.zbirka("odsev").objects:
        for k, m in enumerate(o.data.materials):
            o.data.materials[k] = odv if m.name == "gladina" else ods

    # ---- elektrode (v levi čaši; desno nariše aplikacija z istim slojem, premaknjenim za razdaljo med čašama)
    for k in KOV:
        elektroda(f"el-{k}", povrsina(f"kov-{k}", OBRUSENA[k], 0.26, raze=0.35), f"el-{k}")
        b, md, hr, kv, dl = OKSID[k]
        elektroda(f"el-{k}-oks", povrsina(f"oks-{k}", b, hr, md, kv, dl, raze=0.15), f"el-{k}-oks")
    # prevleka izločene kovine (barvo da aplikacija): bela hrapava ploskev, malo debelejša
    elektroda("el-bela", snov("prevleka-bela", (0.9, 0.9, 0.9), 0.75, zrnatost=1.0, merilo=1400), "el-bela")
    beli = svetilo("mk-bela", (1, 1, 1), 1.0)
    elektroda("mk-el", beli, "mk-el")
    # potopljeni del elektrode: sevalec le pod gladino
    mp, nt, out = M._mat("mk-potop")
    e_ = nt.nodes.new("ShaderNodeEmission"); g_ = nt.nodes.new("ShaderNodeNewGeometry"); sx = nt.nodes.new("ShaderNodeSeparateXYZ"); lt = nt.nodes.new("ShaderNodeMath")
    lt.operation = "LESS_THAN"; lt.inputs[1].default_value = (dno + GLADINA) * MM
    nt.links.new(g_.outputs["Position"], sx.inputs[0]); nt.links.new(sx.outputs[2], lt.inputs[0]); nt.links.new(lt.outputs[0], e_.inputs["Strength"]); nt.links.new(e_.outputs[0], out.inputs["Surface"])
    elektroda("potop-el", mp, "potop-el")
    # pot svetlobe v raztopini pred elektrodo in mostom: exp(−L/Lref), L = dolžina zadnjega odseka žarka (od meje tekočine do
    # predmeta, z lomom; skozi gladino in skozi steno sta različna); nad gladino 1
    def pot_v_raztopini():
        m, nt, out = M._mat("mk-pot")
        def mat(op, x, y=None):
            n = nt.nodes.new("ShaderNodeMath"); n.operation = op
            for i, v in enumerate((x, y)):
                if v is not None:
                    if isinstance(v, (int, float)):
                        n.inputs[i].default_value = v
                    else:
                        nt.links.new(v, n.inputs[i])
            return n.outputs[0]
        lp = nt.nodes.new("ShaderNodeLightPath"); ge = nt.nodes.new("ShaderNodeNewGeometry"); xyz = nt.nodes.new("ShaderNodeSeparateXYZ")
        nt.links.new(ge.outputs["Position"], xyz.inputs[0])
        pod = mat("LESS_THAN", xyz.outputs[2], (dno + GLADINA) * MM)
        t = mat("EXPONENT", mat("MULTIPLY", mat("MULTIPLY", lp.outputs["Ray Length"], -1.0 / (LREF * MM)), pod))
        e = nt.nodes.new("ShaderNodeEmission"); nt.links.new(t, e.inputs["Strength"]); nt.links.new(e.outputs[0], out.inputs["Surface"])
        return m
    mpot = pot_v_raztopini()
    elektroda("pot-el", mpot, "pot-el")

    # ---- solni most
    moker = snov("papir-moker", (0.70, 0.67, 0.58), 0.25, lak=0.35, zrnatost=0.25, merilo=2200)
    suh = snov("papir-suh", (0.90, 0.89, 0.85), 0.9, zrnatost=0.35, merilo=2200)
    agar = snov("agar-v-steklu", (0.80, 0.81, 0.77), 0.35, lak=1.0, sijaj=0.5)
    trak_papirja("most-papir", moker, "most-papir"); trak_papirja("most-suh", suh, "most-suh"); ucev("most-ucev", agar, "most-ucev")
    trak_papirja("mk-trak", beli, "mk-trak"); ucev("mk-ucev", beli, "mk-ucev")
    # potopljena dela mostu (barva raztopine pred njim)
    trak_papirja("potop-trak", mp, "potop-trak"); ucev("potop-ucev", mp, "potop-ucev")
    trak_papirja("pot-trak", mpot, "pot-trak"); ucev("pot-ucev", mpot, "pot-ucev")

    # ---- merilnika
    vm = nagnjen("vm", zb, *VM, "V"); gumb("vm-gumb2", "vm-2", vm, -35); gumb("vm-gumb20", "vm-20", vm, -60)
    am = nagnjen("am", "am", *AM, "A"); gumb("am-gumb20", "am-20m", am, 75); gumb("am-gumb200", "am-200m", am, 100)
    # ---- porabnik na ploščici
    pl = ploscica("porabnik", *PL)
    zica = kovina("kositer", (0.78, 0.78, 0.76), 0.22)
    vh, iz = pl["vhod"], pl["izhod"]; yu = vh[1]
    for k, ohm in UPORI.items():
        z = "br-" + k
        upornik("up-" + k, ohm, 0.5, z, (PL[0], yu, 17.5), razmik=36)
        for s_, v in ((-1, vh), (1, iz)):
            cev(f"up-{k}-n{s_}", [(PL[0] + s_ * 18, yu, 17.5), (v[0] - s_ * 3, yu, 17.5), (v[0], yu, 16.5), (v[0], yu, 13)], 0.28, zica, z, gladke=False)
    x0 = PL[0]
    for ime, mat in (("led", snov("led-epoks", (0.75, 0.05, 0.03), 0.08, prosojnost=0.85, ior=1.55)), ("led-sveti", svetilo("led-sveti-epoks", (1.0, 0.05, 0.02), 2.5))):
        z = "br-" + ime
        valj(ime + "-podnozje", 4.5, 8, snov("bakelit", (0.03, 0.03, 0.032), 0.35), z, (x0, yu, 12), posnetje=1)
        vrtenina(ime + "-telo", [(0, 20), (2.9, 20), (2.9, 21), (2.5, 21), (2.5, 26.1)] + [(2.5 * math.cos(k * math.pi / 16), 26.1 + 2.5 * math.sin(k * math.pi / 16)) for k in range(1, 9)], mat, 40, z, (x0, yu, 0))
        for s_, v in ((-1, vh), (1, iz)):
            cev(f"{ime}-n{s_}", [(x0 + s_ * 4, yu, 14.5), (v[0] - s_ * 3, yu, 17), (v[0], yu, 16.5), (v[0], yu, 13)], 0.28, zica, z, gladke=False)
    ym, zm = PL[1] - 12, 26.0
    kvader("motor-objemka", 14, 20, 3, snov("bakelit", (0.03, 0.03, 0.032), 0.35), "br-motor", (x0, ym + 13, 12), posnetje=0.6)
    valj("motor", 12, 30, snov("motor-plasc", (0.62, 0.63, 0.64), 0.42, kovina=0.55), "br-motor", (x0, ym, zm), os="y", posnetje=1.5)
    valj("motor-os", 1, 12, zica, "br-motor", (x0, ym - 11, zm), os="y", n=16)
    for s_, v in ((-1, vh), (1, iz)):
        cev(f"motor-z{s_}", [(x0 + s_ * 7, ym + 29, zm + 4), (x0 + s_ * 16, ym + 27, zm - 2), (v[0] - s_ * 5, yu + 5, 18), (v[0], yu, 16.5), (v[0], yu, 13)], 0.7, snov("zica-" + ("r" if s_ < 0 else "c"), (0.5, 0.03, 0.03) if s_ < 0 else (0.03, 0.03, 0.03), 0.4), "br-motor", gladke=True)
    bel = snov("vetrnica", (0.86, 0.87, 0.88), 0.35)
    valj("vetr-pesto", 3, 6, bel, "vetr-stoji", (x0, ym - 13, zm), os="y", posnetje=0.6, n=32)
    for k in range(3):
        a = math.radians(25 + 120 * k)
        b = kvader(f"vetr-{k}", 7, 0.8, 16, bel, "vetr-stoji", (x0 + 2 * math.sin(a), ym - 10, zm + 2 * math.cos(a)), posnetje=0.3)
        b.rotation_euler = (0, a, 0)
    md, nt, out = M._mat("vetr-megla")
    di = nt.nodes.new("ShaderNodeBsdfDiffuse"); di.inputs["Color"].default_value = (0.86, 0.87, 0.88, 1); tr = nt.nodes.new("ShaderNodeBsdfTransparent"); mx = nt.nodes.new("ShaderNodeMixShader")
    mx.inputs[0].default_value = 0.35
    nt.links.new(tr.outputs[0], mx.inputs[1]); nt.links.new(di.outputs[0], mx.inputs[2]); nt.links.new(mx.outputs[0], out.inputs["Surface"])
    valj("vetr-disk", 18, 0.6, md, "vetr-vrti", (x0, ym - 10, zm), os="y"); valj("vetr-pesto2", 3, 6, bel, "vetr-vrti", (x0, ym - 13, zm), os="y", posnetje=0.6, n=32)

    # ---- vodniki
    VOD = {}
    na = math.radians(EL["nagib"])
    os_el, nor = mathutils.Vector((0, math.sin(na), math.cos(na))), mathutils.Vector((0, -math.cos(na), math.sin(na)))
    nv = mathutils.Vector((0, -math.sin(math.radians(NAGIB)), math.cos(math.radians(NAGIB))))      # iz vtičnice nagnjenega merilnika
    gor, V3 = mathutils.Vector((0, 0, 1)), mathutils.Vector
    def zgoraj(ime, i, barva):          # sponka voltmetra na vrhu elektrode
        return sponka(ime + "/s", "vod-" + ime, tocka_el(i, 0, EL["l"] - 4.0, -EL["d"] / 2), os_el, nor, EL["d"], barva)
    def stransko(ime, i, barva):        # sponka porabnika na zunanjem robu elektrode, 40° navzgor
        s_ = 1 if i else -1
        ox = math.cos(KOT_S) * V3((s_, 0, 0)) + math.sin(KOT_S) * os_el
        return sponka(ime + "/s", "vod-" + ime, tocka_el(i, s_ * (EL["w"] / 2 - 4.0), EL["l"] - 15.0, -EL["d"] / 2), ox, nor, EL["d"], barva), ox
    for ime, tk in poti_vodnikov().items():
        barva, zac, kon = ime.split("-")[2], None, None
        if ime.startswith("vm"):
            i = "LD".index(ime[3]); a, ta = zgoraj(ime, i, barva), os_el
            b = vtic_v(f"vod-{ime}-v", vm, "V" if barva == "rdeca" else "COM", barva, "vod-" + ime)[0]; tb = -nv
        elif ime.startswith("br-am"):
            a = vtic_z(f"vod-{ime}-v0", iz, barva, "vod-" + ime)[0]; ta = gor
            b = vtic_v(f"vod-{ime}-v1", am, "mA" if barva == "rdeca" else "COM", barva, "vod-" + ime)[0]; tb = -nv
        elif ime.startswith("br-L"):
            a, ta = stransko(ime, 0, barva)
            b = vtic_z(f"vod-{ime}-v", vh, barva, "vod-" + ime)[0]; tb = -gor
        else:
            a, ta = stransko(ime, 1, barva)
            b = vtic_v(f"vod-{ime}-v", am, "mA" if barva == "rdeca" else "COM", barva, "vod-" + ime)[0]; tb = -nv
        a, b = V3(a), V3(b)
        kabel("vod-" + ime, [a, a + 6 * ta] + [V3(t) for t in tk] + [b - 6 * tb, b], ta, tb, barva, "vod-" + ime); VOD[ime] = barva
        KONCI[ime] = (tuple(a), tuple(b))
    prozorne_sence(["steklo", "meja", "gladina"])
    bpy.context.view_layer.update()

    # ---------------------------------------------------------------- pogled in sloji
    S_ = 1.1
    E = Pogled("galvanski", 400, 346, S_ * math.cos(math.radians(28)), (0, 0, 0), (200, 291), visina=28.0)
    pr = E.projekcija
    osn = ["studio", "pult", "stalno", "casi"]
    lov = ["pult", "stalno"]
    def ok(zbirke, rob):
        a = okvir_predmetov(E, zbirke, rob)
        return a
    ok_e = ok(["mk-el"], 8)
    ok_c = ok(["deb-casa"], 6); ok_o = ok(["odsev"], 4)
    sloji = [dict(ime="galvanski", pogled=E, vidno=osn),
             dict(ime="debelina", pogled=E, vidno=["deb-casa"], vrsta="debelina", izrez=ok_c),
             dict(ime="odsev", pogled=E, vidno=["studio", "odsev"], vrsta="prosojno", izrez=ok_o),
             dict(ime="el-potop", pogled=E, vidno=["lom-casa", "potop-el"], vrsta="debelina", izrez=ok_e, crno=True),
             dict(ime="el-pot", pogled=E, vidno=["lom-casa", "pot-el"], vrsta="debelina", izrez=ok_e)]
    for k in KOV:
        for v in ("", "-oks"):
            sloji.append(dict(ime=f"el-{k}{v}", pogled=E, vidno=["studio", "lom-casa", f"el-{k}{v}"], lovilci=["pult"], vrsta="prosojno", prozornoSteklo=True, maska=["lom-casa", "mk-el"], izrez=ok_e))
    sloji.append(dict(ime="el-bela", pogled=E, vidno=["studio", "lom-casa", "el-bela"], lovilci=["pult"], vrsta="prosojno", prozornoSteklo=True, maska=["lom-casa", "mk-el"], izrez=ok_e))
    for m_, mk in (("papir", "trak"), ("suh", "trak"), ("ucev", "ucev")):
        sloji.append(dict(ime="most-" + m_, pogled=E, vidno=["studio", "lom-casa", "lom-casi", "most-" + m_], lovilci=["pult"], vrsta="prosojno", prozornoSteklo=True, maska=["lom-casa", "lom-casi", "mk-" + mk], izrez=ok(["mk-" + mk], 8)))
    for mk in ("trak", "ucev"):
        sloji.append(dict(ime="potop-" + mk, pogled=E, vidno=["lom-casa", "lom-casi", "potop-" + mk], vrsta="debelina", crno=True, izrez=ok(["mk-" + mk], 8)))
        sloji.append(dict(ime="pot-" + mk, pogled=E, vidno=["lom-casa", "lom-casi", "pot-" + mk], vrsta="debelina", izrez=ok(["mk-" + mk], 8)))
    for ime in ("vm-2", "vm-20"):      # gumb v legi območja (osnova je brez gumba)
        sloji.append(dict(ime=ime, pogled=E, vidno=["studio", ime], lovilci=["stalno"], vrsta="prosojno", izrez=ok([ime], 6)))
    sloji.append(dict(ime="am", pogled=E, vidno=["studio", "am"], lovilci=["pult"], vrsta="prosojno", izrez=ok(["am"], 24)))
    for ime in ("am-20m", "am-200m"):
        sloji.append(dict(ime=ime, pogled=E, vidno=["studio", ime], lovilci=["am"], vrsta="prosojno", izrez=ok([ime], 6)))
    sloji.append(dict(ime="porabnik", pogled=E, vidno=["studio", "porabnik"], lovilci=["pult"], vrsta="prosojno", izrez=ok(["porabnik"], 14)))
    for k in list(UPORI) + ["led", "led-sveti", "motor"]:
        sloji.append(dict(ime="br-" + k, pogled=E, vidno=["studio", "br-" + k], lovilci=[] if k == "led-sveti" else ["porabnik"], vrsta="prosojno", izrez=ok(["br-" + k], 5)))
    for v in ("stoji", "vrti"):
        sloji.append(dict(ime="vetr-" + v, pogled=E, vidno=["studio", "vetr-" + v], lovilci=["pult", "porabnik"], vrsta="prosojno", izrez=ok(["vetr-" + v], 8)))
    for ime in VOD:
        sloji.append(dict(ime="vod-" + ime, pogled=E, vidno=["studio", "vod-" + ime], lovilci=lov + (["am", "porabnik"] if ime.startswith("br") else []), vrsta="prosojno", izrez=ok(["vod-" + ime], 10)))
    vrh = lambda i: pr(tocka_el(i, 0, EL["l"]))
    meta = dict(
        poskus="galvanski",
        sidra={"galvanski": dict(casaL=pr((XC[0], -Rc, 0)), casaD=pr((XC[1], -Rc, 0)), casaVrh=pr((XC[0], 0, C["h"])), gladinaL=pr((XC[0], 0, dno + GLADINA)), dnoL=pr((XC[0], 0, dno)),
                                 elL=vrh(0), elD=vrh(1), elDnoL=pr(tocka_el(0, 0, 0)), elGladinaL=pr(tocka_el(0, 0, GLADINA / math.cos(na))), elLevo=pr(tocka_el(0, -EL["w"] / 2, 0))[0], elDesno=pr(tocka_el(0, EL["w"] / 2, 0))[0],
                                 vmLcd=[pr(p) for p in vm["lcd"]], amLcd=[pr(p) for p in am["lcd"]], vm=pr((VM[0], VM[1], 0)), am=pr((AM[0], AM[1], 0)), amVrh=pr(am["sv"]((0, 79, 38))), vmVrh=pr(vm["sv"]((0, 79, 38))),
                                 porabnik=pr((PL[0], PL[1], 40)), led=pr((x0, yu, 25)), merilo20=[pr((0, 0, 0))[0], pr((20, 0, 0))[0]])},
        merila=dict(galvanski=round(E.s, 4), visinaKamere=dict(galvanski=28)),
        premikD=round(E.s * (XC[1] - XC[0]), 3),
        zasloni=dict(vm=[52, 24], am=[52, 24]),
        casa=dict(premer=C["d"], visina=C["h"], stena=C["stena"], dno=dno, gladinaMm=GLADINA, lref=LREF),
        elektroda=dict(EL), kovine=KOV,
        upornik=dict(moc=0.5, kode={k: M.barvna_koda(v) for k, v in UPORI.items()}),
        vodniki={k: dict(barva=v, polmer=KRIVINE[k]) for k, v in VOD.items()},
        optika=dict(nSteklo=N_STEKLO, nVoda=N_VODA),
    )
    return dict(pogledi=[E], sloji=sloji, meta=meta)
