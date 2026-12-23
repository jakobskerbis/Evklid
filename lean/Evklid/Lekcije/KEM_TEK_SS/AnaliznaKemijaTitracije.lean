/-
vir: content/lessons/KEM-TEK-SS/analizna-kemija-titracije.md
sha256: 4e6ac966565b3c465f7ac6fac8b6c6d9aee6a9285d1182163f0c0d1d53d43b13
Model: količine so realna števila v enotah lekcije (mol/L, mol, g/mol; prostornine v L, v razmerju V_T/V_A tudi v mL), enote so izpuščene, pretvorba mL → L je faktor 1/1000.
`Ekv a t nA nT`: reakcija je potekla natanko po enačbi, a delcev analita na t delcev titranta (obseg reakcije ξ: nA = a·ξ, nT = t·ξ). Vzorec z redčenjem in alikvotom je homogena
raztopina (enaka koncentracija povsod). Enačbe reakcij: delec je preslikava elementov v število atomov skupaj z nabojem `q`; urejena enačba ohranja atome in naboj.
pH = −log₁₀[H₃O⁺], pOH = −log₁₀[OH⁻], [H₃O⁺][OH⁻] = Kw = 10⁻¹⁴; šibka baza acetat: K_b = x²/(c − x) za x = [OH⁻], druge baze ni. Pri pH = pKₐ na polovici
je lastna disociacija kisline zanemarjena (acetata je natanko toliko, kolikor je dodane baze). Prehoda indikatorjev (fenolftalein 8,2 do 10,
metiloranž 4,4) sta podatka lekcije. Zaokrožene vrednosti so dokazane z mejo pol enote zadnjega mesta.
Ni v Leanu: da reakcije potečejo do konca in kaj nastane, disociacija »okoli 1 %« v uvodu, pH 5,3 v ekvivalenci šibke baze (konstanta ni podana), barve in območja indikatorjev, potek krivulje,
bromtimol modro, vrstni red dela z bireto, običajna vsebina namiznega kisa, zgodba, simulacija, risbe, vprašanja in napačni računi, zapisani v besedilu naloge.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_TEK_SS.AnaliznaKemijaTitracije

/-- Elementi in naboj q. -/
inductive El | H | C | O | Na | S | Mn | Fe | q

/-- Delec kot preslikava: število atomov vsakega elementa in naboj (`q`). -/
abbrev Delec := El → ℤ

/-- Skupno število atomov elementa oziroma skupni naboj na eni strani enačbe s koeficienti. -/
def skupaj (s : List (ℤ × Delec)) (e : El) : ℤ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: ohranjeni so atomi vsakega elementa in naboj. -/
def Urejena (L D : List (ℤ × Delec)) : Prop := ∀ e, skupaj L e = skupaj D e

/-- Elektron. -/
def em : Delec | .q => -1 | _ => 0
/-- Vodikov ion H⁺. -/
def H : Delec | .H => 1 | .q => 1 | _ => 0
/-- Voda. -/
def H2O : Delec | .H => 2 | .O => 1 | _ => 0
/-- Permanganatni ion. -/
def MnO4 : Delec | .Mn => 1 | .O => 4 | .q => -1 | _ => 0
/-- Ion Mn²⁺. -/
def Mn2 : Delec | .Mn => 1 | .q => 2 | _ => 0
/-- Ion Fe²⁺. -/
def Fe2 : Delec | .Fe => 1 | .q => 2 | _ => 0
/-- Ion Fe³⁺. -/
def Fe3 : Delec | .Fe => 1 | .q => 3 | _ => 0
/-- Ocetna kislina CH₃COOH. -/
def HAc : Delec | .C => 2 | .H => 4 | .O => 2 | _ => 0
/-- Natrijev hidroksid. -/
def NaOH : Delec | .Na => 1 | .O => 1 | .H => 1 | _ => 0
/-- Natrijev acetat CH₃COONa. -/
def NaAc : Delec | .C => 2 | .H => 3 | .O => 2 | .Na => 1 | _ => 0
/-- Žveplova(VI) kislina. -/
def H2SO4 : Delec | .H => 2 | .S => 1 | .O => 4 | _ => 0
/-- Natrijev sulfat. -/
def Na2SO4 : Delec | .Na => 2 | .S => 1 | .O => 4 | _ => 0

/-- pH = −log₁₀[H₃O⁺]. -/
noncomputable def pH (h : ℝ) : ℝ := -Real.logb 10 h

/-- pOH = −log₁₀[OH⁻]. -/
noncomputable def pOH (oh : ℝ) : ℝ := -Real.logb 10 oh

/-- pomozno -/
theorem pOH_pH (x : ℝ) : pOH x = pH x := rfl

/-- pomozno -/
theorem pH_pot (n : ℤ) : pH ((10 : ℝ) ^ n) = -n := by
  unfold pH
  rw [Real.logb, Real.log_zpow, mul_div_assoc, div_self (Real.log_pos (by norm_num)).ne', mul_one]

/-- pomozno -/
theorem pH_iff {h : ℝ} (hh : 0 < h) (x : ℝ) : pH h = x ↔ h = (10 : ℝ) ^ (-x) := by
  unfold pH
  rw [neg_eq_iff_eq_neg, Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) hh, eq_comm]

/-- pomozno -/
theorem pH_iffz {h : ℝ} (hh : 0 < h) (n : ℤ) : pH h = n ↔ h = (10 : ℝ) ^ (-n) := by
  rw [pH_iff hh, ← Real.rpow_intCast]; push_cast; rfl

/-- pomozno -/
theorem pH_mul {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : pH (a * b) = pH a + pH b := by
  unfold pH; rw [Real.logb_mul ha.ne' hb.ne']; ring

/-- pomozno -/
theorem pH_div {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : pH (a / b) = pH a - pH b := by
  unfold pH; rw [Real.logb_div ha.ne' hb.ne']; ring

/-- pomozno -/
theorem pH_lt {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : pH a < pH b ↔ b < a := by
  unfold pH; rw [neg_lt_neg_iff, Real.logb_lt_logb_iff (by norm_num) hb ha]

/-- pomozno -/
theorem pH_inj {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : pH a = pH b ↔ a = b := by
  constructor
  · intro h
    rcases lt_trichotomy a b with k | k | k
    · have := (pH_lt hb ha).2 k; linarith
    · exact k
    · have := (pH_lt ha hb).2 k; linarith
  · rintro rfl; rfl

/-- Spodnja meja za −log₁₀ c iz cele potence.
pomozno -/
theorem pH_sp (c : ℝ) (q : ℕ) (a : ℤ) (hc : 0 < c) (hq : 0 < q) (h : c ^ q < (10 : ℝ) ^ (-a)) : (a : ℝ) / q < pH c := by
  have k := (pH_lt (zpow_pos (by norm_num) _) (pow_pos hc q)).2 h
  rw [pH_pot] at k
  have e : pH (c ^ q) = q * pH c := by unfold pH; rw [Real.logb_pow]; ring
  rw [e] at k; push_cast at k
  rw [div_lt_iff₀ (by exact_mod_cast hq)]; linarith

/-- Zgornja meja za −log₁₀ c iz cele potence.
pomozno -/
theorem pH_zg (c : ℝ) (q : ℕ) (b : ℤ) (hc : 0 < c) (hq : 0 < q) (h : (10 : ℝ) ^ (-b) < c ^ q) : pH c < (b : ℝ) / q := by
  have k := (pH_lt (pow_pos hc q) (zpow_pos (by norm_num) _)).2 h
  rw [pH_pot] at k
  have e : pH (c ^ q) = q * pH c := by unfold pH; rw [Real.logb_pow]; ring
  rw [e] at k; push_cast at k
  rw [lt_div_iff₀ (by exact_mod_cast hq)]; linarith

/-- Meji za potenco z racionalnim eksponentom.
pomozno -/
theorem pot_meje (l u : ℝ) (q : ℕ) (p : ℤ) (hu : 0 < u) (hq : 0 < q) (h1 : l ^ q < (10 : ℝ) ^ p) (h2 : (10 : ℝ) ^ p < u ^ q) :
    l < (10 : ℝ) ^ ((p : ℝ) / q) ∧ (10 : ℝ) ^ ((p : ℝ) / q) < u := by
  have e : ((10 : ℝ) ^ ((p : ℝ) / q)) ^ q = (10 : ℝ) ^ p := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num), div_mul_cancel₀ _ (by exact_mod_cast hq.ne'), Real.rpow_intCast]
  have hp : (0 : ℝ) < (10 : ℝ) ^ ((p : ℝ) / q) := Real.rpow_pos_of_pos (by norm_num) _
  exact ⟨lt_of_pow_lt_pow_left₀ q hp.le (by rw [e]; exact h1), lt_of_pow_lt_pow_left₀ q hu.le (by rw [e]; exact h2)⟩

/-- Ionski produkt vode pri 25 °C. -/
noncomputable def Kw : ℝ := (10 : ℝ) ^ (-14 : ℤ)

/-- pomozno -/
theorem Kw_poz : 0 < Kw := zpow_pos (by norm_num) _

/-- pomozno -/
theorem oh_poz {h oh : ℝ} (hh : 0 < h) (hK : h * oh = Kw) : 0 < oh := by
  have : 0 < h * oh := hK ▸ Kw_poz
  exact (pos_iff_pos_of_mul_pos this).1 hh

/-- pomozno -/
theorem vsota14 {h oh : ℝ} (hh : 0 < h) (hK : h * oh = Kw) : pH h + pOH oh = 14 := by
  rw [pOH_pH, ← pH_mul hh (oh_poz hh hK), hK, Kw, pH_pot]; norm_num

/-- pomozno -/
theorem kislo {h oh : ℝ} (hh : 0 < h) (hK : h * oh = Kw) :
    (pH h < 7 ↔ oh < h) ∧ (pH h = 7 ↔ h = oh) ∧ (7 < pH h ↔ h < oh) := by
  have ho := oh_poz hh hK
  have s := vsota14 hh hK
  rw [pOH_pH] at s
  refine ⟨?_, ?_, ?_⟩
  · rw [← pH_lt hh ho]; constructor <;> intro k <;> linarith
  · rw [← pH_inj hh ho]; constructor <;> intro k <;> linarith
  · rw [← pH_lt ho hh]; constructor <;> intro k <;> linarith

/-- pomozno -/
theorem pH_koren {x : ℝ} (hx : 0 < x) : pH (√x) = pH x / 2 := by
  have h := pH_mul (Real.sqrt_pos.2 hx) (Real.sqrt_pos.2 hx)
  rw [Real.mul_self_sqrt hx.le] at h; linarith

/-- Meji za koren.
pomozno -/
theorem koren_m {l u x : ℝ} (hl : 0 ≤ l) (hu : 0 < u) (h1 : l ^ 2 < x) (h2 : x < u ^ 2) : l < √x ∧ √x < u :=
  ⟨(Real.lt_sqrt hl).2 h1, (Real.sqrt_lt' hu).2 h2⟩

/-- Šibka kislina s konstanto K v ravnotežju. -/
def Sibka (K c h : ℝ) : Prop := ∃ a ha : ℝ, 0 < h ∧ 0 < ha ∧ h = a ∧ a + ha = c ∧ K = h * a / ha

/-- pomozno -/
theorem sibka_iff {K c h : ℝ} : Sibka K c h ↔ 0 < h ∧ h < c ∧ K = h ^ 2 / (c - h) := by
  constructor
  · rintro ⟨a, ha, h1, h2, h3, h4, h5⟩
    have e : ha = c - h := by linarith
    subst h3; subst e
    exact ⟨h1, by linarith, by rw [h5]; ring⟩
  · rintro ⟨h1, h2, h3⟩
    exact ⟨h, c - h, h1, by linarith, rfl, by ring, by rw [h3]; ring⟩

/-- pomozno -/
theorem sibka_mul {K c h : ℝ} (s : Sibka K c h) : 0 < h ∧ h < c ∧ 0 < K ∧ h * h = K * (c - h) := by
  obtain ⟨h1, h2, h3⟩ := sibka_iff.1 s
  have p : 0 < c - h := by linarith
  refine ⟨h1, h2, by rw [h3]; positivity, ?_⟩
  rw [h3, div_mul_cancel₀ _ p.ne']; ring

/-- pomozno -/
theorem sibka_obstaja {K c : ℝ} (hK : 0 < K) (hc : 0 < c) : Sibka K c ((-K + √(K ^ 2 + 4 * (K * c))) / 2) := by
  have p : 0 < K * c := mul_pos hK hc
  have s := Real.sq_sqrt (show 0 ≤ K ^ 2 + 4 * (K * c) by positivity)
  obtain ⟨r1, r2⟩ := koren_m (l := K) (u := K + 2 * c) (x := K ^ 2 + 4 * (K * c)) hK.le (by linarith) (by linarith) (by nlinarith [mul_pos hc hc])
  generalize √(K ^ 2 + 4 * (K * c)) = r at *
  refine sibka_iff.2 ⟨by linarith, by linarith, ?_⟩
  rw [eq_div_iff (by linarith)]; nlinarith

/-- Pri deležu pod 5 % je √(K c) prevelik za manj kot 3 %.
pomozno -/
theorem priblizek_p {K c h : ℝ} (s : Sibka K c h) (hd : h / c < 0.05) : 0.97 * √(K * c) < h ∧ h < √(K * c) := by
  obtain ⟨hh, hc', hK, e⟩ := sibka_mul s
  have hc : 0 < c := hh.trans hc'
  have hd' : h < 0.05 * c := (div_lt_iff₀ hc).1 hd
  have p : 0 < K * c := mul_pos hK hc
  have r := Real.mul_self_sqrt p.le
  have s0 := Real.sqrt_pos.2 p
  have kh : 0 < K * h := mul_pos hK hh
  have kk : K * h < K * (0.05 * c) := mul_lt_mul_of_pos_left hd' hK
  constructor
  · by_contra q
    have q := not_lt.1 q
    have := mul_self_le_mul_self hh.le q
    nlinarith
  · by_contra q
    have q := not_lt.1 q
    have := mul_self_le_mul_self s0.le q
    nlinarith

/-! ## Stehiometrija titracije -/

/-- Točka ekvivalence: reakcija z obsegom ξ porabi a·ξ mol analita in t·ξ mol titranta. -/
def Ekv (a t : ℕ) (nA nT : ℝ) : Prop := ∃ ξ : ℝ, nA = a * ξ ∧ nT = t * ξ

/-- pomozno -/
theorem ekv_iff {a t : ℕ} (ht : t ≠ 0) {nA nT : ℝ} : Ekv a t nA nT ↔ nA = a / t * nT := by
  have h : (t : ℝ) ≠ 0 := by exact_mod_cast ht
  constructor
  · rintro ⟨x, rfl, rfl⟩; field_simp
  · intro e; exact ⟨nT / t, by rw [e]; ring, by field_simp⟩

/-- pomozno -/
theorem ekv11 {nA nT : ℝ} : Ekv 1 1 nA nT ↔ nA = nT := by rw [ekv_iff one_ne_zero]; norm_num

/-- pomozno -/
theorem ekv12 {nA nT : ℝ} : Ekv 1 2 nA nT ↔ nA = 1 / 2 * nT := by rw [ekv_iff two_ne_zero]; norm_num

/-- pomozno -/
theorem ekv51 {nA nT : ℝ} : Ekv 5 1 nA nT ↔ nA = 5 * nT := by rw [ekv_iff one_ne_zero]; norm_num

/-- V raztopini je del kisline (y mol) že disociiran, del (z mol) ne; pri istih 0,10 mol/L in 20,0 mL baza v točki ekvivalence porabi oboje, zato je poraba 20,0 mL ne glede na y.
trditev: KEM-TEK-SS/analizna-kemija-titracije#uganka
besedilo: »Za obe $20{,}0\,\mathrm{mL}$.« -/
theorem uganka {y z v : ℝ} (h : y + z = 0.10 * (20.0 / 1000)) (e : Ekv 1 1 (y + z) (0.10 * (v / 1000))) : v = 20.0 := by
  rw [ekv11, h] at e; linarith

example := uganka (y := 0) (z := 0.10 * (20.0 / 1000)) (v := 20.0) (zero_add _) (ekv11.2 (zero_add _))

/-- Iz koncentracije c = n/V sledi množina titranta, in obratno.
trditev: KEM-TEK-SS/analizna-kemija-titracije#mnozina-titranta
besedilo: »$$n_\mathrm{T} = c_\mathrm{T} \cdot V_\mathrm{T}$$« -/
theorem mnozina_titranta {c n V : ℝ} (hV : 0 < V) : c = n / V ↔ n = c * V := by rw [eq_div_iff hV.ne', eq_comm]

example := mnozina_titranta (c := 2) (n := 6) (V := 3) (by norm_num)

/-- V točki ekvivalence, ko a delcev analita reagira s t delci titranta (t ≠ 0), in obratno.
trditev: KEM-TEK-SS/analizna-kemija-titracije#ekvivalenca
besedilo: »$$n_\mathrm{A} = \frac{a}{t} \cdot n_\mathrm{T}$$« -/
theorem ekvivalenca {a t : ℕ} (ht : t ≠ 0) {nA nT : ℝ} : Ekv a t nA nT ↔ nA = a / t * nT := ekv_iff ht

example := ekvivalenca (a := 5) (t := 1) one_ne_zero (nA := 5) (nT := 1)

/-- Koncentracija iz množine v vzorcu s prostornino V (nA = cA·V).
trditev: KEM-TEK-SS/analizna-kemija-titracije#koncentracija
besedilo: »$$c_\mathrm{A} = \frac{n_\mathrm{A}}{V_\mathrm{A}}$$« -/
theorem koncentracija {cA nA V : ℝ} (hV : 0 < V) : nA = cA * V ↔ cA = nA / V := by rw [eq_div_iff hV.ne', eq_comm]

example := koncentracija (cA := 2) (nA := 6) (V := 3) (by norm_num)

/-- V ekvivalenci je Na⁺ toliko kot vsega acetata: a + ha = na. Ker acetat veže nekaj H⁺ (ha > 0) in je raztopina nevtralna (h + na = oh + a), je pH nad 7 pri vsaki koncentraciji.
trditev: KEM-TEK-SS/analizna-kemija-titracije#acetat
besedilo: »Acetatni ion je šibka baza, zato je pH nad 7.« -/
theorem acetat {h oh na a ha : ℝ} (hh : 0 < h) (hK : h * oh = Kw) (nevtralno : h + na = oh + a) (snov : a + ha = na) (hha : 0 < ha) : 7 < pH h :=
  (kislo hh hK).2.2.2 (by linarith)

/-- pomozno -/
theorem w1 {K : ℝ} (hK : 0 < K) : 0 < Kw / √K ∧ Kw / √K * √K = Kw := ⟨div_pos Kw_poz (Real.sqrt_pos.2 hK), div_mul_cancel₀ _ (Real.sqrt_pos.2 hK).ne'⟩

example := acetat (h := (10 : ℝ) ^ (-8 : ℤ)) (oh := (10 : ℝ) ^ (-6 : ℤ)) (na := 1) (a := 1 - ((10 : ℝ) ^ (-6 : ℤ) - (10 : ℝ) ^ (-8 : ℤ))) (ha := (10 : ℝ) ^ (-6 : ℤ) - (10 : ℝ) ^ (-8 : ℤ))
  (by positivity) (by unfold Kw; norm_num) (by ring) (by ring) (by norm_num)

/-- Polreakciji: MnO₄⁻ v kislem sprejme pet elektronov (število je zaradi naboja natanko 5), Fe²⁺ odda enega.
trditev: KEM-TEK-SS/analizna-kemija-titracije#elektroni
besedilo: »V kisli raztopini $\mathrm{MnO_4^-}$ sprejme pet elektronov, $\mathrm{Fe^{2+}}$ odda enega« -/
theorem elektroni : (∀ n : ℤ, Urejena [(1, MnO4), (8, H), (n, em)] [(1, Mn2), (4, H2O)] ↔ n = 5) ∧ ∀ n : ℤ, Urejena [(1, Fe2)] [(1, Fe3), (n, em)] ↔ n = 1 := by
  constructor <;> intro n <;> constructor
  · intro h; have := h .q; simp [skupaj, MnO4, H, em, Mn2, H2O] at this; omega
  · rintro rfl e; cases e <;> rfl
  · intro h; have := h .q; simp [skupaj, Fe2, Fe3, em] at this; omega
  · rintro rfl e; cases e <;> rfl

/-- Ohranijo se atomi in naboj; vsaka druga ureditev je večkratnik zapisane.
trditev: KEM-TEK-SS/analizna-kemija-titracije#permanganat
besedilo: »$$\mathrm{MnO_4^-} + 5\,\mathrm{Fe^{2+}} + 8\,\mathrm{H^+} \rightarrow \mathrm{Mn^{2+}} + 5\,\mathrm{Fe^{3+}} + 4\,\mathrm{H_2O}$$« -/
theorem permanganat : Urejena [(1, MnO4), (5, Fe2), (8, H)] [(1, Mn2), (5, Fe3), (4, H2O)] ∧ ∀ a b c d e' f : ℤ, Urejena [(a, MnO4), (b, Fe2), (c, H)] [(d, Mn2), (e', Fe3), (f, H2O)] ↔
    ∃ k : ℤ, a = 1 * k ∧ b = 5 * k ∧ c = 8 * k ∧ d = 1 * k ∧ e' = 5 * k ∧ f = 4 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d e' f => ⟨fun h => ?_, ?_⟩⟩
  · have hMn := h .Mn
    have hFe := h .Fe
    have hO := h .O
    have hH := h .H
    have hq := h .q
    simp [skupaj, MnO4, Fe2, H, Mn2, Fe3, H2O] at hMn hFe hO hH hq
    exact ⟨a, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [skupaj, MnO4, Fe2, H, Mn2, Fe3, H2O] <;> ring

/-- Če se del titranta (x > 0) porabi za klorid, je poraba večja od potrebne (n) in iz nje izračunana množina železa 5·(n + x) previsoka.
trditev: KEM-TEK-SS/analizna-kemija-titracije#klorid
besedilo: »Del permanganata bi se porabil za klorid, poraba bi bila prevelika in izračunana množina železa previsoka.« -/
theorem klorid {nFe n x : ℝ} (e : Ekv 5 1 nFe n) (hx : 0 < x) : n < n + x ∧ nFe < 5 * (n + x) := by rw [ekv51] at e; constructor <;> linarith

example := klorid (nFe := 5) (n := 1) (x := 1) (ekv51.2 (by norm_num)) one_pos

/-- Bučka in alikvot imata isto koncentracijo c: množina v bučki je f-kratnik množine v alikvotu natanko za f = V_b/V_p.
trditev: KEM-TEK-SS/analizna-kemija-titracije#alikvot
besedilo: »$$f = \frac{V_\mathrm{b}}{V_\mathrm{p}}$$« -/
theorem alikvot {c Vb Vp f : ℝ} (hc : 0 < c) (hp : 0 < Vp) : c * Vb = f * (c * Vp) ↔ f = Vb / Vp := by
  rw [eq_div_iff hp.ne', show f * (c * Vp) = c * (f * Vp) by ring, mul_right_inj' hc.ne', eq_comm]

example := alikvot (c := 1) (Vb := 100) (Vp := 25) (f := 4) (by norm_num) (by norm_num)

/-! ## Kis -/

/-- pomozno -/
theorem enacba_kis : Urejena [(1, HAc), (1, NaOH)] [(1, NaAc), (1, H2O)] ∧ ∀ a b c d : ℤ, Urejena [(a, HAc), (b, NaOH)] [(c, NaAc), (d, H2O)] ↔
    ∃ k : ℤ, a = 1 * k ∧ b = 1 * k ∧ c = 1 * k ∧ d = 1 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hC := h .C
    have hNa := h .Na
    have hH := h .H
    have hO := h .O
    simp [skupaj, HAc, NaOH, NaAc, H2O] at hC hNa hH hO
    exact ⟨a, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [skupaj, HAc, NaOH, NaAc, H2O] <;> ring

/-- Enačba je urejena s koeficienti 1 (druge ureditve so večkratniki), zato v točki ekvivalence velja obrazec za koncentracijo.
trditev: KEM-TEK-SS/analizna-kemija-titracije#p1-obrazec
besedilo: »$\mathrm{CH_3COOH} + \mathrm{NaOH} \rightarrow \mathrm{CH_3COONa} + \mathrm{H_2O}$, razmerje $1 : 1$, zato $c_\mathrm{A} = \dfrac{c_\mathrm{T} \cdot V_\mathrm{T}}{V_\mathrm{A}}$« -/
theorem p1_obrazec {cA cT VA VT : ℝ} (hV : 0 < VA) : (Urejena [(1, HAc), (1, NaOH)] [(1, NaAc), (1, H2O)] ∧
    ∀ a b c d : ℤ, Urejena [(a, HAc), (b, NaOH)] [(c, NaAc), (d, H2O)] → a = b) ∧ (Ekv 1 1 (cA * VA) (cT * VT) ↔ cA = cT * VT / VA) := by
  refine ⟨⟨enacba_kis.1, fun a b c d h => ?_⟩, by rw [ekv11, eq_div_iff hV.ne']⟩
  obtain ⟨k, h1, h2, -⟩ := (enacba_kis.2 a b c d).1 h
  rw [h1, h2]

example := p1_obrazec (cA := 1) (cT := 1) (VA := 1) (VT := 1) one_pos
example := (p1_obrazec (cA := 1) (cT := 1) (VA := 1) (VT := 1) one_pos).1.2 1 1 1 1 enacba_kis.1

/-- Isti faktor enote (k ≠ 0) v števcu in imenovalcu se pokrajša.
trditev: KEM-TEK-SS/analizna-kemija-titracije#p1-enote
besedilo: »Razmerje je $1 : 1$, prostornini sta v istih enotah, zato se mL pokrajšajo.« -/
theorem p1_enote {k cA cT VA VT : ℝ} (hk : k ≠ 0) (hV : 0 < VA) (e : Ekv 1 1 (cA * (k * VA)) (cT * (k * VT))) : cA = cT * (k * VT) / (k * VA) ∧ cA = cT * VT / VA := by
  have h := ekv11.1 e
  have q : cA = cT * (k * VT) / (k * VA) := by rw [eq_div_iff (mul_ne_zero hk hV.ne')]; exact h
  exact ⟨q, by rw [q]; field_simp⟩

example := p1_enote (k := 1 / 1000) (cA := 1) (cT := 1) (VA := 1) (VT := 1) (by norm_num) one_pos (ekv11.2 rfl)

/-- pomozno -/
theorem p1_p {cA : ℝ} (e : Ekv 1 1 (cA * (20.00 / 1000)) (0.1000 * (16.40 / 1000))) : cA = 0.08200 := by rw [ekv11] at e; linarith

/-- pomozno -/
theorem p1_w : Ekv 1 1 (0.08200 * (20.00 / 1000)) (0.1000 * (16.40 / 1000)) := ekv11.2 (by norm_num)

/-- trditev: KEM-TEK-SS/analizna-kemija-titracije#p1-razredcen
besedilo: »$c_\mathrm{A} = \dfrac{0{,}1000 \cdot 16{,}40}{20{,}00} = 0{,}08200\,\mathrm{mol/L}$ v razredčenem kisu.« -/
theorem p1_razredcen {cA : ℝ} (e : Ekv 1 1 (cA * (20.00 / 1000)) (0.1000 * (16.40 / 1000))) : cA = 0.1000 * 16.40 / 20.00 ∧ cA = 0.08200 :=
  ⟨by rw [p1_p e]; norm_num, p1_p e⟩

example := p1_razredcen p1_w

/-- pomozno -/
theorem p1_p' {cA c V : ℝ} (e : Ekv 1 1 (cA * (20.00 / 1000)) (0.1000 * (16.40 / 1000))) (hV : 0 < V) (r : c * V = cA * (10 * V)) : c = 0.8200 := by
  rw [p1_p e] at r
  have : (c - 0.8200) * V = 0 := by linarith
  rcases mul_eq_zero.1 this with h | h <;> linarith

/-- Desetkratno redčenje ohrani množino: c·V = cA·(10·V).
trditev: KEM-TEK-SS/analizna-kemija-titracije#p1-nerazredcen
besedilo: »Pred redčenjem je bila desetkrat večja: $0{,}8200\,\mathrm{mol/L}$.« -/
theorem p1_nerazredcen {cA c V : ℝ} (e : Ekv 1 1 (cA * (20.00 / 1000)) (0.1000 * (16.40 / 1000))) (hV : 0 < V) (r : c * V = cA * (10 * V)) : c = 10 * cA ∧ c = 0.8200 :=
  ⟨by rw [p1_p' e hV r, p1_p e]; norm_num, p1_p' e hV r⟩

example := p1_nerazredcen (c := 0.8200) p1_w one_pos (by norm_num)

/-- Masa m = n·M v prostornini V (n = c·V) da masno koncentracijo c·M (natančni zmnožek je 49,241); v 100 mL (= 0,1 L) je okoli 4,9 g.
trditev: KEM-TEK-SS/analizna-kemija-titracije#p1-masna
besedilo: »Masna koncentracija: $0{,}8200 \cdot 60{,}05 \approx 49{,}24\,\mathrm{g/L}$, torej okoli $4{,}9\,\mathrm{g}$ kisline v $100\,\mathrm{mL}$.« -/
theorem p1_masna {m V : ℝ} (hV : 0 < V) (e : m = 0.8200 * V * 60.05) : m / V = 0.8200 * 60.05 ∧ |m / V - 49.24| < 0.005 ∧ |m / V * (100 / 1000) - 4.9| < 0.05 := by
  have q : m / V = 0.8200 * 60.05 := by rw [e]; field_simp
  refine ⟨q, ?_, ?_⟩ <;> rw [q, abs_lt] <;> constructor <;> norm_num

example := p1_masna (V := 1) one_pos rfl

/-- trditev: KEM-TEK-SS/analizna-kemija-titracije#p1-odgovor
besedilo: »kis vsebuje $0{,}8200\,\mathrm{mol/L}$ ocetne kisline« -/
theorem p1_odgovor {cA c V : ℝ} (e : Ekv 1 1 (cA * (20.00 / 1000)) (0.1000 * (16.40 / 1000))) (hV : 0 < V) (r : c * V = cA * (10 * V)) : c = 0.8200 := p1_p' e hV r

example := p1_odgovor (c := 0.8200) p1_w one_pos (by norm_num)

/-! ## pH v točki ekvivalence -/

/-- K_b iz K_a·K_b = Kw; ravnotežna koncentracija x = [OH⁻] se od √(K_b·c) razlikuje za manj kot 3 % (če je x pod 5 % od c); pH = 14 − pOH iz ionskega produkta.
trditev: KEM-TEK-SS/analizna-kemija-titracije#p2-obrazec
besedilo: »$K_\mathrm{b} = \dfrac{K_\mathrm{w}}{K_\mathrm{a}}$; $[\mathrm{OH^-}] \approx \sqrt{K_\mathrm{b} \cdot c}$; $\mathrm{pH} = 14 - \mathrm{pOH}$« -/
theorem p2_obrazec {Ka Kb c x h : ℝ} (hKa : 0 < Ka) (e : Ka * Kb = Kw) (s : Sibka Kb c x) (hd : x / c < 0.05) (hh : 0 < h) (hK : h * x = Kw) :
    Kb = Kw / Ka ∧ (0.97 * √(Kb * c) < x ∧ x < √(Kb * c)) ∧ pH h = 14 - pOH x :=
  ⟨by rw [eq_div_iff hKa.ne', mul_comm]; exact e, priblizek_p s hd, by linarith [vsota14 hh hK]⟩

example := p2_obrazec (Ka := Kw / (1 / 9900)) (Kb := 1 / 9900) (c := 1) (x := 1 / 100) (h := Kw / (1 / 100)) (div_pos Kw_poz (by norm_num)) (div_mul_cancel₀ _ (by norm_num))
  (sibka_iff.2 (by norm_num)) (by norm_num) (div_pos Kw_poz (by norm_num)) (div_mul_cancel₀ _ (by norm_num))

/-- Množina kisline (= acetata) v 16,40 mL porabljene baze.
trditev: KEM-TEK-SS/analizna-kemija-titracije#p2-mnozina
besedilo: »Vsa kislina je postala acetat: $n = 0{,}1000 \cdot 0{,}01640 = 1{,}640 \cdot 10^{-3}\,\mathrm{mol}$.« -/
theorem p2_mnozina {n : ℝ} (e : Ekv 1 1 n (0.1000 * (16.40 / 1000))) : n = 0.1000 * 0.01640 ∧ n = 1.640 / 10 ^ 3 := by
  rw [ekv11] at e; rw [e]; constructor <;> norm_num

example := p2_mnozina (ekv11.2 rfl)

/-- V 20,00 mL + 16,40 mL = 36,40 mL; prostornina je večja od začetne.
trditev: KEM-TEK-SS/analizna-kemija-titracije#p2-koncentracija
besedilo: »$c = \dfrac{1{,}640 \cdot 10^{-3}\,\mathrm{mol}}{0{,}03640\,\mathrm{L}} \approx 0{,}04505\,\mathrm{mol/L}$; prostornina se je med titracijo povečala.« -/
theorem p2_koncentracija : ((20.00 + 16.40) / 1000 : ℝ) = 0.03640 ∧ |(1.640 / 10 ^ 3 / 0.03640 : ℝ) - 0.04505| < 0.000005 ∧ (20.00 / 1000 : ℝ) < 0.03640 := by
  refine ⟨by norm_num, ?_, by norm_num⟩
  rw [abs_lt]; constructor <;> norm_num

/-- trditev: KEM-TEK-SS/analizna-kemija-titracije#p2-kb
besedilo: »$K_\mathrm{b} = \dfrac{1{,}0 \cdot 10^{-14}}{1{,}8 \cdot 10^{-5}} \approx 5{,}56 \cdot 10^{-10}$.« -/
theorem p2_kb {Kb : ℝ} (e : 1.8 / 10 ^ 5 * Kb = Kw) : Kb = (1.0 / 10 ^ 14) / (1.8 / 10 ^ 5) ∧ |Kb - 5.56 / 10 ^ 10| < 0.005 / 10 ^ 10 := by
  have q : Kb = (1.0 / 10 ^ 14) / (1.8 / 10 ^ 5) := by rw [eq_div_iff (by norm_num), mul_comm, e, Kw]; norm_num
  exact ⟨q, by rw [q, abs_lt]; constructor <;> norm_num⟩

example := p2_kb (Kb := Kw / (1.8 / 10 ^ 5)) (by field_simp)

/-- pomozno -/
theorem l556_m : |pH (5.56*0.04505) - (0.60123)| < 0.0003 := by
  have h1 := pH_sp (5.56*0.04505) 163 (98) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pH_zg (5.56*0.04505) 133 (80) (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem l556 : |pH (5.56*0.04505 / 10 ^ 10) - 10.60123| < 0.0003 := by
  have h := abs_lt.1 l556_m
  have e := pH_pot 10
  rw [show ((10 : ℝ) ^ (10 : ℤ)) = 10 ^ 10 by norm_num] at e
  rw [pH_div (by norm_num) (by norm_num), e, abs_lt]
  push_cast
  constructor <;> linarith [h.1, h.2]

/-- pomozno -/
theorem p2_oh : |√(5.56 / 10 ^ 10 * 0.04505) - 5.00 / 10 ^ 6| < 0.005 / 10 ^ 6 ∧ |pOH (√(5.56 / 10 ^ 10 * 0.04505)) - 5.30| < 0.005 := by
  have r := koren_m (l := 5.004 / 10 ^ 6) (u := 5.0049 / 10 ^ 6) (x := 5.56 / 10 ^ 10 * 0.04505) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have k := abs_lt.1 l556
  constructor
  · rw [abs_lt]; constructor <;> linarith [r.1, r.2]
  · rw [pOH_pH, pH_koren (by norm_num), show (5.56 / 10 ^ 10 * 0.04505 : ℝ) = 5.56 * 0.04505 / 10 ^ 10 by ring, abs_lt]; constructor <;> linarith [k.1, k.2]

/-- [OH⁻], pOH in pH (iz [H₃O⁺][OH⁻] = Kw).
trditev: KEM-TEK-SS/analizna-kemija-titracije#p2-ph
besedilo: »$[\mathrm{OH^-}] = \sqrt{5{,}56 \cdot 10^{-10} \cdot 0{,}04505} \approx 5{,}00 \cdot 10^{-6}\,\mathrm{mol/L}$, $\mathrm{pOH} \approx 5{,}30$, $\mathrm{pH} \approx 8{,}70$.« -/
theorem p2_ph {h : ℝ} (hh : 0 < h) (hK : h * √(5.56 / 10 ^ 10 * 0.04505) = Kw) : |√(5.56 / 10 ^ 10 * 0.04505) - 5.00 / 10 ^ 6| < 0.005 / 10 ^ 6 ∧
    |pOH (√(5.56 / 10 ^ 10 * 0.04505)) - 5.30| < 0.005 ∧ |pH h - 8.70| < 0.005 := by
  have w := vsota14 hh hK
  have k := abs_lt.1 p2_oh.2
  exact ⟨p2_oh.1, p2_oh.2, by rw [abs_lt]; constructor <;> linarith [k.1, k.2]⟩

/-- pomozno -/
theorem p2_w : 0 < Kw / √(5.56 / 10 ^ 10 * 0.04505) ∧ Kw / √(5.56 / 10 ^ 10 * 0.04505) * √(5.56 / 10 ^ 10 * 0.04505) = Kw := w1 (by norm_num)

example := p2_ph p2_w.1 p2_w.2

/-- Delež nevtralizirane kisline a/(a + ha), kadar je Kₐ = h·a/ha.
pomozno -/
theorem delez {K h a ha : ℝ} (hh : 0 < h) (h1 : 0 < a) (h2 : 0 < ha) (e : K = h * a / ha) : a / (a + ha) = K / (K + h) := by
  rw [e]; field_simp

/-- pH 8,70 je v območju 8,2 do 10. Pri pH 4,4 je delež nevtralizirane kisline (acetat) v mejah 1/3 ± 0,03 (natančneje 0,31).
trditev: KEM-TEK-SS/analizna-kemija-titracije#p2-odgovor
besedilo: »Odgovor: pH je $8{,}70$, kar leži v območju fenolftaleina. Metiloranž bi postal rumen že pri pH $4{,}4$, ko je nevtralizirana šele okoli tretjina kisline.« -/
theorem p2_odgovor {h k a ha : ℝ} (hh : 0 < h) (hK : h * √(5.56 / 10 ^ 10 * 0.04505) = Kw) (hk : 0 < k) (ek : pH k = 4.4) (h1 : 0 < a) (h2 : 0 < ha)
    (e : 1.8 / 10 ^ 5 = k * a / ha) : |pH h - 8.70| < 0.005 ∧ 8.2 < pH h ∧ pH h < 10 ∧ |a / (a + ha) - 1 / 3| < 0.03 := by
  have p := (p2_ph hh hK).2.2
  have q := abs_lt.1 p
  refine ⟨p, by linarith [q.1], by linarith [q.2], ?_⟩
  have m := pot_meje (3.9 / 10 ^ 5) (4 / 10 ^ 5) 5 (-22) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [show (((-22 : ℤ) : ℝ) / ((5 : ℕ) : ℝ)) = -4.4 by norm_num, ← (pH_iff hk 4.4).1 ek] at m
  rw [delez hk h1 h2 e, abs_lt]
  have z : 0 < 1.8 / 10 ^ 5 + k := by positivity
  constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ z]; norm_num at m ⊢; linarith [m.1, m.2]
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ z]; norm_num at m ⊢; linarith [m.1, m.2]

example := p2_odgovor (k := (10 : ℝ) ^ (-4.4 : ℝ)) (a := 1.8 / 10 ^ 5) (ha := (10 : ℝ) ^ (-4.4 : ℝ)) p2_w.1 p2_w.2 (Real.rpow_pos_of_pos (by norm_num) _)
  ((pH_iff (Real.rpow_pos_of_pos (by norm_num) _) _).2 rfl) (by norm_num) (Real.rpow_pos_of_pos (by norm_num) _)
  (by rw [mul_comm, mul_div_assoc, div_self (Real.rpow_pos_of_pos (by norm_num) _).ne', mul_one])

/-! ## Železo v tableti -/

/-- Železo v tableti: titrant cT·VT, v alikvotu petkrat toliko železa, v bučki (enaka koncentracija c) f-krat toliko za f = V_b/V_p, masa n·M iz M = m/n.
trditev: KEM-TEK-SS/analizna-kemija-titracije#p3-obrazec
besedilo: »$n_\mathrm{T} = c_\mathrm{T} \cdot V_\mathrm{T}$; $n_\mathrm{A} = 5 \cdot n_\mathrm{T}$; cela tableta $f \cdot n_\mathrm{A}$; $m = n \cdot M$« -/
theorem p3_obrazec {nT cT VT nA c Vp Vb n m M : ℝ} (hT : 0 < VT) (hp : 0 < Vp) (hn : 0 < n) (eT : cT = nT / VT) (e : Ekv 5 1 nA nT) (eA : nA = c * Vp) (eb : n = c * Vb) (eM : M = m / n) :
    nT = cT * VT ∧ nA = 5 * nT ∧ n = Vb / Vp * nA ∧ m = n * M :=
  ⟨by rw [eT]; field_simp, ekv51.1 e, by rw [eA, eb]; field_simp, by rw [eM]; field_simp⟩

example := p3_obrazec (nT := 1) (cT := 1) (VT := 1) (nA := 5) (c := 5) (Vp := 1) (Vb := 4) (n := 20) (m := 40) (M := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (ekv51.2 (by norm_num)) (by norm_num) (by norm_num) (by norm_num)

/-- Prostornina 8,95 mL = 0,00895 L.
trditev: KEM-TEK-SS/analizna-kemija-titracije#p3-titrant
besedilo: »$n_\mathrm{T} = 0{,}01000\,\mathrm{mol/L} \cdot 0{,}00895\,\mathrm{L} = 8{,}95 \cdot 10^{-5}\,\mathrm{mol}$ permanganata.« -/
theorem p3_titrant : (8.95 / 1000 : ℝ) = 0.00895 ∧ (0.01000 * 0.00895 : ℝ) = 8.95 / 10 ^ 5 := by constructor <;> norm_num

/-- Pet Fe²⁺ na en MnO₄⁻.
trditev: KEM-TEK-SS/analizna-kemija-titracije#p3-alikvot
besedilo: »Vsak $\mathrm{MnO_4^-}$ oksidira pet $\mathrm{Fe^{2+}}$: $n_\mathrm{A} = 5 \cdot 8{,}95 \cdot 10^{-5} = 4{,}475 \cdot 10^{-4}\,\mathrm{mol}$ v alikvotu.« -/
theorem p3_alikvot {nA : ℝ} (e : Ekv 5 1 nA (8.95 / 10 ^ 5)) : nA = 5 * (8.95 / 10 ^ 5) ∧ nA = 4.475 / 10 ^ 4 := by
  rw [ekv51] at e; exact ⟨e, by rw [e]; norm_num⟩

example := p3_alikvot (ekv51.2 rfl)

/-- Pri enaki koncentraciji c v bučki in alikvotu je množina v bučki štirikratna.
trditev: KEM-TEK-SS/analizna-kemija-titracije#p3-faktor
besedilo: »Faktor alikvota je $f = \dfrac{100{,}0}{25{,}00} = 4$« -/
theorem p3_faktor (c : ℝ) : (100.0 / 25.00 : ℝ) = 4 ∧ c * 100.0 = 4 * (c * 25.00) := ⟨by norm_num, by linarith⟩

/-- Od porabe 8,95 mL do mase železa (natančni zmnožek je 0,0999715 g).
trditev: KEM-TEK-SS/analizna-kemija-titracije#p3-resitev
besedilo: »$n = 4 \cdot 4{,}475 \cdot 10^{-4} = 1{,}790 \cdot 10^{-3}\,\mathrm{mol}$, $m = 1{,}790 \cdot 10^{-3}\,\mathrm{mol} \cdot 55{,}85\,\mathrm{g/mol} \approx 0{,}100\,\mathrm{g} = 100\,\mathrm{mg}$ (tri veljavna mesta, kot jih ima poraba $8{,}95\,\mathrm{mL}$).« -/
theorem p3_resitev {nA c n : ℝ} (e : Ekv 5 1 nA (0.01000 * (8.95 / 1000))) (eA : nA = c * 25.00) (eb : n = c * 100.0) : n = 4 * (4.475 / 10 ^ 4) ∧ n = 1.790 / 10 ^ 3 ∧
    |n * 55.85 - 0.100| < 0.0005 ∧ (0.100 * 1000 : ℝ) = 100 ∧ |n * 55.85 * 1000 - 100| < 0.5 := by
  rw [ekv51] at e
  have q : n = 1.790 / 10 ^ 3 := by linarith
  refine ⟨by rw [q]; norm_num, q, ?_, by norm_num, ?_⟩ <;> rw [q, abs_lt] <;> constructor <;> norm_num

example := p3_resitev (nA := 4.475 / 10 ^ 4) (c := 1.790 / 10 ^ 5) (ekv51.2 (by norm_num)) (by norm_num) rfl

/-! ## Pogoste napake -/

/-- Pri istem titrantu in vzorcu: prezgodnji konec (manjša poraba V') da manjšo izračunano koncentracijo od prave.
trditev: KEM-TEK-SS/analizna-kemija-titracije#napaka-prezgodaj
besedilo: »konča prezgodaj in dobi prenizko koncentracijo.« -/
theorem napaka_prezgodaj {cA cT VA VT V' : ℝ} (hT : 0 < cT) (hA : 0 < VA) (e : Ekv 1 1 (cA * VA) (cT * VT)) (h : V' < VT) : cT * V' / VA < cA := by
  rw [ekv11] at e; rw [div_lt_iff₀ hA, e]; exact mul_lt_mul_of_pos_left h hT

example := napaka_prezgodaj (cA := 1) (cT := 1) (VA := 1) (VT := 1) (V' := 0.5) one_pos one_pos (ekv11.2 rfl) (by norm_num)

/-- Z razmerjem 1 : 1 bi iz iste porabe za H₂SO₄ (prav 1 : 2) dobili dvakratno koncentracijo, za Fe²⁺ (prav 5 : 1) pa petino množine.
trditev: KEM-TEK-SS/analizna-kemija-titracije#napaka-razmerje
besedilo: »Pri $\mathrm{H_2SO_4}$ dobiš dvakrat preveliko koncentracijo, pri $\mathrm{Fe^{2+}}$ s permanganatom petkrat premajhno množino železa.« -/
theorem napaka_razmerje {cA cT VA VT nFe nT : ℝ} (hA : 0 < VA) (e : Ekv 1 2 (cA * VA) (cT * VT)) (e' : Ekv 5 1 nFe nT) : cT * VT / VA = 2 * cA ∧ nT = nFe / 5 := by
  rw [ekv12] at e; rw [ekv51] at e'
  exact ⟨by rw [div_eq_iff hA.ne']; linarith, by linarith⟩

example := napaka_razmerje (cA := 1) (cT := 2) (VA := 1) (VT := 1) (nFe := 5) (nT := 1) one_pos (ekv12.2 (by norm_num)) (ekv51.2 (by norm_num))

/-- Enoti (faktorja j in k glede na liter) se pokrajšata natanko tedaj, ko sta enaki; vrednost V v mL (1000·V) v n = c·V ne da prave množine.
trditev: KEM-TEK-SS/analizna-kemija-titracije#napaka-enote
besedilo: »**Mešanje mL in L.** V $c_\mathrm{A} = \dfrac{c_\mathrm{T} V_\mathrm{T}}{V_\mathrm{A}}$ se enoti volumna pokrajšata le, če sta obe v mL ali obe v L. Pri $n = c \cdot V$ pa mora biti $V$ v litrih.« -/
theorem napaka_enote {j k cT VT VA c V : ℝ} (hk : 0 < k) (hc : 0 < cT) (hT : 0 < VT) (hA : 0 < VA) (hc' : 0 < c) (hV : 0 < V) :
    (cT * (j * VT) / (k * VA) = cT * VT / VA ↔ j = k) ∧ c * (1000 * V) ≠ c * V := by
  constructor
  · rw [div_eq_div_iff (by positivity) hA.ne']
    constructor
    · intro h
      have : (j - k) * (cT * VT * VA) = 0 := by linear_combination h
      rcases mul_eq_zero.1 this with z | z
      · linarith
      · exact absurd z (by positivity)
    · rintro rfl; ring
  · intro h; nlinarith [mul_pos hc' hV]

example := napaka_enote (j := 1) (k := 1) (cT := 1) (VT := 1) (VA := 1) (c := 1) (V := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Povzetek -/

/-- trditev: KEM-TEK-SS/analizna-kemija-titracije#povzetek-titracija
besedilo: »Titracija meri volumen titranta; iz njega $n_\mathrm{T} = c_\mathrm{T} \cdot V_\mathrm{T}$ in po enačbi reakcije $n_\mathrm{A} = \dfrac{a}{t} n_\mathrm{T}$.« -/
theorem povzetek_titracija {a t : ℕ} {cT nT VT nA : ℝ} (ht : t ≠ 0) (hV : 0 < VT) (eT : cT = nT / VT) (e : Ekv a t nA nT) : nT = cT * VT ∧ nA = a / t * nT :=
  ⟨(mnozina_titranta hV).1 eT, (ekv_iff ht).1 e⟩

example := povzetek_titracija (a := 1) (t := 2) (cT := 2) (nT := 2) (VT := 1) (nA := 1) two_ne_zero one_pos (by norm_num) (ekv12.2 (by norm_num))

/-- Dve kislini z enako skupno množino (disociirani del y, y' in nedisociirani z, z') porabita enako množino baze.
trditev: KEM-TEK-SS/analizna-kemija-titracije#povzetek-sibka
besedilo: »Šibka in močna kislina z enako množino porabita enako baze.« -/
theorem povzetek_sibka {y z y' z' nT nT' : ℝ} (h : y + z = y' + z') (e : Ekv 1 1 (y + z) nT) (e' : Ekv 1 1 (y' + z') nT') : nT = nT' := by
  rw [ekv11] at e e'; linarith

example := povzetek_sibka (y := 1) (z := 0) (y' := 0) (z' := 1) (nT := 1) (nT' := 1) (by norm_num) (ekv11.2 (by norm_num)) (ekv11.2 (by norm_num))

/-- V vsaki urejeni enačbi je Fe²⁺ petkrat toliko kot MnO₄⁻.
trditev: KEM-TEK-SS/analizna-kemija-titracije#povzetek-permanganat
besedilo: »$\mathrm{MnO_4^-} : \mathrm{Fe^{2+}} = 1 : 5$« -/
theorem povzetek_permanganat {a b c d e' f : ℤ} (h : Urejena [(a, MnO4), (b, Fe2), (c, H)] [(d, Mn2), (e', Fe3), (f, H2O)]) : b = 5 * a := by
  obtain ⟨k, h1, h2, -⟩ := (permanganat.2 a b c d e' f).1 h
  linarith

example := povzetek_permanganat permanganat.1

/-- Množina v bučki iz množine v alikvotu (ista koncentracija c).
trditev: KEM-TEK-SS/analizna-kemija-titracije#povzetek-alikvot
besedilo: »Pri alikvotu rezultat pomnožiš s $f = \dfrac{V_\mathrm{b}}{V_\mathrm{p}}$.« -/
theorem povzetek_alikvot {c Vb Vp nb np : ℝ} (hp : 0 < Vp) (e1 : np = c * Vp) (e2 : nb = c * Vb) : nb = Vb / Vp * np := by rw [e1, e2]; field_simp

example := povzetek_alikvot (c := 1) (Vb := 100) (Vp := 25) (by norm_num) rfl rfl

/-- Pri polovični nevtralizaciji (acetata toliko kot kisline) iz Kₐ = h·a/ha sledi pH = pKₐ.
trditev: KEM-TEK-SS/analizna-kemija-titracije#polovica
besedilo: »Na polovici planote je višina praktično $\mathrm{p}K_\mathrm{a}$.« -/
theorem polovica {K h a ha : ℝ} (hp : 0 < ha) (e : K = h * a / ha) (p : a = ha) : pH h = pH K := by
  rw [e, p, mul_div_assoc, div_self hp.ne', mul_one]

example := polovica (K := 1) (h := 1) (a := 1) (ha := 1) one_pos (by norm_num) rfl

/-! ## Žveplova(VI) kislina po korakih -/

/-- pomozno -/
theorem enacba_h2so4 : Urejena [(1, H2SO4), (2, NaOH)] [(1, Na2SO4), (2, H2O)] ∧ ∀ a b c d : ℤ, Urejena [(a, H2SO4), (b, NaOH)] [(c, Na2SO4), (d, H2O)] ↔
    ∃ k : ℤ, a = 1 * k ∧ b = 2 * k ∧ c = 1 * k ∧ d = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hS := h .S
    have hNa := h .Na
    have hH := h .H
    have hO := h .O
    simp [skupaj, H2SO4, NaOH, Na2SO4, H2O] at hS hNa hH hO
    exact ⟨a, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [skupaj, H2SO4, NaOH, Na2SO4, H2O] <;> ring

/-- Enačba je urejena in v vsaki ureditvi je NaOH dvakrat toliko kot kisline.
trditev: KEM-TEK-SS/analizna-kemija-titracije#k-enacba
besedilo: »Uredi enačbo: $\mathrm{H_2SO_4} + 2\,\mathrm{NaOH} \rightarrow \mathrm{Na_2SO_4} + 2\,\mathrm{H_2O}$. Razmerje $a : t = 1 : 2$.« -/
theorem k_enacba : Urejena [(1, H2SO4), (2, NaOH)] [(1, Na2SO4), (2, H2O)] ∧ ∀ a b c d : ℤ, Urejena [(a, H2SO4), (b, NaOH)] [(c, Na2SO4), (d, H2O)] → b = 2 * a := by
  refine ⟨enacba_h2so4.1, fun a b c d h => ?_⟩
  obtain ⟨k, h1, h2, -⟩ := (enacba_h2so4.2 a b c d).1 h
  linarith

example := k_enacba.2 1 2 1 2 k_enacba.1

/-- trditev: KEM-TEK-SS/analizna-kemija-titracije#k-titrant
besedilo: »Množina titranta: $n_\mathrm{T} = 0{,}1200 \cdot 0{,}01500 = 1{,}800 \cdot 10^{-3}\,\mathrm{mol}$.« -/
theorem k_titrant : (15.00 / 1000 : ℝ) = 0.01500 ∧ (0.1200 * 0.01500 : ℝ) = 1.800 / 10 ^ 3 := by constructor <;> norm_num

/-- trditev: KEM-TEK-SS/analizna-kemija-titracije#k-analit
besedilo: »Množina analita: $n_\mathrm{A} = \dfrac{1}{2} \cdot 1{,}800 \cdot 10^{-3} = 9{,}000 \cdot 10^{-4}\,\mathrm{mol}$.« -/
theorem k_analit {nA : ℝ} (e : Ekv 1 2 nA (0.1200 * (15.00 / 1000))) : nA = 1 / 2 * (1.800 / 10 ^ 3) ∧ nA = 9.000 / 10 ^ 4 := by
  rw [ekv12] at e; rw [e]; constructor <;> norm_num

example := k_analit (ekv12.2 rfl)

/-- pomozno -/
theorem k_p {cA : ℝ} (e : Ekv 1 2 (cA * (10.00 / 1000)) (0.1200 * (15.00 / 1000))) : cA = 0.09000 := by rw [ekv12] at e; linarith

/-- pomozno -/
theorem k_w : Ekv 1 2 (0.09000 * (10.00 / 1000)) (0.1200 * (15.00 / 1000)) := ekv12.2 (by norm_num)

/-- trditev: KEM-TEK-SS/analizna-kemija-titracije#k-koncentracija
besedilo: »Koncentracija: $c_\mathrm{A} = \dfrac{9{,}000 \cdot 10^{-4}\,\mathrm{mol}}{0{,}01000\,\mathrm{L}} = 0{,}09000\,\mathrm{mol/L}$.« -/
theorem k_koncentracija {cA : ℝ} (e : Ekv 1 2 (cA * (10.00 / 1000)) (0.1200 * (15.00 / 1000))) : cA = 9.000 / 10 ^ 4 / 0.01000 ∧ cA = 0.09000 :=
  ⟨by rw [k_p e]; norm_num, k_p e⟩

example := k_koncentracija k_w

/-- Brez faktorja 1/2 (razmerje 1 : 1) bi dobili dvakratnik prave koncentracije.
trditev: KEM-TEK-SS/analizna-kemija-titracije#k-preveri
besedilo: »Preveri: brez faktorja $\dfrac{1}{2}$ bi dobil $0{,}1800\,\mathrm{mol/L}$, kar je dvakrat preveč.« -/
theorem k_preveri {cA c' : ℝ} (e : Ekv 1 2 (cA * (10.00 / 1000)) (0.1200 * (15.00 / 1000))) (e' : Ekv 1 1 (c' * (10.00 / 1000)) (0.1200 * (15.00 / 1000))) :
    c' = 0.1800 ∧ c' = 2 * cA := by
  have h := k_p e
  rw [ekv11] at e'
  constructor <;> linarith

example := k_preveri (c' := 0.1800) k_w (ekv11.2 (by norm_num))

/-! ## Preveri se -/

/-- Točka A (6 mL) da 0,0300 namesto 0,0600; je polovica porabe v točki ekvivalence (12 mL), tam je pH = pKₐ.
trditev: KEM-TEK-SS/analizna-kemija-titracije#q-polovica
besedilo: »Odčital si točko A pri $6\,\mathrm{mL}$, to je polovična nevtralizacija ($\mathrm{pH} = \mathrm{p}K_\mathrm{a}$), ne ekvivalenca.« -/
theorem q_polovica {K h a ha : ℝ} (e : K = h * a / ha) (ea : a = 0.100 * 6.0) (eh : ha = 0.100 * 12.0 - 0.100 * 6.0) : (0.100 * 6.0 / 20.00 : ℝ) = 0.0300 ∧ (0.0300 : ℝ) ≠ 0.0600 ∧
    (6.0 : ℝ) = 12.0 / 2 ∧ pH h = pH K := by
  refine ⟨by norm_num, by norm_num, by norm_num, polovica (by rw [eh]; norm_num) e (by rw [ea, eh]; norm_num)⟩

example := q_polovica (K := 1 * (0.100 * 6.0) / (0.100 * 12.0 - 0.100 * 6.0)) (h := 1) rfl rfl rfl

/-- Zamenjani prostornini dasta 0,167; prav je vzorec v imenovalcu.
trditev: KEM-TEK-SS/analizna-kemija-titracije#q-zamenjava
besedilo: »Prostornini si zamenjal: $c_\mathrm{A} = \dfrac{c_\mathrm{T} V_\mathrm{T}}{V_\mathrm{A}}$, vzorec je v imenovalcu.« -/
theorem q_zamenjava {cA cT VA VT : ℝ} (hA : 0 < VA) (e : Ekv 1 1 (cA * VA) (cT * VT)) : cA = cT * VT / VA ∧ |(0.100 * 20.00 / 12.0 : ℝ) - 0.167| < 0.0005 ∧
    (0.100 * 20.00 / 12.0 : ℝ) ≠ 0.100 * 12.0 / 20.00 := by
  refine ⟨by rw [eq_div_iff hA.ne']; exact ekv11.1 e, ?_, by norm_num⟩
  rw [abs_lt]; constructor <;> norm_num

example := q_zamenjava (cA := 1) (cT := 1) (VA := 1) (VT := 1) one_pos (ekv11.2 rfl)

/-- trditev: KEM-TEK-SS/analizna-kemija-titracije#q-ekvivalenca
besedilo: »$c = \dfrac{0{,}100 \cdot 12{,}0}{20{,}00} = 0{,}0600\,\mathrm{mol/L}$.« -/
theorem q_ekvivalenca {c : ℝ} (e : Ekv 1 1 (c * (20.00 / 1000)) (0.100 * (12.0 / 1000))) : c = 0.100 * 12.0 / 20.00 ∧ c = 0.0600 := by
  rw [ekv11] at e
  constructor <;> norm_num at e ⊢ <;> linarith

example := q_ekvivalenca (c := 0.0600) (ekv11.2 (by norm_num))

/-- Razredčen titrant (c' < c) za isto množino n: porabljeni volumen je večji.
trditev: KEM-TEK-SS/analizna-kemija-titracije#q-razredcen
besedilo: »Razredčeni titrant ima v vsakem mL manj snovi, zato ga porabiš več, ne manj.« -/
theorem q_razredcen {c c' n V V' : ℝ} (hc : 0 < c') (h : c' < c) (hV : 0 < V) (e : c * V = n) (e' : c' * V' = n) : c' * V < c * V ∧ V < V' := by
  have a := mul_lt_mul_of_pos_right h hV
  exact ⟨a, lt_of_mul_lt_mul_left (by rw [e', ← e]; exact a) hc.le⟩

example := q_razredcen (c := 2) (c' := 1) (n := 2) (V := 1) (V' := 2) one_pos (by norm_num) one_pos (by norm_num) (by norm_num)

/-- Za isto množino n se porabi večji volumen V'; z nespremenjeno koncentracijo c izračunani množina titranta in koncentracija analita sta previsoki.
trditev: KEM-TEK-SS/analizna-kemija-titracije#q-previsok
besedilo: »Kapljice vode razredčijo titrant. Za isto množino ga porabiš večji volumen, v računu pa uporabiš staro koncentracijo, zato je $n_\mathrm{T}$ in s tem $c_\mathrm{A}$ previsok.« -/
theorem q_previsok {c c' n V V' VA cA : ℝ} (hc : 0 < c') (h : c' < c) (hV : 0 < V) (e : c * V = n) (e' : c' * V' = n) (hA : 0 < VA) (eA : Ekv 1 1 (cA * VA) n) :
    V < V' ∧ n < c * V' ∧ cA < c * V' / VA := by
  have a := (q_razredcen hc h hV e e').2
  have b : n < c * V' := by rw [← e]; exact mul_lt_mul_of_pos_left a (hc.trans h)
  rw [ekv11] at eA
  exact ⟨a, b, by rw [lt_div_iff₀ hA, eA]; exact b⟩

example := q_previsok (c := 2) (c' := 1) (n := 2) (V := 1) (V' := 2) (VA := 1) (cA := 2) one_pos (by norm_num) one_pos (by norm_num) (by norm_num) one_pos (ekv11.2 (by norm_num))

/-- Korak (1) je pravilen: 10,00 mL = 0,01000 L.
trditev: KEM-TEK-SS/analizna-kemija-titracije#q-titrant
besedilo: »Množina titranta je pravilna: $c \cdot V$ z volumnom v litrih.« -/
theorem q_titrant {n : ℝ} (e : 0.0200 = n / (10.00 / 1000)) : n = 0.0200 * 0.01000 ∧ n = 2.00 / 10 ^ 4 := by
  rw [eq_div_iff (by norm_num)] at e
  constructor <;> linarith

example := q_titrant (n := 0.0200 * (10.00 / 1000)) (by norm_num)

/-- Naboj določi, da en MnO₄⁻ sprejme x = 5 elektronov in en Fe²⁺ odda y = 1; ko je oddanih toliko kot sprejetih, je železa petkrat toliko kot permanganata (v koraku (2) ga je bilo zato premalo).
trditev: KEM-TEK-SS/analizna-kemija-titracije#q-zelezo
besedilo: »En $\mathrm{MnO_4^-}$ sprejme $5$ elektronov, en $\mathrm{Fe^{2+}}$ odda $1$, zato $n(\mathrm{Fe^{2+}}) = 5 \cdot 2{,}00 \cdot 10^{-4} = 1{,}00 \cdot 10^{-3}\,\mathrm{mol}$.« -/
theorem q_zelezo {x y : ℤ} {nFe : ℝ} (h1 : Urejena [(1, MnO4), (8, H), (x, em)] [(1, Mn2), (4, H2O)]) (h2 : Urejena [(1, Fe2)] [(1, Fe3), (y, em)])
    (e : (y : ℝ) * nFe = x * (2.00 / 10 ^ 4)) : x = 5 ∧ y = 1 ∧ nFe = 5 * (2.00 / 10 ^ 4) ∧ nFe = 1.00 / 10 ^ 3 ∧ nFe ≠ 2.00 / 10 ^ 4 := by
  have hx := (elektroni.1 x).1 h1
  have hy := (elektroni.2 y).1 h2
  subst hx hy
  have k : nFe = 1.00 / 10 ^ 3 := by norm_num at e ⊢; linarith
  subst k
  norm_num

example := q_zelezo (x := 5) (y := 1) (nFe := 5 * (2.00 / 10 ^ 4)) ((elektroni.1 5).2 rfl) ((elektroni.2 1).2 rfl) (by norm_num)

end Evklid.Lekcije.KEM_TEK_SS.AnaliznaKemijaTitracije
