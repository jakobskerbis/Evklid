# Fotorealistični laboratorij: prizor poskusa lab-slina (amilaza iz sline razgrajuje škrob). Registriran v
# lab_prizori.PRIZORI. Na pultu: šest čaš 100 mL z vodo (kopeli; v prvi je led), v vsaki alkoholni termometer in
# epruveta 16 × 160 mm s škrobovico, naslonjena na zadnji rob čaše; desno štoparica in kapalna steklenička z jodovico.
# Pred čašami (tik pod spodnjim robom okna »slina«) leži porcelanasta ploščica s šestimi vdolbinami v vrsti in ob njej
# kapalka; okno »ploscica« ju pokaže od bliže in bolj od zgoraj, vsaka vdolbina je točno pod svojo epruveto.
# Iz modela (public/sim/lab-model-indikatorji.js, public/sim/foto-slina.js) aplikacija doda: motnost škrobovice
# (prelivanje med izrisi s 0, 1 in 5 % škroba), barvo vsake kapljice (Beer–Lambert) in čas na štoparici.
import math
import random
import bmesh
import bpy
import mathutils
from lab_prizori import *  # noqa: F401,F403  (Pogled, studio, material_debeline, okvir_predmetov, modeli)
import lab_modeli as M
from prizor_prevodnost import prozorne_sence

KAMERA = 33.0                                   # ° nad vodoravnico
TEMPERATURE = (0, 20, 37, 37, 70, 37)           # °C, vrstni red EPRUVETE v modelu
X = [-182.0 + 58.0 * i for i in range(6)]       # osi čaš
V_PREJ, V_POTEM = 5.0, 6.0                      # mL: 5 mL škrobovice, nato + 1 mL razredčene sline
GLADINA_K = 50.0                                # mm vode nad notranjim dnom kopeli (~90 mL)
MU = 0.13                                      # sipanje 1 % škrobovice [1/mm] (ocena: v epruveti vidno motna)
# Ploščica: vdolbina Ø 21 × 7 mm (Flinn Scientific, Spot Plates Porcelain). Kataloške ploščice imajo vdolbine v več
# vrstah (npr. 3 × 4); ena vrsta s šestimi, zunanje mere in razmik so ocena, da je vsaka vdolbina pod svojo epruveto.
MERILO, MERILO_P = 0.9, 1.7                     # enot risbe na mm v oknih »slina« in »ploscica«
KAMERA_P = 60.0                                 # ° nad vodoravnico, okno »ploscica«
PLOSCICA = dict(sirina=186.0, globina=41.0, visina=12.0, vdolbina=21.0, globinaVdolbine=7.0, razmikX=round(58.0 * MERILO / MERILO_P, 4))
V_KAPLJA = 0.6                                  # mL v vdolbini: nekaj kapljic jodovice in vzorec (ocena)
PX, PY = X[0] + 145.0, -122.0                          # sredina ploščice
TERMO = dict(d=4.6, l=140.0, nic=50.0, mmNaK=0.8)    # tanek alkoholni termometer: 0 °C 50 mm od konca bučke (ocena)
LCD = (46.0, 20.0)
Z0 = 2.0                                        # debelina temne silikonske podloge pod čašami (motnost je na njej vidna)


# ---------------------------------------------------------------- materiali
def sipanje(ime, mu, barva=(1, 1, 1), g=0.6):
    """Motna tekočina ali led z mehurčki: prozorna meja in sipanje v prostornini (koeficient mu na mm)."""
    m = bpy.data.materials.get(ime)
    if m:
        return m
    m, nt, out = M._mat(ime)
    t = nt.nodes.new("ShaderNodeBsdfTransparent")
    v = nt.nodes.new("ShaderNodeVolumeScatter")
    v.inputs["Color"].default_value = tuple(barva) + (1,); v.inputs["Density"].default_value = mu / MM; v.inputs["Anisotropy"].default_value = g
    nt.links.new(t.outputs[0], out.inputs["Surface"]); nt.links.new(v.outputs[0], out.inputs["Volume"])
    return m


def material_kapljice(lref_mm):
    """Kot material_debeline, le da se žarek na gladini kapljice lomi (kamera gleda poševno, zato je pot krajša in bolj
    enakomerna kot naravnost); na porcelanu (bel izvor) se konča."""
    m, nt, out = M._mat("debelina-kapljice")
    b = nt.nodes.new("ShaderNodeBsdfRefraction"); M._nastavi(b, Roughness=0.0, IOR=N_VODA)
    v = nt.nodes.new("ShaderNodeVolumeAbsorption")
    v.inputs["Color"].default_value = (0, 0, 0, 1); v.inputs["Density"].default_value = 1.0 / (lref_mm * MM)
    nt.links.new(b.outputs[0], out.inputs["Surface"]); nt.links.new(v.outputs[0], out.inputs["Volume"])
    return m


def gladina_z_luknjami(ime, epruveta_o, led):
    """Gladina kopeli (zrak–voda), ki je znotraj epruvete in kosov ledu ni (tam mejne ploskve že nosita predmeta)."""
    m, nt, out = M._mat(ime)
    gl = nt.nodes.new("ShaderNodeBsdfGlass"); M._nastavi(gl, Roughness=0.0, IOR=N_VODA)
    tr = nt.nodes.new("ShaderNodeBsdfTransparent"); mx = nt.nodes.new("ShaderNodeMixShader")
    lp = nt.nodes.new("ShaderNodeLightPath")

    def mat(op, a, b=None):
        n = nt.nodes.new("ShaderNodeMath"); n.operation = op
        for i, v in enumerate((a, b)):
            if v is None:
                continue
            if isinstance(v, (int, float)):
                n.inputs[i].default_value = v
            else:
                nt.links.new(v, n.inputs[i])
        return n.outputs[0]

    def osi(o):
        tc = nt.nodes.new("ShaderNodeTexCoord"); tc.object = o
        sp = nt.nodes.new("ShaderNodeSeparateXYZ"); nt.links.new(tc.outputs["Object"], sp.inputs[0])
        return sp.outputs
    x, y, _ = osi(epruveta_o)
    r2 = mat("ADD", mat("MULTIPLY", x, x), mat("MULTIPLY", y, y))
    znotraj = mat("LESS_THAN", r2, (EPRUVETA["d"] / 2 * MM) ** 2)
    for o, (a, b, c) in led:
        vs = [mat("POWER", mat("ABSOLUTE", mat("DIVIDE", q, d * MM)), 4.0) for q, d in zip(osi(o), (a, b, c))]
        znotraj = mat("MAXIMUM", znotraj, mat("LESS_THAN", mat("ADD", mat("ADD", vs[0], vs[1]), vs[2]), 1.0))
    znotraj = mat("MAXIMUM", znotraj, lp.outputs["Is Shadow Ray"])
    nt.links.new(znotraj, mx.inputs[0]); nt.links.new(gl.outputs[0], mx.inputs[1]); nt.links.new(tr.outputs[0], mx.inputs[2])
    nt.links.new(mx.outputs[0], out.inputs["Surface"])
    return m


# ---------------------------------------------------------------- epruveta, naslonjena nazaj
class Lega:
    """Os epruvete v ravnini yz: središče polkrogle C, nagib nazaj L. Višina točke na osi a mm od spodnje točke."""
    def __init__(self, x, yc, zc, L, nihaj=0.0):
        self.C = mathutils.Vector((x, yc, zc)); self.L = L
        self.R = mathutils.Matrix.Rotation(nihaj, 4, "Y") @ mathutils.Matrix.Rotation(-L, 4, "X")
        r = EPRUVETA["d"] / 2
        self.M = mathutils.Matrix.Translation(self.C * MM) @ self.R @ mathutils.Matrix.Translation(mathutils.Vector((0, 0, -r * MM)))

    def svet(self, p):
        return tuple(v / MM for v in self.M @ (mathutils.Vector(p) * MM))


def prerezi(me, M4, z):
    """Razdeli mrežo z vodoravno ravnino z (mm, svet)."""
    inv = M4.inverted()
    bm = bmesh.new(); bm.from_mesh(me)
    no = (inv.to_3x3() @ mathutils.Vector((0, 0, 1))).normalized()
    bmesh.ops.bisect_plane(bm, geom=list(bm.verts) + list(bm.edges) + list(bm.faces), dist=1e-7, plane_co=inv @ mathutils.Vector((0, 0, z * MM)), plane_no=no)
    bm.to_mesh(me); bm.free()


def epruveta_v_kopeli(ime, lega, h, z_kopel, zb):
    """Epruveta s tekočino h mm nad notranjim dnom (po osi), pod gladino kopeli z_kopel. Mejne ploskve: zunaj zrak–steklo
    ali voda–steklo, znotraj steklo–tekočina ali steklo–zrak; gladina je vodoravna elipsa z meniskom."""
    r, ri, t = EPRUVETA["d"] / 2, EPRUVETA["d"] / 2 - EPRUVETA["stena"], EPRUVETA["stena"]
    o, _, _, _ = epruveta(ime, None, zb, (0, 0, 0), n=96)
    me = o.data
    z_gl = lega.svet((0, 0, t + h))[2]
    men = meniskus(ri)
    z_st = z_gl + men[-1][1]
    prerezi(me, lega.M, z_kopel); prerezi(me, lega.M, z_st)
    o.matrix_world = lega.M
    for m in (steklo("steklo-voda", N_STEKLO / N_VODA), steklo("meja", N_STEKLO / N_VODA)):
        me.materials.append(m)
    for p in me.polygons:
        c = p.center; rr = math.hypot(c.x, c.y) / MM; zz = c.z / MM
        zunaj = rr > (r + ri) / 2 if zz > r else math.dist((c.x / MM, c.y / MM, zz), (0, 0, r)) > (r + ri) / 2
        zs = (lega.M @ c).z / MM
        if zunaj:
            p.material_index = 1 if zs < z_kopel else 0
        else:
            p.material_index = 2 if zs < z_st else 0
    # gladina: točke (ρ, φ) v valju epruvete, dvignjene po meniskusu
    R3 = lega.M.to_3x3(); os_ = R3 @ mathutils.Vector((0, 0, 1))
    n = 96

    def tocka(ro, fi, z):
        a = lega.M @ mathutils.Vector((ro * math.cos(fi) * MM, ro * math.sin(fi) * MM, 0))
        return a + os_ * ((z * MM - a.z) / os_.z)
    bm = bmesh.new()
    vrh = bm.verts.new(tocka(0, 0, z_gl)); obroci = []
    for ro, dz in men[1:]:
        obroci.append([bm.verts.new(tocka(ro, 2 * math.pi * k / n, z_gl + dz)) for k in range(n)])
    for k in range(n):
        bm.faces.new((vrh, obroci[0][k], obroci[0][(k + 1) % n]))
        for a, b in zip(obroci, obroci[1:]):
            bm.faces.new((a[k], b[k], b[(k + 1) % n], a[(k + 1) % n]))
    me2 = bpy.data.meshes.new(ime + "-gl"); bm.to_mesh(me2); bm.free(); gladko(me2, 60)
    predmet(ime + "-gl", me2, steklo("gladina", N_VODA), zb)
    return o, z_gl


def telo_v_epruveti(ime, lega, h, mat, zb):
    """Zaprto telo tekočine (za sipanje), 0,04 mm znotraj stene in pod gladino."""
    ri, t, r = EPRUVETA["d"] / 2 - EPRUVETA["stena"], EPRUVETA["stena"], EPRUVETA["d"] / 2
    rn = ri - 0.04; n = 64
    z_gl = lega.svet((0, 0, t + h))[2] - 0.04
    R3 = lega.M.to_3x3(); os_ = R3 @ mathutils.Vector((0, 0, 1))
    bm = bmesh.new()
    dno = bm.verts.new(lega.M @ mathutils.Vector((0, 0, (r - rn) * MM))); obroci = []
    for i in range(1, 13):
        a = i * math.pi / 24
        obroci.append([bm.verts.new(lega.M @ mathutils.Vector((rn * math.sin(a) * math.cos(f) * MM, rn * math.sin(a) * math.sin(f) * MM, (r - rn * math.cos(a)) * MM))) for f in (2 * math.pi * k / n for k in range(n))])
    zg = []
    for k in range(n):
        f = 2 * math.pi * k / n
        a = lega.M @ mathutils.Vector((rn * math.cos(f) * MM, rn * math.sin(f) * MM, 0))
        zg.append(bm.verts.new(a + os_ * ((z_gl * MM - a.z) / os_.z)))
    obroci.append(zg)
    for k in range(n):
        bm.faces.new((dno, obroci[0][(k + 1) % n], obroci[0][k]))
        for a, b in zip(obroci, obroci[1:]):
            bm.faces.new((a[k], a[(k + 1) % n], b[(k + 1) % n], b[k]))
    bm.faces.new(zg)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    me = bpy.data.meshes.new(ime); bm.to_mesh(me); bm.free(); gladko(me, 50)
    return predmet(ime, me, mat, zb)


# ---------------------------------------------------------------- led, termometer, ploščica, steklenička, štoparica
def kos_ledu(ime, a, b, c, kje, zasuk, z_gl, zb):
    """Kocka ledu iz ledomata z zaobljenimi robovi (superelipsoid |x/a|⁴ + |y/b|⁴ + |z/c|⁴ = 1, polosi v mm); n = 1,31;
    pod gladino je razmerje 1,31/1,333. Belo jedro: mehurčki zraka, ki ob zmrzovanju ostanejo v sredini."""
    def mreza(f):
        bm = bmesh.new(); bmesh.ops.create_uvsphere(bm, u_segments=48, v_segments=32, radius=1.0)
        for v in bm.verts:
            d = v.co.normalized()
            k = (abs(d.x) ** 4 + abs(d.y) ** 4 + abs(d.z) ** 4) ** -0.25
            v.co = (d.x * k * a * f * MM, d.y * k * b * f * MM, d.z * k * c * f * MM)
        me = bpy.data.meshes.new(ime); bm.to_mesh(me); bm.free()
        return me
    M4 = mathutils.Matrix.Translation(mathutils.Vector(kje) * MM) @ mathutils.Euler(zasuk).to_matrix().to_4x4()
    me = mreza(1.0); prerezi(me, M4, z_gl); gladko(me, 180)
    o = predmet(ime, me, [steklo("led", 1.31, hrapavost=0.04), steklo("led-voda", 1.31 / N_VODA, hrapavost=0.04)], zb)
    o.matrix_world = M4
    for p in me.polygons:
        p.material_index = 1 if (M4 @ p.center).z / MM < z_gl else 0
    j = mreza(0.8); gladko(j, 180)
    oj = predmet(ime + "-jedro", j, sipanje("led-jedro", 0.4, (0.96, 0.98, 1.0), 0.3), zb); oj.matrix_world = M4
    return o


def termometer(ime, T, spodaj, smer, zb):
    """Tanek alkoholni termometer: polprosojna steklena palica, rdeč stolpec sega do temperature kopeli."""
    D = TERMO
    r = D["d"] / 2
    q = mathutils.Vector((0, 0, 1)).rotation_difference(mathutils.Vector(smer).normalized()).to_matrix().to_4x4()
    # zasuk okoli osi, da rdeči stolpec gleda proti kameri
    M4 = mathutils.Matrix.Translation(mathutils.Vector(spodaj) * MM) @ q
    bela = snov("termo-steklo", (0.80, 0.83, 0.84), 0.10, prosojnost=0.7, ior=1.25)
    rdeca = snov("termo-rdece", (0.62, 0.015, 0.02), 0.25, lak=0.8)
    crna = snov("termo-crno", (0.05, 0.05, 0.06), 0.5)
    deli = [vrtenina(ime, [(0, 9), (r, 9), (r, D["l"] - 1), (r - 1, D["l"]), (0, D["l"])], bela, 40, zb),
            vrtenina(ime + "-bucka", [(0, 0), (1.2, 0.4), (2.0, 1.6), (2.3, 3.2), (2.3, 7.5), (1.8, 9.2), (0, 9.4)], rdeca, 32, zb)]
    vrh = D["nic"] + D["mmNaK"] * T

    def trak(im, z0, z1, pol, dr, mat, kot=-math.pi / 2):
        bm = bmesh.new(); k = 6; rr = (r + dr) * MM
        for i in range(k):
            a0, a1 = kot - pol + 2 * pol * i / k, kot - pol + 2 * pol * (i + 1) / k
            bm.faces.new([bm.verts.new((rr * math.cos(a), rr * math.sin(a), z * MM)) for a, z in ((a0, z0), (a1, z0), (a1, z1), (a0, z1))])
        me = bpy.data.meshes.new(im); bm.to_mesh(me); bm.free()
        return predmet(im, me, mat, zb)
    deli.append(trak(ime + "-stolpec", 9, vrh, 0.42, 0.04, rdeca))
    for C in range(-10, 111, 2):
        z = D["nic"] + D["mmNaK"] * C
        if z < D["l"] - 6:
            deli.append(trak(f"{ime}-c{C}", z - 0.12, z + 0.12, 0.33 if C % 10 == 0 else 0.18, 0.03, crna, kot=-math.pi / 2 + (0.72 if C % 10 == 0 else 0.6)))
    for o in deli:
        o.matrix_world = M4 @ o.matrix_world
    return tuple(v / MM for v in M4 @ mathutils.Vector((0, -r * MM, vrh * MM)))


def ploscica(zb):
    """Glazirana porcelanasta ploščica s šestimi vdolbinami (krogelni odsek, zaobljen rob). Vrne središča vdolbin."""
    P = PLOSCICA
    s_, g_, v_ = P["sirina"], P["globina"], P["visina"]
    rv, gv = P["vdolbina"] / 2, P["globinaVdolbine"]
    Rk = (rv * rv + gv * gv) / (2 * gv)
    sred = [(PX + (i - 2.5) * P["razmikX"], PY) for i in range(6)]
    rob = 1.6                       # zaobljen prehod vdolbine v zgornjo ploskev
    kor = 0.5

    def z_pri(x, y):
        z = v_
        for cx, cy in sred:
            d = math.hypot(x - cx, y - cy)
            if d < rv + rob:
                kr = v_ - gv + Rk - math.sqrt(max(0.0, Rk * Rk - min(d, rv + 0.2) ** 2))
                h = max(0.0, min(1.0, (d - (rv - rob)) / (2 * rob)))
                f = h * h * (3 - 2 * h)
                z = min(z, kr * (1 - f) + v_ * f)
        # zaobljen zunanji rob
        e = min(s_ / 2 - abs(x - PX), g_ / 2 - abs(y - PY)); q = 3.0
        if e < q:
            z -= q - math.sqrt(max(0.0, q * q - (q - e) ** 2))
        return z
    nx, ny = int(s_ / kor), int(g_ / kor)
    bm = bmesh.new()
    vogal = 7.0

    def v_plosci(i, j):   # zaobljeni vogali: točke izven loka potisni na lok
        x, y = -s_ / 2 + s_ * i / nx, -g_ / 2 + g_ * j / ny
        ax, ay = abs(x) - (s_ / 2 - vogal), abs(y) - (g_ / 2 - vogal)
        if ax > 0 and ay > 0:
            m_ = max(ax, ay); d = math.hypot(ax, ay); k = m_ / d
            x, y = math.copysign(s_ / 2 - vogal + ax * k, x), math.copysign(g_ / 2 - vogal + ay * k, y)
            return x, y, vogal - m_
        return x, y, min(s_ / 2 - abs(x), g_ / 2 - abs(y))
    mr = []
    for j in range(ny + 1):
        vr = []
        for i in range(nx + 1):
            x, y, e = v_plosci(i, j)
            z = z_pri(PX + x, PY + y) if e >= 3.0 else v_ - (3.0 - math.sqrt(max(0.0, 9.0 - (3.0 - e) ** 2)))
            vr.append(bm.verts.new(((PX + x) * MM, (PY + y) * MM, z * MM)))
        mr.append(vr)
    for j in range(ny):
        for i in range(nx):
            bm.faces.new((mr[j][i], mr[j][i + 1], mr[j + 1][i + 1], mr[j + 1][i]))
    rob_v = [mr[0][i] for i in range(nx + 1)] + [mr[j][nx] for j in range(1, ny + 1)] + [mr[ny][i] for i in range(nx - 1, -1, -1)] + [mr[j][0] for j in range(ny - 1, 0, -1)]
    spod = [bm.verts.new((v.co.x, v.co.y, 0.6 * MM)) for v in rob_v]
    for k in range(len(rob_v)):
        k2 = (k + 1) % len(rob_v)
        bm.faces.new((rob_v[k2], rob_v[k], spod[k], spod[k2]))
    me = bpy.data.meshes.new("ploscica"); bm.to_mesh(me); bm.free(); gladko(me, 60)
    porc = snov("porcelan", (0.86, 0.855, 0.83), 0.08, lak=0.6)
    predmet("ploscica", me, porc, zb)
    me2 = me.copy(); me2.materials.clear()
    predmet("ploscica-bela", me2, svetilo("bel-izvor", (1, 1, 1), 1.0), "debelina-kaplje")
    me3 = me.copy(); me3.materials.clear()
    predmet("ploscica-crna", me3, svetilo("crn-izvor", (0, 0, 0), 1.0), "odsev-kaplje")
    # kapljica: krogelni odsek s prostornino V_KAPLJA
    lo, hi = 0.0, gv
    for _ in range(50):
        m_ = (lo + hi) / 2
        if math.pi * m_ * m_ * (3 * Rk - m_) / 3 < V_KAPLJA * 1000: lo = m_
        else: hi = m_
    h = (lo + hi) / 2; rk = math.sqrt(h * (2 * Rk - h))
    stena = math.asin(rk / Rk)                       # naklon stene vdolbine ob gladini (od vodoravnice)
    men = meniskus(rk, nagib=-(math.pi / 2 - stena), theta=math.radians(20))
    z0 = v_ - gv
    # svetloba gre skozi kapljico do porcelana in nazaj: barva iz modela velja za enojno pot h/2 (dvojna pot h)
    lref = round(h / 2, 2)
    mat_k = material_kapljice(lref)
    crna = snov("kaplja-crna", (0, 0, 0), 0.0, ior=N_VODA)
    for i, (cx, cy) in enumerate(sred):
        top = [(r_, z0 + h + z - 0.15) for r_, z in men]
        vrtenina(f"kaplja{i}", list(reversed(top)), steklo("gladina", N_VODA), 72, "kaplje", (cx, cy, 0), kot=80)
        vrtenina(f"kaplja-odsev{i}", list(reversed(top)), crna, 72, "odsev-kaplje", (cx, cy, 0), kot=80)
        rb, zb_ = top[-1]
        dno_ = [(rb * math.sin(k / 12 * math.pi / 2), z0 - 0.4 + (zb_ - z0 + 0.4) * (1 - math.cos(k / 12 * math.pi / 2))) for k in range(12)]
        vrtenina(f"kaplja-telo{i}", [(0, z0 - 0.4)] + [(Rk * math.sin(a), z0 - 0.3 + Rk - Rk * math.cos(a)) for a in (stena * k / 14 for k in range(1, 14))] + [top[-1]] + list(reversed(top))[1:], mat_k, 72, "debelina-kaplje", (cx, cy, 0))
    return sred, dict(h=round(h, 3), r=round(rk, 3), lref=lref, V=V_KAPLJA, vrh=v_, dno=z0)


def steklenicka(zb, x, y):
    """Kapalna steklenička 50 mL iz rjavega stekla (Ø 40 × 74 mm, ocena) s kapalko in gumijastim balončkom; nalepka."""
    rj = snov("rjavo-steklo", (0.075, 0.022, 0.005), 0.05, lak=1.0)
    vrtenina("jod-steklo", [(0, 0), (18, 0), (20, 2), (20, 48), (19, 53), (15, 58), (10.5, 62), (10, 64), (10, 70), (0, 70)], rj, 96, zb, (x, y, 0))
    crna = snov("plastika-crna", (0.02, 0.02, 0.022), 0.4, zrnatost=0.2)
    bm_p = [(0, 64), (12.5, 64), (13, 64.5), (13, 79), (12.3, 80), (6, 80), (0, 80)]
    vrtenina("jod-pokrov", bm_p, crna, 96, zb, (x, y, 0))
    for k in range(40):             # narebren pokrov
        a = 2 * math.pi * k / 40
        kvader(f"jod-rebro{k}", 0.8, 0.8, 13, crna, zb, (x + 13.1 * math.cos(a), y + 13.1 * math.sin(a), 65.5), posnetje=0.2, seg=1)
    guma = snov("guma-balon", (0.03, 0.03, 0.033), 0.55, zrnatost=0.1)
    vrtenina("jod-balon", [(0, 79), (6.2, 79), (6.2, 84), (5.4, 86), (6.6, 91), (7.2, 98), (6.6, 106), (4.6, 110.5), (2, 112), (0, 112.2)], guma, 64, zb, (x, y, 0))
    nal = snov("nalepka", (0.87, 0.86, 0.80), 0.6)
    bm = bmesh.new(); n = 60; rr = 20.12
    for i in range(n):
        a0, a1 = -math.pi / 2 - 1.15 + 2.3 * i / n, -math.pi / 2 - 1.15 + 2.3 * (i + 1) / n
        bm.faces.new([bm.verts.new((rr * math.cos(a) * MM, rr * math.sin(a) * MM, z * MM)) for a, z in ((a0, 10), (a1, 10), (a1, 44), (a0, 44))])
    me = bpy.data.meshes.new("jod-nalepka"); bm.to_mesh(me); bm.free(); gladko(me, 40)
    predmet("jod-nalepka", me, nal, zb, (x, y, 0))
    crn = snov("tisk-crn", (0.03, 0.03, 0.035), 0.6)
    napis_na_valju("jod-n1", "JODOVICA", 20.15, 32, crn, velikost=6.6, zb=zb, premik=(x, y, 0))
    napis_na_valju("jod-n2", "I₂ v KI", 20.15, 23, crn, velikost=4.4, zb=zb, premik=(x, y, 0))
    oznake_valja("jod-crta", 20.12, [(16, 0.30)], snov("tisk-rdec", (0.65, 0.05, 0.04), 0.5), zb, (x, y, 0), debelina=1.6)


def stoparica(zb, x, y):
    """Digitalna štoparica leži na pultu (ocena: 62 × 66 × 16 mm), zaslon LCD 46 × 20 mm gleda navzgor."""
    kvader("sto-telo", 62, 66, 15, snov("stop-ohisje", (0.045, 0.06, 0.09), 0.42, zrnatost=0.25, merilo=900), zb, (x, y, 0), posnetje=5, seg=6)
    kvader("sto-plosca", 54, 54, 0.8, snov("stop-plosca", (0.62, 0.64, 0.66), 0.35, zrnatost=0.1), zb, (x, y, 14.7), posnetje=0.35)
    kvader("sto-okvir", LCD[0] + 5, LCD[1] + 5, 0.5, snov("dmm-okvir", (0.01, 0.01, 0.012), 0.2), zb, (x, y + 9, 15.4), posnetje=0.2)
    kvader("sto-lcd", LCD[0], LCD[1], 0.3, snov("lcd", (0.52, 0.57, 0.50), 0.25, lak=0.3), zb, (x, y + 9, 15.8))
    for k, b in ((-1, (0.10, 0.35, 0.18)), (1, (0.45, 0.06, 0.05))):
        valj(f"sto-tipka{k}", 5.2, 2.2, snov(f"stop-tipka{k}", b, 0.35), zb, (x + 14 * k, y - 15, 15.3), posnetje=0.8)
    tisk = snov("tisk-siv", (0.12, 0.13, 0.15), 0.5)
    for k, n in ((-1, "START"), (1, "STOP")):
        napis_na_valju(f"sto-n{k}", n, 0, 15.55, tisk, velikost=3.0, zb=zb, premik=(x + 14 * k, y - 23, 0), plosko="xy")
    z = 16.15
    return [(x - LCD[0] / 2, y + 9 + LCD[1] / 2, z), (x + LCD[0] / 2, y + 9 + LCD[1] / 2, z), (x - LCD[0] / 2, y + 9 - LCD[1] / 2, z)]


def kapalka(zb, x, y, kot):
    """Plastična kapalka 1 mL (Pasteurjeva, 150 mm) leži na pultu."""
    m = snov("kapalka", (0.86, 0.88, 0.88), 0.22, prosojnost=0.55, ior=1.3)
    prof = [(0, 0), (1.1, 0), (1.3, 30), (2.6, 42), (2.8, 100), (3.0, 104), (6.2, 112), (6.6, 122), (6.4, 140), (4.6, 147), (0, 149)]
    o = vrtenina("kapalka", prof, m, 48, zb)
    o.matrix_world = mathutils.Matrix.Translation(mathutils.Vector((x, y, 1.2)) * MM) @ mathutils.Matrix.Rotation(kot, 4, "Z") @ mathutils.Matrix.Rotation(math.radians(90 - 2.4), 4, "Y")
    return o


# ---------------------------------------------------------------- prizor
def slina():
    """Okni »slina« 400 × 182 (0,9 enote/mm vodoravno, kamera 33°) in »ploscica« 400 × 88 (1,7 enote/mm, kamera 60°)."""
    studio(globina=(-420, 190), kljuc=1.0)
    zb = "stalno"
    # materiali z znanimi imeni (steklo, meja, gladina) nastanejo tu, da jih gradniki lab_modeli dobijo s prozornimi sencami
    steklo(); steklo("meja", N_STEKLO / N_VODA); steklo("gladina", N_VODA)
    m = CASA100
    r, ri, t = EPRUVETA["d"] / 2, EPRUVETA["d"] / 2 - EPRUVETA["stena"], EPRUVETA["stena"]
    Ri = m["d"] / 2 - m["stena"]
    dno = m["dno"]
    visina = lambda V: ri + (V * 1000 - 2 / 3 * math.pi * ri ** 3) / (math.pi * ri ** 2)
    h5, h6 = visina(V_PREJ), visina(V_POTEM)
    ZK = Z0 + dno + GLADINA_K
    YC = -11.0
    L = math.atan((Ri + 0.4 - r / math.cos(0.4) - YC) / (m["h"] - dno - r))   # naslon na zadnji rob čaše
    rnd = random.Random(5)
    kvader("podloga", 360, 150, Z0, snov("podloga", (0.045, 0.058, 0.068), 0.55, zrnatost=0.35, merilo=1500), zb, (X[0] + 138, 37, 0), posnetje=0.6)
    emajl = snov("tisk-bel", (0.9, 0.9, 0.88), 0.5)
    termo, lege, gl = [], [], {}
    for i, (x, T) in enumerate(zip(X, TEMPERATURE)):
        lega = Lega(x + 3.0, YC, Z0 + dno + r + 0.05, L, nihaj=math.radians((1.5, -1.0, 0.5, 2.0, -1.5, 1.0)[i])); lege.append(lega)
        eps = []
        for ime, h in (("5", h5), ("6", h6)):
            o, gl[ime] = epruveta_v_kopeli(f"ep{ime}-{i}", lega, h, ZK, "epruvete-" + ime); eps.append(o)
            for pro in (1, 5):
                telo_v_epruveti(f"skrob{ime}-{pro}-{i}", lega, h, sipanje(f"skrob{pro}", MU * pro, (0.985, 0.985, 0.97)), f"skrob{ime}-{pro}")
        _, g, _, _ = casa(f"kopel{i}", GLADINA_K, zb, (x, 0, Z0), mere=m)
        led = []
        if T == 0:  # led plava: pod gladino je 0,917 prostornine kosa, zato vsi kosi ob gladini in nobeden globlje
            for k, (dx, dy, dz, a, b, c) in enumerate(((-13, -8, -5.2, 7.2, 6.6, 6.4), (2.5, -15.5, -5.0, 6.6, 6.2, 6.2), (15.0, -7.5, -5.4, 6.6, 7.0, 6.6), (-14.2, 8.5, -5.2, 6.2, 6.8, 6.4))):
                led.append((kos_ledu(f"led{k}", a, b, c, (x + dx, dy, ZK + dz), (rnd.uniform(-0.3, 0.3), rnd.uniform(-0.3, 0.3), rnd.uniform(0, 1.5)), ZK, zb), (a, b, c)))
        g.data.materials.clear(); g.data.materials.append(gladina_z_luknjami(f"gladina-kopel{i}", eps[0], led))
        # termometer: desno za epruveto, naslonjen na desni zadnji rob (epruveta ga delno zakrije)
        sp = mathutils.Vector((x + 13.0, 3.0, Z0 + dno + 0.6)); zgo = mathutils.Vector((x + (Ri - 2.5) * math.cos(0.85), (Ri - 2.5) * math.sin(0.85), Z0 + m["h"]))
        termo.append(termometer(f"termo{i}", T, tuple(sp), tuple(zgo - sp), zb))
        for V in (20, 40, 60, 80):   # približne oznake prostornine
            hh = dno + 0.8 + V * 1000 / (math.pi * Ri ** 2)
            oznake_vrtenine(f"kopel-crta{i}-{V}", [(hh, m["d"] / 2, 8.0 if V % 40 == 0 else 5.0)], emajl, zb, (x, 0, Z0), sredina=-math.pi / 2 - 0.75)
    # gladina 5 in 6 mL: luknja v gladini kopeli je za obe enaka (ista lega epruvete)
    sred, kap = ploscica("ploscica")
    steklenicka(zb, 184.0, 62.0)
    lcd = stoparica(zb, 184.0, -22.0)
    kapalka("ploscica", PX + 87.0, PY + 121.0, math.radians(-75))
    prozorne_sence(["steklo", "meja", "gladina", "steklo-voda", "led", "led-voda"], 0.95)
    bpy.context.view_layer.update()

    P = Pogled("slina", 400, 182, MERILO * math.cos(math.radians(KAMERA)), (0, 0, 0), (200, 146), visina=KAMERA)
    Q = Pogled("ploscica", 400, 88, MERILO_P, (PX, PY, PLOSCICA["visina"]), (200 + MERILO * (X[0] + 145), 39), visina=KAMERA_P)
    pr, pq = P.projekcija, Q.projekcija
    osn = ["studio", "pult", "stalno"]
    # izrez epruvet s tekočino: od dna čaš do gladine 6 mL in robov kopeli (lom prikaže tekočino tudi skozi gladino kopeli)
    a, b = pr((X[0] - m["d"] / 2, 0, 0)), pr((X[-1] + m["d"] / 2, 0, 0))
    ok = (math.floor(a[0] - 2), math.floor(pr((0, 25, m["h"]))[1] - 2), math.ceil(b[0] + 2), math.ceil(pr((0, -25, 0))[1] + 3))
    pw, pg = PLOSCICA["sirina"] / 2, PLOSCICA["globina"] / 2
    kl, kz = pq((PX - pw, PY + pg, PLOSCICA["visina"])), pq((PX + pw, PY - pg, PLOSCICA["visina"]))
    kw, kg = 2.5 * PLOSCICA["razmikX"] + 13, 13   # izrez kapljic: samo vdolbine, znotraj ploščice
    k1, k2 = pq((PX - kw, PY + kg, PLOSCICA["visina"])), pq((PX + kw, PY - kg, PLOSCICA["visina"]))
    ok_k = (math.floor(k1[0]), math.floor(k1[1]), math.ceil(k2[0]), math.ceil(k2[1]))
    sip = 12   # odbojev sipanja v prostornini
    sloji = [
        dict(ime="slina", pogled=P, vidno=osn + ["epruvete-5", "skrob5-1"], odbojiProstornine=sip),
        dict(ime="slina-5-5", pogled=P, vidno=osn + ["epruvete-5", "skrob5-5"], izrez=ok, odbojiProstornine=sip),
        dict(ime="slina-6-0", pogled=P, vidno=osn + ["epruvete-6"], izrez=ok, odbojiProstornine=sip),
        dict(ime="slina-6-1", pogled=P, vidno=osn + ["epruvete-6", "skrob6-1"], izrez=ok, odbojiProstornine=sip),
        dict(ime="slina-6-5", pogled=P, vidno=osn + ["epruvete-6", "skrob6-5"], izrez=ok, odbojiProstornine=sip),
        dict(ime="slina-ploscica", pogled=Q, vidno=["studio", "pult", "ploscica", "kaplje"]),
        dict(ime="slina-kaplje-debelina", pogled=Q, vidno=["debelina-kaplje"], vrsta="debelina", izrez=ok_k),
        dict(ime="slina-kaplje-odsev", pogled=Q, vidno=["studio", "odsev-kaplje"], izrez=ok_k),
    ]
    notr = 2 * ri
    meta = dict(
        poskus="slina",
        sidra={"slina": dict(
            kopeli=[pr((x, 0, Z0)) for x in X], pult=pr((0, -m["d"] / 2, Z0))[1],
            epruveteDno=[pr(l.svet((0, 0, 0))) for l in lege], epruveteVrh=[pr(l.svet((0, 0, EPRUVETA["l"]))) for l in lege],
            gladina5=[pr(l.svet((0, 0, t + h5))) for l in lege], gladina6=[pr(l.svet((0, 0, t + h6))) for l in lege],
            termometri=[pr(p) for p in termo],
            lcd=[pr(p) for p in lcd], stoparica=pr((184, -55, 0)), steklenicka=pr((184, 42, 0)), merilo20=[pr((0, 0, 0))[0], pr((20, 0, 0))[0]]),
            "ploscica": dict(vdolbine=[pq((x, y, kap["dno"] + kap["h"])) for x, y in sred], ploscica=[list(kl), list(kz)], merilo10=[pq((0, 0, 0))[0], pq((10, 0, 0))[0]])},
        merila=dict(slina=MERILO, ploscica=MERILO_P, visinaKamere=dict(slina=KAMERA, ploscica=KAMERA_P)),
        kopel=dict(premer=m["d"], visina=m["h"], stena=m["stena"], dno=dno, gladinaMm=GLADINA_K, temperature=list(TEMPERATURE)),
        epruveta=dict(premer=EPRUVETA["d"], dolzina=EPRUVETA["l"], stena=t, V=[V_PREJ, V_POTEM], gladinaMm=[round(h5, 3), round(h6, 3)], nagib=round(math.degrees(L), 2)),
        skrob=dict(mu=MU, premer=round(notr, 2), sloji=[0, 1, 5]),
        ploscica=dict(PLOSCICA), kaplja=kap, termometer=dict(TERMO), zaslon=list(LCD),
        optika=dict(nSteklo=N_STEKLO, nVoda=N_VODA, nLed=1.31, kapilarnaMm=KAPILARNA),
    )
    return dict(pogledi=[P, Q], sloji=sloji, meta=meta)
