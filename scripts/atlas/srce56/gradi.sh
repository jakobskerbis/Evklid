#!/bin/sh
# Primerjalno srce (Opus 5.6), cela gradnja (≈ 7 min, 4 jedra, ≈ 8 GB): sh gradi.sh <delovna mapa>
# Vhod: average.tar.gz z Zenodo 4593739 (Rodero in sod. 2021, CC BY 4.0), razpakiran v <mapa>/avg/average.vtk.
# Potrebuje: numpy scipy scikit-image numba pyvista xatlas pillow fast-simplification
set -e
S=$(cd "$(dirname "$0")" && pwd); O="$S/../../../public/3d/modeli/organi-3d"; export PYTHONPATH="$S"; cd "$1"
python3 -c "import pyvista as pv, numpy as np; m = pv.read('avg/average.vtk'); L = next(m.cell_data[n] for n in m.cell_data if m.cell_data[n].ndim == 1); np.savez('avg.npz', P=m.points, T=m.cells_dict[10], L=L)"
python3 "$S/polja.py" avg.npz polja.npz
python3 "$S/vlakna.py" avg/average.vtk avg.npz vlakna.npz
python3 "$S/anatomija.py" polja.npz an.npz
python3 "$S/zile_zaklopke.py" an.npz polja.npz zz.pkl
rm -f skupno.npz zz2.pkl G.npy
for n in racunalnik telefon; do python3 "$S/mreza.py" . $n; done
python3 "$S/tekstura.py" . racunalnik "$O/srce-56.glb"
python3 "$S/tekstura.py" . telefon "$O/srce-56-telefon.glb"
python3 "$S/podatki.py" "$O/srce.json" mreza-racunalnik.pkl "$O/srce-56.glb" "$O/srce-56-telefon.glb" "$O/srce-56.json"
