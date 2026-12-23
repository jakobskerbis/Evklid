/-
vir: content/lessons/KEM-SS-1/stehiometrija.md
sha256: ae54430abb22ad0f5ada7a786d581ad53bb7afa278136dadc04be96f3073cfd1
Model: formula snovi je preslikava elementov v število atomov, molska masa `M` je vsota zaokroženih relativnih atomskih mas iz
lekcije (H 1, C 12, N 14, O 16, Na 23, Mg 24, Ca 40, Cl 35,5). Množine so realna števila v mol, mase v g, molske mase v g/mol; enote so
izpuščene. Edina kemijska predpostavka nalog je `Ohranitev`: porabljene in nastale množine vsebujejo enako atomov vsakega elementa;
razmerje množin iz nje sledi. V splošnem pravilu je `ξ` obseg reakcije (množina, deljena s koeficientom). Zaloga reaktantov `nA`,
`nB` dopušča obsege `mozni a b nA nB`; reakcija poteče do največjega. Približki (≈) so dokazani z mejo pol enote zadnjega mesta.
Ni v Leanu: da reakcije res potečejo do konca (izkustvo), postopek računanja kot navodilo, simulaciji, risba kroglic, zgodba o
industriji, besedila nalog.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_1.Stehiometrija

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | C | N | O | Na | Mg | Ca | Cl

/-- Formula snovi: koliko atomov vsakega elementa je v enem delcu (molekuli ali formulski enoti). -/
abbrev Snov := El → ℕ

/-- Vsi elementi lekcije. -/
def vsi : List El := [.H, .C, .N, .O, .Na, .Mg, .Ca, .Cl]

/-- Relativne atomske mase, zaokrožene kot v lekciji. -/
noncomputable def Ar : El → ℝ
  | .H => 1
  | .C => 12
  | .N => 14
  | .O => 16
  | .Na => 23
  | .Mg => 24
  | .Ca => 40
  | .Cl => 35.5

/-- Molska masa (g/mol): vsota relativnih atomskih mas vseh atomov v formuli. -/
noncomputable def M (f : Snov) : ℝ := (vsi.map fun e => Ar e * f e).sum

/-- Število atomov elementa `e` na eni strani enačbe s koeficienti. -/
def atomi (s : List (ℕ × Snov)) (e : El) : ℕ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: vsak element ima na obeh straneh enako število atomov. -/
def Urejena (L D : List (ℕ × Snov)) : Prop := ∀ e, atomi L e = atomi D e

/-- Množina (mol) atomov elementa `e` v danih množinah snovi. -/
def molAtomov (s : List (ℝ × Snov)) (e : El) : ℝ := (s.map fun p => p.1 * (p.2 e : ℝ)).sum

/-- Porabljene množine `L` in nastale množine `D` ohranijo atome vsakega elementa. -/
def Ohranitev (L D : List (ℝ × Snov)) : Prop := ∀ e, molAtomov L e = molAtomov D e

/-- Skupna masa (g) danih množin snovi: vsota `n · M`. -/
noncomputable def masa (s : List (ℝ × Snov)) : ℝ := (s.map fun p => p.1 * M p.2).sum

/-- Dušik N₂. -/
def N2 : Snov | .N => 2 | _ => 0
/-- Amoniak NH₃. -/
def NH3 : Snov | .N => 1 | .H => 3 | _ => 0
/-- Vodik H₂. -/
def H2 : Snov | .H => 2 | _ => 0
/-- Kisik O₂. -/
def O2 : Snov | .O => 2 | _ => 0
/-- Voda H₂O. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Kalcijev karbonat CaCO₃. -/
def CaCO3 : Snov | .Ca => 1 | .C => 1 | .O => 3 | _ => 0
/-- Žgano apno CaO. -/
def CaO : Snov | .Ca => 1 | .O => 1 | _ => 0
/-- Ogljikov dioksid CO₂. -/
def CO2 : Snov | .C => 1 | .O => 2 | _ => 0
/-- Magnezij Mg. -/
def Mg : Snov | .Mg => 1 | _ => 0
/-- Magnezijev oksid MgO. -/
def MgO : Snov | .Mg => 1 | .O => 1 | _ => 0
/-- Natrij Na. -/
def Na : Snov | .Na => 1 | _ => 0
/-- Klor Cl₂. -/
def Cl2 : Snov | .Cl => 2 | _ => 0
/-- Natrijev klorid NaCl. -/
def NaCl : Snov | .Na => 1 | .Cl => 1 | _ => 0
/-- Metan CH₄. -/
def CH4 : Snov | .C => 1 | .H => 4 | _ => 0

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mH2 : M H2 = 2 := by norm_num [M, vsi, Ar, H2]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mO2 : M O2 = 32 := by norm_num [M, vsi, Ar, O2]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mH2O : M H2O = 18 := by norm_num [M, vsi, Ar, H2O]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mCaCO3 : M CaCO3 = 100 := by norm_num [M, vsi, Ar, CaCO3]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mCaO : M CaO = 56 := by norm_num [M, vsi, Ar, CaO]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mCO2 : M CO2 = 44 := by norm_num [M, vsi, Ar, CO2]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mMg : M Mg = 24 := by norm_num [M, vsi, Ar, Mg]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mMgO : M MgO = 40 := by norm_num [M, vsi, Ar, MgO]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mNa : M Na = 23 := by norm_num [M, vsi, Ar, Na]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mCl2 : M Cl2 = 71 := by norm_num [M, vsi, Ar, Cl2]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mNaCl : M NaCl = 58.5 := by norm_num [M, vsi, Ar, NaCl]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mCH4 : M CH4 = 16 := by norm_num [M, vsi, Ar, CH4]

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

/-- Ohranitev atomov (Na, Cl) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_sol (a b c : ℝ) :
    Ohranitev [(a, Na), (b, Cl2)] [(c, NaCl)] ↔ a = c ∧ 2 * b = c := by
  constructor
  · intro h
    have hNa := h .Na
    have hCl := h .Cl
    simp [molAtomov, Na, Cl2, NaCl] at hNa hCl
    refine ⟨?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2⟩ e
    cases e <;> simp [molAtomov, Na, Cl2, NaCl] <;> linarith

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

/-- Dokaz konjunkcije številskih enakosti in neenakosti: vstavi molske mase, nato linearna aritmetika. -/
local macro "racun" : tactic => `(tactic| (
  try simp only [mH2, mO2, mH2O, mCaCO3, mCaO, mCO2, mMg, mMgO, mNa, mCl2, mNaCl, mCH4] at *
  repeat' apply And.intro
  all_goals first
    | linarith
    | (norm_num; done)
    | (intro hx; linarith)
    | (norm_num <;> linarith)
    | (rw [abs_le]; constructor <;> linarith)))

/-! ## Razlaga -/

/-- Ohranitev atomov H in O: množine so natanko v razmerju 2 : 1 : 2; iz 2 mol vodika in 1 mol kisika nastaneta 2 mol vode.
trditev: KEM-SS-1/stehiometrija#razmerje-voda
besedilo: »velja: $2\,\text{mol}$ vodika reagirata z $1\,\text{mol}$ kisika in nastaneta $2\,\text{mol}$ vode. Razmerje množin je $n(\mathrm{H_2}) : n(\mathrm{O_2}) : n(\mathrm{H_2O}) = 2 : 1 : 2$.« -/
theorem razmerje_voda : (∀ a b c : ℝ, Ohranitev [(a, H2), (b, O2)] [(c, H2O)] ↔ ∃ k, a = 2 * k ∧ b = 1 * k ∧ c = 2 * k) ∧
    Ohranitev [(2, H2), (1, O2)] [(2, H2O)] := by
  refine ⟨fun a b c => ?_, (oh_voda 2 1 2).2 (by norm_num)⟩
  rw [oh_voda]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨b, by linarith, by linarith, by linarith⟩
  · rintro ⟨k, rfl, rfl, rfl⟩; constructor <;> ring

/-- 2 g vodika je 1 mol, ki potrebuje 0,5 mol oziroma 16 g kisika (in ne 1 g).
trditev: KEM-SS-1/stehiometrija#dva-grama-vodika
besedilo: »Ne. Razmerje $2 : 1$ velja za mole. $2\,\text{g}$ vodika je $1\,\text{mol}$ $\mathrm{H_2}$, ki potrebuje $0{,}5\,\text{mol}$ $\mathrm{O_2}$, to pa je $0{,}5\,\text{mol} \cdot 32\,\text{g/mol} = 16\,\text{g}$ kisika.« -/
theorem dva_grama_vodika (a b c : ℝ) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) (hm : a * M H2 = 2) :
    a = 1 ∧ b = 0.5 ∧ b * M O2 = 0.5 * 32 ∧ b * M O2 = 16 ∧ b * M O2 ≠ 1 := by
  obtain ⟨h1, h2⟩ := (oh_voda a b c).1 h
  racun

example := dva_grama_vodika 1 0.5 1 ((oh_voda _ _ _).2 (by norm_num)) (by norm_num [mH2])

/-- Snovi A in B z obsegom reakcije `ξ` (`n(A) = ν(A) ξ`, `n(B) = ν(B) ξ`): to velja natanko tedaj, ko je razmerje množin enako
razmerju koeficientov.
trditev: KEM-SS-1/stehiometrija#splosno-pravilo
besedilo: »$$\frac{n(\mathrm{B})}{n(\mathrm{A})} = \frac{\nu(\mathrm{B})}{\nu(\mathrm{A})}$$« -/
theorem splosno_pravilo (nA nB νA νB : ℝ) (hn : nA ≠ 0) (hν : νA ≠ 0) :
    (∃ ξ, nA = νA * ξ ∧ nB = νB * ξ) ↔ nB / nA = νB / νA := by
  rw [div_eq_div_iff hn hν]
  constructor
  · rintro ⟨ξ, rfl, rfl⟩; ring
  · intro h
    refine ⟨nA / νA, by field_simp, ?_⟩
    rw [← mul_div_assoc, eq_div_iff hν, h]

example := splosno_pravilo 2 1 2 1 (by norm_num) (by norm_num)

/-- Množina iz mase: `m = n · M` natanko tedaj, ko je `n = m / M`.
trditev: KEM-SS-1/stehiometrija#masa-v-mnozino
besedilo: »Podano maso pretvori v množino: $n = m / M$.« -/
theorem masa_v_mnozino (n m M : ℝ) (hM : 0 < M) : m = n * M ↔ n = m / M := by rw [eq_div_iff hM.ne', eq_comm]

example := masa_v_mnozino 2 4 2 (by norm_num)

/-- Masa iz množine: iz `n = m / M` sledi `m = n · M`, masa je sorazmerna z množino.
trditev: KEM-SS-1/stehiometrija#mnozina-v-maso
besedilo: »Množino pretvori v maso: $m = n \cdot M$.« -/
theorem mnozina_v_maso (n m M k : ℝ) (hM : 0 < M) (h : n = m / M) : m = n * M ∧ k * m = (k * n) * M := by
  have := (masa_v_mnozino n m M hM).2 h
  exact ⟨this, by rw [this]; ring⟩

example := mnozina_v_maso 2 36 18 3 (by norm_num) (by norm_num)

/-- Obsegi reakcije `a A + b B → …`, za katere zadoščata zalogi `nA` in `nB`. -/
def mozni (a b nA nB : ℝ) : Set ℝ := {ξ | a * ξ ≤ nA ∧ b * ξ ≤ nB}

/-- Največji možni obseg je manjši od obeh količnikov `n / ν`.
pomozno -/
theorem najvecji (a b nA nB : ℝ) (ha : 0 < a) (hb : 0 < b) : IsGreatest (mozni a b nA nB) (min (nA / a) (nB / b)) := by
  refine ⟨⟨?_, ?_⟩, fun ξ hξ => le_min ?_ ?_⟩
  · have := mul_le_mul_of_nonneg_left (min_le_left (nA / a) (nB / b)) ha.le
    rwa [show a * (nA / a) = nA by field_simp] at this
  · have := mul_le_mul_of_nonneg_left (min_le_right (nA / a) (nB / b)) hb.le
    rwa [show b * (nB / b) = nB by field_simp] at this
  · rw [le_div_iff₀ ha]; linarith [hξ.1]
  · rw [le_div_iff₀ hb]; linarith [hξ.2]

/-- Obseg reakcije je enolično določen.
pomozno -/
theorem obseg (a b nA nB ξ : ℝ) (ha : 0 < a) (hb : 0 < b) (h : IsGreatest (mozni a b nA nB) ξ) :
    ξ = min (nA / a) (nB / b) := h.unique (najvecji a b nA nB ha hb)

/-- Če je `nA / a < nB / b`, je obseg reakcije `nA / a`, A se porabi do konca, B ostane.
pomozno -/
theorem manjsi_kolicnik (a b nA nB ξ : ℝ) (ha : 0 < a) (hb : 0 < b) (h : nA / a < nB / b) (hξ : IsGreatest (mozni a b nA nB) ξ) :
    ξ = nA / a ∧ nA - a * ξ = 0 ∧ 0 < nB - b * ξ := by
  have h0 := obseg a b nA nB ξ ha hb hξ
  rw [min_eq_left h.le] at h0
  have h1 : a * (nA / a) = nA := by field_simp
  have h2 : b * (nA / a) < nB := by
    have := mul_lt_mul_of_pos_left h hb
    rwa [show b * (nB / b) = nB by field_simp] at this
  subst h0
  exact ⟨rfl, by linarith, by linarith⟩

/-- Če je `nA / a < nB / b`, je obseg reakcije `nA / a`, A se porabi do konca, B ostane; pri enakih količnikih se porabita oba.
trditev: KEM-SS-1/stehiometrija#omejitveni
besedilo: »za vsak reaktant izračunaj $\dfrac{n}{\nu}$ (množino, deljeno s koeficientom). Reaktant z **manjšim** količnikom je omejitveni; če sta količnika enaka, se porabita oba.« -/
theorem omejitveni (a b nA nB ξ : ℝ) (ha : 0 < a) (hb : 0 < b) (hξ : IsGreatest (mozni a b nA nB) ξ) :
    (nA / a < nB / b → ξ = nA / a ∧ nA - a * ξ = 0 ∧ 0 < nB - b * ξ) ∧
      (nA / a = nB / b → nA - a * ξ = 0 ∧ nB - b * ξ = 0) := by
  refine ⟨fun h => manjsi_kolicnik a b nA nB ξ ha hb h hξ, fun h => ?_⟩
  have h0 := obseg a b nA nB ξ ha hb hξ
  rw [min_eq_left h.le] at h0
  constructor
  · rw [h0]; field_simp; ring
  · rw [h0, h]; field_simp; ring

/-- Dokazani največji obseg iz znanega minimuma.
pomozno -/
theorem prica (a b nA nB ξ : ℝ) (ha : 0 < a) (hb : 0 < b) (h : min (nA / a) (nB / b) = ξ) : IsGreatest (mozni a b nA nB) ξ :=
  h ▸ najvecji a b nA nB ha hb

example := manjsi_kolicnik 2 1 3 2 1.5 (by norm_num) (by norm_num) (by norm_num) (prica _ _ _ _ _ (by norm_num) (by norm_num)
  (by norm_num))

example := (omejitveni 2 1 3 2 1.5 (by norm_num) (by norm_num) (prica _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num))).1 (by norm_num)
example := (omejitveni 2 1 2 1 1 (by norm_num) (by norm_num) (prica _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num))).2 (by norm_num)

/-- Produkt (koeficient `p`) iz omejitvenega reaktanta A je `p · nA / a`; račun iz prebitnega B bi dal preveč. Ostanek B je
začetna množina minus porabljena, torej minus `b · nA / a`.
trditev: KEM-SS-1/stehiometrija#produkt-iz-omejitvenega
besedilo: »**5. Količino produkta vedno računaš iz omejitvenega reaktanta.** Prebitni reaktant ima »preveč«, zato po njem ne moreš računati. Koliko prebitnega reaktanta ostane, dobiš tako, da od začetne množine odšteješ porabljeno.« -/
theorem produkt_iz_omejitvenega (a b p nA nB ξ : ℝ) (ha : 0 < a) (hb : 0 < b) (hp : 0 < p) (h : nA / a < nB / b)
    (hξ : IsGreatest (mozni a b nA nB) ξ) :
    p * ξ = p * (nA / a) ∧ p * ξ < p * (nB / b) ∧ nB - b * ξ = nB - b * (nA / a) := by
  obtain ⟨rfl, -, -⟩ := manjsi_kolicnik a b nA nB ξ ha hb h hξ
  exact ⟨rfl, mul_lt_mul_of_pos_left h hp, rfl⟩

example := produkt_iz_omejitvenega 2 1 2 3 2 1.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (prica _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num))

/-- 3 mol vodika in 2 mol kisika: količnika 1,5 in 2, vodik se porabi, kisika ostane 0,5 mol.
trditev: KEM-SS-1/stehiometrija#vodik-omejitveni
besedilo: »Vodik. Količnika sta $\dfrac{3}{2} = 1{,}5$ za $\mathrm{H_2}$ in $\dfrac{2}{1} = 2$ za $\mathrm{O_2}$. Vodik se porabi prvi, ker ga reakcija potrebuje dvakrat več kot kisika. Ostane $2 - 1{,}5 = 0{,}5\,\text{mol}$ kisika.« -/
theorem vodik_omejitveni (ξ : ℝ) (hξ : IsGreatest (mozni 2 1 3 2) ξ) :
    (3 / 2 : ℝ) = 1.5 ∧ (2 / 1 : ℝ) = 2 ∧ 3 - 2 * ξ = 0 ∧ 2 * ξ = 2 * (1 * ξ) ∧ 2 - 1 * ξ = 2 - 1.5 ∧ 2 - 1 * ξ = 0.5 := by
  obtain ⟨h, -, -⟩ := manjsi_kolicnik 2 1 3 2 ξ (by norm_num) (by norm_num) (by norm_num) hξ
  racun

example := vodik_omejitveni 1.5 (prica _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num))

/-- Zakon o ohranitvi mase sledi iz ohranitve atomov: skupna masa pred reakcijo je enaka skupni masi po njej; ostanek
(iste snovi na obeh straneh, seznam `O`) tega ne spremeni.
trditev: KEM-SS-1/stehiometrija#ohranitev-mase
besedilo: »je vsota mas vseh snovi pred reakcijo (z ostankom vred) enaka vsoti po njej. To je zakon o ohranitvi mase, s katerim preverjamo račune.« -/
theorem ohranitev_mase (L D O : List (ℝ × Snov)) (h : Ohranitev L D) : masa L = masa D ∧ masa (L ++ O) = masa (D ++ O) := by
  have k : ∀ s : List (ℝ × Snov), masa s = (vsi.map fun e => Ar e * molAtomov s e).sum := by
    intro s
    induction s with
    | nil => simp [masa, molAtomov, vsi]
    | cons p s ih =>
      have h1 : masa (p :: s) = p.1 * M p.2 + masa s := by simp [masa]
      have h2 : ∀ e, molAtomov (p :: s) e = p.1 * (p.2 e : ℝ) + molAtomov s e := by
        intro e; simp [molAtomov]
      rw [h1, ih]
      simp only [h2, M, vsi, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
      ring
  have h1 : masa L = masa D := by
    rw [k, k]; exact congrArg _ (List.map_congr_left fun e _ => by rw [h e])
  refine ⟨h1, ?_⟩
  have : ∀ s : List (ℝ × Snov), masa (s ++ O) = masa s + masa O := fun s => by simp [masa]
  rw [this, this, h1]

example := ohranitev_mase [(2, H2), (1, O2)] [(2, H2O)] [(3, O2)] ((oh_voda _ _ _).2 (by norm_num))

/-- Pri 4 g vodika: 4 g vodika in porabljeni kisik (32 g) imata enako maso kot nastala voda (36 g).
trditev: KEM-SS-1/stehiometrija#simulacija-mase
besedilo: »pri $4\,\text{g}$ vodika je masa reaktantov enaka masi produktov.« -/
theorem simulacija_mase (a b c : ℝ) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) (hm : a * M H2 = 4) :
    a * M H2 + b * M O2 = c * M H2O ∧ b * M O2 = 32 ∧ c * M H2O = 36 := by
  obtain ⟨h1, h2⟩ := (oh_voda a b c).1 h
  racun

example := simulacija_mase 2 1 2 ((oh_voda _ _ _).2 (by norm_num)) (by norm_num [mH2])

/-! ## Primer 1 -/

/-- Enačba je urejena, koeficienti 2, 1, 2 so najmanjši (vsaka celoštevilska rešitev je njihov večkratnik).
trditev: KEM-SS-1/stehiometrija#enacba-voda
besedilo: »$$2\,\mathrm{H_2} + \mathrm{O_2} \rightarrow 2\,\mathrm{H_2O}$$« -/
theorem enacba_voda : Urejena [(2, H2), (1, O2)] [(2, H2O)] ∧
    ∀ a b c : ℕ, Urejena [(a, H2), (b, O2)] [(c, H2O)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 1 * k ∧ c = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have hH := h .H
    have hO := h .O
    simp [atomi, H2, O2, H2O] at hH hO
    exact ⟨c / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, H2, O2, H2O] <;> ring

/-- Primer 1, obrazec: `n = m / M`; masa `m` snovi z molsko maso `M` se razdeli na mole po `M`.
trditev: KEM-SS-1/stehiometrija#obrazec-mnozina
besedilo: »$n = \dfrac{m}{M}$« -/
theorem obrazec_mnozina (n m M : ℝ) (hM : 0 < M) (hm : 0 < m) : n = m / M ↔ n ≠ 0 ∧ M = m / n := by
  constructor
  · rintro rfl
    exact ⟨by positivity, by field_simp⟩
  · rintro ⟨h, rfl⟩; field_simp

example := obrazec_mnozina 2 4 2 (by norm_num) (by norm_num)

/-- Primer 1, obrazec: množina iskane snovi je `n(B) = n(A) · ν(B)/ν(A)`.
trditev: KEM-SS-1/stehiometrija#obrazec-razmerje
besedilo: »$\dfrac{n(\mathrm{B})}{n(\mathrm{A})} = \dfrac{\nu(\mathrm{B})}{\nu(\mathrm{A})}$« -/
theorem obrazec_razmerje (nA nB νA νB : ℝ) (hn : nA ≠ 0) : nB / nA = νB / νA ↔ nB = nA * (νB / νA) := by
  rw [div_eq_iff hn, mul_comm]

example := obrazec_razmerje 2 1 2 1 (by norm_num)

/-- Primer 1, obrazec: `m = n · M`, izpeljan iz `n = m / M`.
trditev: KEM-SS-1/stehiometrija#obrazec-masa
besedilo: »$m = n \cdot M$«
besedilo-kratko: vrstica preglednice -/
theorem obrazec_masa (n m M : ℝ) (hM : 0 < M) : n = m / M ↔ m = n * M := (masa_v_mnozino n m M hM).symm

example := obrazec_masa 2 36 18 (by norm_num)

/-- Primer 1, korak 1: enačba je urejena; brez koeficientov (1, 1, 1) ni.
trditev: KEM-SS-1/stehiometrija#primer1-urejena
besedilo: »Enačba je že urejena. To preverimo najprej, ker brez tega razmerje koeficientov ne bi bilo pravilno.« -/
theorem primer1_urejena : Urejena [(2, H2), (1, O2)] [(2, H2O)] ∧ ¬ Urejena [(1, H2), (1, O2)] [(1, H2O)] :=
  ⟨enacba_voda.1, fun h => absurd (h .O) (by decide)⟩

/-- Primer 1, korak 2: 4,0 g vodika je 2,0 mol.
trditev: KEM-SS-1/stehiometrija#primer1-mnozina
besedilo: »Maso vodika pretvorimo v množino, ker enačba govori o množinah: $M(\mathrm{H_2}) = 2\,\text{g/mol}$, zato $n(\mathrm{H_2}) = \dfrac{4{,}0\,\text{g}}{2\,\text{g/mol}} = 2{,}0\,\text{mol}$.« -/
theorem primer1_mnozina (a : ℝ) (hm : a * M H2 = 4.0) : M H2 = 2 ∧ a = 4.0 / 2 ∧ a = 2.0 := by racun

example := primer1_mnozina 2 (by norm_num [mH2])

/-- Primer 1, korak 3: iz 2,0 mol vodika nastane 2,0 mol vode.
trditev: KEM-SS-1/stehiometrija#primer1-razmerje
besedilo: »Razmerje koeficientov $\mathrm{H_2} : \mathrm{H_2O} = 2 : 2$, zato je $n(\mathrm{H_2O}) = 2{,}0\,\text{mol}$.« -/
theorem primer1_razmerje (a b c : ℝ) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) (ha : a = 2.0) :
    c = a * (2 / 2) ∧ c = 2.0 := by
  obtain ⟨h1, h2⟩ := (oh_voda a b c).1 h
  racun

example := primer1_razmerje 2 1 2 ((oh_voda _ _ _).2 (by norm_num)) (by norm_num)

/-- Primer 1, korak 4: M(H₂O) = 18, 2,0 mol vode je 36 g.
trditev: KEM-SS-1/stehiometrija#primer1-masa
besedilo: »Množino pretvorimo v maso, ker nas zanima masa: $M(\mathrm{H_2O}) = 2 \cdot 1 + 16 = 18\,\text{g/mol}$, zato $m(\mathrm{H_2O}) = 2{,}0\,\text{mol} \cdot 18\,\text{g/mol} = 36\,\text{g}$.« -/
theorem primer1_masa : M H2O = 2 * 1 + 16 ∧ M H2O = 18 ∧ 2.0 * M H2O = 2.0 * 18 ∧ 2.0 * M H2O = 36 := by racun

/-- Primer 1, odgovor: pri zgorevanju 4,0 g vodika nastane 36 g vode.
trditev: KEM-SS-1/stehiometrija#primer1-odgovor
besedilo: »nastane $36\,\text{g}$ vode.« -/
theorem primer1_odgovor (a b c : ℝ) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) (hm : a * M H2 = 4.0) :
    c * M H2O = 36 := by
  obtain ⟨h1, h2⟩ := (oh_voda a b c).1 h
  racun

example := primer1_odgovor 2 1 2 ((oh_voda _ _ _).2 (by norm_num)) (by norm_num [mH2])

/-! ## Primer 2 -/

/-- Razpad apnenca: koeficienti 1, 1, 1 so najmanjši.
trditev: KEM-SS-1/stehiometrija#enacba-apnenec
besedilo: »$$\mathrm{CaCO_3} \rightarrow \mathrm{CaO} + \mathrm{CO_2}$$« -/
theorem enacba_apnenec : Urejena [(1, CaCO3)] [(1, CaO), (1, CO2)] ∧
    ∀ a b c : ℕ, Urejena [(a, CaCO3)] [(b, CaO), (c, CO2)] ↔
      ∃ k : ℕ, a = 1 * k ∧ b = 1 * k ∧ c = 1 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have hCa := h .Ca
    have hC := h .C
    have hO := h .O
    simp [atomi, CaCO3, CaO, CO2] at hCa hC hO
    exact ⟨c / 1, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, CaCO3, CaO, CO2] <;> ring

/-- Primer 2, obrazec: množine vseh treh snovi so enake.
trditev: KEM-SS-1/stehiometrija#primer2-obrazec
besedilo: »$n(\mathrm{CaO}) = n(\mathrm{CO_2}) = n(\mathrm{CaCO_3})$ (vsi koeficienti so $1$)« -/
theorem primer2_obrazec (a b c : ℝ) : Ohranitev [(a, CaCO3)] [(b, CaO), (c, CO2)] ↔ b = c ∧ c = a := by
  rw [oh_apnenec]
  constructor
  · rintro ⟨h1, h2, h3⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; refine ⟨rfl, rfl, by ring⟩

/-- Primer 2, korak 1: M(CaCO₃) = 40 + 12 + 3 · 16 = 100.
trditev: KEM-SS-1/stehiometrija#primer2-molska
besedilo: »Molska masa reaktanta (upoštevamo vse tri atome kisika): $M(\mathrm{CaCO_3}) = 40 + 12 + 3 \cdot 16 = 100\,\text{g/mol}$.« -/
theorem primer2_molska : M CaCO3 = 40 + 12 + 3 * 16 ∧ M CaCO3 = 100 := by racun

/-- Primer 2, korak 2: 50 g je 0,50 mol.
trditev: KEM-SS-1/stehiometrija#primer2-mnozina
besedilo: »Maso pretvorimo v množino, ker koeficienti veljajo za mole: $n(\mathrm{CaCO_3}) = \dfrac{50\,\text{g}}{100\,\text{g/mol}} = 0{,}50\,\text{mol}$.« -/
theorem primer2_mnozina (a : ℝ) (hm : a * M CaCO3 = 50) : a = 50 / 100 ∧ a = 0.50 := by racun

example := primer2_mnozina 0.5 (by norm_num [mCaCO3])

/-- Primer 2, korak 3: nastane po 0,50 mol obeh produktov.
trditev: KEM-SS-1/stehiometrija#primer2-produkta
besedilo: »Vsi koeficienti so $1$, zato nastane po $0{,}50\,\text{mol}$ vsakega produkta.« -/
theorem primer2_produkta (a b c : ℝ) (h : Ohranitev [(a, CaCO3)] [(b, CaO), (c, CO2)]) (ha : a = 0.50) :
    b = 0.50 ∧ c = 0.50 := by
  obtain ⟨h1, h2⟩ := (primer2_obrazec a b c).1 h
  racun

example := primer2_produkta 0.5 0.5 0.5 ((primer2_obrazec _ _ _).2 ⟨rfl, rfl⟩) (by norm_num)

/-- Primer 2, korak 4: 0,50 mol CaO je 28 g, 0,50 mol CO₂ je 22 g.
trditev: KEM-SS-1/stehiometrija#primer2-masi
besedilo: »Mase: $M(\mathrm{CaO}) = 40 + 16 = 56\,\text{g/mol}$, torej $m(\mathrm{CaO}) = 0{,}50\,\text{mol} \cdot 56\,\text{g/mol} = 28\,\text{g}$. $M(\mathrm{CO_2}) = 12 + 2 \cdot 16 = 44\,\text{g/mol}$, torej $m(\mathrm{CO_2}) = 0{,}50\,\text{mol} \cdot 44\,\text{g/mol} = 22\,\text{g}$.« -/
theorem primer2_masi : M CaO = 40 + 16 ∧ M CaO = 56 ∧ 0.50 * M CaO = 0.50 * 56 ∧ 0.50 * M CaO = 28 ∧ M CO2 = 12 + 2 * 16 ∧
    M CO2 = 44 ∧ 0.50 * M CO2 = 0.50 * 44 ∧ 0.50 * M CO2 = 22 := by racun

/-- Primer 2, korak 5: 28 + 22 = 50 = začetna masa; množine so enake 0,50 mol, mase pa so paroma različne.
trditev: KEM-SS-1/stehiometrija#primer2-preizkus
besedilo: »**Preverimo z zakonom o ohranitvi mase:** $28\,\text{g} + 22\,\text{g} = 50\,\text{g}$, kar je enako začetni masi. Množine vseh treh snovi so enake ($0{,}50\,\text{mol}$), mase pa ne, ker ima vsaka snov drugačno molsko maso.« -/
theorem primer2_preizkus (a b c : ℝ) (h : Ohranitev [(a, CaCO3)] [(b, CaO), (c, CO2)]) (hm : a * M CaCO3 = 50) :
    (28 + 22 : ℝ) = 50 ∧ b * M CaO + c * M CO2 = a * M CaCO3 ∧ a = 0.50 ∧ b = 0.50 ∧ c = 0.50 ∧
      b * M CaO ≠ a * M CaCO3 ∧ c * M CO2 ≠ a * M CaCO3 ∧ b * M CaO ≠ c * M CO2 := by
  obtain ⟨h1, h2⟩ := (primer2_obrazec a b c).1 h
  racun

example := primer2_preizkus 0.5 0.5 0.5 ((primer2_obrazec _ _ _).2 ⟨rfl, rfl⟩) (by norm_num [mCaCO3])

/-- Primer 2, odgovor: iz 50 g CaCO₃ nastane 28 g CaO in 22 g CO₂.
trditev: KEM-SS-1/stehiometrija#primer2-odgovor
besedilo: »nastane $28\,\text{g}$ $\mathrm{CaO}$ in $22\,\text{g}$ $\mathrm{CO_2}$.« -/
theorem primer2_odgovor (a b c : ℝ) (h : Ohranitev [(a, CaCO3)] [(b, CaO), (c, CO2)]) (hm : a * M CaCO3 = 50) :
    b * M CaO = 28 ∧ c * M CO2 = 22 := by
  obtain ⟨h1, h2⟩ := (primer2_obrazec a b c).1 h
  racun

example := primer2_odgovor 0.5 0.5 0.5 ((primer2_obrazec _ _ _).2 ⟨rfl, rfl⟩) (by norm_num [mCaCO3])

/-! ## Primer 3 -/

/-- Zgorevanje magnezija: koeficienti 2, 1, 2 so najmanjši.
trditev: KEM-SS-1/stehiometrija#enacba-magnezij
besedilo: »$$2\,\mathrm{Mg} + \mathrm{O_2} \rightarrow 2\,\mathrm{MgO}$$« -/
theorem enacba_magnezij : Urejena [(2, Mg), (1, O2)] [(2, MgO)] ∧
    ∀ a b c : ℕ, Urejena [(a, Mg), (b, O2)] [(c, MgO)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 1 * k ∧ c = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have hMg := h .Mg
    have hO := h .O
    simp [atomi, Mg, O2, MgO] at hMg hO
    exact ⟨c / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, Mg, O2, MgO] <;> ring

/-- Primer 3, obrazec: obseg reakcije je manjši od količnikov `n / ν`.
trditev: KEM-SS-1/stehiometrija#primer3-kolicnik
besedilo: »Omejitveni reaktant ima manjši količnik $\dfrac{n}{\nu}$.« -/
theorem primer3_kolicnik (a b nA nB ξ : ℝ) (ha : 0 < a) (hb : 0 < b) (hξ : IsGreatest (mozni a b nA nB) ξ) :
    ξ = min (nA / a) (nB / b) ∧ (nA - a * ξ = 0 ↔ nA / a ≤ nB / b) := by
  have h := obseg a b nA nB ξ ha hb hξ
  refine ⟨h, ?_⟩
  rw [← min_eq_left_iff, ← h, eq_div_iff ha.ne', sub_eq_zero, mul_comm, eq_comm]

example := primer3_kolicnik 2 1 3 2 1.5 (by norm_num) (by norm_num) (prica _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num))

/-- Primer 3, obrazec: iz omejitvenega A (porabi se ves) je množina produkta `n(B) = p · ξ` z `n(B)/n(A) = p/a`.
trditev: KEM-SS-1/stehiometrija#primer3-produkt-obrazec
besedilo: »Produkt računamo iz omejitvenega reaktanta: $\dfrac{n(\mathrm{B})}{n(\mathrm{A})} = \dfrac{\nu(\mathrm{B})}{\nu(\mathrm{A})}$« -/
theorem primer3_produkt_obrazec (a b p nA nB ξ : ℝ) (ha : 0 < a) (hb : 0 < b) (hA : 0 < nA) (h : nA / a < nB / b)
    (hξ : IsGreatest (mozni a b nA nB) ξ) : p * ξ / nA = p / a := by
  obtain ⟨rfl, -, -⟩ := manjsi_kolicnik a b nA nB ξ ha hb h hξ
  field_simp

example := primer3_produkt_obrazec 2 1 2 0.5 0.3125 0.25 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (prica _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num))

/-- Primer 3, obrazec: ostanek je začetna množina minus porabljena `ν · ξ` in ni negativen.
trditev: KEM-SS-1/stehiometrija#primer3-ostanek-obrazec
besedilo: »$n(\text{ostanek}) = n(\text{začetna}) - n(\text{porabljena})$« -/
theorem primer3_ostanek_obrazec (a b nA nB ξ oA oB : ℝ) (hξ : IsGreatest (mozni a b nA nB) ξ) (hA : nA = a * ξ + oA)
    (hB : nB = b * ξ + oB) : oA = nA - a * ξ ∧ oB = nB - b * ξ ∧ 0 ≤ oA ∧ 0 ≤ oB := by
  have h1 := hξ.1.1
  have h2 := hξ.1.2
  and_intros <;> linarith

example := primer3_ostanek_obrazec 2 1 0.5 0.3125 0.25 0 0.0625 (prica _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num))
  (by norm_num) (by norm_num)

/-- Primer 3, korak 1: 12 g Mg je 0,50 mol, 10 g O₂ je 0,3125 mol.
trditev: KEM-SS-1/stehiometrija#primer3-mnozini
besedilo: »**Množini reaktantov**, ker lahko primerjamo samo mole, ne grame. $n(\mathrm{Mg}) = \dfrac{12\,\text{g}}{24\,\text{g/mol}} = 0{,}50\,\text{mol}$. $M(\mathrm{O_2}) = 32\,\text{g/mol}$, zato $n(\mathrm{O_2}) = \dfrac{10\,\text{g}}{32\,\text{g/mol}} = 0{,}3125\,\text{mol}$.« -/
theorem primer3_mnozini : 12 / M Mg = 12 / 24 ∧ 12 / M Mg = 0.50 ∧ M O2 = 32 ∧ 10 / M O2 = 10 / 32 ∧ 10 / M O2 = 0.3125 := by
  racun

/-- Obseg reakcije pri 12 g magnezija in 10 g kisika.
pomozno -/
theorem p3 (ξ : ℝ) : IsGreatest (mozni 2 1 (12 / M Mg) (10 / M O2)) ξ ↔ ξ = 0.25 := by
  have h : min (12 / M Mg / 2) (10 / M O2 / 1) = (0.25 : ℝ) := by rw [mMg, mO2]; norm_num
  constructor
  · intro hξ; rw [obseg _ _ _ _ _ (by norm_num) (by norm_num) hξ, h]
  · rintro rfl; exact prica _ _ _ _ _ (by norm_num) (by norm_num) h

/-- Primer 3, korak 2: količnika sta 0,25 in 0,3125; magnezij se porabi ves, kisik ostane.
trditev: KEM-SS-1/stehiometrija#primer3-omejitveni
besedilo: »**Omejitveni reaktant.** Primerjamo $\dfrac{n}{\nu}$: za Mg je $\dfrac{0{,}50}{2} = 0{,}25$, za $\mathrm{O_2}$ je $\dfrac{0{,}3125}{1} = 0{,}3125$. Manjši količnik ima magnezij, zato je **magnezij omejitveni**, kisik pa prebitni.« -/
theorem primer3_omejitveni (ξ : ℝ) (hξ : IsGreatest (mozni 2 1 (12 / M Mg) (10 / M O2)) ξ) :
    (0.50 / 2 : ℝ) = 0.25 ∧ (0.3125 / 1 : ℝ) = 0.3125 ∧ 12 / M Mg / 2 = 0.25 ∧ 10 / M O2 / 1 = 0.3125 ∧
      12 / M Mg / 2 < 10 / M O2 / 1 ∧ 12 / M Mg - 2 * ξ = 0 ∧ 0 < 10 / M O2 - 1 * ξ := by
  have h := (p3 ξ).1 hξ
  racun

example := primer3_omejitveni 0.25 ((p3 _).2 rfl)

/-- Primer 3, korak 3: 0,50 mol MgO, to je 20 g.
trditev: KEM-SS-1/stehiometrija#primer3-produkt
besedilo: »**Produkt iz omejitvenega reaktanta**, ker se reakcija ustavi, ko ga zmanjka. $\mathrm{Mg} : \mathrm{MgO} = 2 : 2$, torej $n(\mathrm{MgO}) = 0{,}50\,\text{mol}$. $M(\mathrm{MgO}) = 24 + 16 = 40\,\text{g/mol}$, zato $m(\mathrm{MgO}) = 0{,}50 \cdot 40 = 20\,\text{g}$.« -/
theorem primer3_produkt (ξ : ℝ) (hξ : IsGreatest (mozni 2 1 (12 / M Mg) (10 / M O2)) ξ) :
    2 * ξ = 0.50 ∧ M MgO = 24 + 16 ∧ M MgO = 40 ∧ 2 * ξ * M MgO = 0.50 * 40 ∧ 2 * ξ * M MgO = 20 := by
  have h := (p3 ξ).1 hξ
  racun

example := primer3_produkt 0.25 ((p3 _).2 rfl)

/-- Primer 3, korak 4: iz ohranitve atomov se pri 0,50 mol Mg porabi 0,25 mol O₂.
trditev: KEM-SS-1/stehiometrija#primer3-porabljeni
besedilo: »**Porabljeni kisik.** $\mathrm{Mg} : \mathrm{O_2} = 2 : 1$, zato se porabi $n(\mathrm{O_2}) = 0{,}25\,\text{mol}$.« -/
theorem primer3_porabljeni (a b c : ℝ) (h : Ohranitev [(a, Mg), (b, O2)] [(c, MgO)]) (ha : a = 0.50) :
    a = 2 * b ∧ b = 0.25 := by
  obtain ⟨h1, h2⟩ := (oh_magnezij a b c).1 h
  racun

example := primer3_porabljeni 0.5 0.25 0.5 ((oh_magnezij _ _ _).2 (by norm_num)) (by norm_num)

/-- Primer 3, korak 5: ostane 0,0625 mol kisika, to je 2,0 g.
trditev: KEM-SS-1/stehiometrija#primer3-ostanek
besedilo: »**Ostanek kisika.** $0{,}3125 - 0{,}25 = 0{,}0625\,\text{mol}$, kar je $m = 0{,}0625 \cdot 32 = 2{,}0\,\text{g}$.« -/
theorem primer3_ostanek (ξ : ℝ) (hξ : IsGreatest (mozni 2 1 (12 / M Mg) (10 / M O2)) ξ) :
    10 / M O2 - 1 * ξ = 0.3125 - 0.25 ∧ 10 / M O2 - 1 * ξ = 0.0625 ∧ (10 / M O2 - 1 * ξ) * M O2 = 0.0625 * 32 ∧
      (10 / M O2 - 1 * ξ) * M O2 = 2.0 := by
  have h := (p3 ξ).1 hξ
  racun

example := primer3_ostanek 0.25 ((p3 _).2 rfl)

/-- Primer 3, korak 6: masa pred reakcijo in po njej je 22 g.
trditev: KEM-SS-1/stehiometrija#primer3-preizkus
besedilo: »**Preverimo:** pred reakcijo $12 + 10 = 22\,\text{g}$, po reakciji $20\,\text{g}$ $\mathrm{MgO}$ in $2\,\text{g}$ $\mathrm{O_2}$, skupaj $22\,\text{g}$.« -/
theorem primer3_preizkus (ξ : ℝ) (hξ : IsGreatest (mozni 2 1 (12 / M Mg) (10 / M O2)) ξ) :
    (12 + 10 : ℝ) = 22 ∧ 2 * ξ * M MgO = 20 ∧ (10 / M O2 - 1 * ξ) * M O2 = 2 ∧
      2 * ξ * M MgO + (10 / M O2 - 1 * ξ) * M O2 = 22 := by
  have h := (p3 ξ).1 hξ
  racun

example := primer3_preizkus 0.25 ((p3 _).2 rfl)

/-- Primer 3, odgovor: 20 g MgO, ostane 2,0 g kisika.
trditev: KEM-SS-1/stehiometrija#primer3-odgovor
besedilo: »nastane $20\,\text{g}$ $\mathrm{MgO}$, ostane $2{,}0\,\text{g}$ kisika.« -/
theorem primer3_odgovor (ξ : ℝ) (hξ : IsGreatest (mozni 2 1 (12 / M Mg) (10 / M O2)) ξ) :
    2 * ξ * M MgO = 20 ∧ (10 / M O2 - 1 * ξ) * M O2 = 2.0 := by
  have h := (p3 ξ).1 hξ
  racun

example := primer3_odgovor 0.25 ((p3 _).2 rfl)

/-! ## Primer 4 -/

/-- Primer 4, obrazec: iz ohranitve atomov Na in Cl je `n(NaCl)/n(Na) = 2/2`; `n = m/M` in `m = n · M` sta ista zveza.
trditev: KEM-SS-1/stehiometrija#primer4-obrazec
besedilo: »$n = \dfrac{m}{M}$, $\dfrac{n(\mathrm{NaCl})}{n(\mathrm{Na})} = \dfrac{2}{2}$, $m = n \cdot M$« -/
theorem primer4_obrazec (a b c m M : ℝ) (h : Ohranitev [(a, Na), (b, Cl2)] [(c, NaCl)]) (ha : a ≠ 0) (hM : 0 < M) :
    c / a = 2 / 2 ∧ (a = m / M ↔ m = a * M) := by
  obtain ⟨h1, h2⟩ := (oh_sol a b c).1 h
  exact ⟨by rw [← h1, div_self ha, div_self two_ne_zero], obrazec_masa a m M hM⟩

example := primer4_obrazec 0.2 0.1 0.2 4.6 23 ((oh_sol _ _ _).2 (by norm_num)) (by norm_num) (by norm_num)

/-- Primer 4, korak 1: klora je v prebitku (več kot 0,10 mol), zato je obseg določen z natrijem.
trditev: KEM-SS-1/stehiometrija#primer4-omejitveni
besedilo: »Klor je v prebitku, zato je natrij omejitveni in računamo iz njega.« -/
theorem primer4_omejitveni (nCl ξ : ℝ) (h : 0.10 < nCl) (hξ : IsGreatest (mozni 2 1 (4.6 / M Na) nCl) ξ) :
    ξ = 4.6 / M Na / 2 ∧ 4.6 / M Na - 2 * ξ = 0 ∧ 0 < nCl - 1 * ξ :=
  manjsi_kolicnik 2 1 _ nCl ξ (by norm_num) (by norm_num) (by rw [mNa]; norm_num at h ⊢; linarith) hξ

example := primer4_omejitveni 1 0.1 (by norm_num) (prica _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num [mNa]))

/-- Primer 4, korak 2: 4,6 g Na je 0,20 mol.
trditev: KEM-SS-1/stehiometrija#primer4-mnozina
besedilo: »Maso pretvorimo v množino: $n(\mathrm{Na}) = \dfrac{4{,}6\,\text{g}}{23\,\text{g/mol}} = 0{,}20\,\text{mol}$.« -/
theorem primer4_mnozina (a : ℝ) (hm : a * M Na = 4.6) : a = 4.6 / 23 ∧ a = 0.20 := by racun

example := primer4_mnozina 0.2 (by norm_num [mNa])

/-- Primer 4, korak 3: iz 0,20 mol Na nastane 0,20 mol NaCl.
trditev: KEM-SS-1/stehiometrija#primer4-razmerje
besedilo: »Razmerje $\mathrm{Na} : \mathrm{NaCl} = 2 : 2$, zato je $n(\mathrm{NaCl}) = 0{,}20\,\text{mol}$.« -/
theorem primer4_razmerje (a b c : ℝ) (h : Ohranitev [(a, Na), (b, Cl2)] [(c, NaCl)]) (ha : a = 0.20) :
    c = a * (2 / 2) ∧ c = 0.20 := by
  obtain ⟨h1, h2⟩ := (oh_sol a b c).1 h
  racun

example := primer4_razmerje 0.2 0.1 0.2 ((oh_sol _ _ _).2 (by norm_num)) (by norm_num)

/-- Primer 4: 11,7 g NaCl; porabi se 0,10 mol (7,1 g) klora in 4,6 + 7,1 = 11,7.
trditev: KEM-SS-1/stehiometrija#primer4-masa
besedilo: »$M(\mathrm{NaCl}) = 23 + 35{,}5 = 58{,}5\,\text{g/mol}$, zato $m(\mathrm{NaCl}) = 0{,}20\,\text{mol} \cdot 58{,}5\,\text{g/mol} = 11{,}7\,\text{g}$. Preverba: porabi se $0{,}10\,\text{mol}$ $\mathrm{Cl_2}$ ($7{,}1\,\text{g}$), in $4{,}6\,\text{g} + 7{,}1\,\text{g} = 11{,}7\,\text{g}$.« -/
theorem primer4_masa (a b c : ℝ) (h : Ohranitev [(a, Na), (b, Cl2)] [(c, NaCl)]) (hm : a * M Na = 4.6) :
    M NaCl = 23 + 35.5 ∧ M NaCl = 58.5 ∧ c * M NaCl = 0.20 * 58.5 ∧ c * M NaCl = 11.7 ∧ b = 0.10 ∧ b * M Cl2 = 7.1 ∧
      (4.6 + 7.1 : ℝ) = 11.7 := by
  obtain ⟨h1, h2⟩ := (oh_sol a b c).1 h
  racun

example := primer4_masa 0.2 0.1 0.2 ((oh_sol _ _ _).2 (by norm_num)) (by norm_num [mNa])

/-! ## Pogoste napake -/

/-- Iz 200 g CaCO₃ ne nastane 200 g CaO; množini sta enaki, masa CaO pa je manjša, ker je mol CaO lažji.
trditev: KEM-SS-1/stehiometrija#napaka-mase
besedilo: »Razmerje velja za mole, en mol $\mathrm{CaO}$ pa je lažji od mola $\mathrm{CaCO_3}$.« -/
theorem napaka_mase (a b c : ℝ) (h : Ohranitev [(a, CaCO3)] [(b, CaO), (c, CO2)]) (hm : a * M CaCO3 = 200) :
    b = a ∧ M CaO < M CaCO3 ∧ b * M CaO = 112 ∧ b * M CaO ≠ 200 := by
  obtain ⟨h1, h2⟩ := (primer2_obrazec a b c).1 h
  racun

example := napaka_mase 2 2 2 ((primer2_obrazec _ _ _).2 ⟨rfl, rfl⟩) (by norm_num [mCaCO3])

/-- 3 mol vodika: pravi faktor je 2/2, nastanejo 3 mol vode in ne 3 · 2 = 6 mol.
trditev: KEM-SS-1/stehiometrija#napaka-koeficient
besedilo: »Šteje *razmerje* koeficientov iskane in znane snovi, ne en sam koeficient. Popravek: pomnoži z $\dfrac{\nu(\mathrm{B})}{\nu(\mathrm{A})} = \dfrac{2}{2}$, nastanejo $3\,\text{mol}$.« -/
theorem napaka_koeficient (a b c : ℝ) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) (ha : a = 3) :
    c = a * (2 / 2) ∧ c = 3 ∧ c ≠ 3 * 2 := by
  obtain ⟨h1, h2⟩ := (oh_voda a b c).1 h
  racun

example := napaka_koeficient 3 1.5 3 ((oh_voda _ _ _).2 (by norm_num)) rfl

/-- Pri 4 mol Na in 3 mol Cl₂ je klora manj, a se prej porabi natrij, ker je 4/2 < 3/1.
trditev: KEM-SS-1/stehiometrija#napaka-manjsa-mnozina
besedilo: »Ker natrija potrebujemo dvakrat več, se porabi prej. Popravek: primerjaj količnika $\dfrac{n}{\nu}$, ne samih mas ali množin.« -/
theorem napaka_manjsa_mnozina (ξ : ℝ) (hξ : IsGreatest (mozni 2 1 4 3) ξ) :
    (3 : ℝ) < 4 ∧ (4 / 2 : ℝ) < 3 / 1 ∧ 4 - 2 * ξ = 0 ∧ 0 < 3 - 1 * ξ := by
  obtain ⟨h, -, -⟩ := manjsi_kolicnik 2 1 4 3 ξ (by norm_num) (by norm_num) (by norm_num) hξ
  racun

example := napaka_manjsa_mnozina 2 (prica _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num))

/-- Iz vsega kisika primera 3 bi dobili 0,625 mol (25 g) MgO, za kar bi rabili 0,625 mol Mg, imamo pa le 0,50 mol.
trditev: KEM-SS-1/stehiometrija#napaka-prebitni
besedilo: »Če v primeru 3 računaš $\mathrm{MgO}$ iz kisika, dobiš $0{,}625\,\text{mol}$ $\mathrm{MgO}$ ($25\,\text{g}$), čeprav magnezija za to ni dovolj. Popravek: količino produkta določa omejitveni reaktant.« -/
theorem napaka_prebitni (a b c : ℝ) (h : Ohranitev [(a, Mg), (b, O2)] [(c, MgO)]) (hb : b = 10 / M O2) :
    c = 0.625 ∧ c * M MgO = 25 ∧ 12 / M Mg < a := by
  obtain ⟨h1, h2⟩ := (oh_magnezij a b c).1 h
  racun

example := napaka_prebitni 0.625 0.3125 0.625 ((oh_magnezij _ _ _).2 (by norm_num)) (by norm_num [mO2])

/-- Molski masi dvoatomnih molekul: O₂ 32 (in ne 16), H₂ 2.
trditev: KEM-SS-1/stehiometrija#napaka-molska
besedilo: »Pri $\mathrm{O_2}$ je $32\,\text{g/mol}$, ne $16\,\text{g/mol}$, ker ima molekula dva atoma. Pri $\mathrm{H_2}$ je $2\,\text{g/mol}$.« -/
theorem napaka_molska : M O2 = 32 ∧ M O2 ≠ 16 ∧ M O2 = 2 * Ar .O ∧ O2 .O = 2 ∧ M H2 = 2 := by
  refine ⟨mO2, by rw [mO2]; norm_num, by rw [mO2]; norm_num [Ar], rfl, mH2⟩

/-! ## Povzetek -/

/-- Omejitveni reaktant ima najmanjši `n/ν`, produkta (koeficient `p`) nastane `p · min(n/ν)`.
trditev: KEM-SS-1/stehiometrija#povzetek-omejitveni
besedilo: »Omejitveni reaktant ima najmanjši količnik $n/\nu$ in določa količino produkta.« -/
theorem povzetek_omejitveni (a b p nA nB ξ : ℝ) (ha : 0 < a) (hb : 0 < b) (hξ : IsGreatest (mozni a b nA nB) ξ) :
    p * ξ = p * min (nA / a) (nB / b) := by rw [obseg a b nA nB ξ ha hb hξ]

example := povzetek_omejitveni 2 1 2 3 2 1.5 (by norm_num) (by norm_num) (prica _ _ _ _ _ (by norm_num) (by norm_num)
  (by norm_num))

/-- Prebitni reaktant B: ostanek `nB - b ξ` je pozitiven.
trditev: KEM-SS-1/stehiometrija#povzetek-prebitni
besedilo: »Prebitni reaktant se ne porabi do konca. Ostanek je začetna množina minus porabljena.« -/
theorem povzetek_prebitni (a b nA nB ξ o : ℝ) (ha : 0 < a) (hb : 0 < b) (h : nA / a < nB / b)
    (hξ : IsGreatest (mozni a b nA nB) ξ) (ho : b * ξ + o = nB) : o = nB - b * ξ ∧ 0 < o := by
  have := (manjsi_kolicnik a b nA nB ξ ha hb h hξ).2.2
  constructor <;> linarith

example := povzetek_prebitni 2 1 3 2 1.5 0.5 (by norm_num) (by norm_num) (by norm_num)
  (prica _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num)) (by norm_num)

/-- Masa porabljenih reaktantov in ostanka je enaka masi produktov in ostanka.
trditev: KEM-SS-1/stehiometrija#povzetek-masa
besedilo: »Preveri z ohranitvijo mase: masa reaktantov (porabljenih in ostanka) je enaka masi produktov (in ostanka).« -/
theorem povzetek_masa (porabljeni produkti ostanek : List (ℝ × Snov)) (h : Ohranitev porabljeni produkti) :
    masa (porabljeni ++ ostanek) = masa (produkti ++ ostanek) := (ohranitev_mase _ _ _ h).2

example := povzetek_masa [(0.5, Mg), (0.25, O2)] [(0.5, MgO)] [(0.0625, O2)] ((oh_magnezij _ _ _).2 (by norm_num))

/-! ## Drugače -/

/-- 4 atomi Mg in 4 molekule O₂: največ 2 molekuli O₂ reagirata, nastanejo 4 MgO, ostaneta 2 molekuli O₂, Mg nič.
trditev: KEM-SS-1/stehiometrija#slika
besedilo: »S 4 atomi Mg lahko tvorimo samo 2 para, zato reagirata le 2 molekuli $\mathrm{O_2}$. Nastanejo 4 enote MgO, ostaneta pa 2 molekuli $\mathrm{O_2}$. Magnezij je tu omejitveni, kisik prebitni, čeprav smo na začetku imeli enako število delcev obeh.« -/
theorem slika : IsGreatest {k : ℕ | 2 * k ≤ 4 ∧ 1 * k ≤ 4} 2 ∧ Urejena [(2 * 2, Mg), (1 * 2, O2)] [(4, MgO)] ∧
    4 - 1 * 2 = 2 ∧ 4 - 2 * 2 = 0 := by
  refine ⟨⟨by simp, fun k hk => ?_⟩, by intro e; cases e <;> rfl, rfl, rfl⟩
  have := hk.1; omega

/-- Vsaka molekula O₂ porabi dva atoma Mg in da dve enoti MgO.
trditev: KEM-SS-1/stehiometrija#slika-molekula
besedilo: »vsaka molekula $\mathrm{O_2}$ »poje« dva atoma Mg in naredi dve enoti MgO.« -/
theorem slika_molekula (a c : ℕ) : Urejena [(a, Mg), (1, O2)] [(c, MgO)] ↔ a = 2 ∧ c = 2 := by
  constructor
  · intro h
    have h1 := h .Mg
    have h2 := h .O
    simp [atomi, Mg, O2, MgO] at h1 h2
    omega
  · rintro ⟨rfl, rfl⟩ e; cases e <;> rfl

/-- Iz 7 rezin kruha (po 2 na sendvič) so največ 3 celi sendviči.
trditev: KEM-SS-1/stehiometrija#sendvic-kruh
besedilo: »Iz kruha: $7 / 2 = 3{,}5$, torej 3 cele sendviče.« -/
theorem sendvic_kruh : (7 / 2 : ℝ) = 3.5 ∧ IsGreatest {s : ℕ | 2 * s ≤ 7} 3 := by
  refine ⟨by norm_num, by simp, fun s (hs : 2 * s ≤ 7) => by omega⟩

/-- Iz 5 rezin sira je največ 5 sendvičev.
trditev: KEM-SS-1/stehiometrija#sendvic-sir
besedilo: »Iz sira: $5 / 1 = 5$ sendvičev.« -/
theorem sendvic_sir : 5 / 1 = 5 ∧ IsGreatest {s : ℕ | 1 * s ≤ 5} 5 := by
  refine ⟨rfl, by simp, fun s (hs : 1 * s ≤ 5) => by omega⟩

/-- Oboje hkrati: 3 sendviči, porabimo 6 rezin kruha in 3 rezine sira, ostaneta 1 in 2.
trditev: KEM-SS-1/stehiometrija#sendvic-skupaj
besedilo: »Manjše število določa rezultat. Kruh je omejitveni »reaktant«, zato naredimo 3 sendviče. Porabimo 6 rezin kruha in 3 rezine sira. Ostane 1 rezina kruha in 2 rezini sira. Sir je torej prebitni »reaktant«.« -/
theorem sendvic_skupaj (s : ℕ) (h : IsGreatest {s : ℕ | 2 * s ≤ 7 ∧ 1 * s ≤ 5} s) :
    s = 3 ∧ 2 * s = 6 ∧ 1 * s = 3 ∧ 7 - 2 * s = 1 ∧ 5 - 1 * s = 2 := by
  have h3 : IsGreatest {s : ℕ | 2 * s ≤ 7 ∧ 1 * s ≤ 5} 3 := ⟨by simp, fun k hk => by have := hk.1; omega⟩
  obtain rfl := h.unique h3
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

example := sendvic_skupaj 3 ⟨by simp, fun k hk => by have := hk.1; omega⟩

/-- Sinteza amoniaka N₂ + 3 H₂ → 2 NH₃ je urejena.
pomozno -/
theorem amonijak_urejena : Urejena [(1, N2), (3, H2)] [(2, NH3)] := by intro e; cases e <;> rfl

/-- Preglednica: dušik 2 mol, koeficient 1, količnik 2.
trditev: KEM-SS-1/stehiometrija#amonijak-dusik
besedilo: »| $\mathrm{N_2}$ | 2 | 1 | 2 |« -/
theorem amonijak_dusik (q : ℝ) (h : 1 * q = 2) : Urejena [(1, N2), (3, H2)] [(2, NH3)] ∧ q = 2 / 1 ∧ q = 2 :=
  ⟨amonijak_urejena, by linarith, by linarith⟩

example := amonijak_dusik 2 (by norm_num)

/-- Preglednica: vodik 3 mol, koeficient 3, količnik 1.
trditev: KEM-SS-1/stehiometrija#amonijak-vodik
besedilo: »| $\mathrm{H_2}$ | 3 | 3 | 1 |« -/
theorem amonijak_vodik (q : ℝ) (h : 3 * q = 3) : Urejena [(1, N2), (3, H2)] [(2, NH3)] ∧ q = 3 / 3 ∧ q = 1 :=
  ⟨amonijak_urejena, by linarith, by linarith⟩

example := amonijak_vodik 1 (by norm_num)

/-- Obseg sinteze amoniaka iz 2 mol N₂ in 3 mol H₂.
pomozno -/
theorem am (ξ : ℝ) : IsGreatest (mozni 1 3 2 3) ξ ↔ ξ = 1 := by
  have h : min ((2 : ℝ) / 1) (3 / 3) = 1 := by norm_num
  constructor
  · intro hξ; rw [obseg _ _ _ _ _ (by norm_num) (by norm_num) hξ, h]
  · rintro rfl; exact prica _ _ _ _ _ (by norm_num) (by norm_num) h

/-- Korak 2: vodik ima manjši količnik in se porabi ves, dušik ostane.
trditev: KEM-SS-1/stehiometrija#amonijak-omejitveni
besedilo: »Manjši količnik ima $\mathrm{H_2}$, torej je omejitveni.« -/
theorem amonijak_omejitveni (ξ : ℝ) (hξ : IsGreatest (mozni 1 3 2 3) ξ) :
    Urejena [(1, N2), (3, H2)] [(2, NH3)] ∧ (3 / 3 : ℝ) < 2 / 1 ∧ 3 - 3 * ξ = 0 ∧ 0 < 2 - 1 * ξ := by
  have h := (am ξ).1 hξ
  exact ⟨amonijak_urejena, by racun⟩

example := amonijak_omejitveni 1 ((am _).2 rfl)

/-- Korak 3: amoniaka nastaneta 2 mol.
trditev: KEM-SS-1/stehiometrija#amonijak-produkt
besedilo: »Iz njega izračunamo produkt: $n(\mathrm{NH_3}) = 3 \cdot \dfrac{2}{3} = 2\,\text{mol}$.« -/
theorem amonijak_produkt (ξ : ℝ) (hξ : IsGreatest (mozni 1 3 2 3) ξ) :
    Urejena [(1, N2), (3, H2)] [(2, NH3)] ∧ 2 * ξ = 3 * (2 / 3) ∧ 2 * ξ = 2 := by
  have h := (am ξ).1 hξ
  exact ⟨amonijak_urejena, by racun⟩

example := amonijak_produkt 1 ((am _).2 rfl)

/-- Korak 4: porabi se 1 mol dušika, ostane 1 mol.
trditev: KEM-SS-1/stehiometrija#amonijak-ostanek
besedilo: »Porabljeni $\mathrm{N_2}$: $3 \cdot \dfrac{1}{3} = 1\,\text{mol}$. Ostane $2 - 1 = 1\,\text{mol}$ $\mathrm{N_2}$.« -/
theorem amonijak_ostanek (ξ : ℝ) (hξ : IsGreatest (mozni 1 3 2 3) ξ) :
    Urejena [(1, N2), (3, H2)] [(2, NH3)] ∧ 1 * ξ = 3 * (1 / 3) ∧ 1 * ξ = 1 ∧ 2 - 1 * ξ = 2 - 1 ∧ 2 - 1 * ξ = 1 := by
  have h := (am ξ).1 hξ
  exact ⟨amonijak_urejena, by racun⟩

example := amonijak_ostanek 1 ((am _).2 rfl)

/-- Preglednica pred in po, vrstica sprememb: -1, -3, +2.
trditev: KEM-SS-1/stehiometrija#amonijak-sprememba
besedilo: »| sprememba | $-1$ | $-3$ | $+2$ |« -/
theorem amonijak_sprememba (ξ : ℝ) (hξ : IsGreatest (mozni 1 3 2 3) ξ) :
    Urejena [(1, N2), (3, H2)] [(2, NH3)] ∧ -(1 * ξ) = -1 ∧ -(3 * ξ) = -3 ∧ 2 * ξ = 2 := by
  have h := (am ξ).1 hξ
  exact ⟨amonijak_urejena, by racun⟩

example := amonijak_sprememba 1 ((am _).2 rfl)

/-- Množina je sorazmerna s številom delcev `N = n · N_A`; `R` ponovitev enačbe porabi `ν(A) R` delcev A in da `ν(B) R` delcev B.
trditev: KEM-SS-1/stehiometrija#razmerje-delcev
besedilo: »$$\frac{N(\mathrm{B})}{N(\mathrm{A})} = \frac{\nu(\mathrm{B})}{\nu(\mathrm{A})} \;\Rightarrow\; \frac{n(\mathrm{B})}{n(\mathrm{A})} = \frac{\nu(\mathrm{B})}{\nu(\mathrm{A})}$$« -/
theorem razmerje_delcev (NA nA nB νA νB : ℝ) (h : 0 < NA) (hr : nB * NA / (nA * NA) = νB / νA) : nB / nA = νB / νA := by
  rwa [mul_div_mul_right _ _ h.ne'] at hr

example := razmerje_delcev (6.022 * 10 ^ 23) 2 1 2 1 (by norm_num) (by norm_num)

/-- Na vsakih `ν(A)` delcev A nastane `ν(B)` delcev B (`R` ponovitev): razmerje delcev in razmerje množin sta `ν(B) : ν(A)`.
trditev: KEM-SS-1/stehiometrija#zakaj-koeficienti
besedilo: »Enačba pove, da na vsakih $\nu(\mathrm{A})$ delcev snovi A nastane $\nu(\mathrm{B})$ delcev snovi B. Če se razmerje delcev ohranja, se ohranja tudi razmerje množin:« -/
theorem zakaj_koeficienti (NA nA nB : ℝ) (R νA νB : ℕ) (h : 0 < NA) (hR : 0 < R) (hA : nA * NA = νA * R)
    (hB : nB * NA = νB * R) : nB * NA / (nA * NA) = νB / νA ∧ nB / nA = νB / νA := by
  have hR' : (R : ℝ) ≠ 0 := by positivity
  have h1 : nB * NA / (nA * NA) = νB / νA := by rw [hA, hB, mul_div_mul_right _ _ hR']
  exact ⟨h1, razmerje_delcev NA nA nB νA νB h h1⟩

example := zakaj_koeficienti 6 2 1 6 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Masa iskane snovi iz mase znane: `n(A) = m(A)/M(A)`, razmerje koeficientov, `n(B) = m(B)/M(B)`.
trditev: KEM-SS-1/stehiometrija#ena-formula
besedilo: »$$m(\mathrm{B}) = \frac{m(\mathrm{A})}{M(\mathrm{A})} \cdot \frac{\nu(\mathrm{B})}{\nu(\mathrm{A})} \cdot M(\mathrm{B})$$« -/
theorem ena_formula (mA mB MA MB nA nB νA νB : ℝ) (hB : 0 < MB) (hn : nA ≠ 0) (h1 : nA = mA / MA)
    (h2 : nB = mB / MB) (hr : nB / nA = νB / νA) : mB = mA / MA * (νB / νA) * MB := by
  rw [(obrazec_masa nB mB MB hB).1 h2, (obrazec_razmerje nA nB νA νB hn).1 hr, h1]

example := ena_formula 4 36 2 18 2 2 2 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Preizkus formule na primeru 1: 4,0/2 · 2/2 · 18 = 36.
trditev: KEM-SS-1/stehiometrija#ena-formula-preizkus
besedilo: »Preizkus na primeru 1: $m(\mathrm{H_2O}) = \dfrac{4{,}0}{2} \cdot \dfrac{2}{2} \cdot 18 = 36\,\text{g}$, kar se ujema.« -/
theorem ena_formula_preizkus : 4.0 / M H2 * (2 / 2) * M H2O = 4.0 / 2 * (2 / 2) * 18 ∧ 4.0 / M H2 * (2 / 2) * M H2O = 36 := by
  racun

/-! ## Preveri se -/

/-- 2 g vodika reagirata s 16 g kisika in ne z 1 g; mola vodika in kisika nimata enake mase.
trditev: KEM-SS-1/stehiometrija#kviz-mase
besedilo: »Koeficienti veljajo za delce oziroma mole. $2\,\text{g}$ vodika ne reagirata z $1\,\text{g}$ kisika, ker imajo moli različnih snovi različne mase.« -/
theorem kviz_mase (a b c : ℝ) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) (hm : a * M H2 = 2) :
    b * M O2 ≠ 1 ∧ M H2 ≠ M O2 := by
  have := dva_grama_vodika a b c h hm
  exact ⟨this.2.2.2.2, by rw [mH2, mO2]; norm_num⟩

example := kviz_mase 1 0.5 1 ((oh_voda _ _ _).2 (by norm_num)) (by norm_num [mH2])

/-- Razmerje delcev je enako razmerju množin (`N = n · N_A`), pri vodi 2 : 1 : 2.
trditev: KEM-SS-1/stehiometrija#kviz-razmerje
besedilo: »Koeficienti povedo razmerje števila delcev, zato tudi razmerje množin: pri $2\,\mathrm{H_2} + \mathrm{O_2} \rightarrow 2\,\mathrm{H_2O}$ je to $2 : 1 : 2$.« -/
theorem kviz_razmerje (NA a b c : ℝ) (hN : 0 < NA) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) (hb : 0 < b) :
    a / b = 2 / 1 ∧ c / b = 2 / 1 ∧ a * NA / (b * NA) = a / b ∧ c * NA / (b * NA) = c / b := by
  obtain ⟨h1, h2⟩ := (oh_voda a b c).1 h
  refine ⟨?_, ?_, mul_div_mul_right _ _ hN.ne', mul_div_mul_right _ _ hN.ne'⟩ <;>
    rw [div_eq_div_iff hb.ne' one_ne_zero] <;> linarith

example := kviz_razmerje 6 2 1 2 (by norm_num) ((oh_voda _ _ _).2 (by norm_num)) (by norm_num)

/-- 1,5 mol je množina kisika, porabljenega s 3 mol vodika; vode je toliko kot vodika.
trditev: KEM-SS-1/stehiometrija#kviz-voda-kisik
besedilo: »To je množina porabljenega kisika (razmerje $2 : 1$). Za vodo velja razmerje $\mathrm{H_2} : \mathrm{H_2O} = 2 : 2$.« -/
theorem kviz_voda_kisik (a b c : ℝ) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) (ha : a = 3) :
    b = 1.5 ∧ a = 2 * b ∧ c = a * (2 / 2) := by
  obtain ⟨h1, h2⟩ := (oh_voda a b c).1 h
  racun

example := kviz_voda_kisik 3 1.5 3 ((oh_voda _ _ _).2 (by norm_num)) rfl

/-- 6 mol je 3 · 2; pravi faktor je 2/2 = 1.
trditev: KEM-SS-1/stehiometrija#kviz-voda-faktor
besedilo: »Pomnožil si s koeficientom vode $2$. Upoštevati moraš razmerje $\dfrac{\nu(\mathrm{H_2O})}{\nu(\mathrm{H_2})} = \dfrac{2}{2} = 1$.« -/
theorem kviz_voda_faktor (a b c : ℝ) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) (ha : a = 3) :
    (3 * 2 : ℝ) = 6 ∧ (2 / 2 : ℝ) = 1 ∧ c = a * (2 / 2) ∧ c ≠ 6 := by
  obtain ⟨h1, h2⟩ := (oh_voda a b c).1 h
  racun

example := kviz_voda_faktor 3 1.5 3 ((oh_voda _ _ _).2 (by norm_num)) rfl

/-- Vodik in voda sta v razmerju 1 : 1, nastanejo 3 mol vode; 1,5 mol je kisika.
trditev: KEM-SS-1/stehiometrija#kviz-voda
besedilo: »Razmerje $\mathrm{H_2} : \mathrm{H_2O}$ je $2 : 2$, torej $1 : 1$, zato nastane enako število molov vode, $3\,\text{mol}$. Odgovor $1{,}5\,\text{mol}$ je razmerje z $\mathrm{O_2}$, ne z vodo.« -/
theorem kviz_voda (a b c : ℝ) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) (ha : a = 3) :
    c = a ∧ c = 3 ∧ b = 1.5 := by
  obtain ⟨h1, h2⟩ := (oh_voda a b c).1 h
  racun

example := kviz_voda 3 1.5 3 ((oh_voda _ _ _).2 (by norm_num)) rfl

/-- Klora je po množini manj, količnika pa sta 4/2 = 2 in 3/1 = 3.
trditev: KEM-SS-1/stehiometrija#kviz-natrij-kolicnika
besedilo: »Izbral si reaktant z manjšo množino. Natrija pa reakcija potrebuje dvakrat več, zato primerjaj $\dfrac{n}{\nu}$: $\dfrac{4}{2} = 2$ in $\dfrac{3}{1} = 3$.« -/
theorem kviz_natrij_kolicnika : (3 : ℝ) < 4 ∧ (4 / 2 : ℝ) = 2 ∧ (3 / 1 : ℝ) = 3 ∧ (2 : ℝ) < 3 := by norm_num

/-- 4 mol Na porabijo 2 mol Cl₂ (in ne 1 mol), od 3 mol ostane 1 mol.
trditev: KEM-SS-1/stehiometrija#kviz-natrij-poraba
besedilo: »Upošteval si, da $4\,\text{mol}$ Na porabijo $1\,\text{mol}$ $\mathrm{Cl_2}$. Po razmerju $2 : 1$ porabijo $2\,\text{mol}$ $\mathrm{Cl_2}$, zato ostane $1\,\text{mol}$.« -/
theorem kviz_natrij_poraba (a b c : ℝ) (h : Ohranitev [(a, Na), (b, Cl2)] [(c, NaCl)]) (ha : a = 4) :
    b = 2 ∧ b ≠ 1 ∧ 3 - b = 1 ∧ (3 - 1 : ℝ) = 2 := by
  obtain ⟨h1, h2⟩ := (oh_sol a b c).1 h
  racun

example := kviz_natrij_poraba 4 2 4 ((oh_sol _ _ _).2 (by norm_num)) rfl

/-- Natrij (4/2 = 2) ima manjši količnik kot klor (3/1 = 3) in se porabi; klora se porabita 2 mol, ostane 1 mol.
trditev: KEM-SS-1/stehiometrija#kviz-natrij
besedilo: »$n/\nu$: za Na $4/2 = 2$, za $\mathrm{Cl_2}$ $3/1 = 3$. Manjši količnik ima Na, ki je omejitveni. Porabita se $2\,\text{mol}$ $\mathrm{Cl_2}$, ostane $3 - 2 = 1\,\text{mol}$.« -/
theorem kviz_natrij (ξ : ℝ) (hξ : IsGreatest (mozni 2 1 4 3) ξ) :
    (4 / 2 : ℝ) = 2 ∧ (3 / 1 : ℝ) = 3 ∧ 4 - 2 * ξ = 0 ∧ 1 * ξ = 2 ∧ 3 - 1 * ξ = 3 - 2 ∧ 3 - 1 * ξ = 1 := by
  obtain ⟨h, -, -⟩ := manjsi_kolicnik 2 1 4 3 ξ (by norm_num) (by norm_num) (by norm_num) hξ
  racun

example := kviz_natrij 2 (prica _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num))

/-- Po 10 g Mg in O₂ nista enaki množini, in tudi razmerje 2 : 1 ne velja za grame.
trditev: KEM-SS-1/stehiometrija#kviz-enaki-masi
besedilo: »Enake mase niso enake množine. Razmerje $2 : 1$ velja za mole, ne za grame.« -/
theorem kviz_enaki_masi (a b c : ℝ) (h : Ohranitev [(a, Mg), (b, O2)] [(c, MgO)]) (hb : 0 < b) :
    10 / M Mg ≠ 10 / M O2 ∧ a = 2 * b ∧ a * M Mg ≠ 2 * (b * M O2) ∧ a * M Mg ≠ b * M O2 := by
  obtain ⟨h1, h2⟩ := (oh_magnezij a b c).1 h
  racun

example := kviz_enaki_masi 2 1 2 ((oh_magnezij _ _ _).2 (by norm_num)) (by norm_num)

/-- Magnezija (koeficient 2) se porabi dvakrat toliko kot kisika; 0,42 mol ga zato zmanjka prej.
trditev: KEM-SS-1/stehiometrija#kviz-vecji-koeficient
besedilo: »Večji koeficient pomeni, da magnezija reakcija *porabi* več, zato ga prej zmanjka.« -/
theorem kviz_vecji_koeficient (ξ : ℝ) (hξ : IsGreatest (mozni 2 1 (10 / M Mg) (10 / M O2)) ξ) :
    2 * ξ = 2 * (1 * ξ) ∧ 10 / M Mg - 2 * ξ = 0 ∧ 0 < 10 / M O2 - 1 * ξ := by
  obtain ⟨h, h1, h2⟩ := manjsi_kolicnik 2 1 _ _ ξ (by norm_num) (by norm_num) (by rw [mMg, mO2]; norm_num) hξ
  exact ⟨by ring, h1, h2⟩

example := kviz_vecji_koeficient (10 / 48) (prica _ _ _ _ _ (by norm_num) (by norm_num) (by rw [mMg, mO2]; norm_num))

/-- 10 g Mg in 10 g O₂: približne množine in količnika, Mg omejitveni, ostane približno 0,10 mol (3,3 g) kisika.
trditev: KEM-SS-1/stehiometrija#kviz-magnezij
besedilo: »$n(\mathrm{Mg}) = \dfrac{10}{24} \approx 0{,}42\,\text{mol}$, $\dfrac{n}{\nu} \approx 0{,}21$. $n(\mathrm{O_2}) = \dfrac{10}{32} \approx 0{,}31\,\text{mol}$, $\dfrac{n}{\nu} \approx 0{,}31$. Magnezij ima manjši količnik in je omejitveni, kisika ostane približno $0{,}10\,\text{mol}$ ($3{,}3\,\text{g}$).« -/
theorem kviz_magnezij (ξ : ℝ) (hξ : IsGreatest (mozni 2 1 (10 / M Mg) (10 / M O2)) ξ) :
    |10 / M Mg - 0.42| ≤ 0.005 ∧ |10 / M Mg / 2 - 0.21| ≤ 0.005 ∧ |10 / M O2 - 0.31| ≤ 0.005 ∧
      |10 / M O2 / 1 - 0.31| ≤ 0.005 ∧ 10 / M Mg / 2 < 10 / M O2 / 1 ∧ 10 / M Mg - 2 * ξ = 0 ∧
      |10 / M O2 - 1 * ξ - 0.10| ≤ 0.005 ∧ |(10 / M O2 - 1 * ξ) * M O2 - 3.3| ≤ 0.05 := by
  obtain ⟨h, h1, h2⟩ := manjsi_kolicnik 2 1 _ _ ξ (by norm_num) (by norm_num) (by rw [mMg, mO2]; norm_num) hξ
  racun

example := kviz_magnezij (10 / 48) (prica _ _ _ _ _ (by norm_num) (by norm_num) (by rw [mMg, mO2]; norm_num))

/-- Mol CaO je lažji od mola CaCO₃ natanko za mol CO₂.
trditev: KEM-SS-1/stehiometrija#kviz-apno-mol
besedilo: »Razmerje $1 : 1$ velja za mole, ne za grame. Mol $\mathrm{CaO}$ ima manjšo maso kot mol $\mathrm{CaCO_3}$, del mase odnese $\mathrm{CO_2}$.« -/
theorem kviz_apno_mol : M CaO < M CaCO3 ∧ M CaCO3 - M CaO = M CO2 := by racun

/-- 56 g je 1 mol CaO; 200 g CaCO₃ je 2,0 mol, torej 2,0 · 56.
trditev: KEM-SS-1/stehiometrija#kviz-apno-en-mol
besedilo: »To je masa $1\,\text{mol}$ $\mathrm{CaO}$. Iz $200\,\text{g}$ $\mathrm{CaCO_3}$ dobiš $2{,}0\,\text{mol}$, zato pomnoži z $2{,}0$.« -/
theorem kviz_apno_en_mol (a b c : ℝ) (h : Ohranitev [(a, CaCO3)] [(b, CaO), (c, CO2)]) (hm : a * M CaCO3 = 200) :
    1 * M CaO = 56 ∧ a = 2.0 ∧ b = 2.0 ∧ b * M CaO = 2.0 * 56 := by
  obtain ⟨h1, h2⟩ := (primer2_obrazec a b c).1 h
  racun

example := kviz_apno_en_mol 2 2 2 ((primer2_obrazec _ _ _).2 ⟨rfl, rfl⟩) (by norm_num [mCaCO3])

/-- 88 g je masa nastalega CO₂ in ne CaO.
trditev: KEM-SS-1/stehiometrija#kviz-apno-dioksid
besedilo: »To je masa nastalega $\mathrm{CO_2}$ ($2{,}0 \cdot 44\,\text{g}$), ne $\mathrm{CaO}$.« -/
theorem kviz_apno_dioksid (a b c : ℝ) (h : Ohranitev [(a, CaCO3)] [(b, CaO), (c, CO2)]) (hm : a * M CaCO3 = 200) :
    c * M CO2 = 2.0 * 44 ∧ c * M CO2 = 88 ∧ b * M CaO ≠ 88 := by
  obtain ⟨h1, h2⟩ := (primer2_obrazec a b c).1 h
  racun

example := kviz_apno_dioksid 2 2 2 ((primer2_obrazec _ _ _).2 ⟨rfl, rfl⟩) (by norm_num [mCaCO3])

/-- Iz 200 g CaCO₃ nastane 112 g CaO; 56 g je 1 mol CaO, 88 g je masa CO₂.
trditev: KEM-SS-1/stehiometrija#kviz-apno
besedilo: »$n(\mathrm{CaCO_3}) = 200/100 = 2{,}0\,\text{mol}$, nastane $2{,}0\,\text{mol}$ $\mathrm{CaO}$, torej $m = 2{,}0 \cdot 56 = 112\,\text{g}$. Odgovor $56\,\text{g}$ bi veljal za $1\,\text{mol}$, $88\,\text{g}$ pa je masa nastalega $\mathrm{CO_2}$.« -/
theorem kviz_apno (a b c : ℝ) (h : Ohranitev [(a, CaCO3)] [(b, CaO), (c, CO2)]) (hm : a * M CaCO3 = 200) :
    a = 200 / 100 ∧ a = 2.0 ∧ b = 2.0 ∧ b * M CaO = 2.0 * 56 ∧ b * M CaO = 112 ∧ 1 * M CaO = 56 ∧ c * M CO2 = 88 := by
  obtain ⟨h1, h2⟩ := (primer2_obrazec a b c).1 h
  racun

example := kviz_apno 2 2 2 ((primer2_obrazec _ _ _).2 ⟨rfl, rfl⟩) (by norm_num [mCaCO3])

/-- Izid 9 dobimo brez faktorja 2 (0,50 · 18); iz 1 mol metana nastaneta 2 mol vode.
trditev: KEM-SS-1/stehiometrija#kviz-metan-koeficient
besedilo: »Pozabil si na koeficient $2$ pred vodo: iz $1\,\text{mol}$ metana nastaneta $2\,\text{mol}$ vode.« -/
theorem kviz_metan_koeficient (a b c d : ℝ) (h : Ohranitev [(a, CH4), (b, O2)] [(c, CO2), (d, H2O)]) (ha : a = 1) :
    d = 2 ∧ 8.0 / M CH4 * M H2O = 9 := by
  obtain ⟨h1, h2, h3⟩ := (oh_metan a b c d).1 h
  racun

example := kviz_metan_koeficient 1 2 1 2 ((oh_metan _ _ _ _).2 (by norm_num)) rfl

/-- Masa se ohranja za vse snovi skupaj, voda pa nima iste mase kot metan (za neničelno množino).
trditev: KEM-SS-1/stehiometrija#kviz-metan-masa
besedilo: »Masa se ohranja za vse snovi skupaj, ne med posameznima snovema. Računaj prek množin.« -/
theorem kviz_metan_masa (a b c d : ℝ) (h : Ohranitev [(a, CH4), (b, O2)] [(c, CO2), (d, H2O)]) (ha : 0 < a) :
    a * M CH4 + b * M O2 = c * M CO2 + d * M H2O ∧ d * M H2O ≠ a * M CH4 := by
  obtain ⟨h1, h2, h3⟩ := (oh_metan a b c d).1 h
  racun

example := kviz_metan_masa 1 2 1 2 ((oh_metan _ _ _ _).2 (by norm_num)) (by norm_num)

/-- 8,0 g metana je 0,50 mol, nastane 1,0 mol oziroma 18 g vode.
trditev: KEM-SS-1/stehiometrija#kviz-metan
besedilo: »$n(\mathrm{CH_4}) = \dfrac{8{,}0\,\text{g}}{16\,\text{g/mol}} = 0{,}50\,\text{mol}$, $n(\mathrm{H_2O}) = 2 \cdot 0{,}50\,\text{mol} = 1{,}0\,\text{mol}$, $m = 1{,}0\,\text{mol} \cdot 18\,\text{g/mol} = 18\,\text{g}$.« -/
theorem kviz_metan (a b c d : ℝ) (h : Ohranitev [(a, CH4), (b, O2)] [(c, CO2), (d, H2O)]) (hm : a * M CH4 = 8.0) :
    a = 8.0 / 16 ∧ a = 0.50 ∧ d = 2 * 0.50 ∧ d = 1.0 ∧ d * M H2O = 1.0 * 18 ∧ d * M H2O = 18 := by
  obtain ⟨h1, h2, h3⟩ := (oh_metan a b c d).1 h
  racun

example := kviz_metan 0.5 1 0.5 1 ((oh_metan _ _ _ _).2 (by norm_num)) (by norm_num [mCH4])

/-- Obseg reakcije pri 4,0 g vodika in 16 g kisika.
pomozno -/
theorem k7 (ξ : ℝ) : IsGreatest (mozni 2 1 (4.0 / M H2) (16 / M O2)) ξ ↔ ξ = 0.5 := by
  have h : min (4.0 / M H2 / 2) (16 / M O2 / 1) = (0.5 : ℝ) := by rw [mH2, mO2]; norm_num
  constructor
  · intro hξ; rw [obseg _ _ _ _ _ (by norm_num) (by norm_num) hξ, h]
  · rintro rfl; exact prica _ _ _ _ _ (by norm_num) (by norm_num) h

/-- 36 g vode bi nastalo iz vsega vodika; količnik kisika je manjši (0,50 < 1,0).
trditev: KEM-SS-1/stehiometrija#kviz-omejitveni-vodik
besedilo: »To bi nastalo, če bi bil omejitveni reaktant vodik. Primerjaj količnika $n/\nu$: kisika je premalo.« -/
theorem kviz_omejitveni_vodik (a b c : ℝ) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) (hm : a * M H2 = 4.0) :
    c * M H2O = 36 ∧ 16 / M O2 / 1 < 4.0 / M H2 / 2 ∧ 16 / M O2 < b := by
  obtain ⟨h1, h2⟩ := (oh_voda a b c).1 h
  racun

example := kviz_omejitveni_vodik 2 1 2 ((oh_voda _ _ _).2 (by norm_num)) (by norm_num [mH2])

/-- 4,0 + 16 = 20, a 2,0 g vodika ostane.
trditev: KEM-SS-1/stehiometrija#kviz-ostanek-vodika
besedilo: »Seštel si maso obeh reaktantov, a ne zreagira ves vodik: $2{,}0\,\text{g}$ ga ostane.« -/
theorem kviz_ostanek_vodika (ξ : ℝ) (hξ : IsGreatest (mozni 2 1 (4.0 / M H2) (16 / M O2)) ξ) :
    (4.0 + 16 : ℝ) = 20 ∧ (4.0 / M H2 - 2 * ξ) * M H2 = 2.0 ∧ 2 * ξ * M H2O ≠ 20 := by
  have h := (k7 ξ).1 hξ
  racun

example := kviz_ostanek_vodika 0.5 ((k7 _).2 rfl)

/-- Količnika 1,0 in 0,50; kisik je omejitveni, nastane 1,0 mol oziroma 18 g vode.
trditev: KEM-SS-1/stehiometrija#kviz-omejitveni-kisik
besedilo: »$n(\mathrm{H_2}) = 2{,}0\,\text{mol}$, $\dfrac{n}{\nu} = 1{,}0$; $n(\mathrm{O_2}) = 0{,}50\,\text{mol}$, $\dfrac{n}{\nu} = 0{,}50$. Omejitveni je kisik: nastane $2 \cdot 0{,}50 = 1{,}0\,\text{mol}$ vode, to je $18\,\text{g}$.« -/
theorem kviz_omejitveni_kisik (ξ : ℝ) (hξ : IsGreatest (mozni 2 1 (4.0 / M H2) (16 / M O2)) ξ) :
    4.0 / M H2 = 2.0 ∧ 4.0 / M H2 / 2 = 1.0 ∧ 16 / M O2 = 0.50 ∧ 16 / M O2 / 1 = 0.50 ∧ 16 / M O2 - 1 * ξ = 0 ∧
      2 * ξ = 2 * 0.50 ∧ 2 * ξ = 1.0 ∧ 2 * ξ * M H2O = 18 := by
  have h := (k7 ξ).1 hξ
  racun

example := kviz_omejitveni_kisik 0.5 ((k7 _).2 rfl)

end Evklid.Lekcije.KEM_SS_1.Stehiometrija
