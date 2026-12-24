# Fotorealistični laboratorij: prizor poskusa lab-elektroliza (elektroliza v Hofmannovem aparatu, public/sim/lab-elektrokemija.js:
# labElektroliza; model lab-model-elektrokemija.js: ElektrolizaBench, HOFMANN, ELEKTRODE). Registriran v lab_prizori.PRIZORI.
# Aparat iz borosilikatnega stekla: stranski cevi s skalo 0–50 mL (notranji Ø 14,1 mm, 1 mL = 6,41 mm), spojna cev, srednja cev z
# rezervoarjem (presek 12 cm², gladina po polnjenju 4 cm nad oznako 0), pipi, elektrodi (platinasta ploščica 1 × 1 cm ali grafitna
# palčka Ø 6 mm) v gumijastih zamaških, stojalo, napajalnik 0–12 V z omejitvijo toka in multimeter kot ampermeter.
# Model šteje plin od zaprte pipe, zato je oznaka 0 tik pod ramenom cevi (nad njo je le kapilara do pipe).
# Aplikacija sliko polnega aparata odreže na gladinah iz modela, obarva tekočino (indikator), nariše številke in odčitke.
import math
import bmesh
import bpy
import mathutils
from lab_prizori import *  # noqa: F401,F403
import lab_modeli as M
import prizor_galvanski as G
from prizor_kovine import sonda
from prizor_slina import prozorne_sence

HOF = dict(x=51.6, mm_ml=6.41, z0=525.0, vmax=57.0, ri=7.05, ro=8.5, spoj=140.0, spoj_ri=4.6, spoj_ro=6.2, srednja_ri=4.6, srednja_ro=6.2,
           rez_ri=19.55, rez_ro=21.2, rez_dno=(508.0, 526.0), rez_vrh=672.0, dno=117.0, zamasek=126.0, pipa=540.0, konica=574.0, el=157.0)
Z_POLNO = 660.0                                         # gladina v rezervoarju na sliki polnega aparata
V_MENISK = 25.0                                         # mL, gladina v ceveh na sliki z meniskom
OMOCENJE = math.radians(25)                             # kot omočenja (navadno, ne kemijsko čisto steklo; ocena): menisk ~2 mm
VIDNI_ROB = 0.95                                        # mm nad dnom meniska: spodnji rob temnega pasu na izrisu (tu učenec odčita gladino)
LREF = 14.1                                             # mm: barva iz modela velja za debelino cevi
zml = lambda V: HOF["z0"] - V * HOF["mm_ml"]


def trdno(ime, deli, mat):
    """Unija vrtenin [(profil, premik, os)] kot eno zaprto telo (Boolean, natančni reševalnik)."""
    ob = []
    for k, (profil, premik, os_) in enumerate(deli):
        o = vrtenina(f"{ime}-{k}", profil, mat, 72, "gradnja", premik, podpora=False)
        if os_ == "x":
            o.rotation_euler = (0, math.radians(90), 0)
        ob.append(o)
    a = ob[0]
    for b in ob[1:]:
        m = a.modifiers.new("u", "BOOLEAN"); m.operation = "UNION"; m.solver = "EXACT"; m.object = b
    return a


def mreza_od(o):
    dg = bpy.context.evaluated_depsgraph_get(); dg.update()
    me = bpy.data.meshes.new_from_object(o.evaluated_get(dg), depsgraph=dg)
    me.transform(o.matrix_world)                          # v koordinate prizora (prvi predmet je premaknjen)
    return me


def telesa(krogi_c, krogi_r):
    """Profila zunanje in notranje ploskve. krogi_*: višine obročev robov (gladine, zamašek), da se ploskve ločijo brez rezanja;
    obroča okoli spojne cevi omejita mnogokotnike, ki nastanejo ob stiku cevi."""
    H = HOF; X = H["x"]
    ob = lambda r, a, b, kr: [(r, z) for z in sorted(kr + [H["spoj"] + 14]) if a + 0.5 < z < b - 0.5]
    st = lambda r, vrh, konica: [(0, H["dno"]), (r, H["dno"])] + ob(r, H["dno"], H["z0"], krogi_c) + [(r, H["z0"]), (r - 0.9, H["z0"] + 2.4), (0.5 * r, H["z0"] + 5), (konica, H["z0"] + 8)] + ob(konica, H["z0"] + 8, vrh, krogi_c) + [(konica, vrh), (0, vrh)]
    def rez(r, rs, vrh):
        a, b = H["rez_dno"]
        return [(0, H["spoj"]), (rs, H["spoj"])] + ob(rs, H["spoj"], a, []) + [(rs, a)] + [(rs + (r - rs) * (0.5 - 0.5 * math.cos(math.pi * t / 8)), a + (b - a) * t / 8) for t in range(1, 9)] + ob(r, b, vrh, krogi_r) + [(r, vrh), (0, vrh)]
    zunaj, znotraj = [], []
    for x in (-X, X):
        zunaj.append((st(H["ro"], H["konica"], 3.2), (x, 0, 0), "z"))
        p = st(H["ri"], H["konica"] + 5, 1.1); p[0] = (0, H["dno"] - 5); p[1] = (H["ri"], H["dno"] - 5)
        znotraj.append((p, (x, 0, 0), "z"))
    zunaj.append(([(0, 0), (H["spoj_ro"], 0), (H["spoj_ro"], 2 * X), (0, 2 * X)], (-X, 0, H["spoj"]), "x"))
    znotraj.append(([(0, 0), (H["spoj_ri"], 0), (H["spoj_ri"], 2 * X), (0, 2 * X)], (-X, 0, H["spoj"]), "x"))
    zunaj.append((rez(H["rez_ro"], H["srednja_ro"], H["rez_vrh"]), (0, 0, 0), "z"))
    znotraj.append((rez(H["rez_ri"], H["srednja_ri"], H["rez_vrh"] + 5), (0, 0, 0), "z"))
    return zunaj, znotraj


def aparat(ime, zb, me0, voda, mat):
    """Steklo aparata; voda(x, z) pove, ali je ob notranji steni tekočina (drugačna lomna meja). Rezine na gladinah so že v mreži."""
    me = me0.copy(); me.name = ime
    me.materials.clear()
    for m in mat:
        me.materials.append(m)
    H = HOF
    for p in me.polygons:
        c = p.center / MM; x, y, z = c
        ax = min((-H["x"], 0.0, H["x"]), key=lambda a: abs(x - a))
        r = math.hypot(x - ax, y)
        stran = abs(ax) > 1
        rn = math.hypot(p.normal.x, p.normal.y)
        # notranja ploskev: normala kaže proti osi cevi (navpični deli) ali proti osi spojne cevi
        if abs(z - H["spoj"]) < 7 and H["ro"] - 0.6 < abs(x) < H["x"] - H["ri"]:
            not_ = (y * p.normal.y + (z - H["spoj"]) * p.normal.z) < 0
        else:
            not_ = ((x - ax) * p.normal.x + y * p.normal.y) < 0 and (r < (H["ri"] if stran else H["rez_ri"]) + 0.3)
            if not_ and not stran and z < H["rez_dno"][0] - 1 and r > H["srednja_ri"] + 0.4:
                not_ = False
        p.material_index = 1 if (not_ and rn > 0.05 and voda(ax, z)) else 0
    M.gladko(me, 40)
    return M.predmet(ime, me, None, zb)


def tekoce(ime, me0, zb, do, cevi):
    """Telo tekočine za sloj debeline: notranjost do gladine rezervoarja (do) in do višine cevi v stranskih ceveh."""
    bm = bmesh.new(); bm.from_mesh(me0)
    def stran(f):
        c = f.calc_center_median() / MM
        return c.z > (cevi if abs(c.x) > 30 else do) + 0.01 or c.z < HOF["zamasek"] - 0.01
    bmesh.ops.delete(bm, geom=[f for f in bm.faces if stran(f)], context="FACES")
    bmesh.ops.holes_fill(bm, edges=[e for e in bm.edges if e.is_boundary], sides=0)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    me = bpy.data.meshes.new(ime); bm.to_mesh(me); bm.free(); M.gladko(me, 40)
    me.materials.clear()
    return M.predmet(ime, me, material_debeline(LREF), zb)


def gladina_cevi(ime, x, z, R, zb, mat):
    men = M.meniskus(R, theta=OMOCENJE)
    return vrtenina(ime, [(r, z + h) for r, h in reversed(men)], mat, 72, zb, (x, 0, 0), kot=60)


def napajalnik12(zb, cx, fy):
    """Napajalnik 0–12 V / 0–1 A (228 × 170 × 122 mm): dva zaslona, gumba za napetost in omejitev toka, vtičnici, lučki CV in CC."""
    kvader("psu", 228, 170, 116, snov("psu-ohisje", (0.72, 0.74, 0.76), 0.5, zrnatost=0.25, merilo=700), zb, (cx, fy + 85, 6), posnetje=3)
    for sx in (-1, 1):
        valj(f"psu-noga{sx}", 8, 6, snov("guma", (0.025, 0.025, 0.028), 0.75), zb, (cx + sx * 95, fy + 16, 0))
    kvader("psu-plosca", 220, 1.2, 108, snov("psu-plosca", (0.10, 0.11, 0.13), 0.42, zrnatost=0.15), zb, (cx, fy - 0.6, 10), posnetje=0.3)
    tisk = snov("tisk-bel", (0.9, 0.9, 0.88), 0.5)
    n = lambda k, t, x, z, v=6.5: napis_na_valju("psu-n" + k, t, 0, z, tisk, velikost=v, zb=zb, premik=(cx + x, fy - 1.3, 0), plosko=True)
    zas = []
    for k, x in (("U", -66), ("I", 14)):
        kvader("psu-zaslon" + k, 72, 0.8, 32, snov("psu-zaslon", (0.015, 0.02, 0.02), 0.08, lak=0.6), zb, (cx + x, fy - 1.4, 78), posnetje=0.2)
        zas.append([(cx + x - 36, fy - 1.9, 110), (cx + x + 36, fy - 1.9, 110), (cx + x - 36, fy - 1.9, 78)])
    n("1", "V", -66, 67); n("2", "A", 14, 67)
    gumbi = []
    for k, x in (("U", -78), ("I", -22)):
        valj("psu-gumb" + k, 14, 15, snov("dmm-gumb", (0.03, 0.03, 0.033), 0.4), zb, (cx + x, fy - 16, 42), os="y", posnetje=2, n=48)
        gumbi.append((cx + x, fy - 16.2, 42))
    n("3", "U", -78, 16); n("4", "I max", -22, 16)
    n("5", "+", 34, 52, 9); n("6", "−", 78, 52, 9)
    vticnica("psu-plus", "rdeca", zb, (cx + 34, fy - 5, 34), smer="y"); vticnica("psu-minus", "crna", zb, (cx + 78, fy - 5, 34), smer="y")
    n("7", "CV", 86, 101, 5.5); n("8", "CC", 86, 85, 5.5)
    luc = [(cx + 70, fy - 2.6, 103), (cx + 70, fy - 2.6, 87)]
    for k, p in enumerate(luc):
        valj(f"psu-led{k}", 2.6, 1.5, snov("led-ugasnjen", (0.25, 0.03, 0.03), 0.25, prosojnost=0.3), zb, p, os="y", n=20)
    return dict(zasloni=zas, gumbi=gumbi, lucke=luc, plus=(cx + 34, fy - 5, 34), minus=(cx + 78, fy - 5, 34))


def stojalo_hof(zb):
    jeklo = kovina("jeklo-palica", (0.62, 0.63, 0.65), 0.25)
    siva = snov("litina", (0.34, 0.37, 0.36), 0.5, zrnatost=0.35, merilo=900)
    XP, YP = -114.0, 34.0
    kvader("podstavek", 200, 130, 14, siva, zb, (XP + 25, YP + 20, 0), posnetje=3)
    valj("palica", 6, 700, jeklo, zb, (XP, YP, 14), n=40)
    for k, z in enumerate((300.0, 452.0)):
        kvader(f"mufa{k}", 26, 26, 24, siva, zb, (XP, YP, z - 12), posnetje=4)
        valj(f"mufa-vijak{k}", 5, 20, jeklo, zb, (XP - 32, YP, z), os="x", posnetje=1)
        a = mathutils.Vector((XP + 10, YP, z)); b = mathutils.Vector((-24, 9, z))
        cev(f"roka{k}", [tuple(a), tuple(b)], 4.0, jeklo, zb, gladke=False)
        pluta = snov("pluta", (0.42, 0.26, 0.14), 0.85, zrnatost=0.8, merilo=500)
        for s_ in (-1, 1):       # vilici okoli srednje cevi, obloženi s pluto
            kvader(f"vilica{k}{s_}", 34, 4, 14, siva, zb, (-9, s_ * 11.5, z - 7), posnetje=1.2)
            kvader(f"obloga{k}{s_}", 16, 3, 13, pluta, zb, (0, s_ * 8.0, z - 6.5), posnetje=0.6)
        kvader(f"vilica-spoj{k}", 6, 27, 14, siva, zb, (-24, 0, z - 7), posnetje=1.2)


def pipi(zb, odprta):
    """Ročaja pip: vzdolž cevi = odprto, prečno = zaprto."""
    mod = snov("rocaj-pipe", (0.03, 0.10, 0.34), 0.35, zrnatost=0.1)
    for x in (-HOF["x"], HOF["x"]):
        z = HOF["pipa"]
        valj(f"{zb}-os{x}", 3.6, 14, mod, zb, (x, -24, z), os="y", posnetje=0.8)
        kvader(f"{zb}-r{x}", *((6.5, 6, 22) if odprta else (22, 6, 6.5)), mod, zb, (x, -25, z - (11 if odprta else 3.5)), posnetje=2)


def elektrodi(vrsta, zb):
    zica = kovina("zica-el", (0.70, 0.70, 0.70), 0.25)
    for x in (-HOF["x"], HOF["x"]):
        ze = HOF["el"]
        if vrsta == "pt":
            o = kvader(f"pt{x}", 10, 0.25, 10, kovina("platina", (0.68, 0.64, 0.59), 0.22), zb, (x, 0, ze - 5)); o.rotation_euler.z = math.radians(14 if x > 0 else -14)
            valj(f"pt-zica{x}", 0.5, ze - 4 - 96, zica, zb, (x, 0, 96), n=16)
        else:
            valj(f"c{x}", 3.0, ze + 9 - 119, snov("grafit", (0.035, 0.036, 0.04), 0.38, kovina=0.25, zrnatost=0.2), zb, (x, 0, 119), posnetje=0.5, n=40)
        valj(f"prikljucek{vrsta}{x}", 1.6, 26, zica, zb, (x, 0, 86), n=20, posnetje=0.4)


def elektroliza():
    """Okno 400 × 458 (kot risba), 0,64 enote/mm, kamera 6°; okni »lupa« (skala ob menisku, 5,3 enote/mm, kamera v višini gladine)
    in »el« (elektroda v desni cevi, 2,56 enote/mm)."""
    studio(globina=(-420, 330), kljuc=1.0)
    H = HOF; X = H["x"]
    zb = "stalno"
    stk = steklo(); meja = steklo("meja", N_STEKLO / N_VODA); gl = steklo("gladina", N_VODA)
    dk = lambda R: M.meniskus(R, theta=OMOCENJE)[-1][1]                  # stik gladine s steno nad dnom meniska
    zm = zml(V_MENISK); zr = Z_POLNO
    zunaj, znotraj = telesa([H["zamasek"], zm, zm + dk(H["ri"]), H["pipa"]], [zr, zr + dk(H["rez_ri"])])
    a = trdno("zunaj", zunaj, stk); b = trdno("znotraj", znotraj, stk)
    not_me = mreza_od(b)
    n2 = bpy.data.objects.new("znotraj-unija", not_me); M.zbirka("gradnja").objects.link(n2)
    m = a.modifiers.new("d", "BOOLEAN"); m.operation = "DIFFERENCE"; m.solver = "EXACT"; m.object = n2
    st_me = mreza_od(a)
    rezervoar = lambda z: H["zamasek"] < z < zr + dk(H["rez_ri"])
    aparat("ap-prazen", "ap-prazen", st_me, lambda x, z: False, [stk, meja])
    aparat("ap-poln", "ap-poln", st_me, lambda x, z: H["zamasek"] < z < H["pipa"] if abs(x) > 1 else rezervoar(z), [stk, meja])
    aparat("ap-menisk", "ap-menisk", st_me, lambda x, z: H["zamasek"] < z < zm + dk(H["ri"]) if abs(x) > 1 else rezervoar(z), [stk, meja])
    for z_ in ("ap-poln", "ap-menisk"):
        gladina_cevi(z_ + "-rez", 0, zr, H["rez_ri"], z_, gl)
    for x in (-X, X):
        gladina_cevi(f"ap-menisk{x}", x, zm, H["ri"], "ap-menisk", gl)
    tekoce("deb-poln", not_me, "deb", zr, H["pipa"])
    for x in (-X, X):                                    # telo z vbočeno gladino, da barva sega do stika s steno
        men = M.meniskus(H["ri"], theta=OMOCENJE)
        vrtenina(f"deb-menisk{x}", [(0, zm - 60), (H["ri"], zm - 60)] + [(min(r, H["ri"]), zm + h) for r, h in reversed(men)], material_debeline(LREF), 72, "deb-menisk", (x, 0, 0), kot=60)
    # ---- skala 0–50 mL na desni strani sprednje stene, vsak mL; številke (na 10 mL) nariše aplikacija
    emajl = snov("tisk-crn", (0.03, 0.03, 0.035), 0.5)
    for x in (-X, X):
        oznake_vrtenine(f"skala{x}", [(zml(v), H["ro"], 9.0 if v % 10 == 0 else 6.5 if v % 5 == 0 else 4.2) for v in range(51)], emajl, "skala", (x, 0, 0), debelina=0.45, sredina=-math.pi / 2 + 0.35)
    # ---- pipi, zamaški, elektrodi, stojalo, sonda termometra
    for x in (-X, X):
        o = valj(f"pipa-telo{x}", 6.5, 26, snov("ptfe", (0.86, 0.87, 0.88), 0.4, prosojnost=0.2), zb, (x, -13, H["pipa"]), os="y", posnetje=1.0)
        vrtenina(f"zamasek{x}", [(0, 104), (9.6, 104), (9.9, 105), (9.9, 115.6), (9.4, 116.6), (6.95, 117.2), (6.85, 126), (0, 126)], snov("guma-siva", (0.10, 0.10, 0.105), 0.7, zrnatost=0.3), 64, zb, (x, 0, 0))
    pipi("pipi-odprti", True); pipi("pipi-zaprti", False)
    elektrodi("pt", "el-pt"); elektrodi("c", "el-c")
    stojalo_hof(zb)
    sonda("sonda", zb, (7, 0, 552), (9, 0, 700), [(20, 10, 760), (60, 40, 800)])
    # ---- napajalnik in ampermeter
    psu = napajalnik12(zb, 338.0, -40.0)
    G.NAGIB = 60.0
    am = G.nagnjen("am", zb, 160.0, -66.0, "A")
    for ime, kot in (("am-20m", 75), ("am-200m", 100), ("am-10", 45)):
        G.gumb("g-" + ime, ime, am, kot)
    # ---- vodniki: + → ampermeter → anoda, katoda → −
    V3 = mathutils.Vector
    nv = V3((0, -math.sin(math.radians(G.NAGIB)), math.cos(math.radians(G.NAGIB))))
    VOD = {}
    def kabel(ime, a, ta, tk, b, tb, barva):
        a, b, ta, tb = V3(a), V3(b), V3(ta).normalized(), V3(tb).normalized()
        G.kabel("vod-" + ime, [a, a + 6 * ta] + [V3(t) for t in tk] + [b - 6 * tb, b], ta, tb, barva, "vod-" + ime); VOD[ime] = barva
    def na_elektrodi(ime, s_, barva):
        os_x = V3((0.30 * s_, -0.35, -1)).normalized(); os_z = V3((0, -1, 0.35)).normalized()
        return G.sponka(ime + "/s", "vod-" + ime, (s_ * X, 0, 91), os_x, os_z, 3.2, barva), os_x
    ny = V3((0, -1, 0))
    for vt in ("mA", "10A"):
        ime = f"plus-{vt}"
        a = G.vtic_v(f"vod-{ime}-v0", am, vt, "rdeca", "vod-" + ime)[0]
        p = psu["plus"]; valj(f"vod-{ime}-v1", 4.5, 32, snov("kabel-rdeca", G.BARVA_PVC["rdeca"], 0.4, zrnatost=0.12, merilo=600), "vod-" + ime, (p[0], p[1] - 32, p[2]), os="y", posnetje=1.2, n=24)
        x0 = a[0]
        kabel(ime, a, nv, [(x0 + 14, a[1] - 46, 30), (x0 + 60, a[1] - 62, 4), (290, -170, 2), (350, -152, 10)], (p[0], p[1] - 31, p[2]), (0, 1, 0), "rdeca")
    a0 = am["sv"]((am["vticnice"]["COM"][0], am["vticnice"]["COM"][1], 72))
    for s_, L in ((-1, "L"), (1, "D")):
        ime = f"anoda-{L}"
        c, ox = na_elektrodi(ime, s_, "rdeca")
        a = G.vtic_v(f"vod-{ime}-v0", am, "COM", "rdeca", "vod-" + ime)[0]
        tk = [(a[0] - 16, a[1] - 46, 30), (a[0] - 52, a[1] - 60, 4)] + ([(20, -140, 2), (-50, -96, 6)] if s_ < 0 else [(92, -132, 3), (68, -84, 22)])
        kabel(ime, a, nv, tk, c, -ox, "rdeca")
        ime = f"katoda-{L}"
        c, ox = na_elektrodi(ime, s_, "crna")
        p = psu["minus"]; valj(f"vod-{ime}-v1", 4.5, 32, snov("kabel-crna", G.BARVA_PVC["crna"], 0.4, zrnatost=0.12, merilo=600), "vod-" + ime, (p[0], p[1] - 32, p[2]), os="y", posnetje=1.2, n=24)
        tk = [(p[0] - 6, p[1] - 90, 14), (p[0] - 50, -190, 2), (240, -212, 2), (120, -206, 2)] + ([(10, -170, 2), (-52, -104, 6)] if s_ < 0 else [(78, -120, 4)])
        kabel(ime, (p[0], p[1] - 31, p[2]), (0, -1, 0), tk, c, -ox, "crna")
    for o in list(M.zbirka("gradnja").objects):          # gradniki so že v mreži aparata (brez njih se prizor hitreje osveži)
        bpy.data.objects.remove(o, do_unlink=True)
    # črna zaslona ob aparatu, vidna le skozi steklo in v odsevih: cevi dobijo temne robove (fotografiranje stekla na svetlem ozadju)
    crn = snov("zaslon-crn", (0.004, 0.004, 0.004), 0.9)
    for s_ in (-1, 1):
        o = kvader(f"zaslon{s_}", 1, 420, 900, crn, "studio", (s_ * 200, 110, 60))
        o.visible_camera = o.visible_shadow = o.visible_diffuse = False
    prozorne_sence(["steklo", "meja", "gladina"], 0.93)
    bpy.context.view_layer.update()

    # ---------------------------------------------------------------- pogledi in sloji
    P = Pogled("hofmann", 400, 458, 0.64, (0, 0, 0), (103, 436), visina=6.0)
    L = Pogled("lupa", 104, 150, 34 / H["mm_ml"], (X, 0, zm), (52, 75), visina=0.0)
    E = Pogled("el", 104, 92, 2.56, (X, 0, H["el"]), (52, 50), visina=6.0)
    pr = P.projekcija
    osn = ["studio", "pult", zb]
    ap = lambda s_, el="el-pt": osn + [s_, el]
    def okv(x0, z0, x1, z1, r=9.0, rob=3):
        a_, b_ = pr((x0, r, z1)), pr((x1, -r, z0))
        return (max(0, math.floor(a_[0] - rob)), max(0, math.floor(a_[1] - rob)), min(400, math.ceil(b_[0] + rob)), min(458, math.ceil(b_[1] + rob)))
    ok_ap = okv(-X - 9, 100, X + 9, H["rez_vrh"], 21)
    ok_el = okv(-X - 9, 100, X + 9, 172, 9, 2)
    sloji = [
        dict(ime="hofmann", pogled=P, vidno=ap("ap-prazen")),
        dict(ime="h-polna", pogled=P, vidno=ap("ap-poln"), izrez=ok_ap),
        dict(ime="h-debelina", pogled=P, vidno=["deb"], vrsta="debelina", izrez=ok_ap),
        dict(ime="h-menisk", pogled=P, vidno=ap("ap-menisk"), izrez=okv(-X - 9, zm - 5, X + 9, zm + 9, 9, 0)),
        dict(ime="h-menisk-debelina", pogled=P, vidno=["deb-menisk"], vrsta="debelina", izrez=okv(-X - 9, zm - 5, X + 9, zm + 9, 9, 0)),
        dict(ime="h-c", pogled=P, vidno=ap("ap-prazen", "el-c"), izrez=ok_el),
        dict(ime="h-c-polna", pogled=P, vidno=ap("ap-poln", "el-c"), izrez=ok_el),
*[dict(ime="h-" + z_, pogled=P, vidno=["studio", z_], lovilci=["pult", zb, "ap-prazen"], vrsta="prosojno", izrez=okvir_predmetov(P, [z_], 3)) for z_ in ("pipi-odprti", "pipi-zaprti")],
        dict(ime="h-skala", pogled=P, vidno=["studio", "skala"], vrsta="prosojno", izrez=okvir_predmetov(P, ["skala"], 1)),
        dict(ime="lupa", pogled=L, vidno=["studio", "pult", "ap-menisk"]),
        dict(ime="lupa-debelina", pogled=L, vidno=["deb-menisk"], vrsta="debelina"),
        dict(ime="lupa-polna", pogled=L, vidno=["studio", "pult", "ap-poln"]),
        dict(ime="lupa-polna-debelina", pogled=L, vidno=["deb"], vrsta="debelina"),
        dict(ime="lupa-prazna", pogled=L, vidno=["studio", "pult", "ap-prazen"]),
        dict(ime="el-debelina", pogled=E, vidno=["deb"], vrsta="debelina"),
    ]
    for v in ("pt", "c"):
        sloji.append(dict(ime=f"el-{v}", pogled=E, vidno=osn + ["ap-poln", "el-" + v]))
        sloji.append(dict(ime=f"el-{v}-suha", pogled=E, vidno=osn + ["ap-prazen", "el-" + v]))
    for ime in ("am-20m", "am-200m", "am-10"):
        sloji.append(dict(ime=ime, pogled=P, vidno=["studio", ime], lovilci=[zb], vrsta="prosojno", izrez=okvir_predmetov(P, [ime], 4)))
    for ime in VOD:
        sloji.append(dict(ime="vod-" + ime, pogled=P, vidno=["studio", "vod-" + ime], lovilci=["pult", zb], vrsta="prosojno", izrez=okvir_predmetov(P, ["vod-" + ime], 8)))
    meta = dict(
        poskus="elektroliza",
        sidra={
            "hofmann": dict(pult=pr((0, 0, 0))[1], xL=pr((-X, 0, 0))[0], xD=pr((X, 0, 0))[0], xS=pr((0, 0, 0))[0], nic=pr((0, 0, H["z0"]))[1], pet=pr((0, 0, zml(50)))[1], gladinaRez=pr((0, 0, zr))[1], rezVrh=pr((0, 0, H["rez_vrh"]))[1],
                            menisk=pr((0, 0, zm + VIDNI_ROB))[1], pipa=pr((0, 0, H["pipa"]))[1], konica=pr((0, 0, H["konica"]))[1], spoj=pr((0, 0, H["spoj"]))[1], zamasek=pr((0, 0, H["zamasek"]))[1], elektroda=pr((0, 0, H["el"]))[1], stik=pr((0, 0, 86))[1],
                            merilo50=[pr((0, 0, 0))[0], pr((50, 0, 0))[0]], amLcd=[pr(p) for p in am["lcd"]], amVrh=pr(am["sv"]((0, 79, 38))), am=pr((160, -66, 0)), amVticnice={k: pr(am["sv"]((v[0], v[1], 20))) for k, v in am["vticnice"].items()},
                            psuZasloni=[[pr(p) for p in z] for z in psu["zasloni"]], psuGumbi=[pr(p) for p in psu["gumbi"]], psuLucke=[pr(p) for p in psu["lucke"]], psu=pr((338, -40, 122))),
            "lupa": dict(gladina=L.projekcija((X, 0, zm))[1], vidna=L.projekcija((X, 0, zm + VIDNI_ROB))[1], levo=L.projekcija((X - H["ro"], 0, zm))[0], desno=L.projekcija((X + H["ro"], 0, zm))[0], levoZnotraj=L.projekcija((X - H["ri"], 0, zm))[0], desnoZnotraj=L.projekcija((X + H["ri"], 0, zm))[0]),
            "el": dict(elektroda=E.projekcija((X, 0, H["el"])), levo=E.projekcija((X - H["ri"], 0, H["el"]))[0], desno=E.projekcija((X + H["ri"], 0, H["el"]))[0]),
        },
        merila=dict(hofmann=0.64, vodoravno=round(P.s, 5), lupa=round(34 / H["mm_ml"], 5), el=2.56, visinaKamere=dict(hofmann=6, lupa=0, el=6)),
        aparat=dict(HOF, zPolno=Z_POLNO, vMenisk=V_MENISK, lref=LREF, menisk=round(dk(H["ri"]), 3)),
        zasloni=dict(am=[52, 24], psu=[72, 32]),
        vodniki={k: dict(barva=v, polmer=G.KRIVINE[k]) for k, v in VOD.items()},
        optika=dict(nSteklo=N_STEKLO, nVoda=N_VODA),
    )
    return dict(pogledi=[P, L, E], sloji=sloji, meta=meta)
