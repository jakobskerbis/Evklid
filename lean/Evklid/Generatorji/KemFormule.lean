/-
Obrazci generatorjev KEM: formule spojin, množina in masa, raztopine, titracije (polje `formula` v
server/practice/generators/*.js).

Kako brati izreke: količine so realna števila brez enot. Predpostavke so definicije količin (n = m/M = N/N_A,
w = m(topljenec)/m(raztopina), c = n/V, ρ = m/V, γ = m/V, V_m = V/n, η = dejansko/teoretično) in ohranitev atomov,
mase ali naboja; obrazec iz njih sledi. Ulomek z imenovalcem 0 je v Leanu 0, zato je pogoj »> 0« zapisan samo tam, kjer
ga dokaz potrebuje. Formula spojine je seznam (element, število atomov); molska masa je vsota atomskih mas, zato
Lean preveri tudi, da je seštevek v obrazcu za M ustrezen formuli.
Ni v Leanu: vrednosti atomskih mas, N_A in V_m ter to, da reakcija res poteče.
-/
module

public import Mathlib

public section

namespace Evklid.Generatorji.KemFormule

/-- Kemijska formula: seznam (simbol elementa, število atomov). -/
abbrev Formula := List (String × ℕ)

/-- Število atomov elementa `e` v formulski enoti. -/
def stAtomov (f : Formula) (e : String) : ℕ := ((f.filter fun p => p.1 == e).map Prod.snd).sum

/-- Molska masa pri atomskih masah `A`. -/
noncomputable def molskaMasa (A : String → ℝ) (f : Formula) : ℝ := (f.map fun p => (p.2 : ℝ) * A p.1).sum

/-- Hidrat s `k` molekulami vode na formulsko enoto soli. -/
def hidrat (f : Formula) (k : ℕ) : Formula := f ++ [("H", 2 * k), ("O", k)]

/-! ## Molska masa iz formule -/

/-- obrazec: »M(\mathrm{H_{2}O}) = 2 \cdot A_r(\mathrm{H}) + A_r(\mathrm{O})« -/
theorem M_H2O (A : String → ℝ) : molskaMasa A [("H", 2), ("O", 1)] = 2 * A "H" + A "O" := by
  simp [molskaMasa]

/-- obrazec: »M(\mathrm{SO_{2}}) = A_r(\mathrm{S}) + 2 \cdot A_r(\mathrm{O})« -/
theorem M_SO2 (A : String → ℝ) : molskaMasa A [("S", 1), ("O", 2)] = A "S" + 2 * A "O" := by
  simp [molskaMasa]

/-- obrazec: »M(\mathrm{CO_{2}}) = A_r(\mathrm{C}) + 2 \cdot A_r(\mathrm{O})« -/
theorem M_CO2 (A : String → ℝ) : molskaMasa A [("C", 1), ("O", 2)] = A "C" + 2 * A "O" := by
  simp [molskaMasa]

/-- obrazec: »M(\mathrm{CaO}) = A_r(\mathrm{Ca}) + A_r(\mathrm{O})« -/
theorem M_CaO (A : String → ℝ) : molskaMasa A [("Ca", 1), ("O", 1)] = A "Ca" + A "O" := by
  simp [molskaMasa]

/-- obrazec: »M(\mathrm{MgCl_{2}}) = A_r(\mathrm{Mg}) + 2 \cdot A_r(\mathrm{Cl})« -/
theorem M_MgCl2 (A : String → ℝ) : molskaMasa A [("Mg", 1), ("Cl", 2)] = A "Mg" + 2 * A "Cl" := by
  simp [molskaMasa]

/-- obrazec: »M(\mathrm{HNO_{3}}) = A_r(\mathrm{H}) + A_r(\mathrm{N}) + 3 \cdot A_r(\mathrm{O})« -/
theorem M_HNO3 (A : String → ℝ) : molskaMasa A [("H", 1), ("N", 1), ("O", 3)] = A "H" + A "N" + 3 * A "O" := by
  simp [molskaMasa]
  ring

/-- obrazec: »M(\mathrm{HCl}) = A_r(\mathrm{H}) + A_r(\mathrm{Cl})« -/
theorem M_HCl (A : String → ℝ) : molskaMasa A [("H", 1), ("Cl", 1)] = A "H" + A "Cl" := by
  simp [molskaMasa]

/-- obrazec: »M(\mathrm{NH_{3}}) = A_r(\mathrm{N}) + 3 \cdot A_r(\mathrm{H})« -/
theorem M_NH3 (A : String → ℝ) : molskaMasa A [("N", 1), ("H", 3)] = A "N" + 3 * A "H" := by
  simp [molskaMasa]

/-- obrazec: »M(\mathrm{MgO}) = A_r(\mathrm{Mg}) + A_r(\mathrm{O})« -/
theorem M_MgO (A : String → ℝ) : molskaMasa A [("Mg", 1), ("O", 1)] = A "Mg" + A "O" := by
  simp [molskaMasa]

/-- obrazec: »M(\mathrm{NaCl}) = A_r(\mathrm{Na}) + A_r(\mathrm{Cl})« -/
theorem M_NaCl (A : String → ℝ) : molskaMasa A [("Na", 1), ("Cl", 1)] = A "Na" + A "Cl" := by
  simp [molskaMasa]

/-- obrazec: »M(\mathrm{CaCO_{3}}) = A_r(\mathrm{Ca}) + A_r(\mathrm{C}) + 3 \cdot A_r(\mathrm{O})« -/
theorem M_CaCO3 (A : String → ℝ) :
    molskaMasa A [("Ca", 1), ("C", 1), ("O", 3)] = A "Ca" + A "C" + 3 * A "O" := by
  simp [molskaMasa]
  ring

/-- obrazec: »M(\mathrm{H_{2}SO_{4}}) = 2 \cdot A_r(\mathrm{H}) + A_r(\mathrm{S}) + 4 \cdot A_r(\mathrm{O})« -/
theorem M_H2SO4 (A : String → ℝ) :
    molskaMasa A [("H", 2), ("S", 1), ("O", 4)] = 2 * A "H" + A "S" + 4 * A "O" := by
  simp [molskaMasa]
  ring

/-- obrazec: »M(\mathrm{C_{2}H_{5}OH}) = 2 \cdot A_r(\mathrm{C}) + 6 \cdot A_r(\mathrm{H}) + A_r(\mathrm{O})« -/
theorem M_C2H5OH (A : String → ℝ) :
    molskaMasa A [("C", 2), ("H", 5), ("O", 1), ("H", 1)] = 2 * A "C" + 6 * A "H" + A "O" := by
  simp [molskaMasa]
  ring

/-- obrazec: »M(\mathrm{CuSO_{4}}) = A_r(\mathrm{Cu}) + A_r(\mathrm{S}) + 4 \cdot A_r(\mathrm{O})« -/
theorem M_CuSO4 (A : String → ℝ) :
    molskaMasa A [("Cu", 1), ("S", 1), ("O", 4)] = A "Cu" + A "S" + 4 * A "O" := by
  simp [molskaMasa]
  ring

/-- obrazec: »M(\mathrm{Fe_{2}O_{3}}) = 2 \cdot A_r(\mathrm{Fe}) + 3 \cdot A_r(\mathrm{O})« -/
theorem M_Fe2O3 (A : String → ℝ) : molskaMasa A [("Fe", 2), ("O", 3)] = 2 * A "Fe" + 3 * A "O" := by
  simp [molskaMasa]

/-- obrazec: »M(\mathrm{C_{2}F_{4}}) = 2 \cdot A_r(\mathrm{C}) + 4 \cdot A_r(\mathrm{F})« -/
theorem M_C2F4 (A : String → ℝ) : molskaMasa A [("C", 2), ("F", 4)] = 2 * A "C" + 4 * A "F" := by
  simp [molskaMasa]

/-- obrazec: »M(\mathrm{C_{3}H_{6}}) = 3 \cdot A_r(\mathrm{C}) + 6 \cdot A_r(\mathrm{H})« -/
theorem M_C3H6 (A : String → ℝ) : molskaMasa A [("C", 3), ("H", 6)] = 3 * A "C" + 6 * A "H" := by
  simp [molskaMasa]

/-- obrazec: »M(\mathrm{C_{8}H_{8}}) = 8 \cdot A_r(\mathrm{C}) + 8 \cdot A_r(\mathrm{H})« -/
theorem M_C8H8 (A : String → ℝ) : molskaMasa A [("C", 8), ("H", 8)] = 8 * A "C" + 8 * A "H" := by
  simp [molskaMasa]

/-- obrazec: »M(\mathrm{C_{2}H_{3}Cl}) = 2 \cdot A_r(\mathrm{C}) + 3 \cdot A_r(\mathrm{H}) + A_r(\mathrm{Cl})« -/
theorem M_C2H3Cl (A : String → ℝ) :
    molskaMasa A [("C", 2), ("H", 3), ("Cl", 1)] = 2 * A "C" + 3 * A "H" + A "Cl" := by
  simp [molskaMasa]
  ring

/-- obrazec: »M(\mathrm{C_{2}H_{4}}) = 2 \cdot A_r(\mathrm{C}) + 4 \cdot A_r(\mathrm{H})« -/
theorem M_C2H4 (A : String → ℝ) : molskaMasa A [("C", 2), ("H", 4)] = 2 * A "C" + 4 * A "H" := by
  simp [molskaMasa]

/-- obrazec: »M(\mathrm{CuSO_{4} \cdot 5\,H_{2}O}) = M(\mathrm{CuSO_{4}}) + 5 \cdot M(\mathrm{H_{2}O})« -/
theorem M_CuSO4_hidrat (A : String → ℝ) :
    molskaMasa A (hidrat [("Cu", 1), ("S", 1), ("O", 4)] 5) = molskaMasa A [("Cu", 1), ("S", 1), ("O", 4)] + 5 * molskaMasa A [("H", 2), ("O", 1)] := by
  simp [molskaMasa, hidrat]
  ring

/-- obrazec: »M(\mathrm{MgSO_{4} \cdot 7\,H_{2}O}) = M(\mathrm{MgSO_{4}}) + 7 \cdot M(\mathrm{H_{2}O})« -/
theorem M_MgSO4_hidrat (A : String → ℝ) :
    molskaMasa A (hidrat [("Mg", 1), ("S", 1), ("O", 4)] 7) = molskaMasa A [("Mg", 1), ("S", 1), ("O", 4)] + 7 * molskaMasa A [("H", 2), ("O", 1)] := by
  simp [molskaMasa, hidrat]
  ring

/-- obrazec: »M(\mathrm{FeSO_{4} \cdot 7\,H_{2}O}) = M(\mathrm{FeSO_{4}}) + 7 \cdot M(\mathrm{H_{2}O})« -/
theorem M_FeSO4_hidrat (A : String → ℝ) :
    molskaMasa A (hidrat [("Fe", 1), ("S", 1), ("O", 4)] 7) = molskaMasa A [("Fe", 1), ("S", 1), ("O", 4)] + 7 * molskaMasa A [("H", 2), ("O", 1)] := by
  simp [molskaMasa, hidrat]
  ring

/-! ## Število in množina atomov v formulski enoti -/

/-- Spojina CH₄.
obrazec: »N(\mathrm{H}) = 4 \cdot N« -/
theorem atomi_N_CH4 (N : ℝ) : stAtomov [("C", 1), ("H", 4)] "H" * N = 4 * N := by
  simp [stAtomov]

/-- Spojina NH₃.
obrazec: »N(\mathrm{H}) = 3 \cdot N« -/
theorem atomi_N_NH3 (N : ℝ) : stAtomov [("N", 1), ("H", 3)] "H" * N = 3 * N := by
  simp [stAtomov]

/-- Spojina C₂H₅OH.
obrazec: »N(\mathrm{C}) = 2 \cdot N«
obrazec: »N(\mathrm{H}) = 6 \cdot N« -/
theorem atomi_N_C2H5OH (N : ℝ) :
    stAtomov [("C", 2), ("H", 5), ("O", 1), ("H", 1)] "C" * N = 2 * N ∧
    stAtomov [("C", 2), ("H", 5), ("O", 1), ("H", 1)] "H" * N = 6 * N := by
  simp [stAtomov]

/-- Spojini CO₂ in SO₂.
obrazec: »N(\mathrm{O}) = 2 \cdot N« -/
theorem atomi_N_CO2 (N : ℝ) :
    stAtomov [("C", 1), ("O", 2)] "O" * N = 2 * N ∧
    stAtomov [("S", 1), ("O", 2)] "O" * N = 2 * N := by
  simp [stAtomov]

/-- Spojina H₂O.
obrazec: »N(\mathrm{H}) = 2 \cdot N« -/
theorem atomi_N_H2O (N : ℝ) : stAtomov [("H", 2), ("O", 1)] "H" * N = 2 * N := by
  simp [stAtomov]

/-- Spojina C₆H₁₂O₆.
obrazec: »N(\mathrm{C}) = 6 \cdot N« -/
theorem atomi_N_C6H12O6 (N : ℝ) : stAtomov [("C", 6), ("H", 12), ("O", 6)] "C" * N = 6 * N := by
  simp [stAtomov]

/-- Spojini Al₂(SO₄)₃ in Fe₂(SO₄)₃ (S).
obrazec: »n(\mathrm{S}) = 3 \cdot n«
obrazec: »n(\mathrm{Al}) = 2 \cdot n« -/
theorem atomi_n_Al2SO43 (n N_A : ℝ) (hN_A : 0 < N_A) :
    stAtomov [("Al", 2), ("S", 3), ("O", 12)] "S" * (n * N_A) / N_A = 3 * n ∧
    stAtomov [("Fe", 2), ("S", 3), ("O", 12)] "S" * (n * N_A) / N_A = 3 * n ∧
    stAtomov [("Al", 2), ("S", 3), ("O", 12)] "Al" * (n * N_A) / N_A = 2 * n := by
  simp [stAtomov, mul_div_assoc, hN_A.ne']

example := atomi_n_Al2SO43 2 6.02 (by norm_num)

/-- Spojini Mg(NO₃)₂ in (NH₄)₂SO₄ (N).
obrazec: »n(\mathrm{Mg}) = 1 \cdot n«
obrazec: »n(\mathrm{N}) = 2 \cdot n« -/
theorem atomi_n_MgNO32 (n N_A : ℝ) (hN_A : 0 < N_A) :
    stAtomov [("Mg", 1), ("N", 2), ("O", 6)] "Mg" * (n * N_A) / N_A = 1 * n ∧
    stAtomov [("Mg", 1), ("N", 2), ("O", 6)] "N" * (n * N_A) / N_A = 2 * n ∧
    stAtomov [("N", 2), ("H", 8), ("S", 1), ("O", 4)] "N" * (n * N_A) / N_A = 2 * n := by
  simp [stAtomov, mul_div_assoc, hN_A.ne']

example := atomi_n_MgNO32 2 6.02 (by norm_num)

/-- Spojina Na₃PO₄.
obrazec: »n(\mathrm{Na}) = 3 \cdot n«
obrazec: »n(\mathrm{P}) = 1 \cdot n« -/
theorem atomi_n_Na3PO4 (n N_A : ℝ) (hN_A : 0 < N_A) :
    stAtomov [("Na", 3), ("P", 1), ("O", 4)] "Na" * (n * N_A) / N_A = 3 * n ∧
    stAtomov [("Na", 3), ("P", 1), ("O", 4)] "P" * (n * N_A) / N_A = 1 * n := by
  simp [stAtomov, mul_div_assoc, hN_A.ne']

example := atomi_n_Na3PO4 2 6.02 (by norm_num)

/-- Spojini CuSO₄ · 5 H₂O in (NH₄)₂SO₄ (S).
obrazec: »n(\mathrm{S}) = 1 \cdot n«
obrazec: »n(\mathrm{O}) = 9 \cdot n« -/
theorem atomi_n_CuSO4 (n N_A : ℝ) (hN_A : 0 < N_A) :
    stAtomov (hidrat [("Cu", 1), ("S", 1), ("O", 4)] 5) "S" * (n * N_A) / N_A = 1 * n ∧
    stAtomov [("N", 2), ("H", 8), ("S", 1), ("O", 4)] "S" * (n * N_A) / N_A = 1 * n ∧
    stAtomov (hidrat [("Cu", 1), ("S", 1), ("O", 4)] 5) "O" * (n * N_A) / N_A = 9 * n := by
  simp [stAtomov, hidrat, mul_div_assoc, hN_A.ne']

example := atomi_n_CuSO4 2 6.02 (by norm_num)

/-- Spojina K₂Cr₂O₇.
obrazec: »n(\mathrm{K}) = 2 \cdot n«
obrazec: »n(\mathrm{Cr}) = 2 \cdot n«
obrazec: »n(\mathrm{O}) = 7 \cdot n« -/
theorem atomi_n_K2Cr2O7 (n N_A : ℝ) (hN_A : 0 < N_A) :
    stAtomov [("K", 2), ("Cr", 2), ("O", 7)] "K" * (n * N_A) / N_A = 2 * n ∧
    stAtomov [("K", 2), ("Cr", 2), ("O", 7)] "Cr" * (n * N_A) / N_A = 2 * n ∧
    stAtomov [("K", 2), ("Cr", 2), ("O", 7)] "O" * (n * N_A) / N_A = 7 * n := by
  simp [stAtomov, mul_div_assoc, hN_A.ne']

example := atomi_n_K2Cr2O7 2 6.02 (by norm_num)

/-- Spojine KMnO₄, Na₃PO₄ in (NH₄)₂SO₄ (O).
obrazec: »n(\mathrm{Mn}) = 1 \cdot n«
obrazec: »n(\mathrm{O}) = 4 \cdot n« -/
theorem atomi_n_KMnO4 (n N_A : ℝ) (hN_A : 0 < N_A) :
    stAtomov [("K", 1), ("Mn", 1), ("O", 4)] "Mn" * (n * N_A) / N_A = 1 * n ∧
    stAtomov [("K", 1), ("Mn", 1), ("O", 4)] "O" * (n * N_A) / N_A = 4 * n ∧
    stAtomov [("Na", 3), ("P", 1), ("O", 4)] "O" * (n * N_A) / N_A = 4 * n ∧
    stAtomov [("N", 2), ("H", 8), ("S", 1), ("O", 4)] "O" * (n * N_A) / N_A = 4 * n := by
  simp [stAtomov, mul_div_assoc, hN_A.ne']

example := atomi_n_KMnO4 2 6.02 (by norm_num)

/-- Spojina Na₂CO₃.
obrazec: »n(\mathrm{C}) = 1 \cdot n«
obrazec: »n(\mathrm{Na}) = 2 \cdot n« -/
theorem atomi_n_Na2CO3 (n N_A : ℝ) (hN_A : 0 < N_A) :
    stAtomov [("Na", 2), ("C", 1), ("O", 3)] "C" * (n * N_A) / N_A = 1 * n ∧
    stAtomov [("Na", 2), ("C", 1), ("O", 3)] "Na" * (n * N_A) / N_A = 2 * n := by
  simp [stAtomov, mul_div_assoc, hN_A.ne']

example := atomi_n_Na2CO3 2 6.02 (by norm_num)

/-- Spojina Ca₃(PO₄)₂.
obrazec: »n(\mathrm{O}) = 8 \cdot n«
obrazec: »n(\mathrm{Ca}) = 3 \cdot n« -/
theorem atomi_n_Ca3PO42 (n N_A : ℝ) (hN_A : 0 < N_A) :
    stAtomov [("Ca", 3), ("P", 2), ("O", 8)] "O" * (n * N_A) / N_A = 8 * n ∧
    stAtomov [("Ca", 3), ("P", 2), ("O", 8)] "Ca" * (n * N_A) / N_A = 3 * n := by
  simp [stAtomov, mul_div_assoc, hN_A.ne']

example := atomi_n_Ca3PO42 2 6.02 (by norm_num)

/-- Spojina Fe₂(SO₄)₃.
obrazec: »n(\mathrm{Fe}) = 2 \cdot n« -/
theorem atomi_n_Fe2SO43 (n N_A : ℝ) (hN_A : 0 < N_A) :
    stAtomov [("Fe", 2), ("S", 3), ("O", 12)] "Fe" * (n * N_A) / N_A = 2 * n := by
  simp [stAtomov, mul_div_assoc, hN_A.ne']

example := atomi_n_Fe2SO43 2 6.02 (by norm_num)

/-- Spojina (NH₄)₂SO₄.
obrazec: »n(\mathrm{H}) = 8 \cdot n« -/
theorem atomi_n_NH42SO4 (n N_A : ℝ) (hN_A : 0 < N_A) :
    stAtomov [("N", 2), ("H", 8), ("S", 1), ("O", 4)] "H" * (n * N_A) / N_A = 8 * n := by
  simp [stAtomov, mul_div_assoc, hN_A.ne']

example := atomi_n_NH42SO4 2 6.02 (by norm_num)

/-- Spojina Ca(OH)₂.
obrazec: »n(\mathrm{H}) = 2 \cdot n« -/
theorem atomi_n_CaOH2 (n N_A : ℝ) (hN_A : 0 < N_A) :
    stAtomov [("Ca", 1), ("O", 2), ("H", 2)] "H" * (n * N_A) / N_A = 2 * n := by
  simp [stAtomov, mul_div_assoc, hN_A.ne']

example := atomi_n_CaOH2 2 6.02 (by norm_num)

/-! ## Masni delež elementa v ponavljajoči se enoti -/

/-- obrazec: »w(\mathrm{H}) = \dfrac{6 \cdot A_r(\mathrm{H})}{M(\mathrm{C_{3}H_{6}})}« -/
theorem w_H_C3H6 (n : ℝ) (A : String → ℝ) (hn : 0 < n) :
    n * (stAtomov [("C", 3), ("H", 6)] "H" * A "H") / (n * molskaMasa A [("C", 3), ("H", 6)]) = 6 * A "H" / molskaMasa A [("C", 3), ("H", 6)] := by
  rw [mul_div_mul_left _ _ hn.ne']
  simp [stAtomov]

example := w_H_C3H6 2 (fun _ => 1) (by norm_num)

/-- obrazec: »w(\mathrm{Cl}) = \dfrac{A_r(\mathrm{Cl})}{M(\mathrm{C_{2}H_{3}Cl})}« -/
theorem w_Cl_C2H3Cl (n : ℝ) (A : String → ℝ) (hn : 0 < n) :
    n * (stAtomov [("C", 2), ("H", 3), ("Cl", 1)] "Cl" * A "Cl") / (n * molskaMasa A [("C", 2), ("H", 3), ("Cl", 1)]) = A "Cl" / molskaMasa A [("C", 2), ("H", 3), ("Cl", 1)] := by
  rw [mul_div_mul_left _ _ hn.ne']
  simp [stAtomov]

example := w_Cl_C2H3Cl 2 (fun _ => 1) (by norm_num)

/-- obrazec: »w(\mathrm{F}) = \dfrac{4 \cdot A_r(\mathrm{F})}{M(\mathrm{C_{2}F_{4}})}« -/
theorem w_F_C2F4 (n : ℝ) (A : String → ℝ) (hn : 0 < n) :
    n * (stAtomov [("C", 2), ("F", 4)] "F" * A "F") / (n * molskaMasa A [("C", 2), ("F", 4)]) = 4 * A "F" / molskaMasa A [("C", 2), ("F", 4)] := by
  rw [mul_div_mul_left _ _ hn.ne']
  simp [stAtomov]

example := w_F_C2F4 2 (fun _ => 1) (by norm_num)

/-- obrazec: »w(\mathrm{C}) = \dfrac{8 \cdot A_r(\mathrm{C})}{M(\mathrm{C_{8}H_{8}})}« -/
theorem w_C_C8H8 (n : ℝ) (A : String → ℝ) (hn : 0 < n) :
    n * (stAtomov [("C", 8), ("H", 8)] "C" * A "C") / (n * molskaMasa A [("C", 8), ("H", 8)]) = 8 * A "C" / molskaMasa A [("C", 8), ("H", 8)] := by
  rw [mul_div_mul_left _ _ hn.ne']
  simp [stAtomov]

example := w_C_C8H8 2 (fun _ => 1) (by norm_num)

/-- obrazec: »w(\mathrm{C}) = \dfrac{2 \cdot A_r(\mathrm{C})}{M(\mathrm{C_{2}H_{4}})}« -/
theorem w_C_C2H4 (n : ℝ) (A : String → ℝ) (hn : 0 < n) :
    n * (stAtomov [("C", 2), ("H", 4)] "C" * A "C") / (n * molskaMasa A [("C", 2), ("H", 4)]) = 2 * A "C" / molskaMasa A [("C", 2), ("H", 4)] := by
  rw [mul_div_mul_left _ _ hn.ne']
  simp [stAtomov]

example := w_C_C2H4 2 (fun _ => 1) (by norm_num)

/-- obrazec: »w(\mathrm{N}) = \dfrac{A_r(\mathrm{N})}{M(\mathrm{C_{3}H_{3}N})}« -/
theorem w_N_C3H3N (n : ℝ) (A : String → ℝ) (hn : 0 < n) :
    n * (stAtomov [("C", 3), ("H", 3), ("N", 1)] "N" * A "N") / (n * molskaMasa A [("C", 3), ("H", 3), ("N", 1)]) = A "N" / molskaMasa A [("C", 3), ("H", 3), ("N", 1)] := by
  rw [mul_div_mul_left _ _ hn.ne']
  simp [stAtomov]

example := w_N_C3H3N 2 (fun _ => 1) (by norm_num)

/-! ## Masni delež, molska masa in število atomov elementa -/

/-- V n molih spojine je N·n molov atomov elementa z relativno atomsko maso A; w = m(element)/m(spojina).
obrazec: »w(\mathrm{N}) = \dfrac{N(\mathrm{N}) \cdot A_r(\mathrm{N})}{M}«
obrazec: »w(\mathrm{S}) = \dfrac{N(\mathrm{S})\,A_r(\mathrm{S})}{M_r}«
obrazec: »w(\mathrm{N}) = \dfrac{N(\mathrm{N})\,A_r(\mathrm{N})}{M_r}«
obrazec: »w(\mathrm{Ca}) = \dfrac{N(\mathrm{Ca})\,A_r(\mathrm{Ca})}{M_r}«
obrazec: »w(\mathrm{C}) = \dfrac{N(\mathrm{C})\,A_r(\mathrm{C})}{M_r}«
obrazec: »w(\mathrm{Fe}) = \dfrac{N(\mathrm{Fe})\,A_r(\mathrm{Fe})}{M_r}«
obrazec: »w(\mathrm{P}) = \dfrac{N(\mathrm{P})\,A_r(\mathrm{P})}{M_r}«
obrazec: »w(\mathrm{O}) = \dfrac{N(\mathrm{O})\,A_r(\mathrm{O})}{M_r}«
obrazec: »w = \dfrac{N\,A_r}{M_r}« -/
theorem delez_elementa (n N A M mE m w : ℝ) (hn : 0 < n) (h1 : mE = n * N * A) (h2 : m = n * M)
    (h3 : w = mE / m) : w = N * A / M := by
  rw [h3, h1, h2, mul_assoc, mul_div_mul_left _ _ hn.ne']

example := delez_elementa 2 1 16 80 32 160 0.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Enako v odstotkih (delež · 100 %); x je število atomov elementa v formuli.
obrazec: »w = \dfrac{x M(\text{element})}{M(\text{compound})} \cdot 100\%«
obrazec: »w = \dfrac{\text{mass of element in unit}}{M_0} \times 100\,\%« -/
theorem delez_elementa_odstotki (n x A M mE m w : ℝ) (hn : 0 < n) (h1 : mE = n * (x * A)) (h2 : m = n * M)
    (h3 : w = mE / m * 100) : w = x * A / M * 100 := by
  rw [h3, h1, h2, mul_div_mul_left _ _ hn.ne']

example := delez_elementa_odstotki 2 1 40 56 80 112 (4000 / 56) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- obrazec: »N(\mathrm{C}) = \dfrac{w(\mathrm{C}) \cdot M}{A_r(\mathrm{C})}«
obrazec: »N = \dfrac{w\,M}{A_r}« -/
theorem stevilo_atomov_iz_deleza (N A M w : ℝ) (hA : 0 < A) (hM : 0 < M) (h : w = N * A / M) :
    N = w * M / A := by
  subst h
  field_simp

example := stevilo_atomov_iz_deleza 1 56 12400 (56 / 12400) (by norm_num) (by norm_num) (by norm_num)

/-- obrazec: »M = \dfrac{N(\mathrm{S})\,A_r(\mathrm{S})}{w(\mathrm{S})}«
obrazec: »M = \dfrac{N(\mathrm{Fe})\,A_r(\mathrm{Fe})}{w(\mathrm{Fe})}«
obrazec: »M = \dfrac{N(\mathrm{Co})\,A_r(\mathrm{Co})}{w(\mathrm{Co})}«
obrazec: »M = \dfrac{N(\mathrm{I})\,A_r(\mathrm{I})}{w(\mathrm{I})}«
obrazec: »M = \dfrac{N(\mathrm{Mg})\,A_r(\mathrm{Mg})}{w(\mathrm{Mg})}« -/
theorem molska_masa_iz_deleza (N A M w : ℝ) (hM : 0 < M) (hw : 0 < w) (h : w = N * A / M) : M = N * A / w := by
  rw [eq_div_iff hw.ne', h]
  field_simp

example := molska_masa_iz_deleza 1 56 12400 (56 / 12400) (by norm_num) (by norm_num) (by norm_num)

/-- V n = m/M molih oksida je x·n molov atomov elementa z molsko maso E.
obrazec: »m(\text{el}) = m \cdot \dfrac{x M(\text{el})}{M(\text{oxide})}« -/
theorem masa_elementa_v_oksidu (m M x E n nE mE : ℝ) (h1 : n = m / M) (h2 : nE = x * n) (h3 : mE = nE * E) :
    mE = m * (x * E / M) := by
  subst h1 h2 h3
  ring

example := masa_elementa_v_oksidu 87 87 1 55 1 1 55 (by norm_num) (by norm_num) (by norm_num)

/-- V formulski enoti sta dva atoma elementa (Al₂O₃, K₂O, P₂O₅).
obrazec: »m(\mathrm{Al}) = m(\mathrm{Al_2O_3}) \cdot \dfrac{2M(\mathrm{Al})}{M(\mathrm{Al_2O_3})}«
obrazec: »m(\mathrm{K}) = m(\mathrm{K_2O}) \cdot \dfrac{2M(\mathrm{K})}{M(\mathrm{K_2O})}«
obrazec: »m(\mathrm{P}) = m(\mathrm{P_2O_5}) \cdot \dfrac{2M(\mathrm{P})}{M(\mathrm{P_2O_5})}« -/
theorem masa_dveh_atomov (m M E n nE mE : ℝ) (h1 : n = m / M) (h2 : nE = 2 * n) (h3 : mE = nE * E) :
    mE = m * (2 * E / M) := by
  subst h1 h2 h3
  ring

example := masa_dveh_atomov 102 102 27 1 2 54 (by norm_num) (by norm_num) (by norm_num)

/-- Ruda z maso m in masnim deležem oksida w; v Fe₂O₃ sta dva, v Fe₃O₄ trije atomi železa.
obrazec: »m(\mathrm{Fe}) = w \cdot m \cdot \dfrac{2 A_r(\mathrm{Fe})}{M(\mathrm{Fe_{2}O_{3}})}«
obrazec: »m(\mathrm{Fe}) = w \cdot m \cdot \dfrac{3 A_r(\mathrm{Fe})}{M(\mathrm{Fe_{3}O_{4}})}« -/
theorem zelezo_iz_rude (w m M₂ M₃ A n₂ n₃ m₂ m₃ : ℝ) (h1 : n₂ = w * m / M₂) (h2 : n₃ = w * m / M₃)
    (h3 : m₂ = 2 * n₂ * A) (h4 : m₃ = 3 * n₃ * A) : m₂ = w * m * (2 * A / M₂) ∧ m₃ = w * m * (3 * A / M₃) := by
  subst h1 h2 h3 h4
  constructor <;> ring

example := zelezo_iz_rude 0.5 320 160 232 56 1 (160 / 232) 112 (3 * (160 / 232) * 56) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- V masi m oksida je w_X·m elementa in w_O·m kisika.
obrazec: »n(\mathrm{X}) : n(\mathrm{O}) = \dfrac{w(\mathrm{X})}{A_r(\mathrm{X})} : \dfrac{w(\mathrm{O})}{A_r(\mathrm{O})}« -/
theorem empiricna_formula (m wX wO AX AO nX nO : ℝ) (hm : 0 < m) (h1 : nX = wX * m / AX)
    (h2 : nO = wO * m / AO) : nX / nO = wX / AX / (wO / AO) := by
  subst h1 h2
  rw [mul_div_right_comm, mul_div_right_comm wO, mul_div_mul_right _ _ hm.ne']

example := empiricna_formula 100 0.7 0.3 56 16 1.25 1.875 (by norm_num) (by norm_num) (by norm_num)

/-- k molekul, vsaka ima i atomov elementa.
obrazec: »N = \text{koeficient} \cdot \text{indeks}« -/
theorem atomi_v_molekulah (k i : ℕ) : ∑ _j : Fin k, i = k * i := by
  simp

/-- x je delež izotopa z maso A₁, delež drugega je 1 − x.
obrazec: »x = \dfrac{A_2 - A_r}{A_2 - A_1}« -/
theorem povprecna_atomska_masa (x A₁ A₂ Ar : ℝ) (hA : A₁ < A₂) (h : Ar = x * A₁ + (1 - x) * A₂) :
    x = (A₂ - Ar) / (A₂ - A₁) := by
  rw [eq_div_iff (by linarith), h]
  ring

example := povprecna_atomska_masa 0.2 10 11 10.8 (by norm_num) (by norm_num)

/-- Vinilklorid C₂H₃Cl.
obrazec: »M_0 = 2 \cdot M(\mathrm{C}) + 3 \cdot M(\mathrm{H}) + M(\mathrm{Cl})« -/
theorem molska_masa_monomera (A : String → ℝ) :
    molskaMasa A [("C", 2), ("H", 3), ("Cl", 1)] = 2 * A "C" + 3 * A "H" + A "Cl" := by
  simp [molskaMasa]
  ring

/-! ## Množina, masa, število delcev -/

/-- n = N/N_A.
obrazec: »N = n \cdot N_A«
obrazec: »N = n N_A« -/
theorem stevilo_delcev (n N N_A : ℝ) (hN_A : 0 < N_A) (h : n = N / N_A) : N = n * N_A := by
  subst h
  field_simp

example := stevilo_delcev 2 12.04 6.02 (by norm_num) (by norm_num)

/-- Molekul je Nm, vsaka ima k atomov; N je število vseh atomov.
obrazec: »N = n N_A \cdot (\text{atoms per molecule})« -/
theorem stevilo_vseh_atomov (n Nm N_A k N : ℝ) (hN_A : 0 < N_A) (h1 : n = Nm / N_A) (h2 : N = k * Nm) :
    N = n * N_A * k := by
  subst h1 h2
  field_simp

example := stevilo_vseh_atomov 2 12.04 6.02 3 36.12 (by norm_num) (by norm_num) (by norm_num)

/-- obrazec: »n_{atomov} = n \cdot \text{št. atomov v molekuli}« -/
theorem mnozina_atomov (n N N_A k nat : ℝ) (h1 : n = N / N_A) (h2 : nat = k * N / N_A) : nat = n * k := by
  subst h1 h2
  ring

example := mnozina_atomov 2 12.04 6.02 3 6 (by norm_num) (by norm_num)

/-- Enako število molekul pomeni enako množino.
obrazec: »n = \dfrac{N}{N_A} \Rightarrow n_1 = n_2« -/
theorem enako_stevilo_molekul (n₁ n₂ N₁ N₂ N_A : ℝ) (h₁ : n₁ = N₁ / N_A) (h₂ : n₂ = N₂ / N_A) (h : N₁ = N₂) :
    n₁ = n₂ := by
  rw [h₁, h₂, h]

example := enako_stevilo_molekul 2 2 12.04 12.04 6.02 (by norm_num) (by norm_num) (by norm_num)

/-- Mol snovi ima maso M in N_A molekul z maso m₁.
obrazec: »m_1 = \dfrac{M}{N_A}« -/
theorem masa_molekule (m₁ M N_A : ℝ) (hN_A : 0 < N_A) (h : M = N_A * m₁) : m₁ = M / N_A := by
  subst h
  field_simp

example := masa_molekule 3 18.06 6.02 (by norm_num) (by norm_num)

/-- M je masa enega mola: m = n·M.
obrazec: »M = \dfrac{m}{n}« -/
theorem molska_masa (m n M : ℝ) (hn : 0 < n) (h : m = n * M) : M = m / n := by
  subst h
  field_simp

example := molska_masa 36 2 18 (by norm_num) (by norm_num)

/-- n = m/M.
obrazec: »m(\mathrm{Zn}) = n \cdot M(\mathrm{Zn})«
obrazec: »m(\mathrm{Al}) = n \cdot M(\mathrm{Al})«
obrazec: »m(\mathrm{Fe}) = n \cdot M(\mathrm{Fe})«
obrazec: »m(\mathrm{S}) = n \cdot M(\mathrm{S})«
obrazec: »m(\mathrm{Ca}) = n \cdot M(\mathrm{Ca})«
obrazec: »m(\mathrm{C}) = n \cdot M(\mathrm{C})«
obrazec: »m = n\,M«
obrazec: »m(\text{sol}) = n\,M(\text{sol})« -/
theorem masa_iz_mnozine_atomov (m n M : ℝ) (hM : 0 < M) (h : n = m / M) : m = n * M := by
  subst h
  field_simp

example := masa_iz_mnozine_atomov 36 2 18 (by norm_num) (by norm_num)

/-- Masa Δm je masa plina, ki uide, ali masa m kisline; M = m/n.
obrazec: »n = \dfrac{\Delta m}{M_{plin}}«
obrazec: »n = \dfrac{m}{M_{acid}}« -/
theorem mnozina_iz_mase_plina (Δm n M : ℝ) (hM : 0 < M) (h : Δm = n * M) : n = Δm / M := by
  subst h
  field_simp

example := mnozina_iz_mase_plina 88 2 44 (by norm_num) (by norm_num)

/-- V_m je prostornina enega mola plina: V_m = V/n.
obrazec: »V = n V_m«
obrazec: »V = n \cdot V_m«
obrazec: »V = n\,V_{\text{m}}« -/
theorem prostornina_plina (V n Vm : ℝ) (hn : 0 < n) (h : Vm = V / n) : V = n * Vm := by
  subst h
  field_simp

example := prostornina_plina 44.8 2 22.4 (by norm_num) (by norm_num)

/-- obrazec: »m = \dfrac{V(\mathrm{CO})}{V_m} M« -/
theorem masa_iz_prostornine_plina (V Vm n M m : ℝ) (h1 : n = V / Vm) (h2 : m = n * M) : m = V / Vm * M := by
  rw [h2, h1]

example := masa_iz_prostornine_plina 48 24 2 28 56 (by norm_num) (by norm_num)

/-- η = m(dejanska)/m(teoretična), m(teoretična) = n·M.
obrazec: »m = n \cdot M \cdot \eta« -/
theorem izkoristek (n M η m₀ m : ℝ) (hm₀ : 0 < m₀) (h₀ : m₀ = n * M) (h : η = m / m₀) : m = n * M * η := by
  rw [h, ← h₀]
  field_simp

example := izkoristek 2 50 0.8 100 80 (by norm_num) (by norm_num) (by norm_num)

/-- Adicijska polimerizacija: masa se ohrani, zato je teoretična masa polimera m₀ enaka masi monomera; η = m/m₀.
obrazec: »m(\text{polimer}) = \eta \cdot m(\text{monomer})« -/
theorem polimer_izkoristek (mp mm m₀ η : ℝ) (hmm : 0 < mm) (h₀ : m₀ = mm) (h : η = mp / m₀) : mp = η * mm := by
  subst h₀ h
  field_simp

example := polimer_izkoristek 80 100 100 0.8 (by norm_num) rfl (by norm_num)

/-- Množina hidrata in brezvodne soli je enaka.
obrazec: »m(\text{hidrat}) = m(\text{sol}) \cdot \dfrac{M(\text{hidrat})}{M(\text{sol})}« -/
theorem masa_hidrata (n ms Ms mh Mh : ℝ) (hMs : 0 < Ms) (h1 : ms = n * Ms) (h2 : mh = n * Mh) :
    mh = ms * (Mh / Ms) := by
  subst h1 h2
  field_simp

example := masa_hidrata 2 320 160 500 250 (by norm_num) (by norm_num) (by norm_num)

/-- Formulska enota ima x molekul vode.
obrazec: »x = \dfrac{n(\mathrm{H_2O})}{n(\text{sol})}« -/
theorem kristalna_voda (x nv ns : ℝ) (hns : 0 < ns) (h : nv = x * ns) : x = nv / ns := by
  subst h
  field_simp

example := kristalna_voda 5 10 2 (by norm_num) (by norm_num)

/-- Veriga iz n enot z molsko maso M₀.
obrazec: »M = n M_0«
obrazec: »n = \dfrac{M}{M_0}«
obrazec: »n = \dfrac{M(\text{polimer})}{M(\text{monomer})}« -/
theorem polimer (n : ℕ) (M₀ M : ℝ) (h₀ : 0 < M₀) (h : M = ∑ _i : Fin n, M₀) :
    M = n * M₀ ∧ (n : ℝ) = M / M₀ := by
  have : M = n * M₀ := by simp [h]
  exact ⟨this, by rw [this]; field_simp⟩

example := polimer 3 28 84 (by norm_num) (by norm_num [Fin.sum_univ_succ])

/-- n monomernih enot, vsaka ima N₁ atomov izbranega elementa (C ali H); konca verige zanemarimo.
obrazec: »N = n \cdot N_{monomer}« -/
theorem atomi_v_verigi (n N₁ : ℕ) : ∑ _i : Fin n, N₁ = n * N₁ := by
  simp

/-- Vzorec z maso m vsebuje n = m/M₀ molov enot.
obrazec: »N = \dfrac{m}{M_0} N_A« -/
theorem enote_v_vzorcu (m M₀ N_A n N : ℝ) (hN_A : 0 < N_A) (h1 : n = m / M₀) (h2 : n = N / N_A) :
    N = m / M₀ * N_A := by
  rw [← h1, h2]
  field_simp

example := enote_v_vzorcu 84 42 6.02 2 12.04 (by norm_num) (by norm_num) (by norm_num)

/-- N enakih kosov z maso m_k.
obrazec: »N = \dfrac{m}{m_k}« -/
theorem stevilo_kock (m mk N : ℝ) (hmk : 0 < mk) (h : m = N * mk) : N = m / mk := by
  subst h
  field_simp

example := stevilo_kock 20 4 5 (by norm_num) (by norm_num)

/-! ## Raztopine in zmesi -/

/-- Masni delež je w = m(topljenec)/m(raztopina) (oziroma m(sestavina)/m(celota)); p je masa na enoto telesne mase.
obrazec: »m_\mathrm{t} = w \cdot m«
obrazec: »m(\mathrm{N}) = w(\mathrm{N}) \cdot m(\text{gnojilo})«
obrazec: »m(\mathrm{K_2O}) = w \cdot m«
obrazec: »m(\mathrm{P_2O_5}) = w \cdot m«
obrazec: »m(\mathrm{Al_2O_3}) = w \cdot m«
obrazec: »m(\mathrm{H_2SO_4}) = w \cdot m«
obrazec: »m(\mathrm{HNO_3}) = w \cdot m«
obrazec: »m(\text{topljenec}) = w \cdot m(\text{raztopina})«
obrazec: »m(\mathrm{CaCO_3}) = w \cdot m(\text{vzorec})«
obrazec: »m_b = p \cdot m«
obrazec: »m_k = w \cdot m«
obrazec: »m_m = w \cdot m«
obrazec: »m = w \cdot m_{raztopine}«
obrazec: »m_{topljenca} = w \cdot m_{raztopine}«
obrazec: »m(\text{sol}) = w \cdot m_{raztopina}«
obrazec: »m(\mathrm{X}) = w\,m« -/
theorem masa_topljenca (mt m w : ℝ) (hm : 0 < m) (h : w = mt / m) : mt = w * m := by
  subst h
  field_simp

example := masa_topljenca 20 100 0.2 (by norm_num) (by norm_num)

/-- obrazec: »m_{raztopine} = \dfrac{m}{w}« -/
theorem masa_raztopine_iz_deleza (mt m w : ℝ) (hw : 0 < w) (hm : 0 < m) (h : w = mt / m) : m = mt / w := by
  rw [eq_div_iff hw.ne', h]
  field_simp

example := masa_raztopine_iz_deleza 20 100 0.2 (by norm_num) (by norm_num) (by norm_num)

/-- ρ = m/V.
obrazec: »m(\text{raztopina}) = \rho \cdot V«
obrazec: »m_{raztopine} = \rho \cdot V«
obrazec: »m_e = \rho \cdot V_e« -/
theorem masa_iz_gostote (m V ρ : ℝ) (hV : 0 < V) (h : ρ = m / V) : m = ρ * V := by
  subst h
  field_simp

example := masa_iz_gostote 120 100 1.2 (by norm_num) (by norm_num)

/-- obrazec: »V = \dfrac{m_{raztopine}}{\rho}« -/
theorem prostornina_iz_gostote (m V ρ : ℝ) (hρ : 0 < ρ) (h : m = ρ * V) : V = m / ρ := by
  subst h
  field_simp

example := prostornina_iz_gostote 120 100 1.2 (by norm_num) (by norm_num)

/-- Prostorninski delež φ = V_e/V, gostota etanola ρ = m_e/V_e.
obrazec: »V_e = \varphi \cdot V«
obrazec: »m_e = \rho \cdot \varphi \cdot V« -/
theorem etanol_v_pijaci (V Ve φ ρ me : ℝ) (hV : 0 < V) (hVe : 0 < Ve) (h1 : φ = Ve / V) (h2 : ρ = me / Ve) :
    Ve = φ * V ∧ me = ρ * φ * V := by
  subst h1 h2
  refine ⟨?_, ?_⟩ <;> field_simp

example := etanol_v_pijaci 500 25 0.05 0.8 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- V eni uri se razgradi k gramov etanola na kilogram telesne mase m_t.
obrazec: »t = \dfrac{m_e}{k \cdot m_t}« -/
theorem cas_razgradnje (me k mt t : ℝ) (hk : 0 < k) (hmt : 0 < mt) (h : me = k * mt * t) :
    t = me / (k * mt) := by
  subst h
  field_simp

example := cas_razgradnje 12 0.1 60 2 (by norm_num) (by norm_num) (by norm_num)

/-- γ = m/V, m = n·M, c = n/V.
obrazec: »\gamma = \dfrac{n \cdot M}{V}«
obrazec: »\gamma = c \cdot M« -/
theorem masna_koncentracija (n M V m γ c : ℝ) (h1 : m = n * M) (h2 : γ = m / V) (h3 : c = n / V) :
    γ = n * M / V ∧ γ = c * M := by
  subst h1 h2 h3
  exact ⟨rfl, by ring⟩

example := masna_koncentracija 2 40 4 80 20 0.5 (by norm_num) (by norm_num) (by norm_num)

/-- obrazec: »c = \dfrac{\gamma}{M}« -/
theorem koncentracija_iz_masne (n M V m γ c : ℝ) (hM : 0 < M) (h1 : m = n * M) (h2 : γ = m / V)
    (h3 : c = n / V) : c = γ / M := by
  subst h1 h2 h3
  field_simp

example := koncentracija_iz_masne 2 40 4 80 20 0.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- obrazec: »c = \dfrac{m}{M V}« -/
theorem koncentracija_iz_mase (m M V n c : ℝ) (h1 : n = m / M) (h2 : c = n / V) : c = m / (M * V) := by
  rw [h2, h1, div_div]

example := koncentracija_iz_mase 80 40 4 2 0.5 (by norm_num) (by norm_num)

/-- w = m_t/m, ρ = m/V, γ = m_t/V, n = m_t/M.
obrazec: »\gamma = w \cdot \rho«
obrazec: »w = \dfrac{\gamma}{\rho}«
obrazec: »c = \dfrac{n}{V} = \dfrac{w \cdot \rho}{M}« -/
theorem masna_koncentracija_iz_deleza (mt m V M w ρ γ n : ℝ) (hm : 0 < m) (hV : 0 < V) (h1 : w = mt / m)
    (h2 : ρ = m / V) (h3 : γ = mt / V) (h4 : n = mt / M) : γ = w * ρ ∧ w = γ / ρ ∧ n / V = w * ρ / M := by
  subst h1 h2 h3 h4
  refine ⟨?_, ?_, ?_⟩ <;> field_simp

example := masna_koncentracija_iz_deleza 20 100 80 40 0.2 1.25 0.25 0.5 (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- c = n/V.
obrazec: »n = cV«
obrazec: »n = c_2 \cdot V_2«
obrazec: »n(\mathrm{Mg^{2+}}) = c \cdot V«
obrazec: »n(\mathrm{Ca^{2+}}) = c \cdot V«
obrazec: »n(\mathrm{NaOH}) = c_b V_b« -/
theorem mnozina_topljenca (n c V : ℝ) (hV : 0 < V) (h : c = n / V) : n = c * V := by
  subst h
  field_simp

example := mnozina_topljenca 2 0.5 4 (by norm_num) (by norm_num)

/-- obrazec: »V = \dfrac{n}{c}« -/
theorem prostornina_raztopine (n c V : ℝ) (hc : 0 < c) (h : n = c * V) : V = n / c := by
  subst h
  field_simp

example := prostornina_raztopine 2 0.5 4 (by norm_num) (by norm_num)

/-- m(topljenec) = w·m, n = m(topljenec)/M.
obrazec: »n = \dfrac{w \cdot m_{raztopina}}{M}«
obrazec: »n = \dfrac{w \cdot m}{M}«
obrazec: »n = \dfrac{w\, m}{M}« -/
theorem mnozina_iz_deleza (w m M mt n : ℝ) (hm : 0 < m) (h1 : w = mt / m) (h2 : n = mt / M) :
    n = w * m / M := by
  subst h1 h2
  field_simp

example := mnozina_iz_deleza 0.2 100 40 20 0.5 (by norm_num) (by norm_num) (by norm_num)

/-- Topljenec se ohrani, masi raztopin se seštejeta.
obrazec: »w = \dfrac{w_1 m_1 + w_2 m_2}{m_1 + m_2}«
obrazec: »w = \dfrac{m_1 w_1 + m_2 w_2}{m_1 + m_2}« -/
theorem mesanje_raztopin_delez (w₁ m₁ w₂ m₂ t₁ t₂ w : ℝ) (hm₁ : 0 < m₁) (hm₂ : 0 < m₂) (h1 : w₁ = t₁ / m₁)
    (h2 : w₂ = t₂ / m₂) (h3 : w = (t₁ + t₂) / (m₁ + m₂)) : w = (w₁ * m₁ + w₂ * m₂) / (m₁ + m₂) := by
  subst h1 h2 h3
  field_simp

example := mesanje_raztopin_delez 0.1 100 0.4 200 10 80 0.3 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- V raztopino z maso m₁ dodamo x čistega topljenca.
obrazec: »w = \dfrac{w_1 m_1 + m(\text{sol})}{m_1 + m(\text{sol})}«
obrazec: »w_2 = \dfrac{w_1 m_1 + x}{m_1 + x}« -/
theorem dodajanje_topljenca (w₁ m₁ t₁ x w : ℝ) (hm₁ : 0 < m₁) (h1 : w₁ = t₁ / m₁)
    (h2 : w = (t₁ + x) / (m₁ + x)) : w = (w₁ * m₁ + x) / (m₁ + x) := by
  subst h1 h2
  field_simp

example := dodajanje_topljenca 0.1 90 9 10 0.19 (by norm_num) (by norm_num) (by norm_num)

/-- Pri dolivanju ali izparevanju vode se masa topljenca t ne spremeni.
obrazec: »w_1 m_1 = w_2 m_2«
obrazec: »m_1 w_1 = m_2 w_2«
obrazec: »m_1 \cdot w_1 = m_2 \cdot w_2« -/
theorem redcenje_delez (w₁ m₁ w₂ m₂ t : ℝ) (hm₁ : 0 < m₁) (hm₂ : 0 < m₂) (h1 : w₁ = t / m₁)
    (h2 : w₂ = t / m₂) : w₁ * m₁ = w₂ * m₂ := by
  subst h1 h2
  field_simp

example := redcenje_delez 0.1 200 0.2 100 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Množini topljenca se seštejeta; naloga pove, da se seštejeta tudi prostornini.
obrazec: »c = \dfrac{n_1 + n_2}{V_1 + V_2}« -/
theorem mesanje_raztopin_mnozini (n₁ n₂ n V₁ V₂ V c : ℝ) (h3 : n = n₁ + n₂) (h4 : V = V₁ + V₂) (h5 : c = n / V) :
    c = (n₁ + n₂) / (V₁ + V₂) := by
  rw [h5, h3, h4]

example := mesanje_raztopin_mnozini 2 4 6 2 1 3 2 (by norm_num) (by norm_num) (by norm_num)

/-- Množini topljenca se seštejeta, c = n/V.
obrazec: »c = \dfrac{c_1V_1 + c_2V_2}{V_1 + V_2}«
pogoj: »prostornini raztopin se seštejeta« -/
theorem mesanje_raztopin_koncentracija (c₁ V₁ c₂ V₂ n₁ n₂ n V c : ℝ) (hV₁ : 0 < V₁) (hV₂ : 0 < V₂)
    (h1 : c₁ = n₁ / V₁) (h2 : c₂ = n₂ / V₂) (h3 : n = n₁ + n₂) (h4 : V = V₁ + V₂) (h5 : c = n / V) :
    c = (c₁ * V₁ + c₂ * V₂) / (V₁ + V₂) := by
  subst h1 h2 h3 h4 h5
  field_simp

example := mesanje_raztopin_koncentracija 1 2 4 1 2 4 6 3 2 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Zmes je vsota sestavin; raztopina je topljenec in voda.
obrazec: »m_{sol} = m_z - m_{pesek}«
obrazec: »m_{pesek} = m_z - m_{Fe} - m_{sol}«
obrazec: »m_{vode} = m_{raztopine} - m_{topljenca}« -/
theorem razlike_mas (z₁ z₂ sol pesek Fe r t voda : ℝ) (h1 : z₁ = sol + pesek) (h2 : z₂ = Fe + sol + pesek)
    (h3 : r = t + voda) : sol = z₁ - pesek ∧ pesek = z₂ - Fe - sol ∧ voda = r - t := by
  subst h1 h2 h3
  refine ⟨?_, ?_, ?_⟩ <;> ring

example := razlike_mas 5 9 2 3 4 10 1 9 (by norm_num) (by norm_num) (by norm_num)

/-- m₂ = m₁ + dodana voda, m₁ = m₃ + izparela voda; enako za prostornine (potopljen predmet izrine svojo prostornino, ista
raztopina se dolije, pri razredčevanju naloga pove, da se prostornini seštejeta).
obrazec: »m_v = m_2 - m_1«
obrazec: »m_{voda} = m_2 - m_1«
obrazec: »m_{voda} = m_1 - m_2«
obrazec: »V_{vode} = V_2 - V_1«
obrazec: »V = V_2 - V_1«
obrazec: »V_{dod} = V_{max} - V_0« -/
theorem dodana_in_izparela_voda (m₁ m₂ m₃ d i : ℝ) (h1 : m₂ = m₁ + d) (h2 : m₁ = m₃ + i) :
    d = m₂ - m₁ ∧ i = m₁ - m₃ := by
  constructor <;> linarith

example := dodana_in_izparela_voda 5 9 2 4 3 (by norm_num) (by norm_num)

/-- En del kisline na k delov vode: V_v : V_k = k.
obrazec: »V_v = k \cdot V_k« -/
theorem voda_v_razmerju (Vk Vv k : ℝ) (hVk : 0 < Vk) (h : Vv / Vk = k) : Vv = k * Vk := by
  rw [← h]
  field_simp

example := voda_v_razmerju 40 360 9 (by norm_num) (by norm_num)

/-- En del kisline na k delov vode: V_v : V_k = k, V = V_k + V_v.
obrazec: »V_k = \dfrac{V}{1 + k}«
pogoj: »prostornini kisline in vode se seštejeta« -/
theorem redcenje_v_razmerju (V Vk Vv k : ℝ) (hk : 0 < k) (hVk : 0 < Vk) (h1 : Vv / Vk = k)
    (h2 : V = Vk + Vv) : Vk = V / (1 + k) := by
  rw [h2, voda_v_razmerju Vk Vv k hVk h1]
  field_simp

example := redcenje_v_razmerju 400 40 360 9 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- HCl, HNO₃ (z = 1) in H₂SO₄ (z = 2) z NaOH ali KOH: kislina + z MOH → sol + z H₂O, n molov kisline; M je `molskaMasa A`.
Masa se ohrani, ker se ohranijo atomi.
obrazec: »m_{kisline} + m_{baze} = m_{soli} + m_{vode}« -/
theorem masa_reaktantov_in_produktov (n : ℝ) (A : String → ℝ) (M : Formula → ℝ) (hM : ∀ f, M f = molskaMasa A f) :
    n * M [("H", 1), ("Cl", 1)] + n * M [("Na", 1), ("O", 1), ("H", 1)] =
      n * M [("Na", 1), ("Cl", 1)] + n * M [("H", 2), ("O", 1)] ∧
    n * M [("H", 1), ("Cl", 1)] + n * M [("K", 1), ("O", 1), ("H", 1)] =
      n * M [("K", 1), ("Cl", 1)] + n * M [("H", 2), ("O", 1)] ∧
    n * M [("H", 1), ("N", 1), ("O", 3)] + n * M [("Na", 1), ("O", 1), ("H", 1)] =
      n * M [("Na", 1), ("N", 1), ("O", 3)] + n * M [("H", 2), ("O", 1)] ∧
    n * M [("H", 1), ("N", 1), ("O", 3)] + n * M [("K", 1), ("O", 1), ("H", 1)] =
      n * M [("K", 1), ("N", 1), ("O", 3)] + n * M [("H", 2), ("O", 1)] ∧
    n * M [("H", 2), ("S", 1), ("O", 4)] + 2 * n * M [("Na", 1), ("O", 1), ("H", 1)] =
      n * M [("Na", 2), ("S", 1), ("O", 4)] + 2 * n * M [("H", 2), ("O", 1)] ∧
    n * M [("H", 2), ("S", 1), ("O", 4)] + 2 * n * M [("K", 1), ("O", 1), ("H", 1)] =
      n * M [("K", 2), ("S", 1), ("O", 4)] + 2 * n * M [("H", 2), ("O", 1)] := by
  simp only [hM, molskaMasa]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp <;> ring

example := masa_reaktantov_in_produktov 2 (fun _ => 1) (molskaMasa fun _ => 1) (fun _ => rfl)

/-- Odprta čaša: masa pred reakcijo je masa po njej in masa plina, ki uide.
obrazec: »\Delta m = m(\mathrm{CO_2})« -/
theorem izguba_mase (m₁ m₂ Δm mCO₂ : ℝ) (hm : m₁ = m₂ + mCO₂) (hΔ : Δm = m₁ - m₂) : Δm = mCO₂ := by
  rw [hΔ, hm, add_sub_cancel_left]

example := izguba_mase 100 99 1 1 (by norm_num) (by norm_num)

/-- Snov v prebitku: ostanek je razlika množin, porabljena množina je koeficient krat obseg reakcije ξ.
obrazec: »m_{ostanek} = (n_0 - n_{porabljeno}) M«
obrazec: »m_{ostane} = m_{začetna} - m_{porabljena}« -/
theorem prebitek (n₀ np M m₀ mp mo : ℝ) (h1 : m₀ = n₀ * M) (h2 : mp = np * M) (h3 : m₀ = mo + mp) :
    mo = (n₀ - np) * M ∧ mo = m₀ - mp := by
  constructor <;> linarith

example := prebitek 5 2 24 120 48 72 (by norm_num) (by norm_num) (by norm_num)

/-- ξ ponovitev enačbe (v molih); v vsaki se porabi k delcev snovi.
obrazec: »n_{porabljeno} = \text{koeficient} \cdot \xi« -/
theorem porabljena_mnozina (N N_A k ξ np : ℝ) (h1 : ξ = N / N_A) (h2 : np = k * N / N_A) : np = k * ξ := by
  subst h1 h2
  ring

example := porabljena_mnozina 12.04 6.02 3 2 6 (by norm_num) (by norm_num)

/-- N₂ + 3 H₂ → 2 NH₃ z obsegom ξ, omejenim s količino obeh reaktantov: največja množina NH₃.
obrazec: »n(\mathrm{NH_3}) = 2\min\!\left(n(\mathrm{N_2}),\ \tfrac{1}{3}n(\mathrm{H_2})\right)« -/
theorem omejujoci_reaktant (a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    IsGreatest {n | ∃ ξ, 0 ≤ ξ ∧ ξ ≤ a ∧ 3 * ξ ≤ b ∧ n = 2 * ξ} (2 * min a (1 / 3 * b)) := by
  refine ⟨⟨min a (1 / 3 * b), by positivity, min_le_left _ _, ?_, rfl⟩, ?_⟩
  · linarith [min_le_right a (1 / 3 * b)]
  · rintro _ ⟨ξ, _, h₁, h₂, rfl⟩
    have : ξ ≤ min a (1 / 3 * b) := le_min h₁ (by linarith)
    linarith

example := omejujoci_reaktant 2 3 (by norm_num) (by norm_num)

/-! ## Titracije in ioni -/

/-- V ekvivalentni točki HA + BOH → BA + H₂O kisline in baze ni več (HA je HCl, HNO₃ ali CH₃COOH, BOH je NaOH ali KOH; A in B se
ohranita kot celota). Ohranitev: A, B, O, H.
obrazec: »n(\mathrm{NaOH}) = n(\mathrm{HCl}) = c \cdot V«
obrazec: »n(\mathrm{CH_3COOH}) = n(\mathrm{NaOH}) = c \cdot V«
obrazec: »c_A V_A = c_B V_B«
obrazec: »c_k = \dfrac{c_b V_b}{V_k}« -/
theorem titracija_ena_proti_ena (nk nb BA H2O ck cb Vk Vb : ℝ) (hVk : 0 < Vk) (hVb : 0 < Vb) (hk : ck = nk / Vk)
    (hb : cb = nb / Vb) (h : nk = BA ∧ nb = BA ∧ nb = H2O ∧ nk + nb = 2 * H2O) :
    nb = nk ∧ nk = ck * Vk ∧ nb = cb * Vb ∧ ck * Vk = cb * Vb ∧ ck = cb * Vb / Vk := by
  have h' : nk = nb := by linarith [h.1, h.2.1, h.2.2.1, h.2.2.2]
  clear h
  subst hk hb h'
  refine ⟨rfl, ?_, ?_, ?_, ?_⟩ <;> field_simp

example := titracija_ena_proti_ena 2 2 2 2 0.5 1 4 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Dvoprotonska kislina H₂A (žveplova, oksalna) in NaOH v ekvivalentni točki: H₂A + 2 NaOH → Na₂A + 2 H₂O; A se ohrani
kot celota. Ohranitev: A, Na, O (iz NaOH), H.
obrazec: »c_k = \dfrac{c_b V_b}{2\,V_k}« -/
theorem titracija_dvoprotonske (nk nb Na2A H2O ck cb Vk Vb : ℝ) (hVk : 0 < Vk) (hVb : 0 < Vb) (h1 : ck = nk / Vk)
    (h2 : cb = nb / Vb) (h : nk = Na2A ∧ nb = 2 * Na2A ∧ nb = H2O ∧ 2 * nk + nb = 2 * H2O) :
    ck = cb * Vb / (2 * Vk) := by
  have h3 : nb = 2 * nk := by linarith [h.1, h.2.1, h.2.2.1, h.2.2.2]
  clear h
  subst h1 h2 h3
  field_simp

example := titracija_dvoprotonske 2 4 2 4 0.5 2 4 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Kislina HCl (c₁V₁) se porabi za CaCO₃ + 2 HCl → CaCl₂ + H₂O + CO₂ (del k₁) in, kar je ostane, za
HCl + NaOH → NaCl + H₂O (del k₂, NaOH c₂V₂); w₁ in w₂ sta množini vode. Ohranitev: Ca, C, Cl, H v prvi in Na, Cl, H, O
v drugi reakciji.
obrazec: »n(\mathrm{CaCO_3}) = \tfrac{1}{2}(c_1 V_1 - c_2 V_2)« -/
theorem povratna_titracija (c₁ V₁ c₂ V₂ CaCO3 k₁ k₂ CaCl2 CO2 w₁ NaCl w₂ : ℝ) (hk : c₁ * V₁ = k₁ + k₂)
    (h₁ : CaCO3 = CaCl2 ∧ CaCO3 = CO2 ∧ k₁ = 2 * CaCl2 ∧ k₁ = 2 * w₁)
    (h₂ : c₂ * V₂ = NaCl ∧ k₂ = NaCl ∧ k₂ + c₂ * V₂ = 2 * w₂ ∧ c₂ * V₂ = w₂) :
    CaCO3 = 1 / 2 * (c₁ * V₁ - c₂ * V₂) := by
  linarith [h₁.1, h₁.2.1, h₁.2.2.1, h₁.2.2.2, h₂.1, h₂.2.1, h₂.2.2.1, h₂.2.2.2]

example := povratna_titracija 1 25 0.5 30 5 10 15 5 5 5 15 15 (by norm_num) (by norm_num) (by norm_num)

/-- MnO₄⁻ + 5 Fe²⁺ + 8 H⁺ → Mn²⁺ + 5 Fe³⁺ + 4 H₂O; ohranitev Mn, Fe, O, H in naboja, n(MnO₄⁻) = cV.
obrazec: »n(\mathrm{Fe^{2+}}) = 5\, c V« -/
theorem permanganatna_titracija (MnO4 Fe2 H Mn Fe3 H2O c V : ℝ) (hc : MnO4 = c * V)
    (h : MnO4 = Mn ∧ Fe2 = Fe3 ∧ 4 * MnO4 = H2O ∧ H = 2 * H2O ∧ -MnO4 + 2 * Fe2 + H = 2 * Mn + 3 * Fe3) :
    Fe2 = 5 * (c * V) := by
  linarith [h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2]

example := permanganatna_titracija 1 5 8 1 5 4 0.5 2 (by norm_num) (by norm_num)

/-- obrazec: »w = \dfrac{n(\mathrm{Fe}) A_r(\mathrm{Fe})}{m} \cdot 100\,\%« -/
theorem delez_zeleza (n A mFe m w : ℝ) (h1 : n = mFe / A) (h2 : w = mFe / m * 100) (hA : A ≠ 0) :
    w = n * A / m * 100 := by
  rw [h2, h1, div_mul_cancel₀ _ hA]

example := delez_zeleza 2 56 112 200 56 (by norm_num) (by norm_num) (by norm_num)

/-- m(baza) = n·M in w₂ = m(baza)/m₂.
obrazec: »m_2 = \dfrac{n(\text{baza}) \cdot M(\text{baza})}{w_2}« -/
theorem masa_raztopine_baze (n M mb w₂ m₂ : ℝ) (hw₂ : 0 < w₂) (hm₂ : 0 < m₂) (h1 : mb = n * M)
    (h2 : w₂ = mb / m₂) : m₂ = n * M / w₂ := by
  rw [eq_div_iff hw₂.ne', h2, ← h1]
  field_simp

example := masa_raztopine_baze 0.5 40 20 0.1 200 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- HCl + H₂O → H₃O⁺ + Cl⁻ (ohranitev Cl in naboja; enako HNO₃), NaOH → Na⁺ + OH⁻ (enako KOH), Ba(OH)₂ → Ba²⁺ + 2 OH⁻
(enako Ca(OH)₂); ista prostornina.
obrazec: »[\mathrm{H_3O^+}] = c(\mathrm{HCl})«
obrazec: »[\mathrm{H_3O^+}] = c_2«
obrazec: »[\mathrm{OH^-}] = c«
obrazec: »[\mathrm{OH^-}] = 2c«
pogoj: »avtoprotoliza vode je zanemarjena« -/
theorem ioni_popolna_disociacija (HCl H3O Cl NaOH Na OH₁ BaOH2 Ba OH₂ V : ℝ) (hk : HCl = Cl ∧ H3O = Cl)
    (hn : NaOH = Na ∧ Na = OH₁) (hb : BaOH2 = Ba ∧ 2 * Ba = OH₂) :
    H3O / V = HCl / V ∧ OH₁ / V = NaOH / V ∧ OH₂ / V = 2 * (BaOH2 / V) := by
  rw [hk.1, hk.2, hn.1, hn.2, hb.1, ← hb.2]
  exact ⟨rfl, rfl, by ring⟩

example := ioni_popolna_disociacija 1 1 1 2 2 2 1 1 2 3 (by norm_num) (by norm_num) (by norm_num)

/-- Naloga pove, da se prostornini seštejeta. To sledi iz ohranitve mase, če imajo obe raztopini in voda enako gostoto ρ.
obrazec: »V_2 = V_1 + V_{vode}« -/
theorem dolivanje_vode (ρ V₁ Vv V₂ : ℝ) (hρ : 0 < ρ) (h : ρ * V₂ = ρ * V₁ + ρ * Vv) : V₂ = V₁ + Vv := by
  rw [← mul_add] at h
  exact mul_left_cancel₀ hρ.ne' h

example := dolivanje_vode 1 100 150 250 (by norm_num) (by norm_num)

/-- Zn + 2 HCl → ZnCl₂ + H₂: ohranitev Zn, H in Cl.
obrazec: »n(\mathrm{H_2}) = n(\mathrm{Zn}) = \dfrac{n(\mathrm{HCl})}{2}« -/
theorem cink_in_kislina (Zn HCl ZnCl2 H2 : ℝ) (h : Zn = ZnCl2 ∧ HCl = 2 * H2 ∧ HCl = 2 * ZnCl2) :
    H2 = Zn ∧ Zn = HCl / 2 := by
  constructor <;> linarith [h.1, h.2.1, h.2.2]

example := cink_in_kislina 1 2 1 1 (by norm_num)

/-- N₂ + 3 H₂ → 2 NH₃: ohranitev N in H; prostornine pri istem tlaku in temperaturi V = n·V_m.
obrazec: »V(\mathrm{N_2}) : V(\mathrm{H_2}) : V(\mathrm{NH_3}) = 1 : 3 : 2« -/
theorem prostornine_amoniak (N2 H2 NH3 V_N2 V_H2 V_NH3 Vm : ℝ) (h : 2 * N2 = NH3 ∧ 2 * H2 = 3 * NH3)
    (h₁ : V_N2 = N2 * Vm) (h₂ : V_H2 = H2 * Vm) (h₃ : V_NH3 = NH3 * Vm) :
    V_N2 / 1 = V_H2 / 3 ∧ V_H2 / 3 = V_NH3 / 2 := by
  rw [h₁, h₂, h₃, ← h.1, show H2 = 3 * N2 by linarith [h.1, h.2]]
  constructor <;> ring

example := prostornine_amoniak 1 3 2 22.4 67.2 44.8 22.4 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- M(OH)_z → M^z⁺ + z OH⁻ (naboj: z·n(M) = n(OH⁻)).
obrazec: »c(\mathrm{OH^-}) = z \cdot c(\text{baza})«
pogoj: »avtoprotoliza vode je zanemarjena« -/
theorem hidroksidni_ioni (z baza M OH V cb cOH : ℝ) (hM : baza = M) (hn : z * M = OH) (hb : cb = baza / V)
    (hO : cOH = OH / V) : cOH = z * cb := by
  rw [hO, hb, ← hn, hM]
  ring

example := hidroksidni_ioni 2 3 3 6 1 3 6 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- H⁺ + OH⁻ → H₂O: ohranitev H in O.
obrazec: »N(\mathrm{H^+}) = N(\mathrm{OH^-}) = N(\mathrm{H_2O})« -/
theorem nevtralizacija_ionov (H OH H2O : ℝ) (h : H + OH = 2 * H2O ∧ OH = H2O) : H = OH ∧ OH = H2O := by
  constructor <;> linarith [h.1, h.2]

example := nevtralizacija_ionov 2 2 2 (by norm_num)

/-- C, H so množine (ali števila) atomov v gorivu, O atomi porabljenega kisika; produkta sta CO₂ in H₂O.
obrazec: »N(\mathrm{CO_2}) = N(\mathrm{C})«
obrazec: »n(\mathrm{C}) = n(\mathrm{CO_2})«
obrazec: »N(\mathrm{H_2O}) = \dfrac{N(\mathrm{H})}{2}«
obrazec: »n(\mathrm{H}) = 2\, n(\mathrm{H_2O})«
obrazec: »N(\mathrm{O}) = 2 \cdot N(\mathrm{CO_2}) + N(\mathrm{H_2O})« -/
theorem gorenje_ogljikovodika (C H O CO2 H2O : ℝ) (h : C = CO2 ∧ H = 2 * H2O ∧ O = 2 * CO2 + H2O) :
    CO2 = C ∧ H2O = H / 2 ∧ H = 2 * H2O ∧ O = 2 * CO2 + H2O := by
  exact ⟨h.1.symm, by linarith [h.2.1], h.2.1, h.2.2⟩

example := gorenje_ogljikovodika 1 4 4 1 2 (by norm_num)

/-- Gorivo ima x atomov C v molekuli; ogljik se ohrani.
obrazec: »n(\mathrm{CO_2}) = x \cdot n(\text{gorivo})« -/
theorem co2_iz_goriva (x gorivo C CO₂ : ℝ) (hC : C = x * gorivo) (h : C = CO₂) : CO₂ = x * gorivo := by
  rw [← h, hC]

example := co2_iz_goriva 3 2 6 6 (by norm_num) (by norm_num)

/-- Prostih (ionsko vezanih) kloridov je k na enoto; Ag⁺ + Cl⁻ → AgCl, klorid se ohrani.
obrazec: »n(\mathrm{AgCl}) = N_\text{prosti} \cdot n(\text{spojina})«
obrazec: »N(\mathrm{Cl^-}) = \dfrac{n(\mathrm{AgCl})}{n(\text{spojina})}«
obrazec: »n(\mathrm{AgCl}) = n(\text{complex}) \cdot n(\mathrm{Cl^-}\ \text{outside})« -/
theorem srebrov_klorid (k spojina Cl AgCl : ℝ) (hspojina : 0 < spojina) (hCl : Cl = k * spojina)
    (h : Cl = AgCl) : AgCl = k * spojina ∧ k = AgCl / spojina ∧ AgCl = spojina * k := by
  subst h hCl
  refine ⟨rfl, ?_, ?_⟩ <;> field_simp

example := srebrov_klorid 2 3 6 6 (by norm_num) (by norm_num) (by norm_num)

/-- Na vsako dvojno vez C=C se adira ena molekula X₂ (Br₂, I₂); k vezi na molekulo.
obrazec: »n(\mathrm{I_{2}}) = k \cdot n(\text{olje})«
obrazec: »n(\mathrm{Br_{2}}) = k \cdot n(\text{olje})«
obrazec: »k = \dfrac{n(\mathrm{I_{2}})}{n(\text{olje})}«
obrazec: »k = \dfrac{n(\mathrm{Br_{2}})}{n(\text{olje})}«
obrazec: »N(\mathrm{C{=}C}) = \dfrac{n(\mathrm{Br_2})}{n(\text{kislina})}« -/
theorem adicija_na_dvojne_vezi (k olje vezi X₂ : ℝ) (holje : 0 < olje) (hv : vezi = k * olje)
    (h : X₂ = vezi) : X₂ = k * olje ∧ k = X₂ / olje := by
  subst h hv
  exact ⟨rfl, by field_simp⟩

example := adicija_na_dvojne_vezi 3 2 6 6 (by norm_num) (by norm_num) (by norm_num)

end Evklid.Generatorji.KemFormule
