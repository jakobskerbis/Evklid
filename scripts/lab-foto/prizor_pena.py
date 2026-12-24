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


def jedro_mat(ime="pena-jedro", moker=False):
    """Drobna pena za velikimi mehurčki: bela, svetloba v njej sipa nekaj mm globoko; moker: s sijajem tekočine."""
    m = bpy.data.materials.get(ime)
    if m:
        return m
    m, nt, out = M._mat(ime)
    p = nt.nodes.new("ShaderNodeBsdfPrincipled")
    M._nastavi(p, **{"Base Color": (0.80, 0.80, 0.79, 1), "Roughness": 0.6, "Subsurface Weight": 0.5, "Subsurface Scale": 0.0015, "Subsurface Radius": (1, 1, 1)})
    if moker:
        M._nastavi(p, **{"Base Color": (0.86, 0.86, 0.85, 1), "Roughness": 0.35, "Coat Weight": 1.0, "Coat Roughness": 0.08})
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


def pena_prelita(zb, premik, rob, vrat, poti, luze, seme=3):
    """Pena čez rob: venec na ustju bučke, curki po poteh [(x, y, z, polmer)] in luže [(x, y, z, rx, ry, višina)]; mm."""
    rnd = random.Random(seme); telesa = []
    for k in range(90):                                              # venec okoli ustja, na strani curka debelejši
        a = 2 * math.pi * k / 90; d = 0.5 + 0.5 * math.cos(a + 0.75)
        telesa.append(((vrat + 0.6) * math.cos(a), (vrat + 0.6) * math.sin(a), rob + 0.3 + rnd.uniform(-0.4, 0.4), 1.7 + 1.5 * d + rnd.uniform(-0.3, 0.3)))
    for (x0, y0, z0, r0), (x1, y1, z1, r1) in (o for pot in poti for o in zip(pot, pot[1:])):
        l = math.dist((x0, y0, z0), (x1, y1, z1)); n = max(1, int(l / 0.8))
        for j in range(n):
            t = (j + rnd.random()) / n; r = r0 + (r1 - r0) * t; q = r * 0.55
            telesa.append((x0 + (x1 - x0) * t + rnd.uniform(-q, q), y0 + (y1 - y0) * t + rnd.uniform(-q, q) * 0.6, z0 + (z1 - z0) * t + rnd.uniform(-q, q) * 0.6, r * rnd.uniform(0.6, 0.95)))
    for x, y, z, rx, ry, h in luze:
        for _ in range(int(rx * ry * 1.1)):
            a, q = rnd.uniform(0, 6.28), math.sqrt(rnd.random()); v = h * (1 - 0.75 * q * q) * rnd.uniform(0.8, 1.1) * (1 + 0.25 * math.sin(3 * a + x))
            q *= 1 + 0.16 * math.sin(2 * a + 1) + 0.10 * math.sin(5 * a)
            telesa.append((x + rx * q * math.cos(a), y + ry * q * math.sin(a), z + v * 0.25, max(0.7, v * 0.75)))
    # strjeno telo (prevlečena unija krogel) je jedro, po njegovi površini so mehurčki
    ob = M.predmet("prelito-jedro", krogle_mreza("prelito-jedro", telesa, jedro_mat("pena-mokra", True)), None, zb, premik)
    re = ob.modifiers.new("r", "REMESH"); re.mode = "VOXEL"; re.voxel_size = 0.5 * MM
    gl = ob.modifiers.new("g", "SMOOTH"); gl.factor = 0.7; gl.iterations = 22
    bpy.context.view_layer.update()
    me = bpy.data.meshes.new_from_object(ob.evaluated_get(bpy.context.evaluated_depsgraph_get()))
    ob.modifiers.clear(); ob.data = me; M.gladko(me, 180)
    tocke = [(v.co / MM, v.normal.copy()) for v in me.vertices]
    zl = Zlaganje(0.7)
    for rmax, rmin, n in ((2.0, 1.3, 500), (1.3, 0.8, 4000), (0.8, 0.4, 26000)):
        for _ in range(n):
            p, nr = tocke[rnd.randrange(len(tocke))]; r = rnd.uniform(rmin, rmax); s = r * rnd.uniform(-0.55, 0.1)
            zl.dodaj(p.x + nr.x * s, p.y + nr.y * s, p.z + nr.z * s, r)
    M.predmet("prelito-mehurcki", krogle_mreza("prelito-mehurcki", zl.krogle, opna()), None, zb, premik)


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
