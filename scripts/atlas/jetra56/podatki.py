"""Jetra 56, korak 6: jetra.json – tkiva, pogleda in vozlišča; besedila delov ostanejo nespremenjena.
Raba: python podatki.py <jetra.glb> <jetra-telefon.glb> <jetra.json>"""
import sys, json, struct
from telo import SA, CA


def glb(p): b = open(p, "rb").read(); n = struct.unpack("<I", b[12:16])[0]; return json.loads(b[20 : 20 + n])


def main(pc, tel, pot):
    j = json.load(open(pot, encoding="utf8")); g, t = glb(pc), glb(tel); tri = lambda x: sum(x["accessors"][p["indices"]]["count"] // 3 for m in x["meshes"] for p in m["primitives"]); T = j["tkiva"]
    j["vir"] = "Lastna geometrija Evklid (scripts/atlas/jetra56): režnji, žolčnik, žolčna izvodila, drevesa portalne vene, jetrne arterije in jetrnih ven, spodnja votla vena, vezi in rezna ploskev po učbeniških anatomskih merah"
    for x in T.values():
        for k in ("detajl", "zrno", "f", "lise", "liseBarva", "celice", "relief", "senca", "sencaBarva", "mapa"): x.pop(k, None)
    skupno = dict(ao=0.85, aoTekstura=0.9, rob=0.03, sijaj=0.04)
    T["jetra"].update(skupno, barva="#6f281c", hrap=0.52, lak=0.08, lakHrap=0.42, sijajBarva="#ffc9b8", robBarva="#ff9a86", aoPbr=0.55, spekular=0.42)
    T["zolcnik"].update(skupno, barva="#4d5d24", lak=0.07, lakHrap=0.5, robBarva="#c3cc80", aoPbr=0.55, spekular=0.4); T["zolcevod"].update(skupno, barva="#748436", lak=0.05, lakHrap=0.6, aoPbr=0.65, spekular=0.3)
    T["portalna"].update(skupno, barva="#57477a", lak=0.05, lakHrap=0.6, aoPbr=0.65, spekular=0.28); T["arterija"].update(skupno, barva="#9a241b", lak=0.05, lakHrap=0.6, aoPbr=0.65, spekular=0.28); T["vena"].update(skupno, barva="#465682", lak=0.05, lakHrap=0.6, aoPbr=0.65, spekular=0.28)
    T["vez"].update(skupno, barva="#c79a78", lak=0.08, lakHrap=0.5, aoPbr=0.6); T["guba"].update(skupno, barva="#d2a58c", lak=0.10, lakHrap=0.5, aoPbr=0.6, prosojnost=0.36)
    rez = dict(sijaj=0.04, rob=0.02, robBarva="#ffb9a4", aoPbr=0.62, aoTekstura=0.9, brezReza=True, naRezu=True)
    T["jetra-p"] = dict(barva="#8b3727", lak=0.08, lakHrap=0.5, spekular=0.42, **rez); T["zolcnik-p"] = dict(barva="#6f6a26", lak=0.04, lakHrap=0.6, spekular=0.3, **rez)
    for k in ("portalna", "arterija", "vena", "zolcevod"): T[k + "-p"] = dict(barva=T[k]["barva"], lak=0.14, lakHrap=0.6, spekular=0.45, **rez)
    for k, x in T.items(): x["odsevMeja"] = 0.34 if k == "jetra" else 0.18  # brez belih pik ob obrisih in stikih
    P = [k for k in T if k.endswith("-p")]; j["prerez"] = {"ravnine": [{"n": [0, round(-SA, 6), round(-CA, 6)], "d": 0.00002}], "brezPokrova": [d["id"] for d in j["deli"]]}; v = {}
    for n in g["nodes"]: v.setdefault(n["extras"]["del"], []).append(n["name"])
    for d in j["deli"]:
        d["vozlisca"] = sorted(v[d["id"]])
        d["ovoj"] = False  # izbira dela nikoli ne skrije drugih (portalna vena ob žolčevodu)
        if d["id"] == "repasti-rezenj": d["smer"] = [-0.25, -0.35, -1]  # od spredaj ga ni videti
        if d["id"] == "srpasta-vez": d["barva"] = "#ffd400"  # prosojna guba: bledi odtenek se ob izbiri ni ločil
        if not d["id"].endswith(("-rezenj", "-vez")): d["sencaOd"] = "desni-rezenj"
    c, p = j["pogledi"]["celota"], j["pogledi"]["prerez"]; c.update(pogled=[0.0, -0.08, 1], skrijTkiva=P); p.update(pogled=[0.0, 0.34, 1], skrijTkiva=[k for k in T if k not in P]); p.pop("tkiva", None)
    j["luci"][1]["moc"] = 0.4
    j["trikotniki"] = dict(racunalnik=tri(g), telefon=tri(t)); json.dump(j, open(pot, "w", encoding="utf8"), ensure_ascii=False, indent=1); open(pot, "a").write("\n"); print("jetra.json", j["trikotniki"])


if __name__ == "__main__": main(*sys.argv[1:4])
