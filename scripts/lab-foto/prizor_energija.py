# Fotorealistični laboratorij: prizor poskusa lab-energija (energija pri reakcijah). Registriran v lab_prizori.PRIZORI.
# Okno »energija« 400 × 300 (1 enota/mm, kamera 12°): levo kalorimeter (lonček iz stiropora v nizki stekleni posodi ali
# steklena čaša 400 mL, s pokrovom ali brez, z digitalnim ali steklenim termometrom in mešalom), na sredini druga snov
# (merilni valj z NaOH, ladjica s trdno snovjo ali bireta na stojalu), desno enota digitalnega termometra.
# Okno »vrh« 132 × 132 (1,45 enote/mm, kamera navpično navzdol): pogled v kalorimeter brez pokrova. Kamera je ortografska
# in navpična, zato ravna gladina slike dna ne premakne; vsaka trdna snov ima ob sliki polne količine še sloj »id«, v
# katerem ima vsako zrno svojo vrednost, aplikacija pa z mejo pokaže le toliko zrnc, kolikor snovi je po modelu še ostalo.
# Rdeči stolpec steklenega termometra, odčitek na zaslonu in mehurčke nariše aplikacija iz modela (public/sim/foto-energija.js).
import math
import random
import bmesh
import bpy
import mathutils
from lab_prizori import *  # noqa: F401,F403  (Pogled, studio, modeli)
import lab_modeli as M

KX = -112.0                                                                # os kalorimetra
STIROPOR = dict(rd=38.0, rv=44.0, h=95.0, stena=3.0, dno=3.0, z=2.2)       # lonček: Ø 76 → 88 mm, stoji v nizki posodi
OBOD = dict(d=96.0, h=55, stena=1.8, dno=2.2, zaob=6.0, izliv=0.0)         # nizka steklena posoda, da se lonček ne prevrne
CASA400 = dict(d=79.6, h=110, stena=1.8, dno=2.5, zaob=7.0, izliv=7.0)     # čaša 400 mL (POSODE.casa400: notranji Ø 76 mm)
GLADINE = [0, 25, 37, 50, 62, 75, 100]                                     # mL v stekleni čaši (izrisi)
TX, TY = KX - 14.0, 2.0                                                    # os termometra
TERMO_S = dict(d=6.0, l=290.0, nic=86.0, mmNaK=1.6)                        # stekleni laboratorijski termometer: 0 °C je v lončku, stolpec se nad pokrovom vidi od 11 °C (ocena)
VALJ = dict(x=15.0, y=0.0, ro=15.0, ri=13.5, h=250.0, dno=12.0)            # merilni valj 100 mL (ISO 4788: višina ~250 mm)
LAD = dict(x=15.0, y=-34.0, a=74.0, b=52.0, h=8.0)                         # tehtalna ladjica
ENOTA = dict(x=130.0, y=-24.0, w=78.0, l=112.0, h=24.0, nagib=42.0)        # ročna enota digitalnega termometra
LCD = (56.0, 26.0)
BX, ZB = KX + 21.0, 128.0                                                  # os birete in višina konice
ID_MAX = 0.9
MASE = [2, 5, 10]                                                          # g trdne snovi (gSel v motorju)
MM_VRH = 1.45
SONDA_NAD_DNOM = 2.0                                                       # tudi 25 mL (5,5 mm v čaši) sega čez konico
BUCKA_Z = 5.6                                                              # dno bučke steklenega termometra nad pultom


def stiropor(ime="stiropor"):
    """Ekspandiran polistiren: bele kroglice Ø ~3 mm, med njimi plitve brazde (Voronoi)."""
    m, nt, out = M._mat(ime)
    p = nt.nodes.new("ShaderNodeBsdfPrincipled")
    M._nastavi(p, Roughness=0.62, **{"Subsurface Weight": 0.15, "Subsurface Radius": (0.004, 0.004, 0.004), "Specular IOR Level": 0.35})
    tc = nt.nodes.new("ShaderNodeTexCoord"); vo = nt.nodes.new("ShaderNodeTexVoronoi"); vo.feature = "DISTANCE_TO_EDGE"
    M._nastavi(vo, Scale=360.0)
    mr = nt.nodes.new("ShaderNodeMapRange"); mr.clamp = True
    M._nastavi(mr, **{"From Min": 0.0, "From Max": 0.14, "To Min": 0.0, "To Max": 1.0}); mr.interpolation_type = "SMOOTHSTEP"
    ra = nt.nodes.new("ShaderNodeValToRGB")
    ra.color_ramp.elements[0].color = (0.76, 0.765, 0.77, 1); ra.color_ramp.elements[1].color = (0.84, 0.84, 0.83, 1)
    bu = nt.nodes.new("ShaderNodeBump"); bu.inputs["Strength"].default_value = 0.22; bu.inputs["Distance"].default_value = 0.0002
    nt.links.new(tc.outputs["Object"], vo.inputs["Vector"]); nt.links.new(vo.outputs["Distance"], mr.inputs["Value"])
    nt.links.new(mr.outputs[0], ra.inputs["Fac"]); nt.links.new(ra.outputs[0], p.inputs["Base Color"])
    nt.links.new(mr.outputs[0], bu.inputs["Height"]); nt.links.new(bu.outputs[0], p.inputs["Normal"])
    nt.links.new(p.outputs[0], out.inputs["Surface"])
    return m


def loncek(ime, zb, mat):
    S = STIROPOR
    r = lambda z: S["rd"] + (S["rv"] - S["rd"]) * z / S["h"]
    h, t = S["h"], S["stena"]
    prof = [(0, 0), (S["rd"] - 2, 0), (r(2), 2), (r(h - 6), h - 6), (r(h) + 1.6, h - 5), (r(h) + 2.0, h - 2.5), (r(h) + 1.0, h - 0.4), (r(h) - 1, h),
            (r(h) - t + 0.6, h - 0.5), (r(h) - t, h - 3), (r(5) - t, 5), (r(3) - t - 2, S["dno"]), (0, S["dno"])]
    vrtenina(ime, prof, mat, 128, zb, (KX, 0, S["z"]), kot=50)


def cev_os(ime, tocke, r, mat, zb):
    return M.cev(ime, tocke, r, mat, zb, n=20, gladke=False)


def mesalo(zb, dno, vrh, ime="mesalo"):
    """Žično mešalo: obroč Ø 46 mm nad dnom, navpična žica skozi pokrov in zanka za prste."""
    j = kovina("jeklo-mesalo", (0.66, 0.67, 0.69), 0.2)
    r, zr = 23.0, dno + 3.0
    tocke = [(KX + r * math.cos(a), r * math.sin(a), zr) for a in (math.radians(80 + 340 * k / 40) for k in range(41))]
    M.cev(ime + "-obroc", tocke, 1.1, j, zb, n=16)
    x, y = KX + 2.0, 12.0
    # žica od obroča do osi, nato navpično
    a = tocke[0]
    M.cev(ime + "-zica", [a, (a[0], a[1], zr + 0.1), (a[0], a[1], zr + 14), (x, y, zr + 24), (x, y, zr + 34), (x, y, vrh - 14), (x, y, vrh - 13)], 1.1, j, zb, n=16)
    z = [(x + 7 * math.sin(t), y, vrh - 7 - 6.5 * math.cos(t)) for t in (2 * math.pi * k / 24 for k in range(25))]
    M.cev(ime + "-zanka", z, 1.1, j, zb, n=16)


def digitalni(zb, tip, polno=True):
    jeklo = kovina("jeklo-sonda", (0.66, 0.67, 0.69), 0.22)
    crna = snov("plastika-crna", (0.02, 0.02, 0.022), 0.4, zrnatost=0.2)
    if not polno:
        cev_os("sonda-notri", [(TX, TY, tip), (TX, TY, 92)], 2.0, jeklo, zb)
        return
    cev_os("sonda", [(TX, TY, tip), (TX, TY, tip + 135)], 2.0, jeklo, zb)
    z = tip + 133
    vrtenina("sonda-rocaj", [(0, 0), (4.2, 0), (5.2, 2), (5.6, 10), (5.0, 30), (3.6, 36), (0, 36)], crna, 48, zb, (TX, TY, z), kot=50)
    z += 36
    # kabel: iz ročaja v loku levo nazaj na pult in ob steni do enote na desni
    M.cev("sonda-kabel", [(TX, TY, z - 2), (TX, TY, z + 8), (TX - 6, TY + 6, z + 22), (TX - 32, 40, z + 10), (TX - 42, 70, 90), (TX - 38, 90, 20), (TX - 10, 96, 1.8), (KX + 40, 92, 1.8), (0, 96, 1.8), (70, 88, 1.8), (110, 70, 1.8), (126, 56, 8), (130, 48, 26), (130, 44, 46)], 1.7, crna, zb, n=16)


def stekleni(zb, dno, polno=True):
    """Stekleni termometer z ravnim zrcalnim ozadjem lestvice; brez stolpca (nariše ga aplikacija)."""
    D = TERMO_S
    r, z0 = D["d"] / 2, dno + 3.0
    bela = snov("termo-steklo", (0.86, 0.88, 0.88), 0.08, prosojnost=0.55, ior=1.3)
    rdeca = snov("termo-rdece", (0.62, 0.015, 0.02), 0.25, lak=0.8)
    crna = snov("termo-crno", (0.05, 0.05, 0.06), 0.5)
    l = D["l"] if polno else 86.0
    vrtenina("termo-steblo", [(0, 13), (r, 13), (r, l - 2), (r - 1, l), (0, l)], bela, 48, zb, (TX, TY, z0))
    vrtenina("termo-bucka", [(0, 0), (1.5, 0.4), (2.5, 2), (2.8, 4), (2.8, 11), (2.0, 13.4), (0, 13.6)], rdeca, 40, zb, (TX, TY, z0))
    if not polno:
        return
    crte = []
    for C2 in range(-20, 221):   # razdelki 0,5 °C
        z = D["nic"] - z0 + D["mmNaK"] * C2 / 2
        if 16 < z < l - 8:
            crte.append((z, 0.24 if C2 % 20 == 0 else 0.19 if C2 % 2 == 0 else 0.12))
    M.oznake_valja("termo-crte", r, crte, crna, zb, (TX, TY, z0), debelina=0.24, sredina=-math.pi / 2 + 0.75)
    for C in range(-10, 111, 10):
        z = D["nic"] - z0 + D["mmNaK"] * C
        if 16 < z < l - 8:
            napis_na_valju(f"termo-st{C}", str(C), r, z, crna, velikost=3.2, zb=zb, premik=(TX, TY, z0), kot=-math.pi / 2 - 0.35)


def valj_merilni(ime, V, zb):
    G = VALJ
    ro, ri, h, d = G["ro"], G["ri"], G["h"], G["dno"]
    zunaj = [(0, 0), (30, 0), (31.5, 1.5), (31.5, 4), (29, 6), (19, 8.5), (ro + 0.6, 13), (ro, 17), (ro, h - 4), (ro + 1.2, h - 1.5), (ro + 1.8, h - 0.4), (ro + 1.2, h)]
    znotraj = [(ri + 0.8, h - 0.3), (ri, h - 4), (ri, d + 4), (ri - 1.2, d + 1.2), (ri - 4, d), (0, d)]
    gl = None if V is None else d + V * 1000 / (math.pi * ri * ri)
    M._posoda(ime, zunaj, znotraj, gl, steklo(), steklo("meja", N_STEKLO / N_VODA), steklo("gladina", N_VODA), 96, zb, (G["x"], G["y"], 0), lambda z: ri)


def ladjica(zb):
    """Tehtalna ladjica iz belega polistirena: plitva posodica z nagnjenimi stenami."""
    L = LAD
    mat = snov("ladjica", (0.86, 0.87, 0.87), 0.35, prosojnost=0.12)
    bm = bmesh.new()
    n = 64

    def obroc(a, b, z, q=4.0):
        out = []
        for k in range(n):
            t = 2 * math.pi * k / n
            c, s_ = math.cos(t), math.sin(t)
            f = (abs(c) ** q + abs(s_) ** q) ** (-1 / q)
            out.append(bm.verts.new(((a / 2 * c * f) * MM, (b / 2 * s_ * f) * MM, z * MM)))
        return out
    A, B, h = L["a"], L["b"], L["h"]
    ob = [obroc(A - 22, B - 22, 0.0), obroc(A - 20, B - 20, 0.4), obroc(A, B, h), obroc(A + 3, B + 3, h), obroc(A + 3, B + 3, h - 0.7), obroc(A + 0.8, B + 0.8, h - 0.8),
          obroc(A - 19, B - 19, -0.6 + 0.2), obroc(A - 21, B - 21, -0.8 + 0.3)]
    vrh = bm.faces.new(ob[0])
    for a, b in zip(ob, ob[1:]):
        for k in range(n):
            bm.faces.new((a[k], a[(k + 1) % n], b[(k + 1) % n], b[k]))
    bm.faces.new(list(reversed(ob[-1])))
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    me = bpy.data.meshes.new("ladjica"); bm.to_mesh(me); bm.free(); M.gladko(me, 40)
    M.predmet("ladjica", me, mat, zb, (L["x"], L["y"], 0.9))


# ---------------------------------------------------------------- zrnca trdnih snovi
def mreze_zrnc(vrsta, mat):
    """Nekaj različic zrnca (mreže si predmeti delijo)."""
    out = []
    for i in range(5):
        rnd = random.Random(11 + i)
        bm = bmesh.new()
        if vrsta == "NaOH":            # peleti: leče Ø 6,5 × 3 mm
            bmesh.ops.create_uvsphere(bm, u_segments=28, v_segments=16, radius=1.0)
            for v in bm.verts:
                c = v.co
                f = (abs(c.x) ** 2 + abs(c.y) ** 2 + abs(c.z) ** 4) ** -0.25
                v.co = (c.x * f * 3.25 * MM, c.y * f * 3.1 * MM, c.z * f * 1.55 * MM)
        else:
            r = {"NH4NO3": 1.7, "CaCl2": 2.0, "mg": 0.3}[vrsta]
            a = {"NH4NO3": 0.05, "CaCl2": 0.24, "mg": 0.4}[vrsta]
            bmesh.ops.create_icosphere(bm, subdivisions=1 if vrsta == "mg" else 3, radius=1.0)
            sm = [(rnd.uniform(-1, 1), rnd.uniform(-1, 1), rnd.uniform(-1, 1)) for _ in range(5)]
            for v in bm.verts:
                d = v.co.normalized()
                f = 1 + a * sum(math.sin(3.1 * (d.x * p + d.y * q + d.z * s_) + k) for k, (p, q, s_) in enumerate(sm)) / 2.2
                v.co = d * r * MM * f
        me = bpy.data.meshes.new(f"zrno-{vrsta}-{i}"); bm.to_mesh(me); bm.free()
        M.gladko(me, 40 if vrsta in ("CaCl2", "mg") else 180)
        me.materials.append(mat)
        out.append(me)
    return out


ZRNO = {"NaOH": dict(d=6.4, m=0.15, h=1.6), "NH4NO3": dict(d=3.4, m=0.0354, h=1.6), "CaCl2": dict(d=4.0, m=0.055, h=1.7), "mg": dict(d=0.6, m=0.0002, h=0.2)}
SNOVI = {"NaOH": ((0.90, 0.90, 0.88), 0.28), "NH4NO3": ((0.90, 0.90, 0.88), 0.5), "CaCl2": ((0.88, 0.88, 0.86), 0.55), "mg": ((0.60, 0.61, 0.62), 0.38)}


def snov_zrnc(vrsta):
    b, hr = SNOVI[vrsta]
    return kovina("mg-prah", b, hr) if vrsta == "mg" else snov("zrno-" + vrsta, b, hr, prosojnost=0.15, lak=0.3 if vrsta == "NaOH" else 0.0)


def id_barva():
    """Sevalec za sloj »id« (Raw): moč = rdeča sestavina barve predmeta."""
    m = bpy.data.materials.get("id-barva")
    if m:
        return m
    m, nt, out = M._mat("id-barva")
    oi = nt.nodes.new("ShaderNodeObjectInfo"); se = nt.nodes.new("ShaderNodeSeparateColor"); e = nt.nodes.new("ShaderNodeEmission")
    nt.links.new(oi.outputs["Color"], se.inputs[0]); nt.links.new(se.outputs[0], e.inputs["Strength"])
    nt.links.new(e.outputs[0], out.inputs["Surface"])
    return m


def zrnca_na_dnu(vrsta, masa, R, z):
    """Zrnca za 10 g (Mg: 0,3 g) v eni plasti na dnu posode: šestkotna mreža z odmiki; vrstni red (id) od sredine navzven s
    šumom, zato 2 g pomeni kupček bliže sredini. Vrne delež mase, ki ga plast res predstavlja."""
    Z = ZRNO[vrsta]; rnd = random.Random(7)
    N = round(masa / Z["m"])
    korak = Z["d"] * 1.02
    if vrsta == "mg":
        korak = Z["d"] * 1.35
    lege = []
    n = int(R / korak) + 2
    for j in range(-n, n + 1):
        for i in range(-n, n + 1):
            x = (i + 0.5 * (j % 2)) * korak; y = j * korak * math.sqrt(3) / 2
            if math.hypot(x, y) < R - Z["d"] / 2 - 1:
                lege.append((x + rnd.uniform(-0.12, 0.12) * Z["d"], y + rnd.uniform(-0.12, 0.12) * Z["d"]))
    lege.sort(key=lambda p: math.hypot(*p) / R + rnd.gauss(0, 0.28))
    lege = lege[:N]
    while len(lege) < N:          # kar ne gre v eno plast, leži na njej
        x, y = lege[rnd.randrange(len(lege))]
        lege.append((x * 0.7 + rnd.uniform(-1, 1), y * 0.7 + rnd.uniform(-1, 1)))
    plast = len([1 for _ in lege])
    slike, idji = mreze_zrnc(vrsta, snov_zrnc(vrsta)), mreze_zrnc(vrsta, id_barva())
    for k, (x, y) in enumerate(lege):
        rot = (rnd.uniform(-0.35, 0.35), rnd.uniform(-0.35, 0.35), rnd.uniform(0, 6.28)) if vrsta == "NaOH" else tuple(rnd.uniform(0, 6.28) for _ in range(3))
        i = rnd.randrange(5); s_ = rnd.uniform(0.88, 1.06)
        dz = Z["h"] * s_
        for mre, zb in ((slike, f"dno-{vrsta}"), (idji, f"id-{vrsta}")):
            o = bpy.data.objects.new(f"{zb}-{k}", mre[i])
            M.zbirka(zb).objects.link(o)
            o.location = ((KX + x) * MM, y * MM, (z + dz) * MM); o.rotation_euler = rot; o.scale = (s_,) * 3
            o.color = (ID_MAX * (k + 0.5) / N, 0, 0, 1)
    return N


def spirala(zb_slika, zb_id, x0, y0, z, m=0.3):
    """Magnezijev trak 3 × 0,2 mm (0,3 g = 288 mm), ohlapno zvit v spiralo, leži na širši ploskvi rahlo valovito."""
    L = m / (1.738 * 0.3 * 0.02) * 10
    tocke, s_ = [], 0.0
    r0, korak = 4.0, 4.4
    t = 0.0
    while s_ < L:
        r = r0 + korak * t / (2 * math.pi)
        tocke.append((r * math.cos(t), r * math.sin(t), s_ / L, 0.35 * math.sin(3 * t + 1)))
        dt = 1.0 / r; s_ += math.hypot(r * dt, korak * dt / (2 * math.pi)); t += dt
    mat = kovina("mg-trak", (0.80, 0.81, 0.82), 0.3)
    for zb, id_ in ((zb_slika, False), (zb_id, True)):
        if zb is None:
            continue
        bm = bmesh.new(); prej = None
        for k, (x, y, q, dz) in enumerate(tocke):
            r = math.hypot(x, y); n_ = (x / r, y / r)
            nov = [bm.verts.new(((x0 + x + n_[0] * w) * MM, (y0 + y + n_[1] * w) * MM, (z + dz + h_) * MM)) for w, h_ in ((-1.5, 0), (1.5, 0), (1.5, 0.2), (-1.5, 0.2))]
            if prej:
                for i in range(4):
                    bm.faces.new((prej[i], nov[i], nov[(i + 1) % 4], prej[(i + 1) % 4]))
            prej = nov
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
        me = bpy.data.meshes.new(zb); bm.to_mesh(me); bm.free()
        if id_:
            kos = 24                          # id po odsekih: vsak odsek svoj predmet z isto mrežo ni mogoč, zato atribut po ploskvah
            at = me.color_attributes.new("idv", "FLOAT_COLOR", "CORNER")
            nseg = len(tocke) - 1
            for p in me.polygons:
                q = ID_MAX * (p.index // 4 + 0.5) / nseg
                for li in p.loop_indices:
                    at.data[li].color = (q, q, q, 1)
            mi, nt, out = M._mat("id-trak")
            a = nt.nodes.new("ShaderNodeVertexColor"); a.layer_name = "idv"
            se = nt.nodes.new("ShaderNodeSeparateColor"); e = nt.nodes.new("ShaderNodeEmission")
            nt.links.new(a.outputs["Color"], se.inputs[0]); nt.links.new(se.outputs[0], e.inputs["Strength"]); nt.links.new(e.outputs[0], out.inputs["Surface"])
            M.predmet(zb, me, mi, zb)
        else:
            M.gladko(me, 30)
            M.predmet(zb, me, mat, zb)
    return L


def ladjica_dno(x, y):
    """Višina notranje ploskve ladjice [mm nad njenim dnom] v točki (x, y) od sredine; None zunaj roba."""
    A, B, h = LAD["a"], LAD["b"], LAD["h"]
    noter = lambda z: (abs(x) / ((A - 20 + 20 * z / h) / 2)) ** 4 + (abs(y) / ((B - 20 + 20 * z / h) / 2)) ** 4 <= 1
    if not noter(h):
        return None
    lo, hi = 0.0, h
    if noter(0.0):
        return 0.0
    for _ in range(18):
        m = (lo + hi) / 2
        lo, hi = (lo, m) if noter(m) else (m, hi)
    return hi


def kupcek(vrsta, masa, zb):
    """Kupček zrnc v ladjici: stožec z nasipnim kotom, ki se naslanja na dno in stene ladjice; višina iz prostornine."""
    Z = ZRNO[vrsta]; rnd = random.Random(3)
    V = masa / {"NaOH": 1.15, "NH4NO3": 0.85, "CaCl2": 0.9, "mg": 0.7}[vrsta] * 1000      # mm³ pri nasipni gostoti [g/mL] (ocena)
    tg = math.tan(math.radians(27))
    yk = 11.0 if vrsta == "mg" else 4.0                                                             # kupček malo za sredino, da ga sprednja stena ne skrije
    K = 0.8
    dno = {(i, j): ladjica_dno(i * K, j * K) for i in range(-48, 49) for j in range(-34, 35)}
    dno = {k: v for k, v in dno.items() if v is not None}
    vrh = lambda x, y, H: H - tg * (math.hypot(math.hypot(x, y - yk), 2.5) - 2.5)      # zaobljen vrh
    lo, hi = 0.0, 40.0
    for _ in range(30):
        H = (lo + hi) / 2
        v = sum(max(0.0, vrh(i * K, j * K, H) - z) for (i, j), z in dno.items()) * K * K
        lo, hi = (H, hi) if v < V else (lo, H)
    x0, y0, z0 = LAD["x"], LAD["y"], 1.3
    pov = {k: vrh(k[0] * K, k[1] * K, H) for k, z in dno.items() if vrh(k[0] * K, k[1] * K, H) > z}
    # polna sredica pod zrnci (višinska mreža, 0,35 premera pod površjem)
    bm = bmesh.new(); vz = {}
    for (i, j), z in pov.items():
        vz[(i, j)] = bm.verts.new(((x0 + i * K) * MM, (y0 + j * K) * MM, (z0 + max(dno[(i, j)], z - Z["d"] * 0.35)) * MM))
    for i, j in pov:
        q = [(i, j), (i + 1, j), (i + 1, j + 1), (i, j + 1)]
        if all(k in vz for k in q):
            bm.faces.new([vz[k] for k in q])
    me = bpy.data.meshes.new(f"sredica-{zb}"); bm.to_mesh(me); bm.free(); M.gladko(me, 80)
    M.predmet(f"sredica-{zb}", me, snov_zrnc(vrsta), zb)
    mre = mreze_zrnc(vrsta, snov_zrnc(vrsta))
    # zrnca na površju: enakomerno po kupčku (sončnična spirala okoli vrha), nikoli skozi steno
    n = max(8, int(len(pov) * K * K / (0.62 * Z["d"] ** 2)))
    n = min(n, max(8, round(masa / Z["m"])))
    R = max(math.hypot(i * K, j * K - yk) for i, j in pov)
    k = m = 0
    korak = math.sqrt(len(pov) * K * K / math.pi / n)
    while m < n and korak * math.sqrt(k + 0.5) < R + Z["d"]:
        r = korak * math.sqrt(k + 0.5); a = k * 2.39996; k += 1
        x, y = r * math.cos(a) + rnd.uniform(-0.22, 0.22) * Z["d"], yk + r * math.sin(a) + rnd.uniform(-0.22, 0.22) * Z["d"]
        s_ = rnd.uniform(0.88, 1.06)
        polm = Z["d"] * 0.5 * s_
        tla = [ladjica_dno(x + dx * polm, y + dy * polm) for dx, dy in ((0, 0), (1, 0), (-1, 0), (0, 1), (0, -1))]
        if None in tla or vrh(x, y, H) < tla[0] - Z["h"] * 0.3:
            continue
        o = bpy.data.objects.new(f"{zb}-{m}", mre[rnd.randrange(5)]); m += 1
        M.zbirka(zb).objects.link(o)
        o.location = ((x0 + x) * MM, (y0 + y) * MM, (z0 + max(max(tla) + Z["h"] * 0.55, vrh(x, y, H) + Z["h"] * rnd.uniform(0.05, 0.35))) * MM)
        o.rotation_euler = (rnd.uniform(-0.6, 0.6), rnd.uniform(-0.6, 0.6), rnd.uniform(0, 6.28)) if vrsta == "NaOH" else tuple(rnd.uniform(0, 6.28) for _ in range(3))
        o.scale = (s_,) * 3


def enota(zb):
    """Ročna enota digitalnega termometra na zadnji nogici (nagib 42°), zaslon LCD 56 × 26 mm."""
    E = ENOTA; a = math.radians(E["nagib"])
    M4 = mathutils.Matrix.Translation([v * MM for v in (E["x"], E["y"], 0.3)]) @ mathutils.Matrix.Rotation(a, 4, "X")
    pred = set(bpy.data.objects)
    w, l, h = E["w"], E["l"], E["h"]
    ohisje = snov("enota-ohisje", (0.05, 0.13, 0.22), 0.42, zrnatost=0.25, merilo=900)
    # krajevno: x desno, y vzdolž ohišja (od sprednjega spodnjega roba navzgor), z debelina (zgornja ploskev z = 0 … h)
    kvader("en-telo", w, l, h, ohisje, zb, (0, l / 2, 0), posnetje=6, seg=6)
    kvader("en-plosca", w - 10, l - 12, 0.8, snov("enota-plosca", (0.60, 0.63, 0.65), 0.4, zrnatost=0.1), zb, (0, l / 2, h - 0.3), posnetje=0.3)
    yl = l - 34
    kvader("en-okvir", LCD[0] + 7, LCD[1] + 7, 0.6, snov("dmm-okvir", (0.01, 0.01, 0.012), 0.2), zb, (0, yl, h + 0.4), posnetje=0.25)
    kvader("en-lcd", LCD[0], LCD[1], 0.3, snov("lcd", (0.52, 0.57, 0.50), 0.25, lak=0.3), zb, (0, yl, h + 0.9))
    tisk = snov("tisk-siv", (0.10, 0.11, 0.13), 0.5)
    for k, (n, b) in enumerate((("ON", (0.45, 0.06, 0.05)), ("HOLD", (0.22, 0.24, 0.27)), ("°C", (0.22, 0.24, 0.27)))):
        x = (k - 1) * 20
        valj(f"en-tipka{k}", 6.0, 2.4, snov(f"en-tipka-m{k}", b, 0.35), zb, (x, 30, h + 0.3), posnetje=0.8)
        napis_na_valju(f"en-n{k}", n, 0, h + 0.5, tisk, velikost=3.6, zb=zb, premik=(x, 19, 0), plosko="xy")
    napis_na_valju("en-ime", "TERMOMETER", 0, h + 0.5, tisk, velikost=4.0, zb=zb, premik=(0, 47, 0), plosko="xy")
    bpy.context.view_layer.update()
    for o in set(bpy.data.objects) - pred:
        o.matrix_world = M4 @ o.matrix_world
    # nogica: plošča od hrbta do pulta
    H = M4 @ mathutils.Vector((0, l * 0.72 * MM, 0)) / MM
    n = kvader("en-nogica", 40, 3, H.z + 0.5, ohisje, zb, (E["x"], H.y + 1, 0), posnetje=1)
    n.name = "en-nogica"
    z = h + 1.25
    return [tuple(M4 @ mathutils.Vector((x * MM, y * MM, z * MM)) / MM) for x, y in ((-LCD[0] / 2, yl + LCD[1] / 2), (LCD[0] / 2, yl + LCD[1] / 2), (-LCD[0] / 2, yl - LCD[1] / 2))]


def bireta_prizor(zb):
    """Bireta 50 mL na stojalu: v oknu je spodnji del s pipo, zgornji sega čez rob slike."""
    mb = M._bireta_mere()
    bp = (BX, 0, ZB - mb["zk"])
    M.bireta_steklo("bireta", -1.2, zb, bp); M.bireta_pipa("bireta", zb, bp); M.bireta_rocica("rocica", False, zb, bp); M.bireta_lestvica("bireta", zb, bp)
    lito = snov("podstavek-lak", (0.42, 0.46, 0.45), 0.45, zrnatost=0.45, merilo=900)
    jeklo, alu = kovina("jeklo", krtaceno=0.25), kovina("aluminij", (0.78, 0.79, 0.80), 0.36)
    kvader("podstavek", 100, 130, 8, lito, zb, (10, 30, 0), posnetje=1.5)
    valj("palica", 5, 700, jeklo, zb, (28, 40, 8))
    zc = bp[2] + 6.0
    kvader("mufa", 22, 26, 26, alu, zb, (28, 40, zc - 13), posnetje=2.5)
    valj("vijak", 7, 14, snov("plastika-crna", (0.02, 0.02, 0.022), 0.4, zrnatost=0.2), zb, (28, 12, zc), os="y", posnetje=1.2)
    cev_os("rocaj", [(28, 40, zc), (BX + 14, 4, zc)], 4.0, jeklo, zb)
    vrtenina("celjust", [(6.7, -7), (11, -7), (11.6, -6), (11.6, 6), (11, 7), (6.7, 7), (6.7, -7)], snov("guma", (0.025, 0.025, 0.028), 0.75, zrnatost=0.4, merilo=1500), 48, zb, (BX, 0, zc), kot=50)
    kvader("vez", 12, 12, 12, alu, zb, (BX + 15, 3, zc - 6), posnetje=1.5)
    return bp


# ---------------------------------------------------------------- prizor
def energija():
    studio(kljuc=1.0)
    steklo(); steklo("meja", N_STEKLO / N_VODA); steklo("gladina", N_VODA)
    eps = stiropor()
    S, G = STIROPOR, CASA400
    dno_s, dno_c = S["z"] + S["dno"], G["dno"]
    # ---- posodi
    loncek("loncek", "stiropor", eps)
    M.casa("obod", None, "stiropor", (KX, 0, 0), mere=OBOD)
    oznake = snov("tisk-bel", (0.9, 0.9, 0.88), 0.5)
    Ri = G["d"] / 2 - G["stena"]
    visina = lambda V: V * 1000 / (math.pi * Ri * Ri) + 0.35       # + zaobljeni rob dna
    for V in GLADINE:
        M.casa(f"casa-{V}", visina(V) if V else None, f"casa-{V}", (KX, 0, 0), mere=G)
    M.oznake_vrtenine("casa-crte", [(G["dno"] + visina(V), G["d"] / 2, 12 if V % 100 == 0 else 7) for V in range(50, 351, 50)], oznake, "casa-tisk", (KX, 0, 0), sredina=-math.pi / 2 + 0.55)
    for V in (100, 200, 300):
        napis_na_valju(f"casa-n{V}", str(V), G["d"] / 2, G["dno"] + visina(V) + 5, oznake, velikost=5.5, zb="casa-tisk", premik=(KX, 0, 0), kot=-math.pi / 2 + 0.55)
    # ---- pokrova z luknjama za termometer in mešalo
    zs, zc = S["z"] + S["h"], G["h"]
    vrtenina("pokrov-s", [(0, 0), (S["rv"] + 1, 0), (S["rv"] + 2.5, 1), (S["rv"] + 2.5, 5), (S["rv"] + 1.5, 6), (0, 6)], eps, 128, "stiropor-pokrov", (KX, 0, zs - 0.2), kot=50)
    akril = snov("pokrov-steklo", (0.80, 0.86, 0.88), 0.06, prosojnost=0.75, ior=1.45)
    vrtenina("pokrov-c", [(0, 0), (44, 0), (44.6, 0.6), (44.6, 2.4), (44, 3), (0, 3)], akril, 128, "casa-pokrov", (KX, 0, zc + 0.1), kot=50)
    # tretja luknja za konico birete (Ø 9 mm)
    vrtenina("luknja-s", [(0, 0), (4.5, 0), (4.5, 0.05), (0, 0.05)], snov("luknja", (0.10, 0.10, 0.10), 0.9), 48, "stiropor-pokrov", (BX, 0, zs - 0.2 + 6.0))
    vrtenina("luknja-c", [(4.0, 0), (4.9, 0), (4.9, 0.15), (4.0, 0.15), (4.0, 0)], snov("luknja-rob", (0.42, 0.50, 0.53), 0.2), 48, "casa-pokrov", (BX, 0, zc + 0.1 + 3.0))
    # ---- termometra in mešalo
    digitalni("digitalni-stiropor", dno_s + SONDA_NAD_DNOM); digitalni("digitalni-casa", dno_c + SONDA_NAD_DNOM)
    stekleni("stekleni", BUCKA_Z - 3.0)
    mesalo("mesalo-stiropor", dno_s, 150); mesalo("mesalo-casa", dno_c, 165, "mesalo-c")
    # ---- druga snov
    valj_merilni("valj-prazen", None, "valj-prazen"); valj_merilni("valj-poln", 50, "valj-poln")
    A = math.pi * VALJ["ri"] ** 2 / 1000
    modra = snov("tisk-moder", (0.02, 0.10, 0.32), 0.5)
    M.oznake_valja("valj-crte", VALJ["ro"], [(VALJ["dno"] + V / A, 0.42 if V % 10 == 0 else 0.30 if V % 5 == 0 else 0.18) for V in range(5, 101)], modra, "valj-tisk", (VALJ["x"], VALJ["y"], 0), debelina=0.4)
    for V in range(10, 101, 10):
        napis_na_valju(f"valj-n{V}", str(V), VALJ["ro"], VALJ["dno"] + V / A + 3.4, modra, velikost=5.4, zb="valj-tisk", premik=(VALJ["x"], VALJ["y"], 0), kot=-math.pi / 2 + 0.35)
    ladjica("ladjica")
    for v in ("NaOH", "NH4NO3", "CaCl2"):
        for g in MASE:
            kupcek(v, g, f"kup-{v}-{g}")
    for g in (2, 3):
        kupcek("mg", g / 10, f"kup-mg-{g}")
    spirala("kup-mgtrak", None, LAD["x"], LAD["y"], 6.2)                        # z robom leži na nagnjenih stenah ladjice
    lcd = enota("enota")
    bp = bireta_prizor("bireta")
    # ---- luč za pogled od zgoraj (stene lončka zasenčijo glavno luč); zunaj zrcalne smeri, da se ne vidi na gladini
    for p, moc in (("stiropor", 6.0), ("casa", 1.8)):
        l = bpy.data.lights.new("luc-" + p, "AREA"); l.shape = "DISK"; l.size = 0.16; l.energy = moc
        ol = bpy.data.objects.new("luc-" + p, l); M.zbirka("luc-" + p).objects.link(ol)
        ol.location = ((KX - 330) * MM, 260 * MM, 700 * MM); ol.rotation_euler = (mathutils.Vector((KX, 0, 0)) - mathutils.Vector((KX - 330, 260, 700))).to_track_quat("-Z", "Y").to_euler()
    # ---- pogled v kalorimeter: kratka termometra, mešalo, gladina 100 mL, zrnca na dnu
    digitalni("notri", dno_s + SONDA_NAD_DNOM, polno=False); mesalo("notri", dno_s, 90, "mesalo-n")
    Rs = S["rd"] - S["stena"]
    hs = 100 * 1000 / (math.pi * (Rs + 0.8) ** 2)
    from lab_modeli import meniskus
    men = meniskus(Rs + 0.8, theta=math.radians(60))
    vrtenina("voda-s", [(r, z) for r, z in reversed(men)], steklo("gladina", N_VODA), 128, "voda-stiropor", (KX, 0, dno_s + hs), kot=60)
    stev = {}
    bela = svetilo("id-ozadje", (1, 1, 1), 1.0)                           # ozadje sloja »id« je nad vsako mejo: rob skritega zrna ostane skrit
    vrtenina("id-ploskev", [(0, 0), (Rs + 20, 0), (Rs + 20, 0.02), (0, 0.02)], bela, 48, "id-ozadje", (KX, 0, dno_s - 1))
    for v in ("NaOH", "NH4NO3", "CaCl2"):
        stev[v] = zrnca_na_dnu(v, 10, Rs - 2, dno_s)
    stev["mg"] = zrnca_na_dnu("mg", 0.3, Rs - 6, dno_s)
    spirala("dno-mgtrak", "id-mgtrak", KX + 9, -5, dno_s + 5.0)                 # na obroču mešala, ob sondi
    M_ = ["steklo", "meja", "gladina", "termo-steklo", "pokrov-steklo"]
    prozorne = __import__("prizor_slina").prozorne_sence
    prozorne(M_, 0.93)
    bpy.context.view_layer.update()

    P = Pogled("energija", 400, 300, 1.0, (0, 0, 0), (200, 262), visina=12.0)
    Q = Pogled("vrh", 132, 132, MM_VRH, (KX, 0, 0), (66, 66), visina=90.0)
    pr, pq = P.projekcija, Q.projekcija
    # izrezi se prekrivajo (133–144, 261–271, konica birete do 150), aplikacija jih tam zlije, da se meja med slikama ne vidi
    okK, okS, okE = (6, 0, 144, 300), (133, 0, 271, 300), (261, 150, 400, 300)
    osn = ["studio", "pult"]
    ndig = {"d": lambda p: [f"digitalni-{p}", "enota"], "s": lambda p: ["stekleni"]}
    posode = {"stiropor": ["stiropor", "mesalo-stiropor"], "casa": ["casa-0", "casa-tisk", "mesalo-casa"]}
    sloji = [dict(ime="energija", pogled=P, vidno=osn + posode["stiropor"] + ["stiropor-pokrov"] + ndig["d"]("stiropor") + ["valj-poln", "valj-tisk"])]
    for p in posode:
        for pk in (1, 0):
            for t in "ds":
                sloji.append(dict(ime=f"en-{p}-{'p' if pk else 'o'}-{t}", pogled=P, vidno=osn + posode[p] + ([p + "-pokrov"] if pk else []) + ndig[t](p), izrez=okK))
    zg = math.floor(pr((0, 40, dno_c + visina(100) + 6))[1])
    for V in GLADINE[1:]:
        for t in "ds":
            sloji.append(dict(ime=f"en-voda-{V}-{t}", pogled=P, vidno=osn + [f"casa-{V}", "casa-tisk", "mesalo-casa", "casa-pokrov"] + ndig[t]("casa"), izrez=(36, zg, 140, 282)))
    for t in "ds":
        for ime, zbk in (("valj-poln", ["valj-poln", "valj-tisk"]), ("valj-prazen", ["valj-prazen", "valj-tisk"]), ("ladjica", ["ladjica"]), ("bireta", ["bireta"])):
            sloji.append(dict(ime=f"en-{ime}-{t}", pogled=P, vidno=osn + ndig[t]("stiropor") + zbk + posode["stiropor"], izrez=okS))
            # pult ob stekleni čaši: senca čaše je drugačna od sence lončka
            sloji.append(dict(ime=f"en-{ime}-pult-{t}", pogled=P, vidno=osn + ndig[t]("casa") + zbk + posode["casa"] + ["casa-pokrov"], izrez=(133, 192, 271, 300)))
    kz = math.floor(pr((0, 0, ZB - 6))[1])
    sloji.append(dict(ime="en-konica", pogled=P, vidno=osn + ["bireta"], izrez=(math.floor(pr((BX - 11, 0, 0))[0]), 0, 150, kz)))
    sloji.append(dict(ime="en-brez-enote", pogled=P, vidno=osn, izrez=okE))
    # kupček: samo notranjost ladjice, da se senca okoli nje vzame iz spodnje slike
    lz = (math.floor(pr((LAD["x"] - 35, 0, 0))[0]), math.floor(pr((0, LAD["y"], 32))[1]), math.ceil(pr((LAD["x"] + 35, 0, 0))[0]), math.ceil(pr((0, LAD["y"] - LAD["b"] / 2 - 1.5, LAD["h"] + 0.9))[1]))
    for k in [f"{v}-{g}" for v in ("NaOH", "NH4NO3", "CaCl2") for g in MASE] + ["mg-2", "mg-3", "mgtrak"]:
        for t in "ds":                                                   # okolica kot pri prazni ladjici (sence enote, kabla in lončka)
            sloji.append(dict(ime=f"en-kup-{k}-{t}", pogled=P, vidno=osn + ndig[t]("stiropor") + posode["stiropor"] + ["ladjica", f"kup-{k}"], izrez=lz))
            sloji.append(dict(ime=f"en-kup-{k}-pult-{t}", pogled=P, vidno=osn + ndig[t]("casa") + posode["casa"] + ["casa-pokrov", "ladjica", f"kup-{k}"], izrez=lz))
    # pogled od zgoraj: steklena čaša stoji na pultu, lonček v nizki posodi
    for p, zbk in (("stiropor", ["stiropor"]), ("casa", ["casa-0"])):
        zbk = zbk + ["luc-" + p]
        sloji.append(dict(ime=f"vrh-{p}", pogled=Q, vidno=osn + zbk + ["notri"]))
        voda = zbk + ["voda-stiropor"] if p == "stiropor" else ["casa-100", "luc-casa"]
        sloji.append(dict(ime=f"vrh-{p}-voda", pogled=Q, vidno=osn + voda + ["notri"]))
        rz = math.ceil(MM_VRH * (Rs + 1))
        iz = (66 - rz, 66 - rz, 66 + rz, 66 + rz)
        for v in ("NaOH", "NH4NO3", "CaCl2", "mg", "mgtrak"):
            sloji.append(dict(ime=f"vrh-{p}-{v}", pogled=Q, vidno=osn + voda + ["notri", f"dno-{v}"], izrez=iz))
    for v in ("NaOH", "NH4NO3", "CaCl2", "mg", "mgtrak"):
        sloji.append(dict(ime=f"vrh-id-{v}", pogled=Q, vidno=[f"id-{v}", "id-ozadje"], vrsta="debelina", izrez=iz))
    T = TERMO_S
    meta = dict(
        poskus="energija",
        sidra={"energija": dict(
            os=pr((KX, 0, 0))[0], pult=pr((0, -48, 0))[1], pokrovStiropor=pr((KX, -47, zs + 6))[1], vrhStiropor=pr((KX, 0, zs + 6))[1], vrhCasa=pr((KX, 0, zc + 3))[1],
            robStiropor=pr((KX, -S["rv"], zs))[1], robCasa=pr((KX, -G["d"] / 2, zc))[1],
            termo0=pr((TX, TY - T["d"] / 2, T["nic"])), termoBucka=pr((TX, TY - T["d"] / 2, 4.0 + 3 + 13))[1],
            rocaj=pr((KX + 2, 12, 150)), rocajCasa=pr((KX + 2, 12, 165)), lcd=[pr(p) for p in lcd], valj=pr((VALJ["x"], -32, 0)), valjVrh=pr((VALJ["x"], 0, VALJ["h"])),
            ladjica=pr((LAD["x"], LAD["y"] - 28, 0)), bireta=pr((BX, 0, ZB)), pipa=pr((BX, 0, bp[2] - 33)), enota=pr((ENOTA["x"], ENOTA["y"], 0)), merilo50=[pr((0, 0, 0))[0], pr((50, 0, 0))[0]]),
            "vrh": dict(sredina=pq((KX, 0, 0)), polmer=round(MM_VRH * Rs, 3), termometer=pq((TX, TY, 0)), merilo20=[pq((0, 0, 0))[0], pq((20, 0, 0))[0]])},
        merila=dict(energija=1.0, vrh=MM_VRH, visinaKamere=dict(energija=12.0, vrh=90.0)),
        stiropor=dict(notranji=[2 * (S["rd"] - S["stena"]), 2 * (S["rv"] - S["stena"])], visina=S["h"], stena=S["stena"]),
        casa=dict(notranjiPremer=round(2 * Ri, 2), visina=G["h"], gladine=GLADINE),
        termometer=dict(T), zrnca=dict(stevilo=stev, masa=dict(NaOH=10, NH4NO3=10, CaCl2=10, mg=0.3, mgtrak=0.3), idMax=ID_MAX), mase=MASE,
        potopitev=dict(sonda=SONDA_NAD_DNOM, bucka=round(BUCKA_Z - dno_c, 2)),
        valj=dict(notranjiPremer=2 * VALJ["ri"], visina=VALJ["h"]), zaslon=list(LCD),
        optika=dict(nSteklo=N_STEKLO, nVoda=N_VODA, kapilarnaMm=KAPILARNA),
    )
    return dict(pogledi=[P, Q], sloji=sloji, meta=meta)
