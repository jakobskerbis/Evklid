"""Možgani 2, korak 1: prenos vhodov in priprava rastrov (≈ 5 min, ≈ 9 GB prometa, na disk ≈ 3 GB).
 - ex vivo 7T MRI celih človeških možganov, 100 µm (Edlow in sod. 2019, OpenNeuro ds002179, CC0), poravnan na MNI 2009b:
   v200.npy (cel obseg, 0,2 mm, uint8 ×5) in pas100.npy (pas |x| ≤ 14 mm, 0,1 mm, uint8 ×5) za rezno ploskev;
 - aparc+aseg 16 oseb v prostoru MNI (fMRIPrep/FreeSurfer, OpenNeuro ds000001, CC0): verjetnosti režnjev.
Raba: python prenesi.py <delovna mapa>"""
import gzip, os, struct, subprocess, sys, urllib.request, numpy as np

E = "https://s3.amazonaws.com/openneuro.org/ds002179/derivatives/sub-EXC004/processed_data/MNI/Synthesized_FLASH25_in_MNI_v2_"
F = "https://openneuro-derivatives.s3.amazonaws.com/fmriprep/ds000001-fmriprep/sub-{0:02d}/func/sub-{0:02d}_task-balloonanalogrisktask_run-1_space-MNI152NLin2009cAsym_res-2_desc-aparcaseg_dseg.nii.gz"


def tok(url):
    """Pretočno branje .nii.gz: (velikosti, afina 3×4, funkcija za naslednjo rezino z)."""
    p = subprocess.Popen(["curl", "-s", "--retry", "10", url], stdout=subprocess.PIPE, bufsize=1 << 24); g = gzip.GzipFile(fileobj=p.stdout); h = g.read(352)
    nx, ny, nz = struct.unpack("<3h", h[42:48]); dt = struct.unpack("<h", h[70:72])[0]; assert dt == 16; A = np.array(struct.unpack("<12f", h[280:328])).reshape(3, 4)
    return (nx, ny, nz), A, lambda: np.frombuffer(g.read(nx * ny * 4), np.float32).reshape(ny, nx)


u8 = lambda S: np.clip(S * 5 + 0.5, 0, 255).astype(np.uint8)


def main(m):
    (nx, ny, nz), A, r = tok(E + "200um.nii.gz"); M = np.empty((nz, ny, nx), np.uint8)
    for k in range(nz): M[k] = u8(r())
    np.save(f"{m}/v200.npy", M); np.save(f"{m}/v200-A.npy", A); del M; print("200 µm", nx, ny, nz)
    (nx, ny, nz), A, r = tok(E + "100um.nii.gz"); i0, i1 = (int(round((s * 14 - A[0, 3]) / A[0, 0])) for s in (-1, 1)); M = np.lib.format.open_memmap(f"{m}/pas100.npy", mode="w+", dtype=np.uint8, shape=(nz, ny, i1 - i0))
    for k in range(nz): M[k] = u8(r()[:, i0:i1])
    M.flush(); np.savez(f"{m}/pas100-meta.npz", A=A, i0=i0, i1=i1); print("100 µm", nx, ny, nz)
    os.makedirs(f"{m}/aparc", exist_ok=True)
    for i in range(1, 17): urllib.request.urlretrieve(F.format(i), f"{m}/aparc/s{i:02d}.nii.gz")


if __name__ == "__main__": main(sys.argv[1])
