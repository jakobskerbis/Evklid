# Fotorealistični laboratorij: prizor poskusa lab-hitrost (hitrost kemijske reakcije). Registriran v lab_prizori.PRIZORI.
# Trije od štirih delov poskusa (četrti, magnezij v kislini, uporabi že izrisane sloje poskusa lab-kovine):
#  »marmor«: erlenmajerica 100 mL s 40 mL kisline na tehtnici 0,01 g (kot lab-co2), koščki marmorja, vata v vratu, štoparica;
#            okno »dnoM« je dno bučke s koščki, 3,2 enote/mm;
#  »tio«:    erlenmajerica na listu s črnim križem, merilni valj 10 mL s kislino, štoparica; okno »kriz« je pogled od
#            zgoraj skozi vrat in raztopino (motnost doda aplikacija, maska je sloj »kriz-maska«);
#  »p-…«:    erlenmajerica s 25 mL peroksida in katalizatorjem v istem pogledu kot lab-kovine (P in D iz prizor_kovine),
#            aplikacija jih položi čez osnovo poskusa kovine (stojalo z brizgo, bat, lestvica).
# Koščki marmorja imajo še sloj »id«: aplikacija pokaže toliko koščkov (pri prahu tolikšen kupček), kolikor mase je še ostalo.
import math
import random
import bmesh
import bpy
import mathutils
from lab_prizori import *  # noqa: F401,F403
import lab_modeli as M
from prizor_co2 import PAN_Z, LCD_T, LCD_S, tehtnica, stoparica, steklo_senca
from prizor_energija import id_barva
from prizor_kovine import KOV, kovine, lomno, visina_tabela
from prizor_slina import prozorne_sence

V_KIS, V_TIO, V_PER = 40.0, 55.0, 25.0                  # mL (MARMOR.Vkis, 50 + TIO.Vkis, PEROKSID.Vskupaj)
LREF = 40.0
ID_MIN, ID_MAX = 0.06, 0.9                              # 0 je rob stekla (popoln odboj), 1 ozadje
# koščki: rob (model), masa enega (nepravilno telo ~0,6 rob³, ocena) in število pri 5 g
MARMOR = {"veliki": dict(d=12.0, n=2), "srednji": dict(d=6.0, n=14), "mali": dict(d=3.0, n=114)}
XS = 135.0                                              # štoparica
KRIZ = dict(list=(148.0, 105.0), krak=60.0, debelina=7.0)   # list A6 s črnim križem (kraka 60 × 7 mm, ocena)
MM_KRIZ = 1.75


def kosek(ime, d, seme, mat):
    """Zdrobljen kamen: konveksna ovojnica naključnih točk v kocki z robom d, posneti robovi."""
    rnd = random.Random(seme)
    bm = bmesh.new()
    for _ in range(26):
        p = [rnd.uniform(-1, 1) for _ in range(3)]
        m_ = max(abs(c) for c in p) or 1
        bm.verts.new([c / m_ * rnd.uniform(0.86, 1.0) * d / 2 * MM for c in p])
    bmesh.ops.convex_hull(bm, input=list(bm.verts))
    bmesh.ops.delete(bm, geom=[v for v in bm.verts if not v.link_faces], context="VERTS")
    bmesh.ops.remove_doubles(bm, verts=list(bm.verts), dist=d * 0.12 * MM)
    bmesh.ops.bevel(bm, geom=list(bm.edges), offset=d * 0.03 * MM, segments=1, affect="EDGES", profile=0.6, clamp_overlap=True)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    me = bpy.data.meshes.new(ime); bm.to_mesh(me); bm.free()
    M.gladko(me, 28)
    me.materials.append(mat)
    return me


def razpored(n, d, R, seme, sredina=(0.0, 0.0)):
    """Do n leg na dnu polmera R v eni plasti, najprej pri sredini."""
    rnd = random.Random(seme)
    korak = d * 1.06
    k = int(R / korak) + 2
    l = []
    for j in range(-k, k + 1):
        for i in range(-k, k + 1):
            x = (i + 0.5 * (j % 2)) * korak; y = j * korak * 0.9
            if math.hypot(x, y) < R - d * 0.62:
                l.append((x + rnd.uniform(-0.07, 0.07) * d, y + rnd.uniform(-0.07, 0.07) * d))
    l.sort(key=lambda p: math.hypot(p[0] - sredina[0], p[1] - sredina[1]) / R + rnd.gauss(0, 0.13))
    return l[:n]


def kosek_zrno(ime, r, seme, mat, zb, kje):
    """Nepravilno zrnce prahu s polmerom ~r [mm]."""
    bm = bmesh.new(); bmesh.ops.create_icosphere(bm, subdivisions=2, radius=1.0)
    for v in bm.verts:
        d = v.co.normalized(); v.co = d * r * MM * (1 + 0.45 * mathutils.noise.noise(d * 1.6 + mathutils.Vector((seme, 0, 0))))
    me = bpy.data.meshes.new(ime); bm.to_mesh(me); bm.free(); M.gladko(me, 180)
    return M.predmet(ime, me, mat, zb, kje)


def pena_telo(rk, zmin, zmax, seme=5):
    """Pena kot plast okroglih mehurčkov (Ø 0,8–2,6 mm, spodaj manjši) ob steklu; pod njo je neprosojno jedro."""
    rnd = random.Random(seme)
    sfera = bmesh.new(); bmesh.ops.create_icosphere(sfera, subdivisions=2, radius=1.0)
    V0 = [tuple(v.co) for v in sfera.verts]; F0 = [tuple(v.index for v in f.verts) for f in sfera.faces]; sfera.free()
    celica, mreza, krogle = 3.0, {}, []
    for rmax, rmin, poskusov in ((1.3, 0.9, 9000), (0.9, 0.6, 30000), (0.6, 0.38, 80000)):   # od velikih k majhnim, da se zložijo skupaj
        for _ in range(poskusov):
            z = rnd.uniform(zmin, zmax); R = rk(z)
            if rnd.random() > R / rk(zmin + 6):
                continue
            r = rnd.uniform(rmin, rmax); a = rnd.uniform(math.pi, 2 * math.pi) if rnd.random() < 0.8 else rnd.uniform(0, math.pi)
            q = R - r; x, y = q * math.cos(a), q * math.sin(a)
            k = (int(x // celica), int(y // celica), int(z // celica))
            if any((x - u[0]) ** 2 + (y - u[1]) ** 2 + (z - u[2]) ** 2 < (0.76 * (r + u[3])) ** 2
                   for i in (-1, 0, 1) for j in (-1, 0, 1) for l in (-1, 0, 1) for u in mreza.get((k[0] + i, k[1] + j, k[2] + l), ())):
                continue
            mreza.setdefault(k, []).append((x, y, z, r)); krogle.append((x, y, z, r))
    verts, faces = [], []
    for x, y, z, r in krogle:
        n = len(verts)
        verts += [((x + r * v[0]) * MM, (y + r * v[1]) * MM, (z + r * v[2]) * MM) for v in V0]
        faces += [tuple(n + i for i in f) for f in F0]
    me = bpy.data.meshes.new("pena-mehurcki"); me.from_pydata(verts, [], faces); me.update(); M.gladko(me, 180)
    print("LAB-PENA", len(krogle), flush=True)
    return me


def hitrost():
    K = kovine()                                        # pult, luč, stojalo z brizgo (zbirka »stalno«) in pogleda P, D
    P3, D3, _ = K["pogledi"]
    steklo(); meja = steklo("meja", N_STEKLO / N_VODA); gl = steklo("gladina", N_VODA)
    emajl = snov("tisk-bel", (0.9, 0.9, 0.88), 0.5)
    FL = ERLENMAJERICE[100]
    R_, rv_, t_, Hc_ = FL["d"] / 2, FL["vrat"] / 2, FL["stena"], FL["stozec"]
    prof = [(R_ - t_ - 5, 0)] + [(R_ - t_ - 5 + 4.7 * math.cos(-math.pi / 2 + k * math.pi / 12), 5 + 4.7 * math.sin(-math.pi / 2 + k * math.pi / 12)) for k in range(1, 7)]
    prof += [(max(rv_ - t_, (R_ - (R_ - rv_) * h / Hc_) - t_), h) for h in range(6, 104)]
    VH = prostornina(prof, 101.0, 0.5)
    G = {V: visina_tabela(VH, V) for V in (V_KIS, V_TIO, V_PER)}
    rz = lambda z: R_ - (R_ - rv_) * z / Hc_

    def bucka(ime, V, zb, z0=0.0):
        r = erlenmajerica(ime, 100, G[V] if V else None, zb, (0, 0, z0))
        for Vc in (50, 75):
            hh = visina_tabela(VH, Vc) + r[3]
            oznake_vrtenine(f"{ime}-crta{Vc}", [(hh, rz(hh), 9.0)], emajl, zb, (0, 0, z0), sredina=-math.pi / 2 - 0.55)
            napis_na_valju(f"{ime}-st{Vc}", str(Vc), rz(hh), hh + 0.4, emajl, velikost=3.4, zb=zb, premik=(0, 0, z0), kot=-math.pi / 2 - 0.55 + 9.5 / rz(hh))
        napis_na_valju(f"{ime}-napis", "100 mL", rz(46), 46, emajl, velikost=4.2, zb=zb, premik=(0, 0, z0), kot=-math.pi / 2 + 0.25)
        return r
    # ================================================================ marmor na tehtnici
    lcd_t, fy_t = tehtnica("m-stalno")
    lcd_s = stoparica("ura", XS, -20.0)
    _, _, _, dno = bucka("mb-prazna", None, "m-prazna", PAN_Z)
    bucka("mb-polna", V_KIS, "m-polna", PAN_Z)
    bp = bucka("mb-pena", None, "m-pena", PAN_Z)[0]
    bp.data.materials[0] = steklo_senca()
    H_PENA = FL["h"] - 2 - dno
    pp = [(0, dno + 0.25), (R_ - t_ - 5, dno + 0.25)] + [(R_ - t_ - 5 + 4.45 * math.cos(-math.pi / 2 + k * math.pi / 12), dno + 5 + 4.45 * math.sin(-math.pi / 2 + k * math.pi / 12)) for k in range(1, 7)]
    pp += [(max(rv_ - t_, (R_ - (R_ - rv_) * h / Hc_) - t_) - 0.25, dno + h) for h in range(6, int(H_PENA))] + [(0, dno + int(H_PENA) - 1)]
    rk = lambda z: (R_ - t_ - 0.3 if z < 5 + dno else max(rv_ - t_, (R_ - (R_ - rv_) * (z - dno) / Hc_) - t_) - 0.25)
    mreza_p = pena_telo(rk, dno + 1.2, dno + H_PENA - 1)
    pena = snov("pena-mehurcek", (0.88, 0.88, 0.86), 0.3, prosojnost=0.5)
    jedro = snov("pena-jedro", (0.74, 0.75, 0.74), 0.8)
    ppj = [(max(0, r - 1.1), z + (0.6 if z < 1 + dno else 0)) for r, z in pp]
    M.predmet("mb-pena-mehurcki", mreza_p, pena, "m-pena", (0, 0, PAN_Z)); vrtenina("mb-pena-jedro", ppj, jedro, 96, "m-pena", (0, 0, PAN_Z))
    bucka("pb-pena", None, "p-pena")[0].data.materials[0] = steklo_senca()   # za povečavo dna pri peroksidu
    M.predmet("pb-pena-mehurcki", mreza_p, pena, "p-pena", (0, 0, 0)); vrtenina("pb-pena-jedro", ppj, jedro, 96, "p-pena", (0, 0, 0))
    # ---- vata: rahel kosem v vratu, sega 14 mm čez rob
    vata = snov("vata", (0.93, 0.93, 0.92), 0.95, prosojnost=0.5, zrnatost=1.0, merilo=700)
    bm = bmesh.new(); bmesh.ops.create_icosphere(bm, subdivisions=6, radius=1.0)
    for v in bm.verts:
        d = v.co.normalized()
        f = 1 + 0.05 * (math.sin(7 * d.x + 2 * d.z) + math.sin(6 * d.y - 3 * d.z) + math.sin(9 * d.z + 4 * d.x)) + 0.07 * mathutils.noise.noise(d * 6) + 0.05 * mathutils.noise.noise(d * 14) + 0.03 * mathutils.noise.noise(d * 30)
        z = d.z * f * 17
        r = math.hypot(d.x, d.y) * f * (12.2 if z > 3 else 9.2 + (z + 17) * 0.02)
        a = math.atan2(d.y, d.x)
        v.co = (min(r, rv_ - t_ - 0.15 if z < 1.5 else 99) * math.cos(a) * MM, min(r, rv_ - t_ - 0.15 if z < 1.5 else 99) * math.sin(a) * MM, z * MM)
    me = bpy.data.meshes.new("vata"); bm.to_mesh(me); bm.free(); M.gladko(me, 180)
    M.predmet("vata", me, vata, "vata", (0, 0, PAN_Z + FL["h"] - 1.0))
    bucka("mb-vata", V_KIS, "vata", PAN_Z)
    # ---- koščki marmorja na dnu
    marmor = snov("marmor", (0.84, 0.83, 0.80), 0.5, prosojnost=0.12, zrnatost=0.5, merilo=1800)
    stev = {}
    zdno = PAN_Z + dno
    for obl, Q in MARMOR.items():
        lege = [(-7.0, -8.0), (8.0, -4.0)] if obl == "veliki" else razpored(Q["n"], Q["d"], R_ - t_ - 3.0, 4, (0, -5))
        stev[obl] = len(lege)
        rnd = random.Random(9)
        mre = [(kosek(f"{obl}-{i}", Q["d"], 20 + i, marmor), kosek(f"{obl}-id-{i}", Q["d"], 20 + i, id_barva())) for i in range(9)]
        for k, (x, y) in enumerate(lege):
            i = rnd.randrange(9); rot = tuple(rnd.uniform(0, 6.28) for _ in range(3)); s_ = rnd.uniform(0.85, 1.05)
            for me, zb in zip(mre[i], (f"m-{obl}", f"m-{obl}-id")):
                o = bpy.data.objects.new(f"{zb}-{k}", me); M.zbirka(zb).objects.link(o)
                o.rotation_euler = rot; o.scale = (s_,) * 3
                zmin = min((mathutils.Euler(rot).to_matrix() @ v.co).z for v in me.vertices) * s_
                o.location = (x * MM, y * MM, (zdno + 0.05) * MM - zmin)
                o.color = (ID_MIN + (ID_MAX - ID_MIN) * (k + 0.5) / len(lege), 0, 0, 1)
    # prah 5 g: 3,7 mL pri nasipni gostoti 50 %, razlezen kupček (nasipni kot 14° v tekočini, ocena)
    Vp = 5 / 2.71 / 0.5 * 1000; tg = math.tan(math.radians(14))
    rp = (3 * Vp / (math.pi * tg)) ** (1 / 3)
    pr_ = [(0, 0.05)] + [(rp * (1 - k / 24), 0.05 + rp * tg * (k / 24) * (1 - 0.18 * (k / 24) ** 3)) for k in range(25)]
    vrtenina("m-prah", pr_, snov("marmor-prah", (0.90, 0.89, 0.87), 0.85, zrnatost=0.8, merilo=5000), 96, "m-prah", (0, 0, zdno))
    vrtenina("m-prah-id", pr_, id_barva(), 96, "m-prah-id", (0, 0, zdno)).color = (0.5, 0, 0, 1)
    # steklo z lomom brez odboja pred slojem »id« (id mora biti tam, kjer se košček vidi) in belo ozadje nad vsako mejo
    erlenmajerica("mb-lom", 100, G[V_KIS], "m-lom", (0, 0, PAN_Z)); lomno("m-lom")
    belo = svetilo("id-ozadje", (1, 1, 1), 1.0)
    for k, (sx_, sy_, sz_, p_) in enumerate(((600, 1, 600, (0, 120, -100)), (1, 500, 600, (-250, -100, -100)), (1, 500, 600, (250, -100, -100)), (600, 500, 1, (0, -100, 20)), (600, 500, 1, (0, -100, 400)))):
        kvader(f"id-stena{k}", sx_, sy_, sz_, belo, "id-ozadje", p_)
    # ================================================================ tiosulfat: križ
    L = KRIZ
    papir, crn = snov("papir", (0.86, 0.86, 0.85), 0.8), snov("tisk-crn", (0.015, 0.015, 0.018), 0.55)
    kvader("list", L["list"][0], L["list"][1], 0.12, papir, "t-stalno", (0, 0, 0.02))
    for a in (45, -45):
        o = kvader(f"krak{a}", L["krak"], L["debelina"], 0.03, crn, "t-stalno", (0, 0, 0.14)); o.rotation_euler.z = math.radians(a)
    bucka("tb-prazna", None, "t-prazna", 0.2)
    tek_t = bucka("tb-polna", V_TIO, "t-polna", 0.2)[2]
    telo("tb-telo", tek_t, LREF, "t-deb", (0, 0, 0.2))
    # merilni valj 10 mL s 5 mL kisline (ocena mer: Ø 14 × 140 mm)
    vx, vy = -92.0, -6.0
    ro, ri, h, d0 = 7.0, 5.8, 140.0, 9.0
    M._posoda("v10", [(0, 0), (17, 0), (18, 1), (18, 3), (16, 4.5), (9, 6.5), (ro, 10), (ro, h - 3), (ro + 1.2, h)], [(ri + 0.5, h - 0.3), (ri, h - 3), (ri, d0 + 2), (ri - 2, d0), (0, d0)],
              d0 + 5000 / (math.pi * ri * ri), steklo(), meja, gl, 96, "t-valj", (vx, vy, 0), lambda z: ri)
    M._posoda("v10p", [(0, 0), (17, 0), (18, 1), (18, 3), (16, 4.5), (9, 6.5), (ro, 10), (ro, h - 3), (ro + 1.2, h)], [(ri + 0.5, h - 0.3), (ri, h - 3), (ri, d0 + 2), (ri - 2, d0), (0, d0)],
              None, steklo(), meja, gl, 96, "t-valj-prazen", (vx, vy, 0), lambda z: ri)
    modra = snov("tisk-moder", (0.02, 0.10, 0.32), 0.5)
    for zb in ("t-valj", "t-valj-prazen"):
        M.oznake_valja("v10-crte" + zb, ro, [(d0 + V * 100 / (math.pi * ri * ri), 0.5 if V % 10 == 0 else 0.26) for V in range(10, 101, 2)], modra, zb, (vx, vy, 0), debelina=0.3)
        for V in (2, 4, 6, 8, 10):
            napis_na_valju(f"v10-{V}{zb}", str(V), ro, d0 + V * 1000 / (math.pi * ri * ri) + 2.4, modra, velikost=3.6, zb=zb, premik=(vx, vy, 0), kot=-math.pi / 2 + 0.55)
    # ================================================================ peroksid: 25 mL v bučki iz prizora kovine
    bucka("pb-odprta", V_PER, "p-odprta"); tek_p = bucka("pb-zaprta", V_PER, "p-zaprta")[2]
    for zb in ("p-odprta-deb", "p-zaprta-deb"):
        telo(zb + "-telo", tek_p, LREF, zb, (0, 0, 0))
    dn = KOV["dno"]
    # MnO₂: temno rjav do črn prah (0,5 g in 0,1 g; nasipna gostota ~1,5 g/mL, ocena), v kisiku se dviga, na dnu ostane kupček
    mno2 = snov("mno2", (0.022, 0.018, 0.016), 0.9, zrnatost=0.9, merilo=6000)
    for g, n in ((0.5, "mno2_05"), (0.1, "mno2_01")):
        V = g / 1.5 * 1000; tg = math.tan(math.radians(16)); r = (3 * V / (math.pi * tg)) ** (1 / 3)
        vrtenina(f"pk-{n}", [(0, 0.03)] + [(r * (1 - k / 16), 0.03 + r * tg * (k / 16) * (1 - 0.2 * (k / 16) ** 3)) for k in range(17)], mno2, 64, f"pk-{n}", (0, -4, dn))
        rnd = random.Random(2)
        for k in range(110 if g > 0.3 else 55):                      # raztresena drobna zrnca okoli kupčka
            a, q = rnd.uniform(-0.3, math.pi + 0.3), r * (1 + abs(rnd.gauss(0, 0.16)))   # spredaj bi jih rob dna raztegnil v črte
            d_ = rnd.uniform(0.08, 0.26)
            o = kosek_zrno(f"pk-{n}-{k}", d_, k, mno2, f"pk-{n}", (min(q, 24) * math.cos(a), -4 + min(q, 20) * math.sin(a), dn + 0.6 * d_))
    # KI: beli kristali ~1,5 mm (0,5 g = 0,16 cm³)
    ki = snov("ki", (0.93, 0.93, 0.93), 0.2, prosojnost=0.35)
    rnd = random.Random(6)
    for k, (x, y) in enumerate(razpored(42, 1.9, 13.0, 3)):
        o = kvader(f"pk-ki-{k}", 1.5, 1.5, 1.5, ki, "pk-ki", (x, y - 5, dn + 0.05), posnetje=0.12, seg=1); o.rotation_euler.z = rnd.uniform(0, 1.6)
    # krompir: kocke ~10 mm (5 g = 4,6 cm³) ali nariban v trske 2 × 1,5 × 13 mm; surov rumenkast, kuhan steklast in bled
    surov = snov("krompir", (0.86, 0.72, 0.40), 0.42, prosojnost=0.45, zrnatost=0.35, merilo=2500)
    kuhan = snov("krompir-kuhan", (0.90, 0.84, 0.62), 0.35, prosojnost=0.7, zrnatost=0.2, merilo=1800)
    for ime, mat, mehko in (("krompir", surov, 0.35), ("krompirKuhan", kuhan, 2.0)):
        for k, (x, y, a) in enumerate(((-15, -7, 0.3), (-3, -13, -0.5), (9.5, -11, 0.2), (18, 1, 0.9), (1, 3, 1.2))):
            o = kvader(f"pk-{ime}-{k}", 9.8, 9.6, 9.4, mat, f"pk-{ime}", (x, y, dn + 0.05), posnetje=mehko); o.rotation_euler.z = a
    rnd = random.Random(12)
    for k in range(118):
        a, q = rnd.uniform(0, 6.28), 21 * math.sqrt(rnd.random())
        o = kvader(f"pk-nar-{k}", 13 * rnd.uniform(0.6, 1.1), 2.0, 1.5, surov, "pk-krompirNariban", (q * math.cos(a) * 0.85, q * math.sin(a) * 0.85 - 1, dn + 0.2 + rnd.random() ** 1.3 * 6.2 * (1 - (q / 26) ** 2)), posnetje=0.3, seg=2)
        o.rotation_euler = (rnd.uniform(-0.3, 0.3), rnd.uniform(-0.28, 0.28), rnd.uniform(0, 6.28))
    # jetra: 1 g v treh koščkih (~7 × 7 × 6 mm)
    jet = snov("jetra", (0.15, 0.028, 0.018), 0.42, prosojnost=0.12, lak=0.12, zrnatost=0.35, merilo=1100)
    jetk = snov("jetra-kuhana", (0.27, 0.17, 0.11), 0.55, prosojnost=0.05, zrnatost=0.6, merilo=1500)
    for ime, mat in (("jetra", jet), ("jetraKuhana", jetk)):
        for k, (x, y, a) in enumerate(((-9, -8, 0.4), (2, -13, -0.3), (11, -5, 1.1))):
            bm = bmesh.new(); bmesh.ops.create_icosphere(bm, subdivisions=5, radius=1.0)
            for v in bm.verts:                                       # narezan košček: zaobljen kvader z neravno površino
                d = v.co.normalized()
                f = (abs(d.x) ** 5 + abs(d.y) ** 5 + abs(d.z) ** 5) ** -0.2 * (1 + 0.28 * mathutils.noise.noise(d * 1.5 + mathutils.Vector((3 * k, 3, 1))) + 0.05 * mathutils.noise.noise(d * 6))
                v.co = (d.x * f * 4.6 * MM, d.y * f * 3.9 * MM, d.z * f * 2.9 * MM)
            me = bpy.data.meshes.new(f"pk-{ime}-m{k}"); bm.to_mesh(me); bm.free(); M.gladko(me, 180)
            o = M.predmet(f"pk-{ime}-{k}", me, mat, f"pk-{ime}", (x, y, dn + 3.0)); o.rotation_euler.z = a
    prozorne_sence(["steklo", "meja", "gladina"], 0.93)                   # snov za steklom je osvetljena kot v resnici (brez kavstik)
    bpy.context.view_layer.update()

    # ---------------------------------------------------------------- pogledi in sloji
    A = Pogled("marmor", 400, 300, 1.0, (0, 0, 0), (120, 276), visina=8.0)
    Dm = Pogled("dnoM", 200, 92, 3.2, (0, -4, zdno), (100, 72), visina=8.0)
    B = Pogled("tio", 400, 300, 1.0, (0, 0, 0), (120, 268), visina=14.0)
    C = Pogled("kriz", 150, 150, MM_KRIZ, (0, 0, 0), (75, 75), visina=90.0)
    pa, pd, pb, pc, p3 = A.projekcija, Dm.projekcija, B.projekcija, C.projekcija, P3.projekcija

    def okvir(Pg, x0, z0, x1, z1, y=0.0, rob=3):
        a_, b_ = Pg.projekcija((x0, y, z1)), Pg.projekcija((x1, -y, z0))
        return (max(0, math.floor(a_[0] - rob)), max(0, math.floor(a_[1] - rob)), min(Pg.W, math.ceil(b_[0] + rob)), min(Pg.H, math.ceil(b_[1] + rob)))
    osM = ["studio", "pult", "m-stalno", "ura"]
    osT = ["studio", "pult", "t-stalno", "ura"]
    osP = ["studio", "pult", "stalno"]
    ok_b = okvir(A, -R_ - 2, PAN_Z - 1, R_ + 2, PAN_Z + FL["h"] + 2, y=R_)
    ok_d = okvir(A, -R_ - 1, PAN_Z - 1, R_ + 1, PAN_Z + 22, y=R_)
    ok_v = okvir(A, -16, PAN_Z + FL["h"] - 22, 16, PAN_Z + FL["h"] + 19, y=8)
    ok_t = okvir(B, -R_ - 4, 0, R_ + 4, FL["h"] + 2, y=R_)
    ok_w = okvir(B, vx - 20, 0, vx + 20, h + 2, y=20)
    ok_p = (0, 172, 112, 276)                           # bučka z začetkom cevke; naprej (brizga, senca) je slika poskusa kovine
    ok_pd = okvir(P3, -R_ - 2, -2, R_ + 2, 20, y=R_)
    sloji = [
        dict(ime="marmor", pogled=A, vidno=osM + ["m-prazna"]),
        dict(ime="m-polna", pogled=A, vidno=osM + ["m-polna"], izrez=ok_b),
        dict(ime="m-pena", pogled=A, vidno=osM + ["m-pena"], izrez=ok_b),
        dict(ime="m-vata", pogled=A, vidno=osM + ["vata"], izrez=ok_v),
        dict(ime="dnoM", pogled=Dm, vidno=osM + ["m-polna"]),
        dict(ime="dnoM-pena", pogled=Dm, vidno=osM + ["m-pena"]),
    ]
    for obl in list(MARMOR) + ["prah"]:
        for pre, Pg, iz in (("m", A, ok_d), ("dnoM", Dm, None)):
            for id_ in (False, True):
                sl = dict(ime=f"{pre}-{obl}" + ("-id" if id_ else ""), pogled=Pg, vidno=(["m-lom", f"m-{obl}-id", "id-ozadje"] if id_ else osM + ["m-polna", f"m-{obl}"]))
                if id_:
                    sl["vrsta"] = "debelina"
                if iz:
                    sl["izrez"] = iz
                sloji.append(sl)
    sloji += [
        dict(ime="tio", pogled=B, vidno=osT + ["t-prazna", "t-valj"]),
        dict(ime="t-polna", pogled=B, vidno=osT + ["t-polna", "t-valj"], izrez=ok_t),
        dict(ime="t-debelina", pogled=B, vidno=["t-deb"], vrsta="debelina", izrez=ok_t),
        dict(ime="t-valj-prazen", pogled=B, vidno=osT + ["t-prazna", "t-valj-prazen"], izrez=ok_w),
        dict(ime="kriz", pogled=C, vidno=osT + ["t-polna"]),
        dict(ime="kriz-prazen", pogled=C, vidno=osT + ["t-prazna"]),
        dict(ime="kriz-maska", pogled=C, vidno=["t-deb"], vrsta="debelina"),
        dict(ime="p-odprta", pogled=P3, vidno=osP + ["p-odprta", "sonda-n"], izrez=ok_p),
        dict(ime="p-odprta-debelina", pogled=P3, vidno=["p-odprta-deb"], vrsta="debelina", izrez=ok_p),
        dict(ime="p-zaprta", pogled=P3, vidno=osP + ["p-zaprta", "sonda-r", "zamasek"], izrez=ok_p),
        dict(ime="p-zaprta-debelina", pogled=P3, vidno=["p-zaprta-deb"], vrsta="debelina", izrez=ok_p),
        dict(ime="dnoP", pogled=D3, vidno=osP + ["p-zaprta", "sonda-r", "zamasek"]),
        dict(ime="dnoP-pena", pogled=D3, vidno=osP + ["p-pena", "sonda-r", "zamasek"]),
        dict(ime="dnoP-debelina", pogled=D3, vidno=["p-zaprta-deb"], vrsta="debelina"),
    ]
    for kat in ("mno2_05", "mno2_01", "ki", "krompir", "krompirNariban", "krompirKuhan", "jetra", "jetraKuhana"):
        sloji.append(dict(ime=f"p-{kat}", pogled=P3, vidno=osP + ["p-zaprta", "sonda-r", "zamasek", f"pk-{kat}"], izrez=ok_pd))
        sloji.append(dict(ime=f"dnoP-{kat}", pogled=D3, vidno=osP + ["p-zaprta", "sonda-r", "zamasek", f"pk-{kat}"]))
    polmer = [[h_, round(max(rv_ - t_, (R_ - (R_ - rv_) * h_ / Hc_) - t_), 2)] for h_ in range(0, 106, 5)]
    m20 = lambda pr: [pr((0, 0, 0))[0], pr((20, 0, 0))[0]]
    meta = dict(
        poskus="hitrost",
        sidra={
            "marmor": dict(pult=pa((0, 0, 0))[1], merilo20=m20(pa), buckaDno=pa((0, 0, zdno)), kup=pa((0, -5, zdno)), kos1=pa((-7, -8, zdno)), buckaVrh=pa((0, 0, PAN_Z + FL["h"])), tehtnica=pa((0, fy_t, 0)), stoparica=pa((XS, -30, 0)),
                           lcdTehtnica=[pa(t) for t in lcd_t], lcdStoparica=[pa(t) for t in lcd_s]),
            "dnoM": dict(dno=pd((0, 0, zdno)), kup=pd((0, -5, zdno)), kos1=pd((-7, -8, zdno))),
            "tio": dict(pult=pb((0, 0, 0))[1], merilo20=m20(pb), buckaDno=pb((0, 0, 0.2 + dno)), buckaVrh=pb((0, 0, FL["h"])), valj=pb((vx, vy - 18, 0)), stoparica=pb((XS, -30, 0)), list=pb((0, -L["list"][1] / 2, 0)),
                        lcdStoparica=[pb(t) for t in lcd_s]),
            "kriz": dict(sredina=pc((0, 0, 0)), polmer=round(MM_KRIZ * R_, 3), vrat=round(MM_KRIZ * (rv_ - t_), 3)),
            "p": dict(pult=p3((0, 0, 0))[1], os=p3((0, 0, 0))[0], buckaDno=p3((0, 0, dno))[1], buckaVrh=p3((0, 0, FL["h"]))[1], dno=D3.projekcija((0, 0, dno))),
        },
        merila=dict(marmor=1.0, dnoM=3.2, tio=1.0, kriz=MM_KRIZ, p=0.8, dnoP=3.2, visinaKamere=dict(marmor=8, dnoM=8, tio=14, kriz=90, p=8, dnoP=8), vodoravno=dict(marmor=round(A.s, 5), dnoM=round(Dm.s, 5), dnoP=round(D3.s, 5), tio=round(B.s, 5))),
        bucka=dict(dno=dno, visina=FL["h"], VodH=VH, lref=LREF, polmer=polmer, penaMm=int(H_PENA) - 1, gladina={str(int(V)): round(g, 3) for V, g in G.items()}),
        marmor=dict(kosci={k: dict(d=v["d"], n=stev[k]) for k, v in MARMOR.items()}, masa=5.0, idMin=ID_MIN, idMax=ID_MAX, prah=dict(polmer=round(rp, 2), V=round(Vp, 1))),
        zasloni=dict(tehtnica=list(LCD_T), stoparica=list(LCD_S)), kriz=dict(KRIZ, list=list(KRIZ["list"])),
        optika=dict(nSteklo=N_STEKLO, nVoda=N_VODA, kapilarnaMm=KAPILARNA),
    )
    return dict(pogledi=[A, Dm, B, C, P3, D3], sloji=sloji, meta=meta)
