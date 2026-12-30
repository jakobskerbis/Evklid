#!/usr/bin/env python3
# Izrisi (PNG iz lab_izris.py) → optimizirane slike za aplikacijo:
#   python3 scripts/lab-foto/optimiziraj.py <mapa z izrisi/<poskus>/> [public/sim/foto] [--kakovost 80] [--samo sloj,sloj]
# --samo: zamenja le navedene sloje, ostali v javni mapi ostanejo (ponovni izris dela prizora; pogled in izrezi morajo biti isti).
# Za vsak sloj nastaneta gostote 1×, 2× in (če je izris vsaj 3×) 3× (px na enoto risbe; izris z večjim merilom se pomanjša z Lanczosom =
# nadvzorčenje) v WebP in AVIF; sloj debeline je sivinski WebP brez izgub (iz njega se računa barva raztopine).
# meta.json: izrezi slojev, sidra, merila, formati, »nujni« sloji (naložijo se pred prvim prikazom) in velikosti.
# Potrebuje Pillow ≥ 11.3 (AVIF). Veliki izvorni PNG ne gredo v repozitorij.
import json, os, sys
from PIL import Image, features

NUJNI = {
    "titracija": ["celota", "menisk-prazna", "blizu"],
    "dokaz": ["dokaz"],
    "krog": ["krog"],
    "ph": ["ph"],
    "plamenska": ["plamenska"],
    "co2": ["co2"],
    "prevodnost": ["prevodnost"],
    "kovine": ["kovine", "k-bucka", "lupa"],
    "galvanski": ["galvanski", "debelina", "vm-2"],
    "slina": ["slina"],
    "energija": ["energija", "vrh-stiropor"],
    "hitrost": ["marmor"],
    "elektroliza": ["hofmann", "lupa-prazna"],
}


def pomanjsaj(im, w, h):
    if im.size == (w, h):
        return im
    if im.mode == "RGBA":   # pomanjšanje s predmnoženo alfo, da robovi senc ne dobijo temnega obroča
        return im.convert("RGBa").resize((w, h), Image.LANCZOS).convert("RGBA")
    return im.resize((w, h), Image.LANCZOS)


def main():
    a = [x for i, x in enumerate(sys.argv[1:], 1) if not x.startswith("--") and sys.argv[i - 1] not in ("--kakovost", "--samo")]
    samo = sys.argv[sys.argv.index("--samo") + 1].split(",") if "--samo" in sys.argv else None
    vir = a[0]; cilj = a[1] if len(a) > 1 else os.path.join(os.path.dirname(__file__), "..", "..", "public", "sim", "foto")
    q = int(sys.argv[sys.argv.index("--kakovost") + 1]) if "--kakovost" in sys.argv else 86
    avif = features.check("avif")
    porocilo, najdeni = {}, set()
    for poskus in sorted(os.listdir(vir)):
        mp = os.path.join(vir, poskus, "meta.json")
        if not os.path.exists(mp):
            continue
        with open(mp, encoding="utf-8") as f:
            meta = json.load(f)
        izhod = os.path.join(cilj, poskus); os.makedirs(izhod, exist_ok=True)
        if samo:
            with open(os.path.join(izhod, "meta.json"), encoding="utf-8") as f:
                stara = json.load(f)
            # sloj, ki ga pozna samo ena od obeh meta.json (nov, preimenovan), ne sme tiho izpasti; istega sloja ni v dveh poskusih
            ena = [i for i in samo if (i in meta["sloji"]) != (i in stara["sloji"])]
            if ena:
                raise SystemExit(f"{poskus}: {', '.join(ena)}: sloja ni v obeh meta.json, potreben je izris celega prizora")
            if any(i in meta["sloji"] for i in samo) and max(2, meta.get("merilo", 2)) < max(stara["gostote"]):
                raise SystemExit(f"{poskus}: izris v merilu {meta.get('merilo', 2)} nima dovolj točk za gostoto {max(stara['gostote'])}x, ki jo imajo drugi sloji")
            for ime in [s for s in samo if s in meta["sloji"]]:
                nov, prej = meta["sloji"][ime], stara["sloji"][ime]
                if any(nov[k] != prej[k] for k in ("okno", "x", "y", "w", "h", "vrsta")):
                    raise SystemExit(f"{poskus}/{ime}: izrez sloja se je spremenil, potreben je izris celega prizora")
            najdeni |= set(samo) & set(stara["sloji"])
            merilo, sloji = meta.get("merilo", 2), {k: v for k, v in stara["sloji"].items() if k in samo}
            meta = {**stara, "merilo": merilo}
        else:
            sloji = meta["sloji"]
            for f in os.listdir(izhod):
                os.remove(os.path.join(izhod, f))
        gostote = stara["gostote"] if samo else [g for g in (1, 2, 3) if g <= max(2, meta.get("merilo", 2))]
        for ime, s in sloji.items():
            im = Image.open(os.path.join(vir, poskus, ime + ".png"))
            vrsta = s["vrsta"]
            if vrsta == "debelina":
                im = im.convert("L")
            elif vrsta == "prosojno":
                im = im.convert("RGBA")
            else:
                im = im.convert("RGB")
            for g in gostote:
                m = pomanjsaj(im, s["w"] * g, s["h"] * g)
                osn = os.path.join(izhod, f"{ime}@{g}x")
                if vrsta == "debelina":
                    m.save(osn + ".webp", lossless=True, method=6)
                    s["brezIzgub"] = True
                    continue
                m.save(osn + ".webp", quality=q, method=6, alpha_quality=92)
                if avif:
                    m.save(osn + ".avif", quality=max(40, q - 16), speed=3)
        velikosti = {g: {"webp": 0, "avif": 0} for g in gostote}
        for ime, s in meta["sloji"].items():
            for g in gostote:
                osn = os.path.join(izhod, f"{ime}@{g}x")
                velikosti[g]["webp"] += os.path.getsize(osn + ".webp")
                if avif:
                    velikosti[g]["avif"] += os.path.getsize(osn + (".webp" if s["vrsta"] == "debelina" else ".avif"))
        meta["formati"] = ["webp"] + (["avif"] if avif else [])
        meta["nujni"] = NUJNI[poskus]
        meta["gostote"] = gostote
        meta["velikostiKB"] = {f"{g}x": {k: round(v / 1024) for k, v in d.items()} for g, d in velikosti.items()}
        meta.pop("merilo", None)
        with open(os.path.join(izhod, "meta.json"), "w", encoding="utf-8") as f:
            json.dump(meta, f, ensure_ascii=False, separators=(",", ":"))
        porocilo[poskus] = meta["velikostiKB"]
    if samo and set(samo) - najdeni:
        raise SystemExit(f"--samo: neznani sloji {', '.join(sorted(set(samo) - najdeni))}")
    print(json.dumps(porocilo, ensure_ascii=False))


if __name__ == "__main__":
    main()
