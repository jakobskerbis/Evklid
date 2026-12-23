#!/bin/sh
# Jetra z žolčnikom (lastna gradnja iz polj razdalj), cela gradnja (≈ 6 min, 4 jedra, ≈ 6 GB): sh gradi.sh <delovna mapa>
# Vhoda ni: vsa oblika je zapisana v telo.py in drevo.py (učbeniške mere).
# Potrebuje: numpy scipy scikit-image numba xatlas pillow fast-simplification manifold3d; PYTHON=<python z njimi>
set -e
S=$(cd "$(dirname "$0")" && pwd); K="$S/../../.."; O="$K/public/3d/modeli/organi-3d"; P=${PYTHON:-python3}; export PYTHONPATH="$S" PYTHONDONTWRITEBYTECODE=1; mkdir -p "$1"; cd "$1"
$P "$S/telo.py" .
$P "$S/drevo.py" .
$P "$S/preveri.py" .
$P "$S/tekstura.py" . racunalnik "$O/jetra.glb" slike
$P "$S/tekstura.py" . telefon "$O/jetra-telefon.glb" slike
$P "$S/podatki.py" "$O/jetra.glb" "$O/jetra-telefon.glb" "$O/jetra.json"
cd "$K"; node scripts/atlas/preveri-mreze.mjs jetra
