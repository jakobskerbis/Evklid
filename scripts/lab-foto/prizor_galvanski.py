# Fotorealistični laboratorij: prizor »galvanski« (lab-galvanski, public/sim/lab-elektrokemija.js: labGalvanski; model
# lab-model-elektrokemija.js: GalvanBench, KOVINE, SOLI, BREME). Dve čaši z elektrodama, solni most (moker ali suh trak
# papirja, U-cev z agarjem), voltmeter in po izbiri porabnik z ampermetrom. Kovina, oksidna plast, prevleka, barva
# raztopine, vezava, lega gumbov in odčitka pridejo iz motorja (public/sim/foto-galvanski.js), slike so podlaga.
# Mere (mm): čaši 100 mL nizki (ISO 3819, Ø 50 × 70; CASA100), gladina 39 nad notranjim dnom (risba: 4,1 cm nad pultom);
# elektroda 15 × 90 × 1 (risba: trak 1,5 cm × 9 cm), stoji na dnu in je naslonjena na zadnji rob čaše; trak papirja
# 10 × 0,3; U-cev Ø 8 (steno polni agar); multimeter 82 × 158 × 38 kot v prizoru »krog«, na zadnji nogici (45°);
# krokodilska sponka 50, vodnik Ø 3, vtič 4 mm; upornik 0,5 W 9,0 × Ø 3,3; LED Ø 5; motorček Ø 24 × 30 (ocena).
import math
import bpy
import mathutils
import lab_modeli as M
from lab_modeli import MM, CASA100, N_STEKLO, N_VODA, kvader, valj, vrtenina, cev, snov, kovina, svetilo, casa, \
    oznake_vrtenine, napis_na_valju, multimeter, gumb_multimetra, upornik
from lab_prizori import Pogled, studio, okvir_predmetov, telo
from prizor_prevodnost import krokodilka, kabel, ploscica, prozorne_sence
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
UPORI = {"R100": 100, "R1k": 1000, "R10k": 10000, "R100k": 100000}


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
    # senca elektrode na pultu (elektroda sama je za kamero nevidna)
    o = elektroda("senca-el", emajl, "senca-el"); o.visible_camera = False

    # ---- solni most
    moker = snov("papir-moker", (0.70, 0.67, 0.58), 0.25, lak=0.35, zrnatost=0.25, merilo=2200)
    suh = snov("papir-suh", (0.90, 0.89, 0.85), 0.9, zrnatost=0.35, merilo=2200)
    agar = snov("agar-v-steklu", (0.80, 0.81, 0.77), 0.35, lak=1.0, sijaj=0.5)
    trak_papirja("most-papir", moker, "most-papir"); trak_papirja("most-suh", suh, "most-suh"); ucev("most-ucev", agar, "most-ucev")
    trak_papirja("mk-trak", beli, "mk-trak"); ucev("mk-ucev", beli, "mk-ucev")
    # potopljena dela mostu (barva raztopine pred njim)
    trak_papirja("potop-trak", mp, "potop-trak"); ucev("potop-ucev", mp, "potop-ucev")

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
    def zgoraj(ime, i, barva):          # sponka voltmetra na vrhu elektrode
        return mathutils.Vector(krokodilka(ime + "/s", "vod-" + ime, tocka_el(i, 0, EL["l"] - 2.5, -EL["d"] / 2), os_el, nor, EL["d"], barva))
    def stransko(ime, i, barva):        # sponka porabnika na zunanjem robu elektrode
        s_ = 1 if i else -1
        ox = math.cos(0.5) * mathutils.Vector((s_, 0, 0)) + math.sin(0.5) * os_el   # 29° navzgor, da kabel ne visi čez rob čaše
        return mathutils.Vector(krokodilka(ime + "/s", "vod-" + ime, tocka_el(i, s_ * (EL["w"] / 2 - 3.5), EL["l"] - 9.0, -EL["d"] / 2), ox, nor, EL["d"], barva)), ox
    tla = lambda x, y: (x, y, 1.6)
    for i, stran in enumerate("LD"):
        for barva in ("rdeca", "crna"):
            ime = f"vm-{stran}-{barva}"
            k = zgoraj(ime, i, barva)
            j = "V" if barva == "rdeca" else "COM"
            q = vtic_v(f"vod-{ime}-v", vm, j, barva, "vod-" + ime)
            dx = 0 if barva == "crna" else 7
            konec = [tla(60 + dx, -22), tla(74 + dx, -56), tla(100 + dx, -70 - 0.3 * dx), (q[1][0] - 12, q[1][1] - 12, 9), (q[1][0] - 1, q[1][1] - 7, q[1][2] - 9), q[1], q[0]]
            if i == 0:
                zac = [tuple(k), tuple(k + 12 * os_el), (k.x + 22, k.y + 14, k.z + 22), (k.x + 62, k.y + 24, k.z + 24), (k.x + 110, k.y + 26, k.z + 6), (k.x + 146, k.y + 16, 84), (44 + dx, 28, 26), tla(52 + dx, 10)]
            else:
                zac = [tuple(k), tuple(k + 10 * os_el), (k.x + 16, k.y + 8, k.z + 14), (k.x + 38, k.y + 6, k.z - 6), (36 + dx, 24, 60), (46 + dx, 14, 14), tla(53 + dx, 2)]
            kabel("vod-" + ime, zac + konec, barva, "vod-" + ime); VOD[ime] = barva
    # Porabnik: tok teče od + (rdeči pol) skozi ampermeter (mA → COM); do vtičnice mA so vodniki rdeči, za COM črni.
    #   rdeča leva:  leva (+) → porabnik → mA → COM → desna (−)
    #   rdeča desna: desna (+) → mA → COM → porabnik → leva (−)
    def iz_vtica(q, sx, sy=-1.0):      # kabel izstopi iz navpičnega vtiča navzgor in se v loku (r ~9 mm) prevesi na pult
        x, y, z = q[0]
        return [(x, y, z), (x, y, z + 7), (x + 4 * sx, y + 2 * sy, z + 13), (x + 11 * sx, y + 6 * sy, z + 12), (x + 18 * sx, y + 13 * sy, z - 6), (x + 24 * sx, y + 22 * sy, 12)]
    for barva in ("rdeca", "crna"):
        ime = f"br-L-{barva}"
        k, ox = stransko(ime, 0, barva)
        q = vtic_z(f"vod-{ime}-v", vh, barva, "vod-" + ime)
        x, y, z = q[0]      # kratek kabel visi v zraku od sponke do vtiča na ploščici
        kabel("vod-" + ime, [tuple(k), tuple(k + 9 * ox), (k.x - 13, k.y + 14, k.z + 4), (k.x - 15, 80, 90), (k.x - 11, 135, 75), (k.x + 1, 190, 68), (x - 15, y - 24, z + 19), (x - 5, y - 7, z + 19), (x, y, z + 9), (x, y, z)], barva, "vod-" + ime); VOD[ime] = barva
        ime = f"br-am-{barva}"
        q = vtic_z(f"vod-{ime}-v0", iz, barva, "vod-" + ime)
        r = vtic_v(f"vod-{ime}-v1", am, "mA" if barva == "rdeca" else "COM", barva, "vod-" + ime)
        kabel("vod-" + ime, iz_vtica(q, 1.0) + [tla(-32, 214), tla(-14, 192), tla(2, 180), (r[1][0] - 11, r[1][1] - 14, 8), (r[1][0] - 1, r[1][1] - 7, r[1][2] - 9), r[1], r[0]], barva, "vod-" + ime); VOD[ime] = barva
        ime = f"br-D-{barva}"
        k, ox = stransko(ime, 1, barva)
        r = vtic_v(f"vod-{ime}-v", am, "mA" if barva == "rdeca" else "COM", barva, "vod-" + ime)
        d = r[1][0] - 24.0
        kabel("vod-" + ime, [tuple(k), tuple(k + 8 * ox), (k.x + 13, k.y + 12, k.z + 4), (k.x + 26 + d / 2, k.y + 32, 88), (k.x + 34 + d, k.y + 58, 56), (k.x + 32 + d, k.y + 84, 26), (k.x + 21 + d, k.y + 102, 7), (r[1][0] + 11, r[1][1] - 24, 6),
                             (r[1][0] + 3, r[1][1] - 16, 24), (r[1][0], r[1][1] - 8, r[1][2] - 11), r[1], r[0]], barva, "vod-" + ime); VOD[ime] = barva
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
             dict(ime="el-senca", pogled=E, vidno=["studio", "senca-el"], lovilci=["pult"], vrsta="prosojno", izrez=ok(["mk-el"], 46)),
             dict(ime="el-potop", pogled=E, vidno=["lom-casa", "potop-el"], vrsta="debelina", izrez=ok_e, crno=True)]
    for k in KOV:
        for v in ("", "-oks"):
            sloji.append(dict(ime=f"el-{k}{v}", pogled=E, vidno=["studio", "lom-casa", f"el-{k}{v}"], lovilci=["pult"], vrsta="prosojno", prozornoSteklo=True, maska=["lom-casa", "mk-el"], izrez=ok_e))
    sloji.append(dict(ime="el-bela", pogled=E, vidno=["studio", "lom-casa", "el-bela"], lovilci=["pult"], vrsta="prosojno", prozornoSteklo=True, maska=["lom-casa", "mk-el"], izrez=ok_e))
    for m_, mk in (("papir", "trak"), ("suh", "trak"), ("ucev", "ucev")):
        sloji.append(dict(ime="most-" + m_, pogled=E, vidno=["studio", "lom-casa", "lom-casi", "most-" + m_], lovilci=["pult"], vrsta="prosojno", prozornoSteklo=True, maska=["lom-casa", "lom-casi", "mk-" + mk], izrez=ok(["mk-" + mk], 8)))
    for mk in ("trak", "ucev"):
        sloji.append(dict(ime="potop-" + mk, pogled=E, vidno=["lom-casa", "lom-casi", "potop-" + mk], vrsta="debelina", crno=True, izrez=ok(["mk-" + mk], 8)))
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
        vodniki={k: dict(barva=v) for k, v in VOD.items()},
        optika=dict(nSteklo=N_STEKLO, nVoda=N_VODA),
    )
    return dict(pogledi=[E], sloji=sloji, meta=meta)
