"""Korak 6: srce.json za pregledovalnik. Imena in učna besedila delov, podrobnosti in mere ostanejo, kot so v datoteki (tam se
urejajo); vozlišča, tkiva, pogledi in števila trikotnikov se zapišejo na novo.
Raba: python podatki.py <srce.json> <srce.glb> <srce-telefon.glb>"""
import json, struct, sys

if __name__ == "__main__":
    izhod, rac, tel = sys.argv[1:4]; d = json.load(open(izhod))

    def glb(p): b = open(p, "rb").read(); return json.loads(b[20 : 20 + struct.unpack("<I", b[12:16])[0]])
    voz = {}
    for v in glb(rac)["nodes"]: voz.setdefault(v["extras"]["del"], []).append(v["name"])
    tri = lambda g: sum(a["count"] for a in g["accessors"] if a["type"] == "SCALAR") // 3
    skupine = {p.get("skupina") for p in d["deli"]}; deli = []
    for p in d["deli"]:
        q = {k: v for k, v in p.items() if k in ("id", "ime", "la", "barva", "ucnaBarva", "opis", "opisOs", "opisStudij", "skupina", "sinonimi", "povecava", "ovoj")}; q["vozlisca"] = voz.get(p["id"], [])
        if q["vozlisca"] or p["id"] in skupine: deli.append(q)
    moker = dict(sijaj=0.05, rob=0.04, aoPbr=0.45, aoTekstura=0.85); T = {
        "epikard": dict(barva="#8d2c26", lak=0.32, lakHrap=0.66, robBarva="#ff7a66", **moker), "endokard": dict(barva="#c9766c", dvostransko=True, lak=0.4, lakHrap=0.6, robBarva="#ffb0a0", **moker), "zila": dict(barva="#e3c0b0", lak=0.26, lakHrap=0.75, robBarva="#ffd9c8", **moker), "svetlina": dict(barva="#d9a898", lak=0.4, lakHrap=0.6, robBarva="#ffb0a0", **moker),
        "rez": dict(barva="#a5382f", lak=0.10, lakHrap=0.55, robBarva="#ff9a88", sijaj=0.04, rob=0.0, aoPbr=0.0, aoTekstura=0.9), "zaklopka": dict(barva="#f1e3cd", lak=0.35, lakHrap=0.6, dvostransko=True, presevnost=0.4, robBarva="#fff2dc", **moker), "tetiva": dict(barva="#f5e9d6", lak=0.3, lakHrap=0.6, robBarva="#ffffff", **moker),
        "arterija": dict(barva="#b51613", lak=0.3, lakHrap=0.5, robBarva="#ff8070", **moker), "vena": dict(barva="#373c80", lak=0.3, lakHrap=0.5, robBarva="#8a94ff", **moker), "prevodni": dict(barva="#f5c229", lak=0.2, lakHrap=0.6, robBarva="#ffe48a", **moker)}
    for k in ("arterija", "vena"): T[k]["naRezu"] = True  # tap: prava mreža, v grobi kopiji se tanka žila zlije
    for k in ("epikard", "zila", "svetlina", "zaklopka", "tetiva", "arterija", "vena"): T[k + "-p"] = dict(T[k])  # pokrov: v prerezu skrit
    izh = dict(organ="srce", vir="Lastna gradnja (scripts/atlas/srce56) iz povprečnega CT-srca: Rodero in sod. 2021, Zenodo 4593739 (CC BY 4.0); velike žile, zaklopke in venčno žilje po anatomskih merah", tkiva=T,
        pogledi=dict(celota=dict(pogled=[0.2, 0.12, 1], tocke=["levi-prekat", "desni-prekat", "desni-preddvor", "aorta", "pljucno-deblo", "vencne-arterije"], skrijDele=["prevodni-sistem"], skrijTkiva=["rez"], okvir=dict(sredisce=[0.0, 0.015, 0.0], polmer=1.1, polmerTelefon=1.02)),
            prerez=dict(pogled=[0.66, 0.2, 0.9], tocke=["levi-prekat", "desni-prekat", "desni-preddvor", "av-zaklopki", "pljucna-zaklopka", "aorta"], skrijDele=["prevodni-sistem"], skrijTkiva=[k for k in T if k.endswith("-p")], tkiva=dict(zaklopka=dict(svetlost=1.0)), okvir=dict(sredisce=[-0.004, 0.014, 0.0], polmer=1.07, polmerTelefon=0.93))),
        deli=deli, podrobnosti=d["podrobnosti"], mere=d["mere"], velikost=0.2, trikotniki=dict(racunalnik=tri(glb(rac)), telefon=tri(glb(tel))), luci=d["luci"], pbr=True)
    json.dump(izh, open(izhod, "w"), ensure_ascii=False, indent=1); open(izhod, "a").write("\n"); print("deli", len(deli), "manjkajo", [p["id"] for p in d["deli"] if p["id"] not in {q["id"] for q in deli}])
