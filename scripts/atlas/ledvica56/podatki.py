"""Ledvica 56, korak 5: ledvica.json – tkiva, pogleda in vozlišča; besedila delov ostanejo nespremenjena.
Raba: python podatki.py <ledvica.glb> <ledvica-telefon.glb> <ledvica.json>"""
import sys, json, struct


def glb(p): b = open(p, "rb").read(); n = struct.unpack("<I", b[12:16])[0]; return json.loads(b[20 : 20 + n])


RAVNO = dict(lak=0.16, lakHrap=0.46, spekular=0.55)  # ravna rezna ploskev: vlažen sijaj, razbit z valovitostjo iz teksture


def main(pc, tel, pot):
    j = json.load(open(pot, encoding="utf8")); g, t = glb(pc), glb(tel); tri = lambda x: sum(x["accessors"][p["indices"]]["count"] // 3 for m in x["meshes"] for p in m["primitives"])
    j["vir"] = "Lastna geometrija Evklid (scripts/atlas/ledvica56): ledvica, sredica, votli sistem, žilni drevesi, maščoba sinusa, sečevod in nadledvična žleza po anatomskih merah; lega papil in osi piramid po HuBMAP Human Reference Atlas (CC BY 4.0)"
    T = j["tkiva"]
    for k in ("detajl", "zile", "zileSirina", "zileBarva", "celice", "lise", "liseBarva", "relief", "senca", "sencaBarva", "rezZarki", "rezCelice", "f", "zrno", "rezSum", "mapa"):
        for x in T.values(): x.pop(k, None)
    # celota: pečene teksture; barva je rezerva brez tekstur in osnova učnih barv
    T["ovojnica"].update(barva="#7f3427", sijaj=0.02, sijajBarva="#ffc9b8", rob=0.01, robBarva="#ff9a86", hrapMnozilnik=0.80, lak=0, lakHrap=0.48, aoPbr=0.7, aoTekstura=0.95, spekular=0.6)
    T["skorja"].update(barva="#a4533f", lak=0.25, lakHrap=0.7, sijaj=0.04, rob=0.04, aoPbr=0.45, aoTekstura=0.9); T["piramida"].update(barva="#7a2622", lak=0.25, lakHrap=0.7, sijaj=0.04, rob=0.04, aoPbr=0.45, aoTekstura=0.9); T["papila"].update(barva="#c98a7a", lak=0.25, lakHrap=0.7, sijaj=0.04, rob=0.04, aoPbr=0.45, aoTekstura=0.9); T["papila"].pop("vrstni", None)
    T["arterija"].update(spekular=0.3, barva="#b32a22", hrap=0.47, lak=0.06, lakHrap=0.5, sijaj=0.04, rob=0.05, aoPbr=0.7, aoTekstura=0.6); T["vena"].update(spekular=0.3, barva="#4a5190", hrap=0.47, lak=0.06, lakHrap=0.5, sijaj=0.04, rob=0.05, aoPbr=0.7, aoTekstura=0.6)
    T["meh"].update(spekular=0.35, barva="#d5aa8a", hrap=0.46, lak=0.08, lakHrap=0.5, sijaj=0.04, rob=0.04, aoPbr=0.7); T["secevod"].update(spekular=0.35, barva="#d5aa8a", lak=0.08, lakHrap=0.7, sijaj=0.04, rob=0.04, aoPbr=0.6, aoTekstura=0.9); T["nadledvicna"].update(barva="#cc9449", lak=0.22, lakHrap=0.75, sijaj=0.04, sijajBarva="#ffe0a0", rob=0.04, aoPbr=0.5, aoTekstura=0.9)
    T["mascoba"] = dict(barva="#e0bb77", lak=0.05, lakHrap=0.7, spekular=0.3, sijaj=0.02, sijajBarva="#fff0c8", rob=0.02, robBarva="#ffe2a0", aoPbr=0.6, aoTekstura=0.9)
    p = lambda barva, **k: dict(dict(barva=barva, lak=0.30, lakHrap=0.72, sijaj=0.04, rob=0.02, robBarva="#ffb9a4", aoPbr=0.62, aoTekstura=0.9, brezReza=True, naRezu=True), **k)
    T.update({"povrsina-p": p("#7f3427", **RAVNO), "skorja-p": p("#b0654f", **RAVNO), "piramida-p": p("#7a2622", **RAVNO), "papila-p": p("#c98a7a", **RAVNO), "arterija-p": p("#b32a22", spekular=0.45, lak=0.14), "vena-p": p("#4a5190", spekular=0.45, lak=0.14), "meh-p": p("#e6c9ae", lak=0.34), "secevod-p": p("#d5aa8a", lak=0.34), "mascoba-p": p("#e0bb77", lak=0.22, lakHrap=0.6), "nadledvicna-p": p("#cc9449", **RAVNO)})
    for k, x in T.items(): x["odsevMeja"] = 0.20 if k == "ovojnica" else 0.17 if k[:4] in ("arte", "vena") else 0.10 if k == "mascoba" else 0.24  # brez belih pik ob obrisih in stikih
    rezna = [k for k in T if k.endswith("-p")]; cela = ["ovojnica", "skorja", "arterija", "vena", "meh", "secevod", "mascoba", "nadledvicna"]
    D = j["deli"]
    if not any(d["id"] == "mascoba-sinusa" for d in D):
        i = next(i for i, d in enumerate(D) if d["id"] == "secevod") + 1
        D.insert(i, dict(id="mascoba-sinusa", ime="Maščevje ledvičnega sinusa", la="Corpus adiposum sinus renalis", barva="#9fbf7a", ovoj=False, opisOs="Mehka maščoba, ki obdaja žile in čašice v ledvici.", opis="Maščobno tkivo v ledvičnem sinusu; obdaja čašice, meh in žile ter jih varuje pred pritiskom.", opisStudij="Izpolnjuje sinus renalis med čašicami, mehom ter vejami ledvične arterije in vene; skozi hilus prehaja v capsula adiposa (perirenalno maščobo). S starostjo in ob krčenju ledvice se pomnoži (lipomatoza sinusa).", vozlisca=[]))
    for d in D:
        if d["id"] in ("meh", "ovojnica", "skorja", "mascoba-sinusa"): d["ovoj"] = False  # ovojnice nikoli ne skrije izbira drugega dela (npr. nadledvične žleze)
        if d["id"] in ("meh", "ledvicna-arterija", "ledvicna-vena"): d["sencaOd"] = "ovojnica"  # skupine brez ledvice: brez njene pečene sence
        if d["id"] == "mascoba-sinusa": d["barva"] = "#9fbf7a"
    next(m for m in j["mere"] if m["ime"] == "Velikost")["vrednost"] = "≈ 10–12 cm × 5–7 cm × 3–4 cm"
    for d in D: d["vozlisca"] = sorted(n["name"] for n in g["nodes"] if n["extras"]["del"] == d["id"])
    j["prerez"]["brezPokrova"] = [d["id"] for d in D]; P = j["pogledi"]; P["celota"].update(pogled=[-0.30, 0.10, 1], skrijTkiva=rezna, okvir=dict(sredisce=[-0.004, 0.0008, 0.001], polmer=1.105, polmerTelefon=1.2)); P["prerez"].update(pogled=[-0.10, 0.05, 1], skrijTkiva=cela, skrijMreze=["piramide", "papile"], okvir=dict(sredisce=[-0.003, 0.0008, 0.00084], polmer=1.105, polmerTelefon=1.125))
    j["trikotniki"] = dict(racunalnik=tri(g), telefon=tri(t)); json.dump(j, open(pot, "w", encoding="utf8"), ensure_ascii=False, indent=1); open(pot, "a").write("\n"); print("trikotniki", j["trikotniki"])


if __name__ == "__main__": main(*sys.argv[1:4])
