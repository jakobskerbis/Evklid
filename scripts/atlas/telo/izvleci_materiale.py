# Iz Startup.blend (Z-Anatomy, CC BY-SA 4.0) prebere, katera ploskev katere strukture ima kateri material. Objavljeni
# modeli (public/3d/modeli/telo*/) imajo namreč na strukturo en sam material, vir pa jih ima več: mišica ima trebuh in
# kiti, kost ima sklepni hrustanec. Izhod uporabi drugo_tkivo.mjs, ki to zapiše v oglišča objavljenih modelov.
# Zagon (bpy 5.2 ali Blender): python izvleci_materiale.py -- <Startup.blend> <izhodna mapa>
# Izhod: <mapa>/<sistem>.json (struktura → seznam materialov) in <mapa>/<sistem>.bin (na trikotnik 9 × float32 v osi glTF,
# nato 1 × float32 zaporedna številka materiala).
import json, os, re, struct, sys
import bpy
import numpy as np

vir, izhod = sys.argv[sys.argv.index("--") + 1:][:2]
os.makedirs(izhod, exist_ok=True)
SISTEMI = {"okostje": "1:", "misice": "4:"}
NEVIDNO = re.compile(r"\.(j|g)$")

for sistem, zacetek in SISTEMI.items():
    bpy.ops.wm.read_factory_settings(use_empty=True)
    with bpy.data.libraries.load(vir, link=True) as (od, do):
        do.collections = [c for c in od.collections if c.startswith(zacetek)][:1]
    koren = do.collections[0]
    tmp = bpy.data.collections.new("vir")
    bpy.context.scene.collection.children.link(tmp)
    src = [o for o in koren.all_objects if o.type == "MESH" and not NEVIDNO.search(o.name)]
    for o in src:
        tmp.objects.link(o)
    dg = bpy.context.evaluated_depsgraph_get()
    opis, kosi, n = {}, [], 0
    for o in src:
        ev = o.evaluated_get(dg)
        me = ev.to_mesh()
        if me is None or not me.polygons:
            continue
        me.calc_loop_triangles()
        nt = len(me.loop_triangles)
        co = np.empty(len(me.vertices) * 3, np.float32); me.vertices.foreach_get("co", co); co = co.reshape(-1, 3)
        M = np.array(ev.matrix_world, dtype=np.float64)
        co = co @ M[:3, :3].T + M[:3, 3]
        co = np.stack([co[:, 0], co[:, 2], -co[:, 1]], 1)                # Blender Z gor → glTF Y gor
        tri = np.empty(nt * 3, np.int32); me.loop_triangles.foreach_get("vertices", tri)
        mat = np.empty(nt, np.int32); me.loop_triangles.foreach_get("material_index", mat)
        P = co[tri].reshape(nt, 9)
        opis[o.name] = {"od": n, "n": nt, "materiali": [m.name if m else "" for m in me.materials]}
        kosi.append(np.concatenate([P, mat[:, None].astype(np.float64)], 1).astype("<f4"))
        n += nt
        ev.to_mesh_clear()
    np.concatenate(kosi).tofile(os.path.join(izhod, sistem + ".bin"))
    json.dump(opis, open(os.path.join(izhod, sistem + ".json"), "w"), ensure_ascii=False)
    print(f"[materiali] {sistem}: {len(opis)} struktur, {n} trikotnikov", flush=True)
