# Fotorealistični laboratorij: milna oziroma kisla pena in vata za poskus lab-hitrost (prizor_hitrost.py).
# Pena je tisoč in več okroglih mehurčkov s tanko prozorno opno (opna odbija pri strani, spredaj se vidi skoznjo) v več
# plasteh pred belim jedrom: tako nastanejo stene celic in odsevi kot pri pravi peni, ne kroglice.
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


def mokra_mat(ime="pena-mokra"):
    """Površina mokre pene: celice z obokom, bele stene med njimi in sivkasta prosojna sredina kot pri peni za steklom, sijaj tekočine."""
    m = bpy.data.materials.get(ime)
    if m:
        return m
    m, nt, out = M._mat(ime)
    n, l = nt.nodes.new, nt.links.new
    p = n("ShaderNodeBsdfPrincipled")
    M._nastavi(p, **{"Roughness": 0.4, "Subsurface Weight": 0.3, "Subsurface Scale": 0.0012, "Subsurface Radius": (1, 1, 1), "Coat Weight": 0.8, "Coat Roughness": 0.08})
    tc = n("ShaderNodeTexCoord"); su = n("ShaderNodeTexNoise"); su.inputs["Scale"].default_value = 260
    zm = n("ShaderNodeVectorMath"); zm.operation = "MULTIPLY_ADD"; zm.inputs[1].default_value = (0.0016,) * 3   # neenake celice
    l(tc.outputs["Object"], su.inputs["Vector"]); l(su.outputs["Color"], zm.inputs[0]); l(tc.outputs["Object"], zm.inputs[2])
    pas = n("ShaderNodeTexNoise"); pas.inputs["Scale"].default_value = 75; l(tc.outputs["Object"], pas.inputs["Vector"])   # kje so celice velike in kje drobne
    del_ = n("ShaderNodeMapRange"); del_.interpolation_type = "SMOOTHSTEP"; del_.inputs["From Min"].default_value = 0.46; del_.inputs["From Max"].default_value = 0.60; l(pas.outputs[0], del_.inputs["Value"])
    barve, visine = [], []
    for merilo in (CELIC_NA_M, 1.9 * CELIC_NA_M):
        ro = n("ShaderNodeTexVoronoi"); ro.feature = "DISTANCE_TO_EDGE"; ro.inputs["Scale"].default_value = merilo; l(zm.outputs[0], ro.inputs["Vector"])
        ba = n("ShaderNodeValToRGB"); e = ba.color_ramp.elements                    # stena bela, sredina celice temnejša
        e[0].position, e[0].color = 0.02, (0.93, 0.93, 0.92, 1); e[1].position, e[1].color = 0.22, (0.76, 0.77, 0.76, 1)
        ob = n("ShaderNodeMapRange"); ob.interpolation_type = "SMOOTHSTEP"; ob.inputs["From Max"].default_value = 0.35; ob.inputs["To Max"].default_value = CELIC_NA_M / merilo
        l(ro.outputs["Distance"], ba.inputs["Fac"]); l(ro.outputs["Distance"], ob.inputs["Value"]); barve.append(ba.outputs[0]); visine.append(ob.outputs[0])
    mb = n("ShaderNodeMix"); mb.data_type = "RGBA"; l(del_.outputs[0], mb.inputs[0]); l(barve[0], mb.inputs[6]); l(barve[1], mb.inputs[7])
    mv = n("ShaderNodeMix"); l(del_.outputs[0], mv.inputs[0]); l(visine[0], mv.inputs[2]); l(visine[1], mv.inputs[3])
    bu = n("ShaderNodeBump"); bu.inputs["Strength"].default_value = 0.8; bu.inputs["Distance"].default_value = 0.0005; l(mv.outputs[0], bu.inputs["Height"])
    l(mb.outputs[2], p.inputs["Base Color"]); l(bu.outputs[0], p.inputs["Normal"]); l(bu.outputs[0], p.inputs["Coat Normal"]); l(p.outputs[0], out.inputs["Surface"])
    return m


CELIC_NA_M = 420.0  # celice mokre pene: približno 2,4 mm, kot največje v bučki


def jedro_mat(ime="pena-jedro"):
    """Drobna pena za velikimi mehurčki: bela, svetloba v njej sipa nekaj mm globoko."""
    m = bpy.data.materials.get(ime)
    if m:
        return m
    m, nt, out = M._mat(ime)
    p = nt.nodes.new("ShaderNodeBsdfPrincipled")
    M._nastavi(p, **{"Base Color": (0.80, 0.80, 0.79, 1), "Roughness": 0.6, "Subsurface Weight": 0.5, "Subsurface Scale": 0.0015, "Subsurface Radius": (1, 1, 1)})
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
    """Pena čez rob: gladka, mokra plast, ki se počasi spušča po steklu in razleze po skledi (ne grudasti curki).
    plasc(a) → debelina [mm] na ustju pri kotu a; jeziki: poti [(x, y, z, širina, debelina)]; luže [(x, y, z, rx, ry, višina)]; mm.
    Telo je strjena in zglajena unija krogel, celice nariše snov (mokra_mat)."""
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
    ob = M.predmet("prelito-pena", krogle_mreza("prelito-pena", telesa, mokra_mat()), None, zb, premik)
    re = ob.modifiers.new("r", "REMESH"); re.mode = "VOXEL"; re.voxel_size = 0.45 * MM
    gl = ob.modifiers.new("g", "SMOOTH"); gl.factor = 0.7; gl.iterations = 14
    bpy.context.view_layer.update()
    me = bpy.data.meshes.new_from_object(ob.evaluated_get(bpy.context.evaluated_depsgraph_get()))
    ob.modifiers.clear(); ob.data = me; M.gladko(me, 180)


def vata_telo(zb, premik, rv, seme=4, vlaken=14000):
    """Kosem vate v vratu polmera rv [mm]: mehko belo jedro in tisoče tankih zavitih vlaken; sega ~15 mm čez rob (z = 0)."""
    N = mathutils.noise.noise
    def tocka(d):                                                    # površina kosma v smeri enotnega vektorja d
        f = 1 + 0.26 * N(d * 1.9 + mathutils.Vector((7, 0, 2))) + 0.12 * N(d * 5)
        z = d.z * 16 * f; r = math.hypot(d.x, d.y); a = math.atan2(d.y, d.x)
        R = 11.8 * f * r if z > 2 else (rv - 0.2) * min(1.0, r ** 0.45 * 1.05) + max(0.0, z) * 0.4 * r
        return mathutils.Vector((R * math.cos(a), R * math.sin(a), z))
    m, nt, out = M._mat("vata")
    be, pp, mx = nt.nodes.new("ShaderNodeBsdfDiffuse"), nt.nodes.new("ShaderNodeBsdfTranslucent"), nt.nodes.new("ShaderNodeMixShader")
    be.inputs["Color"].default_value = pp.inputs["Color"].default_value = (0.86, 0.86, 0.85, 1); mx.inputs[0].default_value = 0.3
    tc, su, bu = nt.nodes.new("ShaderNodeTexCoord"), nt.nodes.new("ShaderNodeTexNoise"), nt.nodes.new("ShaderNodeBump")   # vlaknata površina tudi za steklom
    su.inputs["Scale"].default_value = 420; su.inputs["Detail"].default_value = 8; su.inputs["Distortion"].default_value = 2.5; bu.inputs["Strength"].default_value = 0.9; bu.inputs["Distance"].default_value = 0.0008
    nt.links.new(tc.outputs["Object"], su.inputs["Vector"]); nt.links.new(su.outputs[0], bu.inputs["Height"]); nt.links.new(bu.outputs[0], be.inputs["Normal"])
    nt.links.new(be.outputs[0], mx.inputs[1]); nt.links.new(pp.outputs[0], mx.inputs[2]); nt.links.new(mx.outputs[0], out.inputs["Surface"])
    bm = bmesh.new(); bmesh.ops.create_icosphere(bm, subdivisions=6, radius=1.0)
    for v in bm.verts:
        d = v.co.normalized(); v.co = tocka(d) * (0.93 + 0.07 * N(d * 4) + 0.04 * N(d * 11)) * MM
    me = bpy.data.meshes.new("vata"); bm.to_mesh(me); bm.free(); M.gladko(me, 180)
    M.predmet("vata", me, m, zb, premik)
    rnd = random.Random(seme)
    cu = bpy.data.curves.new("vata-vlakna", "CURVE"); cu.dimensions = "3D"; cu.bevel_depth = 0.028 * MM; cu.bevel_resolution = 0; cu.resolution_u = 2
    for _ in range(vlaken):
        d = mathutils.Vector((rnd.gauss(0, 1), rnd.gauss(0, 1), rnd.gauss(0.25, 1))).normalized()
        t = mathutils.Vector((rnd.gauss(0, 1), rnd.gauss(0, 1), rnd.gauss(0, 1))).cross(d).normalized()
        b = d.cross(t); l = rnd.uniform(3, 9); zav = rnd.uniform(-1.4, 1.4); dv = abs(rnd.gauss(0, 0.05)) * (3 if rnd.random() < 0.06 else 1)
        sp = cu.splines.new("POLY"); sp.points.add(7)
        for i in range(8):
            u = i / 7 - 0.5; k = l * u / 13
            e = (d + t * k + b * (k * zav * u * 2)).normalized(); q = tocka(e)
            h = 0.95 + dv * (0.6 + 1.6 * abs(u)) + 0.02 * math.sin(9 * u + zav * 5)
            if q.z < 1.5:
                h = min(h, 0.98)
            sp.points[i].co = (*(q * h * MM), 1)
    cu.materials.append(m)
    o = bpy.data.objects.new("vata-vlakna", cu); M.zbirka(zb).objects.link(o); o.location = [v * MM for v in premik]
    o.visible_shadow = False                                         # tanka vlakna svetlobo prepustijo, sicer je vata siva
