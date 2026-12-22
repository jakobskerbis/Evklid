#!/bin/sh
# Ledvica (lastna gradnja iz polj razdalj), cela gradnja (≈ 6 min, 4 jedra, ≈ 6 GB): sh gradi.sh <delovna mapa>
# Vhoda ni: lega sedmih papil in osi piramid (HuBMAP HRA, CC BY 4.0) sta zapisani v anatomija.py, vse drugo je lastno.
# Potrebuje: numpy scipy scikit-image numba xatlas pillow fast-simplification manifold3d; PYTHON=<python z njimi>
set -e
S=$(cd "$(dirname "$0")" && pwd); K="$S/../../.."; O="$K/public/3d/modeli/organi-3d"; P=${PYTHON:-python3}; export PYTHONPATH="$S" PYTHONDONTWRITEBYTECODE=1; mkdir -p "$1"; cd "$1"
$P "$S/anatomija.py" . --vse
$P "$S/tekstura.py" . racunalnik "$O/ledvica.glb" slike
$P "$S/tekstura.py" . telefon "$O/ledvica-telefon.glb" slike
$P "$S/podatki.py" "$O/ledvica.glb" "$O/ledvica-telefon.glb" "$O/ledvica.json"
cd "$K"; node scripts/atlas/ledvica-piramide.mjs test/fixtures/ledvica-izvoz.log
node scripts/atlas/preveri-mreze.mjs ledvica
