/-
vir: content/lessons/FIZ-SS-2/elektricno-polje-in-prevodniki.md
sha256: fd3798b686cd8efbc32d16ca4e2f44aa2aae645690b236655acab03a97899c96
Model: naboji (As), dolžine (m), jakost polja (N/As = V/m), napetost (V), delo (J) so realna števila, enote so izpuščene. Ravnina je
ℝ × ℝ; polje točkastega naboja q v točki A je v točki P vektor `polje K q A P` = K·q·(P − A)/r³ s K = 1/(4πε₀) (Coulombov zakon,
naravni zakon), v računih K = 9,0·10⁹ (`K9`); velikost vektorja je `jakost`. Superpozicija (seštevanje vektorjev) je izpeljana iz
seštevanja sil. Polje razsežne enakomerno nabite plošče na x = x₀ je `plosca` = e/(2ε₀S) stran od plošče; velikost e/(2ε₀S) je izpeljana iz
privzetka lekcije, da gre e/ε₀ silnic skozi ploščino 2S. »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta.
Ni v Leanu: da zakoni veljajo za resnična telesa, prosti elektroni, influenca, polarizacija, elektroskop, Faradayeva kletka (izkustvo; dokazano
je le, da sila nič na nosilce naboja pomeni E = 0 in da brez polja ni napetosti); simetrija polja plošče in da je polje homogeno
(privzeto v `plosca`); naboj samo na površini; da so silnice radialne kot risba; besedila nalog in vprašanja (podatki so v
izrekih); analogiji s kadjo in stropom; risbe, simulaciji; tabela oznak na koncu.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_2.ElektricnoPoljeInPrevodniki

open Real

/-- Računska vrednost 1/(4πε₀) iz lekcije: 9,0·10⁹ N m²/(As)². -/
noncomputable def K9 : ℝ := 9.0 * 10 ^ 9

/-- Influenčna konstanta 8,85·10⁻¹² As/(V m). -/
noncomputable def eps0 : ℝ := 8.85 * 10 ^ (-12 : ℤ)

/-- Razdalja med točkama ravnine. -/
noncomputable def razdalja (A P : ℝ × ℝ) : ℝ := √((P.1 - A.1) ^ 2 + (P.2 - A.2) ^ 2)

/-- Velikost vektorja v ravnini. -/
noncomputable def jakost (E : ℝ × ℝ) : ℝ := √(E.1 ^ 2 + E.2 ^ 2)

/-- Polje točkastega naboja q v točki A, merjeno v točki P: K·q·(P − A)/r³. -/
noncomputable def polje (K q : ℝ) (A P : ℝ × ℝ) : ℝ × ℝ :=
  (K * q * (P.1 - A.1) / razdalja A P ^ 3, K * q * (P.2 - A.2) / razdalja A P ^ 3)

/-- Polje razsežne nabite plošče na x = x₀ (naboj e, ploščina S) v smeri x: stran od pozitivne plošče na obeh straneh. -/
noncomputable def plosca (ε S e x₀ x : ℝ) : ℝ := e / (2 * ε * S) * Real.sign (x - x₀)

/-- Razdalja iz vsote kvadratov.
pomozno -/
theorem razd {A P : ℝ × ℝ} {c : ℝ} (hc : 0 ≤ c) (h : (P.1 - A.1) ^ 2 + (P.2 - A.2) ^ 2 = c ^ 2) : razdalja A P = c := by
  rw [razdalja, h, Real.sqrt_sq hc]

/-- Velikost iz vsote kvadratov.
pomozno -/
theorem jak {E : ℝ × ℝ} {c : ℝ} (hc : 0 ≤ c) (h : E.1 ^ 2 + E.2 ^ 2 = c ^ 2) : jakost E = c := by
  rw [jakost, h, Real.sqrt_sq hc]

/-- Polje pri znani razdalji.
pomozno -/
theorem polje_r {K q r : ℝ} {A P : ℝ × ℝ} (h : razdalja A P = r) :
    polje K q A P = (K * q * (P.1 - A.1) / r ^ 3, K * q * (P.2 - A.2) / r ^ 3) := by rw [polje, h]

/-- Velikost polja točkastega naboja je K·|q|/r².
pomozno -/
theorem jakost_polja (K q : ℝ) (A P : ℝ × ℝ) (hK : 0 < K) (hr : 0 < razdalja A P) :
    jakost (polje K q A P) = K * (|q| / razdalja A P ^ 2) := by
  have hs : (P.1 - A.1) ^ 2 + (P.2 - A.2) ^ 2 = razdalja A P ^ 2 := (Real.sq_sqrt (by positivity)).symm
  refine jak (by positivity) ?_
  rw [polje]
  generalize razdalja A P = r at *
  have e1 : (K * q * (P.1 - A.1) / r ^ 3) ^ 2 + (K * q * (P.2 - A.2) / r ^ 3) ^ 2 =
      (K * q) ^ 2 * ((P.1 - A.1) ^ 2 + (P.2 - A.2) ^ 2) / r ^ 6 := by ring
  have e2 : (K * (|q| / r ^ 2)) ^ 2 = K ^ 2 * |q| ^ 2 / r ^ 4 := by ring
  rw [e1, e2, hs, sq_abs]
  field_simp

/-! ## Razlaga 1: točka M -/

/-- Razlaga 1: naboj 4 nAs, točka M je 3 cm stran.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#tocka-m-vstavi
besedilo: »$$E_1 = 9{,}0 \cdot 10^9 \cdot \frac{4 \cdot 10^{-9}}{0{,}03^2}\,\mathrm{N/As}$$« -/
theorem tocka_m_vstavi : jakost (polje K9 (4 * 10 ^ (-9 : ℤ)) (-0.03, 0) (0, 0)) =
    9.0 * 10 ^ 9 * (4 * 10 ^ (-9 : ℤ) / 0.03 ^ 2) := by
  have h : razdalja (-0.03, 0) (0, 0) = 0.03 := razd (by norm_num) (by norm_num)
  rw [jakost_polja _ _ _ _ (by norm_num [K9]) (by rw [h]; norm_num), h, abs_of_pos (by norm_num), K9]

/-- Razlaga 1: vrednost jakosti v M, polje E₁ kaže v +x (proti e₂).
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#tocka-m-izid
besedilo: »$$E_1 = 4 \cdot 10^4\,\mathrm{N/As}$$« -/
theorem tocka_m_izid : (9.0 * 10 ^ 9 * (4 * 10 ^ (-9 : ℤ) / 0.03 ^ 2) : ℝ) = 4 * 10 ^ 4 ∧
    polje K9 (4 * 10 ^ (-9 : ℤ)) (-0.03, 0) (0, 0) = (4 * 10 ^ 4, 0) := by
  have h : razdalja (-0.03, 0) (0, 0) = 0.03 := razd (by norm_num) (by norm_num)
  refine ⟨by norm_num, ?_⟩
  rw [polje_r h]
  ext <;> norm_num [K9]

/-- Razlaga 1: e₁ = +4 nAs v (−3 cm; 0), e₂ = −4 nAs v (3 cm; 0): vsota polj v M je 8·10⁴ v smeri +x (od e₁ proti e₂).
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#tocka-m-vsota
besedilo: »polje pozitivnega naboja kaže stran od njega, proti $e_2$; polje negativnega kaže proti njemu, spet proti $e_2$. Puščici se seštejeta, zato je v M jakost $8 \cdot 10^4\,\mathrm{N/As}$, od pozitivnega proti negativnemu naboju.« -/
theorem tocka_m_vsota : polje K9 (4 * 10 ^ (-9 : ℤ)) (-0.03, 0) (0, 0) = (4 * 10 ^ 4, 0) ∧
    polje K9 (-(4 * 10 ^ (-9 : ℤ))) (0.03, 0) (0, 0) = (4 * 10 ^ 4, 0) ∧
    polje K9 (4 * 10 ^ (-9 : ℤ)) (-0.03, 0) (0, 0) + polje K9 (-(4 * 10 ^ (-9 : ℤ))) (0.03, 0) (0, 0) = (8 * 10 ^ 4, 0) := by
  have h : razdalja (0.03, 0) (0, 0) = 0.03 := razd (by norm_num) (by norm_num)
  have h2 : polje K9 (-(4 * 10 ^ (-9 : ℤ))) (0.03, 0) (0, 0) = (4 * 10 ^ 4, 0) := by
    rw [polje_r h]
    ext <;> norm_num [K9]
  refine ⟨tocka_m_izid.2, h2, ?_⟩
  rw [tocka_m_izid.2, h2]
  ext <;> norm_num

/-- Premisli: oba naboja +4 nAs: polji (4·10⁴, 0) in (−4·10⁴, 0) se izničita.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#tocka-m-enaka
besedilo: »Nič. Vsak naboj še vedno da $4 \cdot 10^4\,\mathrm{N/As}$, a polje drugega zdaj kaže stran od njega, proti $e_1$. Puščici sta enako dolgi in nasprotni, zato se izničita.« -/
theorem tocka_m_enaka : polje K9 (4 * 10 ^ (-9 : ℤ)) (0.03, 0) (0, 0) = (-(4 * 10 ^ 4), 0) ∧
    polje K9 (4 * 10 ^ (-9 : ℤ)) (-0.03, 0) (0, 0) + polje K9 (4 * 10 ^ (-9 : ℤ)) (0.03, 0) (0, 0) = 0 := by
  have h : razdalja (0.03, 0) (0, 0) = 0.03 := razd (by norm_num) (by norm_num)
  have h2 : polje K9 (4 * 10 ^ (-9 : ℤ)) (0.03, 0) (0, 0) = (-(4 * 10 ^ 4), 0) := by
    rw [polje_r h]
    ext <;> norm_num [K9]
  refine ⟨h2, ?_⟩
  rw [tocka_m_izid.2, h2]
  ext <;> norm_num

/-! ## Razlaga 2: superpozicija -/

/-- Razlaga 2: sile na preizkusni naboj q ≠ 0 se seštevajo kot vektorji (F = ΣFᵢ, Fᵢ = q·Eᵢ, F = q·E), zato E = ΣEᵢ.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#superpozicija
besedilo: »$$\vec{E} = \vec{E}_1 + \vec{E}_2 + \ldots$$« -/
theorem superpozicija {n : ℕ} (q : ℝ) (F E : ℝ × ℝ) (Fi Ei : Fin n → ℝ × ℝ) (hq : q ≠ 0) (hi : ∀ i, Fi i = q • Ei i)
    (hF : F = ∑ i, Fi i) (hE : F = q • E) : E = ∑ i, Ei i := by
  refine smul_right_injective _ hq ?_
  simp only
  rw [← hE, hF, Finset.smul_sum]
  exact Finset.sum_congr rfl fun i _ => hi i

example := superpozicija (n := 2) (q := 2) (F := (6, 0)) (E := (3, 0)) (Fi := fun _ => (3, 0)) (Ei := fun _ => (3 / 2, 0))
  (hq := by norm_num) (hi := fun _ => by norm_num) (hF := by norm_num) (hE := by norm_num)

/-- Razlaga 2, korak 1: velikost prispevka naboja velikosti |q| na razdalji r > 0.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#velikost-prispevka
besedilo: »velikost vsakega prispevka: $E_i = e_i/(4\pi\varepsilon_0 r_i^2)$;« -/
theorem velikost_prispevka (ε q : ℝ) (A P : ℝ × ℝ) (hε : 0 < ε) (hr : 0 < razdalja A P) :
    jakost (polje (1 / (4 * π * ε)) q A P) = |q| / (4 * π * ε * razdalja A P ^ 2) := by
  have hpi := Real.pi_pos
  rw [jakost_polja _ _ _ _ (by positivity) hr, div_mul_div_comm, one_mul]

example := velikost_prispevka 1 1 (0, 0) (1, 0) one_pos (by rw [razd (c := 1) (by norm_num) (by norm_num)]; norm_num)

/-- Razlaga 2, korak 2: polje v P je večkratnik vektorja P − A: pozitiven pri q > 0 (stran od naboja), negativen pri q < 0.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#smer-prispevka
besedilo: »smer: stran od pozitivnega, proti negativnemu naboju;« -/
theorem smer_prispevka (K q : ℝ) (A P : ℝ × ℝ) (hK : 0 < K) (hr : 0 < razdalja A P) :
    ∃ k : ℝ, polje K q A P = k • (P - A) ∧ (0 < q → 0 < k) ∧ (q < 0 → k < 0) := by
  refine ⟨K * q / razdalja A P ^ 3, ?_, fun h => by positivity, fun h => ?_⟩
  · ext <;> simp only [polje, Prod.smul_fst, Prod.smul_snd, Prod.fst_sub, Prod.snd_sub, smul_eq_mul] <;> ring
  · exact div_neg_of_neg_of_pos (mul_neg_of_pos_of_neg hK h) (by positivity)

example := smer_prispevka 1 1 (0, 0) (1, 0) one_pos (by rw [razd (c := 1) (by norm_num) (by norm_num)]; norm_num)

/-- Razlaga 2, korak 5 (tudi v Primerih 2, 4 in Povzetku): velikost (evklidska norma) vektorja s komponentama E_x, E_y.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#pitagora
besedilo: »$$E = \sqrt{E_x^2 + E_y^2}$$« -/
theorem pitagora (E : EuclideanSpace ℝ (Fin 2)) : ‖E‖ = √(E 0 ^ 2 + E 1 ^ 2) ∧ ‖E‖ = jakost (E 0, E 1) := by
  have h : ‖E‖ = √(E 0 ^ 2 + E 1 ^ 2) := by
    rw [EuclideanSpace.norm_eq, Fin.sum_univ_two, Real.norm_eq_abs, Real.norm_eq_abs, sq_abs, sq_abs]
  exact ⟨h, h⟩

/-! ## Razlaga 3: nabita plošča -/

/-- Razlaga 3: jakost je gostota silnic; skozi ploščino 2S gre e/ε₀ silnic, zato E·2S = e/ε₀.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#polje-plosce
besedilo: »$$E = \frac{e}{2\varepsilon_0 S}$$« -/
theorem polje_plosce (E e ε S : ℝ) (hε : 0 < ε) (hS : 0 < S) (h : E * (2 * S) = e / ε) : E = e / (2 * ε * S) := by
  rw [eq_div_iff (by positivity)]
  rw [eq_div_iff hε.ne'] at h
  linarith

example := polje_plosce 1 2 1 1 one_pos one_pos (by norm_num)

/-- Razlaga 3: velikost polja plošče je na obeh straneh in na vsaki razdalji (x ≠ x₀) ista.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#brez-razdalje
besedilo: »Razdalje v formuli ni: vzporedne silnice se ne razmikajo, zato polje ne slabi« -/
theorem brez_razdalje (ε S e x₀ x : ℝ) (hε : 0 < ε) (hS : 0 < S) (he : 0 < e) (hx : x ≠ x₀) :
    |plosca ε S e x₀ x| = e / (2 * ε * S) := by
  have h : 0 < e / (2 * ε * S) := by positivity
  rcases lt_or_gt_of_ne hx with a | a
  · rw [plosca, Real.sign_of_neg (by linarith), mul_neg_one, abs_neg, abs_of_pos h]
  · rw [plosca, Real.sign_of_pos (by linarith), mul_one, abs_of_pos h]

example := brez_razdalje 1 1 1 0 5 one_pos one_pos one_pos (by norm_num)

/-- Razlaga 3: plošči +e (na 0) in −e (na d > 0): med njima e/(ε₀S), zunaj 0.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#dve-plosci
besedilo: »Med ploščama kažeta v isto smer in se seštejeta v $e/(\varepsilon_0 S)$, formulo kondenzatorja. Zunaj sta nasprotni in se izničita.« -/
theorem dve_plosci (ε S e d x : ℝ) (hd : 0 < d) :
    (0 < x → x < d → plosca ε S e 0 x + plosca ε S (-e) d x = e / (ε * S) ∧ plosca ε S e 0 x = plosca ε S (-e) d x) ∧
    (x < 0 ∨ d < x → plosca ε S e 0 x + plosca ε S (-e) d x = 0 ∧ plosca ε S e 0 x = -plosca ε S (-e) d x) := by
  have h2 : e / (2 * ε * S) = e / (ε * S) / 2 := by rw [div_div]; congr 1; ring
  refine ⟨fun h h' => ?_, fun h => ?_⟩
  · simp only [plosca, Real.sign_of_pos (show 0 < x - 0 by linarith), Real.sign_of_neg (show x - d < 0 by linarith), neg_div, h2]
    constructor <;> ring
  · rcases h with h | h
    · simp only [plosca, Real.sign_of_neg (show x - 0 < 0 by linarith), Real.sign_of_neg (show x - d < 0 by linarith), neg_div]
      constructor <;> ring
    · simp only [plosca, Real.sign_of_pos (show 0 < x - 0 by linarith), Real.sign_of_pos (show 0 < x - d by linarith), neg_div]
      constructor <;> ring

example := (dve_plosci 1 1 1 2 1 (by norm_num)).1 (by norm_num) (by norm_num)
example := (dve_plosci 1 1 1 2 3 (by norm_num)).2 (Or.inr (by norm_num))

/-! ## Razlaga 4: ekvipotencialne ploskve -/

/-- Razlaga 4: točki z enako napetostjo proti ničli (V₁ = V₂): med njima je U = V₁ − V₂ = 0 in delo e·U = 0.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#delo-po-ploskvi
besedilo: »Med dvema njenima točkama je napetost nič, zato polje pri premiku naboja po ploskvi ne opravi dela: $A_e = eU = 0$.« -/
theorem delo_po_ploskvi (V₁ V₂ e U A : ℝ) (h : V₁ = V₂) (hU : U = V₁ - V₂) (hA : A = e * U) : U = 0 ∧ A = 0 := by
  have : U = 0 := by rw [hU, h, sub_self]
  exact ⟨this, by rw [hA, this, mul_zero]⟩

example := delo_po_ploskvi 6 6 2 0 0 rfl (by norm_num) (by norm_num)

/-- Razlaga 4: delo sile F pri (majhnem) premiku s je skalarni produkt; nič je za vse premike s po ploskvi (tangentni podprostor W)
natanko tedaj, ko je F pravokotna na ploskev.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#pravokotnost
besedilo: »delo je nič le, če je sila pravokotna na vsak premik po ploskvi. Zato so **silnice povsod pravokotne na ekvipotencialne ploskve.**« -/
theorem pravokotnost (F : EuclideanSpace ℝ (Fin 3)) (W : Submodule ℝ (EuclideanSpace ℝ (Fin 3))) :
    (∀ s ∈ W, inner ℝ s F = 0) ↔ F ∈ Wᗮ := (Submodule.mem_orthogonal W F).symm

example := (pravokotnost (EuclideanSpace.single 2 1) (Submodule.span ℝ {EuclideanSpace.single 0 1})).1 (fun s hs => by
  obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 hs; simp [inner_smul_left, EuclideanSpace.inner_single_left])

/-- Razlaga 4: v homogenem polju (E ≠ 0) velja ΔU = E·Δx, zato so ploskve pri enakih korakih napetosti enako razmaknjene.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#enak-razmik
besedilo: »Ker je $U = Ed$, so pri enakih korakih napetosti enako razmaknjene.« -/
theorem enak_razmik (E dU : ℝ) (x : ℕ → ℝ) (hE : E ≠ 0) (h : ∀ n, dU = E * (x (n + 1) - x n)) (n m : ℕ) :
    x (n + 1) - x n = dU / E ∧ x (n + 1) - x n = x (m + 1) - x m := by
  have : ∀ n, x (n + 1) - x n = dU / E := fun n => by rw [h n, mul_div_cancel_left₀ _ hE]
  exact ⟨this n, by rw [this, this]⟩

example := enak_razmik 300 3 (fun n => n * 0.01) (by norm_num) (fun n => by push_cast; ring) 0 5

/-- Razlaga 4: bliže naboju (r₁ < r₂) je polje K·q/r² močnejše, zato je razdalja Δr za isti korak U = E·Δr krajša.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#gostejse-krogle
besedilo: »Blizu naboja so krogle gostejše: polje je tam močnejše, zato isti korak napetosti $U \approx E\,\Delta r$ dosežeš na krajši razdalji.« -/
theorem gostejse_krogle (K q U r₁ r₂ d₁ d₂ : ℝ) (hk : 0 < K * q) (hU : 0 < U) (h₁ : 0 < r₁) (h : r₁ < r₂)
    (e₁ : U = K * q / r₁ ^ 2 * d₁) (e₂ : U = K * q / r₂ ^ 2 * d₂) : K * q / r₂ ^ 2 < K * q / r₁ ^ 2 ∧ d₁ < d₂ := by
  have hs : r₁ ^ 2 < r₂ ^ 2 := pow_lt_pow_left₀ h h₁.le two_ne_zero
  have a : K * q / r₂ ^ 2 < K * q / r₁ ^ 2 := div_lt_div_of_pos_left hk (by positivity) hs
  have p₂ : 0 < K * q / r₂ ^ 2 := div_pos hk (by have := h₁.trans h; positivity)
  have hd : 0 < d₂ := pos_of_mul_pos_right (e₂ ▸ hU) p₂.le
  refine ⟨a, ?_⟩
  by_contra hc
  have := mul_lt_mul_of_pos_right a hd
  have := mul_le_mul_of_nonneg_left (not_lt.mp hc) (p₂.trans a).le
  linarith

example := gostejse_krogle 1 1 1 1 2 1 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Razlaga 6: prevodnik v ravnovesju -/

/-- Razlaga 6: v ravnovesju na elektron (naboj −e₀ ≠ 0) ne deluje sila −e₀·(E_z + E_i), zato se zunanje in inducirano polje izničita.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#polji-se-iznicita
besedilo: »Elektroni tečejo, dokler se polji ne izničita, sicer bi nanje še delovala sila.« -/
theorem polji_se_iznicita (e₀ : ℝ) (Ez Ei : ℝ × ℝ) (he : e₀ ≠ 0) : (-e₀) • (Ez + Ei) = 0 ↔ Ei = -Ez := by
  rw [smul_eq_zero_iff_right (neg_ne_zero.mpr he), add_eq_zero_iff_neg_eq, eq_comm]

example := polji_se_iznicita 1 (1, 0) (-1, 0) one_ne_zero

/-- Razlaga 6: če v nobeni točki notranjosti na proste elektrone (−e₀) ne deluje sila, je tam povsod E = 0.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#notranjost
besedilo: »**v notranjosti prevodnika je $E = 0$;**« -/
theorem notranjost (E : ℝ × ℝ × ℝ → ℝ × ℝ × ℝ) (V : Set (ℝ × ℝ × ℝ)) (e₀ : ℝ) (he : e₀ ≠ 0)
    (h : ∀ p ∈ V, (-e₀) • E p = 0) : ∀ p ∈ V, E p = 0 :=
  fun p hp => (smul_eq_zero_iff_right (neg_ne_zero.mpr he)).mp (h p hp)

example := notranjost (fun _ => 0) Set.univ 1 one_ne_zero (fun _ _ => smul_zero _)

/-- Razlaga 6: vzdolž poti po prevodniku je odvod napetosti proti ničli −E = 0, zato imata vsaki točki enako vrednost.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#ni-napetosti
besedilo: »med dvema točkama prevodnika ni napetosti« -/
theorem ni_napetosti (V E : ℝ → ℝ) (h : ∀ s, HasDerivAt V (-E s) s) (h0 : ∀ s, E s = 0) (a b : ℝ) : V a - V b = 0 := by
  have hd : ∀ s, HasDerivAt V 0 s := fun s => by simpa [h0 s] using h s
  exact sub_eq_zero.mpr (is_const_of_deriv_eq_zero (fun s => (hd s).differentiableAt) (fun s => (hd s).deriv) a b)

example := ni_napetosti (fun _ => 5) (fun _ => 0) (fun s => (hasDerivAt_const s (5 : ℝ)).congr_deriv (by norm_num))
  (fun _ => rfl) 1 2

/-! ## Primer 1 -/

/-- Primer 1, zakon: sila na preizkusni naboj q ≠ 0 je F = e·q/(4πε₀r²), jakost je E = F/q.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer1-zakon
besedilo: »$$E_i = \frac{e_i}{4\pi\varepsilon_0 r_i^2}$$« -/
theorem primer1_zakon (ε e q r F E : ℝ) (hq : q ≠ 0) (hF : F = e * q / (4 * π * ε * r ^ 2)) (hE : E = F / q) :
    E = e / (4 * π * ε * r ^ 2) := by
  rw [hE, hF, div_div, mul_comm e q, mul_comm _ q, mul_div_mul_left _ _ hq]

example := primer1_zakon 1 1 1 1 _ _ one_ne_zero rfl rfl

/-- Primer 1: na zveznici (vse točke na osi x) je E_x vsota komponent, navpične komponente ni, jakost je |E_x|.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer1-zveznica
besedilo: »Na zveznici: $E_x = E_{1x} + E_{2x}$« -/
theorem primer1_zveznica (K q₁ q₂ a b x : ℝ) :
    let E := polje K q₁ (a, 0) (x, 0) + polje K q₂ (b, 0) (x, 0)
    E.1 = (polje K q₁ (a, 0) (x, 0)).1 + (polje K q₂ (b, 0) (x, 0)).1 ∧ E.2 = 0 ∧ jakost E = |E.1| := by
  intro E
  have h : E.2 = 0 := by simp [E, polje]
  refine ⟨rfl, h, ?_⟩
  rw [jakost, h, zero_pow two_ne_zero, add_zero, Real.sqrt_sq_eq_abs]

/-- Primer 1, korak 1: A = (0; 0), B = (0,10; 0), P = (0,15; 0), v metrih.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer1-razdalji
besedilo: »Razdalji do P: $r_1 = 0{,}15\,\mathrm{m}$ (to je $10\,\mathrm{cm} + 5\,\mathrm{cm}$) in $r_2 = 0{,}05\,\mathrm{m}$.« -/
theorem primer1_razdalji (cm : ℝ) (h : cm = 0.01) : razdalja (0, 0) (0.15, 0) = 0.15 ∧ 10 * cm + 5 * cm = 0.15 ∧
    razdalja (0.10, 0) (0.15, 0) = 0.05 := by
  subst h
  exact ⟨razd (by norm_num) (by norm_num), by norm_num, razd (by norm_num) (by norm_num)⟩

example := primer1_razdalji _ rfl

/-- Primer 1, korak 2: polje naboja 8 nAs na 0,15 m.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer1-e1-vstavi
besedilo: »$$E_1 = 9{,}0 \cdot 10^9 \cdot \frac{8 \cdot 10^{-9}}{0{,}15^2}$$« -/
theorem primer1_e1_vstavi : jakost (polje K9 (8 * 10 ^ (-9 : ℤ)) (0, 0) (0.15, 0)) =
    9.0 * 10 ^ 9 * (8 * 10 ^ (-9 : ℤ) / 0.15 ^ 2) := by
  have h := (primer1_razdalji _ rfl).1
  rw [jakost_polja _ _ _ _ (by norm_num [K9]) (by rw [h]; norm_num), h, abs_of_pos (by norm_num), K9]

/-- Primer 1, korak 2: vrednost in smer (+x, v desno).
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer1-e1
besedilo: »$$E_1 = 3200\,\mathrm{N/As}$$« -/
theorem primer1_e1 : (9.0 * 10 ^ 9 * (8 * 10 ^ (-9 : ℤ) / 0.15 ^ 2) : ℝ) = 3200 ∧
    polje K9 (8 * 10 ^ (-9 : ℤ)) (0, 0) (0.15, 0) = (3200, 0) := by
  refine ⟨by norm_num, ?_⟩
  rw [polje_r (primer1_razdalji _ rfl).1]
  ext <;> norm_num [K9]

/-- Primer 1, korak 3: polje naboja −2 nAs na 0,05 m.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer1-e2-vstavi
besedilo: »$$E_2 = 9{,}0 \cdot 10^9 \cdot \frac{2 \cdot 10^{-9}}{0{,}05^2}$$« -/
theorem primer1_e2_vstavi : jakost (polje K9 (-(2 * 10 ^ (-9 : ℤ))) (0.10, 0) (0.15, 0)) =
    9.0 * 10 ^ 9 * (2 * 10 ^ (-9 : ℤ) / 0.05 ^ 2) := by
  have h := (primer1_razdalji _ rfl).2.2
  rw [jakost_polja _ _ _ _ (by norm_num [K9]) (by rw [h]; norm_num), h, abs_neg, abs_of_pos (by norm_num), K9]

/-- Primer 1, korak 3: vrednost in smer (−x, v levo).
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer1-e2
besedilo: »$$E_2 = 7200\,\mathrm{N/As}$$« -/
theorem primer1_e2 : (9.0 * 10 ^ 9 * (2 * 10 ^ (-9 : ℤ) / 0.05 ^ 2) : ℝ) = 7200 ∧
    polje K9 (-(2 * 10 ^ (-9 : ℤ))) (0.10, 0) (0.15, 0) = (-7200, 0) := by
  refine ⟨by norm_num, ?_⟩
  rw [polje_r (primer1_razdalji _ rfl).2.2]
  ext <;> norm_num [K9]

/-- Primer 1, korak 4: vsota komponent s predznaki.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer1-vsota
besedilo: »Os $x$ v desno, seštejemo s predznaki: $E_x = 3200 - 7200 = -4000$, v $\mathrm{N/As}$.« -/
theorem primer1_vsota : (polje K9 (8 * 10 ^ (-9 : ℤ)) (0, 0) (0.15, 0) +
      polje K9 (-(2 * 10 ^ (-9 : ℤ))) (0.10, 0) (0.15, 0)).1 = 3200 - 7200 ∧ (3200 - 7200 : ℝ) = -4000 := by
  refine ⟨?_, by norm_num⟩
  rw [primer1_e1.2, primer1_e2.2, Prod.mk_add_mk]; norm_num

/-- Primer 1, odgovor: jakost 4,0·10³ v smeri −x; 2 je štirikrat manj od 8, polje bližjega je kljub temu večje.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer1-odgovor
besedilo: »Odgovor: v P je $4{,}0 \cdot 10^3\,\mathrm{N/As}$, v levo, proti nabojema. Prevlada bližji B, čeprav ima štirikrat manjši naboj, ker razdalja nastopa s kvadratom.« -/
theorem primer1_odgovor : polje K9 (8 * 10 ^ (-9 : ℤ)) (0, 0) (0.15, 0) +
      polje K9 (-(2 * 10 ^ (-9 : ℤ))) (0.10, 0) (0.15, 0) = (-(4.0 * 10 ^ 3), 0) ∧
    jakost (-(4.0 * 10 ^ 3), 0) = 4.0 * 10 ^ 3 ∧ (8 : ℝ) = 4 * 2 ∧
    ∀ K q r₁ r₂ : ℝ, 0 < K → 0 < q → 0 < r₂ → 2 * r₂ < r₁ → K * (4 * q / r₁ ^ 2) < K * (q / r₂ ^ 2) := by
  refine ⟨?_, jak (by norm_num) (by norm_num), by norm_num, fun K q r₁ r₂ hK hq h₂ h => ?_⟩
  · rw [primer1_e1.2, primer1_e2.2, Prod.mk_add_mk]; norm_num
  · refine mul_lt_mul_of_pos_left ?_ hK
    have h₁ : 0 < r₁ := by linarith
    rw [div_lt_div_iff₀ (by positivity) (by positivity)]
    have : (2 * r₂) ^ 2 < r₁ ^ 2 := pow_lt_pow_left₀ h (by positivity) two_ne_zero
    nlinarith

example := primer1_odgovor.2.2.2 9 2 0.15 0.05 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 2 -/

/-- Primer 2, obrazec: A = (−a/2; 0), B = (a/2; 0), P = (0; h): obe razdalji sta √((a/2)² + h²).
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer2-razdalja
besedilo: »$$r = \sqrt{(\overline{AB}/2)^2 + h^2}$$« -/
theorem primer2_razdalja (a h : ℝ) : razdalja (-(a / 2), 0) (0, h) = √((a / 2) ^ 2 + h ^ 2) ∧
    razdalja (a / 2, 0) (0, h) = √((a / 2) ^ 2 + h ^ 2) := by
  constructor <;> rw [razdalja] <;> congr 1 <;> ring

/-- Primer 2, obrazec: jakost je gostota silnic; e/ε₀ silnic gre skozi kroglo s površino 4πr² (r > 0).
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer2-jakost
besedilo: »$$E_i = \frac{e_i}{4\pi\varepsilon_0 r^2}$$« -/
theorem primer2_jakost (E e ε r : ℝ) (hε : 0 < ε) (hr : 0 < r) (h : E * (4 * π * r ^ 2) = e / ε) :
    E = e / (4 * π * ε * r ^ 2) := by
  have hpi := Real.pi_pos
  rw [eq_div_iff hε.ne'] at h
  rw [eq_div_iff (by positivity)]; linarith

example := primer2_jakost (1 / (4 * π)) 1 1 1 one_pos one_pos (by have := Real.pi_pos; field_simp)

/-- Primer 2, korak 2: razdalja v centimetrih.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer2-pet
besedilo: »$$r = \sqrt{3^2 + 4^2}\,\mathrm{cm} = 5\,\mathrm{cm}$$« -/
theorem primer2_pet : √(3 ^ 2 + 4 ^ 2 : ℝ) = 5 ∧ razdalja (-3, 0) (0, 4) = 5 ∧ razdalja (3, 0) (0, 4) = 5 := by
  refine ⟨?_, razd (by norm_num) (by norm_num), razd (by norm_num) (by norm_num)⟩
  rw [show (3 ^ 2 + 4 ^ 2 : ℝ) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Razdalja med (−3 cm; 0) in (0; 4 cm), v metrih.
pomozno -/
theorem razdA : razdalja (-0.03, 0) (0, 0.04) = 0.05 := razd (by norm_num) (by norm_num)

/-- Razdalja med (3 cm; 0) in (0; 4 cm), v metrih.
pomozno -/
theorem razdB : razdalja (0.03, 0) (0, 0.04) = 0.05 := razd (by norm_num) (by norm_num)

/-- Primer 2, korak 3: enako velika naboja (|q₁| = |q₂|) na enakih razdaljah dasta enako jakost.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer2-enaki
besedilo: »Naboja sta enako velika in enako oddaljena, zato $E_1 = E_2$:« -/
theorem primer2_enaki (K q₁ q₂ : ℝ) (A B P : ℝ × ℝ) (hK : 0 < K) (hA : 0 < razdalja A P) (h : razdalja A P = razdalja B P)
    (hq : |q₁| = |q₂|) : jakost (polje K q₁ A P) = jakost (polje K q₂ B P) := by
  rw [jakost_polja K q₁ A P hK hA, jakost_polja K q₂ B P hK (h ▸ hA), h, hq]

example := primer2_enaki 1 4 (-4) (-0.03, 0) (0.03, 0) (0, 0.04) (by norm_num) (by rw [razdA]; norm_num)
  (by rw [razdA, razdB]) (by norm_num)

/-- Primer 2, korak 3: jakost polja naboja 4 nAs na 0,05 m.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer2-vstavi
besedilo: »$$E_1 = 9{,}0 \cdot 10^9 \cdot \frac{4 \cdot 10^{-9}}{0{,}05^2}$$« -/
theorem primer2_vstavi : jakost (polje K9 (4 * 10 ^ (-9 : ℤ)) (-0.03, 0) (0, 0.04)) =
    9.0 * 10 ^ 9 * (4 * 10 ^ (-9 : ℤ) / 0.05 ^ 2) := by
  rw [jakost_polja _ _ _ _ (by norm_num [K9]) (by rw [razdA]; norm_num), razdA, abs_of_pos (by norm_num), K9]

/-- Primer 2, korak 3: vrednost, enaka za oba naboja.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer2-izid
besedilo: »$$E_1 = 14400\,\mathrm{N/As}$$« -/
theorem primer2_izid : (9.0 * 10 ^ 9 * (4 * 10 ^ (-9 : ℤ) / 0.05 ^ 2) : ℝ) = 14400 ∧
    jakost (polje K9 (4 * 10 ^ (-9 : ℤ)) (-0.03, 0) (0, 0.04)) = 14400 := by
  have h : (9.0 * 10 ^ 9 * (4 * 10 ^ (-9 : ℤ) / 0.05 ^ 2) : ℝ) = 14400 := by norm_num
  exact ⟨h, primer2_vstavi.trans h⟩

/-- Primer 2, korak 4: komponenti E₁ sta deleža 3/5 in 4/5 velikosti.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer2-e1
besedilo: »$E_1$ kaže od A proti P: na $5\,\mathrm{cm}$ poti $3\,\mathrm{cm}$ desno in $4\,\mathrm{cm}$ gor, zato deleža $3/5$ in $4/5$: $E_{1x} = 14400 \cdot 0{,}6 = 8640$, $E_{1y} = 14400 \cdot 0{,}8 = 11520$, v $\mathrm{N/As}$.« -/
theorem primer2_e1 : (3 / 5 : ℝ) = 0.6 ∧ (4 / 5 : ℝ) = 0.8 ∧
    polje K9 (4 * 10 ^ (-9 : ℤ)) (-0.03, 0) (0, 0.04) = (14400 * 0.6, 14400 * 0.8) ∧ (14400 * 0.6 : ℝ) = 8640 ∧
    (14400 * 0.8 : ℝ) = 11520 := by
  refine ⟨by norm_num, by norm_num, ?_, by norm_num, by norm_num⟩
  rw [polje_r razdA]
  ext <;> norm_num [K9]

/-- Primer 2, korak 5: komponenti polja negativnega naboja (proti B).
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer2-e2
besedilo: »$E_2$ kaže od P proti B, $3$ desno in $4$ dol: $E_{2x} = 8640\,\mathrm{N/As}$, $E_{2y} = -11520\,\mathrm{N/As}$.« -/
theorem primer2_e2 : polje K9 (-(4 * 10 ^ (-9 : ℤ))) (0.03, 0) (0, 0.04) = (8640, -11520) := by
  rw [polje_r razdB]
  ext <;> norm_num [K9]

/-- Primer 2, korak 6: vsota polj in njena velikost.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer2-vsota
besedilo: »Vsota: $E_x = 8640 + 8640 = 17280$, $E_y = 11520 - 11520 = 0$, zato $E = 17280\,\mathrm{N/As}$.« -/
theorem primer2_vsota : (8640 + 8640 : ℝ) = 17280 ∧ (11520 - 11520 : ℝ) = 0 ∧
    polje K9 (4 * 10 ^ (-9 : ℤ)) (-0.03, 0) (0, 0.04) + polje K9 (-(4 * 10 ^ (-9 : ℤ))) (0.03, 0) (0, 0.04) = (17280, 0) ∧
    jakost (17280, 0) = 17280 := by
  refine ⟨by norm_num, by norm_num, ?_, jak (by norm_num) (by norm_num)⟩
  rw [primer2_e1.2.2.1, primer2_e2]
  ext <;> norm_num

/-- Primer 2, odgovor: 17280 ≈ 1,7·10⁴; smer +x, vzporedno z AB od A (+) proti B (−).
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer2-odgovor
besedilo: »Odgovor: jakost v P je približno $1{,}7 \cdot 10^4\,\mathrm{N/As}$, vzporedno z AB, od pozitivnega proti negativnemu naboju.« -/
theorem primer2_odgovor : ∃ E : ℝ × ℝ, E = polje K9 (4 * 10 ^ (-9 : ℤ)) (-0.03, 0) (0, 0.04) +
      polje K9 (-(4 * 10 ^ (-9 : ℤ))) (0.03, 0) (0, 0.04) ∧ |jakost E - 1.7 * 10 ^ 4| < 0.05 * 10 ^ 4 ∧
    ∃ k : ℝ, 0 < k ∧ E = k • (((0.03, 0) : ℝ × ℝ) - (-0.03, 0)) := by
  refine ⟨_, rfl, ?_, 288000, by norm_num, ?_⟩ <;> rw [primer2_vsota.2.2.1]
  · rw [primer2_vsota.2.2.2, abs_lt]; norm_num
  · ext <;> norm_num

/-! ## Primer 3 -/

/-- Primer 3, obrazca: med plastema +e in −e v razmiku d je polje e/(ε₀S); delo na naboju q ≠ 0 pri premiku za d je q·E·d,
napetost U = A/q = E·d.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer3-obrazca
besedilo: »Med plastema $E = e/(\varepsilon_0 S)$, napetost $U = E d$.« -/
theorem primer3_obrazca (ε S e d x q U A E : ℝ) (h0 : 0 < x) (hx : x < d) (hq : q ≠ 0)
    (hE : E = plosca ε S e 0 x + plosca ε S (-e) d x) (hA : A = q * E * d) (hU : U = A / q) :
    E = e / (ε * S) ∧ U = E * d := by
  refine ⟨hE.trans ((dve_plosci ε S e d x (h0.trans hx)).1 h0 hx).1, ?_⟩
  rw [hU, hA, mul_assoc, mul_div_cancel_left₀ _ hq]

example := primer3_obrazca 1 1 1 2 1 1 _ _ _ (by norm_num) (by norm_num) one_ne_zero rfl rfl rfl

/-- Primer 3, obrazec za eno plast: |E| v vsaki točki zunaj plasti (naboj e > 0 na ploščini a·b).
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer3-ena
besedilo: »$$E_1 = \frac{e}{2\varepsilon_0 S}$$« -/
theorem primer3_ena (ε a b e x : ℝ) (hε : 0 < ε) (ha : 0 < a) (hb : 0 < b) (he : 0 < e) (hx : x ≠ 0) :
    |plosca ε (a * b) e 0 x| = e / (2 * ε * (a * b)) :=
  brez_razdalje ε (a * b) e 0 x hε (mul_pos ha hb) he hx

example := primer3_ena 1 2 1.5 1 0.1 one_pos (by norm_num) (by norm_num) one_pos (by norm_num)

/-- Primer 3, korak 1: ploščina folije.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer3-ploscina
besedilo: »Ploščina: $S = 2{,}0\,\mathrm{m} \cdot 1{,}5\,\mathrm{m} = 3{,}0\,\mathrm{m^2}$.« -/
theorem primer3_ploscina (a b S : ℝ) (ha : a = 2.0) (hb : b = 1.5) (hS : S = a * b) : S = 2.0 * 1.5 ∧ (2.0 * 1.5 : ℝ) = 3.0 := by
  subst hS ha hb; norm_num

example := primer3_ploscina _ _ _ rfl rfl rfl

/-- Primer 3, korak 2: vstavljeni podatki 5,0·10⁻⁷ As in 3,0 m².
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer3-vstavi
besedilo: »$$E_1 = \frac{5{,}0 \cdot 10^{-7}}{2 \cdot 8{,}85 \cdot 10^{-12} \cdot 3{,}0}$$« -/
theorem primer3_vstavi (x : ℝ) (hx : x ≠ 0) : |plosca eps0 3.0 (5.0 * 10 ^ (-7 : ℤ)) 0 x| =
    5.0 * 10 ^ (-7 : ℤ) / (2 * (8.85 * 10 ^ (-12 : ℤ)) * 3.0) :=
  brez_razdalje _ _ _ _ _ (by norm_num [eps0]) (by norm_num) (by norm_num) hx

example := primer3_vstavi 0.1 (by norm_num)

/-- Primer 3, korak 2: zaokrožena vrednost.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer3-izid
besedilo: »$$E_1 \approx 9{,}4 \cdot 10^3\,\mathrm{V/m}$$« -/
theorem primer3_izid : |(5.0 * 10 ^ (-7 : ℤ) / (2 * (8.85 * 10 ^ (-12 : ℤ)) * 3.0) : ℝ) - 9.4 * 10 ^ 3| < 0.05 * 10 ^ 3 := by
  rw [abs_lt]; norm_num

/-- Primer 3, korak 3: med plastema je polje dvakratnik E₁ in ≈ 1,88·10⁴; zunaj je 0.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer3-skupaj
besedilo: »Plasti skupaj: med njima se polji seštejeta, $E = 2E_1 \approx 1{,}88 \cdot 10^4\,\mathrm{V/m}$; zunaj je $E = 0$.« -/
theorem primer3_skupaj (x d : ℝ) (hd : 0 < d) :
    (0 < x → x < d → plosca eps0 3.0 (5.0 * 10 ^ (-7 : ℤ)) 0 x + plosca eps0 3.0 (-(5.0 * 10 ^ (-7 : ℤ))) d x =
      2 * (5.0 * 10 ^ (-7 : ℤ) / (2 * (8.85 * 10 ^ (-12 : ℤ)) * 3.0))) ∧
    |2 * (5.0 * 10 ^ (-7 : ℤ) / (2 * (8.85 * 10 ^ (-12 : ℤ)) * 3.0)) - (1.88 * 10 ^ 4 : ℝ)| < 0.005 * 10 ^ 4 ∧
    (x < 0 ∨ d < x → plosca eps0 3.0 (5.0 * 10 ^ (-7 : ℤ)) 0 x + plosca eps0 3.0 (-(5.0 * 10 ^ (-7 : ℤ))) d x = 0) := by
  refine ⟨fun h h' => ?_, by rw [abs_lt]; norm_num, fun h => ((dve_plosci _ _ _ d x hd).2 h).1⟩
  rw [((dve_plosci _ _ _ d x hd).1 h h').1, eps0]; norm_num

example := (primer3_skupaj 0.01 0.04 (by norm_num)).1 (by norm_num) (by norm_num)
example := (primer3_skupaj 1 0.04 (by norm_num)).2.2 (Or.inr (by norm_num))

/-- Primer 3, korak 4: 1,88·10⁴·0,040 = 752 ≈ 750 (na dve mesti); tudi z nezaokroženim poljem je napetost ≈ 750.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer3-napetost
besedilo: »$$U = 1{,}88 \cdot 10^4\,\mathrm{V/m} \cdot 0{,}040\,\mathrm{m}$$  $$U \approx 750\,\mathrm{V}$$« -/
theorem primer3_napetost : (1.88 * 10 ^ 4 * 0.040 : ℝ) = 752 ∧ |(752 : ℝ) - 750| < 5 ∧
    |5.0 * 10 ^ (-7 : ℤ) / (8.85 * 10 ^ (-12 : ℤ) * 3.0) * 0.040 - (750 : ℝ)| < 5 := by
  refine ⟨by norm_num, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num⟩

/-- Primer 3, korak 4 (vstavljanje): napetost je polje med plastema krat 0,040 m.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer3-napetost-vstavi
besedilo: »$$U = 1{,}88 \cdot 10^4\,\mathrm{V/m} \cdot 0{,}040\,\mathrm{m}$$« -/
theorem primer3_napetost_vstavi (U E : ℝ) (hE : |E - 1.88 * 10 ^ 4| < 0.005 * 10 ^ 4) (hU : U = E * 0.040) :
    |U - 1.88 * 10 ^ 4 * 0.040| < 2 := by
  rw [abs_lt] at hE ⊢
  constructor <;> linarith [hE.1, hE.2]

example := primer3_napetost_vstavi (18800 * 0.040) 18800 (by norm_num) rfl

/-- Primer 3, odgovor: vse štiri vrednosti (polje med plastema na dve mesti 1,9·10⁴).
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer3-odgovor
besedilo: »Odgovor: ena plast ima ob sredini okoli $9{,}4 \cdot 10^3\,\mathrm{V/m}$, med plastema okoli $1{,}9 \cdot 10^4\,\mathrm{V/m}$, zunaj nič, napetost okoli $750\,\mathrm{V}$.« -/
theorem primer3_odgovor (E₁ E U : ℝ) (h₁ : E₁ = 5.0 * 10 ^ (-7 : ℤ) / (2 * eps0 * 3.0)) (h : E = 5.0 * 10 ^ (-7 : ℤ) / (eps0 * 3.0))
    (hU : U = E * 0.040) : |E₁ - 9.4 * 10 ^ 3| < 0.05 * 10 ^ 3 ∧ |E - 1.9 * 10 ^ 4| < 0.05 * 10 ^ 4 ∧ |U - 750| < 5 ∧
    ∀ x : ℝ, x < 0 ∨ 0.040 < x → plosca eps0 3.0 (5.0 * 10 ^ (-7 : ℤ)) 0 x + plosca eps0 3.0 (-(5.0 * 10 ^ (-7 : ℤ))) 0.040 x = 0 := by
  subst h₁ hU h
  refine ⟨by rw [abs_lt]; norm_num [eps0], by rw [abs_lt]; norm_num [eps0], by rw [abs_lt]; norm_num [eps0], fun x hx => ?_⟩
  exact ((dve_plosci _ _ _ _ x (by norm_num)).2 hx).1

example := (primer3_odgovor _ _ _ rfl rfl rfl).2.2.2 1 (Or.inr (by norm_num))

/-! ## Primer 4 -/

/-- Primer 4, korak 1: polje prvega naboja je isto kot v Primeru 2, velikosti sta enaki.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer4-prvi
besedilo: »Kot v Primeru 2: $E_1 = E_2 = 14400\,\mathrm{N/As}$, $E_{1x} = 8640\,\mathrm{N/As}$, $E_{1y} = 11520\,\mathrm{N/As}$.« -/
theorem primer4_prvi : jakost (polje K9 (4 * 10 ^ (-9 : ℤ)) (-0.03, 0) (0, 0.04)) = 14400 ∧
    jakost (polje K9 (4 * 10 ^ (-9 : ℤ)) (0.03, 0) (0, 0.04)) = 14400 ∧
    polje K9 (4 * 10 ^ (-9 : ℤ)) (-0.03, 0) (0, 0.04) = (8640, 11520) := by
  refine ⟨primer2_izid.2, ?_, ?_⟩
  · rw [← primer2_enaki K9 _ _ (-0.03, 0) (0.03, 0) (0, 0.04) (by norm_num [K9]) (by rw [razdA]; norm_num)
      (by rw [razdA, razdB]) rfl]
    exact primer2_izid.2
  · rw [primer2_e1.2.2.1]; ext <;> norm_num

/-- Primer 4, rešitev: polje drugega naboja, vsota (0; 23040), jakost ≈ 2,3·10⁴ v smeri +y.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#primer4-resitev
besedilo: »$E_{2x} = -8640\,\mathrm{N/As}$, $E_{2y} = 11520\,\mathrm{N/As}$. Zato $E_x = 0$ in $E_y = 23040\,\mathrm{N/As}$: jakost je približno $2{,}3 \cdot 10^4\,\mathrm{N/As}$, navpično navzgor, stran od obeh nabojev.« -/
theorem primer4_resitev : polje K9 (4 * 10 ^ (-9 : ℤ)) (0.03, 0) (0, 0.04) = (-8640, 11520) ∧
    polje K9 (4 * 10 ^ (-9 : ℤ)) (-0.03, 0) (0, 0.04) + polje K9 (4 * 10 ^ (-9 : ℤ)) (0.03, 0) (0, 0.04) = (0, 23040) ∧
    jakost (0, 23040) = 23040 ∧ |(23040 : ℝ) - 2.3 * 10 ^ 4| < 0.05 * 10 ^ 4 := by
  have h : polje K9 (4 * 10 ^ (-9 : ℤ)) (0.03, 0) (0, 0.04) = (-8640, 11520) := by
    rw [polje_r razdB]
    ext <;> norm_num [K9]
  refine ⟨h, ?_, jak (by norm_num) (by norm_num), by rw [abs_lt]; norm_num⟩
  rw [primer4_prvi.2.2, h]
  ext <;> norm_num

/-! ## Pogoste napake -/

/-- Pogosta napaka: vsota dveh vektorjev velikosti a ima velikost med 0 in 2a in vsaka velikost s ∈ [0, 2a] je mogoča;
v Primeru 2 je 17280, ne 14400 + 14400 = 28800.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#vsota-puscic
besedilo: »Vsota dveh enako dolgih puščic je lahko karkoli med nič in dvakratnikom.« -/
theorem vsota_puscic (a : ℝ) (ha : 0 ≤ a) :
    (∀ u v : EuclideanSpace ℝ (Fin 2), ‖u‖ = a → ‖v‖ = a → 0 ≤ ‖u + v‖ ∧ ‖u + v‖ ≤ 2 * a) ∧
    (∀ s : ℝ, 0 ≤ s → s ≤ 2 * a → ∃ u v : ℝ × ℝ, jakost u = a ∧ jakost v = a ∧ jakost (u + v) = s) ∧
    (14400 + 14400 : ℝ) = 28800 ∧ (17280 : ℝ) < 28800 := by
  refine ⟨fun u v hu hv => ⟨norm_nonneg _, ?_⟩, fun s h0 hs => ?_, by norm_num, by norm_num⟩
  · have := norm_add_le u v
    rw [hu, hv] at this; linarith
  · have hh : 0 ≤ a ^ 2 - (s / 2) ^ 2 := by nlinarith
    have hq := Real.sq_sqrt hh
    refine ⟨(s / 2, √(a ^ 2 - (s / 2) ^ 2)), (s / 2, -√(a ^ 2 - (s / 2) ^ 2)), jak ha ?_, jak ha ?_, jak h0 ?_⟩
    · simp only [hq]; ring
    · simp only [neg_sq, hq]; ring
    · simp only [Prod.mk_add_mk]; ring

example := (vsota_puscic 1 (by norm_num)).2.1 1 (by norm_num) (by norm_num)

/-- Pogosta napaka: na sredini med +q in −q (q > 0, razdalja a do vsakega) polje ni nič: obe polji kažeta proti −q, vsota je 2Kq/a².
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#sredina-ni-nic
besedilo: »Na sredini med $+e$ in $-e$ učenec odšteje in dobi nič, čeprav kažeta obe polji proti negativnemu naboju.« -/
theorem sredina_ni_nic (K q a : ℝ) (hK : 0 < K) (hq : 0 < q) (ha : 0 < a) :
    0 < (polje K q (-a, 0) (0, 0)).1 ∧ polje K q (-a, 0) (0, 0) = polje K (-q) (a, 0) (0, 0) ∧
    polje K q (-a, 0) (0, 0) + polje K (-q) (a, 0) (0, 0) = (2 * (K * q / a ^ 2), 0) := by
  have h1 : razdalja (-a, 0) (0, 0) = a := razd ha.le (by ring)
  have h2 : razdalja (a, 0) (0, 0) = a := razd ha.le (by ring)
  rw [polje_r h1, polje_r h2]
  refine ⟨?_, ?_, ?_⟩
  · simp only [sub_neg_eq_add, zero_add]; positivity
  · ext <;> simp only <;> ring
  · ext <;> simp only [Prod.mk_add_mk] <;> field_simp <;> ring

example := sredina_ni_nic 1 1 1 one_pos one_pos one_pos

/-- Pogosta napaka: polje ene plošče je e/(2ε₀S) pri vsaki razdalji, polovica vrednosti e/(ε₀S) za kondenzator.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#ena-plosca
besedilo: »Ena plošča pošilja silnice na obe strani, zato $e/(2\varepsilon_0 S)$, ne glede na razdaljo.« -/
theorem ena_plosca (ε S e : ℝ) (hε : 0 < ε) (hS : 0 < S) (he : 0 < e) :
    (∀ x x', x ≠ 0 → x' ≠ 0 → |plosca ε S e 0 x| = e / (2 * ε * S) ∧ |plosca ε S e 0 x| = |plosca ε S e 0 x'|) ∧
    e / (2 * ε * S) = e / (ε * S) / 2 ∧ e / (2 * ε * S) ≠ e / (ε * S) := by
  have h2 : e / (2 * ε * S) = e / (ε * S) / 2 := by rw [div_div]; congr 1; ring
  have hp : 0 < e / (ε * S) := by positivity
  refine ⟨fun x x' h h' => ?_, h2, by rw [h2]; linarith⟩
  rw [brez_razdalje ε S e 0 x hε hS he h, brez_razdalje ε S e 0 x' hε hS he h']
  exact ⟨rfl, rfl⟩

example := (ena_plosca 1 1 1 one_pos one_pos one_pos).1 1 5 (by norm_num) (by norm_num)

/-! ## Povzetek, Bolj natančno -/

/-- Povzetek: plošči +e (na 0) in −e (na d): polje e/(ε₀S) natanko med njima (e/(ε₀S) ≠ 0), zunaj 0.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#povzetek-plosci
besedilo: »**Dve nasprotno nabiti plošči:** med njima $E = e/(\varepsilon_0 S)$, zunaj nič.« -/
theorem povzetek_plosci (ε S e d x : ℝ) (hd : 0 < d) (h : e / (ε * S) ≠ 0) (h0 : x ≠ 0) (h1 : x ≠ d) :
    (plosca ε S e 0 x + plosca ε S (-e) d x = e / (ε * S) ↔ 0 < x ∧ x < d) ∧
    (plosca ε S e 0 x + plosca ε S (-e) d x = 0 ↔ x < 0 ∨ d < x) := by
  obtain ⟨a, b⟩ := dve_plosci ε S e d x hd
  rcases lt_or_gt_of_ne h0 with c | c
  · have := (b (Or.inl c)).1
    exact ⟨⟨fun k => absurd (this.symm.trans k).symm h, fun k => absurd k.1 (not_lt.mpr c.le)⟩, fun _ => Or.inl c, fun _ => this⟩
  · rcases lt_or_gt_of_ne h1 with c' | c'
    · have := (a c c').1
      refine ⟨⟨fun _ => ⟨c, c'⟩, fun _ => this⟩, fun k => absurd (this.symm.trans k) h, fun k => ?_⟩
      rcases k with k | k <;> linarith
    · have := (b (Or.inr c')).1
      exact ⟨⟨fun k => absurd (this.symm.trans k).symm h, fun k => absurd k.2 (not_lt.mpr c'.le)⟩, fun _ => Or.inr c', fun _ => this⟩

example := povzetek_plosci 1 1 1 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: na elektron (−e₀ ≠ 0) deluje sila natanko, dokler je polje v kovini različno od nič.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#povzetek-influenca
besedilo: »elektroni se prerazporedijo, dokler v kovini ni $E = 0$« -/
theorem povzetek_influenca (e₀ : ℝ) (E : ℝ × ℝ) (he : e₀ ≠ 0) : (-e₀) • E ≠ 0 ↔ E ≠ 0 :=
  not_congr (smul_eq_zero_iff_right (neg_ne_zero.mpr he))

example := povzetek_influenca 1 (1, 0) one_ne_zero

/-- Bolj natančno: napetost med točko na razdalji r in neskončnostjo je ∫ K·e/x² dx od r naprej = K·e/r; na kroglah R, R/2, R/3 je
K·e·(1/R, 2/R, 3/R), koraka sta enaka.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#polmeri
besedilo: »račun z integralom da napetost med točko na razdalji $r$ od točkastega naboja in zelo oddaljeno točko $e/(4\pi\varepsilon_0 r)$. Na kroglah $R$, $R/2$ in $R/3$ je ta napetost sorazmerna z $1/R$, $2/R$ in $3/R$, zato so koraki med sosednjima kroglama enaki.« -/
theorem polmeri (ε e R : ℝ) :
    (∀ r : ℝ, 0 < r → ∫ x in Set.Ioi r, e / (4 * π * ε) * x ^ (-2 : ℝ) = e / (4 * π * ε * r)) ∧
    e / (4 * π * ε * (R / 2)) = e / (4 * π * ε) * (2 / R) ∧ e / (4 * π * ε * (R / 3)) = e / (4 * π * ε) * (3 / R) ∧
    e / (4 * π * ε * R) = e / (4 * π * ε) * (1 / R) ∧
    e / (4 * π * ε * (R / 2)) - e / (4 * π * ε * R) = e / (4 * π * ε * (R / 3)) - e / (4 * π * ε * (R / 2)) := by
  have g : ∀ k : ℝ, k ≠ 0 → e / (4 * π * ε * (R / k)) = e / (4 * π * ε) * (k / R) := fun k _ => by
    rw [← div_div, div_div_eq_mul_div, mul_div_assoc]
  have g1 : e / (4 * π * ε * R) = e / (4 * π * ε) * (1 / R) := by rw [← div_div, mul_one_div]
  refine ⟨fun r hr => ?_, g 2 two_ne_zero, g 3 three_ne_zero, g1, ?_⟩
  · rw [MeasureTheory.integral_const_mul, integral_Ioi_rpow_of_lt (by norm_num) hr]
    have : (-2 : ℝ) + 1 = -1 := by norm_num
    rw [this, Real.rpow_neg_one, ← div_div]
    ring
  · rw [g 2 two_ne_zero, g 3 three_ne_zero, g1]; ring

example := (polmeri 1 1 1).1 2 (by norm_num)

/-- Naboja +2 nAs in −2 nAs v (∓2 cm; 0), polji na sredini.
pomozno -/
theorem polji_2nAs : polje K9 (2 * 10 ^ (-9 : ℤ)) (-0.02, 0) (0, 0) = (45 * 1000, 0) ∧
    polje K9 (-(2 * 10 ^ (-9 : ℤ))) (0.02, 0) (0, 0) = (45 * 1000, 0) := by
  have h1 : razdalja (-0.02, 0) (0, 0) = 0.02 := razd (by norm_num) (by norm_num)
  have h2 : razdalja (0.02, 0) (0, 0) = 0.02 := razd (by norm_num) (by norm_num)
  rw [polje_r h1, polje_r h2]
  constructor <;> ext <;> norm_num [K9]

/-! ## Preveri se -/

/-- Kviz (kovinska krogla): sila na elektron je nič natanko pri E = 0; ko N elektronov preide z desne polovice (naboj Q_d) na levo
(Q_l), ostane naboj sprva nevtralne krogle (Q_l + Q_d = 0) nič.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#kviz-krogla
besedilo: »V ravnovesju je v kovini $E = 0$, krogla ostane nevtralna.« -/
theorem kviz_krogla (e₀ Ql Qd Ql' Qd' : ℝ) (N : ℕ) (E : ℝ × ℝ) (he : e₀ ≠ 0) (h : (-e₀) • E = 0) (h0 : Ql + Qd = 0)
    (hl : Ql' = Ql + N * (-e₀)) (hd : Qd' = Qd - N * (-e₀)) : E = 0 ∧ Ql' + Qd' = 0 :=
  ⟨(smul_eq_zero_iff_right (neg_ne_zero.mpr he)).mp h, by rw [hl, hd]; linarith⟩

example := kviz_krogla 1 0 0 (-2) 2 2 0 one_ne_zero (smul_zero _) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz (delo): A in B na isti krogli okoli naboja Q imata enako vrednost K·Q/r, zato U = 0 in A_e = e·U = 0; pot v modelu ne nastopa.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#kviz-delo
besedilo: »A in B sta na isti ekvipotencialni ploskvi, zato je $U = 0$ in $A_e = eU = 0$, ne glede na pot.« -/
theorem kviz_delo (K Q e U Ae : ℝ) (O A B : ℝ × ℝ) (h : razdalja O A = razdalja O B)
    (hU : U = K * Q / razdalja O A - K * Q / razdalja O B) (hA : Ae = e * U) : U = 0 ∧ Ae = e * U ∧ e * U = 0 := by
  have : U = 0 := by rw [hU, h, sub_self]
  exact ⟨this, hA, by rw [this, mul_zero]⟩

example := kviz_delo 1 1 1 _ _ (0, 0) (1, 0) (1, 0) rfl rfl rfl

/-- Kviz (sredina med ±2 nAs), rešitev: 45 kN/As vsako, skupaj 90 kN/As (1 kN = 1000 N).
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#kviz-sredina
besedilo: »Vsak naboj da $9{,}0 \cdot 10^9 \cdot 2 \cdot 10^{-9}/0{,}02^2\,\mathrm{N/As} = 45\,\mathrm{kN/As}$, obe polji v isto smer: skupaj $90\,\mathrm{kN/As}$.« -/
theorem kviz_sredina : (9.0 * 10 ^ 9 * (2 * 10 ^ (-9 : ℤ)) / 0.02 ^ 2 : ℝ) = 45 * 1000 ∧
    polje K9 (2 * 10 ^ (-9 : ℤ)) (-0.02, 0) (0, 0) = (45 * 1000, 0) ∧
    polje K9 (-(2 * 10 ^ (-9 : ℤ))) (0.02, 0) (0, 0) = (45 * 1000, 0) ∧
    polje K9 (2 * 10 ^ (-9 : ℤ)) (-0.02, 0) (0, 0) + polje K9 (-(2 * 10 ^ (-9 : ℤ))) (0.02, 0) (0, 0) = (90 * 1000, 0) := by
  refine ⟨by norm_num, polji_2nAs.1, polji_2nAs.2, ?_⟩
  rw [polji_2nAs.1, polji_2nAs.2]
  ext <;> norm_num

/-- Kviz (sredina), napačni odgovor 0: odšteti velikosti 45 − 45 = 0, polji pa imata isto smer in se seštejeta.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#kviz-sredina-nic
besedilo: »Polji si odštel. Na sredini obe kažeta proti negativnemu naboju, zato se seštejeta.« -/
theorem kviz_sredina_nic : (45 - 45 : ℝ) = 0 ∧
    0 < (polje K9 (2 * 10 ^ (-9 : ℤ)) (-0.02, 0) (0, 0)).1 ∧ 0 < (polje K9 (-(2 * 10 ^ (-9 : ℤ))) (0.02, 0) (0, 0)).1 ∧
    (45 + 45 : ℝ) = 90 := by
  rw [polji_2nAs.1, polji_2nAs.2]; norm_num

/-- Kviz (sredina), napačni odgovor 45: le eno polje; drugo je enako in kaže v isto smer.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#kviz-sredina-eno
besedilo: »To je polje enega naboja; prištej še drugo, ki kaže v isto smer.« -/
theorem kviz_sredina_eno : jakost (polje K9 (2 * 10 ^ (-9 : ℤ)) (-0.02, 0) (0, 0)) = 45 * 1000 ∧
    polje K9 (-(2 * 10 ^ (-9 : ℤ))) (0.02, 0) (0, 0) = polje K9 (2 * 10 ^ (-9 : ℤ)) (-0.02, 0) (0, 0) ∧ (45 : ℝ) ≠ 90 := by
  rw [polji_2nAs.1, polji_2nAs.2]
  exact ⟨jak (by norm_num) (by norm_num), rfl, by norm_num⟩

/-- Kviz (sredina), napačni odgovor 22,5: z razdaljo 4 cm namesto 2 cm (obe polji skupaj, v kN/As).
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#kviz-sredina-razdalja
besedilo: »Vzel si razdaljo $4\,\mathrm{cm}$, do sredine je le $2\,\mathrm{cm}$.« -/
theorem kviz_sredina_razdalja : (2 * (9.0 * 10 ^ 9 * (2 * 10 ^ (-9 : ℤ)) / 0.04 ^ 2) : ℝ) = 22.5 * 1000 ∧ (4 / 2 : ℝ) = 2 ∧
    (22.5 : ℝ) ≠ 90 := by norm_num

/-- Kviz (sredina), napačni odgovor 90000: v N/As, to je 90 kN/As.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#kviz-sredina-enota
besedilo: »To je jakost v $\mathrm{N/As}$; pretvori v $\mathrm{kN/As}$.« -/
theorem kviz_sredina_enota (kN : ℝ) (h : kN = 1000) :
    jakost (polje K9 (2 * 10 ^ (-9 : ℤ)) (-0.02, 0) (0, 0) + polje K9 (-(2 * 10 ^ (-9 : ℤ))) (0.02, 0) (0, 0)) = 90000 ∧
    90000 = 90 * kN := by
  rw [kviz_sredina.2.2.2, h]
  exact ⟨jak (by norm_num) (by norm_num), by norm_num⟩

example := kviz_sredina_enota 1000 rfl

/-- Kviz (plošča 0,50 m², 1,77·10⁻⁸ As), rešitev: polje ene plošče.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#kviz-plosca
besedilo: »$E = \frac{1{,}77 \cdot 10^{-8}}{2 \cdot 8{,}85 \cdot 10^{-12} \cdot 0{,}50}\,\mathrm{V/m} = 2000\,\mathrm{V/m}$.« -/
theorem kviz_plosca (x : ℝ) (hx : x ≠ 0) : |plosca eps0 0.50 (1.77 * 10 ^ (-8 : ℤ)) 0 x| =
      1.77 * 10 ^ (-8 : ℤ) / (2 * (8.85 * 10 ^ (-12 : ℤ)) * 0.50) ∧
    (1.77 * 10 ^ (-8 : ℤ) / (2 * (8.85 * 10 ^ (-12 : ℤ)) * 0.50) : ℝ) = 2000 :=
  ⟨brez_razdalje _ _ _ _ _ (by norm_num [eps0]) (by norm_num) (by norm_num) hx, by norm_num⟩

example := kviz_plosca 0.1 (by norm_num)

/-- Kviz (plošča), napačni odgovor 4000: formula kondenzatorja; pravo polje je pol manjše.
trditev: FIZ-SS-2/elektricno-polje-in-prevodniki#kviz-plosca-napaka
besedilo: »To je $e/(\varepsilon_0 S)$, polje kondenzatorja. Ena plošča pošilja silnice na obe strani, zato je polje pol manjše.« -/
theorem kviz_plosca_napaka : (1.77 * 10 ^ (-8 : ℤ) / (8.85 * 10 ^ (-12 : ℤ) * 0.50) : ℝ) = 4000 ∧
    (1.77 * 10 ^ (-8 : ℤ) / (2 * (8.85 * 10 ^ (-12 : ℤ)) * 0.50) : ℝ) =
      1.77 * 10 ^ (-8 : ℤ) / (8.85 * 10 ^ (-12 : ℤ) * 0.50) / 2 := by norm_num

end Evklid.Lekcije.FIZ_SS_2.ElektricnoPoljeInPrevodniki
