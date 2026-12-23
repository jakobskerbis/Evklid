"""Pljuča 56, korak 6: pljuca.json – tkiva, pogleda in vozlišča; besedila delov ostanejo nespremenjena.
Raba: python podatki.py <pljuca.glb> <pljuca-telefon.glb> <pljuca.json>"""
import sys, json, struct


def glb(p): b = open(p, "rb").read(); n = struct.unpack("<I", b[12:16])[0]; return json.loads(b[20 : 20 + n])


def main(pc, tel, pot):
    j = json.load(open(pot, encoding="utf8")); g, t = glb(pc), glb(tel); tri = lambda x: sum(x["accessors"][p["indices"]]["count"] // 3 for m in x["meshes"] for p in m["primitives"])
    j["vir"] = "Lastna geometrija Evklid (scripts/atlas/pljuca56): režnji, špranje, dihalno in žilni drevesi, sapnik in rezna ploskev po učbeniških anatomskih merah"
    T = j["tkiva"]; skupno = dict(sijaj=0.05, aoPbr=0.55, aoTekstura=0.9, rob=0.02)
    for x in T.values():
        for k in ("detajl", "zrno", "f", "lise", "liseBarva", "lise2", "lise2Barva", "lise2F", "celice", "relief", "senca", "sencaBarva", "mapa"): x.pop(k, None)
    T["pljuca"].update(skupno, barva="#cf9891", lak=0.06, lakHrap=0.72, robBarva="#ffc4ba", spekular=0.34)
    T["dihalna"].update(skupno, barva="#dfccb4", lak=0.14, lakHrap=0.5, spekular=0.5); T["pljucna-arterija"].update(skupno, barva="#41579f", lak=0.07, lakHrap=0.45, spekular=0.5); T["pljucna-vena"].update(skupno, barva="#ab2a22", lak=0.16, lakHrap=0.45, spekular=0.5)
    for k in ("dihalna", "pljucna-arterija", "pljucna-vena"): T[k + "-v"].update(skupno, barva=T[k]["barva"], lak=0.1, lakHrap=0.5, spekular=0.45)
    rez = dict(sijaj=0.04, rob=0.02, robBarva="#ffb9a4", aoPbr=0.62, aoTekstura=0.9, brezReza=True, naRezu=True)
    T["pljuca-p"] = dict(barva="#d2958a", lak=0.05, lakHrap=0.7, spekular=0.4, **rez); T["dihalna-p"] = dict(barva="#dfccb4", lak=0.24, lakHrap=0.55, spekular=0.55, **rez); T["pljucna-arterija-p"] = dict(barva="#41579f", lak=0.18, lakHrap=0.55, spekular=0.5, **rez); T["pljucna-vena-p"] = dict(barva="#ab2a22", lak=0.18, lakHrap=0.55, spekular=0.5, **rez)
    P = [k for k in T if k.endswith("-p")]; j["prerez"] = {"ravnine": [{"n": [0, 0.12, -0.99277], "d": -0.020848, "rocno": True}], "brezPokrova": [d["id"] for d in j["deli"]]}
    for k, x in T.items(): x["odsevMeja"] = 0.30  # brez belih pik ob obrisih in stikih
    v = {}
    for n in g["nodes"]: v.setdefault(n["extras"]["del"], []).append(n["name"])
    for d in j["deli"]: d["vozlisca"] = v[d["id"]]; d["ovoj"] = False; d.update({"sencaOd": "desni-zgornji"} if d["id"] in ("bronhiji", "pljucne-arterije", "pljucne-vene") else {})  # izbira dela nikoli ne skrije režnjev; skupine brez režnjev so brez njihove pečene sence
    c, p = j["pogledi"]["celota"], j["pogledi"]["prerez"]; c["skrijTkiva"] = P; p["skrijTkiva"] = [k for k in T if k not in P]; c["pogled"] = [0, 0.05, 1]; p["pogled"] = [0, 0.05, 1]
    j["trikotniki"] = {"racunalnik": tri(g), "telefon": tri(t)}; json.dump(j, open(pot, "w", encoding="utf8"), ensure_ascii=False, indent=1); open(pot, "a").write("\n"); print("pljuca.json", j["trikotniki"])


if __name__ == "__main__": main(*sys.argv[1:4])
