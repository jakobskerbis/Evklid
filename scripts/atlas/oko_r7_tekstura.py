# Oko krog r7: vezivna zaplata v prostem delu atlasa tekstur (kliče oko-r7.mjs, ni za ročni zagon).
#   python3 -I oko_r7_tekstura.py <vhod.json> <izhod.json>
#       vhod { baza, orm, normala (poti slik webp), izhodi { baza, orm, normala }, mreze: [{ uv, F }], kakovost }
#       izhod { x0, y0, n, W, H } (zaplata n × n tekslov: leva polovica za kite mišic, desna za tkivo »kita«)
# Zaplata je bledo srebrnkasto vezivo: vzporedna vlakna vzdolž osi t (svetlejši in temnejši snopiči, nasičenost < 0,1).
# Leva polovica (kite premih mišic): svetlost ≈ 0,55 ± 12 %, ker senčilnik kite (kitaGLSL) svetlost deli s 0,6 in jo
# omeji na [0,85, 1,08] (svetlejša bi bila enakomerno bela). Desna polovica (obroč, škripec, ovojnica; tekstura je
# množilnik barve tkiva »kita«): svetlost ≈ 0,93 ± 13 %. Hrapavost malo višja od
# mišice (brez plastičnega sijaja) in v normalni mapi plitve brazde med snopiči. Postavljena je v največji prosti
# kvadrat atlasa (4 teksle od vseh otokov uv), da je ne prekrije nobena mreža in je ne zabriše nobeno povečanje.
import json
import sys

import numpy as np
from PIL import Image, ImageDraw
from scipy import ndimage


def snopici(n, rng):
    # 1D vzorec prečno na vlakna: vsota naključnih valov (periode 3–12 tekslov) + rahel zasuk vzdolž
    x = np.arange(n)[None, :].astype(np.float64)
    y = np.arange(n)[:, None].astype(np.float64)
    h = np.zeros((n, n))
    for per, a in ((3.1, 0.35), (5.3, 0.5), (8.7, 0.6), (12.9, 0.4)):
        f = rng.uniform(0, 2 * np.pi)
        h += a * np.sin(2 * np.pi * (x + 0.6 * np.sin(y / n * 2.3 + f)) / (per * n / 96) + f)
    return h / np.abs(h).max()


def main(vhod, izhod):
    d = json.load(open(vhod))
    baza = np.asarray(Image.open(d["baza"]).convert("RGB")).copy()
    H, W = baza.shape[:2]
    pokrito = Image.new("L", (W, H), 0)
    dr = ImageDraw.Draw(pokrito)
    for m in d["mreze"]:
        uv = np.array(m["uv"], dtype=np.float64).reshape(-1, 2) * [W, H]
        for a, b, c in np.array(m["F"]).reshape(-1, 3):
            dr.polygon([tuple(uv[a]), tuple(uv[b]), tuple(uv[c])], fill=255)
    prosto = ~ndimage.binary_dilation(np.asarray(pokrito) > 0, iterations=4)
    prosto[:2, :] = prosto[-2:, :] = False
    prosto[:, :2] = prosto[:, -2:] = False
    r = ndimage.distance_transform_cdt(prosto, metric="chessboard")
    y, x = np.unravel_index(r.argmax(), r.shape)
    n = int(min(2 * r.max() - 2, 128 * W // 2048))
    if n < 24:
        raise SystemExit(f"premalo prostora v atlasu ({n} px)")
    x0, y0 = int(x - n // 2), int(y - n // 2)
    rng = np.random.default_rng(7)
    h = snopici(n, rng)
    pol = n // 2
    L = np.empty((n, n))
    L[:, :pol] = 0.55 * (1.0 + 0.12 * h[:, :pol])
    L[:, pol:] = 0.93 * (1.0 + 0.13 * h[:, pol:])
    barva = np.array([255, 251, 243], dtype=np.float64)
    baza[y0 : y0 + n, x0 : x0 + n] = np.clip(barva[None, None, :] * L[..., None], 0, 255).astype(np.uint8)
    Image.fromarray(baza).save(d["izhodi"]["baza"], "WEBP", quality=d.get("kakovost", 88), method=6)
    orm = np.asarray(Image.open(d["orm"]).convert("RGB")).copy()
    orm[y0 : y0 + n, x0 : x0 + n] = np.stack([np.full((n, n), 245), np.clip(118 + 10 * h, 0, 255), np.zeros((n, n))], -1).astype(np.uint8)
    Image.fromarray(orm).save(d["izhodi"]["orm"], "WEBP", quality=d.get("kakovost", 88), method=6)
    nor = np.asarray(Image.open(d["normala"]).convert("RGB")).copy()
    gx = np.gradient(h, axis=1)
    nx = -gx * 0.35
    nz = np.sqrt(np.clip(1 - nx * nx, 0, 1))
    nor[y0 : y0 + n, x0 : x0 + n] = np.stack([128 + 127 * nx, np.full((n, n), 128.0), 128 + 127 * nz], -1).clip(0, 255).astype(np.uint8)
    Image.fromarray(nor).save(d["izhodi"]["normala"], "WEBP", quality=d.get("kakovost", 88), method=6)
    json.dump({"x0": x0, "y0": y0, "n": n, "W": W, "H": H}, open(izhod, "w"))
    print(f"  zaplata veziva {n} × {n} px pri ({x0}, {y0}) v atlasu {W} × {H}", file=sys.stderr)


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
