"""Primerjalno srce (Opus 5.6), korak 6: JSON za pregledovalnik. Imena in učna besedila delov so ista kot pri dosedanjem srcu
(isti deli, da je primerjava poštena); mreže, tkiva, prerez in pogledi so novi.
Raba: python podatki.py <srce.json> <mreza-racunalnik.pkl> <srce-56.glb> <srce-56-telefon.glb> <izhod.json>"""
import json, pickle, struct, sys

if __name__ == "__main__":
    stari, mreza, rac, tel, izhod = sys.argv[1:6]; d = json.load(open(stari)); m = pickle.load(open(mreza, "rb")); n, D = m["rezN"], float(m["rezD"])

    def glb(p): b = open(p, "rb").read(); return json.loads(b[20 : 20 + struct.unpack("<I", b[12:16])[0]])
    voz = {}
    for v in glb(rac)["nodes"]: voz.setdefault(v["extras"]["del"], []).append(v["name"])
    tri = lambda g: sum(a["count"] for a in g["accessors"] if a["type"] == "SCALAR") // 3
    skupine = {p.get("skupina") for p in d["deli"]}; deli = []
    for p in d["deli"]:
        q = {k: v for k, v in p.items() if k in ("id", "ime", "la", "barva", "ucnaBarva", "opis", "opisOs", "opisStudij", "skupina", "sinonimi", "povecava")}; q["vozlisca"] = voz.get(p["id"], [])
        if q["vozlisca"] or p["id"] in skupine: deli.append(q)
    moker = dict(sijaj=0.05, rob=0.04, aoPbr=0.45, aoTekstura=0.85); T = {
        "epikard": dict(barva="#8d2c26", lak=0.32, lakHrap=0.66, robBarva="#ff7a66", **moker), "endokard": dict(barva="#c9766c", lak=0.4, lakHrap=0.6, robBarva="#ffb0a0", **moker), "zila": dict(barva="#e3c0b0", lak=0.26, lakHrap=0.75, robBarva="#ffd9c8", **moker), "svetlina": dict(barva="#d9a898", lak=0.2, lakHrap=0.7, robBarva="#ffc9b8", **moker),
        "rez": dict(barva="#a5382f", lak=0.34, lakHrap=0.7, robBarva="#ff9a88", brezReza=True, sijaj=0.04, rob=0.0, aoPbr=0.0, aoTekstura=0.9), "zaklopka": dict(barva="#f1e3cd", lak=0.35, lakHrap=0.6, dvostransko=True, presevnost=0.4, robBarva="#fff2dc", **moker), "tetiva": dict(barva="#f5e9d6", lak=0.3, lakHrap=0.6, robBarva="#ffffff", **moker),
        "arterija": dict(barva="#b51613", lak=0.3, lakHrap=0.5, robBarva="#ff8070", **moker), "vena": dict(barva="#373c80", lak=0.3, lakHrap=0.5, robBarva="#8a94ff", **moker), "prevodni": dict(barva="#f5c229", lak=0.2, lakHrap=0.6, robBarva="#ffe48a", **moker)}
    izh = dict(organ="srce-56", vir="Lastna gradnja (scripts/atlas/srce56) iz povprečnega CT-srca: Rodero in sod. 2021, Zenodo 4593739 (CC BY 4.0); velike žile, zaklopke in venčno žilje po anatomskih merah", tkiva=T,
        prerez=dict(ravnine=[dict(n=[float(x) for x in n], d=-D / 1000)], temnenje=dict(razdalja=0.035, moc=0.32, odprtost=True)),
        pogledi=dict(celota=dict(pogled=[0.2, 0.12, 1], tocke=["levi-prekat", "desni-prekat", "desni-preddvor", "aorta", "pljucno-deblo", "vencne-arterije"], skrijDele=["prevodni-sistem"], skrijTkiva=["rez"], okvir=dict(polmer=1.1, polmerTelefon=1.1)),
            prerez=dict(pogled=[-0.033, 0.4478, 0.8935], tocke=["levi-prekat", "desni-prekat", "levi-preddvor", "desni-preddvor", "av-zaklopki"], skrijDele=["prevodni-sistem", "brahiocefalicni-veni", "brahiocefalicno-deblo", "leva-skupna-karotida", "leva-podkljucnicna-arterija"], skrijMreze=["pljucno-deblo", "v-azygos"], tkiva=dict(endokard=dict(svetlost=1.08), zaklopka=dict(svetlost=1.05)), okvir=dict(sredisce=[-0.004, 0.008, 0.0], polmer=0.76))),
        deli=deli, podrobnosti=d["podrobnosti"], mere=d["mere"], velikost=0.2, trikotniki=dict(racunalnik=tri(glb(rac)), telefon=tri(glb(tel))), luci=d["luci"], pbr=True)
    json.dump(izh, open(izhod, "w"), ensure_ascii=False, indent=1); open(izhod, "a").write("\n"); print("deli", len(deli), "manjkajo", [p["id"] for p in d["deli"] if p["id"] not in {q["id"] for q in deli}])
