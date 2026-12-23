/-
vir: content/lessons/KEM-TEK-OS/racunanje-mas-iz-enacb.md
sha256: 2279101960dfa2eecb965c0ffc8ccc29864656499e9c6f3e35045b2baa310101
Model: formula snovi je preslikava elementov v število atomov, molska masa `M` je vsota zaokroženih relativnih atomskih mas
(H 1, C 12, O 16, Na 23, Mg 24, S 32, Ca 40, Fe 56; s temi dobimo natanko molske mase, ki jih navaja lekcija). Množine so
realna števila v mol, mase v g, molske mase v g/mol. Edina kemijska predpostavka računskih nalog je `Ohranitev`: porabljene in
nastale množine vsebujejo enako atomov vsakega elementa; razmerje koeficientov iz nje sledi. Omejitveni reaktant:
reakcija a A + b B poteče v obsegu ξ, za katerega zadoščata obe zalogi (a ξ ≤ n(A), b ξ ≤ n(B)); največji možni ξ določa produkt.
Ni v Leanu: da reakcije res potečejo in da plini uidejo (izkustvo), zgodba s pečico in palačinkami, risba škatel, simulaciji,
navodila za delo, imena snovi, zakaj je dejanska masa manjša od teoretične (v dokazih je to predpostavka).
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_TEK_OS.RacunanjeMasIzEnacb

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | C | O | Na | Mg | S | Ca | Fe

/-- Formula snovi: koliko atomov vsakega elementa je v enem delcu (molekuli ali formulski enoti). -/
abbrev Snov := El → ℕ

/-- Vsi elementi lekcije. -/
def vsi : List El := [.H, .C, .O, .Na, .Mg, .S, .Ca, .Fe]

/-- Relativne atomske mase, zaokrožene kot v lekciji. -/
def Ar : El → ℕ
  | .H => 1
  | .C => 12
  | .O => 16
  | .Na => 23
  | .Mg => 24
  | .S => 32
  | .Ca => 40
  | .Fe => 56

/-- Molska masa (g/mol): vsota relativnih atomskih mas vseh atomov v formuli. -/
def M (f : Snov) : ℕ := (vsi.map fun e => Ar e * f e).sum

/-- Število atomov elementa `e` na eni strani enačbe s koeficienti. -/
def atomi (s : List (ℕ × Snov)) (e : El) : ℕ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: vsak element ima na obeh straneh enako število atomov. -/
def Urejena (L D : List (ℕ × Snov)) : Prop := ∀ e, atomi L e = atomi D e

/-- Množina (mol) atomov elementa `e` v danih množinah snovi. -/
def molAtomov (s : List (ℝ × Snov)) (e : El) : ℝ := (s.map fun p => p.1 * (p.2 e : ℝ)).sum

/-- Porabljene množine `L` in nastale množine `D` ohranijo atome vsakega elementa. -/
def Ohranitev (L D : List (ℝ × Snov)) : Prop := ∀ e, molAtomov L e = molAtomov D e

/-- Skupna masa (g) danih množin snovi: vsota `n · M`. -/
def masa (s : List (ℝ × Snov)) : ℝ := (s.map fun p => p.1 * (M p.2 : ℝ)).sum

/-- Metan CH₄. -/
def CH4 : Snov | .C => 1 | .H => 4 | _ => 0
/-- Kisik O₂. -/
def O2 : Snov | .O => 2 | _ => 0
/-- Ogljikov dioksid CO₂. -/
def CO2 : Snov | .C => 1 | .O => 2 | _ => 0
/-- Voda H₂O. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Vodik H₂. -/
def H2 : Snov | .H => 2 | _ => 0
/-- Soda bikarbona NaHCO₃. -/
def NaHCO3 : Snov | .Na => 1 | .H => 1 | .C => 1 | .O => 3 | _ => 0
/-- Natrijev karbonat Na₂CO₃. -/
def Na2CO3 : Snov | .Na => 2 | .C => 1 | .O => 3 | _ => 0
/-- Železo Fe. -/
def Fe : Snov | .Fe => 1 | _ => 0
/-- Žveplo S. -/
def S : Snov | .S => 1 | _ => 0
/-- Železov sulfid FeS. -/
def FeS : Snov | .Fe => 1 | .S => 1 | _ => 0
/-- Magnezij Mg. -/
def Mg : Snov | .Mg => 1 | _ => 0
/-- Magnezijev oksid MgO. -/
def MgO : Snov | .Mg => 1 | .O => 1 | _ => 0
/-- Apnenec CaCO₃. -/
def CaCO3 : Snov | .Ca => 1 | .C => 1 | .O => 3 | _ => 0
/-- Žgano apno CaO. -/
def CaO : Snov | .Ca => 1 | .O => 1 | _ => 0

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mCH4 : M CH4 = 16 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mO2 : M O2 = 32 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mCO2 : M CO2 = 44 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mH2O : M H2O = 18 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mNaHCO3 : M NaHCO3 = 84 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mNa2CO3 : M Na2CO3 = 106 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mFe : M Fe = 56 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mS : M S = 32 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mFeS : M FeS = 88 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mMg : M Mg = 24 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mMgO : M MgO = 40 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mCaCO3 : M CaCO3 = 100 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mCaO : M CaO = 56 := rfl

/-- Ohranitev atomov (C, H, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_metan (a b c d : ℝ) :
    Ohranitev [(a, CH4), (b, O2)] [(c, CO2), (d, H2O)] ↔ a = c ∧ 4 * a = 2 * d ∧ 2 * b = 2 * c + d := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [molAtomov, CH4, O2, CO2, H2O] at hC hH hO
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3⟩ e
    cases e <;> simp [molAtomov, CH4, O2, CO2, H2O] <;> linarith

/-- Ohranitev atomov (Na, H, C, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_soda (a b c d : ℝ) :
    Ohranitev [(a, NaHCO3)] [(b, Na2CO3), (c, H2O), (d, CO2)] ↔ a = 2 * b ∧ a = 2 * c ∧ a = b + d ∧ 3 * a = 3 * b + c + 2 * d := by
  constructor
  · intro h
    have hNa := h .Na
    have hH := h .H
    have hC := h .C
    have hO := h .O
    simp [molAtomov, NaHCO3, Na2CO3, H2O, CO2] at hNa hH hC hO
    refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3, h4⟩ e
    cases e <;> simp [molAtomov, NaHCO3, Na2CO3, H2O, CO2] <;> linarith

/-- Ohranitev atomov (Fe, S) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_zelezo (a b c : ℝ) :
    Ohranitev [(a, Fe), (b, S)] [(c, FeS)] ↔ a = c ∧ b = c := by
  constructor
  · intro h
    have hFe := h .Fe
    have hS := h .S
    simp [molAtomov, Fe, S, FeS] at hFe hS
    refine ⟨?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2⟩ e
    cases e <;> simp [molAtomov, Fe, S, FeS] <;> linarith

/-- Ohranitev atomov (H, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_voda (a b c : ℝ) :
    Ohranitev [(a, H2), (b, O2)] [(c, H2O)] ↔ 2 * a = 2 * c ∧ 2 * b = c := by
  constructor
  · intro h
    have hH := h .H
    have hO := h .O
    simp [molAtomov, H2, O2, H2O] at hH hO
    refine ⟨?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2⟩ e
    cases e <;> simp [molAtomov, H2, O2, H2O] <;> linarith

/-- Ohranitev atomov (Mg, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_magnezij (a b c : ℝ) :
    Ohranitev [(a, Mg), (b, O2)] [(c, MgO)] ↔ a = c ∧ 2 * b = c := by
  constructor
  · intro h
    have hMg := h .Mg
    have hO := h .O
    simp [molAtomov, Mg, O2, MgO] at hMg hO
    refine ⟨?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2⟩ e
    cases e <;> simp [molAtomov, Mg, O2, MgO] <;> linarith

/-- Ohranitev atomov (Ca, C, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_apnenec (a b c : ℝ) :
    Ohranitev [(a, CaCO3)] [(b, CaO), (c, CO2)] ↔ a = b ∧ a = c ∧ 3 * a = b + 2 * c := by
  constructor
  · intro h
    have hCa := h .Ca
    have hC := h .C
    have hO := h .O
    simp [molAtomov, CaCO3, CaO, CO2] at hCa hC hO
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3⟩ e
    cases e <;> simp [molAtomov, CaCO3, CaO, CO2] <;> linarith

/-- Zakon o ohranitvi mase sledi iz ohranitve atomov: skupna masa porabljenih reaktantov je enaka skupni masi produktov.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#ohranitev-mase
besedilo: »Skupna masa reaktantov, ki zreagirajo, je enaka skupni masi produktov« -/
theorem ohranitev_mase (L D : List (ℝ × Snov)) (h : Ohranitev L D) : masa L = masa D := by
  have k : ∀ s : List (ℝ × Snov), masa s = (vsi.map fun e => (Ar e : ℝ) * molAtomov s e).sum := by
    intro s
    induction s with
    | nil => simp [masa, molAtomov, vsi]
    | cons p s ih =>
      have h1 : masa (p :: s) = p.1 * (M p.2 : ℝ) + masa s := by simp [masa]
      have h2 : ∀ e, molAtomov (p :: s) e = p.1 * (p.2 e : ℝ) + molAtomov s e := by
        intro e; simp [molAtomov]
      rw [h1, ih]
      simp only [h2, M, vsi, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
      push_cast
      ring
  rw [k, k]
  exact congrArg _ (List.map_congr_left fun e _ => by rw [h e])

example := ohranitev_mase [(1, CH4), (2, O2)] [(1, CO2), (2, H2O)] ((oh_metan _ _ _ _).2 (by norm_num))

/-- Enačba razpada sode bikarbone je urejena.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#soda-urejena
besedilo: »$\mathrm{2\,NaHCO_3 \rightarrow Na_2CO_3 + H_2O + CO_2}$« -/
theorem soda_urejena : Urejena [(2, NaHCO3)] [(1, Na2CO3), (1, H2O), (1, CO2)] := by
  intro e; cases e <;> rfl

/-- Množina iz mase: `m = n · M` natanko tedaj, ko je `n = m / M`.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#mnozina-iz-mase
besedilo: »$$n_A = \frac{m_A}{M_A}$$« -/
theorem mnozina_iz_mase (n m M : ℝ) (hM : 0 < M) : m = n * M ↔ n = m / M := by
  rw [eq_div_iff hM.ne', eq_comm]

example := mnozina_iz_mase 2 32 16 (by norm_num)

/-- Razmerje koeficientov: pri poljubni reakciji, ki poteče v obsegu ξ, se porabi `n_A = a ξ` in nastane `n_B = b ξ`, zato je
`n_B = n_A · b / a`. Pri reakciji `a A → b B` (en reaktant, en produkt) isto sledi že iz urejene enačbe in ohranitve atomov.
(A vsebuje vsaj en atom, koeficient `a` ni 0.)
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#razmerje-koeficientov
besedilo: »$$n_B = n_A \cdot \frac{b}{a}$$« -/
theorem razmerje_koeficientov (a b : ℕ) (nA nB : ℝ) (ha : a ≠ 0)
    (h : (∃ ξ : ℝ, nA = a * ξ ∧ nB = b * ξ) ∨
      ∃ A B : Snov, (∃ e, A e ≠ 0) ∧ Urejena [(a, A)] [(b, B)] ∧ Ohranitev [(nA, A)] [(nB, B)]) : nB = nA * (b / a) := by
  rcases h with ⟨ξ, rfl, rfl⟩ | ⟨A, B, hA, hu, ho⟩
  · have ha' : (a : ℝ) ≠ 0 := by exact_mod_cast ha
    field_simp
  obtain ⟨e, he⟩ := hA
  have h1 : (a : ℝ) * A e = b * B e := by exact_mod_cast (by simpa [atomi] using hu e : a * A e = b * B e)
  have h2 : nA * A e = nB * B e := by simpa [molAtomov] using ho e
  have ha' : (a : ℝ) ≠ 0 := by exact_mod_cast ha
  have he' : (A e : ℝ) ≠ 0 := by exact_mod_cast he
  rw [← mul_div_assoc, eq_div_iff ha']
  apply mul_right_cancel₀ he'
  linear_combination nB * h1 - (b : ℝ) * h2

/-- Snov za primer izpolnljivosti: ozon O₃ iz kisika O₂ (3 O₂ → 2 O₃). -/
def O3 : Snov | .O => 3 | _ => 0

example := razmerje_koeficientov 2 3 4 6 (by norm_num) (.inl ⟨2, by norm_num, by norm_num⟩)
example := razmerje_koeficientov 3 2 6 4 (by norm_num) (.inr ⟨O2, O3, ⟨.O, by decide⟩, by intro e; cases e <;> rfl,
  by intro e; cases e <;> norm_num [molAtomov, O2, O3]⟩)

/-- Masa iz množine: iz `n_B = m_B / M_B` sledi `m_B = n_B · M_B` (in obratno).
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#masa-iz-mnozine
besedilo: »$$m_B = n_B \cdot M_B$$« -/
theorem masa_iz_mnozine (nB mB MB : ℝ) (hM : 0 < MB) : nB = mB / MB ↔ mB = nB * MB :=
  (mnozina_iz_mase nB mB MB hM).symm

example := masa_iz_mnozine 2 88 44 (by norm_num)

/-- Premisli: iz 16 g metana (1 mol) nastane 1 mol CO₂, to je 44 g (in ne 16 g).
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#metan-16
besedilo: »$16\,\mathrm{g}$ metana je $1\,\mathrm{mol}$, nastane $1\,\mathrm{mol}$ $\mathrm{CO_2}$, to je $44\,\mathrm{g}$« -/
theorem metan_16 (a b c d : ℝ) (h : Ohranitev [(a, CH4), (b, O2)] [(c, CO2), (d, H2O)]) (hm : a * M CH4 = 16) :
    a = 1 ∧ c = 1 ∧ c * M CO2 = 44 := by
  obtain ⟨h1, h2, h3⟩ := (oh_metan a b c d).1 h
  norm_num [mCH4, mCO2] at hm ⊢
  and_intros <;> linarith

example := metan_16 1 2 1 2 ((oh_metan _ _ _ _).2 (by norm_num)) (by norm_num [mCH4])

/-- Omejitveni reaktant: če je `n_A / a < n_B / b`, je največji obseg reakcije `n_A / a`; A se porabi v celoti,
B je v prebitku (nekaj ga ostane).
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#omejitveni-reaktant
besedilo: »Omejitveni reaktant ima najmanjše razmerje $\dfrac{n}{\text{koeficient}}$; produkt računaš iz njega. Drugi je v prebitku; ostanek je začetna množina minus porabljena.« -/
theorem omejitveni (a b nA nB : ℝ) (ha : 0 < a) (hb : 0 < b) (h : nA / a < nB / b) :
    IsGreatest {ξ : ℝ | a * ξ ≤ nA ∧ b * ξ ≤ nB} (nA / a) ∧ nA - a * (nA / a) = 0 ∧ 0 < nB - b * (nA / a) := by
  have h1 : a * (nA / a) = nA := by field_simp
  have h2 : b * (nA / a) < nB := by
    have := mul_lt_mul_of_pos_left h hb
    rwa [show b * (nB / b) = nB by field_simp] at this
  refine ⟨⟨⟨h1.le, h2.le⟩, fun ξ hξ => ?_⟩, by linarith, by linarith⟩
  rw [le_div_iff₀ ha]; linarith [hξ.1]

example := omejitveni 1 1 2 3 (by norm_num) (by norm_num) (by norm_num)

/-- Izkoristek kot delež v odstotkih: `m_dej` je `η %` od `m_teor` natanko tedaj, ko je `η = m_dej / m_teor · 100`.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#izkoristek
besedilo: »$$\eta = \frac{m_{\mathrm{dej}}}{m_{\mathrm{teor}}} \cdot 100\,\%$$« -/
theorem izkoristek (dej teor η : ℝ) (ht : 0 < teor) : dej = η / 100 * teor ↔ η = dej / teor * 100 := by
  constructor <;> intro h
  · rw [h]; field_simp
  · rw [h]; field_simp

example := izkoristek 9.9 11 90 (by norm_num)

/-- Manjši količnik `n / koeficient` določa omejitveni reaktant (največji obseg reakcije je manjši od obeh količnikov);
izkoristek je `η = m_dej / m_teor · 100 %`.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#primerjava
besedilo: »Primerjaj $\dfrac{n}{\text{koeficient}}$; manjši je omejitveni reaktant. $\eta = \dfrac{m_{\mathrm{dej}}}{m_{\mathrm{teor}}} \cdot 100\,\%$« -/
theorem primerjava (a b nA nB dej teor η : ℝ) (ha : 0 < a) (hb : 0 < b) (ht : 0 < teor) :
    IsGreatest {ξ : ℝ | a * ξ ≤ nA ∧ b * ξ ≤ nB} (min (nA / a) (nB / b)) ∧
      (dej = η / 100 * teor ↔ η = dej / teor * 100) := by
  refine ⟨⟨⟨?_, ?_⟩, fun ξ hξ => le_min ?_ ?_⟩, izkoristek dej teor η ht⟩
  · have := mul_le_mul_of_nonneg_left (min_le_left (nA / a) (nB / b)) ha.le
    rwa [show a * (nA / a) = nA by field_simp] at this
  · have := mul_le_mul_of_nonneg_left (min_le_right (nA / a) (nB / b)) hb.le
    rwa [show b * (nB / b) = nB by field_simp] at this
  · rw [le_div_iff₀ ha]; linarith [hξ.1]
  · rw [le_div_iff₀ hb]; linarith [hξ.2]

example := primerjava 1 1 0.125 0.1875 9.9 11 90 (by norm_num) (by norm_num) (by norm_num)

/-- Pri 2 mol železa in 3 mol žvepla (razmerje 1 : 1) se porabi vse železo, žvepla ostane 1 mol.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#zelezo-dva-tri
besedilo: »Če imaš $2\,\mathrm{mol}$ železa in $3\,\mathrm{mol}$ žvepla, se porabi vse železo, žvepla pa ostane $1\,\mathrm{mol}$« -/
theorem zelezo_dva_tri : IsGreatest {ξ : ℝ | 1 * ξ ≤ 2 ∧ 1 * ξ ≤ 3} 2 ∧ (2 : ℝ) - 1 * 2 = 0 ∧ (3 : ℝ) - 1 * 2 = 1 := by
  have h := (omejitveni 1 1 2 3 (by norm_num) (by norm_num) (by norm_num)).1
  norm_num at h ⊢
  exact h

/-- Ker je dejanska masa kvečjemu teoretična, izkoristek ni večji od 100 %; obrnjen ulomek pa pri dejanski masi, manjši od
teoretične, da več kot 100 %.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#obrnjen-izkoristek
besedilo: »**Obrnjen izkoristek.** $\dfrac{m_{\mathrm{teor}}}{m_{\mathrm{dej}}}$ da več kot $100\,\%$, kar ni mogoče. V števcu je vedno dejanska masa.« -/
theorem obrnjen_izkoristek (dej teor : ℝ) (hd : 0 < dej) (h : dej < teor) :
    100 < teor / dej * 100 ∧ dej / teor * 100 < 100 := by
  have ht : 0 < teor := hd.trans h
  have h1 : 1 < teor / dej := (one_lt_div hd).2 h
  have h2 : dej / teor < 1 := (div_lt_one ht).2 h
  constructor <;> linarith

example := obrnjen_izkoristek 9.9 11 (by norm_num) (by norm_num)

/-- Povzetek: `η = m_dej / m_teor · 100 %`, in ker je dejanska masa kvečjemu teoretična, je `η ≤ 100 %`.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#izkoristek-meja
besedilo: »Izkoristek $\eta = \dfrac{m_{\mathrm{dej}}}{m_{\mathrm{teor}}} \cdot 100\,\%$, nikoli nad $100\,\%$.« -/
theorem izkoristek_meja (dej teor η : ℝ) (ht : 0 < teor) (h : dej ≤ teor) (hη : dej = η / 100 * teor) :
    η = dej / teor * 100 ∧ η ≤ 100 := by
  have h1 := (izkoristek dej teor η ht).1 hη
  have h2 : dej / teor ≤ 1 := (div_le_one ht).2 h
  exact ⟨h1, by linarith⟩

example := izkoristek_meja 9.9 11 90 (by norm_num) (by norm_num) (by norm_num)

/-- Pot računa v obe smeri: `n = m / M` in `m = n · M` opisujeta isto zvezo; masa CO₂ iz mase metana (razmerje 1 : 1).
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#pot-formula
besedilo: »$n = \dfrac{m}{M}$, razmerje koeficientov, $m = n \cdot M$« -/
theorem pot_formula (a b c d m : ℝ) (h : Ohranitev [(a, CH4), (b, O2)] [(c, CO2), (d, H2O)]) (hm : m = a * M CH4) :
    a = m / M CH4 ∧ c = a ∧ c * M CO2 = m / M CH4 * M CO2 := by
  obtain ⟨h1, h2, h3⟩ := (oh_metan a b c d).1 h
  have h4 : a = m / M CH4 := (mnozina_iz_mase a m (M CH4) (by norm_num [mCH4])).1 hm
  exact ⟨h4, h1.symm, by rw [← h4, h1]⟩

example := pot_formula 2 4 2 4 32 ((oh_metan _ _ _ _).2 (by norm_num)) (by norm_num [mCH4])

/-- Primer 1, korak 1: 32 g metana je 2 mol.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#primer1-mnozina
besedilo: »Masa v množino, ker koeficienti štejejo mole: $n(\mathrm{CH_4}) = \dfrac{32\,\mathrm{g}}{16\,\mathrm{g/mol}} = 2\,\mathrm{mol}$.« -/
theorem primer1_mnozina (a : ℝ) (hm : a * M CH4 = 32) : a = 32 / M CH4 ∧ a = 2 := by
  norm_num [mCH4] at hm ⊢; and_intros <;> linarith

example := primer1_mnozina 2 (by norm_num [mCH4])

/-- Primer 1, korak 2: iz 2 mol metana nastane 2 mol CO₂.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#primer1-razmerje
besedilo: »Razmerje $1 : 1$, zato $n(\mathrm{CO_2}) = 2\,\mathrm{mol}$.« -/
theorem primer1_razmerje (a b c d : ℝ) (h : Ohranitev [(a, CH4), (b, O2)] [(c, CO2), (d, H2O)]) (ha : a = 2) :
    c / a = 1 / 1 ∧ c = 2 := by
  obtain ⟨h1, h2, h3⟩ := (oh_metan a b c d).1 h
  rw [← h1, ha]; norm_num

example := primer1_razmerje 2 4 2 4 ((oh_metan _ _ _ _).2 (by norm_num)) rfl

/-- Primer 1, korak 3 in odgovor: iz 32 g metana nastane 2 · 44 = 88 g CO₂.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#primer1-masa
besedilo: »Množina v maso: $m(\mathrm{CO_2}) = 2\,\mathrm{mol} \cdot 44\,\mathrm{g/mol} = 88\,\mathrm{g}$.« -/
theorem primer1_masa (a b c d : ℝ) (h : Ohranitev [(a, CH4), (b, O2)] [(c, CO2), (d, H2O)]) (hm : a * M CH4 = 32) :
    c * M CO2 = 2 * 44 ∧ c * M CO2 = 88 := by
  obtain ⟨h1, h2, h3⟩ := (oh_metan a b c d).1 h
  norm_num [mCH4, mCO2] at hm ⊢; and_intros <;> linarith

example := primer1_masa 2 4 2 4 ((oh_metan _ _ _ _).2 (by norm_num)) (by norm_num [mCH4])

/-- Primer 1, korak 4: porabi se 4 mol kisika (128 g), nastane 4 mol vode (72 g); vsoti mas sta obakrat 160 g.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#primer1-preverba
besedilo: »Preverba z ohranitvijo mase: porabi se $4\,\mathrm{mol}$ kisika, to je $128\,\mathrm{g}$, nastane $4\,\mathrm{mol}$ vode, to je $72\,\mathrm{g}$. Levo $32 + 128 = 160$, desno $88 + 72 = 160$.« -/
theorem primer1_preverba (a b c d : ℝ) (h : Ohranitev [(a, CH4), (b, O2)] [(c, CO2), (d, H2O)]) (hm : a * M CH4 = 32) :
    b = 4 ∧ b * M O2 = 128 ∧ d = 4 ∧ d * M H2O = 72 ∧ a * M CH4 + b * M O2 = 32 + 128 ∧ (32 : ℝ) + 128 = 160 ∧
      c * M CO2 + d * M H2O = 88 + 72 ∧ (88 : ℝ) + 72 = 160 := by
  obtain ⟨h1, h2, h3⟩ := (oh_metan a b c d).1 h
  norm_num [mCH4, mCO2, mO2, mH2O] at hm ⊢
  and_intros <;> linarith

example := primer1_preverba 2 4 2 4 ((oh_metan _ _ _ _).2 (by norm_num)) (by norm_num [mCH4])

/-- Primer 2, obrazec: pri razpadu sode bikarbone je `n(NaHCO₃) = 2 · n(CO₂)`.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#primer2-obrazec
besedilo: »Pot nazaj: od produkta k reaktantu, $n(\mathrm{NaHCO_3}) = 2 \cdot n(\mathrm{CO_2})$« -/
theorem primer2_obrazec (a b c d : ℝ) (h : Ohranitev [(a, NaHCO3)] [(b, Na2CO3), (c, H2O), (d, CO2)]) : a = 2 * d := by
  obtain ⟨h1, h2, h3, h4⟩ := (oh_soda a b c d).1 h
  linarith

example := primer2_obrazec 2 1 1 1 ((oh_soda _ _ _ _).2 (by norm_num))

/-- Primer 2, korak 1: 2,2 g CO₂ je 0,05 mol.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#primer2-co2
besedilo: »$n(\mathrm{CO_2}) = \dfrac{2{,}2\,\mathrm{g}}{44\,\mathrm{g/mol}} = 0{,}05\,\mathrm{mol}$.« -/
theorem primer2_co2 (d : ℝ) (hm : d * M CO2 = 2.2) : d = 2.2 / M CO2 ∧ d = 0.05 := by
  norm_num [mCO2] at hm ⊢; and_intros <;> linarith

example := primer2_co2 0.05 (by norm_num [mCO2])

/-- Primer 2, korak 2: razpasti mora 2 · 0,05 = 0,1 mol sode bikarbone.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#primer2-soda
besedilo: »Za vsak mol $\mathrm{CO_2}$ razpadeta dva mola sode: $n(\mathrm{NaHCO_3}) = 2 \cdot 0{,}05 = 0{,}1\,\mathrm{mol}$.« -/
theorem primer2_soda (a b c d : ℝ) (h : Ohranitev [(a, NaHCO3)] [(b, Na2CO3), (c, H2O), (d, CO2)])
    (hm : d * M CO2 = 2.2) : a / d = 2 / 1 ∧ a = 2 * 0.05 ∧ a = 0.1 := by
  have h1 := primer2_obrazec a b c d h
  have h2 := (primer2_co2 d hm).2
  rw [h1, h2]; norm_num

example := primer2_soda 0.1 0.05 0.05 0.05 ((oh_soda _ _ _ _).2 (by norm_num)) (by norm_num [mCO2])

/-- Primer 2, korak 3 in odgovor: 0,1 · 84 = 8,4 g sode bikarbone.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#primer2-masa
besedilo: »$m(\mathrm{NaHCO_3}) = 0{,}1\,\mathrm{mol} \cdot 84\,\mathrm{g/mol} = 8{,}4\,\mathrm{g}$.« -/
theorem primer2_masa (a b c d : ℝ) (h : Ohranitev [(a, NaHCO3)] [(b, Na2CO3), (c, H2O), (d, CO2)])
    (hm : d * M CO2 = 2.2) : a * M NaHCO3 = 0.1 * 84 ∧ a * M NaHCO3 = 8.4 := by
  rw [(primer2_soda a b c d h hm).2.2]; norm_num [mNaHCO3]

example := primer2_masa 0.1 0.05 0.05 0.05 ((oh_soda _ _ _ _).2 (by norm_num)) (by norm_num [mCO2])

/-- Primer 3, korak 1: množini 7,0 g železa in 6,0 g žvepla.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#primer3-mnozini
besedilo: »$n(\mathrm{Fe}) = \dfrac{7{,}0}{56} = 0{,}125\,\mathrm{mol}$ in $n(\mathrm{S}) = \dfrac{6{,}0}{32} = 0{,}1875\,\mathrm{mol}$.« -/
theorem primer3_mnozini (nFe nS : ℝ) (h1 : nFe * M Fe = 7.0) (h2 : nS * M S = 6.0) :
    nFe = 7.0 / 56 ∧ nFe = 0.125 ∧ nS = 6.0 / 32 ∧ nS = 0.1875 := by
  norm_num [mFe, mS] at h1 h2 ⊢; and_intros <;> linarith

example := primer3_mnozini 0.125 0.1875 (by norm_num [mFe]) (by norm_num [mS])

/-- Primer 3, korak 2: železa je po množini manj (čeprav ga je po masi več), zato je omejitveno: največji obseg reakcije je
množina železa.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#primer3-omejitveni
besedilo: »Koeficienta sta $1$ in $1$, zato primerjamo kar množini. Železa je manj: železo je omejitveni reaktant, žveplo je v prebitku. Pozor: po masi je železa več, a to ne odloča.« -/
theorem primer3_omejitveni (nFe nS : ℝ) (h1 : nFe * M Fe = 7.0) (h2 : nS * M S = 6.0) :
    nFe < nS ∧ nS * M S < nFe * M Fe ∧ IsGreatest {ξ : ℝ | 1 * ξ ≤ nFe ∧ 1 * ξ ≤ nS} nFe ∧ 0 < nS - nFe := by
  obtain ⟨-, h3, -, h4⟩ := primer3_mnozini nFe nS h1 h2
  have h5 : nFe < nS := by rw [h3, h4]; norm_num
  have h6 := omejitveni 1 1 nFe nS one_pos one_pos (by simpa using h5)
  refine ⟨h5, by rw [h1, h2]; norm_num, by simpa using h6.1, by linarith⟩

example := primer3_omejitveni 0.125 0.1875 (by norm_num [mFe]) (by norm_num [mS])

/-- Primer 3, korak 3: žvepla se porabi 0,125 mol, ostane 0,0625 mol, to je 2,0 g (`p` je porabljeno žveplo).
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#primer3-ostanek
besedilo: »Žvepla se porabi $0{,}125\,\mathrm{mol}$, ostane $0{,}1875 - 0{,}125 = 0{,}0625\,\mathrm{mol}$, to je $0{,}0625 \cdot 32 = 2{,}0\,\mathrm{g}$.« -/
theorem primer3_ostanek (nFe nS p c : ℝ) (h1 : nFe * M Fe = 7.0) (h2 : nS * M S = 6.0)
    (h : Ohranitev [(nFe, Fe), (p, S)] [(c, FeS)]) :
    p = 0.125 ∧ nS - p = 0.1875 - 0.125 ∧ nS - p = 0.0625 ∧ (nS - p) * M S = 0.0625 * 32 ∧ (nS - p) * M S = 2.0 := by
  obtain ⟨-, h3, -, h4⟩ := primer3_mnozini nFe nS h1 h2
  obtain ⟨h5, h6⟩ := (oh_zelezo nFe p c).1 h
  have h7 : p = 0.125 := by rw [h6, ← h5, h3]
  rw [h7, h4]; norm_num [mS]

example := primer3_ostanek 0.125 0.1875 0.125 0.125 (by norm_num [mFe]) (by norm_num [mS])
  ((oh_zelezo _ _ _).2 (by norm_num))

/-- Primer 3, korak 4: teoretična masa FeS je 0,125 · 88 = 11,0 g; preverba mas 7,0 + 6,0 = 11,0 + 2,0.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#primer3-teoreticna
besedilo: »$n(\mathrm{FeS}) = n(\mathrm{Fe}) = 0{,}125\,\mathrm{mol}$, zato $m_{\mathrm{teor}} = 0{,}125 \cdot 88 = 11{,}0\,\mathrm{g}$. Preverba: $7{,}0 + 6{,}0 = 11{,}0 + 2{,}0$.« -/
theorem primer3_teoreticna (nFe nS p c : ℝ) (h1 : nFe * M Fe = 7.0) (h2 : nS * M S = 6.0)
    (h : Ohranitev [(nFe, Fe), (p, S)] [(c, FeS)]) :
    c = nFe ∧ c = 0.125 ∧ c * M FeS = 0.125 * 88 ∧ c * M FeS = 11.0 ∧
      nFe * M Fe + nS * M S = c * M FeS + (nS - p) * M S ∧ (7.0 : ℝ) + 6.0 = 11.0 + 2.0 := by
  obtain ⟨-, h3, -, h4⟩ := primer3_mnozini nFe nS h1 h2
  obtain ⟨h5, h6⟩ := (oh_zelezo nFe p c).1 h
  have h7 := (primer3_ostanek nFe nS p c h1 h2 h).2.2.2.2
  have h8 : c = 0.125 := by rw [← h5, h3]
  rw [h7, h1, h2, h8]
  exact ⟨h3.symm, rfl, by norm_num [mFeS], by norm_num [mFeS], by norm_num [mFeS], by norm_num⟩

example := primer3_teoreticna 0.125 0.1875 0.125 0.125 (by norm_num [mFe]) (by norm_num [mS])
  ((oh_zelezo _ _ _).2 (by norm_num))

/-- Primer 3, korak 5: iz teoretične mase 11,0 g in dejanske 9,9 g je izkoristek 90 %.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#primer3-izkoristek
besedilo: »Izkoristek: $\eta = \dfrac{9{,}9\,\mathrm{g}}{11{,}0\,\mathrm{g}} \cdot 100\,\% = 90\,\%$.« -/
theorem primer3_izkoristek (nFe nS p c η : ℝ) (h1 : nFe * M Fe = 7.0) (h2 : nS * M S = 6.0)
    (h : Ohranitev [(nFe, Fe), (p, S)] [(c, FeS)]) (hη : 9.9 = η / 100 * (c * M FeS)) :
    η = 9.9 / 11.0 * 100 ∧ η = 90 := by
  rw [(primer3_teoreticna nFe nS p c h1 h2 h).2.2.2.1] at hη
  constructor <;> linarith

example := primer3_izkoristek 0.125 0.1875 0.125 0.125 90 (by norm_num [mFe]) (by norm_num [mS])
  ((oh_zelezo _ _ _).2 (by norm_num)) (by norm_num [mFeS])

/-- Primer 4, obrazec: `n(Na₂CO₃) = ½ · n(NaHCO₃)` in `m = n · M`.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#primer4-obrazec
besedilo: »$n(\mathrm{Na_2CO_3}) = \dfrac{1}{2} \cdot n(\mathrm{NaHCO_3})$, $m = n \cdot M$« -/
theorem primer4_obrazec (a b c d m : ℝ) (h : Ohranitev [(a, NaHCO3)] [(b, Na2CO3), (c, H2O), (d, CO2)])
    (hb : b = m / M Na2CO3) : b = 1 / 2 * a ∧ m = b * M Na2CO3 := by
  obtain ⟨h1, h2, h3, h4⟩ := (oh_soda a b c d).1 h
  exact ⟨by linarith, (masa_iz_mnozine b m _ (by norm_num [mNa2CO3])).1 hb⟩

example := primer4_obrazec 1 0.5 0.5 0.5 53 ((oh_soda _ _ _ _).2 (by norm_num)) (by norm_num [mNa2CO3])

/-- Primer 4, korak 1: 84 g sode bikarbone je 1 mol.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#primer4-mnozina
besedilo: »$n(\mathrm{NaHCO_3}) = \dfrac{84\,\mathrm{g}}{84\,\mathrm{g/mol}} = 1\,\mathrm{mol}$.« -/
theorem primer4_mnozina (a : ℝ) (hm : a * M NaHCO3 = 84) : a = 84 / M NaHCO3 ∧ a = 1 := by
  norm_num [mNaHCO3] at hm ⊢; linarith

example := primer4_mnozina 1 (by norm_num [mNaHCO3])

/-- Primer 4, korak 2: nastane 0,5 mol natrijevega karbonata (sode).
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#primer4-karbonat
besedilo: »Iz dveh molov sode bikarbone nastane en mol sode, zato $n(\mathrm{Na_2CO_3}) = 0{,}5\,\mathrm{mol}$.« -/
theorem primer4_karbonat (a b c d : ℝ) (h : Ohranitev [(a, NaHCO3)] [(b, Na2CO3), (c, H2O), (d, CO2)])
    (hm : a * M NaHCO3 = 84) : a = 2 * b ∧ b = 0.5 := by
  obtain ⟨h1, h2, h3, h4⟩ := (oh_soda a b c d).1 h
  have h5 := (primer4_mnozina a hm).2
  exact ⟨h1, by linarith⟩

example := primer4_karbonat 1 0.5 0.5 0.5 ((oh_soda _ _ _ _).2 (by norm_num)) (by norm_num [mNaHCO3])

/-- Primer 4, odgovor: ostane 53 g, plini odnesejo 31 g = 9 g vode (0,5 mol) + 22 g CO₂ (0,5 mol).
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#primer4-odgovor
besedilo: »$m(\mathrm{Na_2CO_3}) = 0{,}5 \cdot 106 = 53\,\mathrm{g}$. Plini odnesejo $84 - 53 = 31\,\mathrm{g}$: to je $0{,}5\,\mathrm{mol}$ vode ($9\,\mathrm{g}$) in $0{,}5\,\mathrm{mol}$ $\mathrm{CO_2}$ ($22\,\mathrm{g}$).« -/
theorem primer4_odgovor (a b c d : ℝ) (h : Ohranitev [(a, NaHCO3)] [(b, Na2CO3), (c, H2O), (d, CO2)])
    (hm : a * M NaHCO3 = 84) :
    b * M Na2CO3 = 0.5 * 106 ∧ b * M Na2CO3 = 53 ∧ a * M NaHCO3 - b * M Na2CO3 = 84 - 53 ∧ (84 : ℝ) - 53 = 31 ∧
      c = 0.5 ∧ c * M H2O = 9 ∧ d = 0.5 ∧ d * M CO2 = 22 ∧ c * M H2O + d * M CO2 = 31 := by
  obtain ⟨h1, h2, h3, h4⟩ := (oh_soda a b c d).1 h
  have h5 := (primer4_mnozina a hm).2
  have hb : b = 0.5 := by linarith
  have hc : c = 0.5 := by linarith
  have hd : d = 0.5 := by linarith
  rw [hm, hb, hc, hd]; norm_num [mNa2CO3, mH2O, mCO2]

example := primer4_odgovor 1 0.5 0.5 0.5 ((oh_soda _ _ _ _).2 (by norm_num)) (by norm_num [mNaHCO3])

/-- Premisli o ohranitvi mase: ostanek z vodo in CO₂ skupaj da spet 84 g.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#ostanek-in-plini
besedilo: »Če ju prišteješ ostanku, dobiš spet $84\,\mathrm{g}$« -/
theorem ostanek_in_plini (a b c d : ℝ) (h : Ohranitev [(a, NaHCO3)] [(b, Na2CO3), (c, H2O), (d, CO2)])
    (hm : a * M NaHCO3 = 84) : b * M Na2CO3 + c * M H2O + d * M CO2 = 84 := by
  have h1 := ohranitev_mase _ _ h
  simp only [masa, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at h1
  linarith

example := ostanek_in_plini 1 0.5 0.5 0.5 ((oh_soda _ _ _ _).2 (by norm_num)) (by norm_num [mNaHCO3])

/-- Napaka »koeficienti kot razmerje mas«: iz 2 g sode bikarbone nastane 11/21 g CO₂ (okoli pol grama) in ne 1 g.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#napaka-razmerje-mas
besedilo: »**Koeficienti kot razmerje mas.** »Iz $\mathrm{2\,NaHCO_3 \rightarrow \ldots + CO_2}$ sledi, da $2\,\mathrm{g}$ sode dasta $1\,\mathrm{g}$ $\mathrm{CO_2}$.« Koeficienti štejejo mole. Popravek: najprej $n = \dfrac{m}{M}$, šele nato razmerje.« -/
theorem napaka_razmerje_mas (a b c d : ℝ) (h : Ohranitev [(a, NaHCO3)] [(b, Na2CO3), (c, H2O), (d, CO2)])
    (hm : a * M NaHCO3 = 2) : a = 2 / M NaHCO3 ∧ d = a / 2 ∧ d * M CO2 = 11 / 21 ∧ d * M CO2 ≠ 1 := by
  obtain ⟨h1, h2, h3, h4⟩ := (oh_soda a b c d).1 h
  norm_num [mNaHCO3, mCO2] at hm ⊢
  have h5 : d * 44 = 11 / 21 := by linarith
  refine ⟨by linarith, by linarith, h5, by rw [h5]; norm_num⟩

example := napaka_razmerje_mas (1 / 42) (1 / 84) (1 / 84) (1 / 84) ((oh_soda _ _ _ _).2 (by norm_num))
  (by norm_num [mNaHCO3])

/-- Napaka »koeficient dvakrat«: `n` mol magnezija ima maso `24 n`. Kdor vzame M = 2 · 24 = 48 in množino še pomnoži z 2,
dobi štirikrat preveč.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#napaka-koeficient-dvakrat
besedilo: »Učenec za $\mathrm{2\,Mg}$ vzame $M = 2 \cdot 24 = 48\,\mathrm{g/mol}$ in nato množino še pomnoži z $2$.« -/
theorem napaka_koeficient_dvakrat (n : ℝ) (hn : 0 < n) :
    2 * M Mg = 2 * 24 ∧ 2 * 24 = 48 ∧ 2 * n * 48 = 4 * (n * M Mg) ∧ 2 * n * 48 ≠ n * M Mg := by
  have h1 : (M Mg : ℝ) = 24 := by norm_num [mMg]
  rw [h1]
  exact ⟨rfl, rfl, by ring, by intro h; linarith⟩

example := napaka_koeficient_dvakrat 1 (by norm_num)

/-- Napaka »omejitveni reaktant po masi«: 6 g žvepla vsebuje več molov kot 7 g železa, ker ima žveplo manjšo molsko maso.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#napaka-po-masi
besedilo: »»Železa je $7\,\mathrm{g}$, žvepla $6\,\mathrm{g}$, torej zmanjka žvepla.« Odloča množina, deljena s koeficientom, ne masa. Žveplo ima manjšo molsko maso, zato je v $6\,\mathrm{g}$ več molov.« -/
theorem napaka_po_masi : M S < M Fe ∧ (7 : ℝ) / M Fe < 6 / M S := by
  norm_num [mS, mFe]

/-- Povzetek, pot računa: iz mase A do mase B čez množini, pri poljubni reakciji v obsegu ξ (`n_A = a ξ`, `n_B = b ξ`), pri
`a A → b B` pa že iz ohranitve atomov.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#pot-racuna
besedilo: »Pot računa: masa A, množina A ($n = \dfrac{m}{M}$), množina B (razmerje koeficientov), masa B ($m = n \cdot M$).« -/
theorem pot_racuna (a b : ℕ) (A B : Snov) (nA nB mA : ℝ) (ha : a ≠ 0) (hM : 0 < M A)
    (h : (∃ ξ : ℝ, nA = a * ξ ∧ nB = b * ξ) ∨
      ((∃ e, A e ≠ 0) ∧ Urejena [(a, A)] [(b, B)] ∧ Ohranitev [(nA, A)] [(nB, B)])) (hm : mA = nA * M A) :
    nA = mA / M A ∧ nB = nA * (b / a) ∧ nB * M B = mA / M A * (b / a) * M B := by
  have h1 : nA = mA / M A := (mnozina_iz_mase nA mA (M A) (by exact_mod_cast hM)).1 hm
  have h2 := razmerje_koeficientov a b nA nB ha (h.imp_right fun h => ⟨A, B, h⟩)
  exact ⟨h1, h2, by rw [h2, h1]⟩

example := pot_racuna 1 2 O2 O3 3 6 96 (by norm_num) (by decide) (.inl ⟨3, by norm_num, by norm_num⟩) (by norm_num [mO2])
example := pot_racuna 3 2 O2 O3 6 4 192 (by norm_num) (by decide) (.inr ⟨⟨.O, by decide⟩, by intro e; cases e <;> rfl,
  by intro e; cases e <;> norm_num [molAtomov, O2, O3]⟩) (by norm_num [mO2])

/-- Sendviči (2 kruh + 1 sir → 1 sendvič): iz 10 rezin kruha in 4 rezin sira jih nastane največ 4, ostaneta 2 rezini kruha.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#sendvici
besedilo: »Imaš $10$ rezin kruha in $4$ rezine sira. Kruha je za $5$ sendvičev, sira za $4$. Sir je omejitveni reaktant, nastanejo $4$ sendviči in ostaneta $2$ rezini kruha (prebitek).« -/
theorem sendvici : IsGreatest {k : ℕ | 2 * k ≤ 10} 5 ∧ IsGreatest {k : ℕ | 1 * k ≤ 4} 4 ∧
    IsGreatest {k : ℕ | 2 * k ≤ 10 ∧ 1 * k ≤ 4} 4 ∧ 10 - 2 * 4 = 2 ∧ 4 - 1 * 4 = 0 := by
  refine ⟨⟨by simp, fun k hk => ?_⟩, ⟨by simp, fun k hk => ?_⟩, ⟨by simp, fun k hk => ?_⟩, rfl, rfl⟩
  · have : 2 * k ≤ 10 := hk
    omega
  · have : 1 * k ≤ 4 := hk
    omega
  · have : 2 * k ≤ 10 ∧ 1 * k ≤ 4 := hk
    omega

/-- Od 4 možnih sendvičev ostanejo 3: izkoristek je 75 %.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#sendvici-izkoristek
besedilo: »Teoretično bi jih imel $4$, dejansko $3$: izkoristek je $75\,\%$« -/
theorem sendvici_izkoristek (η : ℝ) : 4 - 1 = 3 ∧ (3 = η / 100 * 4 ↔ η = 75) :=
  ⟨rfl, by constructor <;> intro h <;> linarith⟩

/-- Kviz 2, napačna pot: 3 mol vodika porabi 1,5 mol kisika (ne 1 mol, kot pove sam koeficient).
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#kviz2-poraba
besedilo: »Za $3\,\mathrm{mol}$ vodika se porabi polovica toliko kisika, $1{,}5\,\mathrm{mol}$« -/
theorem kviz2_poraba (a b c : ℝ) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) (ha : a = 3) : b = a / 2 ∧ b = 1.5 := by
  obtain ⟨h1, h2⟩ := (oh_voda a b c).1 h
  constructor <;> linarith

example := kviz2_poraba 3 1.5 3 ((oh_voda _ _ _).2 (by norm_num)) rfl

/-- Kviz 2: 3 mol vodika porabi 3/2 = 1,5 mol kisika; od 2 mol ga ostane 0,5 mol, vodik je omejitveni (3/2 < 2/1).
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#kviz2
besedilo: »$3\,\mathrm{mol}$ $\mathrm{H_2}$ porabijo $\tfrac{3}{2} = 1{,}5\,\mathrm{mol}$ $\mathrm{O_2}$. Kisika je $2\,\mathrm{mol}$, ostane $0{,}5\,\mathrm{mol}$. Vodik je omejitveni reaktant.« -/
theorem kviz2 (a b c : ℝ) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) (ha : a = 3) :
    b = 3 / 2 ∧ (3 / 2 : ℝ) = 1.5 ∧ 2 - b = 0.5 ∧ (3 / 2 : ℝ) < 2 / 1 ∧
      IsGreatest {ξ : ℝ | 2 * ξ ≤ 3 ∧ 1 * ξ ≤ 2} (3 / 2) := by
  have h1 := (kviz2_poraba a b c h ha).2
  refine ⟨by rw [h1]; norm_num, by norm_num, by rw [h1]; norm_num, by norm_num, ?_⟩
  exact (omejitveni 2 1 3 2 (by norm_num) (by norm_num) (by norm_num)).1

example := kviz2 3 1.5 3 ((oh_voda _ _ _).2 (by norm_num)) rfl

/-- Kviz 3, napačni račun z zamenjanima molskima masama: 100/44 · 16 je okoli 36 in ne 275.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#kviz3-zamenjani
besedilo: »Molski masi si zamenjal. Množina metana je $\tfrac{100}{16}$, ne $\tfrac{100}{44}$.« -/
theorem kviz3_zamenjani (a : ℝ) (hm : a * M CH4 = 100) :
    a = 100 / 16 ∧ a ≠ 100 / 44 ∧ |100 / 44 * 16 - (36 : ℝ)| < 0.5 := by
  norm_num [mCH4] at hm
  have h : a = 100 / 16 := by linarith
  refine ⟨h, by rw [h]; norm_num, by rw [abs_lt]; constructor <;> norm_num⟩

example := kviz3_zamenjani 6.25 (by norm_num [mCH4])

/-- Kviz 3: iz 100 g metana (6,25 mol) nastane 275 g CO₂; ocena 100 · 44/16 = 100 · 2,75 je celo natančna.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#kviz3
besedilo: »$n(\mathrm{CH_4}) = \dfrac{100}{16} = 6{,}25\,\mathrm{mol}$, enaka je množina $\mathrm{CO_2}$: $m = 6{,}25 \cdot 44 = 275\,\mathrm{g}$. Hitra ocena: $100 \cdot \tfrac{44}{16} = 100 \cdot 2{,}75$.« -/
theorem kviz3 (a b c d : ℝ) (h : Ohranitev [(a, CH4), (b, O2)] [(c, CO2), (d, H2O)]) (hm : a * M CH4 = 100) :
    a = 100 / 16 ∧ a = 6.25 ∧ c = a ∧ c * M CO2 = 6.25 * 44 ∧ c * M CO2 = 275 ∧ (100 : ℝ) * (44 / 16) = 100 * 2.75 := by
  obtain ⟨h1, h2, h3⟩ := (oh_metan a b c d).1 h
  norm_num [mCH4, mCO2] at hm ⊢
  and_intros <;> linarith

example := kviz3 6.25 12.5 6.25 12.5 ((oh_metan _ _ _ _).2 (by norm_num)) (by norm_num [mCH4])

/-- Kviz 4: razmerje Mg : MgO je 2 : 2 = 1 : 1; kdor koeficient 2 upošteva dvakrat, dobi 12 g namesto 6 g.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#kviz4-dvakrat
besedilo: »Koeficient $2$ si upošteval dvakrat. Razmerje $\mathrm{Mg} : \mathrm{MgO} = 2 : 2 = 1 : 1$.« -/
theorem kviz4_dvakrat (a b c : ℝ) (h : Ohranitev [(a, Mg), (b, O2)] [(c, MgO)]) (hm : c * M MgO = 10) :
    a / c = 2 / 2 ∧ (2 / 2 : ℝ) = 1 / 1 ∧ 2 * c * M Mg = 12 ∧ a * M Mg ≠ 12 := by
  obtain ⟨h1, h2⟩ := (oh_magnezij a b c).1 h
  norm_num [mMg, mMgO] at hm ⊢
  have hc : c = 1 / 4 := by linarith
  rw [h1, hc]; norm_num

example := kviz4_dvakrat 0.25 0.125 0.25 ((oh_magnezij _ _ _).2 (by norm_num)) (by norm_num [mMgO])

/-- Kviz 4: za 10 g MgO (0,25 mol) potrebuješ 0,25 mol = 6,0 g magnezija.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#kviz4
besedilo: »$n(\mathrm{MgO}) = \dfrac{10}{40} = 0{,}25\,\mathrm{mol}$, $n(\mathrm{Mg}) = 0{,}25\,\mathrm{mol}$, $m(\mathrm{Mg}) = 0{,}25 \cdot 24 = 6{,}0\,\mathrm{g}$.« -/
theorem kviz4 (a b c : ℝ) (h : Ohranitev [(a, Mg), (b, O2)] [(c, MgO)]) (hm : c * M MgO = 10) :
    c = 10 / 40 ∧ c = 0.25 ∧ a = 0.25 ∧ a * M Mg = 0.25 * 24 ∧ a * M Mg = 6.0 := by
  obtain ⟨h1, h2⟩ := (oh_magnezij a b c).1 h
  norm_num [mMg, mMgO] at hm ⊢
  and_intros <;> linarith

example := kviz4 0.25 0.125 0.25 ((oh_magnezij _ _ _).2 (by norm_num)) (by norm_num [mMgO])

/-- Kviz 5, napačni račun: 25,2 g deljeno z maso reaktanta (50 g) da 50,4 %; teoretična masa CaO je 28 g.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#kviz5-reaktant
besedilo: »Dejansko maso si delil z maso reaktanta. Deliti moraš s teoretično maso produkta, $28\,\mathrm{g}$.« -/
theorem kviz5_reaktant (a b c : ℝ) (h : Ohranitev [(a, CaCO3)] [(b, CaO), (c, CO2)]) (hm : a * M CaCO3 = 50) :
    (25.2 : ℝ) / 50 * 100 = 50.4 ∧ b * M CaO = 28 ∧ (50.4 : ℝ) ≠ 25.2 / (b * M CaO) * 100 := by
  obtain ⟨h1, h2, h3⟩ := (oh_apnenec a b c).1 h
  norm_num [mCaCO3] at hm
  have hb : b * M CaO = 28 := by norm_num [mCaO]; linarith
  rw [hb]; norm_num

example := kviz5_reaktant 0.5 0.5 0.5 ((oh_apnenec _ _ _).2 (by norm_num)) (by norm_num [mCaCO3])

/-- Kviz 5, obrnjen ulomek: 28/25,2 · 100 % je okoli 111 %, kar je nad 100 %.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#kviz5-obrnjen
besedilo: »Ulomek je obrnjen. Izkoristek ne more biti nad $100\,\%$: v števcu je dejanska masa.« -/
theorem kviz5_obrnjen : |28 / 25.2 * 100 - (111 : ℝ)| < 0.5 ∧ (100 : ℝ) < 28 / 25.2 * 100 ∧ (25.2 : ℝ) / 28 * 100 < 100 := by
  refine ⟨by rw [abs_lt]; constructor <;> norm_num, by norm_num, by norm_num⟩

/-- Kviz 5: iz 50 g apnenca (0,5 mol) bi nastalo 28 g CaO; izkoristek je 90 %.
trditev: KEM-TEK-OS/racunanje-mas-iz-enacb#kviz5
besedilo: »$n(\mathrm{CaCO_3}) = \dfrac{50}{100} = 0{,}5\,\mathrm{mol}$, $m_{\mathrm{teor}}(\mathrm{CaO}) = 0{,}5 \cdot 56 = 28\,\mathrm{g}$, $\eta = \dfrac{25{,}2}{28} \cdot 100\,\% = 90\,\%$.« -/
theorem kviz5 (a b c η : ℝ) (h : Ohranitev [(a, CaCO3)] [(b, CaO), (c, CO2)]) (hm : a * M CaCO3 = 50)
    (hη : 25.2 = η / 100 * (b * M CaO)) :
    a = 50 / 100 ∧ a = 0.5 ∧ b * M CaO = 0.5 * 56 ∧ b * M CaO = 28 ∧ η = 25.2 / 28 * 100 ∧ η = 90 := by
  obtain ⟨h1, h2, h3⟩ := (oh_apnenec a b c).1 h
  norm_num [mCaCO3] at hm
  have hb : b * M CaO = 28 := by norm_num [mCaO]; linarith
  rw [hb] at hη ⊢
  and_intros <;> linarith

example := kviz5 0.5 0.5 0.5 90 ((oh_apnenec _ _ _).2 (by norm_num)) (by norm_num [mCaCO3]) (by norm_num [mCaO])

end Evklid.Lekcije.KEM_TEK_OS.RacunanjeMasIzEnacb
