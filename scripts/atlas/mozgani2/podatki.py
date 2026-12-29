"""Možgani 2, korak 8: mozgani.json za pregledovalnik. Imena in učna besedila delov, podrobnosti in mere ostanejo, kot so v datoteki;
vozlišča, tkiva, pogledi, točke delov in števila trikotnikov se zapišejo na novo. Raba: python podatki.py <json> <glb> <telefon.glb> <mapa>"""
import json, pickle, struct, sys, numpy as np
from scipy.spatial import cKDTree
from tekstura import v_glb, MERILO

VIR = ("Ena zaprta ploskev iz posnetka 7T MRI celih človeških možganov z ločljivostjo 0,1 mm (Edlow in sod. 2019, OpenNeuro ds002179, CC0): skorja, mali možgani, deblo, "
       "medmožgani, žuljevo telo in barva reza; režnji po FreeSurferjevih oznakah 16 oseb (fMRIPrep, OpenNeuro ds000001, CC0). Dodano po anatomskih merah: ravna vratna hrbtenjača "
       "pod podaljšano hrbtenjačo, gladka češerika, hipofiza s pecljem, "
       "vidna živca s križiščem in traktoma (potek po posnetku, okrogel presek), vohalni progi z betičema in mamilarni telesci, žleb na mostu, narisane površinske "
       "žilice in hladnejši odtenek sten možganskih prekatov; brazde spodnjega čelnega režnja so poudarjene; stena tretjega prekata je zglajena in med stisnjenima talamusoma razprta, zato je stik med njima prikazan le tam, kjer je na posnetku zares zraščen (≈ 10 × 5 mm); gradnja scripts/atlas/mozgani2")
TOCKE = dict(celni=dict(celota=(-54, 28, 18)), temenski=dict(celota=(-56, -45, 44)), senceni=dict(celota=(-68, -20, -12)), zatilni=dict(celota=(-34, -92, -2)), mali=dict(celota=(-42, -66, -44), prerez=(0, -59, -23)),
             deblo=dict(celota=(-7, -43, -66), prerez=(0, -23, -36)), zuljevo=dict(prerez=(0, 2, 24)), forniks=dict(prerez=(0, 17, 10)), hipofiza=dict(prerez=(0, 3.5, -31.4)), cesarika=dict(prerez=(0, -28.6, 0.6)), talamus=dict(prerez=(0, -13, 6)), hipotalamus=dict(prerez=(-3, -2, -9)), limbicni=dict(prerez=(-4, 6, 34)))


def main(izhod, rac, tel, m):
    d = json.load(open(izhod)); glb = lambda p: (lambda b: json.loads(b[20 : 20 + struct.unpack("<I", b[12:16])[0]]))(open(p, "rb").read()); g, gt = glb(rac), glb(tel); voz = {}
    for v in g["nodes"]: voz.setdefault(v["extras"]["del"], []).append(v["name"])
    tri = lambda q: sum(a["count"] for a in q["accessors"] if a["type"] == "SCALAR") // 3; K = pickle.load(open(f"{m}/mreza-racunalnik.pkl", "rb"))["kosi"]; deli = []
    for p in d["deli"]:
        q = {k: v for k, v in p.items() if k not in ("vozlisca", "tocke")}; q["vozlisca"] = sorted(voz.get(p["id"], []))
        for pogled, t in TOCKE.get(p["id"], {}).items():
            X = np.vstack([k["V"][k["F"]][k["del_"] == p["id"]].mean(1) for k in (K[:1] if pogled == "celota" else K[::2])]); i = cKDTree(X).query(t)[1]; q.setdefault("tocke", {})[pogled] = [round(float(x), 5) for x in v_glb(X[i : i + 1])[0] * MERILO / 1000]
        deli.append(q)
    skupno = dict(sijaj=0.05, rob=0.05, robBarva="#ffd2c6", aoPbr=0.45, aoTekstura=0.9, spekular=0.6, zrno=0, relief=0)
    TK = {"skorja": dict(barva="#d9a79a", lak=0.16, lakHrap=0.5, **skupno), "mali": dict(barva="#c4917f", lak=0.12, lakHrap=0.5, **skupno), "deblo": dict(barva="#dfbba7", lak=0.14, lakHrap=0.5, **skupno),
          "bela": dict(barva="#ead9c6", lak=0.14, lakHrap=0.5, **skupno), "medmozgani": dict(barva="#cfa394", lak=0.14, lakHrap=0.5, **skupno)}
    for k in list(TK): TK[k + "-p"] = dict(TK[k])
    TK["rez"] = dict(barva="#e6d6c4", lak=0.10, lakHrap=0.55, sijaj=0.03, rob=0.0, spekular=0.5, aoPbr=0.0, aoTekstura=0.0, zrno=0, relief=0)
    for t in TK.values(): t["naRezu"] = True  # tap po pravi mreži: groba mreža je na rezu zamenjala tanke dele (forniks, pretin, komisure)
    sre = lambda q: [round(float(x), 4) for x in (lambda X: (X.max(0) + X.min(0)) / 2)(np.vstack([v_glb(k["V"][k["F"][q(k)]].reshape(-1, 3)) for k in K])) * MERILO / 1000]  # središče vidnega (vrtenje v prerezu okoli ohranjene poloble)
    sc = sre(lambda k: k["tk"] != "rez"); sp = sre(lambda k: ~np.char.endswith(k["tk"].astype(str), "-p")); sp[0] = round(sp[0] * 0.8, 4); sp[1] = round(sp[1] - 0.002, 4)
    izh = dict(organ="mozgani", vir=VIR, tkiva=TK, deli=deli,
               pogledi=dict(celota=dict(pogled=[1, 0.1, 0.2], tocke=["celni", "temenski", "senceni", "zatilni", "mali", "deblo"], skrijTkiva=["rez"], okvir=dict(sredisce=sc, polmer=1.02)),
                            prerez=dict(pogled=[-1, 0.06, 0.05], tocke=["zuljevo", "talamus", "hipotalamus", "limbicni", "mali", "deblo"], skrijTkiva=[k for k in TK if k.endswith("-p")], okvir=dict(sredisce=sp, polmer=1.0, polmerTelefon=1.05))),
               podrobnosti=d["podrobnosti"], velikost=d["velikost"], trikotniki=dict(racunalnik=tri(g), telefon=tri(gt)), luci=d["luci"], mere=d["mere"], pbr=True)
    for k in d:
        if k not in izh and k != "prerez": izh[k] = d[k]; print("ohranjeno", k)
    json.dump(izh, open(izhod, "w"), ensure_ascii=False, indent=1); open(izhod, "a").write("\n"); print("deli", len(deli), "brez vozlišč", [q["id"] for q in deli if not q["vozlisca"]], izh["trikotniki"])


if __name__ == "__main__": main(*sys.argv[1:5])
