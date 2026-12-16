# Oko krog r6: pečena barva kit očesnih mišic (kliče oko-r6.mjs, ni za ročni zagon).
#   python3 -I oko_r6_tekstura.py vzorci <vhod.json> <izhod.json>
#       vhod { slika, mreze: [{ ime, uv: [u, v, …] }] } → izhod { ime: [kita 0..1 za vsako oglišče] }
#       kita = delež kite po nasičenosti teksture, enako kot senčilnik (kitaGLSL v public/3d/organ.js, meja [0,38, 0,6]).
#   python3 -I oko_r6_tekstura.py prebarvaj <vhod.json>
#       vhod { slika, izhod, mreze: [{ ime, uv, F, dovoljeno: [0..1 za vsako oglišče] }] }: teksli kite v trikotnikih, kjer
#       je dovoljeno < 1, dobijo barvo trebuha iste mišice (mediana nasičenih tekslov), svetlost tekstla ostane (vlakna).
#       Teksli zunaj trikotnikov (rob otoka, 3 px) sledijo najbližjemu prebarvanemu tekslu, da ob šivih ni belih črt.
import json
import sys

import numpy as np
from PIL import Image

MEJA = (0.38, 0.6)


def kita(rgb):
    mx = rgb.max(-1)
    mn = rgb.min(-1)
    s = (mx - mn) / np.maximum(mx, 1e-4)
    t = np.clip((s - MEJA[0]) / (MEJA[1] - MEJA[0]), 0, 1)
    t = t * t * (3 - 2 * t)
    w = np.clip((mx - 0.04) / 0.12, 0, 1)
    return (1 - t) * (w * w * (3 - 2 * w))


def nalozi(pot):
    im = Image.open(pot)
    mode = im.mode
    return np.asarray(im.convert("RGB"), dtype=np.float64) / 255.0, mode


def vzorci(vhod, izhod):
    d = json.load(open(vhod))
    img, _ = nalozi(d["slika"])
    H, W = img.shape[:2]
    k = kita(img)
    out = {}
    for m in d["mreze"]:
        uv = np.array(m["uv"]).reshape(-1, 2)
        x = np.clip((uv[:, 0] * W).astype(int), 0, W - 1)
        y = np.clip((uv[:, 1] * H).astype(int), 0, H - 1)
        # 3 × 3 okolica: oglišče na robu otoka ne sme brati ozadja
        acc = np.zeros(len(uv))
        for dx in (-1, 0, 1):
            for dy in (-1, 0, 1):
                acc += k[np.clip(y + dy, 0, H - 1), np.clip(x + dx, 0, W - 1)]
        out[m["ime"]] = [round(float(v), 3) for v in acc / 9]
    json.dump(out, open(izhod, "w"))


def prebarvaj(vhod):
    d = json.load(open(vhod))
    img, _ = nalozi(d["slika"])
    H, W = img.shape[:2]
    k = kita(img)
    L = img @ np.array([0.2126, 0.7152, 0.0722])
    nova = img.copy()
    pokrito = np.zeros((H, W), bool)
    spremenjeno = np.zeros((H, W), bool)
    skupaj = 0
    for m in d["mreze"]:
        uv = np.array(m["uv"]).reshape(-1, 2) * [W, H]
        F = np.array(m["F"]).reshape(-1, 3)
        dov = np.array(m["dovoljeno"], dtype=np.float64)
        utez = np.zeros((H, W))  # 1 − dovoljeno, interpolirano po trikotnikih
        maska = np.zeros((H, W), bool)
        for a, b, c in F:
            pa, pb, pc = uv[a], uv[b], uv[c]
            x0, x1 = int(max(0, np.floor(min(pa[0], pb[0], pc[0])))), int(min(W - 1, np.ceil(max(pa[0], pb[0], pc[0]))))
            y0, y1 = int(max(0, np.floor(min(pa[1], pb[1], pc[1])))), int(min(H - 1, np.ceil(max(pa[1], pb[1], pc[1]))))
            if x1 < x0 or y1 < y0:
                continue
            X, Y = np.meshgrid(np.arange(x0, x1 + 1) + 0.5, np.arange(y0, y1 + 1) + 0.5)
            den = (pb[1] - pc[1]) * (pa[0] - pc[0]) + (pc[0] - pb[0]) * (pa[1] - pc[1])
            if abs(den) < 1e-12:
                continue
            l1 = ((pb[1] - pc[1]) * (X - pc[0]) + (pc[0] - pb[0]) * (Y - pc[1])) / den
            l2 = ((pc[1] - pa[1]) * (X - pc[0]) + (pa[0] - pc[0]) * (Y - pc[1])) / den
            l3 = 1 - l1 - l2
            tol = 0.6 / max(1.0, np.sqrt(abs(den)))  # pol teksla čez rob: brez lukenj med trikotniki
            v = (l1 >= -tol) & (l2 >= -tol) & (l3 >= -tol)
            if not v.any():
                continue
            u = 1 - np.clip(l1 * dov[a] + l2 * dov[b] + l3 * dov[c], 0, 1)
            sl = (slice(y0, y1 + 1), slice(x0, x1 + 1))
            utez[sl] = np.where(v, np.maximum(utez[sl], u), utez[sl])
            maska[sl] |= v
        pokrito |= maska
        # barva trebuha: mediana nasičenih tekslov otoka
        trebuh = maska & (k < 0.3)
        if trebuh.sum() < 50:
            print(f"  {m['ime']}: premalo tekslov trebuha", file=sys.stderr)
            continue
        barva = np.median(img[trebuh], axis=0)
        Lt = np.median(L[trebuh])
        kit = maska & (k > 0.5)
        Lk = np.median(L[kit]) if kit.any() else 1.0
        f = utez * np.clip((k - 0.25) / 0.35, 0, 1) * maska  # koliko kite prebarvamo (trebuh ima k ≈ 0,1–0,2)
        nov = barva[None, None, :] * np.clip((L / max(Lk, 1e-3)), 0.75, 1.2)[..., None] * (Lt / max(Lt, 1e-3))
        nova = nova * (1 - f[..., None]) + nov * f[..., None]
        sp = f > 0.02
        spremenjeno |= sp
        skupaj += int(sp.sum())
        print(f"  {m['ime']}: barva trebuha {np.round(barva * 255).astype(int).tolist()}, prebarvanih tekslov {int(sp.sum())}", file=sys.stderr)
    # rob otokov: teksli zunaj vseh trikotnikov ob prebarvanih (3 px) dobijo barvo soseda
    for _ in range(3):
        rob = ~pokrito & ~spremenjeno
        sos = np.zeros((H, W), bool)
        vir = np.zeros_like(nova)
        for dy, dx in ((0, 1), (0, -1), (1, 0), (-1, 0)):
            s = np.roll(spremenjeno, (dy, dx), (0, 1))
            c = np.roll(nova, (dy, dx), (0, 1))
            nov_s = s & ~sos & rob
            vir[nov_s] = c[nov_s]
            sos |= nov_s
        nova[sos] = vir[sos]
        spremenjeno |= sos
    Image.fromarray(np.clip(np.round(np.nan_to_num(nova) * 255), 0, 255).astype(np.uint8)).save(d["izhod"], "WEBP", quality=d.get("kakovost", 88), method=6)
    print(f"  skupaj prebarvanih tekslov {skupaj}", file=sys.stderr)


if __name__ == "__main__":
    if sys.argv[1] == "vzorci":
        vzorci(sys.argv[2], sys.argv[3])
    else:
        prebarvaj(sys.argv[2])
