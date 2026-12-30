"""Oko 2, korak 5: oko.json za pregledovalnik. Imena in učna besedila delov, podrobnosti in mere ostanejo, kot so v datoteki
(tam se urejajo); vozlišča, tkiva, pogledi, točke delov in števila trikotnikov se zapišejo na novo.
Raba: python podatki.py <oko.json> <oko.glb> <oko-telefon.glb>"""
import json, struct, sys, numpy as np
from mere import *

VIR = ("Lastna gradnja (scripts/atlas/oko2): eno telo iz predznačenih razdalj po merah iz strokovne literature (samo dejstva) – zrklo Bekerman in sod. 2014 "
       "(J Ophthalmol), roženica in leča Atchison & Smith 2000 (Le Grandovo oko), debelina beločnice Vurgese in sod. 2012 (PLoS ONE), "
       "žilnica in mrežnica iz OCT (Margolis & Spaide 2009; Chan in sod. 2006), narastišča premih mišic po Tillauxovi spirali (Apt 1980), "
       "mišice, kitni obroč, škripec in ovojnice vidnega živca po Gray's Anatomy (42. izd.) in Hayreh (vidni živec); fotografska tekstura šarenice "
       "»Realistic Human Eye« (Alexander Antipov, Sketchfab, CC BY 4.0); levo oko")


def tocka(smer, globina):
    """Točka na globini (mm) pod zunanjo ploskvijo v smeri smer (od središča), v metrih."""
    p = tocka_na_zrklu(e(np.asarray(smer, float))); return (p - e(p) * globina) / 1000


m2 = lambda p: [round(float(x), 5) for x in p]


if __name__ == "__main__":
    izhod, rac, tel = sys.argv[1:4]; d = json.load(open(izhod))

    def glb(p): b = open(p, "rb").read(); return json.loads(b[20 : 20 + struct.unpack("<I", b[12:16])[0]])
    voz = {}
    for v in glb(rac)["nodes"]: voz.setdefault(v["extras"]["del"], []).append(v["name"])
    tri = lambda g: sum(a["count"] for a in g["accessors"] if a["type"] == "SCALAR") // 3
    deli = []
    for p in d["deli"]:
        q = {k: v for k, v in p.items() if k in ("id", "ime", "la", "barva", "ucnaBarva", "opis", "opisOs", "opisStudij", "skupina", "sinonimi", "povecava", "sencaOd", "smer")}; q["vozlisca"] = sorted(voz.get(p["id"], []))
        deli.append(q)
    # točke za oznake (metri, koordinate GLB = mm/1000 okoli središča zrkla)
    nr = lambda p: na_rez(np.asarray(p, float) * 1000) / 1000  # metri → metri
    LR = zgradi_misice(samo=("rectus-lateralis",))["rectus-lateralis"]; il = int(np.argmin(np.abs(LR.s - (LR.L - 19.0))))  # sredina trebuha stranske preme mišice
    iz = len(ZIVEC) // 2; oz = e(ZIVEC[iz + 1] - ZIVEC[iz - 1]); nz = np.array([1, -0.45, -0.75]); nz = e(nz - oz * (nz @ oz))  # stran živca proti pogledu
    T = {"rozenica": dict(celota=m2(np.array([0, 0, ZC + R_ROZ]) / 1000), prerez=m2(nr(tocka([0.3, 0, 1], 0.3)))),
         "sarenica": dict(celota=m2(np.array([2.6, 1.6, 9.1 + DZ]) / 1000), prerez=m2(nr(np.array([3.4, 0, 8.95 + DZ]) / 1000))),
         "leca": dict(prerez=m2(nr(np.array([1.2, 0, 7.3 + DZ]) / 1000))), "steklovina": dict(prerez=m2(nr(np.array([1.0, 0, -2.0]) / 1000))),
         "mreznica": dict(prerez=m2(nr(tocka([0.55, 0, -1], 1.35)))), "zilnica": dict(prerez=m2(nr(tocka([-0.75, 0, -0.6], 0.79)))),
         "belocnica": dict(celota=m2(tocka([0.55, 0.45, 0.75], 0)), prerez=m2(nr(tocka([0.95, 0, -0.35], 0.2)))),
         "vidni-zivec": dict(celota=m2((ZIVEC[iz] + nz * 2.1) / 1000), prerez=m2(nr(ZIVEC[len(ZIVEC) // 2] / 1000))),
         "misice": dict(celota=m2((LR.P[il] + LR.N[il] * LR.b[il]) / 1000), prerez=m2(nr(LR.P[il] / 1000)))}
    for q in deli:
        if q["id"] in T: q["tocke"] = T[q["id"]]
        if q["id"] == "vidni-zivec": q["smer"] = [1, -0.45, -0.75]  # od zadaj spodaj med stransko in spodnjo premo mišico: od spredaj je v celoti zakrit
    moker = dict(sijaj=0.05, rob=0.04, aoPbr=0.45, aoTekstura=0.85)
    TK = {"beločnica": dict(barva="#efe9e1", lak=0.3, lakHrap=0.55, robBarva="#ffe4da", **moker),
          "roženica": dict(barva="#f4fbff", tekstura=False, hrap=0.06, lak=0.5, lakHrap=0.04, prosojnost=0.012, fresnel=0.22, spekular=0.5, zrcalo=True, rob=0.3, robBarva="#8fbdd6", ao=0, zrno=0, relief=0, ucnaProsojnost=1, ucnaRob=[0.06, 0.85],
                          limbus=dict(barva="#a9aeae", barva2="#e6e1da", moc=0.95, sredisce=[0, 0, round(ZC / 1000, 5)], os=[0, 0, 1], r0=0.0053, r1=0.0058)),
          # notranja ploskev roženice: v mreži ostane (zaprto telo), vidna je samo ena lupina z odsevom
          # zakotje sprednjega prekata: dvostransko, da poševen pogled skozi rob roženice vidi steno in ne praznine
          "zakotje": dict(barva="#8d8174", lak=0.0, dvostransko=True, presevnost=0, spekular=0.3, **moker),
          # podloga: beločnica pod narastišči mišic in živec pod kitnim obročem (vidna, ko so mišice skrite); stik: meja roženice z beločnico
          "podloga": dict(barva="#efe9e1", lak=0.3, lakHrap=0.55, robBarva="#ffe4da", zamik=2, **moker), "stik": dict(barva="#d9d2c8", lak=0.0, dvostransko=True, presevnost=0, **moker),
          "roženica-n": dict(barva="#f4fbff", tekstura=False, hrap=1, lak=0, prosojnost=0.004, spekular=0, rob=0, ao=0, zrno=0, relief=0),
          "šarenica": dict(barva="#6f4a2c", lak=0.0, spekular=0.18, ucnaGladko=True, **dict(moker, sijaj=0, rob=0.0)), "ciliarnik": dict(barva="#4b2a1c", lak=0.0, spekular=0.25, **dict(moker, sijaj=0, rob=0.0)),
          "mrežnica": dict(barva="#cc5832", lak=0.0, spekular=0.2, **dict(moker, sijaj=0, rob=0.0)), "papila": dict(barva="#f0d3a4", lak=0.25, lakHrap=0.6, **moker),
          "živec": dict(barva="#e6dccb", lak=0.3, lakHrap=0.6, **moker), "mišica": dict(barva="#a8443a", lak=0.10, lakHrap=0.8, spekular=0.42, robBarva="#ff8a7a", **moker),
          "konec": dict(barva="#e9dfc8", lak=0.1, lakHrap=0.6, sijaj=0.04, rob=0.0, aoPbr=0.0, aoTekstura=0.6),
          "leča": dict(barva="#f3e4b6", tekstura=False, hrap=0.3, spekular=0.3, lak=0.4, lakHrap=0.1, prosojnost=0.42, fresnel=0.15, rob=0.03, robBarva="#fff0c8", ao=0.3, zrno=0, relief=0, globina=True),
          # globina: v celoti je steklovina neprozorna in črna (zenica); brez zapisa globine je skoznjo gledala papila
          "steklovina": dict(barva="#cfe3ea", tekstura=False, hrap=1, lak=0, spekular=0, prosojnost=0.03, fresnel=0.05, rob=0, ao=0, zrno=0, relief=0, globina=True),
          "vlakna": dict(barva="#efe9dc", tekstura=False, hrap=0.5, lak=0.1, prosojnost=0.6, rob=0.05, ao=0.3, zrno=0),
          "rez": dict(barva="#e9e2d6", lak=0.08, lakHrap=0.6, sijaj=0.03, rob=0.0, aoPbr=0.0, aoTekstura=0.0),
          # prozorna rezna ploskev roženice in leče: skoznjo se vidi globina očesa; globina=True, da skoznjo ne rišejo tkiva za njo še enkrat
          "rez-prozorno": dict(barva="#e6ecea", lak=0.05, lakHrap=0.5, spekular=0.3, sijaj=0, rob=0, prosojnost=0.62, ucnaProsojnost=1, globina=True, aoPbr=0, aoTekstura=0),
          "rez-steklovina": dict(barva="#dcecf2", lak=0, prosojnost=0.03, ucnaProsojnost=0.46, brezIzbire=True, spekular=0.1, sijaj=0, rob=0, aoPbr=0, aoTekstura=0)}
    for k in ("roženica", "roženica-n", "leča", "steklovina", "vlakna"): TK[k]["normala"] = 0  # brez UV: v učnih barvah brez mape normal
    for k in ("beločnica", "zakotje", "podloga", "stik", "roženica", "roženica-n", "šarenica", "ciliarnik", "mrežnica", "papila", "živec", "mišica", "konec", "leča", "steklovina", "vlakna"): TK[k + "-p"] = dict(TK[k])
    for t in TK.values(): t["naRezu"] = True  # tap po pravi mreži (tanke plasti: groba mreža je zamenjala šarenico z beločnico)
    for q in deli:
        if q["id"] == "sarenica": q["barva"] = "#c8702a"  # rjavooranžna: v učnih barvah jasno drugačna od svetlo rumene leče
    crna = dict(barva="#050303", prosojnost=1, sijaj=0, lak=0, ucnaBarva="#050303")
    rob = dict(ucnaBarva="#8fa3ad")  # rob roženice v beločnici: v učnih barvah umirjen, ne bel obroč ob šarenici
    skrij_c = ["rez", "rez-prozorno", "rez-steklovina", "leča", "leča-p", "vlakna", "vlakna-p"]
    izh = dict(organ="oko", vir=VIR, tkiva=TK, deli=deli, prerezBrezRavnine=True,
               pogledi=dict(celota=dict(pogled=[0.55, 0.22, 1], tocke=["rozenica", "sarenica", "belocnica", "misice", "vidni-zivec"], skrijTkiva=skrij_c, tkiva={"steklovina": crna, "steklovina-p": crna, "stik": rob, "stik-p": rob, "zakotje": rob, "zakotje-p": rob},
                                        okvir=dict(sredisce=[-0.001, 0.0, -0.0095], polmer=0.97, polmerTelefon=1.06)),
                            prerez=dict(pogled=[0.62, 1.0, 0.12], tocke=["rozenica", "leca", "steklovina", "mreznica", "zilnica", "vidni-zivec"],
                                        skrijTkiva=["stik"] + [k for k in TK if k.endswith("-p")], tkiva={"roženica": dict(lak=0.0), "zakotje": rob, "leča": dict(dvostransko=True, prosojnost=0.6, lak=0.0)}, okvir=dict(sredisce=[-0.001, 0.0, -0.0022], polmer=0.85, polmerTelefon=1.02))),
               podrobnosti=d["podrobnosti"], velikost=0.046, trikotniki=dict(racunalnik=tri(glb(rac)), telefon=tri(glb(tel))), luci=d["luci"], mere=d["mere"], pbr=True)
    izh.pop("prerezBrezRavnine")
    json.dump(izh, open(izhod, "w"), ensure_ascii=False, indent=1); open(izhod, "a").write("\n"); print("deli", len(deli), "brez vozlišč", [q["id"] for q in deli if not q["vozlisca"]])
