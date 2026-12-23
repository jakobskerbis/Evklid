#!/bin/sh
# Oko v »Organih v 3D«, cela gradnja (≈ 9 min, 4 jedra, ≈ 3,5 GB): sh gradi.sh <delovna mapa>
# Brez zunanjih vhodov: anatomija je v mere.py (mere iz odprte literature), fotografija šarenice je organi-3d/oko-foto.webp.
# Potrebuje: numpy scipy scikit-image numba xatlas pillow fast-simplification mapbox-earcut
set -e
S=$(cd "$(dirname "$0")" && pwd); O="$S/../../../public/3d/modeli/organi-3d"; export PYTHONPATH="$S"; mkdir -p "$1"; cd "$1"
python3 "$S/telo.py" .
for n in racunalnik telefon; do python3 "$S/mreza.py" . $n; done
python3 "$S/tekstura.py" . racunalnik "$O/oko.glb"
python3 "$S/tekstura.py" . telefon "$O/oko-telefon.glb"
python3 "$S/podatki.py" "$O/oko.json" "$O/oko.glb" "$O/oko-telefon.glb"
