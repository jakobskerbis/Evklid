# Fotorealistični laboratorij: milna oziroma kisla pena in vata za poskus lab-hitrost (prizor_hitrost.py).
# Pena je tisoč in več okroglih mehurčkov s tanko prozorno opno (opna odbija pri strani, spredaj se vidi skoznjo) v več
# plasteh pred belim jedrom: tako nastanejo stene celic in odsevi kot pri pravi peni, ne kroglice.
import bisect
import math
import random
import bmesh
import bpy
import mathutils
import lab_modeli as M
from lab_modeli import MM


def opna(ime="pena-opna"):
    """Tanka opna mehurčka: prozorna, ob strani gosta in bela (več plasti opne), z ostrim odsevom luči; senc ne meče."""
    m = bpy.data.materials.get(ime)
    if m:
        return m
    m, nt, out = M._mat(ime)
    n, l = nt.nodes.new, nt.links.new
    lw = n("ShaderNodeLayerWeight"); lw.inputs["Blend"].default_value = 0.5
    rob = n("ShaderNodeMapRange"); rob.interpolation_type = "SMOOTHSTEP"
    for k, v in (("From Min", 0.45), ("From Max", 1.0), ("To Min", 0.10), ("To Max", 0.80)):
        rob.inputs[k].default_value = v
    pr = n("ShaderNodeBsdfTransparent"); pr.inputs["Color"].default_value = (0.99, 0.99, 0.99, 1)
    be = n("ShaderNodeBsdfDiffuse"); be.inputs["Color"].default_value = (0.95, 0.95, 0.94, 1)
    pp = n("ShaderNodeBsdfTranslucent"); pp.inputs["Color"].default_value = (0.95, 0.95, 0.94, 1)
    od = n("ShaderNodeBsdfGlossy"); M._nastavi(od, Roughness=0.06, Color=(1, 1, 1, 1))
    fr = n("ShaderNodeFresnel"); fr.inputs["IOR"].default_value = 1.33
    a, b, c, d = (n("ShaderNodeMixShader") for _ in range(4))
    a.inputs[0].default_value = 0.45; l(be.outputs[0], a.inputs[1]); l(pp.outputs[0], a.inputs[2])
    l(lw.outputs["Facing"], rob.inputs["Value"]); l(rob.outputs[0], b.inputs[0]); l(pr.outputs[0], b.inputs[1]); l(a.outputs[0], b.inputs[2])
    l(fr.outputs[0], c.inputs[0]); l(b.outputs[0], c.inputs[1]); l(od.outputs[0], c.inputs[2])
    lp = n("ShaderNodeLightPath"); l(lp.outputs["Is Shadow Ray"], d.inputs[0]); l(c.outputs[0], d.inputs[1]); l(pr.outputs[0], d.inputs[2])
    l(d.outputs[0], out.inputs["Surface"])
    return m


def jedro_mat(ime="pena-jedro", bela=0.80, sij=0.0):
    """Drobna pena za velikimi mehurčki: bela, svetloba v njej sipa nekaj mm globoko."""
    m = bpy.data.materials.get(ime)
    if m:
        return m
    m, nt, out = M._mat(ime)
    p = nt.nodes.new("ShaderNodeBsdfPrincipled")
    M._nastavi(p, **{"Base Color": (bela, bela, bela - 0.01, 1), "Roughness": 0.6, "Subsurface Weight": 0.5, "Subsurface Scale": 0.0015, "Subsurface Radius": (1, 1, 1), "Emission Color": (1, 1, 1, 1), "Emission Strength": sij})
    tc = nt.nodes.new("ShaderNodeTexCoord"); vo = nt.nodes.new("ShaderNodeTexVoronoi"); vo.inputs["Scale"].default_value = 900.0
    bu = nt.nodes.new("ShaderNodeBump"); bu.inputs["Strength"].default_value = 0.7; bu.inputs["Distance"].default_value = 0.0004; bu.invert = True
    nt.links.new(tc.outputs["Object"], vo.inputs["Vector"]); nt.links.new(vo.outputs["Distance"], bu.inputs["Height"])
    nt.links.new(bu.outputs[0], p.inputs["Normal"]); nt.links.new(p.outputs[0], out.inputs["Surface"])
    return m


def krogle_mreza(ime, krogle, mat, delitev=2):
    """Ena mreža iz krogel [(x, y, z, r)] v mm."""
    sf = bmesh.new(); bmesh.ops.create_icosphere(sf, subdivisions=delitev, radius=1.0)
    V0 = [tuple(v.co) for v in sf.verts]; F0 = [tuple(v.index for v in f.verts) for f in sf.faces]; sf.free()
    verts, faces = [], []
    for x, y, z, r in krogle:
        n = len(verts)
        verts += [((x + r * v[0]) * MM, (y + r * v[1]) * MM, (z + r * v[2]) * MM) for v in V0]
        faces += [tuple(n + i for i in f) for f in F0]
    me = bpy.data.meshes.new(ime); me.from_pydata(verts, [], faces); me.update(); M.gladko(me, 180)
    me.materials.append(mat)
    print("LAB-PENA", ime, len(krogle), flush=True)
    return me


class Zlaganje:
    """Naključno zlaganje krogel: sosednji se smeta prekrivati (skupna stena), a ne preveč."""
    def __init__(self, razmik=0.72, celica=5.0):
        self.f, self.c, self.m, self.krogle = razmik, celica, {}, []

    def dodaj(self, x, y, z, r):
        c = self.c; k = (int(x // c), int(y // c), int(z // c)); f = self.f
        for i in (-1, 0, 1):
            for j in (-1, 0, 1):
                for l in (-1, 0, 1):
                    for u in self.m.get((k[0] + i, k[1] + j, k[2] + l), ()):
                        if (x - u[0]) ** 2 + (y - u[1]) ** 2 + (z - u[2]) ** 2 < (f * (r + u[3])) ** 2:
                            return False
        self.m.setdefault(k, []).append((x, y, z, r)); self.krogle.append((x, y, z, r))
        return True


# razredi velikosti [mm] (polmer od–do, poskusov): od velikih k majhnim, da se zložijo skupaj
VELIKOSTI = ((2.4, 1.6, 700), (1.6, 1.0, 7000), (1.0, 0.6, 40000), (0.6, 0.34, 110000))


def pena_v_bucki(rk, zmin, zmax, seme=5, globina=2.2):
    """Mehurčki ob notranji steni bučke (polmer rk(z)), v plasti globine nekaj mm; večina na strani kamere (−y)."""
    rnd = random.Random(seme); zl = Zlaganje()
    for rmax, rmin, n in VELIKOSTI:
        for _ in range(n):
            z = rnd.uniform(zmin, zmax); R = rk(z)
            if rnd.random() > R / rk(zmin + 6):
                continue
            r = rnd.uniform(rmin, rmax); a = rnd.uniform(math.pi, 2 * math.pi) if rnd.random() < 0.85 else rnd.uniform(0, math.pi)
            q = R - r * 0.93 - (rnd.random() ** 2) * globina   # ob steklu so mehurčki rahlo sploščeni
            if z - r < zmin - 0.6:
                continue
            zl.dodaj(q * math.cos(a), q * math.sin(a), z, r)
    # del, ki bi segal skozi steklo, sploščimo na steno
    me = krogle_mreza("pena-mehurcki", zl.krogle, opna())
    for v in me.vertices:
        x, y, z = v.co; q = math.hypot(x, y); R = rk(z / MM) * MM
        if q > R:
            v.co.x *= R / q; v.co.y *= R / q
    me.update()
    return me


def pena_prelita(zb, premik, rob, plasc, jeziki, luze, seme=3):
    """Pena čez rob: sklenjena plast drobnih mehurčkov, ki se počasi spušča po steklu in razleze po skledi (ne grudasti curki).
    plasc(a) → debelina [mm] na ustju pri kotu a; jeziki: poti [(x, y, z, širina, debelina)]; luže [(x, y, z, rx, ry, višina)]; mm.
    Telo je strjena in zglajena unija krogel, njegovo površje pokrivajo posamezni tanki mehurčki (mehurcki_na)."""
    rnd = random.Random(seme); telesa = []; N = mathutils.noise.noise
    for k in range(150):                                             # venec, ki se je prevrnil čez ustje
        a = 2 * math.pi * k / 150; d, q = plasc(a)
        for h in range(3):
            telesa.append(((q + 0.2 * d) * math.cos(a), (q + 0.2 * d) * math.sin(a), rob + 0.4 - h * 1.1 * d, d * (1.0 + 0.18 * N(mathutils.Vector((3 * math.cos(a), 3 * math.sin(a), h))))))
    for pot in jeziki:
        for (x0, y0, z0, w0, d0), (x1, y1, z1, w1, d1) in zip(pot, pot[1:]):
            n = max(1, int(math.dist((x0, y0, z0), (x1, y1, z1)) / 0.9))
            for j in range(n):
                t = j / n; x, y, z, w, d = (p + (q - p) * t for p, q in ((x0, x1), (y0, y1), (z0, z1), (w0, w1), (d0, d1)))
                L = math.hypot(x, y) or 1; tx, ty = -y / L, x / L      # prečno po obodu bučke
                for m in range(-3, 4):
                    s = m / 3 * (1 + 0.35 * N(mathutils.Vector((m * 3.1, z / 7, L / 5))))
                    g = d * math.sqrt(max(0.05, 1 - 0.85 * min(1, s * s))) * (1 + 0.55 * N(mathutils.Vector((s * 1.8 + 5, z / 5, x / 6))))
                    k = math.hypot(x + tx * s * w, y + ty * s * w); f = L / k   # ostane na steni bučke
                    telesa.append(((x + tx * s * w) * f, (y + ty * s * w) * f, z + 0.5 * N(mathutils.Vector((s, z / 5, 9))), max(0.5, g)))
    for x, y, z, rx, ry, h in luze:
        for _ in range(int(rx * ry * 1.6)):
            a, q = rnd.uniform(0, 6.28), math.sqrt(rnd.random())
            obris = 1 + 0.20 * N(mathutils.Vector((1.3 * math.cos(a), 1.3 * math.sin(a), x))) + 0.08 * N(mathutils.Vector((3 * math.cos(a), 3 * math.sin(a), y)))
            v = h * (1 - q ** 4) ** 0.6 * (1 + 0.25 * N(mathutils.Vector((q * 2 * math.cos(a), q * 2 * math.sin(a), z))))
            q *= obris; r = max(0.8, 0.55 * v)
            telesa.append((x + rx * q * math.cos(a), y + ry * q * math.sin(a), z + max(0, v - r), r))
    ob = M.predmet("prelito-pena", krogle_mreza("prelito-pena", telesa, opna()), None, zb, premik)
    re = ob.modifiers.new("r", "REMESH"); re.mode = "VOXEL"; re.voxel_size = 0.3 * MM
    gl = ob.modifiers.new("g", "SMOOTH"); gl.factor = 0.7; gl.iterations = 24
    bpy.context.view_layer.update()
    me = bpy.data.meshes.new_from_object(ob.evaluated_get(bpy.context.evaluated_depsgraph_get()))
    ob.modifiers.clear(); smer = [v.normal.copy() for v in me.vertices]
    for v, d in zip(me.vertices, smer):                              # mehke izbokline debele pene
        p = v.co / MM; v.co += d * 2.6 * max(-0.35, N(p * 0.075 + mathutils.Vector((4, 0, 9)))) * MM
    me.update()
    mreza = krogle_mreza("prelito-mehurcki", mehurcki_na(me, rnd), opna())
    smer = [v.normal.copy() for v in me.vertices]
    for v, d in zip(me.vertices, smer):                              # bela drobna pena za mehurčki
        v.co -= d * JEDRO * MM
    me.update(); me.materials.clear(); me.materials.append(jedro_mat("pena-jedro-mokra", 0.9, 0.10)); M.gladko(me, 180); ob.data = me
    M.predmet("prelito-mehurcki", mreza, None, zb, premik).visible_shadow = False


JEDRO, TESNO = 1.0, 0.74  # globina bele pene pod površino [mm]; najmanjša razdalja sosednjih mehurčkov v deležu vsote polmerov
PRELITE = ((2.8, 1.8, 9.0), (1.8, 1.0, 16.0), (1.0, 0.6, 30.0), (0.6, 0.34, 50.0))  # polmer od–do [mm], poskusov na 10 mm² površine


def mehurcki_na(me, rnd):
    """Mehurčki, zloženi na površino mreže: od velikih k majhnim, tesno, malo potopljeni v peno. Vrne krogle [mm]."""
    me.calc_loop_triangles(); tri = [(t.area / MM / MM, t.vertices[:], t.normal.copy()) for t in me.loop_triangles]
    V, plasti, krogle = [v.co / MM for v in me.vertices], [], []     # plasti: mreža lastnih celic za vsak razred velikosti, da je iskanje sosed hitro
    def prosto(p, r):
        for c, m in plasti:
            i, j, l = (int(math.floor(q / c)) for q in p); d = int(math.ceil((TESNO * (r + c / 1.6)) / c))
            for a in range(i - d, i + d + 1):
                for b in range(j - d, j + d + 1):
                    for e in range(l - d, l + d + 1):
                        for u, ru in m.get((a, b, e), ()):
                            if (p - u).length_squared < (TESNO * (r + ru)) ** 2:
                                return False
        return True
    vsota, tek = [], 0.0
    for t in tri:
        tek += t[0]; vsota.append(tek)
    for rmax, rmin, n in PRELITE:
        c, m = 1.6 * rmax, {}; plasti.append((c, m))
        for x in (rnd.random() * tek for _ in range(int(n * tek / 10))):
            _, t, nr = tri[min(len(tri) - 1, bisect.bisect_left(vsota, x))]; a, b = rnd.random(), rnd.random()
            if a + b > 1:
                a, b = 1 - a, 1 - b
            p0, p1, p2 = (V[k] for k in t); r = rnd.uniform(rmin, rmax)
            p = p0 + (p1 - p0) * a + (p2 - p0) * b - nr * (0.35 * r + 1.6 * rnd.random() ** 2)
            if prosto(p, r):
                m.setdefault(tuple(int(math.floor(q / c)) for q in p), []).append((p, r)); krogle.append((*p, r))
    print('LAB-PENA površina', round(tek), "mm²", flush=True)
    return krogle


def vata_telo(zb, premik, rv, seme=4, vlaken=14000, mokra=False):
    """Kosem vate v vratu polmera rv [mm]: mehko belo jedro in tisoče tankih zavitih vlaken; sega ~15 mm čez rob (z = 0).
    mokra: vata, skozi katero je šla pena; sesedena, vlakna zlepljena v debele svetleče šope."""
    N = mathutils.noise.noise
    def tocka(d):                                                    # površina kosma v smeri enotnega vektorja d
        f = 1 + 0.26 * N(d * 1.9 + mathutils.Vector((7, 0, 2))) + 0.12 * N(d * 5)
        z = d.z * 16 * f; r = math.hypot(d.x, d.y); a = math.atan2(d.y, d.x)
        R = 11.8 * f * r if z > 2 else (rv - 0.2) * min(1.0, r ** 0.45 * 1.05) + max(0.0, z) * 0.4 * r
        return mathutils.Vector((R * math.cos(a), R * math.sin(a), z * (0.75 if mokra and z > 0 else 1)))
    ime = "vata-mokra" if mokra else "vata"
    m, nt, out = M._mat(ime)
    be, pp, mx = nt.nodes.new("ShaderNodeBsdfDiffuse"), nt.nodes.new("ShaderNodeBsdfTranslucent"), nt.nodes.new("ShaderNodeMixShader")
    be.inputs["Color"].default_value = pp.inputs["Color"].default_value = (0.86, 0.86, 0.85, 1); mx.inputs[0].default_value = 0.3
    tc, su, bu = nt.nodes.new("ShaderNodeTexCoord"), nt.nodes.new("ShaderNodeTexNoise"), nt.nodes.new("ShaderNodeBump")   # vlaknata površina tudi za steklom
    su.inputs["Scale"].default_value = 420; su.inputs["Detail"].default_value = 8; su.inputs["Distortion"].default_value = 2.5; bu.inputs["Strength"].default_value = 0.9; bu.inputs["Distance"].default_value = 0.0008
    nt.links.new(tc.outputs["Object"], su.inputs["Vector"]); nt.links.new(su.outputs[0], bu.inputs["Height"]); nt.links.new(bu.outputs[0], be.inputs["Normal"])
    nt.links.new(be.outputs[0], mx.inputs[1]); nt.links.new(pp.outputs[0], mx.inputs[2]); nt.links.new(mx.outputs[0], out.inputs["Surface"])
    if mokra:                                                        # med vlakni je bela pena: svetla, manj vlaknata, sije
        be.inputs["Color"].default_value = pp.inputs["Color"].default_value = (0.92, 0.92, 0.91, 1); mx.inputs[0].default_value = 0.35
        sij, fr, m2 = nt.nodes.new("ShaderNodeBsdfGlossy"), nt.nodes.new("ShaderNodeFresnel"), nt.nodes.new("ShaderNodeMixShader")
        M._nastavi(sij, Roughness=0.12, Color=(1, 1, 1, 1)); fr.inputs["IOR"].default_value = 1.5; vlaken //= 2
        nt.links.new(fr.outputs[0], m2.inputs[0]); nt.links.new(mx.outputs[0], m2.inputs[1]); nt.links.new(sij.outputs[0], m2.inputs[2]); nt.links.new(m2.outputs[0], out.inputs["Surface"])
    bm = bmesh.new(); bmesh.ops.create_icosphere(bm, subdivisions=6, radius=1.0)
    for v in bm.verts:
        d = v.co.normalized(); v.co = tocka(d) * (0.93 + 0.07 * N(d * 4) + 0.04 * N(d * 11)) * MM
    me = bpy.data.meshes.new(ime); bm.to_mesh(me); bm.free(); M.gladko(me, 180)
    M.predmet(ime, me, m, zb, premik)
    rnd = random.Random(seme)
    cu = bpy.data.curves.new(ime + "-vlakna", "CURVE"); cu.dimensions = "3D"; cu.bevel_depth = (0.06 if mokra else 0.028) * MM; cu.bevel_resolution = 0; cu.resolution_u = 2
    for _ in range(vlaken):
        d = mathutils.Vector((rnd.gauss(0, 1), rnd.gauss(0, 1), rnd.gauss(0.25, 1))).normalized()
        t = mathutils.Vector((rnd.gauss(0, 1), rnd.gauss(0, 1), rnd.gauss(0, 1))).cross(d).normalized()
        b = d.cross(t); l = rnd.uniform(3, 9); zav = rnd.uniform(-1.4, 1.4); dv = abs(rnd.gauss(0, 0.05)) * (3 if rnd.random() < 0.06 else 1) * (0.3 if mokra else 1)
        sp = cu.splines.new("POLY"); sp.points.add(7)
        for i in range(8):
            u = i / 7 - 0.5; k = l * u / 13
            e = (d + t * k + b * (k * zav * u * 2)).normalized(); q = tocka(e)
            h = 0.95 + dv * (0.6 + 1.6 * abs(u)) + 0.02 * math.sin(9 * u + zav * 5)
            if q.z < 1.5:
                h = min(h, 0.98)
            sp.points[i].co = (*(q * h * MM), 1)
    cu.materials.append(m)
    o = bpy.data.objects.new(ime + "-vlakna", cu); M.zbirka(zb).objects.link(o); o.location = [v * MM for v in premik]
    o.visible_shadow = False                                         # tanka vlakna svetlobo prepustijo, sicer je vata siva
