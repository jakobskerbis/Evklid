#!/bin/sh
# Možgani v »Organih v 3D«, cela gradnja: sh gradi.sh <delovna mapa> (4 jedra, ≈ 12 GB pomnilnika, ≈ 45 min; prenos ≈ 9 GB)
# Potrebuje: numpy scipy scikit-image numba xatlas pillow matplotlib fast-simplification pymeshlab (Debian/Ubuntu: libopengl0)
set -e
S=$(cd "$(dirname "$0")" && pwd); O="$S/../../../public/3d/modeli/organi-3d"; export PYTHONPATH="$S"; mkdir -p "$1"; cd "$1"
[ -f v200.npy ] || python3 "$S/prenesi.py" .
for k in rezni polja sredina telo popravki foliji baza zile; do python3 "$S/$k.py" .; done
for n in racunalnik telefon; do python3 "$S/mreza.py" . $n; done
python3 "$S/tekstura.py" . racunalnik "$O/mozgani.glb"
python3 "$S/tekstura.py" . telefon "$O/mozgani-telefon.glb"
python3 "$S/podatki.py" "$O/mozgani.json" "$O/mozgani.glb" "$O/mozgani-telefon.glb" .
