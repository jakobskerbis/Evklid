#!/bin/sh
# Pljuča (lastna gradnja iz polj razdalj), cela gradnja (≈ 7 min, 4 jedra, ≈ 6 GB): sh gradi.sh <delovna mapa>
# Brez vhodnih podatkov (oblika je v reznji.py in drevo.py). Potrebuje: numpy scipy scikit-image numba xatlas pillow fast-simplification manifold3d; PYTHON=<python z njimi>
set -e
S=$(cd "$(dirname "$0")" && pwd); K="$S/../../.."; O="$K/public/3d/modeli/organi-3d"; P=${PYTHON:-python3}; export PYTHONPATH="$S" PYTHONDONTWRITEBYTECODE=1; mkdir -p "$1"; cd "$1"
$P "$S/reznji.py" .
$P "$S/drevo.py" .
$P "$S/preveri.py" .
$P "$S/tekstura.py" . racunalnik "$O/pljuca.glb" slike
$P "$S/tekstura.py" . telefon "$O/pljuca-telefon.glb" slike
$P "$S/podatki.py" "$O/pljuca.glb" "$O/pljuca-telefon.glb" "$O/pljuca.json"
cd "$K"; node scripts/atlas/preveri-mreze.mjs pljuca
