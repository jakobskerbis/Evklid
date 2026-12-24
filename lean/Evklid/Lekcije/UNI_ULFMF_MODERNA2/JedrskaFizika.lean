/-
vir: content/lessons/UNI-ULFMF-MODERNA2/jedrska-fizika.md
sha256: fca2520cacfd1bb63337a64c6f48a5110b3d388eed8c06cf7164f25963641e19
Model: količine so realna števila; mase v u, energije v MeV, Eu = 931,494 MeV na u, časi in aktivnosti v enotah naloge (h, d, leta, s, Bq, MBq, GBq), pretvorbe so faktorji.
Vezavna energija je energija, ki jo je treba dodati mirovni energiji jedra, da je enaka mirovni energiji ločenih protonov in nevtronov; atomska masa je masa jedra in Z elektronov
(vezavna energija elektronov je zanemarjena kot v lekciji). Vrednost Q je iz ohranitve energije. Jedro v enačbi razpada je par (A, Z); `Ohrani`: vsoti A in Z sta na obeh straneh enaki.
Zakon razpada je predpostavka `Razpad`: N′(t) = −λN(t) (verjetnost razpada na enoto časa je λ, enaka za vsa jedra in ob vsakem času); eksponentni zakon, razpolovni čas, povprečni
življenjski čas (integral) in aktivnost −N′ so izpeljani. Generator tehnecija sta dve diferencialni enačbi `Veriga`. »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta, ocene
»okoli« s povedano mejo; kjer lekcija računa z zaokroženimi vmesnimi vrednostmi, je dokazan tudi izid iz natančnih.
Ni v Leanu: da so jedrske sile kratkega dosega in nasičene; oblika celotne krivulje W/A (dokazane so vrednosti iz tabele); da jedra res razpadajo naključno in brez spomina; izmerjene
mase in razpolovni časi (podatki); povprečna energija elektrona in spektra α, β; delež 88 %; neodvisnost razpolovnega časa od temperature; Weizsäckerjeva formula in njeni konstanti;
Poissonova porazdelitev štetja (dokazan je le delež √n/n); uporaba v medicini, dozimetriji, energetiki in datiranju; koraki nastanka kisika v zvezdah; besedila nalog in vprašanj.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option exponentiation.threshold 2000

namespace Evklid.Lekcije.UNI_ULFMF_MODERNA2.JedrskaFizika

open Real Filter Topology MeasureTheory

/-! ## Orodje -/

/-- pomozno -/ theorem pw_sp (a r : ℝ) (p q : ℕ) (ha : 0 < a) (hq : 0 < q) (h : a ^ q * 2 ^ p < 1) (hr : r ≤ p / q) : a < (2 : ℝ) ^ (-r) := by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have k : (2 : ℝ) ^ (-((p : ℝ) / q)) ≤ 2 ^ (-r) := rpow_le_rpow_of_exponent_le one_le_two (by linarith)
  refine lt_of_lt_of_le (lt_of_pow_lt_pow_left₀ q (by positivity) ?_) k
  rw [← rpow_natCast ((2 : ℝ) ^ _), ← rpow_mul zero_le_two, show -((p : ℝ) / q) * q = -(p : ℝ) by field_simp, rpow_neg zero_le_two, rpow_natCast]
  rwa [lt_inv_comm₀ (by positivity) (by positivity), ← one_div, lt_div_iff₀ (by positivity), mul_comm]
/-- pomozno -/ theorem pw_zg (a r : ℝ) (p q : ℕ) (ha : 0 < a) (hq : 0 < q) (h : 1 < a ^ q * 2 ^ p) (hr : (p : ℝ) / q ≤ r) : (2 : ℝ) ^ (-r) < a := by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have k : (2 : ℝ) ^ (-r) ≤ 2 ^ (-((p : ℝ) / q)) := rpow_le_rpow_of_exponent_le one_le_two (by linarith)
  refine lt_of_le_of_lt k (lt_of_pow_lt_pow_left₀ q ha.le ?_)
  rw [← rpow_natCast ((2 : ℝ) ^ _), ← rpow_mul zero_le_two, show -((p : ℝ) / q) * q = -(p : ℝ) by field_simp, rpow_neg zero_le_two, rpow_natCast]
  rwa [inv_lt_iff_one_lt_mul₀ (by positivity)]
/-- Razpadna konstanta iz razpolovnega časa. -/
noncomputable def lam (T : ℝ) : ℝ := log 2 / T
/-- pomozno -/ theorem ob (T t : ℝ) : exp (-lam T * t) = (2 : ℝ) ^ (-(t / T)) := by
  rw [rpow_def_of_pos zero_lt_two]; congr 1; unfold lam; ring
/-- pomozno -/ theorem ln2p : 0 < log 2 := log_pos one_lt_two
/-- pomozno -/ theorem ln2m : 0.69314718 < log 2 ∧ log 2 < 0.69314719 := by have := log_two_gt_d9; have := log_two_lt_d9; constructor <;> linarith
/-- pomozno -/ theorem lamp {T : ℝ} (h : 0 < T) : 0 < lam T := div_pos ln2p h
/-- Logaritem z osnovo 2 iz primerjave potenc.
pomozno -/
theorem lb_sp (x : ℝ) (p q : ℕ) (hq : 0 < q) (h : (2 : ℝ) ^ p < x ^ q) : (p : ℝ) / q * log 2 < log x := by
  have := log_lt_log (by positivity) h
  rw [log_pow, log_pow] at this
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  rw [div_mul_eq_mul_div, div_lt_iff₀ hq']; linarith
/-- pomozno -/ theorem lb_zg (x : ℝ) (p q : ℕ) (hx : 0 < x) (hq : 0 < q) (h : x ^ q < (2 : ℝ) ^ p) : log x < (p : ℝ) / q * log 2 := by
  have := log_lt_log (by positivity) h
  rw [log_pow, log_pow] at this
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  rw [div_mul_eq_mul_div, lt_div_iff₀ hq']; linarith

/-! ## Jedro, vezavna energija, vrednost Q -/

/-- Energija, ki ustreza masi 1 u, v MeV. -/
noncomputable def Eu : ℝ := 931.494
/-- Uvod: vsota mas dveh protonov in dveh nevtronov in razlika do mase jedra helija.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#masa-helija
besedilo: »skupaj torej $4{,}031882\,\mathrm{u}$. Izmerjena masa helijevega jedra pa je $4{,}001506\,\mathrm{u}$. Celota je **lažja** od svojih delov, za $0{,}030376\,\mathrm{u}$. Kam« -/
theorem masa_helija (mp mn M : ℝ) (h1 : mp = 1.007276) (h2 : mn = 1.008665) (h3 : M = 4.001506) :
    2 * mp + 2 * mn = 4.031882 ∧ M < 2 * mp + 2 * mn ∧ 2 * mp + 2 * mn - M = 0.030376 := by rw [h1, h2, h3]; norm_num
example := masa_helija _ _ _ rfl rfl rfl
/-- Uvod: pri povezovanju nukleonov s skupno mirovno energijo M₀c² se sprosti W > 0; masa jedra je zato manjša za W/c².
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#energija-odnese-maso
besedilo: »se sprosti energija, in po $E = mc^2$ odnese s seboj maso.« -/
theorem odnese_maso (M₀ M c W : ℝ) (hc : 0 < c) (hW : 0 < W) (h : M₀ * c ^ 2 = M * c ^ 2 + W) : M₀ - M = W / c ^ 2 ∧ M < M₀ := by
  have e : M₀ - M = W / c ^ 2 := by rw [eq_div_iff (by positivity)]; linarith
  exact ⟨e, by have : 0 < W / c ^ 2 := by positivity
               linarith⟩
example := odnese_maso 5 4 1 1 one_pos one_pos (by norm_num)
/-- Razlaga: jedro z Z protoni in N nevtroni ima A = Z + N nukleonov; izotopi (enak Z) z različnim N imajo različen A.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#nevtroni
besedilo: »Jedro ${}^A_Z\mathrm{X}$ ima $Z$ protonov (**vrstno število**) in $N = A - Z$ nevtronov; $A$ je **nukleonsko (masno) število**. Jedra z enakim $Z$ in različnim $N$ so **izotopi**« -/
theorem nevtroni (A Z N : ℤ) (h : A = Z + N) : N = A - Z ∧ ∀ N', N' ≠ N → Z + N' ≠ A := ⟨by omega, fun N' h' => by omega⟩
example := nevtroni 14 6 8 rfl
example := (nevtroni 14 6 8 rfl).2 6 (by norm_num)
/-- Razlaga: krogla s polmerom r₀A^(1/3) ima prostornino, sorazmerno z A, zato je gostota (masa A·m₁ na prostornino) za vsa jedra enaka.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#polmer-jedra
besedilo: »Polmer jedra je približno $r \approx r_0A^{1/3}$ z $r_0 \approx 1{,}2\,\mathrm{fm}$, zato je prostornina sorazmerna z $A$ in gostota jedrske snovi približno enaka za vsa jedra.« -/
theorem polmer (r₀ A A' m₁ : ℝ) (h0 : 0 < r₀) (hA : 0 < A) (hA' : 0 < A') : 4 / 3 * π * (r₀ * A ^ (1 / 3 : ℝ)) ^ 3 = 4 / 3 * π * r₀ ^ 3 * A ∧
    A * m₁ / (4 / 3 * π * (r₀ * A ^ (1 / 3 : ℝ)) ^ 3) = A' * m₁ / (4 / 3 * π * (r₀ * A' ^ (1 / 3 : ℝ)) ^ 3) := by
  have k : ∀ B : ℝ, 0 < B → 4 / 3 * π * (r₀ * B ^ (1 / 3 : ℝ)) ^ 3 = 4 / 3 * π * r₀ ^ 3 * B := fun B hB => by
    have : (B ^ (1 / 3 : ℝ)) ^ 3 = B := by rw [← rpow_natCast, ← rpow_mul hB.le]; norm_num
    rw [mul_pow, this]; ring
  refine ⟨k A hA, ?_⟩
  rw [k A hA, k A' hA']; have := pi_pos; field_simp
example := polmer 1.2 4 238 1 (by positivity) (by positivity) (by norm_num)
/-- Razlaga: 1 u = 1,660539·10⁻²⁷ kg, c = 299 792 458 m/s in 1 MeV = 1,602176634·10⁻¹³ J (vrednosti SI) dajo 931,494 MeV z napako pod 0,0005.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#energija-u
besedilo: »$$E_u = (1\,\mathrm{u})\,c^2 = 931{,}494\,\mathrm{MeV}.$$« -/
theorem energija_u : |1.660539 * 10 ^ (-27 : ℤ) * 299792458 ^ 2 / (1.602176634 * 10 ^ (-13 : ℤ)) - 931.494| < (0.0005 : ℝ) := by norm_num [abs_lt]
/-- Vezavna energija iz atomskih mas, v MeV. -/
noncomputable def Wv (Z N M : ℝ) : ℝ := (Z * 1.007825 + N * 1.008665 - M) * Eu
/-- Razlaga: jedro z maso Mj, proton mp, elektron me; atomski masi M = Mj + Z me in mH = mp + me. Dovedena energija W jedro razstavi na proste nukleone.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#vezavna-energija
besedilo: »$$W_v = \left[Z\,m(^1\mathrm{H}) + N\,m_n - m(^A\mathrm{X})\right]c^2.$$« -/
theorem vezavna (Z N Mj mp mn me M mH c W : ℝ) (hM : M = Mj + Z * me) (hH : mH = mp + me) (h : Mj * c ^ 2 + W = Z * (mp * c ^ 2) + N * (mn * c ^ 2)) :
    W = (Z * mH + N * mn - M) * c ^ 2 := by rw [hM, hH]; linear_combination h
example := vezavna 1 1 1 1 1 0 1 1 1 1 (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga: razlika mas je z atomskimi masami enaka kot z masami golih jeder.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#atomske-mase
besedilo: »Atomske mase lahko vstavimo, ker se mase $Z$ elektronov na obeh straneh odštejejo« -/
theorem atomske_mase (Z N Mj mp mn me : ℝ) : (Z * (mp + me) + N * mn - (Mj + Z * me)) = Z * mp + N * mn - Mj := by ring
/-- Tabela, devterij: masni defekt 0,002388 u (podatek iz lekcije).
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#tabela-h
besedilo: »| ${}^2\mathrm{H}$ | $2{,}22$ | $1{,}11$ |« -/
theorem tabela_h (Z N M : ℝ) (h : Z * 1.007825 + N * 1.008665 - M = 0.002388) : |Wv Z N M - 2.22| < 0.005 ∧ |Wv Z N M / 2 - 1.11| < 0.005 := by
  unfold Wv Eu; rw [h]; norm_num [abs_lt]
example := tabela_h 1 1 2.014102 (by norm_num)
/-- Tabela, helij: atomska masa 4,002603 u.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#tabela-he
besedilo: »| ${}^4\mathrm{He}$ | $28{,}30$ | $7{,}07$ |« -/
theorem tabela_he : |Wv 2 2 4.002603 - 28.30| < 0.005 ∧ |Wv 2 2 4.002603 / 4 - 7.07| < 0.005 ∧ (2 * 1.007825 + 2 * 1.008665 - 4.002603 : ℝ) = 0.030377 := by
  unfold Wv Eu; norm_num [abs_lt]
/-- Tabela, ogljik: atomska masa je 12 u po definiciji enote.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#tabela-c
besedilo: »| ${}^{12}\mathrm{C}$ | $92{,}16$ | $7{,}68$ |« -/
theorem tabela_c : |Wv 6 6 12 - 92.16| < 0.005 ∧ |Wv 6 6 12 / 12 - 7.68| < 0.005 ∧ (6 * 1.007825 + 6 * 1.008665 - 12 : ℝ) = 0.098940 := by unfold Wv Eu; norm_num [abs_lt]
/-- Tabela, železo: masni defekt 0,528463 u.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#tabela-fe
besedilo: »| ${}^{56}\mathrm{Fe}$ | $492{,}3$ | $8{,}79$ |« -/
theorem tabela_fe (M : ℝ) (h : 26 * 1.007825 + 30 * 1.008665 - M = 0.528463) : |Wv 26 30 M - 492.3| < 0.05 ∧ |Wv 26 30 M / 56 - 8.79| < 0.005 := by
  unfold Wv Eu; rw [h]; norm_num [abs_lt]
example := tabela_fe (26 * 1.007825 + 30 * 1.008665 - 0.528463) (by norm_num)
/-- Tabela, uran: masni defekt 1,934202 u.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#tabela-u
besedilo: »| ${}^{238}\mathrm{U}$ | $1802$ | $7{,}57$ |« -/
theorem tabela_u (M : ℝ) (h : 92 * 1.007825 + 146 * 1.008665 - M = 1.934202) : |Wv 92 146 M - 1802| < 0.5 ∧ |Wv 92 146 M / 238 - 7.57| < 0.005 := by
  unfold Wv Eu; rw [h]; norm_num [abs_lt]
example := tabela_u (92 * 1.007825 + 146 * 1.008665 - 1.934202) (by norm_num)
/-- Snov v reakciji: (Z, N, atomska masa). Vsota po seznamu. -/
noncomputable def vsota (f : ℝ × ℝ × ℝ → ℝ) (l : List (ℝ × ℝ × ℝ)) : ℝ := (l.map f).sum
/-- pomozno -/ theorem vsota_W (l : List (ℝ × ℝ × ℝ)) :
    vsota (fun j => Wv j.1 j.2.1 j.2.2) l = (vsota (fun j => j.1) l * 1.007825 + vsota (fun j => j.2.1) l * 1.008665 - vsota (fun j => j.2.2) l) * Eu := by
  induction l with
  | nil => simp [vsota]
  | cons a l ih => simp only [vsota, List.map_cons, List.sum_cons] at ih ⊢; rw [ih]; unfold Wv; ring
/-- Razlaga, pravilo 2: ko se števili protonov in nevtronov ohranita, je sproščena energija (razlika atomskih mas krat c²) natanko razlika vsot vezavnih energij produktov in začetnih jeder.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#sproscena-vezavna
besedilo: »je vsota vezavnih energij produktov večja od vsote vezavnih energij začetnih jeder. Razlika je sproščena energija.« -/
theorem sproscena (pred po : List (ℝ × ℝ × ℝ)) (hZ : vsota (fun j => j.1) pred = vsota (fun j => j.1) po) (hN : vsota (fun j => j.2.1) pred = vsota (fun j => j.2.1) po) :
    (vsota (fun j => j.2.2) pred - vsota (fun j => j.2.2) po) * Eu = vsota (fun j => Wv j.1 j.2.1 j.2.2) po - vsota (fun j => Wv j.1 j.2.1 j.2.2) pred ∧
      (0 < (vsota (fun j => j.2.2) pred - vsota (fun j => j.2.2) po) * Eu ↔ vsota (fun j => Wv j.1 j.2.1 j.2.2) pred < vsota (fun j => Wv j.1 j.2.1 j.2.2) po) := by
  have e : (vsota (fun j => j.2.2) pred - vsota (fun j => j.2.2) po) * Eu = vsota (fun j => Wv j.1 j.2.1 j.2.2) po - vsota (fun j => Wv j.1 j.2.1 j.2.2) pred := by
    rw [vsota_W, vsota_W, hZ, hN]; ring
  exact ⟨e, by rw [e, sub_pos]⟩
example := sproscena [(2, 2, 4.002603), (2, 2, 4.002603), (2, 2, 4.002603), (2, 2, 4.002603)] [(8, 8, 15.994915)] (by norm_num [vsota]) (by norm_num [vsota])
/-- Razlaga: mirovna energija pred reakcijo je enaka mirovni energiji po njej in sproščeni energiji Q.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#vrednost-q
besedilo: »$$Q = \left(\sum m_{pred} - \sum m_{po}\right)c^2.$$« -/
theorem vrednost_q (pred po : List ℝ) (c Q : ℝ) (h : (pred.map (· * c ^ 2)).sum = (po.map (· * c ^ 2)).sum + Q) : Q = (pred.sum - po.sum) * c ^ 2 := by
  rw [List.sum_map_mul_right, List.sum_map_mul_right, List.map_id', List.map_id'] at h; linarith
example := vrednost_q [3, 2] [4] 1 1 (by norm_num)
/-- Razlaga: Q > 0 natanko tedaj, ko je masa pred reakcijo večja; toliko mirovne energije se pretvori v druge oblike.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#q-pozitiven
besedilo: »Pri $Q > 0$ se energija sprosti« -/
theorem q_pozitiven (M₁ M₂ c Q : ℝ) (hc : 0 < c) (h : Q = (M₁ - M₂) * c ^ 2) : 0 < Q ↔ M₂ < M₁ := by rw [h, mul_pos_iff_of_pos_right (by positivity), sub_pos]
example := q_pozitiven 3 2 1 1 one_pos (by norm_num)
/-- Premisli: razcep A = A₁ + A₂ = 235 nukleonov z vezavno energijo 8,5 namesto 7,6 MeV na nukleon; ocena 200 MeV je dobra na 20 MeV.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#cepitev-urana
besedilo: »Na nukleon se vezavna energija poveča za približno $0{,}9\,\mathrm{MeV}$, nukleonov je okoli $235$, torej se sprosti približno $235 \cdot 0{,}9 \approx 200\,\mathrm{MeV}$« -/
theorem cepitev (A₁ A₂ : ℝ) (h : A₁ + A₂ = 235) : (8.5 - 7.6 : ℝ) = 0.9 ∧ A₁ * 8.5 + A₂ * 8.5 - 235 * 7.6 = 235 * 0.9 ∧ |(235 * 0.9 : ℝ) - 200| < 20 :=
  ⟨by norm_num, by linear_combination 8.5 * h, by norm_num [abs_lt]⟩
example := cepitev 95 140 (by norm_num)

/-! ## Vrste razpadov -/

/-- Ohranitev nukleonskega števila in naboja: vsoti parov (A, Z) sta enaki. -/
def Ohrani (levo desno : List (ℤ × ℤ)) : Prop := levo.sum = desno.sum
/-- pomozno -/ theorem ohr (A Z A' Z' a z : ℤ) : Ohrani [(A, Z)] [(A', Z'), (a, z)] ↔ A' = A - a ∧ Z' = Z - z := by simp [Ohrani]; omega
/-- Tabela razpadov: odleti (4, 2).
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#razpad-alfa
besedilo: »| $\alpha$ | izseva ${}^4\mathrm{He}$ | $-4$, $-2$ |« -/
theorem razpad_alfa (A Z A' Z' : ℤ) : Ohrani [(A, Z)] [(A', Z'), (4, 2)] ↔ A' - A = -4 ∧ Z' - Z = -2 := by rw [ohr]; omega
/-- Tabela razpadov: odletita elektron (0, −1) in antinevtrino (0, 0); nevtron (1, 0) postane proton (1, 1).
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#razpad-beta-minus
besedilo: »| $\beta^-$ | $n \to p + e^- + \bar\nu_e$ | $0$, $+1$ |« -/
theorem razpad_beta_minus (A Z A' Z' : ℤ) : (Ohrani [(A, Z)] [(A', Z'), (0, -1), (0, 0)] ↔ A' - A = 0 ∧ Z' - Z = 1) ∧ Ohrani [(1, 0)] [(1, 1), (0, -1), (0, 0)] := by
  constructor <;> simp [Ohrani]; omega
/-- Tabela razpadov: odletita pozitron (0, 1) in nevtrino.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#razpad-beta-plus
besedilo: »| $\beta^+$ | $p \to n + e^+ + \nu_e$ | $0$, $-1$ |« -/
theorem razpad_beta_plus (A Z A' Z' : ℤ) : (Ohrani [(A, Z)] [(A', Z'), (0, 1), (0, 0)] ↔ A' - A = 0 ∧ Z' - Z = -1) ∧ Ohrani [(1, 1)] [(1, 0), (0, 1), (0, 0)] := by
  constructor <;> simp [Ohrani]; omega
/-- Zajetje elektrona (0, −1): sprememba je enaka kot pri β⁺.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#zajetje-elektrona
besedilo: »Enako spremembo kot $\beta^+$ da zajetje elektrona iz ovojnice ($p + e^- \to n + \nu_e$).« -/
theorem zajetje (A Z A' Z' : ℤ) : (Ohrani [(A, Z), (0, -1)] [(A', Z'), (0, 0)] ↔ Ohrani [(A, Z)] [(A', Z'), (0, 1), (0, 0)]) ∧ Ohrani [(1, 1), (0, -1)] [(1, 0), (0, 0)] := by
  constructor
  · simp [Ohrani]; omega
  · simp [Ohrani]
/-- Razlaga: jedri imata masi mX − Z me in mY − Z' me (atomski masi brez ovojnice). β⁻: Z' = Z + 1, odleti elektron; zajetje: Z' = Z − 1, elektron vstopi; β⁺: Z' = Z − 1, odleti pozitron.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#q-beta
besedilo: »Pri $\beta^-$ in zajetju elektrona je $Q = [m(X) - m(Y)]c^2$, ker se elektroni ovojnic izenačijo. Pri $\beta^+$ ima hčerinski atom en elektron manj, iz jedra pa odleti še pozitron, zato $Q = [m(X) - m(Y) - 2m_e]c^2$ z $2m_ec^2 = 1{,}022\,\mathrm{MeV}$; razpad $\beta^+$ je mogoč le, če je atomska masa starša za več kot $2m_e$ večja od hčerinske.« -/
theorem q_beta (mX mY me Z c Q₁ Q₂ Q₃ : ℝ) (hc : 0 < c) (he : 2 * (me * c ^ 2) = 1.022) (h1 : (mX - Z * me) * c ^ 2 = (mY - (Z + 1) * me) * c ^ 2 + me * c ^ 2 + Q₁)
    (h2 : (mX - Z * me) * c ^ 2 + me * c ^ 2 = (mY - (Z - 1) * me) * c ^ 2 + Q₂) (h3 : (mX - Z * me) * c ^ 2 = (mY - (Z - 1) * me) * c ^ 2 + me * c ^ 2 + Q₃) :
    Q₁ = (mX - mY) * c ^ 2 ∧ Q₂ = (mX - mY) * c ^ 2 ∧ Q₃ = (mX - mY - 2 * me) * c ^ 2 ∧ Q₃ = Q₂ - 1.022 ∧ (0 < Q₃ ↔ 2 * me < mX - mY) := by
  have e : Q₃ = (mX - mY - 2 * me) * c ^ 2 := by linear_combination -h3
  refine ⟨by linear_combination -h1, by linear_combination -h2, e, by linear_combination -h3 + h2 - he, ?_⟩
  rw [e, mul_pos_iff_of_pos_right (by positivity), sub_pos]
example := q_beta 10 5 0.511 3 1 5 5 3.978 one_pos (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Zakon razpada -/

/-- Zakon razpada: na enoto časa razpade delež λ trenutno prisotnih jeder. -/
def Razpad (l : ℝ) (N : ℝ → ℝ) : Prop := ∀ t, HasDerivAt N (-(l * N t)) t
/-- pomozno -/ theorem res {N : ℝ → ℝ} {l : ℝ} (h : Razpad l N) (t : ℝ) : N t = N 0 * exp (-l * t) := by
  have g : ∀ s, HasDerivAt (fun s => N s * exp (l * s)) 0 s := fun s => by
    have e : HasDerivAt (fun s => exp (l * s)) (exp (l * s) * (l * 1)) s := ((hasDerivAt_id s).const_mul l).exp
    refine ((h s).mul e).congr_deriv ?_
    ring
  have c := is_const_of_deriv_eq_zero (fun s => (g s).differentiableAt) (fun s => (g s).deriv) t 0
  simp only [mul_zero, exp_zero, mul_one] at c
  rw [← c, mul_assoc, ← exp_add]; ring_nf; simp
/-- pomozno -/ theorem pri (N0 l : ℝ) : Razpad l (fun t => N0 * exp (-l * t)) := fun t => by
  have : HasDerivAt (fun t => exp (-l * t)) (exp (-l * t) * (-l * 1)) t := ((hasDerivAt_id t).const_mul (-l)).exp
  exact (this.const_mul N0).congr_deriv (by ring)
/-- Razpad ohrani predznak in, če je znan razpolovni čas, zapis s potenco 2.
pomozno -/
theorem res2 {N : ℝ → ℝ} {T : ℝ} (h : Razpad (lam T) N) (t : ℝ) : N t = N 0 * (2 : ℝ) ^ (-(t / T)) := by rw [res h, ob]
/-- pomozno -/ theorem pol {T : ℝ} (hT : 0 < T) : (2 : ℝ) ^ (-(T / T)) = 1 / 2 := by rw [div_self hT.ne', rpow_neg_one]; norm_num
/-- Izrek: funkcija ustreza zakonu razpada natanko tedaj, ko je N₀e^(−λt).
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#zakon-razpada
besedilo: »$$N(t) = N_0\,e^{-\lambda t}.$$« -/
theorem zakon_razpada (N : ℝ → ℝ) (l N0 : ℝ) : (Razpad l N ∧ N 0 = N0) ↔ ∀ t, N t = N0 * exp (-l * t) := by
  constructor
  · rintro ⟨h, rfl⟩ t; exact res h t
  · intro h
    have : N = fun t => N0 * exp (-l * t) := funext h
    exact ⟨this ▸ pri N0 l, by rw [h]; simp⟩
/-- Izpeljava: logaritemski odvod N je −λ (dN/N = −λ dt), od tod ln(N/N₀) = −λt.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#izpeljava-razpada
besedilo: »Ločimo spremenljivki, $\mathrm{d}N/N = -\lambda\,\mathrm{d}t$, in integriramo od $0$ do $t$: $\ln(N/N_0) = -\lambda t$. $\square$« -/
theorem izpeljava (N : ℝ → ℝ) (l : ℝ) (h : Razpad l N) (h0 : 0 < N 0) : (∀ t, HasDerivAt (fun s => log (N s)) (-l) t) ∧ ∀ t, log (N t / N 0) = -l * t := by
  have p : ∀ t, 0 < N t := fun t => by rw [res h]; positivity
  refine ⟨fun t => ((h t).log (p t).ne').congr_deriv (by have := (p t).ne'; field_simp), fun t => ?_⟩
  rw [res h t, mul_div_cancel_left₀ _ h0.ne', log_exp]
example := izpeljava (fun t => 5 * exp (-2 * t)) 2 (pri 5 2) (by norm_num)
/-- Razpolovni čas T: razpade polovica jeder, N₀ − N(T) = N₀/2; za zakon razpada je to enačba N₀/2 = N₀e^(−λT).
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#razpolovni-pogoj
besedilo: »je čas, v katerem razpade polovica jeder. Iz $N_0/2 = N_0e^{-\lambda t_{1/2}}$ sledi« -/
theorem razpolovni_pogoj (N : ℝ → ℝ) (l T : ℝ) (h : Razpad l N) : N 0 - N T = N 0 / 2 ↔ N 0 / 2 = N 0 * exp (-l * T) := by
  rw [← res h T]; constructor <;> intro e <;> linarith
example := razpolovni_pogoj (fun t => 5 * exp (-2 * t)) 2 1 (pri 5 2)
/-- pomozno -/ theorem rc {N0 l T : ℝ} (h0 : 0 < N0) (hl : 0 < l) : N0 * exp (-l * T) = N0 / 2 ↔ T = log 2 / l := by
  rw [div_eq_mul_one_div N0, mul_right_inj' h0.ne', eq_div_iff hl.ne', show (1 : ℝ) / 2 = exp (-log 2) by rw [exp_neg, exp_log zero_lt_two]; norm_num, exp_eq_exp]
  constructor <;> intro e <;> linarith
/-- Razlaga: razpolovni čas je en sam, neodvisen od začetnega števila jeder.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#razpolovni-cas
besedilo: »$$t_{1/2} = \frac{\ln 2}{\lambda}.$$« -/
theorem razpolovni_cas (N : ℝ → ℝ) (l T : ℝ) (h : Razpad l N) (h0 : 0 < N 0) (hl : 0 < l) : N T = N 0 / 2 ↔ T = log 2 / l := by rw [res h, rc h0 hl]
example := razpolovni_cas (fun t => 5 * exp (-2 * t)) 2 1 (pri 5 2) (by norm_num) two_pos
/-- Povprečni življenjski čas: v [t, t + dt] razpade delež λe^(−λt)dt jeder, ki so živela t.
pomozno -/
theorem povp {l : ℝ} (hl : 0 < l) : ∫ t in Set.Ioi (0 : ℝ), t * (l * exp (-l * t)) = 1 / l := by
  have := integral_rpow_mul_exp_neg_mul_Ioi (a := 2) (r := l) two_pos hl
  rw [show (2 : ℝ) - 1 = 1 by norm_num, Real.Gamma_two] at this
  simp only [rpow_one] at this
  have e : ∀ t : ℝ, t * (l * exp (-l * t)) = l * (t * exp (-(l * t))) := fun t => by rw [neg_mul]; ring
  simp only [e]; rw [integral_const_mul, this, mul_one, one_div, inv_rpow hl.le, rpow_two]; field_simp
/-- Razlaga: zapis s potenco 2, razpolovitev po vsakem T, povprečni življenjski čas kot integral.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#zapis-s-potenco
besedilo: »Zakon lahko zapišemo kot $N = N_0 \cdot 2^{-t/t_{1/2}}$: po vsakem razpolovnem času ostane polovica tistega, kar je bilo. **Povprečni življenjski čas** jedra je $\tau = 1/\lambda = t_{1/2}/\ln 2 \approx 1{,}44\,t_{1/2}$.« -/
theorem zapis_s_potenco (N : ℝ → ℝ) (T : ℝ) (h : Razpad (lam T) N) (hT : 0 < T) : (∀ t, N t = N 0 * (2 : ℝ) ^ (-(t / T))) ∧ (∀ t, N (t + T) = N t / 2) ∧
    ∫ t in Set.Ioi (0 : ℝ), t * (lam T * exp (-lam T * t)) = 1 / lam T ∧ 1 / lam T = T / log 2 ∧ |1 / log 2 - 1.44| < 0.005 := by
  refine ⟨res2 h, fun t => ?_, povp (lamp hT), by rw [lam, one_div_div], ?_⟩
  · rw [res2 h, res2 h t, add_div, neg_add, rpow_add zero_lt_two, pol hT]; ring
  · obtain ⟨a, b⟩ := ln2m; have p := ln2p
    rw [abs_lt]; constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ p]; linarith
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ p]; linarith
example := zapis_s_potenco _ 3 (pri 5 (lam 3)) (by norm_num)
/-- Po n razpolovnih časih ostane 2⁻ⁿ.
pomozno -/
theorem pon {N : ℝ → ℝ} {T : ℝ} (h : Razpad (lam T) N) (hT : 0 < T) (n : ℕ) : N (n * T) = N 0 / 2 ^ n := by
  rw [res2 h, mul_div_cancel_right₀ _ hT.ne', rpow_neg zero_le_two, rpow_natCast]; rfl
/-- Premisli: tri in štirje razpolovni časi; število nikoli ne doseže nič.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#osmina
besedilo: »Po treh razpolovnih časih ostane osmina, po štirih šestnajstina. Pričakovano število jeder nikoli ne pade na nič: vsak razpolovni čas razpolovi ostanek, ne prvotne količine. Linearno sklepanje »v dveh polovicah vse« je napačno.« -/
theorem osmina (N : ℝ → ℝ) (T : ℝ) (h : Razpad (lam T) N) (hT : 0 < T) (h0 : 0 < N 0) : N (3 * T) = N 0 / 8 ∧ N (4 * T) = N 0 / 16 ∧ (∀ t, 0 < N t) ∧ (∀ t, N (t + T) = N t / 2) ∧
    N (2 * T) ≠ 0 := by
  have a := pon h hT 3; have b := pon h hT 4
  have p : ∀ t, 0 < N t := fun t => by rw [res h]; positivity
  exact ⟨by rw [show 3 * T = ((3 : ℕ) : ℝ) * T by norm_num, a]; norm_num, by rw [show 4 * T = ((4 : ℕ) : ℝ) * T by norm_num, b]; norm_num, p, (zapis_s_potenco N T h hT).2.1, (p _).ne'⟩
example := osmina _ 3 (pri 5 (lam 3)) (by norm_num) (by norm_num)

/-! ## Aktivnost -/

/-- Aktivnost: število razpadov na enoto časa. -/
noncomputable def Akt (N : ℝ → ℝ) (t : ℝ) : ℝ := -deriv N t
/-- pomozno -/ theorem akt {N : ℝ → ℝ} {l : ℝ} (h : Razpad l N) (t : ℝ) : Akt N t = l * N t := by rw [Akt, (h t).deriv, neg_neg]
/-- pomozno -/ theorem akt0 {N : ℝ → ℝ} {l : ℝ} (h : Razpad l N) (t : ℝ) : Akt N t = Akt N 0 * exp (-l * t) := by rw [akt h, akt h, res h t]; ring
/-- pomozno -/ theorem akt2 {N : ℝ → ℝ} {T : ℝ} (h : Razpad (lam T) N) (t : ℝ) : Akt N t = Akt N 0 * (2 : ℝ) ^ (-(t / T)) := by rw [akt0 h, ob]
/-- Vzorec z dano začetno aktivnostjo obstaja.
pomozno -/
theorem vz (R0 : ℝ) {T : ℝ} (hT : 0 < T) : Razpad (lam T) (fun t => R0 / lam T * exp (-lam T * t)) ∧ Akt (fun t => R0 / lam T * exp (-lam T * t)) 0 = R0 := by
  have a := pri (R0 / lam T) (lam T); have := (lamp hT).ne'
  exact ⟨a, by rw [akt a]; simp only [mul_zero, exp_zero, mul_one]; field_simp⟩
/-- pomozno -/ theorem vz1 (R0 : ℝ) {T : ℝ} (hT : 0 < T) : Razpad (lam T) (fun t => R0 / lam T * exp (-lam T * t)) := (vz R0 hT).1
/-- pomozno -/ theorem vz2 (R0 : ℝ) {T : ℝ} (hT : 0 < T) : Akt (fun t => R0 / lam T * exp (-lam T * t)) 0 = R0 := (vz R0 hT).2
/-- Definicija aktivnosti: hitrost razpadanja −dN/dt je pri zakonu razpada λN; število razpadlih jeder N₀ − N(t) raste natanko s to hitrostjo.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#aktivnost
besedilo: »$$R = -\frac{\mathrm{d}N}{\mathrm{d}t} = \lambda N.$$« -/
theorem aktivnost (N : ℝ → ℝ) (l t : ℝ) (h : Razpad l N) : -deriv N t = l * N t ∧ HasDerivAt (fun s => N 0 - N s) (l * N t) t := by
  refine ⟨akt h t, ((h t).const_sub (N 0)).congr_deriv (neg_neg _)⟩
example := aktivnost _ 2 1 (pri 5 2)
/-- Razlaga: aktivnost in število jeder padata v istem razmerju.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#isti-zakon
besedilo: »Ker je $R$ sorazmerna z $N$, pada z istim zakonom:« -/
theorem isti_zakon (N : ℝ → ℝ) (l t : ℝ) (h : Razpad l N) (hl : 0 < l) : Akt N t / Akt N 0 = N t / N 0 := by rw [akt h, akt h, mul_div_mul_left _ _ hl.ne']
example := isti_zakon _ 2 1 (pri 5 2) two_pos
/-- Razlaga: zakon za aktivnost; velja, ker je R = λN.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#aktivnost-pada
besedilo: »$$R(t) = R_0\,e^{-\lambda t}.$$« -/
theorem aktivnost_pada (N : ℝ → ℝ) (l : ℝ) (h : Razpad l N) (t : ℝ) : Akt N t = Akt N 0 * exp (-l * t) := akt0 h t
example := aktivnost_pada _ 2 (pri 5 2) 1
/-- pomozno -/ theorem jeder {N : ℝ → ℝ} {T : ℝ} (hT : 0 < T) (h : Razpad (lam T) N) (t : ℝ) : N t = Akt N t / lam T ∧ N t = Akt N t * T / log 2 := by
  have := (lamp hT).ne'; have := ln2p.ne'
  rw [akt h]; exact ⟨by field_simp, by unfold lam; field_simp⟩
/-- Razlaga: dva vzorca z enako aktivnostjo ob času t; daljši razpolovni čas pomeni več jeder.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#enaka-aktivnost
besedilo: »Iz $R = \lambda N$ sledi pomembna posledica: pri enaki aktivnosti ima izotop z daljšim razpolovnim časom **več** jeder.« -/
theorem enaka_aktivnost (N M : ℝ → ℝ) (T S t : ℝ) (hT : 0 < T) (h : Razpad (lam T) N) (k : Razpad (lam S) M) (e : Akt N t = Akt M t) (p : 0 < Akt N t) (hS : T < S) :
    N t < M t ∧ M t / N t = S / T := by
  have a := (jeder hT h t).2; have b := (jeder (hT.trans hS) k t).2; have l := ln2p
  rw [← e] at b
  refine ⟨by rw [a, b]; gcongr, by rw [a, b]; field_simp⟩
example := enaka_aktivnost _ _ 1 2 0 one_pos (vz1 5 one_pos) (vz1 5 two_pos) (by rw [(vz2 5 one_pos), (vz2 5 two_pos)]) (by rw [(vz2 5 one_pos)]; norm_num) one_lt_two

/-! ## Primer 1: tehnecij -/

/-- Formula primera: aktivnost s potenco 2.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#aktivnost-potenca
besedilo: »$R(t) = R_0 \cdot 2^{-t/t_{1/2}}$« -/
theorem aktivnost_potenca (N : ℝ → ℝ) (T : ℝ) (h : Razpad (lam T) N) (t : ℝ) : Akt N t = Akt N 0 * (2 : ℝ) ^ (-(t / T)) := akt2 h t
example := aktivnost_potenca _ 6 (pri 5 (lam 6)) 1
/-- Primer 1, korak 1: R₀ = 800, T = 6, t = 6.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#tehnecij-13
besedilo: »Ob 13.00 je minil točno en razpolovni čas: $R = 800 \cdot 2^{-1}\,\mathrm{MBq} = 400\,\mathrm{MBq}$.« -/
theorem tehnecij_13 (N : ℝ → ℝ) (h : Razpad (lam 6.0) N) (h0 : Akt N 0 = 800) : Akt N 6.0 = 800 * (2 : ℝ) ^ (-1 : ℝ) ∧ Akt N 6.0 = 400 := by
  rw [akt2 h, h0, div_self (by norm_num), rpow_neg_one]; norm_num
example := tehnecij_13 _ (vz1 800 (by positivity)) (vz2 800 (by positivity))
/-- pomozno -/ theorem p15 : 0.3535 < (2 : ℝ) ^ (-1.5 : ℝ) ∧ (2 : ℝ) ^ (-1.5 : ℝ) < 0.3536 :=
  ⟨pw_sp _ 1.5 3 2 (by positivity) (by positivity) (by norm_num) (by norm_num), pw_zg _ 1.5 3 2 (by positivity) (by positivity) (by norm_num) (by norm_num)⟩
/-- Primer 1, korak 2: devet ur.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#tehnecij-16
besedilo: »Ob 16.00 je minilo $9{,}0/6{,}0 = 1{,}5$ razpolovnega časa: $R = 800 \cdot 2^{-1{,}5}\,\mathrm{MBq} \approx 800 \cdot 0{,}354\,\mathrm{MBq} \approx 283\,\mathrm{MBq}$.« -/
theorem tehnecij_16 (N : ℝ → ℝ) (h : Razpad (lam 6.0) N) (h0 : Akt N 0 = 800) :
    (9.0 / 6.0 : ℝ) = 1.5 ∧ Akt N 9.0 = 800 * (2 : ℝ) ^ (-1.5 : ℝ) ∧ |(2 : ℝ) ^ (-1.5 : ℝ) - 0.354| < 0.0005 ∧ |(800 * 0.354 : ℝ) - 283| < 0.5 ∧ |Akt N 9.0 - 283| < 0.5 := by
  obtain ⟨a, b⟩ := p15
  have e : Akt N 9.0 = 800 * (2 : ℝ) ^ (-1.5 : ℝ) := by rw [akt2 h, h0]; norm_num
  refine ⟨by norm_num, e, ?_, by norm_num [abs_lt], ?_⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [e, abs_lt]; constructor <;> linarith
example := tehnecij_16 _ (vz1 800 (by positivity)) (vz2 800 (by positivity))
/-- Primer 1, korak 3: po enem in pol razpolovnega časa aktivnost ni povprečje (300) vrednosti po enem in dveh.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#tehnecij-smiselnost
besedilo: »vrednost je med $400\,\mathrm{MBq}$ (en razpolovni čas) in $200\,\mathrm{MBq}$ (dva), a ne na sredini ($300\,\mathrm{MBq}$), ker aktivnost pada eksponentno, ne linearno.« -/
theorem tehnecij_smiselnost (N : ℝ → ℝ) (h : Razpad (lam 6.0) N) (h0 : Akt N 0 = 800) :
    Akt N 6.0 = 400 ∧ Akt N 12.0 = 200 ∧ 200 < Akt N 9.0 ∧ Akt N 9.0 < (400 + 200) / 2 ∧ ((400 + 200) / 2 : ℝ) = 300 := by
  obtain ⟨-, e, -, -, -⟩ := tehnecij_16 N h h0; obtain ⟨a, b⟩ := p15
  refine ⟨(tehnecij_13 N h h0).2, ?_, by rw [e]; linarith, by rw [e]; linarith, by norm_num⟩
  rw [akt2 h, h0, show (-(12.0 / 6.0) : ℝ) = -((2 : ℕ) : ℝ) by norm_num, rpow_neg zero_le_two, rpow_natCast]; norm_num
example := tehnecij_smiselnost _ (vz1 800 (by positivity)) (vz2 800 (by positivity))

/-! ## Primer 2: kisik -/

/-- Formula primera: vezavna energija iz energijske bilance in Q kot razlika mas; vezavna energija je Q nastanka jedra iz ločenih atomov vodika in nevtronov.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#formula-kisik
besedilo: »$W_v = \left[Z\,m(^1\mathrm{H}) + N\,m_n - m(^A\mathrm{X})\right]c^2$; $Q = \left(\sum m_{pred} - \sum m_{po}\right)c^2$« -/
theorem formula_kisik (Z N mH mn M c W Q : ℝ) (pred po : List ℝ) (h : M * c ^ 2 + W = Z * (mH * c ^ 2) + N * (mn * c ^ 2)) (k : (pred.map (· * c ^ 2)).sum = (po.map (· * c ^ 2)).sum + Q) :
    W = (Z * mH + N * mn - M) * c ^ 2 ∧ Q = (pred.sum - po.sum) * c ^ 2 := ⟨by linear_combination h, vrednost_q pred po c Q k⟩
example := formula_kisik 1 1 1 1 1 1 1 1 [3, 2] [4] (by norm_num) (by norm_num)
/-- Primer 2, korak 1.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#kisik-deli
besedilo: »Masa delov: $8 \cdot 1{,}007825 + 8 \cdot 1{,}008665 = 8{,}062600 + 8{,}069320 = 16{,}131920\,\mathrm{u}$.« -/
theorem kisik_deli (Z N mH mn : ℝ) (h1 : Z = 8) (h2 : N = 8) (h3 : mH = 1.007825) (h4 : mn = 1.008665) :
    Z * mH = 8.062600 ∧ N * mn = 8.069320 ∧ Z * mH + N * mn = 16.131920 := by rw [h1, h2, h3, h4]; norm_num
example := kisik_deli _ _ _ _ rfl rfl rfl rfl
/-- Primer 2, korak 2.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#kisik-defekt
besedilo: »Masni defekt: $16{,}131920 - 15{,}994915 = 0{,}137005\,\mathrm{u}$.« -/
theorem kisik_defekt (M : ℝ) (h : M = 15.994915) : 8 * 1.007825 + 8 * 1.008665 - M = 16.131920 - 15.994915 ∧ 8 * 1.007825 + 8 * 1.008665 - M = 0.137005 := by rw [h]; norm_num
example := kisik_defekt _ rfl
/-- Primer 2, korak 3.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#kisik-vezavna
besedilo: »Vezavna energija: $W_v = 0{,}137005 \cdot 931{,}494\,\mathrm{MeV} \approx 127{,}6\,\mathrm{MeV}$; na nukleon $127{,}6/16 \approx 7{,}98\,\mathrm{MeV}$.« -/
theorem kisik_vezavna : Wv 8 8 15.994915 = 0.137005 * 931.494 ∧ |Wv 8 8 15.994915 - 127.6| < 0.05 ∧ |Wv 8 8 15.994915 / 16 - 7.98| < 0.005 ∧ |(127.6 / 16 : ℝ) - 7.98| < 0.0051 := by
  unfold Wv Eu; norm_num [abs_lt]
/-- Primer 2, korak 4: 4 ⁴He → ¹⁶O.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#kisik-q
besedilo: »Vrednost $Q$: $4 \cdot 4{,}002603 - 15{,}994915 = 0{,}015497\,\mathrm{u}$, torej $Q \approx 0{,}015497 \cdot 931{,}494\,\mathrm{MeV} \approx 14{,}4\,\mathrm{MeV} > 0$.« -/
theorem kisik_q (Q : ℝ) (h : Q = ([4.002603, 4.002603, 4.002603, 4.002603].sum - [15.994915].sum) * Eu) :
    (4 * 4.002603 - 15.994915 : ℝ) = 0.015497 ∧ Q = 0.015497 * 931.494 ∧ |Q - 14.4| < 0.05 ∧ 0 < Q := by rw [h]; norm_num [Eu, abs_lt]
example := kisik_q _ rfl
/-- Primer 2, korak 5: natančna razlika vezavnih energij je enaka Q; z zaokroženimi vrednostmi 14,4.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#kisik-preizkus
besedilo: »Preizkus z vezavnimi energijami: $127{,}6 - 4 \cdot 28{,}30 = 14{,}4\,\mathrm{MeV}$. ✓ Elektronske mase se pri obeh računih odštejejo.« -/
theorem kisik_preizkus : (127.6 - 4 * 28.30 : ℝ) = 14.4 ∧ Wv 8 8 15.994915 - 4 * Wv 2 2 4.002603 = (4 * 4.002603 - 15.994915) * Eu := by unfold Wv Eu; norm_num
/-- Primer 2, korak 6: vezavna energija na nukleon je pri kisiku večja kot pri heliju, zlivanje sprosti 14,4 MeV.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#kisik-odgovor
besedilo: »ima $W_v \approx 127{,}6\,\mathrm{MeV}$ in $7{,}98\,\mathrm{MeV}$ na nukleon, kar je več kot helij ($7{,}07\,\mathrm{MeV}$). Pri nastanku kisika iz helija se sprosti okoli $14{,}4\,\mathrm{MeV}$« -/
theorem kisik_odgovor : |Wv 8 8 15.994915 - 127.6| < 0.05 ∧ |Wv 8 8 15.994915 / 16 - 7.98| < 0.005 ∧ |Wv 2 2 4.002603 / 4 - 7.07| < 0.005 ∧
    Wv 2 2 4.002603 / 4 < Wv 8 8 15.994915 / 16 ∧ |Wv 8 8 15.994915 - 4 * Wv 2 2 4.002603 - 14.4| < 0.05 := by unfold Wv Eu; norm_num [abs_lt]

/-! ## Primer 3: fosfor -/

/-- Mejni čas: R(t) = Rm natanko pri t = ln(R₀/Rm)/λ.
pomozno -/
theorem mejni_cas {N : ℝ → ℝ} {l Rm t : ℝ} (h : Razpad l N) (hl : 0 < l) (h0 : 0 < Akt N 0) (hm : 0 < Rm) : Akt N t = Rm ↔ t = 1 / l * log (Akt N 0 / Rm) := by
  rw [akt0 h, log_div h0.ne' hm.ne']
  constructor
  · intro e
    have := congrArg log e; rw [log_mul h0.ne' (exp_ne_zero _), log_exp] at this
    field_simp; linarith
  · intro e
    rw [e, show -l * (1 / l * (log (Akt N 0) - log Rm)) = log Rm - log (Akt N 0) by field_simp; ring, exp_sub, exp_log hm, exp_log h0]; field_simp
/-- Formula primera (razpadna konstanta, število jeder, aktivnost, mejni čas, vrednost Q iz mas atomov).
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#formula-fosfor
besedilo: »$\lambda = \dfrac{\ln 2}{t_{1/2}}$, $N = \dfrac{R}{\lambda}$, $R(t) = R_0\,e^{-\lambda t}$, $t_m = \dfrac{1}{\lambda}\ln\dfrac{R_0}{R_m}$, $Q = \left[m(^{32}\mathrm{P}) - m(^{32}\mathrm{S})\right]c^2$« -/
theorem formula_fosfor (N : ℝ → ℝ) (T Rm t : ℝ) (h : Razpad (lam T) N) (hT : 0 < T) (h0 : 0 < N 0) (hm : 0 < Rm) :
    (N T = N 0 / 2 ∧ lam T = log 2 / T) ∧ N t = Akt N t / lam T ∧ Akt N t = Akt N 0 * exp (-lam T * t) ∧ (Akt N t = Rm ↔ t = 1 / lam T * log (Akt N 0 / Rm)) ∧
      ∀ mP mS me c Q : ℝ, (mP - 15 * me) * c ^ 2 = (mS - (15 + 1) * me) * c ^ 2 + me * c ^ 2 + Q → Q = (mP - mS) * c ^ 2 := by
  have p : 0 < Akt N 0 := by rw [akt h]; exact mul_pos (lamp hT) h0
  refine ⟨⟨by rw [res2 h, pol hT]; ring, rfl⟩, (jeder hT h t).1, akt0 h t, mejni_cas h (lamp hT) p hm, fun mP mS me c Q k => by linear_combination -k⟩
example := formula_fosfor _ 3 1 1 (pri 5 (lam 3)) (by norm_num) (by norm_num) one_pos
example := (formula_fosfor _ 3 1 1 (pri 5 (lam 3)) (by norm_num) (by norm_num) one_pos).2.2.2.2 3 2 0 1 1 (by norm_num)
/-- pomozno -/ theorem lm {T a b : ℝ} (hT : 0 < T) (h1 : a * T < 0.69314718) (h2 : 0.69314719 < b * T) : a < lam T ∧ lam T < b := by
  obtain ⟨p, q⟩ := ln2m; unfold lam
  exact ⟨by rw [lt_div_iff₀ hT]; linarith, by rw [div_lt_iff₀ hT]; linarith⟩
/-- Razpadna konstanta fosforja v s⁻¹.
pomozno -/
theorem lP : 5.6219e-7 < lam (14.27 * 86400) ∧ lam (14.27 * 86400) < 5.6220e-7 := lm (by norm_num) (by norm_num) (by norm_num)
/-- Primer 3, korak 1.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#fosfor-lambda
besedilo: »(a) Razpolovni čas v sekundah: $t_{1/2} = 14{,}27 \cdot 86\,400\,\mathrm{s} \approx 1{,}233 \cdot 10^6\,\mathrm{s}$, zato $\lambda = 0{,}6931/1{,}233 \cdot 10^6\,\mathrm{s^{-1}} \approx 5{,}62 \cdot 10^{-7}\,\mathrm{s^{-1}}$.« -/
theorem fosfor_lambda : |(14.27 * 86400 : ℝ) - 1.233 * 10 ^ 6| < 0.0005 * 10 ^ 6 ∧ |0.6931 / (1.233 * 10 ^ 6) - 5.62 * 10 ^ (-7 : ℤ)| < (0.005 * 10 ^ (-7 : ℤ) : ℝ) ∧
    |lam (14.27 * 86400) - 5.62 * 10 ^ (-7 : ℤ)| < 0.005 * 10 ^ (-7 : ℤ) := by
  obtain ⟨a, b⟩ := lP
  refine ⟨by norm_num [abs_lt], by norm_num [abs_lt], ?_⟩
  rw [abs_lt]; constructor <;> norm_num at * <;> linarith
/-- pomozno -/ theorem nP {N : ℝ → ℝ} (h : Razpad (lam (14.27 * 86400)) N) (h0 : Akt N 0 = 3.7 * 10 ^ 7) : 6.5812 * 10 ^ 13 < N 0 ∧ N 0 < 6.5815 * 10 ^ 13 := by
  obtain ⟨a, b⟩ := lP
  rw [(jeder (by positivity) h 0).1, h0]; have p := lamp (T := 14.27 * 86400) (by positivity)
  constructor
  · rw [lt_div_iff₀ p]; linarith
  · rw [div_lt_iff₀ p]; linarith
/-- Primer 3, korak 2: 37 MBq v s⁻¹ in λ v s⁻¹.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#fosfor-jedra
besedilo: »Število jeder: $N_0 = R_0/\lambda = 3{,}7 \cdot 10^7/5{,}62 \cdot 10^{-7} \approx 6{,}58 \cdot 10^{13}$« -/
theorem fosfor_jedra (N : ℝ → ℝ) (h : Razpad (lam (14.27 * 86400)) N) (h0 : Akt N 0 = 3.7 * 10 ^ 7) :
    N 0 = Akt N 0 / lam (14.27 * 86400) ∧ |3.7 * 10 ^ 7 / (5.62 * 10 ^ (-7 : ℤ)) - 6.58 * 10 ^ 13| < (0.005 * 10 ^ 13 : ℝ) ∧ |N 0 - 6.58 * 10 ^ 13| < 0.005 * 10 ^ 13 := by
  obtain ⟨a, b⟩ := nP h h0
  exact ⟨(jeder (by positivity) h 0).1, by norm_num [abs_lt], by rw [abs_lt]; constructor <;> linarith⟩
example := fosfor_jedra _ (vz1 (3.7 * 10 ^ 7) (by positivity)) (vz2 (3.7 * 10 ^ 7) (by positivity))
/-- Primer 3, korak 3: masa N₀ atomov po 31,973907 u; 1 ng = 10⁻¹² kg.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#fosfor-masa
besedilo: »Masa: $m = N_0 \cdot 31{,}97\,\mathrm{u} \approx 6{,}58 \cdot 10^{13} \cdot 31{,}97 \cdot 1{,}66054 \cdot 10^{-27}\,\mathrm{kg} \approx 3{,}49 \cdot 10^{-12}\,\mathrm{kg}$, torej okoli $3{,}5\,\mathrm{ng}$.« -/
theorem fosfor_masa (N : ℝ → ℝ) (h : Razpad (lam (14.27 * 86400)) N) (h0 : Akt N 0 = 3.7 * 10 ^ 7) :
    |6.58 * 10 ^ 13 * 31.97 * (1.66054 * 10 ^ (-27 : ℤ)) - 3.49 * 10 ^ (-12 : ℤ)| < (0.005 * 10 ^ (-12 : ℤ) : ℝ) ∧
      |N 0 * 31.973907 * (1.66054 * 10 ^ (-27 : ℤ)) - 3.49 * 10 ^ (-12 : ℤ)| < 0.005 * 10 ^ (-12 : ℤ) ∧ |N 0 * 31.973907 * (1.66054 * 10 ^ (-27 : ℤ)) / 10 ^ (-12 : ℤ) - 3.5| < 0.05 := by
  obtain ⟨a, b⟩ := nP h h0
  refine ⟨by norm_num [abs_lt], ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at * <;> linarith
example := fosfor_masa _ (vz1 (3.7 * 10 ^ 7) (by positivity)) (vz2 (3.7 * 10 ^ 7) (by positivity))
/-- pomozno -/ theorem p30 : 0.2328 < (2 : ℝ) ^ (-(30 / 14.27) : ℝ) ∧ (2 : ℝ) ^ (-(30 / 14.27) : ℝ) < 0.2329 :=
  ⟨pw_sp _ _ 82 39 (by positivity) (by positivity) (by norm_num) (by norm_num), pw_zg _ _ 185 88 (by positivity) (by positivity) (by norm_num) (by norm_num)⟩
/-- Primer 3, korak 4: časi v dneh, aktivnost v MBq.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#fosfor-30-dni
besedilo: »(b) $R = 37\,\mathrm{MBq} \cdot 2^{-30/14{,}27} \approx 37 \cdot 0{,}233\,\mathrm{MBq} \approx 8{,}6\,\mathrm{MBq}$.« -/
theorem fosfor_30 (N : ℝ → ℝ) (h : Razpad (lam 14.27) N) (h0 : Akt N 0 = 37) : Akt N 30 = 37 * (2 : ℝ) ^ (-(30 / 14.27) : ℝ) ∧ |(2 : ℝ) ^ (-(30 / 14.27) : ℝ) - 0.233| < 0.0005 ∧
    |(37 * 0.233 : ℝ) - 8.6| < 0.05 ∧ |Akt N 30 - 8.6| < 0.05 := by
  obtain ⟨a, b⟩ := p30
  have e : Akt N 30 = 37 * (2 : ℝ) ^ (-(30 / 14.27) : ℝ) := by rw [akt2 h, h0]
  refine ⟨e, ?_, by norm_num [abs_lt], ?_⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [e, abs_lt]; constructor <;> linarith
example := fosfor_30 _ (vz1 37 (by positivity)) (vz2 37 (by positivity))
/-- pomozno -/ theorem l37 : 11.85 * log 2 < log 3700 ∧ log 3700 < 11.854 * log 2 := by
  have a := lb_sp 3700 237 20 (by positivity) (by norm_num); have b := lb_zg 3700 486 41 (by positivity) (by positivity) (by norm_num); have := ln2p
  constructor
  · refine lt_of_le_of_lt ?_ a; push_cast; gcongr; norm_num
  · refine lt_of_lt_of_le b ?_; push_cast; gcongr; norm_num
/-- Primer 3, korak 5: časi v dneh, aktivnosti v Bq (37 MBq in 10 kBq); od t naprej je aktivnost pod mejo.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#fosfor-meja
besedilo: »(c) Iz $R_m = R_0 \cdot 2^{-t_m/t_{1/2}}$: $t_m = t_{1/2}\log_2(R_0/R_m) = 14{,}27\,\mathrm{d} \cdot \log_2 3700 \approx 14{,}27 \cdot 11{,}85\,\mathrm{d} \approx 169\,\mathrm{d}$.« -/
theorem fosfor_meja (N : ℝ → ℝ) (t : ℝ) (h : Razpad (lam 14.27) N) (h0 : Akt N 0 = 3.7 * 10 ^ 7) (ht : 10 * 10 ^ 3 = Akt N 0 * (2 : ℝ) ^ (-(t / 14.27))) :
    t = 14.27 * logb 2 (3.7 * 10 ^ 7 / (10 * 10 ^ 3)) ∧ t = 14.27 * logb 2 3700 ∧ |logb 2 3700 - 11.85| < 0.005 ∧ |t - 169| < 0.5 ∧ (∀ s, t < s → Akt N s < 10 * 10 ^ 3) := by
  have l := ln2p; obtain ⟨a, b⟩ := l37
  have e : t = 14.27 * logb 2 3700 := by
    have k : (2 : ℝ) ^ (-(t / 14.27)) = 1 / 3700 := by rw [h0] at ht; norm_num at ht ⊢; linarith
    have := congrArg log k
    rw [log_rpow zero_lt_two, one_div, log_inv, neg_mul, neg_inj, div_mul_eq_mul_div, div_eq_iff (by norm_num)] at this
    unfold logb; rw [← mul_div_assoc, eq_div_iff l.ne']; linarith
  have q : 11.85 < logb 2 3700 ∧ logb 2 3700 < 11.854 := by unfold logb; exact ⟨by rw [lt_div_iff₀ l]; exact a, by rw [div_lt_iff₀ l]; exact b⟩
  refine ⟨by rw [e]; norm_num, e, by rw [abs_lt]; constructor <;> linarith [q.1, q.2], by rw [e, abs_lt]; constructor <;> linarith [q.1, q.2], fun s hs => ?_⟩
  have := rpow_lt_rpow_of_exponent_lt one_lt_two (show -(s / 14.27) < -(t / 14.27) from neg_lt_neg (by gcongr))
  rw [ht, akt2 h s, h0]; linarith
/-- pomozno -/ theorem meja_p : (10 * 10 ^ 3 : ℝ) = 3.7 * 10 ^ 7 * (2 : ℝ) ^ (-(14.27 * logb 2 3700 / 14.27)) := by
  rw [mul_div_cancel_left₀ _ (by norm_num), rpow_neg zero_le_two, rpow_logb zero_lt_two (by norm_num) (by norm_num)]; norm_num
example := fosfor_meja _ (14.27 * logb 2 3700) (vz1 (3.7 * 10 ^ 7) (by positivity)) (vz2 (3.7 * 10 ^ 7) (by positivity)) (by rw [(vz2 (3.7 * 10 ^ 7) (by positivity))]; exact meja_p)
/-- Primer 3, korak 6: jedro ³²P (Z = 15) preide v ³²S (Z = 16) in elektron, mase atomov vsebujejo ovojnici.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#fosfor-q
besedilo: »Pri razpadu $\beta^-$ ima hčerinski atom en elektron več v ovojnici, kar atomske mase že upoštevajo, zato $Q = (31{,}973907 - 31{,}972071) \cdot 931{,}494\,\mathrm{MeV} \approx 0{,}001836 \cdot 931{,}494\,\mathrm{MeV} \approx 1{,}71\,\mathrm{MeV}$.« -/
theorem fosfor_q (me Q : ℝ) (h : (31.973907 - 15 * me) * Eu = (31.972071 - (15 + 1) * me) * Eu + me * Eu + Q) :
    Q = (31.973907 - 31.972071) * 931.494 ∧ (31.973907 - 31.972071 : ℝ) = 0.001836 ∧ |Q - 1.71| < 0.005 := by
  have e : Q = (31.973907 - 31.972071) * Eu := by linear_combination -h
  rw [e]; unfold Eu; norm_num [abs_lt]
example := fosfor_q 0 ((31.973907 - 31.972071) * Eu) (by ring)

/-! ## Primer 4: ogljik -/

/-- Formula primera: starost iz razmerja aktivnosti.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#starost-formula
besedilo: »$\lambda = \dfrac{\ln 2}{t_{1/2}}$, $t = \dfrac{1}{\lambda}\ln\dfrac{R_0}{R}$« -/
theorem starost_formula (N : ℝ → ℝ) (T R t : ℝ) (h : Razpad (lam T) N) (hT : 0 < T) (h0 : 0 < Akt N 0) (hR : 0 < R) :
    lam T = log 2 / T ∧ (Akt N t = R ↔ t = 1 / lam T * log (Akt N 0 / R)) := ⟨rfl, mejni_cas h (lamp hT) h0 hR⟩
example := starost_formula _ 3 1 1 (vz1 5 (by positivity)) (by norm_num) (by rw [(vz2 5 (by positivity))]; norm_num) one_pos
/-- pomozno -/ theorem lC : 1.20965e-4 < lam 5730 ∧ lam 5730 < 1.2098e-4 := lm (by norm_num) (by norm_num) (by norm_num)
/-- Primer 4, korak 1: na leto.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#ogljik-lambda
besedilo: »Razpadna konstanta: $\lambda = 0{,}6931/5730$ na leto $\approx 1{,}210 \cdot 10^{-4}$ na leto.« -/
theorem ogljik_lambda : |0.6931 / 5730 - 1.210 * 10 ^ (-4 : ℤ)| < (0.0005 * 10 ^ (-4 : ℤ) : ℝ) ∧ |lam 5730 - 1.210 * 10 ^ (-4 : ℤ)| < 0.0005 * 10 ^ (-4 : ℤ) := by
  obtain ⟨a, b⟩ := lC
  exact ⟨by norm_num [abs_lt], by rw [abs_lt]; constructor <;> norm_num at * <;> linarith⟩
/-- pomozno -/ theorem l03 : 33 / 19 * log 2 < log (1 / 0.30) ∧ log (1 / 0.30) < 205 / 118 * log 2 :=
  ⟨by have := lb_sp (1 / 0.30) 33 19 (by positivity) (by norm_num); push_cast at this; exact this,
   by have := lb_zg (1 / 0.30) 205 118 (by positivity) (by positivity) (by norm_num); push_cast at this; exact this⟩
/-- Primer 4, rešitev: les, v katerem je aktivnost padla na 30 %; po enem in dveh razpolovnih časih bi bila 50 % in 25 %.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#starost-lesa
besedilo: »$t = \ln(1/0{,}30)/1{,}210 \cdot 10^{-4}$ let $\approx 1{,}204/1{,}210 \cdot 10^{-4}$ let $\approx 9950$ let. Dva razpolovna časa bi dala $25\,\%$, en $50\,\%$; $30\,\%$ je malo nad $25\,\%$, zato je starost malo manj od $2 \cdot 5730 = 11\,460$ let. ✓« -/
theorem starost_lesa (N : ℝ → ℝ) (t : ℝ) (h : Razpad (lam 5730) N) (h0 : 0 < Akt N 0) (ht : Akt N t = 0.30 * Akt N 0) :
    t = log (1 / 0.30) / lam 5730 ∧ |log (1 / 0.30) - 1.204| < 0.0005 ∧ |1.204 / (1.210 * 10 ^ (-4 : ℤ)) - 9950| < (5 : ℝ) ∧ |t - 9950| < 5 ∧
      Akt N (2 * 5730) = 0.25 * Akt N 0 ∧ Akt N 5730 = 0.50 * Akt N 0 ∧ 5730 < t ∧ t < 2 * 5730 ∧ (2 * 5730 : ℝ) = 11460 := by
  obtain ⟨a, b⟩ := l03; obtain ⟨p, q⟩ := ln2m; have l := ln2p
  have e : t = log (1 / 0.30) / lam 5730 := by
    have := (mejni_cas h (lamp (by positivity)) h0 (by positivity)).1 ht
    rw [this, div_mul_cancel_right₀ h0.ne', one_div, one_div, inv_mul_eq_div]
  have e' : t = 5730 * (log (1 / 0.30) / log 2) := by rw [e]; unfold lam; field_simp
  have u : 33 / 19 < log (1 / 0.30) / log 2 ∧ log (1 / 0.30) / log 2 < 205 / 118 := ⟨by rw [lt_div_iff₀ l]; exact a, by rw [div_lt_iff₀ l]; exact b⟩
  refine ⟨e, by rw [abs_lt]; constructor <;> linarith, by norm_num [abs_lt], by rw [e', abs_lt]; constructor <;> linarith [u.1, u.2], ?_, ?_, by rw [e']; linarith [u.1], by rw [e']; linarith [u.2], by norm_num⟩
  · rw [akt2 h, show (-(2 * 5730 / 5730) : ℝ) = -((2 : ℕ) : ℝ) by norm_num, rpow_neg zero_le_two, rpow_natCast]; ring
  · rw [akt2 h, pol (by norm_num)]; ring
/-- Vzorec doseže 30 % aktivnosti.
pomozno -/
theorem les_p : Akt (fun t => 1 / lam 5730 * exp (-lam 5730 * t)) (1 / lam 5730 * log (1 / 0.30)) = 0.30 * Akt (fun t => 1 / lam 5730 * exp (-lam 5730 * t)) 0 := by
  obtain ⟨a, b⟩ := vz 1 (T := 5730) (by norm_num)
  rw [mejni_cas a (lamp (by positivity)) (by rw [b]; norm_num) (by rw [b]; norm_num), b, mul_one]
example := starost_lesa _ _ (vz1 1 (T := 5730) (by positivity)) (by rw [(vz2 1 (T := 5730) (by positivity))]; norm_num) les_p

/-! ## Pogoste napake in povzetek -/

/-- Pogoste napake: po dveh razpolovnih časih ostane četrtina, ne nič.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#linearni-razpad
besedilo: »po dveh razpolovnih časih ostane četrtina.« -/
theorem linearni (N : ℝ → ℝ) (T : ℝ) (h : Razpad (lam T) N) (hT : 0 < T) (h0 : 0 < N 0) : N (2 * T) = N 0 / 4 ∧ N (2 * T) ≠ 0 := by
  have := pon h hT 2
  have e : N (2 * T) = N 0 / 4 := by rw [show 2 * T = ((2 : ℕ) : ℝ) * T by norm_num, this]; norm_num
  exact ⟨e, by rw [e]; positivity⟩
example := linearni _ 3 (pri 5 (lam 3)) (by norm_num) (by norm_num)
/-- Pogoste napake: razpolovni čas D dni je 86400·D sekund; λ na dan je 86400-krat večja od λ na sekundo, zato je R/λ (R v Bq) 86400-krat premajhen.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#enote-lambda
besedilo: »Aktivnost v $\mathrm{Bq}$ je na sekundo; če $\lambda$ izračunaš iz razpolovnega časa v dneh, je $N = R/\lambda$ napačen za faktor $86\,400$.« -/
theorem enote_lambda (R D : ℝ) (hD : 0 < D) : lam D = 86400 * lam (D * 86400) ∧ R / lam (D * 86400) = 86400 * (R / lam D) := by
  have := ln2p; unfold lam; constructor <;> field_simp
example := enote_lambda 1 14.27 (by norm_num)
/-- Pogoste napake: N = R/λ; pri enaki aktivnosti ima izotop s krajšim razpolovnim časom T manj jeder, in to v razmerju razpolovnih časov.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#kratkozivi
besedilo: »pri enaki aktivnosti ima kratkoživ izotop mnogo manj jeder ($N = R/\lambda$).« -/
theorem kratkozivi (N M : ℝ → ℝ) (T S t : ℝ) (hT : 0 < T) (h : Razpad (lam T) N) (k : Razpad (lam S) M) (e : Akt N t = Akt M t) (p : 0 < Akt N t) (hS : T < S) :
    N t = Akt N t / lam T ∧ M t = Akt M t / lam S ∧ N t < M t ∧ N t * S = M t * T := by
  have q := enaka_aktivnost N M T S t hT h k e p hS
  have n : 0 < N t := by rw [(jeder hT h t).2]; have := ln2p; positivity
  exact ⟨(jeder hT h t).1, (jeder (hT.trans hS) k t).1, q.1, by have := q.2; field_simp at this; linarith⟩
example := kratkozivi _ _ 1 2 0 one_pos (vz1 5 one_pos) (vz1 5 two_pos) (by rw [vz2 5 one_pos, vz2 5 two_pos]) (by rw [vz2 5 one_pos]; norm_num) one_lt_two
/-- Pogoste napake: atomska masa Mj + Z me skupaj z maso golega protona da za Z me premajhen masni defekt.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#masa-protona
besedilo: »Če v $W_v$ vzameš atomsko maso jedra $X$ in maso protona, se elektroni ne odštejejo.« -/
theorem masa_protona (Z N Mj mp mn me : ℝ) (hZ : 0 < Z) (he : 0 < me) : (Z * mp + N * mn - (Mj + Z * me)) = (Z * mp + N * mn - Mj) - Z * me ∧
    (Z * mp + N * mn - (Mj + Z * me)) ≠ Z * mp + N * mn - Mj := by
  have := mul_pos hZ he
  exact ⟨by ring, fun h => by linarith⟩
example := masa_protona 2 2 4 1 1 0.1 two_pos (by norm_num)
/-- Povzetek: A = Z + N; energija mase 1 u (z vrednostmi SI, z napako pod 0,0005 MeV).
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#povzetek-jedro
besedilo: »$Z$ protonov, $N = A - Z$ nevtronov; $1\,\mathrm{u}\,c^2 = 931{,}494\,\mathrm{MeV}$.« -/
theorem povzetek_jedro (A Z N : ℤ) : (A = Z + N ↔ N = A - Z) ∧ |1.660539 * 10 ^ (-27 : ℤ) * 299792458 ^ 2 / (1.602176634 * 10 ^ (-13 : ℤ)) - 931.494| < (0.0005 : ℝ) :=
  ⟨by omega, energija_u⟩
/-- Povzetek: vezavna energija iz energijske bilance; od jeder v tabeli lekcije ima železo-56 največ na nukleon, okoli 8,8 MeV.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#povzetek-vezavna
besedilo: »Vezavna energija $W_v = [Z\,m(^1\mathrm{H}) + N\,m_n - m(^A\mathrm{X})]c^2$« -/
theorem povzetek_vezavna (MH MFe MU : ℝ) (hH : 1 * 1.007825 + 1 * 1.008665 - MH = 0.002388) (hFe : 26 * 1.007825 + 30 * 1.008665 - MFe = 0.528463)
    (hU : 92 * 1.007825 + 146 * 1.008665 - MU = 1.934202) : (∀ Z N mH mn M c W : ℝ, M * c ^ 2 + W = Z * (mH * c ^ 2) + N * (mn * c ^ 2) → W = (Z * mH + N * mn - M) * c ^ 2) ∧
      |Wv 26 30 MFe / 56 - 8.8| < 0.05 ∧ ∀ w ∈ [Wv 1 1 MH / 2, Wv 2 2 4.002603 / 4, Wv 6 6 12 / 12, Wv 92 146 MU / 238], w < Wv 26 30 MFe / 56 := by
  refine ⟨fun Z N mH mn M c W h => by linear_combination h, ?_⟩
  unfold Wv Eu; rw [hH, hFe, hU]; norm_num [abs_lt]
example := povzetek_vezavna _ _ _ (sub_sub_cancel _ 0.002388) (sub_sub_cancel _ 0.528463) (sub_sub_cancel _ 1.934202)
/-- Povzetek: Q iz mas; zlivanje štirih ⁴He v ¹⁶O sprosti energijo, prav tako razcep 235 nukleonov s 7,6 na 8,5 MeV vezave na nukleon.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#povzetek-q
besedilo: »$Q = (\sum m_{pred} - \sum m_{po})c^2$.« -/
theorem povzetek_q (pred po : List ℝ) (c Q : ℝ) (h : (pred.map (· * c ^ 2)).sum = (po.map (· * c ^ 2)).sum + Q) : Q = (pred.sum - po.sum) * c ^ 2 ∧
    0 < ([4.002603, 4.002603, 4.002603, 4.002603].sum - [15.994915].sum) * Eu ∧ ∀ A₁ A₂ : ℝ, A₁ + A₂ = 235 → 0 < A₁ * 8.5 + A₂ * 8.5 - 235 * 7.6 :=
  ⟨vrednost_q pred po c Q h, by norm_num [Eu], fun A₁ A₂ e => by rw [(cepitev A₁ A₂ e).2.1]; norm_num⟩
example := povzetek_q [3, 2] [4] 1 1 (by norm_num)
example := (povzetek_q [3, 2] [4] 1 1 (by norm_num)).2.2 95 140 (by norm_num)
/-- Povzetek: zakon, razpolovni čas in povprečni življenjski čas ∫ t·λe^(−λt) dt.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#povzetek-zakon
besedilo: »Zakon razpada $N = N_0e^{-\lambda t}$; $t_{1/2} = \ln 2/\lambda$, $\tau = 1/\lambda$.« -/
theorem povzetek_zakon (N : ℝ → ℝ) (l : ℝ) (h : Razpad l N) (h0 : 0 < N 0) (hl : 0 < l) :
    (∀ t, N t = N 0 * exp (-l * t)) ∧ (∀ T, N T = N 0 / 2 ↔ T = log 2 / l) ∧ ∫ t in Set.Ioi (0 : ℝ), t * (l * exp (-l * t)) = 1 / l :=
  ⟨res h, fun T => razpolovni_cas N l T h h0 hl, povp hl⟩
example := povzetek_zakon _ 2 (pri 5 2) (by norm_num) two_pos
/-- Povzetek: aktivnost −dN/dt.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#povzetek-aktivnost
besedilo: »Aktivnost $R = \lambda N = R_0e^{-\lambda t}$, enota $\mathrm{Bq}$.« -/
theorem povzetek_aktivnost (N : ℝ → ℝ) (l t : ℝ) (h : Razpad l N) : -deriv N t = l * N t ∧ l * N t = l * N 0 * exp (-l * t) := ⟨akt h t, by rw [res h t]; ring⟩
example := povzetek_aktivnost _ 2 1 (pri 5 2)
/-- Za izpit: iz enačbe razpada (za vsak N₀ > 0) sledijo zakon, razpolovni in povprečni življenjski čas.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#izpit-zakon
besedilo: »izpeljavo zakona radioaktivnega razpada iz $\mathrm{d}N = -\lambda N\,\mathrm{d}t$ in zvezi $t_{1/2} = \ln 2/\lambda$, $\tau = 1/\lambda$;« -/
theorem izpit_zakon (N : ℝ → ℝ) (l T τ : ℝ) (h : Razpad l N) (h0 : 0 < N 0) (hl : 0 < l) (hT : N T = N 0 / 2) (hτ : τ = ∫ t in Set.Ioi (0 : ℝ), t * (Akt N t / N 0)) :
    (∀ t, N t = N 0 * exp (-l * t)) ∧ T = log 2 / l ∧ τ = 1 / l := by
  refine ⟨res h, (razpolovni_cas N l T h h0 hl).1 hT, ?_⟩
  rw [hτ, ← povp hl]; congr 1; funext t
  rw [akt h, res h t]; field_simp
/-- pomozno -/ theorem pol_p {l : ℝ} (hl : 0 < l) : 5 * exp (-l * (log 2 / l)) = 5 * exp (-l * 0) / 2 := by
  rw [show -l * (log 2 / l) = -log 2 by field_simp, exp_neg, exp_log zero_lt_two]; simp; ring
example := izpit_zakon _ 2 (log 2 / 2) _ (pri 5 2) (by norm_num) two_pos (pol_p two_pos) rfl
/-- Za izpit: aktivnost kot hitrost razpadanja; znana aktivnost in λ dasta N.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#izpit-aktivnost
besedilo: »definicijo aktivnosti, enoto in zvezo $R = \lambda N$;« -/
theorem izpit_aktivnost (N : ℝ → ℝ) (l t : ℝ) (h : Razpad l N) (hl : 0 < l) : Akt N t = l * N t ∧ N t = Akt N t / l := by rw [akt h]; exact ⟨rfl, by field_simp⟩
example := izpit_aktivnost _ 2 1 (pri 5 2) two_pos

/-! ## Naloga 1: generator tehnecija -/

/-- Zaporedni razpad 1 → 2: jedra 1 razpadajo s konstanto a, jedra 2 iz njih nastajajo in razpadajo s konstanto b; na začetku jih ni. -/
structure Veriga (a b : ℝ) (N₁ N₂ : ℝ → ℝ) : Prop where
  prvi : Razpad a N₁
  drugi : ∀ t, HasDerivAt N₂ (a * N₁ t - b * N₂ t) t
  zacetek : N₂ 0 = 0
/-- pomozno -/ theorem ver {a b : ℝ} {N₁ N₂ : ℝ → ℝ} (hab : a ≠ b) (h : Veriga a b N₁ N₂) (t : ℝ) : N₂ t = a * N₁ 0 / (b - a) * (exp (-a * t) - exp (-b * t)) := by
  have d : b - a ≠ 0 := sub_ne_zero.2 hab.symm
  set C := a * N₁ 0 / (b - a) with hC
  have hC' : C * (b - a) = a * N₁ 0 := by rw [hC]; field_simp
  have k : Razpad b (fun s => N₂ s - C * exp (-a * s)) := fun s => by
    refine ((h.drugi s).sub (pri C a s)).congr_deriv ?_
    rw [res h.prvi s]; linear_combination -exp (-a * s) * hC'
  have := res k t
  simp only [h.zacetek, mul_zero, exp_zero] at this; linarith
/-- Rešitev verige obstaja.
pomozno -/
theorem ver_p {a b : ℝ} (hab : a ≠ b) (N0 : ℝ) : Veriga a b (fun t => N0 * exp (-a * t)) (fun t => a * N0 / (b - a) * exp (-a * t) - a * N0 / (b - a) * exp (-b * t)) := by
  have d : b - a ≠ 0 := sub_ne_zero.2 hab.symm
  refine ⟨pri N0 a, fun t => ?_, by simp⟩
  refine ((pri (a * N0 / (b - a)) a t).sub (pri (a * N0 / (b - a)) b t)).congr_deriv ?_
  field_simp; ring
/-- Naloga 1, korak 1: skupno število jeder se spreminja le zaradi razpadov tehnecija (vsak razpad molibdena da eno jedro tehnecija).
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#veriga-enacbi
besedilo: »(a) Enačbi: $\dot N_1 = -\lambda_1N_1$, $\dot N_2 = \lambda_1N_1 - \lambda_2N_2$ (tehnecij nastaja iz molibdena in razpada sam).« -/
theorem veriga_enacbi (a b t : ℝ) (N₁ N₂ : ℝ → ℝ) (h : Veriga a b N₁ N₂) : deriv N₁ t = -(a * N₁ t) ∧ deriv N₂ t = a * N₁ t - b * N₂ t ∧ deriv (fun s => N₁ s + N₂ s) t = -(b * N₂ t) :=
  ⟨(h.prvi t).deriv, (h.drugi t).deriv, (((h.prvi t).add (h.drugi t)).congr_deriv (by ring)).deriv⟩
example := veriga_enacbi 1 2 1 _ _ (ver_p one_lt_two.ne 5)
/-- Naloga 1, korak 2: edina rešitev z N₂(0) = 0 ima obliko C(e^(−λ₁t) − e^(−λ₂t)), in sicer s tem C.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#veriga-resitev
besedilo: »Prva da $N_1 = N_{10}e^{-\lambda_1t}$. Drugo rešimo z nastavkom $N_2 = C\,(e^{-\lambda_1t} - e^{-\lambda_2t})$, ki izpolni $N_2(0) = 0$; vstavitev da $C = \lambda_1N_{10}/(\lambda_2 - \lambda_1)$.« -/
theorem veriga_resitev (a b : ℝ) (N₁ N₂ : ℝ → ℝ) (hab : a ≠ b) (h : Veriga a b N₁ N₂) : (∀ t, N₁ t = N₁ 0 * exp (-a * t)) ∧
    (∀ t, N₂ t = a * N₁ 0 / (b - a) * (exp (-a * t) - exp (-b * t))) ∧ ∀ C : ℝ, (∀ t, N₂ t = C * (exp (-a * t) - exp (-b * t))) → C = a * N₁ 0 / (b - a) := by
  refine ⟨res h.prvi, ver hab h, fun C hC => ?_⟩
  have e := (hC 1).symm.trans (ver hab h 1)
  refine mul_right_cancel₀ (sub_ne_zero.2 fun k => hab ?_) e
  have := exp_injective k; linarith
example := veriga_resitev 1 2 _ _ one_lt_two.ne (ver_p one_lt_two.ne 5)
/-- pomozno -/ theorem R2 {a b : ℝ} {N₁ N₂ : ℝ → ℝ} (hab : a ≠ b) (h : Veriga a b N₁ N₂) (t : ℝ) : b * N₂ t = Akt N₁ 0 * (b / (b - a)) * (exp (-a * t) - exp (-b * t)) := by
  rw [ver hab h, akt h.prvi]; ring
/-- Naloga 1, korak 3: aktivnost tehnecija λ₂N₂.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#veriga-aktivnost
besedilo: »Z $R_2 = \lambda_2N_2$ in $R_{10} = \lambda_1N_{10}$: $R_2(t) = R_{10}\dfrac{\lambda_2}{\lambda_2 - \lambda_1}\left(e^{-\lambda_1t} - e^{-\lambda_2t}\right)$.« -/
theorem veriga_aktivnost (a b t R₁₀ : ℝ) (N₁ N₂ : ℝ → ℝ) (hab : a ≠ b) (h : Veriga a b N₁ N₂) (h0 : R₁₀ = a * N₁ 0) : b * N₂ t = R₁₀ * (b / (b - a)) * (exp (-a * t) - exp (-b * t)) := by
  rw [R2 hab h, akt h.prvi, h0]
example := veriga_aktivnost 1 2 1 _ _ _ one_lt_two.ne (ver_p one_lt_two.ne 5) rfl
/-- Naloga 1, korak 4: na uro.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#generator-konstanti
besedilo: »Konstanti: $\lambda_1 = 0{,}6931/65{,}94\,\mathrm{h^{-1}} \approx 0{,}01051\,\mathrm{h^{-1}}$, $\lambda_2 = 0{,}6931/6{,}01\,\mathrm{h^{-1}} \approx 0{,}1153\,\mathrm{h^{-1}}$.« -/
theorem generator_konstanti : |0.6931 / 65.94 - 0.01051| < (0.000005 : ℝ) ∧ |0.6931 / 6.01 - 0.1153| < (0.00005 : ℝ) ∧ |lam 65.94 - 0.01051| < 0.000005 ∧ |lam 6.01 - 0.1153| < 0.00005 := by
  obtain ⟨a, b⟩ := lm (T := 65.94) (a := 0.010511) (b := 0.010512) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨d, e⟩ := lm (T := 6.01) (a := 0.1153) (b := 0.11534) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by norm_num [abs_lt], by norm_num [abs_lt], ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
/-- Čas največje aktivnosti: odvod je nič natanko pri t, ki izenači aktivnosti, tam pa je vrednost res največja.
pomozno -/
theorem vrh {a b : ℝ} {N₁ N₂ : ℝ → ℝ} (ha : 0 < a) (hab : a < b) (h : Veriga a b N₁ N₂) (h0 : 0 < N₁ 0) (t : ℝ) : (deriv (fun s => b * N₂ s) t = 0 ↔ a * exp (-a * t) = b * exp (-b * t)) ∧
    (a * exp (-a * t) = b * exp (-b * t) ↔ t = log (b / a) / (b - a)) ∧ (t = log (b / a) / (b - a) → b * N₂ t = Akt N₁ t ∧ ∀ s, b * N₂ s ≤ b * N₂ t) := by
  have hb := ha.trans hab; have d := sub_pos.2 hab
  have e1 : ∀ t, a * N₁ t - b * N₂ t = N₁ 0 * a / (b - a) * (b * exp (-b * t) - a * exp (-a * t)) := fun t => by rw [res h.prvi t, ver hab.ne h]; field_simp; ring
  have q : 0 < N₁ 0 * a / (b - a) := by positivity
  have k : a * exp (-a * t) = b * exp (-b * t) ↔ t = log (b / a) / (b - a) := by
    have z : a * exp (-a * t) = b * exp (-b * t) ↔ exp ((b - a) * t) = b / a := by
      rw [show (b - a) * t = -a * t - -b * t by ring, exp_sub, div_eq_div_iff (exp_ne_zero _) ha.ne', mul_comm]
    rw [z, eq_div_iff d.ne', mul_comm t]
    constructor
    · intro e; rw [← e, log_exp]
    · intro e; rw [e, exp_log (by positivity)]
  refine ⟨?_, k, fun ht => ?_⟩
  · rw [((h.drugi t).const_mul b).deriv, e1, mul_eq_zero, or_iff_right hb.ne', mul_eq_zero, or_iff_right q.ne', sub_eq_zero, eq_comm]
  · have m := k.2 ht
    refine ⟨by rw [akt h.prvi]; have := e1 t; rw [m, sub_self, mul_zero] at this; linarith, fun s => ?_⟩
    have ab : a / b < 1 := (div_lt_one hb).2 hab
    have c := convexOn_exp.2 (Set.mem_univ (-b * (s - t))) (Set.mem_univ 0) (show 0 ≤ a / b by positivity) (sub_nonneg.2 ab.le) (by ring)
    simp only [smul_eq_mul, mul_zero, add_zero, exp_zero, mul_one] at c
    rw [show a / b * (-b * (s - t)) = -a * (s - t) by field_simp] at c
    have c' : b * exp (-a * (s - t)) - a * exp (-b * (s - t)) ≤ b - a := by
      have := mul_le_mul_of_nonneg_left c hb.le
      have e : b * (a / b * exp (-b * (s - t)) + (1 - a / b)) = a * exp (-b * (s - t)) + (b - a) := by field_simp
      linarith
    have x1 : exp (-a * s) = exp (-a * (s - t)) * exp (-a * t) := by rw [← exp_add]; ring_nf
    have x2 : exp (-b * s) = exp (-b * (s - t)) * exp (-b * t) := by rw [← exp_add]; ring_nf
    rw [R2 hab.ne h, R2 hab.ne h]
    have p : 0 < Akt N₁ 0 * (b / (b - a)) := by rw [akt h.prvi]; positivity
    refine mul_le_mul_of_nonneg_left ?_ p.le
    refine le_of_mul_le_mul_left ?_ hb
    calc b * (exp (-a * s) - exp (-b * s)) = exp (-a * t) * (b * exp (-a * (s - t)) - a * exp (-b * (s - t))) := by rw [x1, x2]; linear_combination exp (-b * (s - t)) * m
      _ ≤ exp (-a * t) * (b - a) := mul_le_mul_of_nonneg_left c' (exp_pos _).le
      _ = b * (exp (-a * t) - exp (-b * t)) := by linear_combination -m
/-- pomozno -/ theorem lab : lam 65.94 < lam 6.01 := by have := ln2p; unfold lam; gcongr; norm_num
/-- Razmerje in razlika konstant generatorja.
pomozno -/
theorem lr : lam 6.01 / lam 65.94 = 65.94 / 6.01 ∧ lam 6.01 - lam 65.94 = 0.15122408 * log 2 + (1 / 6.01 - 1 / 65.94 - 0.15122408) * log 2 ∧ lam 6.01 / (lam 6.01 - lam 65.94) = 65.94 / 59.93 := by
  have := ln2p; unfold lam
  refine ⟨by field_simp, by ring, ?_⟩
  rw [show log 2 / 6.01 - log 2 / 65.94 = log 2 * (59.93 / (6.01 * 65.94)) by ring]; field_simp
/-- pomozno -/ theorem tm : 22.85 < log (lam 6.01 / lam 65.94) / (lam 6.01 - lam 65.94) ∧ log (lam 6.01 / lam 65.94) / (lam 6.01 - lam 65.94) < 22.95 := by
  have l := ln2p
  have a := lb_sp (65.94 / 6.01) 311 90 (by positivity) (by norm_num); have b := lb_zg (65.94 / 6.01) 52 15 (by positivity) (by positivity) (by norm_num); push_cast at a b
  have d : lam 6.01 - lam 65.94 = 59.93 / (6.01 * 65.94) * log 2 := by unfold lam; ring
  rw [lr.1, d]
  constructor
  · rw [lt_div_iff₀ (by positivity)]; refine lt_of_le_of_lt ?_ a; rw [← mul_assoc]; gcongr; norm_num
  · rw [div_lt_iff₀ (by positivity)]; refine lt_of_lt_of_le b ?_; rw [← mul_assoc]; gcongr; norm_num
/-- Naloga 1, korak 5: vrh aktivnosti za splošni konstanti a < b in za generator; račun z zaokroženima 10,97 in 0,1048.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#generator-vrh
besedilo: »(b) Maksimum: $\mathrm{d}R_2/\mathrm{d}t = 0$ da $\lambda_1e^{-\lambda_1t} = \lambda_2e^{-\lambda_2t}$, torej $t_{max} = \ln(\lambda_2/\lambda_1)/(\lambda_2 - \lambda_1) \approx \ln 10{,}97/0{,}1048\,\mathrm{h} \approx 22{,}9\,\mathrm{h}$.« -/
theorem generator_vrh (N₁ N₂ : ℝ → ℝ) (t : ℝ) (h : Veriga (lam 65.94) (lam 6.01) N₁ N₂) (h0 : 0 < N₁ 0) :
    (deriv (fun s => lam 6.01 * N₂ s) t = 0 ↔ lam 65.94 * exp (-lam 65.94 * t) = lam 6.01 * exp (-lam 6.01 * t)) ∧
    (lam 65.94 * exp (-lam 65.94 * t) = lam 6.01 * exp (-lam 6.01 * t) ↔ t = log (lam 6.01 / lam 65.94) / (lam 6.01 - lam 65.94)) ∧
    (t = log (lam 6.01 / lam 65.94) / (lam 6.01 - lam 65.94) → |t - 22.9| < 0.05 ∧ ∀ s, lam 6.01 * N₂ s ≤ lam 6.01 * N₂ t) ∧ |log 10.97 / 0.1048 - 22.9| < 0.05 := by
  obtain ⟨a, b, c⟩ := vrh (lamp (by positivity)) lab h h0 t; obtain ⟨p, q⟩ := tm
  refine ⟨a, b, fun e => ⟨by rw [e, abs_lt]; constructor <;> linarith, (c e).2⟩, ?_⟩
  have u := lb_sp 10.97 349 101 (by positivity) (by norm_num); have w := lb_zg 10.97 52 15 (by positivity) (by positivity) (by norm_num); push_cast at u w
  obtain ⟨l1, l2⟩ := ln2m
  rw [abs_lt]; constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ (by positivity)]; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ (by positivity)]; linarith
/-- pomozno -/ theorem gen_p : Veriga (lam 65.94) (lam 6.01) (fun t => 10 / lam 65.94 * exp (-lam 65.94 * t))
    (fun t => lam 65.94 * (10 / lam 65.94) / (lam 6.01 - lam 65.94) * exp (-lam 65.94 * t) - lam 65.94 * (10 / lam 65.94) / (lam 6.01 - lam 65.94) * exp (-lam 6.01 * t)) := ver_p lab.ne (10 / lam 65.94)
/-- pomozno -/ theorem gen_0 : 0 < 10 / lam 65.94 * exp (-lam 65.94 * 0) ∧ Akt (fun t => 10 / lam 65.94 * exp (-lam 65.94 * t)) 0 = 10.0 :=
  ⟨by have := lamp (T := 65.94) (by positivity); positivity, by rw [vz2 10 (by norm_num)]; norm_num⟩
example := generator_vrh _ _ 1 gen_p gen_0.1
example := (generator_vrh _ _ _ gen_p gen_0.1).2.2.1 rfl
/-- pomozno -/ theorem ex_sp (a y : ℝ) (p q : ℕ) (ha : 0 < a) (hq : 0 < q) (h : a ^ q * 2 ^ p < 1) (hy : y ≤ p / q * 0.69314718) : a < exp (-y) := by
  have l := ln2p
  have : exp (-y) = (2 : ℝ) ^ (-(y / log 2)) := by rw [rpow_def_of_pos zero_lt_two]; congr 1; field_simp
  rw [this]; refine pw_sp a _ p q ha hq h ?_
  rw [div_le_iff₀ l]; refine hy.trans ?_; gcongr; exact ln2m.1.le
/-- pomozno -/ theorem ex_zg (a y : ℝ) (p q : ℕ) (ha : 0 < a) (hq : 0 < q) (h : 1 < a ^ q * 2 ^ p) (hy : p / q * 0.69314719 ≤ y) : exp (-y) < a := by
  have l := ln2p
  have : exp (-y) = (2 : ℝ) ^ (-(y / log 2)) := by rw [rpow_def_of_pos zero_lt_two]; congr 1; field_simp
  rw [this]; refine pw_zg a _ p q ha hq h ?_
  rw [le_div_iff₀ l]; refine le_trans ?_ hy; gcongr; exact ln2m.2.le
/-- pomozno -/ theorem ge1 : |exp (-0.2402) - 0.7865| < 0.00005 ∧ |exp (-2.636) - 0.0716| < 0.00005 := by
  have a := ex_sp 0.78645 0.2402 96 277 (by positivity) (by positivity) (by norm_num) (by norm_num); have b := ex_zg 0.78655 0.2402 44 127 (by positivity) (by positivity) (by norm_num) (by norm_num)
  have c := ex_sp 0.07155 2.636 156 41 (by positivity) (by positivity) (by norm_num) (by norm_num); have d := ex_zg 0.07165 2.636 521 137 (by positivity) (by positivity) (by norm_num) (by norm_num)
  constructor <;> rw [abs_lt] <;> constructor <;> linarith
/-- Naloga 1, korak 6: največja aktivnost; račun z zaokroženimi eksponenti in natančna vrednost.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#generator-najvecja
besedilo: »$R_2(t_{max}) \approx 10{,}0 \cdot 1{,}100 \cdot (e^{-0{,}2402} - e^{-2{,}636})\,\mathrm{GBq} \approx 10{,}0 \cdot 1{,}100 \cdot (0{,}7865 - 0{,}0716)\,\mathrm{GBq} \approx 7{,}86\,\mathrm{GBq}$.« -/
theorem generator_najvecja (N₁ N₂ : ℝ → ℝ) (t : ℝ) (h : Veriga (lam 65.94) (lam 6.01) N₁ N₂) (h0 : 0 < N₁ 0) (hR : Akt N₁ 0 = 10.0) (ht : t = log (lam 6.01 / lam 65.94) / (lam 6.01 - lam 65.94)) :
    |lam 6.01 / (lam 6.01 - lam 65.94) - 1.100| < 0.0005 ∧ |exp (-0.2402) - 0.7865| < 0.00005 ∧ |exp (-2.636) - 0.0716| < 0.00005 ∧
      |(10.0 * 1.100 * (0.7865 - 0.0716) : ℝ) - 7.86| < 0.005 ∧ |10.0 * 1.100 * (exp (-0.2402) - exp (-2.636)) - 7.86| < 0.006 ∧ |lam 6.01 * N₂ t - 7.86| < 0.005 := by
  obtain ⟨a, b⟩ := ge1; obtain ⟨p, q⟩ := tm; rw [← ht] at p q
  refine ⟨by rw [lr.2.2]; norm_num [abs_lt], a, b, by norm_num [abs_lt], ?_, ?_⟩
  · rw [abs_lt] at a b ⊢; constructor <;> linarith [a.1, a.2, b.1, b.2]
  · rw [((vrh (lamp (by positivity)) lab h h0 t).2.2 ht).1, akt2 h.prvi, hR]
    have u := pw_sp 0.7855 (t / 65.94) 31 89 (by positivity) (by positivity) (by norm_num) (by rw [div_le_iff₀ (by norm_num)]; norm_num; linarith)
    have w := pw_zg 0.7865 (t / 65.94) 79 228 (by positivity) (by positivity) (by norm_num) (by rw [le_div_iff₀ (by norm_num)]; norm_num; linarith)
    rw [abs_lt]; constructor <;> linarith
example := generator_najvecja _ _ _ gen_p gen_0.1 gen_0.2 rfl
/-- pomozno -/ theorem p24 : (0.7770 < (2 : ℝ) ^ (-(24 / 65.94) : ℝ) ∧ (2 : ℝ) ^ (-(24 / 65.94) : ℝ) < 0.7771) ∧ 0.06275 < (2 : ℝ) ^ (-(24 / 6.01) : ℝ) ∧ (2 : ℝ) ^ (-(24 / 6.01) : ℝ) < 0.0628 :=
  ⟨⟨pw_sp _ _ 91 250 (by positivity) (by positivity) (by norm_num) (by norm_num), pw_zg _ _ 103 283 (by positivity) (by positivity) (by norm_num) (by norm_num)⟩,
    pw_sp _ _ 603 151 (by positivity) (by positivity) (by norm_num) (by norm_num), pw_zg _ _ 579 145 (by positivity) (by positivity) (by norm_num) (by norm_num)⟩
/-- pomozno -/ theorem p72 : (0.4691 < (2 : ℝ) ^ (-(72 / 65.94) : ℝ) ∧ (2 : ℝ) ^ (-(72 / 65.94) : ℝ) < 0.4692) ∧ 0.0002 < (2 : ℝ) ^ (-(72 / 6.01) : ℝ) ∧ (2 : ℝ) ^ (-(72 / 6.01) : ℝ) < 0.0003 :=
  ⟨⟨pw_sp _ _ 95 87 (by positivity) (by positivity) (by norm_num) (by norm_num), pw_zg _ _ 107 98 (by positivity) (by positivity) (by norm_num) (by norm_num)⟩,
    pw_sp _ _ 12 1 (by positivity) (by positivity) (by norm_num) (by norm_num), pw_zg _ _ 47 4 (by positivity) (by positivity) (by norm_num) (by norm_num)⟩
/-- Aktivnosti generatorja s potencama 2.
pomozno -/
theorem gen2 {N₁ N₂ : ℝ → ℝ} (h : Veriga (lam 65.94) (lam 6.01) N₁ N₂) (hR : Akt N₁ 0 = 10.0) (t : ℝ) : Akt N₁ t = 10.0 * (2 : ℝ) ^ (-(t / 65.94)) ∧
    lam 6.01 * N₂ t = 10.0 * (65.94 / 59.93) * ((2 : ℝ) ^ (-(t / 65.94)) - (2 : ℝ) ^ (-(t / 6.01))) := by rw [akt2 h.prvi, R2 lab.ne h, lr.2.2, ob, ob, hR]; exact ⟨rfl, rfl⟩
/-- pomozno -/ theorem bl {x u e : ℝ} (lo hi : ℝ) (h : lo < x ∧ x < hi) (a : u - e ≤ lo) (b : hi ≤ u + e) : |x - u| < e := by rw [abs_lt]; constructor <;> linarith [h.1, h.2]
/-- pomozno -/ theorem kv {x y u e x1 x2 y1 y2 : ℝ} (hx : x1 < x ∧ x < x2) (hy : y1 < y ∧ y < y2) (h0 : 0 < y1) (a : (u - e) * y2 ≤ x1) (b : x2 ≤ (u + e) * y1) (c : 0 ≤ u - e) : |x / y - u| < e := by
  have p := h0.trans hy.1
  have q : 0 < u + e := pos_of_mul_pos_left ((mul_nonneg c (p.trans hy.2).le).trans_lt (a.trans_lt (hx.1.trans (hx.2.trans_le b)))) h0.le
  refine bl (u - e) (u + e) ⟨?_, ?_⟩ le_rfl le_rfl
  · rw [lt_div_iff₀ p]; exact ((mul_le_mul_of_nonneg_left hy.2.le c).trans a).trans_lt hx.1
  · rw [div_lt_iff₀ p]; exact (hx.2.trans_le b).trans (mul_lt_mul_of_pos_left hy.1 q)
/-- pomozno -/ theorem g24 {N₁ N₂ : ℝ → ℝ} (h : Veriga (lam 65.94) (lam 6.01) N₁ N₂) (hR : Akt N₁ 0 = 10.0) : (7.77 < Akt N₁ 24 ∧ Akt N₁ 24 < 7.771) ∧ 7.858 < lam 6.01 * N₂ 24 ∧ lam 6.01 * N₂ 24 < 7.861 := by
  obtain ⟨⟨e1, e2⟩, e3, e4⟩ := p24; rw [(gen2 h hR 24).1, (gen2 h hR 24).2]; clear h hR
  exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩
/-- pomozno -/ theorem g72 {N₁ N₂ : ℝ → ℝ} (h : Veriga (lam 65.94) (lam 6.01) N₁ N₂) (hR : Akt N₁ 0 = 10.0) : (4.691 < Akt N₁ 72 ∧ Akt N₁ 72 < 4.692) ∧ 5.158 < lam 6.01 * N₂ 72 ∧ lam 6.01 * N₂ 72 < 5.161 := by
  obtain ⟨⟨e1, e2⟩, e3, e4⟩ := p72; rw [(gen2 h hR 72).1, (gen2 h hR 72).2]; clear h hR
  exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩
/-- pomozno -/ theorem ge2 : |10.0 * exp (-0.2523) - 7.77| < 0.005 := by
  have x := ex_sp 0.7768 0.2523 47 129 (by positivity) (by positivity) (by norm_num) (by norm_num); have y := ex_zg 0.7771 0.2523 95 261 (by positivity) (by positivity) (by norm_num) (by norm_num)
  rw [abs_lt]; constructor <;> linarith
/-- Naloga 1, korak 7: aktivnosti po 24 in 72 urah, razmerji, enakost aktivnosti v maksimumu.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#generator-razmerji
besedilo: »(c) Po $24\,\mathrm{h}$: $R_1 = 10{,}0\,e^{-0{,}2523}\,\mathrm{GBq} \approx 7{,}77\,\mathrm{GBq}$ in $R_2 \approx 7{,}86\,\mathrm{GBq}$, razmerje $\approx 1{,}01$: smo tik za maksimumom, v katerem je $R_2 = R_1$ (iz $\lambda_1N_1 = \lambda_2N_2$). Po $72\,\mathrm{h}$: $R_1 \approx 4{,}69\,\mathrm{GBq}$, $R_2 \approx 5{,}16\,\mathrm{GBq}$, razmerje $\approx 1{,}10$.« -/
theorem generator_razmerji (N₁ N₂ : ℝ → ℝ) (h : Veriga (lam 65.94) (lam 6.01) N₁ N₂) (h0 : 0 < N₁ 0) (hR : Akt N₁ 0 = 10.0) :
    (|10.0 * exp (-0.2523) - 7.77| < 0.005 ∧ |Akt N₁ 24 - 7.77| < 0.005 ∧ |lam 6.01 * N₂ 24 - 7.86| < 0.005 ∧ |lam 6.01 * N₂ 24 / Akt N₁ 24 - 1.01| < 0.005) ∧
    (∀ t, t = log (lam 6.01 / lam 65.94) / (lam 6.01 - lam 65.94) → t < 24 ∧ lam 6.01 * N₂ t = Akt N₁ t ∧ lam 65.94 * N₁ t = lam 6.01 * N₂ t) ∧
    (|Akt N₁ 72 - 4.69| < 0.005 ∧ |lam 6.01 * N₂ 72 - 5.16| < 0.005 ∧ |lam 6.01 * N₂ 72 / Akt N₁ 72 - 1.10| < 0.005) := by
  obtain ⟨r1, r2⟩ := g24 h hR; obtain ⟨s1, s2⟩ := g72 h hR
  refine ⟨⟨ge2, bl _ _ r1 (by norm_num) (by norm_num), bl _ _ r2 (by norm_num) (by norm_num), kv r2 r1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩, fun t ht => ?_,
    bl _ _ s1 (by norm_num) (by norm_num), bl _ _ s2 (by norm_num) (by norm_num), kv s2 s1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
  have m := ((vrh (lamp (by positivity)) lab h h0 t).2.2 ht).1
  exact ⟨by rw [ht]; exact tm.2.trans (by norm_num), m, by rw [m, akt h.prvi]⟩
example := generator_razmerji _ _ gen_p gen_0.1 gen_0.2
example := (generator_razmerji _ _ gen_p gen_0.1 gen_0.2).2.1 _ rfl
/-- Razmerje aktivnosti v verigi.
pomozno -/
theorem raz {a b : ℝ} {N₁ N₂ : ℝ → ℝ} (ha : 0 < a) (hab : a ≠ b) (h : Veriga a b N₁ N₂) (h0 : 0 < N₁ 0) (t : ℝ) : b * N₂ t / Akt N₁ t = b / (b - a) * (1 - exp (-(b - a) * t)) := by
  have x : exp (-b * t) = exp (-a * t) * exp (-(b - a) * t) := by rw [← exp_add]; ring_nf
  have p : Akt N₁ 0 ≠ 0 := by rw [akt h.prvi]; positivity
  rw [R2 hab h, akt0 h.prvi t, x]; field_simp
/-- pomozno -/ theorem raz_lim {a b : ℝ} {N₁ N₂ : ℝ → ℝ} (ha : 0 < a) (hab : a < b) (h : Veriga a b N₁ N₂) (h0 : 0 < N₁ 0) : Tendsto (fun t => exp (-(b - a) * t)) atTop (𝓝 0) ∧
    Tendsto (fun t => b * N₂ t / Akt N₁ t) atTop (𝓝 (b / (b - a))) := by
  have z : Tendsto (fun t => exp (-(b - a) * t)) atTop (𝓝 0) := tendsto_exp_atBot.comp (tendsto_id.const_mul_atTop_of_neg (by linarith))
  refine ⟨z, ?_⟩
  have := (z.const_sub 1).const_mul (b / (b - a)); rw [sub_zero, mul_one] at this
  exact this.congr fun t => (raz ha hab.ne h h0 t).symm
/-- Naloga 1, korak 8: splošno razmerje, limita za t → ∞ in vrednost za generator.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#prehodno-ravnovesje
besedilo: »Splošno je $R_2/R_1 = \frac{\lambda_2}{\lambda_2 - \lambda_1}\left(1 - e^{-(\lambda_2 - \lambda_1)t}\right)$. Ker je $\lambda_2 > \lambda_1$, po nekaj razpolovnih časih tehnecija člen $e^{-(\lambda_2 - \lambda_1)t}$ izgine in ostane $R_2/R_1 = \lambda_2/(\lambda_2 - \lambda_1) \approx 1{,}10$ – **prehodno ravnovesje**: tehnecij »sledi« molibdenu.« -/
theorem prehodno (a b : ℝ) (N₁ N₂ : ℝ → ℝ) (ha : 0 < a) (hab : a < b) (h : Veriga a b N₁ N₂) (h0 : 0 < N₁ 0) : (∀ t, b * N₂ t / Akt N₁ t = b / (b - a) * (1 - exp (-(b - a) * t))) ∧
    Tendsto (fun t => exp (-(b - a) * t)) atTop (𝓝 0) ∧ Tendsto (fun t => b * N₂ t / Akt N₁ t) atTop (𝓝 (b / (b - a))) ∧ |lam 6.01 / (lam 6.01 - lam 65.94) - 1.10| < 0.005 :=
  ⟨raz ha hab.ne h h0, (raz_lim ha hab h h0).1, (raz_lim ha hab h h0).2, by rw [lr.2.2]; norm_num [abs_lt]⟩
example := prehodno _ _ _ _ (lamp (by positivity)) lab gen_p gen_0.1
/-- Naloga 1, korak 9: obrazec, vrednost in čas maksimuma.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#generator-odgovor
besedilo: »$R_2(t) = R_{10}\frac{\lambda_2}{\lambda_2 - \lambda_1}(e^{-\lambda_1t} - e^{-\lambda_2t})$; največja aktivnost okoli $7{,}9\,\mathrm{GBq}$ po približno $23\,\mathrm{h}$« -/
theorem generator_odgovor (N₁ N₂ : ℝ → ℝ) (h : Veriga (lam 65.94) (lam 6.01) N₁ N₂) (h0 : 0 < N₁ 0) (hR : Akt N₁ 0 = 10.0) :
    (∀ t, lam 6.01 * N₂ t = Akt N₁ 0 * (lam 6.01 / (lam 6.01 - lam 65.94)) * (exp (-lam 65.94 * t) - exp (-lam 6.01 * t))) ∧
      ∃ t, |t - 23| < 0.5 ∧ |lam 6.01 * N₂ t - 7.9| < 0.05 ∧ ∀ s, lam 6.01 * N₂ s ≤ lam 6.01 * N₂ t := by
  refine ⟨R2 lab.ne h, _, ?_, ?_, ((generator_vrh N₁ N₂ _ h h0).2.2.1 rfl).2⟩
  · have := tm; rw [abs_lt]; constructor <;> linarith [this.1, this.2]
  · have := (generator_najvecja N₁ N₂ _ h h0 hR rfl).2.2.2.2.2; rw [abs_lt] at this ⊢; constructor <;> linarith [this.1, this.2]
example := generator_odgovor _ _ gen_p gen_0.1 gen_0.2

/-! ## Naloga 2: povprečni življenjski čas -/

/-- Naloga 2, korak 2: iz integralov obeh strani sledi zakon (N₀, N > 0), in obratno.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#integral-razpada
besedilo: »Izpeljava: $\mathrm{d}N = -\lambda N\,\mathrm{d}t$, $\int_{N_0}^{N}\mathrm{d}N'/N' = -\lambda\int_0^t\mathrm{d}t'$, torej $N = N_0e^{-\lambda t}$.« -/
theorem integral_razpada (N0 N l t : ℝ) (h0 : 0 < N0) (h : 0 < N) : ∫ x in N0..N, 1 / x = -l * ∫ _s in (0 : ℝ)..t, 1 ↔ N = N0 * exp (-l * t) := by
  rw [integral_one_div_of_pos h0 h, intervalIntegral.integral_const, smul_eq_mul, mul_one, sub_zero]
  constructor
  · intro e; have := congrArg exp e; rw [exp_log (by positivity), div_eq_iff h0.ne'] at this; linarith
  · intro e; rw [e, mul_div_cancel_left₀ _ h0.ne', log_exp]
example := integral_razpada 2 1 1 1 two_pos one_pos
/-- Naloga 2, korak 3: jedra, ki razpadejo v [t, t + dt] (aktivnost krat dt), so živela t; povprečje po vseh N₀ jedrih.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#zivljenjski-cas
besedilo: »Življenjski čas: v intervalu $[t, t + \mathrm{d}t]$ razpade $\lambda N_0e^{-\lambda t}\,\mathrm{d}t$ jeder, vsako je živelo $t$. Povprečje: $\tau = \frac{1}{N_0}\int_0^\infty t\,\lambda N_0e^{-\lambda t}\,\mathrm{d}t = \lambda\int_0^\infty te^{-\lambda t}\,\mathrm{d}t = \lambda \cdot \frac{1}{\lambda^2} = \frac{1}{\lambda}$ (integral po delih).« -/
theorem zivljenjski_cas (N : ℝ → ℝ) (l : ℝ) (h : Razpad l N) (h0 : 0 < N 0) (hl : 0 < l) : (∀ t, Akt N t = l * N 0 * exp (-l * t)) ∧
    1 / N 0 * ∫ t in Set.Ioi (0 : ℝ), t * (l * N 0 * exp (-l * t)) = l * ∫ t in Set.Ioi (0 : ℝ), t * exp (-l * t) ∧ ∫ t in Set.Ioi (0 : ℝ), t * exp (-l * t) = 1 / l ^ 2 ∧
      l * (1 / l ^ 2) = 1 / l ∧ 1 / N 0 * ∫ t in Set.Ioi (0 : ℝ), t * (l * N 0 * exp (-l * t)) = 1 / l := by
  have a : l * ∫ t in Set.Ioi (0 : ℝ), t * exp (-l * t) = 1 / l := by rw [← povp hl, ← integral_const_mul]; congr 1; funext t; ring
  have b : 1 / N 0 * ∫ t in Set.Ioi (0 : ℝ), t * (l * N 0 * exp (-l * t)) = l * ∫ t in Set.Ioi (0 : ℝ), t * exp (-l * t) := by
    rw [← integral_const_mul, ← integral_const_mul]; congr 1; funext t; field_simp
  refine ⟨fun t => by rw [akt h, res h t]; ring, b, ?_, by field_simp, b.trans a⟩
  rw [eq_div_iff (by positivity)]; rw [eq_div_iff hl.ne'] at a; linarith
example := zivljenjski_cas _ 2 (pri 5 2) (by norm_num) two_pos
/-- Naloga 2, korak 4.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#tau-iz-razpolovnega
besedilo: »Iz $t_{1/2} = \ln 2/\lambda$ sledi $\tau = t_{1/2}/\ln 2 \approx 1{,}44\,t_{1/2}$.« -/
theorem tau (l T : ℝ) (hl : 0 < l) (hT : T = log 2 / l) : 1 / l = T / log 2 ∧ |1 / l - 1.44 * T| < 0.005 * T := by
  obtain ⟨a, b⟩ := ln2m; have p := ln2p
  have e : 1 / l = T / log 2 := by rw [hT]; field_simp
  have t : 0 < T := by rw [hT]; positivity
  refine ⟨e, ?_⟩
  have := (zapis_s_potenco _ 1 (pri 1 (lam 1)) one_pos).2.2.2.2
  rw [e, show T / log 2 - 1.44 * T = T * (1 / log 2 - 1.44) by ring, abs_mul, abs_of_pos t, mul_comm]; gcongr
example := tau 2 _ two_pos rfl
/-- Naloga 2, korak 6: polovica vzorca razpada po istem zakonu (isti λ in s tem isti razpolovni čas), aktivnost je ves čas polovična.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#delitev
besedilo: »vsaka polovica ima isti $t_{1/2}$ in pol manjšo aktivnost.« -/
theorem delitev (N : ℝ → ℝ) (T : ℝ) (h : Razpad (lam T) N) (hT : 0 < T) : Razpad (lam T) (fun t => N t / 2) ∧ (∀ t, N (t + T) / 2 = N t / 2 / 2) ∧ ∀ t, Akt (fun t => N t / 2) t = Akt N t / 2 := by
  have k : Razpad (lam T) (fun t => N t / 2) := fun t => ((h t).div_const 2).congr_deriv (by ring)
  exact ⟨k, fun t => by rw [(zapis_s_potenco N T h hT).2.1], fun t => by rw [akt k, akt h]; ring⟩
example := delitev _ 3 (pri 5 (lam 3)) (by norm_num)

/-! ## Naloga 3: radij -/

/-- Naloga 3, korak 1: iz ohranitve A in Z (delec α je (4, 2)) je hčerinsko jedro natanko (222, 86).
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#radij-enacba
besedilo: »Enačba: ${}^{226}_{88}\mathrm{Ra} \to {}^{222}_{86}\mathrm{Rn} + {}^4_2\mathrm{He}$; $226 = 222 + 4$, $88 = 86 + 2$. ✓« -/
theorem radij_enacba (A Z : ℤ) : (Ohrani [(226, 88)] [(A, Z), (4, 2)] ↔ A = 222 ∧ Z = 86) ∧ (226 : ℤ) = 222 + 4 ∧ (88 : ℤ) = 86 + 2 := by rw [ohr]; omega
/-- Naloga 3, korak 2.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#radij-q
besedilo: »$Q = (226{,}025410 - 222{,}017578 - 4{,}002603) \cdot 931{,}494\,\mathrm{MeV} \approx 0{,}005229 \cdot 931{,}494\,\mathrm{MeV} \approx 4{,}87\,\mathrm{MeV}$.« -/
theorem radij_q (Q : ℝ) (h : Q = ([226.025410].sum - [222.017578, 4.002603].sum) * Eu) :
    Q = (226.025410 - 222.017578 - 4.002603) * 931.494 ∧ (226.025410 - 222.017578 - 4.002603 : ℝ) = 0.005229 ∧ |Q - 4.87| < 0.005 := by rw [h]; norm_num [Eu, abs_lt]
example := radij_q _ rfl
/-- Naloga 3, korak 3: radij miruje, zato sta gibalni količini m₁v₁ in m₂v₂ nasprotno enaki; vsota kinetičnih energij je Q.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#radij-delitev
besedilo: »Gibalna količina se ohrani: $p_\alpha = p_{Rn}$. Ker je $W_k = p^2/(2m)$, se energija razdeli obratno sorazmerno z masama: $W_\alpha = Q\,\dfrac{m_{Rn}}{m_{Rn} + m_\alpha}$.« -/
theorem radij_delitev (ma mR va vR Q Wa WR : ℝ) (h1 : 0 < ma) (h2 : 0 < mR) (hp : ma * va - mR * vR = 0) (ha : Wa = 1 / 2 * ma * va ^ 2) (hR : WR = 1 / 2 * mR * vR ^ 2) (hQ : Wa + WR = Q) :
    Wa = (ma * va) ^ 2 / (2 * ma) ∧ Wa * ma = WR * mR ∧ Wa = Q * (mR / (mR + ma)) := by
  have e : Wa * ma = WR * mR := by rw [ha, hR]; linear_combination 1 / 2 * (ma * va + mR * vR) * hp
  refine ⟨by rw [ha]; field_simp, e, ?_⟩
  rw [← mul_div_assoc, eq_div_iff (by positivity), ← hQ]; linear_combination e
example := radij_delitev 1 2 2 1 3 2 1 one_pos two_pos (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Naloga 3, korak 4: iz natančnih mas; radon dobi ostanek.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#radij-alfa
besedilo: »$W_\alpha \approx 4{,}87 \cdot 222{,}0/226{,}0\,\mathrm{MeV} \approx 4{,}78\,\mathrm{MeV}$; jedro radona odnese ostanek, okoli $0{,}09\,\mathrm{MeV}$.« -/
theorem radij_alfa (Q Wa WR : ℝ) (hQ : Q = 0.005229 * 931.494) (h : Wa = Q * (222.017578 / (222.017578 + 4.002603))) (hR : Wa + WR = Q) :
    |(4.87 * 222.0 / 226.0 : ℝ) - 4.78| < 0.005 ∧ |Wa - 4.78| < 0.0051 ∧ |WR - 0.09| < 0.005 := by
  have : WR = Q - Wa := by linarith
  rw [this, h, hQ]; norm_num [abs_lt]
example := radij_alfa _ _ _ rfl rfl (add_sub_cancel _ _)

/-! ## Drugače: fluor, statistika, zaporedni razpadi -/

/-- Fluor, korak 1: minute v sekunde.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#fluor-sekunde
besedilo: »**Razpolovni čas v sekundah:** $109{,}8 \cdot 60\,\mathrm{s} = 6588\,\mathrm{s}$.« -/
theorem fluor_sekunde (T : ℝ) (h : T = 109.8 * 60) : T = 6588 := by rw [h]; norm_num
example := fluor_sekunde _ rfl
/-- pomozno -/ theorem lF : 1.0521e-4 < lam 6588 ∧ lam 6588 < 1.0522e-4 := lm (by norm_num) (by norm_num) (by norm_num)
/-- Fluor, korak 2.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#fluor-lambda
besedilo: »**Razpadna konstanta:** $\lambda = 0{,}6931/6588\,\mathrm{s^{-1}} \approx 1{,}052 \cdot 10^{-4}\,\mathrm{s^{-1}}$.« -/
theorem fluor_lambda : |0.6931 / 6588 - 1.052 * 10 ^ (-4 : ℤ)| < (0.0005 * 10 ^ (-4 : ℤ) : ℝ) ∧ |lam 6588 - 1.052 * 10 ^ (-4 : ℤ)| < 0.0005 * 10 ^ (-4 : ℤ) := by
  obtain ⟨a, b⟩ := lF
  exact ⟨by norm_num [abs_lt], by rw [abs_lt]; constructor <;> norm_num at * <;> linarith⟩
/-- pomozno -/ theorem nF {N : ℝ → ℝ} (h : Razpad (lam 6588) N) (h0 : Akt N 0 = 3.7 * 10 ^ 8) : 3.516 * 10 ^ 12 < N 0 ∧ N 0 < 3.517 * 10 ^ 12 := by
  obtain ⟨a, b⟩ := lF; rw [(jeder (by positivity) h 0).1, h0]; have p := lamp (T := 6588) (by positivity)
  constructor
  · rw [lt_div_iff₀ p]; linarith
  · rw [div_lt_iff₀ p]; linarith
/-- Fluor, korak 3: 370 MBq.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#fluor-jedra
besedilo: »**Število jeder:** $N = R/\lambda = 3{,}7 \cdot 10^8/1{,}052 \cdot 10^{-4} \approx 3{,}52 \cdot 10^{12}$.« -/
theorem fluor_jedra (N : ℝ → ℝ) (h : Razpad (lam 6588) N) (h0 : Akt N 0 = 3.7 * 10 ^ 8) :
    N 0 = Akt N 0 / lam 6588 ∧ |3.7 * 10 ^ 8 / (1.052 * 10 ^ (-4 : ℤ)) - 3.52 * 10 ^ 12| < (0.005 * 10 ^ 12 : ℝ) ∧ |N 0 - 3.52 * 10 ^ 12| < 0.005 * 10 ^ 12 := by
  obtain ⟨a, b⟩ := nF h h0
  exact ⟨(jeder (by positivity) h 0).1, by norm_num [abs_lt], by rw [abs_lt]; constructor <;> linarith⟩
example := fluor_jedra _ (vz1 (3.7 * 10 ^ 8) (by positivity)) (vz2 (3.7 * 10 ^ 8) (by positivity))
/-- Fluor, korak 4: 1 ng = 10⁻¹² kg.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#fluor-masa
besedilo: »**Masa:** $m = 3{,}52 \cdot 10^{12} \cdot 18{,}0 \cdot 1{,}66054 \cdot 10^{-27}\,\mathrm{kg} \approx 1{,}05 \cdot 10^{-13}\,\mathrm{kg}$, okoli $0{,}1\,\mathrm{ng}$.« -/
theorem fluor_masa (N : ℝ → ℝ) (h : Razpad (lam 6588) N) (h0 : Akt N 0 = 3.7 * 10 ^ 8) :
    |3.52 * 10 ^ 12 * 18.0 * (1.66054 * 10 ^ (-27 : ℤ)) - 1.05 * 10 ^ (-13 : ℤ)| < (0.005 * 10 ^ (-13 : ℤ) : ℝ) ∧
      |N 0 * 18.0 * (1.66054 * 10 ^ (-27 : ℤ)) - 1.05 * 10 ^ (-13 : ℤ)| < 0.005 * 10 ^ (-13 : ℤ) ∧ |N 0 * 18.0 * (1.66054 * 10 ^ (-27 : ℤ)) / 10 ^ (-12 : ℤ) - 0.1| < 0.05 := by
  obtain ⟨a, b⟩ := nF h h0
  refine ⟨by norm_num [abs_lt], ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at * <;> linarith
example := fluor_masa _ (vz1 (3.7 * 10 ^ 8) (by positivity)) (vz2 (3.7 * 10 ^ 8) (by positivity))
/-- Fluor, korak 5: časi v minutah, aktivnost v MBq.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#fluor-transport
besedilo: »$R = 370 \cdot 2^{-120/109{,}8}\,\mathrm{MBq} \approx 370 \cdot 0{,}4688\,\mathrm{MBq} \approx 173\,\mathrm{MBq}$« -/
theorem fluor_transport (N : ℝ → ℝ) (h : Razpad (lam 109.8) N) (h0 : Akt N 0 = 370) : Akt N 120 = 370 * (2 : ℝ) ^ (-(120 / 109.8) : ℝ) ∧ |(2 : ℝ) ^ (-(120 / 109.8) : ℝ) - 0.4688| < 0.00005 ∧
    |(370 * 0.4688 : ℝ) - 173| < 0.5 ∧ |Akt N 120 - 173| < 0.5 := by
  have a := pw_sp 0.46875 (120 / 109.8) 47 43 (by positivity) (by positivity) (by norm_num) (by norm_num)
  have b := pw_zg 0.46885 (120 / 109.8) 153 140 (by positivity) (by positivity) (by norm_num) (by norm_num)
  have e : Akt N 120 = 370 * (2 : ℝ) ^ (-(120 / 109.8) : ℝ) := by rw [akt2 h, h0]
  refine ⟨e, ?_, by norm_num [abs_lt], ?_⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [e, abs_lt]; constructor <;> linarith
example := fluor_transport _ (vz1 370 (by positivity)) (vz2 370 (by positivity))
/-- Statistika štetja: relativna negotovost √n/n pri n pričakovanih sunkih.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#negotovost-stetja
besedilo: »Pri $10\,000$ sunkih je relativna negotovost $1\,\%$, pri $100$ sunkih $10\,\%$« -/
theorem negotovost : √10000 / 10000 = 1 / 100 ∧ √100 / 100 = 10 / 100 := by
  rw [show (10000 : ℝ) = 100 ^ 2 by norm_num, sqrt_sq (by norm_num), show √100 = 10 by rw [show (100 : ℝ) = 10 ^ 2 by norm_num, sqrt_sq (by norm_num)]]; norm_num
/-- Zaporedni razpadi: končno razmerje λ₂/(λ₂ − λ₁) gre proti 1, ko gre λ₁ → 0; za λ₁ < λ₂ je to razmerje limita, za λ₁ > λ₂ razmerje raste čez vse meje. (Primera sta podatka lekcije.)
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#trije-primeri
besedilo: »$\lambda_1 \ll \lambda_2$ (trajno ravnovesje, $R_2 = R_1$, npr. radij in radon), $\lambda_1 < \lambda_2$ (prehodno ravnovesje, generator tehnecija) in $\lambda_1 > \lambda_2$ (ni ravnovesja)« -/
theorem trije_primeri (a b : ℝ) (N₁ N₂ : ℝ → ℝ) (ha : 0 < a) (hb : 0 < b) (h : Veriga a b N₁ N₂) (h0 : 0 < N₁ 0) : Tendsto (fun x => b / (b - x)) (𝓝 0) (𝓝 1) ∧
    (a < b → Tendsto (fun t => b * N₂ t / Akt N₁ t) atTop (𝓝 (b / (b - a)))) ∧ (b < a → Tendsto (fun t => b * N₂ t / Akt N₁ t) atTop atTop) := by
  refine ⟨?_, fun hab => (raz_lim ha hab h h0).2, fun hab => ?_⟩
  · have : ContinuousAt (fun x : ℝ => b / (b - x)) 0 := ContinuousAt.div (by fun_prop) (by fun_prop) (by simpa using hb.ne')
    simpa [ContinuousAt, hb.ne'] using this
  · have d := sub_pos.2 hab
    have z : Tendsto (fun t => b / (a - b) * (exp ((a - b) * t) + -1)) atTop atTop :=
      (tendsto_atTop_add_const_right _ (-1) (tendsto_exp_atTop.comp (tendsto_id.const_mul_atTop d))).const_mul_atTop (by positivity)
    refine z.congr fun t => ?_
    rw [raz ha hab.ne' h h0, show -(b - a) * t = (a - b) * t by ring, show b - a = -(a - b) by ring, div_neg]; ring
example := trije_primeri 1 2 _ _ one_pos two_pos (ver_p one_lt_two.ne 5) (by norm_num)
example := (trije_primeri 1 2 _ _ one_pos two_pos (ver_p one_lt_two.ne 5) (by norm_num)).2.1 one_lt_two
example := (trije_primeri 2 1 _ _ two_pos one_pos (ver_p one_lt_two.ne' 5) (by norm_num)).2.2 one_lt_two

/-! ## Preveri se -/

/-- Preveri se 1, povratna informacija: na nukleon ima uran manj vezavne energije (7,6 MeV) kot železo.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#kviz-uran
besedilo: »na nukleon pa je pri uranu manjša ($7{,}6\,\mathrm{MeV}$) kot pri železu.« -/
theorem kviz_uran (MFe MU : ℝ) (hFe : 26 * 1.007825 + 30 * 1.008665 - MFe = 0.528463) (hU : 92 * 1.007825 + 146 * 1.008665 - MU = 1.934202) :
    |Wv 92 146 MU / 238 - 7.6| < 0.05 ∧ Wv 92 146 MU / 238 < Wv 26 30 MFe / 56 := by unfold Wv Eu; rw [hFe, hU]; norm_num [abs_lt]
example := kviz_uran _ _ (sub_sub_cancel _ 0.528463) (sub_sub_cancel _ 1.934202)
/-- pomozno -/ theorem ponA {N : ℝ → ℝ} {T : ℝ} (h : Razpad (lam T) N) (hT : 0 < T) (n : ℕ) : Akt N (n * T) = Akt N 0 / 2 ^ n := by rw [akt h, akt h, pon h hT n]; ring
/-- Preveri se 2, povratna informacija: po treh razpolovitvah ostane 2⁻³ in ne tretjina.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#kviz-trikrat
besedilo: »Aktivnosti si delil s številom razpolovnih časov. Pravilno jo razpoloviš trikrat: $2^{-3}$.« -/
theorem kviz_trikrat (N : ℝ → ℝ) (T : ℝ) (h : Razpad (lam T) N) (hT : 0 < T) (h0 : Akt N 0 = 1000) : Akt N (3 * T) = Akt N 0 * 2 ^ (-3 : ℤ) ∧ |(1000 / 3 : ℝ) - 333| < 0.5 ∧ Akt N (3 * T) ≠ 1000 / 3 := by
  have := ponA h hT 3; push_cast at this
  rw [this, h0]; norm_num [abs_lt]
example := kviz_trikrat _ 3 (vz1 1000 (by positivity)) (by norm_num) (vz2 1000 (by positivity))
/-- Preveri se 2: po treh razpolovnih časih.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#kviz-125
besedilo: »$R = 1000 \cdot 2^{-3}\,\mathrm{Bq} = 125\,\mathrm{Bq}$.« -/
theorem kviz_125 (N : ℝ → ℝ) (T : ℝ) (h : Razpad (lam T) N) (hT : 0 < T) (h0 : Akt N 0 = 1000) : Akt N (3 * T) = 1000 * 2 ^ (-3 : ℤ) ∧ Akt N (3 * T) = 125 := by
  have := ponA h hT 3; push_cast at this
  rw [this, h0]; norm_num
example := kviz_125 _ 3 (vz1 1000 (by positivity)) (by norm_num) (vz2 1000 (by positivity))
/-- Preveri se 3: pravilno število jeder; račun z λ na dan (0,0486) da 7,6·10⁸, kar je 86400-krat premalo.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#kviz-enote
besedilo: »Pravilno $\lambda \approx 5{,}62 \cdot 10^{-7}\,\mathrm{s^{-1}}$ in $N \approx 6{,}6 \cdot 10^{13}$ – število je bilo za faktor $86\,400$ premajhno.« -/
theorem kviz_enote (N : ℝ → ℝ) (h : Razpad (lam (14.27 * 86400)) N) (h0 : Akt N 0 = 3.7 * 10 ^ 7) : |lam (14.27 * 86400) - 5.62 * 10 ^ (-7 : ℤ)| < 0.005 * 10 ^ (-7 : ℤ) ∧
    |N 0 - 6.6 * 10 ^ 13| < 0.05 * 10 ^ 13 ∧ N 0 = 86400 * (Akt N 0 / lam 14.27) ∧ |Akt N 0 / lam 14.27 - 7.6 * 10 ^ 8| < 0.05 * 10 ^ 8 := by
  obtain ⟨a, b⟩ := nP h h0
  have e : N 0 = 86400 * (Akt N 0 / lam 14.27) := by rw [(jeder (by positivity) h 0).1, (enote_lambda _ _ (by norm_num)).2]
  exact ⟨fosfor_lambda.2.2, by rw [abs_lt]; constructor <;> linarith, e, by rw [abs_lt]; constructor <;> linarith⟩
example := kviz_enote _ (vz1 (3.7 * 10 ^ 7) (by positivity)) (vz2 (3.7 * 10 ^ 7) (by positivity))
/-- Preveri se 4, povratna informacija: pri enaki neničelni aktivnosti sta števili jeder enaki natanko pri enakem λ.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#kviz-razlicen-n
besedilo: »pri različnih $\lambda$ enaka aktivnost pomeni različen $N$.« -/
theorem kviz_razlicen_n (a b N M : ℝ) (ha : 0 < a) (hN : 0 < N) (h : a * N = b * M) : N = M ↔ a = b := by
  have hM : M ≠ 0 := by rintro rfl; have := mul_pos ha hN; rw [h, mul_zero] at this; exact lt_irrefl _ this
  constructor
  · rintro rfl; exact mul_right_cancel₀ hM h
  · rintro rfl; exact mul_left_cancel₀ ha.ne' h
example := kviz_razlicen_n 1 2 2 1 one_pos two_pos (by norm_num)
/-- Preveri se 4: fluor (110 min) in fosfor (14,3 dni po 1440 min) z enako aktivnostjo; razmerje je 187, na desetice 190.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#kviz-fosfor-fluor
besedilo: »$N = R/\lambda = R\,t_{1/2}/\ln 2$. Razmerje razpolovnih časov je $14{,}3 \cdot 1440/110 \approx 190$, zato ima fosfor okoli $190$-krat več jeder.« -/
theorem kviz_fosfor (N M : ℝ → ℝ) (t : ℝ) (h : Razpad (lam 110) N) (k : Razpad (lam (14.3 * 1440)) M) (e : Akt N t = Akt M t) (p : 0 < Akt N t) :
    N t = Akt N t / lam 110 ∧ N t = Akt N t * 110 / log 2 ∧ M t / N t = 14.3 * 1440 / 110 ∧ |M t / N t - 190| < 5 := by
  have a := (enaka_aktivnost N M 110 (14.3 * 1440) t (by norm_num) h k e p (by norm_num)).2
  exact ⟨(jeder (by positivity) h t).1, (jeder (by positivity) h t).2, a, by rw [a]; norm_num [abs_lt]⟩
example := kviz_fosfor _ _ 0 (vz1 5 (by positivity)) (vz1 5 (by positivity)) (by rw [vz2 5 (by norm_num), vz2 5 (by norm_num)]) (by rw [vz2 5 (by norm_num)]; norm_num)
/-- Preveri se 5, povratna informacija: eksponentni razpad nikoli ne doseže nič; po desetih razpolovnih časih ostane 2⁻¹⁰.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#kviz-nikoli-nic
besedilo: »Eksponentni razpad nikoli ne doseže nič; ostane $2^{-10}$ začetne aktivnosti.« -/
theorem kviz_nikoli (N : ℝ → ℝ) (T : ℝ) (h : Razpad (lam T) N) (hT : 0 < T) (h0 : 0 < N 0) : (∀ t, Akt N t ≠ 0) ∧ Akt N (10 * T) = 2 ^ (-10 : ℤ) * Akt N 0 := by
  have q := ponA h hT 10; push_cast at q
  refine ⟨fun t => ?_, by rw [q]; norm_num; ring⟩
  rw [akt h, res h]; have := lamp hT; positivity
example := kviz_nikoli _ 3 (pri 5 (lam 3)) (by norm_num) (by norm_num)
/-- Preveri se 5: 1/1024 je približno 0,1 %; deset razpolovnih časov fosforja (14,3 dni) je 143 dni, manj kot pet mesecev po 30 dni.
trditev: UNI-ULFMF-MODERNA2/jedrska-fizika#kviz-deset
besedilo: »Po desetih razpolovnih časih ostane $2^{-10} = 1/1024$ začetne aktivnosti, torej približno $0{,}1\,\%$. Pri ${}^{32}\mathrm{P}$ to pomeni skoraj pet mesecev hrambe.« -/
theorem kviz_deset (N : ℝ → ℝ) (T : ℝ) (h : Razpad (lam T) N) (hT : 0 < T) : Akt N (10 * T) = 2 ^ (-10 : ℤ) * Akt N 0 ∧ (2 ^ (-10 : ℤ) : ℝ) = 1 / 1024 ∧ |(100 / 1024 : ℝ) - 0.1| < 0.05 ∧
    10 * 14.3 < (5 * 30 : ℝ) ∧ (4.5 * 30 : ℝ) < 10 * 14.3 := by
  have q := ponA h hT 10; push_cast at q
  exact ⟨by rw [q]; norm_num; ring, by norm_num, by norm_num [abs_lt], by norm_num, by norm_num⟩
example := kviz_deset _ 3 (pri 5 (lam 3)) (by norm_num)

end Evklid.Lekcije.UNI_ULFMF_MODERNA2.JedrskaFizika
