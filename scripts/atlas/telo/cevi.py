# Iz Startup.blend (Z-Anatomy, CC BY-SA 4.0) prebere osi in polmere vseh cevk: žil, živcev, sečevodov in izvodil. V viru so
# to gladke Bézierjeve krivulje, prvi izvoz (izvozi-z-anatomy.py, CURVE_RES = 2) pa jih je vzorčil le dvakrat na odsek, zato so
# bile v atlasu lomljene. Mrežo iz osi naredi cevi.mjs.
# Zagon (bpy 5.2 ali Blender): python cevi.py -- <Startup.blend> <izhod.json>
# Izhod: { sistem: { struktura: [[[x, y, z, polmer], …], …] } }, metri, osi glTF (Y gor); 12 vzorcev na odsek.
import json
import sys
import bpy
import mathutils

vir, izhod = sys.argv[sys.argv.index("--") + 1:][:2]
SISTEMI = {"zile": "5:", "zivcevje": "7:", "organi": "8:"}
N = 12


def lega(o):
    """Lega v svetu iz verige staršev (matrix_world povezanih predmetov zunaj prizora ni izračunana)."""
    return (lega(o.parent) @ o.matrix_parent_inverse if o.parent else mathutils.Matrix()) @ o.matrix_basis


bpy.ops.wm.read_factory_settings(use_empty=True)
with bpy.data.libraries.load(vir, link=True) as (od, do):
    imena = {k: next(c for c in od.collections if c.startswith(z)) for k, z in SISTEMI.items()}
    do.collections = list(imena.values())
ven = {}
for sistem, ime in imena.items():
    d = ven[sistem] = {}
    for o in bpy.data.collections[ime].all_objects:
        c = o.data
        if o.type != "CURVE" or o.name.endswith((".j", ".g")) or o.name == "Jejunum":   # tanko črevo naredi tanko_crevo.py
            continue
        # krivulje s prerezom iz drugega predmeta, spremembami ali brez debeline ostanejo, kot so
        if c.bevel_mode != "ROUND" or c.taper_object or c.extrude or c.bevel_depth <= 0 or any(m.type not in ("SUBSURF", "SOLIDIFY") for m in o.modifiers) or any(s.type != "BEZIER" for s in c.splines):
            print("CEVI preskočim", o.name)
            continue
        M = lega(o)
        merilo = sum(abs(x) for x in M.to_scale()) / 3   # desna stran je zrcaljena (negativno merilo)
        nizi = []
        for s in c.splines:
            T = list(s.bezier_points)
            pari = list(zip(T, T[1:])) + ([(T[-1], T[0])] if s.use_cyclic_u else [])
            if not pari:
                continue
            niz = []
            for i, (a, b) in enumerate(pari):
                for k in range(N + (i == len(pari) - 1)):
                    t = k / N; u = 1 - t
                    p = M @ (a.co * u ** 3 + a.handle_right * 3 * u * u * t + b.handle_left * 3 * u * t * t + b.co * t ** 3)
                    r = (a.radius + (b.radius - a.radius) * t * t * (3 - 2 * t)) * c.bevel_depth * merilo
                    niz.append([round(v, 6) for v in (p.x, p.z, -p.y, r)])
            nizi.append(niz)
        if nizi:
            d[o.name] = nizi
    print("CEVI", sistem, len(d), sum(len(n) for v in d.values() for n in v))
with open(izhod, "w", encoding="utf-8") as f:
    json.dump(ven, f, ensure_ascii=False, separators=(",", ":"))
