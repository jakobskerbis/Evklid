/-
vir: content/lessons/FIZ-SS-1/newtonovi-zakoni.md
sha256: dd4f19ed873599bb96af7e3042af8eb8dee75bd1d29cfdb2e53931b930d3bd85
Model: količine so realna števila v osnovnih enotah SI (kg, m, s, N); enote so izpuščene. `Newton2 m a sile` je 2. Newtonov
zakon po premici: vsota vseh sil na telo (seznam s predznaki, + je izbrana smer) je m·a. Pospešek je odvod hitrosti;
`Giblje x v a v₀` je gibanje s stalnim pospeškom a in začetno hitrostjo v₀, enačbi v = v₀ + a·t in s = v₀·t + a·t²/2 sta
izpeljani. 1. zakon je izpeljan iz 2. zakona (tako ga podaja »Bolj natančno«), 3. zakon je predpostavka (nasprotna sila = −F).
E je poljuben prostor s skalarnim produktom (vektorji v ravnini ali prostoru). »≈« je dokazan z mejami na zapisana mesta.
Ni v Leanu: 2. in 3. Newtonov zakon sama (sta predpostavki; pri $$F_r = m a$$ in $$F_21 = −F_12$$ je dokazano, da enačba pomeni
enako velikost in ustrezno smer), izmerjeni podatki (Voyager, Falcon 9, tabela pospeškov), kaj je inercialni sistem, da voziček po
ustavitvi pri F = 0 miruje, zanemaritve, risbe, simulacija, navodila za reševanje, analogija z računom razen njenih števil,
da »Sila je vektor« in 1 N = 1 kg·m/s² (dogovora), smer trenja.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_1.NewtonoviZakoni

/-- 2. Newtonov zakon po premici: vsota vseh sil na telo (s predznaki) je masa krat pospešek. -/
def Newton2 (m a : ℝ) (sile : List ℝ) : Prop := sile.sum = m * a

/-- Premo gibanje s stalnim pospeškom a in začetno hitrostjo v₀: v je odvod lege x, a je odvod v. -/
structure Giblje (x v : ℝ → ℝ) (a v₀ : ℝ) : Prop where
  hitrost : ∀ t, HasDerivAt x (v t) t
  pospesek : ∀ t, HasDerivAt v a t
  zacetna : v 0 = v₀

/-- pomozno -/
theorem dolocena {f g f' : ℝ → ℝ} (hf : ∀ t, HasDerivAt f (f' t) t) (hg : ∀ t, HasDerivAt g (f' t) t)
    (h0 : f 0 = g 0) (t : ℝ) : f t = g t := by
  have hd : ∀ t, HasDerivAt (fun x => f x - g x) 0 t := fun t => by
    have h := (hf t).sub (hg t)
    rw [sub_self] at h
    exact h
  have := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t 0
  simp only [h0, sub_self] at this
  linarith

/-- pomozno -/
theorem odvod_v (a v₀ t : ℝ) : HasDerivAt (fun t => v₀ + a * t) a t := by
  simpa using ((hasDerivAt_id t).const_mul a).const_add v₀

/-- pomozno -/
theorem odvod_x (c a v₀ t : ℝ) : HasDerivAt (fun t => c + v₀ * t + a * t ^ 2 / 2) (v₀ + a * t) t := by
  have h1 := ((hasDerivAt_id t).const_mul v₀).const_add c
  have h2 := ((hasDerivAt_pow 2 t).const_mul a).div_const 2
  have h3 : v₀ + a * t = v₀ * 1 + a * (↑2 * t ^ (2 - 1)) / 2 := by push_cast; ring
  rw [h3]
  exact (h1.add h2).congr_deriv rfl

/-- Za vsaka a in v₀ obstaja takšno gibanje (priča).
pomozno -/
theorem vzorec (a v₀ : ℝ) : Giblje (fun t => 0 + v₀ * t + a * t ^ 2 / 2) (fun t => v₀ + a * t) a v₀ :=
  ⟨odvod_x 0 a v₀, odvod_v a v₀, by simp⟩

/-- pomozno -/
theorem Giblje.v_enacba {x v : ℝ → ℝ} {a v₀ : ℝ} (h : Giblje x v a v₀) (t : ℝ) : v t = v₀ + a * t :=
  dolocena (f' := fun _ => a) h.pospesek (odvod_v a v₀) (by simp [h.zacetna]) t

/-- pomozno -/
theorem Giblje.s_enacba {x v : ℝ → ℝ} {a v₀ : ℝ} (h : Giblje x v a v₀) (t : ℝ) :
    x t - x 0 = v₀ * t + a * t ^ 2 / 2 := by
  have := dolocena (g := fun t => x 0 + v₀ * t + a * t ^ 2 / 2) h.hitrost
    (fun t => by rw [h.v_enacba t]; exact odvod_x _ a v₀ t) (by simp) t
  rw [this]; ring

/-- Pospešek iz sil.
pomozno -/
theorem pospesek {m a : ℝ} {sile : List ℝ} (hm : m ≠ 0) : Newton2 m a sile ↔ a = sile.sum / m := by
  rw [Newton2, eq_div_iff hm, mul_comm a, eq_comm]

/-- Vektor q je m·w (m > 0) natanko tedaj, ko kaže v smer w in ima velikost m·|w|.
pomozno -/
theorem smer_velikost {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] {m : ℝ} (hm : 0 < m) (q w : E) :
    q = m • w ↔ SameRay ℝ q w ∧ ‖q‖ = m * ‖w‖ := by
  constructor
  · rintro rfl
    exact ⟨SameRay.sameRay_pos_smul_left w hm, by rw [norm_smul, Real.norm_eq_abs, abs_of_pos hm]⟩
  · rintro ⟨h1, h2⟩
    by_cases hv : w = 0
    · subst hv; simpa using h2
    · have h3 := sameRay_iff_norm_smul_eq.1 h1
      have h4 : ‖w‖ ≠ 0 := norm_ne_zero_iff.2 hv
      rw [h2, mul_comm, mul_smul] at h3
      exact (smul_right_injective E h4 h3).symm

/-- Brez rezultante je hitrost stalna (vektorsko).
pomozno -/
theorem stalna {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] {m : ℝ} (hm : m ≠ 0) {v a F : ℝ → E}
    (hv : ∀ t, HasDerivAt v (a t) t) (hN : ∀ t, F t = m • a t) (hF : ∀ t, F t = 0) (t t' : ℝ) : v t = v t' := by
  have ha : ∀ t, a t = 0 := fun t => by
    have := hN t
    rw [hF t] at this
    exact (smul_eq_zero.1 this.symm).resolve_left hm
  exact is_const_of_deriv_eq_zero (fun t => (hv t).differentiableAt) (fun t => by rw [(hv t).deriv, ha t]) t t'

/-! ## Sile, rezultanta in 1. zakon -/

/-- 1. Sili a in b v isti smeri (enotski vektor e) ali v nasprotnih smereh e in −e.
trditev: FIZ-SS-1/newtonovi-zakoni#rezultanta
besedilo: »sile v isti smeri seštejemo, v nasprotni odštejemo.« -/
theorem rezultanta {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (e : E) (he : ‖e‖ = 1) (a b : ℝ) (ha : 0 ≤ a)
    (hb : 0 ≤ b) : ‖a • e + b • e‖ = a + b ∧ a • e + b • (-e) = (a - b) • e ∧ ‖a • e + b • (-e)‖ = |a - b| := by
  have h : a • e + b • (-e) = (a - b) • e := by rw [smul_neg, sub_smul, sub_eq_add_neg]
  refine ⟨?_, h, by rw [h, norm_smul, he, mul_one, Real.norm_eq_abs]⟩
  rw [← add_smul, norm_smul, he, mul_one, Real.norm_eq_abs, abs_of_nonneg (add_nonneg ha hb)]

example := rezultanta (1 : ℝ) (by simp) 50 20 (by norm_num) (by norm_num)

/-- Hiter preizkus (slika): sile (vodoravno, navpično) 98 dol, 98 gor, 50 desno, 20 levo.
trditev: FIZ-SS-1/newtonovi-zakoni#slika-rezultanta
besedilo: »*Odgovor:* navpični sili se izničita, vodoravno ostane $50\,\mathrm{N} - 20\,\mathrm{N} = 30\,\mathrm{N}$ v desno.« -/
theorem slika_rezultanta : (![0, -98] + ![0, 98] : Fin 2 → ℝ) = ![0, 0] ∧
    (![0, -98] + ![0, 98] + ![50, 0] + ![-20, 0] : Fin 2 → ℝ) = ![50 - 20, 0] ∧ (50 - 20 : ℝ) = 30 := by
  refine ⟨?_, ?_, by norm_num⟩ <;> ext i <;> fin_cases i <;> norm_num

/-- 1. zakon iz 2. zakona F = m·a (m ≠ 0, a je odvod v): brez rezultante je vektor hitrosti ves čas enak.
trditev: FIZ-SS-1/newtonovi-zakoni#prvi-zakon
besedilo: »$$F_\mathrm{r} = 0 \;\Rightarrow\; \vec v = \text{konstantna}$$« -/
theorem prvi_zakon {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (m : ℝ) (hm : m ≠ 0) (v a F : ℝ → E)
    (hv : ∀ t, HasDerivAt v (a t) t) (hN : ∀ t, F t = m • a t) (hF : ∀ t, F t = 0) : ∃ c, ∀ t, v t = c :=
  ⟨v 0, fun t => stalna hm hv hN hF t 0⟩

example := prvi_zakon 2 (by norm_num) (fun _ => (3 : ℝ)) (fun _ => 0) (fun _ => 0) (fun t => hasDerivAt_const t 3)
  (fun _ => by simp) (fun _ => rfl)

/-- Voziček 20 kg, v₀ = 1, upori 10, potisk F (dokler se giblje): pri F = 10 je hitrost ves čas 1, nad 10 raste, pod 10 pada.
trditev: FIZ-SS-1/newtonovi-zakoni#drsnik-potisk
besedilo: »Na sliki je $F = 10\,\mathrm{N}$: potisk in upori so enako veliki, rezultanta je nič in hitrost ostane ves čas $1\,\mathrm{m/s}$. V aplikaciji premikaj drsnik. Pri $F$ nad $10\,\mathrm{N}$ kaže rezultanta naprej in hitrost raste. Pri $F$ pod $10\,\mathrm{N}$ kaže nazaj in hitrost pada« -/
theorem drsnik_potisk (x v : ℝ → ℝ) (F a : ℝ) (h : Giblje x v a 1) (hN : Newton2 20 a [F, -10]) :
    ([F, -10].sum = 0 ↔ F = 10) ∧ (F = 10 → ∀ t, v t = 1) ∧ (10 < F → 0 < [F, -10].sum ∧ StrictMono v) ∧
      (F < 10 → [F, -10].sum < 0 ∧ StrictAnti v) := by
  have e : F - 10 = 20 * a := by simpa [Newton2, sub_eq_add_neg] using hN
  have hs : [F, -10].sum = F - 10 := by simp [sub_eq_add_neg]
  rw [hs]
  refine ⟨by constructor <;> intro h <;> linarith, fun hF t => ?_, fun hF => ⟨by linarith, fun s t hst => ?_⟩,
    fun hF => ⟨by linarith, fun s t hst => ?_⟩⟩
  · rw [h.v_enacba, show a = 0 by linarith]; ring
  · rw [h.v_enacba, h.v_enacba]; nlinarith
  · rw [h.v_enacba, h.v_enacba]; nlinarith

example := (drsnik_potisk _ _ 20 0.5 (vzorec 0.5 1) (by norm_num [Newton2])).2.2.1 (by norm_num)

/-- Opazka: hitrost je stalna natanko tedaj, ko je rezultanta 0; pri vozičku je to pri potisku 10 N, ne pri 0 N.
trditev: FIZ-SS-1/newtonovi-zakoni#vodoravna
besedilo: »Opazi: premica je vodoravna natanko takrat, ko je rezultanta nič, ne takrat, ko ni nobene sile.« -/
theorem vodoravna (x v : ℝ → ℝ) (F a : ℝ) (h : Giblje x v a 1) (hN : Newton2 20 a [F, -10]) :
    ((∀ t, v t = v 0) ↔ [F, -10].sum = 0) ∧ (F = 0 → ¬ ∀ t, v t = v 0) := by
  have e : F - 10 = 20 * a := by simpa [Newton2, sub_eq_add_neg] using hN
  have hs : [F, -10].sum = F - 10 := by simp [sub_eq_add_neg]
  have k : (∀ t, v t = v 0) ↔ a = 0 := by
    simp only [h.v_enacba]
    exact ⟨fun k => by linarith [k 1], fun k t => by rw [k]; ring⟩
  rw [k, hs]
  exact ⟨by constructor <;> intro h <;> linarith, fun hF ha => by rw [hF, ha] at e; norm_num at e⟩

example := (vodoravna _ _ 0 (-0.5) (vzorec (-0.5) 1) (by norm_num [Newton2])).2 rfl

/-! ## 2. zakon -/

/-- Tabela meritev: razmerji pospeškov sta blizu 2 in 1/2 (odstopanje pod 0,1), m·a se od sile razlikuje za največ 2 %.
trditev: FIZ-SS-1/newtonovi-zakoni#tabela-meritev
besedilo: »dvojna sila da približno dvojni pospešek. Drugo in tretjo: dvojna masa da približno pol manjši pospešek. V vsaki vrstici je sila v okviru merske napake enaka masi krat pospešek.« -/
theorem tabela_meritev : |(2.03 / 0.98 : ℝ) - 2| < 0.1 ∧ |(0.99 / 2.03 : ℝ) - 1 / 2| < 0.1 ∧ |(10 : ℝ) - 10 * 0.98| ≤ 0.02 * 10 ∧
    |(20 : ℝ) - 10 * 2.03| ≤ 0.02 * 20 ∧ |(20 : ℝ) - 20 * 0.99| ≤ 0.02 * 20 ∧ |(40 : ℝ) - 20 * 1.97| ≤ 0.02 * 40 := by
  simp only [abs_lt, abs_le]; norm_num

/-- Pomen vektorske enačbe za m > 0: rezultanta kaže v smer pospeška in ima velikost m·|a|; pospešek je F/m.
trditev: FIZ-SS-1/newtonovi-zakoni#drugi-zakon
besedilo: »$$F_\mathrm{r} = m\,a$$« -/
theorem drugi_zakon {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (m : ℝ) (hm : 0 < m) (F a : E) :
    (F = m • a ↔ SameRay ℝ F a ∧ ‖F‖ = m * ‖a‖) ∧ (F = m • a ↔ a = m⁻¹ • F) :=
  ⟨smer_velikost hm F a, by rw [eq_inv_smul_iff₀ hm.ne', eq_comm]⟩

example := drugi_zakon 2 (by norm_num) (6 : ℝ) 3

/-- Iz F = m·a (m > 0): smer pospeška je smer rezultante; telesu z maso 1 da pospešek 1 natanko sila 1.
trditev: FIZ-SS-1/newtonovi-zakoni#smer-newton
besedilo: »Pospešek ima enako smer kot rezultanta. Iz zakona dobimo tudi enoto: $1\,\mathrm{N}$ je sila, ki telesu z maso $1\,\mathrm{kg}$ da pospešek $1\,\mathrm{m/s^2}$.« -/
theorem smer_newton {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (m : ℝ) (hm : 0 < m) (F a : E) (h : F = m • a) :
    SameRay ℝ a F ∧ ∀ f : ℝ, Newton2 1 1 [f] ↔ f = 1 :=
  ⟨((smer_velikost hm F a).1 h).1.symm, fun f => by simp [Newton2]⟩

example := smer_newton 2 (by norm_num) (6 : ℝ) 3 (by norm_num)

/-- Graf a(F) za 20 kg in 40 kg: premici skozi izhodišče, vrednosti pri 40 N, naklon; splošno večja masa pomeni manjši pospešek.
trditev: FIZ-SS-1/newtonovi-zakoni#graf-pospesek
besedilo: »Graf spodaj kaže pospešek v odvisnosti od rezultante, $a = \dfrac{F_\mathrm{r}}{m}$. Za maso $20\,\mathrm{kg}$ je to premica skozi izhodišče; pri $40\,\mathrm{N}$ odčitaš $2\,\mathrm{m/s^2}$, skoraj enako kot v zadnji vrstici tabele. V aplikaciji povečaj maso na $40\,\mathrm{kg}$ in opazuj: premica postane bolj položna, pri $40\,\mathrm{N}$ je pospešek le še $1\,\mathrm{m/s^2}$. Večja masa pomeni večjo vztrajnost.« -/
theorem graf_pospesek (m a F M : ℝ) (hm : 0 < m) (hM : m < M) (hF : 0 < F) (hN : Newton2 m a [F]) :
    a = F / m ∧ (0 / 20 : ℝ) = 0 ∧ (40 / 20 : ℝ) = 2 ∧ |(2 : ℝ) - 1.97| < 0.05 ∧ (40 / 40 : ℝ) = 1 ∧ (1 / 40 : ℝ) < 1 / 20 ∧
      F / M < F / m := by
  have e := (pospesek hm.ne').1 hN
  exact ⟨by simpa using e, by norm_num, by norm_num, by rw [abs_lt]; norm_num, by norm_num, by norm_num,
    div_lt_div_of_pos_left hF hm hM⟩

example := graf_pospesek 20 2 40 40 (by norm_num) (by norm_num) (by norm_num) (by norm_num [Newton2])

/-- Simulacija: a₁ pri (F, m), a₂ pri (2F, m), a₃ pri (F, 2m).
trditev: FIZ-SS-1/newtonovi-zakoni#dvojna
besedilo: »dvojna sila da dvojni pospešek, dvojna masa pa pol manjšega.« -/
theorem dvojna (F m a₁ a₂ a₃ : ℝ) (hm : m ≠ 0) (h1 : Newton2 m a₁ [F]) (h2 : Newton2 m a₂ [2 * F]) (h3 : Newton2 (2 * m) a₃ [F]) :
    a₂ = 2 * a₁ ∧ a₃ = a₁ / 2 := by
  simp only [Newton2, List.sum_cons, List.sum_nil, add_zero] at h1 h2 h3
  exact ⟨mul_left_cancel₀ hm (by linarith), mul_left_cancel₀ hm (by linarith)⟩

example := dvojna 20 10 2 4 1 (by norm_num) (by norm_num [Newton2]) (by norm_num [Newton2]) (by norm_num [Newton2])

/-- Hiter preizkus: voziček 20 kg, v₀ = 1, upori 10: v(4) = 3 natanko pri a = 0,5, to je pri rezultanti 10 in potisku 20.
trditev: FIZ-SS-1/newtonovi-zakoni#potisk-dvajset
besedilo: »*Odgovor:* hitrost naj v $4\,\mathrm{s}$ zraste za $2\,\mathrm{m/s}$, torej $a = 0{,}5\,\mathrm{m/s^2}$ in $F_\mathrm{r} = 20\,\mathrm{kg}\cdot 0{,}5\,\mathrm{m/s^2} = 10\,\mathrm{N}$. Potisk mora premagati še upore: $F = 20\,\mathrm{N}$.« -/
theorem potisk_dvajset (x v : ℝ → ℝ) (F a : ℝ) (h : Giblje x v a 1) (hN : Newton2 20 a [F, -10]) :
    (v 4 = 3 ↔ v 4 - v 0 = 2) ∧ (v 4 = 3 ↔ a = 0.5) ∧ (20 * 0.5 : ℝ) = 10 ∧ (v 4 = 3 ↔ [F, -10].sum = 10) ∧ (v 4 = 3 ↔ F = 20) := by
  have e : F + -10 = 20 * a := by simpa [Newton2] using hN
  rw [show [F, -10].sum = F + -10 by simp]
  simp only [h.v_enacba]
  norm_num
  refine ⟨?_, ?_, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

example := potisk_dvajset _ _ 20 0.5 (vzorec 0.5 1) (by norm_num [Newton2])

/-! ## 3. zakon in sistem teles -/

/-- Enačba pove: sili sta enako veliki in nasprotno usmerjeni.
trditev: FIZ-SS-1/newtonovi-zakoni#tretji-zakon
besedilo: »$$\vec F_{21} = -\vec F_{12}$$« -/
theorem tretji_zakon {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (F₁₂ F₂₁ : E) :
    F₂₁ = -F₁₂ ↔ ‖F₂₁‖ = ‖F₁₂‖ ∧ SameRay ℝ F₂₁ (-F₁₂) := by
  have h := smer_velikost (m := 1) one_pos F₂₁ (-F₁₂)
  rw [one_smul, one_mul, norm_neg] at h
  exact h.trans and_comm

/-- Astronavt (masa m) in postaja (masa M > m): sili F in −F, pospešek postaje je po velikosti F/M, manjši od astronavtovega.
trditev: FIZ-SS-1/newtonovi-zakoni#astronavt-postaja
besedilo: »Sili sta enako veliki. Postaja pa ima ogromno maso, zato je njen pospešek $a = \dfrac{F}{m}$ zelo majhen, astronavtov pa velik.« -/
theorem astronavt_postaja (m M F G a A : ℝ) (hm : 0 < m) (hM : m < M) (hF : F ≠ 0) (h3 : G = -F) (h1 : Newton2 m a [F])
    (h2 : Newton2 M A [G]) : |G| = |F| ∧ |A| = |F| / M ∧ |a| = |F| / m ∧ |A| < |a| := by
  have hM0 := hm.trans hM
  rw [pospesek hm.ne'] at h1
  rw [pospesek hM0.ne'] at h2
  simp only [List.sum_cons, List.sum_nil, add_zero] at h1 h2
  have e1 : |A| = |F| / M := by rw [h2, h3, abs_div, abs_neg, abs_of_pos hM0]
  have e2 : |a| = |F| / m := by rw [h1, abs_div, abs_of_pos hm]
  exact ⟨by rw [h3, abs_neg], e1, e2, by rw [e1, e2]; exact div_lt_div_of_pos_left (abs_pos.2 hF) hm hM⟩

example := astronavt_postaja 80 400000 160 (-160) 2 (-0.0004) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [Newton2]) (by norm_num [Newton2])

/-- Poljubno mnogo teles: f i j je sila telesa j na telo i, f i j = −f j i (3. zakon).
trditev: FIZ-SS-1/newtonovi-zakoni#notranje-nic
besedilo: »Notranje sile nastopajo v parih po tretjem zakonu, zato je njihova vsota nič« -/
theorem notranje_nic {ι E : Type*} [Fintype ι] [NormedAddCommGroup E] [InnerProductSpace ℝ E] (f : ι → ι → E)
    (h3 : ∀ i j, f i j = -f j i) : ∑ i, ∑ j, f i j = 0 := by
  have h : ∑ i, ∑ j, f i j = -∑ i, ∑ j, f i j := by
    conv_lhs => rw [Finset.sum_comm]
    simp only [← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => h3 j i
  have h' : (2 : ℝ) • ∑ i, ∑ j, f i j = 0 := by rw [two_smul]; exact add_eq_zero_iff_eq_neg.2 h
  exact (smul_eq_zero.1 h').resolve_left two_ne_zero

example := notranje_nic (ι := Fin 2) (E := ℝ) (fun i j => (i : ℝ) - j) (fun _ _ => by ring)

/-- Dve telesi z istim pospeškom a: zunanji sili z₁, z₂, notranji f (na prvo) in −f (na drugo); iz 2. zakona za vsako telo.
trditev: FIZ-SS-1/newtonovi-zakoni#sistem
besedilo: »$$F_\mathrm{zun} = (m_1 + m_2)\,a$$« -/
theorem sistem {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (m₁ m₂ : ℝ) (a z₁ z₂ f g : E) (h3 : g = -f)
    (h1 : z₁ + f = m₁ • a) (h2 : z₂ + g = m₂ • a) : z₁ + z₂ = (m₁ + m₂) • a := by
  rw [add_smul, ← h1, ← h2, h3]; abel

example := sistem 4 2 (3 : ℝ) 18 0 (-6) 6 (by norm_num) (by norm_num) (by norm_num)

/-- Zadnji voziček: edina vodoravna sila nanj je sila vrvi.
trditev: FIZ-SS-1/newtonovi-zakoni#zadnji-vozicek
besedilo: »Če za sistem izbereš samo zadnji voziček, je sila vrvi $F_\mathrm{vr}$ nanj zunanja in edina vodoravna sila: $F_\mathrm{vr} = m_2\,a$« -/
theorem zadnji_vozicek (m₂ a Fv : ℝ) : Newton2 m₂ a [Fv] ↔ Fv = m₂ * a := by simp [Newton2]

/-! ## Primer 1 -/

/-- Primer 1, obrazec: rezultanta in pot pri v₀ = 0.
trditev: FIZ-SS-1/newtonovi-zakoni#p1-obrazec
besedilo: »$F_\mathrm{r} = F - F_\mathrm{tr} = m\,a$, nato pot pri $v_0 = 0$: $s = \dfrac{1}{2}a t^2$« -/
theorem p1_obrazec (x v : ℝ → ℝ) (F Ft m a t : ℝ) (h : Giblje x v a 0) (hN : Newton2 m a [F, -Ft]) :
    F - Ft = m * a ∧ x t - x 0 = 1 / 2 * a * t ^ 2 := by
  refine ⟨by simpa [Newton2, sub_eq_add_neg] using hN, by rw [h.s_enacba]; ring⟩

example := p1_obrazec _ _ 50 20 10 3 4 (vzorec 3 0) (by norm_num [Newton2])

/-- Primer 1, korak 2.
trditev: FIZ-SS-1/newtonovi-zakoni#p1-rezultanta
besedilo: »Pozitivna smer naj bo smer vlečne sile; trenje kaže nasprotno, zato ga odštejemo: $F_\mathrm{r} = 50\,\mathrm{N} - 20\,\mathrm{N} = 30\,\mathrm{N}$.« -/
theorem p1_rezultanta : ([50, -20] : List ℝ).sum = 50 - 20 ∧ (50 - 20 : ℝ) = 30 := by norm_num

/-- Primer 1, korak 3; enota N/kg: eksponenti (kg, m, s) so (1, 1, −2) − (1, 0, 0) = (0, 1, −2).
trditev: FIZ-SS-1/newtonovi-zakoni#p1-pospesek
besedilo: »Pospešek: $a = \dfrac{30\,\mathrm{N}}{10\,\mathrm{kg}} = 3\,\mathrm{m/s^2}$. Enota $\mathrm{N/kg} = \mathrm{m/s^2}$ je res enota pospeška.« -/
theorem p1_pospesek (a : ℝ) : (Newton2 10 a [50, -20] ↔ a = 30 / 10) ∧ (30 / 10 : ℝ) = 3 ∧
    (![1, 1, -2] - ![1, 0, 0] : Fin 3 → ℤ) = ![0, 1, -2] := by
  rw [pospesek (by norm_num)]; exact ⟨by norm_num, by norm_num, by decide⟩

/-- Primer 1, korak 4.
trditev: FIZ-SS-1/newtonovi-zakoni#p1-pot
besedilo: »Ker je pospešek stalen in je začetna hitrost nič, uporabimo formulo iz kinematike: $s = \dfrac{1}{2}\cdot 3\,\mathrm{m/s^2}\cdot (4\,\mathrm{s})^2 = 24\,\mathrm{m}$.« -/
theorem p1_pot (x v : ℝ → ℝ) (h : Giblje x v 3 0) : x 4 - x 0 = 1 / 2 * 3 * 4 ^ 2 ∧ (1 / 2 * 3 * 4 ^ 2 : ℝ) = 24 := by
  rw [h.s_enacba]; norm_num

example := p1_pot _ _ (vzorec 3 0)

/-- Primer 1, odgovor: iz sil do pospeška in poti.
trditev: FIZ-SS-1/newtonovi-zakoni#p1-odgovor
besedilo: »pospešek je $3\,\mathrm{m/s^2}$, pot pa $24\,\mathrm{m}$.« -/
theorem p1_odgovor (x v : ℝ → ℝ) (a : ℝ) (h : Giblje x v a 0) (hN : Newton2 10 a [50, -20]) : a = 3 ∧ x 4 - x 0 = 24 := by
  have e := (p1_pospesek a).1.1 hN
  rw [h.s_enacba, e]; norm_num

example := p1_odgovor _ _ 3 (vzorec 3 0) (by norm_num [Newton2])

/-! ## Primer 2 -/

/-- Primer 2: 1200·9,8 = 11 760, na stotice 11 800; 6000 je 51 % teže.
trditev: FIZ-SS-1/newtonovi-zakoni#p2-teza
besedilo: »To je približno polovica teže avta ($1200\cdot 9{,}8 \approx 11\,800\,\mathrm{N}$)« -/
theorem p2_teza : |(1200 * 9.8 : ℝ) - 11800| < 50 ∧ |(6000 / (1200 * 9.8) : ℝ) - 1 / 2| < 0.05 := by
  simp only [abs_lt]; norm_num

/-- Primer 2, obrazec: zaviranje z rezultanto −F (velikost F > 0), a = F/m je velikost pojemka; hitrost je 0 natanko ob t = v₀/a.
trditev: FIZ-SS-1/newtonovi-zakoni#p2-obrazec
besedilo: »$a = \dfrac{F_\mathrm{r}}{m}$, $t = \dfrac{v_0}{a}$, $s = v_0 t - \dfrac{1}{2}a t^2$« -/
theorem p2_obrazec (x v : ℝ → ℝ) (F m b v₀ t : ℝ) (hF : 0 < F) (hm : 0 < m) (hN : Newton2 m (-b) [-F]) (h : Giblje x v (-b) v₀) :
    b = F / m ∧ (v t = 0 ↔ t = v₀ / b) ∧ x t - x 0 = v₀ * t - 1 / 2 * b * t ^ 2 := by
  have e : F = m * b := by simpa [Newton2] using hN
  have hb : b ≠ 0 := by rintro rfl; simp at e; exact hF.ne' e
  refine ⟨by rw [eq_div_iff hm.ne']; linarith, ?_, by rw [h.s_enacba]; ring⟩
  rw [h.v_enacba, eq_div_iff hb]; constructor <;> intro h <;> linarith

example := p2_obrazec _ _ 6000 1200 5 20 4 (by norm_num) (by norm_num) (by norm_num [Newton2]) (vzorec (-5) 20)

/-- Primer 2, korak 2: velikost pojemka b; vsako sekundo se hitrost zmanjša za 5.
trditev: FIZ-SS-1/newtonovi-zakoni#p2-pojemek
besedilo: »Velikost pojemka: $a = \dfrac{6000\,\mathrm{N}}{1200\,\mathrm{kg}} = 5\,\mathrm{m/s^2}$. Vsako sekundo izgubi $5\,\mathrm{m/s}$ hitrosti.« -/
theorem p2_pojemek (x v : ℝ → ℝ) (b : ℝ) (h : Giblje x v (-b) 20) (hN : Newton2 1200 (-b) [-6000]) :
    b = 6000 / 1200 ∧ b = 5 ∧ ∀ t, v (t + 1) = v t - 5 := by
  have e : b = 5 := by simp [Newton2] at hN; linarith
  subst e
  exact ⟨by norm_num, rfl, fun t => by rw [h.v_enacba, h.v_enacba]; ring⟩

example := p2_pojemek _ _ 5 (vzorec (-5) 20) (by norm_num [Newton2])

/-- Primer 2, korak 3.
trditev: FIZ-SS-1/newtonovi-zakoni#p2-cas
besedilo: »Čas: $t = \dfrac{20\,\mathrm{m/s}}{5\,\mathrm{m/s^2}} = 4\,\mathrm{s}$, ker mora izgubiti vso hitrost.« -/
theorem p2_cas (x v : ℝ → ℝ) (t : ℝ) (h : Giblje x v (-5) 20) : (v t = 0 ↔ t = 20 / 5) ∧ (20 / 5 : ℝ) = 4 := by
  rw [h.v_enacba]
  exact ⟨by constructor <;> intro h <;> linarith, by norm_num⟩

example := p2_cas _ _ 4 (vzorec (-5) 20)

/-- Primer 2, korak 4.
trditev: FIZ-SS-1/newtonovi-zakoni#p2-pot
besedilo: »Pot: $s = 20\,\mathrm{m/s}\cdot 4\,\mathrm{s} - \dfrac{1}{2}\cdot 5\,\mathrm{m/s^2}\cdot(4\,\mathrm{s})^2 = 80\,\mathrm{m} - 40\,\mathrm{m} = 40\,\mathrm{m}$.« -/
theorem p2_pot (x v : ℝ → ℝ) (h : Giblje x v (-5) 20) :
    x 4 - x 0 = 20 * 4 - 1 / 2 * 5 * 4 ^ 2 ∧ (20 * 4 - 1 / 2 * 5 * 4 ^ 2 : ℝ) = 80 - 40 ∧ (80 - 40 : ℝ) = 40 := by
  rw [h.s_enacba]; norm_num

example := p2_pot _ _ (vzorec (-5) 20)

/-- Primer 2, odgovor; večja masa pri isti sili F in začetni hitrosti v₀ > 0: čas v₀/(F/m) in pot v₀²/(2F/m) sta večja.
trditev: FIZ-SS-1/newtonovi-zakoni#p2-odgovor
besedilo: »avto zavira $4\,\mathrm{s}$ in se ustavi po $40\,\mathrm{m}$. Poln avto (večja masa) bi pri isti sili zaviral dlje.« -/
theorem p2_odgovor (x v : ℝ → ℝ) (b t F v₀ m M : ℝ) (h : Giblje x v (-b) 20) (hN : Newton2 1200 (-b) [-6000]) (ht : v t = 0)
    (hF : 0 < F) (hv : 0 < v₀) (hm : 0 < m) (hM : m < M) :
    t = 4 ∧ x t - x 0 = 40 ∧ v₀ / (F / m) < v₀ / (F / M) ∧ v₀ ^ 2 / (2 * (F / m)) < v₀ ^ 2 / (2 * (F / M)) := by
  have e : b = 5 := (p2_pojemek x v b h hN).2.1
  subst e
  have e2 := ((p2_cas x v t h).1.1 ht)
  have e3 : t = 4 := by rw [e2]; norm_num
  subst e3
  have hq : F / M < F / m := div_lt_div_of_pos_left hF hm hM
  have hp : 0 < F / M := div_pos hF (hm.trans hM)
  exact ⟨rfl, by rw [(p2_pot x v h).1]; norm_num, div_lt_div_of_pos_left hv hp hq,
    div_lt_div_of_pos_left (by positivity) (by positivity) (by linarith)⟩

example := p2_odgovor _ _ 5 4 6000 20 1200 1500 (vzorec (-5) 20) (by norm_num [Newton2]) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-! ## Primer 3 -/

/-- Primer 3, obrazec: sili Fp gor in Fg = m·g dol.
trditev: FIZ-SS-1/newtonovi-zakoni#p3-obrazec
besedilo: »$F_\mathrm{p} - F_\mathrm{g} = m\,a$, kjer je $F_\mathrm{g} = m\,g$« -/
theorem p3_obrazec (m a g Fp Fg : ℝ) (hg : Fg = m * g) : Newton2 m a [Fp, -Fg] ↔ Fp - m * g = m * a := by
  simp [Newton2, hg, sub_eq_add_neg]

example := p3_obrazec 70 1.2 9.8 770 686 (by norm_num)

/-- Primer 3, korak 3.
trditev: FIZ-SS-1/newtonovi-zakoni#p3-zakon
besedilo: »Zapišemo drugi zakon: $F_\mathrm{p} - F_\mathrm{g} = m\,a$.« -/
theorem p3_zakon (m a Fp Fg : ℝ) : Newton2 m a [Fp, -Fg] ↔ Fp - Fg = m * a := by simp [Newton2, sub_eq_add_neg]

/-- Primer 3, korak 4.
trditev: FIZ-SS-1/newtonovi-zakoni#p3-izrazimo
besedilo: »Izrazimo: $F_\mathrm{p} = m\,g + m\,a = m\,(g + a)$.« -/
theorem p3_izrazimo (m a g Fp : ℝ) : (Newton2 m a [Fp, -(m * g)] ↔ Fp = m * g + m * a) ∧ m * g + m * a = m * (g + a) := by
  rw [p3_zakon]; exact ⟨sub_eq_iff_eq_add', by ring⟩

/-- Primer 3, korak 5.
trditev: FIZ-SS-1/newtonovi-zakoni#p3-vstavimo
besedilo: »Vstavimo: $F_\mathrm{p} = 70\,\mathrm{kg}\cdot(9{,}8 + 1{,}2)\,\mathrm{m/s^2} = 70\cdot 11\,\mathrm{N} = 770\,\mathrm{N}$.« -/
theorem p3_vstavimo (Fp : ℝ) : (Newton2 70 1.2 [Fp, -(70 * 9.8)] ↔ Fp = 70 * (9.8 + 1.2)) ∧
    (70 * (9.8 + 1.2) : ℝ) = 70 * 11 ∧ (70 * 11 : ℝ) = 770 := by
  rw [(p3_izrazimo _ _ _ _).1, (p3_izrazimo 70 1.2 9.8 0).2]; norm_num

/-- Primer 3, korak 6: splošno je pri pospešku navzgor (m, a > 0) sila podlage večja od teže.
trditev: FIZ-SS-1/newtonovi-zakoni#p3-primerjava
besedilo: »teža je $70\cdot 9{,}8 = 686\,\mathrm{N}$, rezultanta $770\,\mathrm{N} - 686\,\mathrm{N} = 84\,\mathrm{N} = m\,a$ kaže navzgor. Tehtnica kaže več« -/
theorem p3_primerjava (m a g Fp : ℝ) (hm : 0 < m) (ha : 0 < a) (h : Newton2 m a [Fp, -(m * g)]) :
    (70 * 9.8 : ℝ) = 686 ∧ (770 - 686 : ℝ) = 84 ∧ (70 * 1.2 : ℝ) = 84 ∧ m * g < Fp := by
  rw [p3_zakon] at h
  exact ⟨by norm_num, by norm_num, by norm_num, by linarith [mul_pos hm ha]⟩

example := p3_primerjava 70 1.2 9.8 770 (by norm_num) (by norm_num) (by norm_num [Newton2])

/-- Primer 3, odgovor.
trditev: FIZ-SS-1/newtonovi-zakoni#p3-odgovor
besedilo: »tehtnica kaže silo $770\,\mathrm{N}$.« -/
theorem p3_odgovor (Fp : ℝ) (h : Newton2 70 1.2 [Fp, -(70 * 9.8)]) : Fp = 770 := by
  rw [(p3_vstavimo Fp).1.1 h]; norm_num

example := p3_odgovor 770 (by norm_num [Newton2])

/-! ## Primer 4 -/

/-- Primer 4, obrazec; iz njega je a = F/m − g.
trditev: FIZ-SS-1/newtonovi-zakoni#p4-obrazec
besedilo: »$F - F_\mathrm{g} = m\,a$, kjer je $F_\mathrm{g} = m\,g$« -/
theorem p4_obrazec (F Fg m a g : ℝ) (hm : m ≠ 0) (hg : Fg = m * g) :
    (Newton2 m a [F, -Fg] ↔ F - Fg = m * a) ∧ (Newton2 m a [F, -Fg] ↔ a = F / m - g) := by
  refine ⟨p3_zakon m a F Fg, ?_⟩
  rw [p3_zakon, hg, eq_sub_iff_add_eq, eq_div_iff hm]
  constructor <;> intro h <;> linarith

example := p4_obrazec 30 19.6 2 5.2 9.8 (by norm_num) (by norm_num)

/-- Primer 4, korak 2.
trditev: FIZ-SS-1/newtonovi-zakoni#p4-teza
besedilo: »Teža: $F_\mathrm{g} = 549\,000\,\mathrm{kg} \cdot 9{,}8\,\mathrm{m/s^2} = 5\,380\,200\,\mathrm{N}$.« -/
theorem p4_teza : (549 * 1000 : ℝ) = 549000 ∧ (549000 * 9.8 : ℝ) = 5380200 := by norm_num

/-- Primer 4, rešitev: a na desetinko 4,0; brez teže 13,8; pri isti sili F > 0 manjša masa da večji pospešek F/m − g.
trditev: FIZ-SS-1/newtonovi-zakoni#p4-resitev
besedilo: »$F_\mathrm{r} = 7\,600\,000\,\mathrm{N} - 5\,380\,200\,\mathrm{N} = 2\,219\,800\,\mathrm{N}$, $a = \dfrac{2\,219\,800\,\mathrm{N}}{549\,000\,\mathrm{kg}} \approx 4{,}0\,\mathrm{m/s^2}$. Brez teže bi dobil napačnih $13{,}8\,\mathrm{m/s^2}$. Med letom gorivo zgoreva, masa pada, zato pospešek raste.« -/
theorem p4_resitev (a b F m M : ℝ) (h : Newton2 549000 a [7600000, -5380200]) (hb : Newton2 549000 b [7600000]) (hF : 0 < F)
    (hm : 0 < m) (hM : m < M) : (7600000 - 5380200 : ℝ) = 2219800 ∧ a = 2219800 / 549000 ∧ |a - 4.0| < 0.05 ∧ |b - 13.8| < 0.05 ∧
      F / M - 9.8 < F / m - 9.8 := by
  rw [pospesek (by norm_num)] at h hb
  norm_num at h hb
  subst h hb
  refine ⟨by norm_num, by norm_num, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, ?_⟩
  linarith [div_lt_div_of_pos_left hF hm hM]

example := p4_resitev (2219800 / 549000) (7600000 / 549000) 1 1 2 (by norm_num [Newton2]) (by norm_num [Newton2]) (by norm_num)
  (by norm_num) (by norm_num)

/-! ## Primer 5 -/

/-- Primer 5, obrazec: iz 2. zakona za vsak voziček (vrv vleče prednjega z −Fvr, zadnjega s Fvr) sledita obe enačbi in obratno.
trditev: FIZ-SS-1/newtonovi-zakoni#p5-obrazec
besedilo: »Sistem oba vozička: $F = (m_1 + m_2)\,a$; sistem samo zadnji voziček: $F_\mathrm{vr} = m_2\,a$« -/
theorem p5_obrazec (m₁ m₂ a F Fv : ℝ) :
    (Newton2 m₁ a [F, -Fv] ∧ Newton2 m₂ a [Fv]) ↔ (F = (m₁ + m₂) * a ∧ Fv = m₂ * a) := by
  simp only [Newton2, List.sum_cons, List.sum_nil, add_zero]
  constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨by linarith, by linarith⟩

/-- Primer 5, korak 2: iz obeh enačb gibanja.
trditev: FIZ-SS-1/newtonovi-zakoni#p5-pospesek
besedilo: »Pospešek: $a = \dfrac{18\,\mathrm{N}}{4\,\mathrm{kg} + 2\,\mathrm{kg}} = 3\,\mathrm{m/s^2}$.« -/
theorem p5_pospesek (a Fv : ℝ) (h : Newton2 4 a [18, -Fv] ∧ Newton2 2 a [Fv]) : a = 18 / (4 + 2) ∧ (18 / (4 + 2) : ℝ) = 3 := by
  have := ((p5_obrazec 4 2 a 18 Fv).1 h).1
  exact ⟨by linarith, by norm_num⟩

example := p5_pospesek 3 6 (by norm_num [Newton2])

/-- Primer 5, korak 3.
trditev: FIZ-SS-1/newtonovi-zakoni#p5-vrv
besedilo: »Zdaj za sistem izberi samo zadnji voziček. Sila vrvi je zanj zunanja in je edina vodoravna sila: $F_\mathrm{vr} = 2\,\mathrm{kg}\cdot 3\,\mathrm{m/s^2} = 6\,\mathrm{N}$.« -/
theorem p5_vrv (Fv : ℝ) : (Newton2 2 3 [Fv] ↔ Fv = 2 * 3) ∧ (2 * 3 : ℝ) = 6 := ⟨zadnji_vozicek 2 3 Fv, by norm_num⟩

/-- Primer 5, korak 4.
trditev: FIZ-SS-1/newtonovi-zakoni#p5-preizkus
besedilo: »Preizkus s prednjim vozičkom: ti ga vlečeš z $18\,\mathrm{N}$ naprej, vrv pa ga po tretjem zakonu vleče s $6\,\mathrm{N}$ nazaj. Rezultanta je $18\,\mathrm{N} - 6\,\mathrm{N} = 12\,\mathrm{N}$, kar je res $4\,\mathrm{kg}\cdot 3\,\mathrm{m/s^2} = 12\,\mathrm{N}$.« -/
theorem p5_preizkus : ([18, -6] : List ℝ).sum = 18 - 6 ∧ (18 - 6 : ℝ) = 12 ∧ (4 * 3 : ℝ) = 12 ∧ Newton2 4 3 [18, -6] := by
  norm_num [Newton2]

/-- Primer 5, odgovor: sistem enačb ima natanko to rešitev.
trditev: FIZ-SS-1/newtonovi-zakoni#p5-odgovor
besedilo: »vozička pospešujeta s $3\,\mathrm{m/s^2}$, vrv vleče zadnji voziček s silo $6\,\mathrm{N}$.« -/
theorem p5_odgovor (a Fv : ℝ) : (Newton2 4 a [18, -Fv] ∧ Newton2 2 a [Fv]) ↔ a = 3 ∧ Fv = 6 := by
  rw [p5_obrazec]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨by linarith, by linarith⟩
  · rintro ⟨rfl, rfl⟩; norm_num

/-! ## Pogoste napake in povzetek -/

/-- Brez rezultante je lega x(t) = x(0) + t·v(0): enakomerno gibanje (vektorsko; m ≠ 0).
trditev: FIZ-SS-1/newtonovi-zakoni#napaka-gibanje
besedilo: »Po prvem zakonu telo brez rezultante sil nadaljuje enakomerno gibanje.« -/
theorem napaka_gibanje {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (m : ℝ) (hm : m ≠ 0) (x v a F : ℝ → E)
    (hx : ∀ t, HasDerivAt x (v t) t) (hv : ∀ t, HasDerivAt v (a t) t) (hN : ∀ t, F t = m • a t) (hF : ∀ t, F t = 0) (t : ℝ) :
    v t = v 0 ∧ x t = x 0 + t • v 0 := by
  refine ⟨stalna hm hv hN hF t 0, ?_⟩
  have hd : ∀ t, HasDerivAt (fun t => x t - t • v 0) 0 t := fun t => by
    refine ((hx t).sub ((hasDerivAt_id t).smul_const (v 0))).congr_deriv ?_
    rw [one_smul, stalna hm hv hN hF t 0, sub_self]
  have := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t 0
  simp only [zero_smul, sub_zero] at this
  rw [← this]; abel

example := napaka_gibanje 2 (by norm_num) (fun t => t * (3 : ℝ)) (fun _ => 3) (fun _ => 0) (fun _ => 0)
  (fun t => by simpa using (hasDerivAt_id t).mul_const (3 : ℝ)) (fun t => hasDerivAt_const t 3) (fun _ => by simp) (fun _ => rfl) 1

/-- Vlečna sila F in nasprotna sila R (trenje ali teža): a = (F − R)/m; za R ≠ 0 sta F/m in (F + R)/m napačna.
trditev: FIZ-SS-1/newtonovi-zakoni#napaka-rezultanta
besedilo: »V $F_\mathrm{r} = m\,a$ nastopa rezultanta: sile v nasprotnih smereh odštevamo, tudi trenje in težo.« -/
theorem napaka_rezultanta (F R m a : ℝ) (hm : m ≠ 0) (hR : R ≠ 0) (h : Newton2 m a [F, -R]) :
    a = (F - R) / m ∧ a ≠ F / m ∧ a ≠ (F + R) / m := by
  rw [p3_zakon] at h
  refine ⟨by rw [eq_div_iff hm]; linarith, fun e => hR ?_, fun e => hR ?_⟩ <;> rw [eq_div_iff hm] at e <;> linarith

example := napaka_rezultanta 50 20 10 3 (by norm_num) (by norm_num) (by norm_num [Newton2])

/-- Voziček, na katerega deluje le tvoja sila F ≠ 0, pospešuje, čeprav nate deluje −F.
trditev: FIZ-SS-1/newtonovi-zakoni#napaka-akcija
besedilo: »Zato se npr. voziček, ki ga potiskaš, lahko giblje, čeprav on tebe potiska nazaj z enako veliko silo.« -/
theorem napaka_akcija (F G m a : ℝ) (hF : F ≠ 0) (h3 : G = -F) (h : Newton2 m a [F]) : |G| = |F| ∧ F + G = 0 ∧ a ≠ 0 := by
  refine ⟨by rw [h3, abs_neg], by rw [h3]; ring, ?_⟩
  rintro rfl
  simp [Newton2] at h; exact hF h

example := napaka_akcija 10 (-10) 5 2 (by norm_num) (by norm_num) (by norm_num [Newton2])

/-- Ista masa m > 0, manjši g: teža je manjša.
trditev: FIZ-SS-1/newtonovi-zakoni#napaka-luna
besedilo: »manjša je njegova teža, ker je $g$ tam manjši« -/
theorem napaka_luna (m g gL : ℝ) (hm : 0 < m) (hg : gL < g) : m * gL < m * g := mul_lt_mul_of_pos_left hg hm

example := napaka_luna 80 9.8 1.6 (by norm_num) (by norm_num)

/-- Ista sila F na telesi z masama m in M: m·a = M·A; pri M = 2m je pospešek polovičen.
trditev: FIZ-SS-1/newtonovi-zakoni#napaka-obratno
besedilo: »Pospešek je obratno sorazmeren z maso: ista sila da telesu z dvakrat večjo maso pol manjši pospešek.« -/
theorem napaka_obratno (F m M a A : ℝ) (hm : 0 < m) (h1 : Newton2 m a [F]) (h2 : Newton2 M A [F]) :
    m * a = M * A ∧ (M = 2 * m → A = a / 2) := by
  simp only [Newton2, List.sum_cons, List.sum_nil, add_zero] at h1 h2
  refine ⟨by linarith, ?_⟩
  rintro rfl
  exact mul_left_cancel₀ hm.ne' (by linarith)

example := (napaka_obratno 20 10 20 2 1 (by norm_num) (by norm_num [Newton2]) (by norm_num [Newton2])).2 (by norm_num)

/-- Povzetek 1. zakona: telo z v(0) = 0 ostane na mestu, sicer x(t) = x(0) + t·v(0).
trditev: FIZ-SS-1/newtonovi-zakoni#povzetek-prvi
besedilo: »**1. zakon:** če je $F_\mathrm{r} = 0$, telo miruje ali se enakomerno giblje po premici.« -/
theorem povzetek_prvi {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (m : ℝ) (hm : m ≠ 0) (x v a F : ℝ → E)
    (hx : ∀ t, HasDerivAt x (v t) t) (hv : ∀ t, HasDerivAt v (a t) t) (hN : ∀ t, F t = m • a t) (hF : ∀ t, F t = 0) :
    (∀ t, x t = x 0) ∨ (v 0 ≠ 0 ∧ ∀ t, x t = x 0 + t • v 0) := by
  by_cases h : v 0 = 0
  · exact Or.inl fun t => by rw [(napaka_gibanje m hm x v a F hx hv hN hF t).2, h, smul_zero, add_zero]
  · exact Or.inr ⟨h, fun t => (napaka_gibanje m hm x v a F hx hv hN hF t).2⟩

example := povzetek_prvi 2 (by norm_num) (fun t => t * (3 : ℝ)) (fun _ => 3) (fun _ => 0) (fun _ => 0)
  (fun t => by simpa using (hasDerivAt_id t).mul_const (3 : ℝ)) (fun t => hasDerivAt_const t 3) (fun _ => by simp) (fun _ => rfl)

/-- Povzetek 2. zakona (m > 0).
trditev: FIZ-SS-1/newtonovi-zakoni#povzetek-drugi
besedilo: »**2. zakon:** $F_\mathrm{r} = m\,a$; pospešek ima smer rezultante.« -/
theorem povzetek_drugi {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (m : ℝ) (hm : 0 < m) (F a : E) :
    F = m • a ↔ SameRay ℝ a F ∧ ‖F‖ = m * ‖a‖ := by rw [smer_velikost hm, SameRay.sameRay_comm]

example := povzetek_drugi 2 (by norm_num) (6 : ℝ) 3

/-- Povzetek sistema: telesa i z istim pospeškom a, notranje sile f, zunanje z; vsota notranjih je 0 in Σz = (Σm)·a.
trditev: FIZ-SS-1/newtonovi-zakoni#povzetek-sistem
besedilo: »**Notranje sile** (med telesi sistema) se v vsoti izničijo; pospešek sistema določajo **zunanje sile** in skupna masa.« -/
theorem povzetek_sistem {ι E : Type*} [Fintype ι] [NormedAddCommGroup E] [InnerProductSpace ℝ E] (m : ι → ℝ) (a : E) (z : ι → E)
    (f : ι → ι → E) (h3 : ∀ i j, f i j = -f j i) (h2 : ∀ i, z i + ∑ j, f i j = m i • a) :
    ∑ i, ∑ j, f i j = 0 ∧ ∑ i, z i = (∑ i, m i) • a := by
  have h := notranje_nic f h3
  refine ⟨h, ?_⟩
  rw [Finset.sum_smul, ← Finset.sum_congr rfl fun i _ => h2 i, Finset.sum_add_distrib, h, add_zero]

example := povzetek_sistem (ι := Fin 2) (E := ℝ) (![4, 2]) 3 (![18, 0]) (![![0, -6], ![6, 0]])
  (fun i j => by fin_cases i <;> fin_cases j <;> simp) (fun i => by fin_cases i <;> norm_num)

/-! ## Drugače -/

/-- Analogija: 40 € na dve ali štiri osebe; pri isti rezultanti dvojna masa da pol manjši pospešek.
trditev: FIZ-SS-1/newtonovi-zakoni#racun
besedilo: »Isti neto priliv $40\,€$ dvigne stanje na osebo v dvočlanski družini za $20\,€$, v štiričlanski le za $10\,€$. Isto velja za $a = \dfrac{F_\mathrm{r}}{m}$: ista rezultanta, dvojna masa, pol manjši pospešek.« -/
theorem racun (F m a A : ℝ) (hm : m ≠ 0) (h1 : Newton2 m a [F]) (h2 : Newton2 (2 * m) A [F]) :
    (40 / 2 : ℝ) = 20 ∧ (40 / 4 : ℝ) = 10 ∧ a = F / m ∧ A = a / 2 :=
  ⟨by norm_num, by norm_num, by simpa using (pospesek hm).1 h1,
    (dvojna F m a (2 * a) A hm h1 (by simp [Newton2] at *; linarith) h2).2⟩

example := racun 20 10 2 1 (by norm_num) (by norm_num [Newton2]) (by norm_num [Newton2])

/-- Prvi zakon iz drugega (m ≠ 0).
trditev: FIZ-SS-1/newtonovi-zakoni#poseben-primer
besedilo: »Če je $F_\mathrm{r} = 0$, je $a = 0$, torej se hitrost ne spreminja« -/
theorem poseben_primer {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (m : ℝ) (hm : m ≠ 0) (v a F : ℝ → E)
    (hv : ∀ t, HasDerivAt v (a t) t) (hN : ∀ t, F t = m • a t) (hF : ∀ t, F t = 0) (t t' : ℝ) : a t = 0 ∧ v t = v t' := by
  refine ⟨?_, stalna hm hv hN hF t t'⟩
  have := hN t
  rw [hF t] at this
  exact (smul_eq_zero.1 this.symm).resolve_left hm

example := poseben_primer 2 (by norm_num) (fun _ => (3 : ℝ)) (fun _ => 0) (fun _ => 0) (fun t => hasDerivAt_const t 3)
  (fun _ => by simp) (fun _ => rfl) 0 1

/-- Vzajemno delovanje: na telo 2 deluje F₁₂, na telo 1 pa F₂₁ = −F₁₂; velikosti pospeškov, manjša masa pospeši bolj.
trditev: FIZ-SS-1/newtonovi-zakoni#vzajemni-pospeski
besedilo: »Pospeška sta po velikosti $a_1 = F/m_1$ in $a_2 = F/m_2$, zato telo z manjšo maso pospeši bolj.« -/
theorem vzajemni_pospeski {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (m₁ m₂ : ℝ) (F₁₂ F₂₁ a₁ a₂ : E) (h1 : 0 < m₁)
    (h2 : 0 < m₂) (h3 : F₂₁ = -F₁₂) (hF : F₁₂ ≠ 0) (hN1 : F₂₁ = m₁ • a₁) (hN2 : F₁₂ = m₂ • a₂) :
    ‖a₁‖ = ‖F₁₂‖ / m₁ ∧ ‖a₂‖ = ‖F₁₂‖ / m₂ ∧ (‖a₂‖ < ‖a₁‖ ↔ m₁ < m₂) := by
  have e1 : ‖a₁‖ = ‖F₁₂‖ / m₁ := by
    rw [eq_div_iff h1.ne', ← norm_neg F₁₂, ← h3, ((smer_velikost h1 _ _).1 hN1).2, mul_comm]
  have e2 : ‖a₂‖ = ‖F₁₂‖ / m₂ := by
    rw [eq_div_iff h2.ne', mul_comm]; exact ((smer_velikost h2 _ _).1 hN2).2.symm
  exact ⟨e1, e2, by rw [e1, e2, div_lt_div_iff_of_pos_left (norm_pos_iff.2 hF) h2 h1]⟩

example := vzajemni_pospeski 2 3 (6 : ℝ) (-6) (-3) 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Ravninski vektorski zakon velja natanko tedaj, ko velja za vodoravno (0) in navpično (1) komponento posebej.
trditev: FIZ-SS-1/newtonovi-zakoni#dve-smeri
besedilo: »Drugi zakon velja za vsako smer posebej: vodoravne sile določajo vodoravni pospešek, navpične navpičnega.« -/
theorem dve_smeri (m : ℝ) (F a : Fin 2 → ℝ) : F = m • a ↔ F 0 = m * a 0 ∧ F 1 = m * a 1 := by
  rw [funext_iff, Fin.forall_fin_two]; simp

/-! ## Preveri se -/

/-- Voziček 25 kg, 60 N, upori 10 N: brez uporov (napačno) 2,4.
trditev: FIZ-SS-1/newtonovi-zakoni#k-voz-24
besedilo: »Vstavil si samo potisno silo. V $F_\mathrm{r} = m\,a$ spada rezultanta, upore odštej.« -/
theorem k_voz_24 (a : ℝ) (h : Newton2 25 a [60, -10]) : (60 / 25 : ℝ) = 2.4 ∧ a ≠ 2.4 ∧ a = (60 - 10) / 25 := by
  have := (pospesek (by norm_num)).1 h
  norm_num at this; subst this; norm_num

example := k_voz_24 2 (by norm_num [Newton2])

/-- Prišteti upori dajo napačnih 2,8.
trditev: FIZ-SS-1/newtonovi-zakoni#k-voz-28
besedilo: »Upore si prištel. Kažejo nasprotno od potiska, zato jih odštejemo.« -/
theorem k_voz_28 (a : ℝ) (h : Newton2 25 a [60, -10]) : ((60 + 10) / 25 : ℝ) = 2.8 ∧ a ≠ 2.8 := by
  have := (pospesek (by norm_num)).1 h
  norm_num at this; subst this; norm_num

example := k_voz_28 2 (by norm_num [Newton2])

/-- Samo upori dajo 0,4.
trditev: FIZ-SS-1/newtonovi-zakoni#k-voz-04
besedilo: »To je pospešek samo zaradi uporov ($10/25$). Na voziček delujeta obe sili.« -/
theorem k_voz_04 (a : ℝ) (h : Newton2 25 a [60, -10]) : (10 / 25 : ℝ) = 0.4 ∧ a ≠ 0.4 := by
  have := (pospesek (by norm_num)).1 h
  norm_num at this; subst this; norm_num

example := k_voz_04 2 (by norm_num [Newton2])

/-- Pravilni račun.
trditev: FIZ-SS-1/newtonovi-zakoni#k-voz
besedilo: »Rezultanta je $60\,\mathrm{N} - 10\,\mathrm{N} = 50\,\mathrm{N}$, torej $a = \dfrac{50\,\mathrm{N}}{25\,\mathrm{kg}} = 2\,\mathrm{m/s^2}$.« -/
theorem k_voz (a : ℝ) : ([60, -10] : List ℝ).sum = 60 - 10 ∧ (60 - 10 : ℝ) = 50 ∧ (Newton2 25 a [60, -10] ↔ a = 50 / 25) ∧
    (50 / 25 : ℝ) = 2 := by
  rw [pospesek (by norm_num)]; norm_num

/-- Mirujoča knjiga (a = 0): sila podlage je enako velika kot teža.
trditev: FIZ-SS-1/newtonovi-zakoni#k-knjiga
besedilo: »pri mirujoči knjigi enako veliki, ker delujeta na isto telo« -/
theorem k_knjiga (m g Fp : ℝ) : Newton2 m 0 [Fp, -(m * g)] ↔ Fp = m * g := by
  rw [p3_zakon, mul_zero, sub_eq_zero]

/-- Plošček: brez rezultante ostane hitrost 3 (m ≠ 0).
trditev: FIZ-SS-1/newtonovi-zakoni#k-ploscek
besedilo: »Rezultanta je nič, zato je po drugem zakonu tudi pospešek nič: hitrost ostane $3\,\mathrm{m/s}$« -/
theorem k_ploscek (m a : ℝ) (x v : ℝ → ℝ) (hm : m ≠ 0) (hN : Newton2 m a [0]) (h : Giblje x v a 3) : a = 0 ∧ ∀ t, v t = 3 := by
  have e : a = 0 := by simpa using (pospesek hm).1 hN
  exact ⟨e, fun t => by rw [h.v_enacba, e]; ring⟩

example := k_ploscek 0.2 0 _ _ (by norm_num) (by simp [Newton2]) (vzorec 0 3)

/-- Razvrščanje štirih vozičkov: pospeški naraščajo; največjega ima voziček z najmanjšo silo in najmanjšo maso.
trditev: FIZ-SS-1/newtonovi-zakoni#k-razvrsti
besedilo: »Pospeški so $a = \dfrac{F_\mathrm{r}}{m}$: $1{,}5$; $2$; $3$ in $4\,\mathrm{m/s^2}$. Niti sila niti masa sama ne določi vrstnega reda: največji pospešek ima voziček z najmanjšo silo, ker ima zelo majhno maso.« -/
theorem k_razvrsti (a₁ a₂ a₃ a₄ : ℝ) (h1 : Newton2 20 a₁ [30]) (h2 : Newton2 30 a₂ [60]) (h3 : Newton2 15 a₃ [45])
    (h4 : Newton2 5 a₄ [20]) : a₁ = 1.5 ∧ a₂ = 2 ∧ a₃ = 3 ∧ a₄ = 4 ∧ a₁ < a₂ ∧ a₂ < a₃ ∧ a₃ < a₄ ∧
      (∀ F ∈ ([30, 60, 45] : List ℝ), 20 < F) ∧ ∀ m ∈ ([20, 30, 15] : List ℝ), 5 < m := by
  simp only [Newton2, List.sum_cons, List.sum_nil, add_zero] at h1 h2 h3 h4
  have e1 : a₁ = 1.5 := by linarith
  have e2 : a₂ = 2 := by linarith
  have e3 : a₃ = 3 := by linarith
  have e4 : a₄ = 4 := by linarith
  subst e1 e2 e3 e4
  norm_num

example := (k_razvrsti 1.5 2 3 4 (by norm_num [Newton2]) (by norm_num [Newton2]) (by norm_num [Newton2])
  (by norm_num [Newton2])).2.2.2.2.2.2.2.1 30 (by simp)

/-- Graf a(F): obrnjeno razmerje 2/30 da 0,07 (na stotinko); masa je F/a (a ≠ 0).
trditev: FIZ-SS-1/newtonovi-zakoni#k-masa-007
besedilo: »Delil si pospešek s silo. Masa je $m = \dfrac{F_\mathrm{r}}{a}$, sila je v števcu.« -/
theorem k_masa_007 (m a F : ℝ) (ha : a ≠ 0) (h : Newton2 m a [F]) : |(2 / 30 : ℝ) - 0.07| < 0.005 ∧ m = F / a := by
  simp only [Newton2, List.sum_cons, List.sum_nil, add_zero] at h
  exact ⟨by rw [abs_lt]; norm_num, by rw [eq_div_iff ha, h]⟩

example := k_masa_007 15 2 30 (by norm_num) (by norm_num [Newton2])

/-- Zmnožek 30·2 = 60 ni masa.
trditev: FIZ-SS-1/newtonovi-zakoni#k-masa-60
besedilo: »Pomnožil si silo in pospešek. Iz $F_\mathrm{r} = m\,a$ sledi $m = \dfrac{F_\mathrm{r}}{a}$.« -/
theorem k_masa_60 (m a F : ℝ) (ha : a ≠ 0) : (30 * 2 : ℝ) = 60 ∧ (60 : ℝ) ≠ 30 / 2 ∧ (F = m * a ↔ m = F / a) := by
  rw [eq_div_iff ha]; exact ⟨by norm_num, by norm_num, eq_comm⟩

example := k_masa_60 15 2 30 (by norm_num)

/-- Zmnožek 60·4 = 240 ni masa.
trditev: FIZ-SS-1/newtonovi-zakoni#k-masa-240
besedilo: »Pomnožil si silo in pospešek ($60\,\mathrm{N}\cdot 4\,\mathrm{m/s^2}$). Masa je $m = \dfrac{F_\mathrm{r}}{a}$.« -/
theorem k_masa_240 (m a F : ℝ) (ha : a ≠ 0) (h : F = m * a) : (60 * 4 : ℝ) = 240 ∧ (240 : ℝ) ≠ 60 / 4 ∧ m = F / a := by
  rw [eq_div_iff ha]; exact ⟨by norm_num, by norm_num, h.symm⟩

example := k_masa_240 15 4 60 (by norm_num) (by norm_num)

/-- Masa iz obeh točk grafa.
trditev: FIZ-SS-1/newtonovi-zakoni#k-masa
besedilo: »Pri $F_\mathrm{r} = 30\,\mathrm{N}$ je $a = 2\,\mathrm{m/s^2}$, zato je $m = \dfrac{30\,\mathrm{N}}{2\,\mathrm{m/s^2}} = 15\,\mathrm{kg}$. Enako dobiš pri $60\,\mathrm{N}$ in $4\,\mathrm{m/s^2}$.« -/
theorem k_masa (m : ℝ) : (Newton2 m 2 [30] ↔ m = 30 / 2) ∧ (30 / 2 : ℝ) = 15 ∧ (Newton2 m 4 [60] ↔ m = 15) := by
  simp only [Newton2, List.sum_cons, List.sum_nil, add_zero]
  refine ⟨?_, by norm_num, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Nina: s prištetim pospeškom (napačno) 696; pri pojemku a je F_p = m(g − a).
trditev: FIZ-SS-1/newtonovi-zakoni#k-nina-696
besedilo: »Pospešek si prištel kot v Primeru 3. Dvigalo zavira, pospešek kaže navzdol, zato ga odštej: $F_\mathrm{p} = m\,(g - a)$.« -/
theorem k_nina_696 (m g a Fp : ℝ) : (60 * (9.8 + 1.8) : ℝ) = 696 ∧ (Newton2 m (-a) [Fp, -(m * g)] ↔ Fp = m * (g - a)) := by
  refine ⟨by norm_num, ?_⟩
  rw [p3_zakon]; constructor <;> intro h <;> linarith

/-- Nina: 588 N je teža; tehtnica kaže težo natanko pri a = 0 (m ≠ 0).
trditev: FIZ-SS-1/newtonovi-zakoni#k-nina-588
besedilo: »To je teža. Tehtnica kaže težo le, ko se dvigalo giblje enakomerno ali miruje.« -/
theorem k_nina_588 (m g a Fp : ℝ) (hm : m ≠ 0) (h : Newton2 m a [Fp, -(m * g)]) : (60 * 9.8 : ℝ) = 588 ∧ (Fp = m * g ↔ a = 0) := by
  rw [p3_zakon] at h
  refine ⟨by norm_num, ?_⟩
  rw [← sub_eq_zero, h, mul_eq_zero, or_iff_right hm]

example := k_nina_588 60 9.8 (-1.8) 480 (by norm_num) (by norm_num [Newton2])

/-- Nina: 108 N je le m·a.
trditev: FIZ-SS-1/newtonovi-zakoni#k-nina-108
besedilo: »To je samo $m\,a$, rezultanta. Tehtnica kaže silo podlage, ne rezultante.« -/
theorem k_nina_108 (Fp : ℝ) (h : Newton2 60 (-1.8) [Fp, -(60 * 9.8)]) : (60 * 1.8 : ℝ) = 108 ∧ |Fp - 60 * 9.8| = 108 ∧ Fp ≠ 108 := by
  rw [p3_zakon] at h
  have e : Fp = 480 := by linarith
  subst e; norm_num [abs_of_neg]

example := k_nina_108 480 (by norm_num [Newton2])

/-- Nina: pravilni račun, manj od teže 588.
trditev: FIZ-SS-1/newtonovi-zakoni#k-nina
besedilo: »Pozitivna smer naj bo navzgor; pospešek je $-1{,}8\,\mathrm{m/s^2}$. Iz $F_\mathrm{p} - m\,g = m\,a$ sledi $F_\mathrm{p} = 60\,\mathrm{kg}\cdot(9{,}8 - 1{,}8)\,\mathrm{m/s^2} = 480\,\mathrm{N}$, manj od teže $588\,\mathrm{N}$.« -/
theorem k_nina (Fp : ℝ) : (Newton2 60 (-1.8) [Fp, -(60 * 9.8)] ↔ Fp = 60 * (9.8 - 1.8)) ∧ (60 * (9.8 - 1.8) : ℝ) = 480 ∧
    (60 * 9.8 : ℝ) = 588 ∧ (480 : ℝ) < 588 := by
  rw [p3_zakon]
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Astronavt 80 kg in 160 N; postaja (masa M > 0) dobi −160 N in tudi pospeši.
trditev: FIZ-SS-1/newtonovi-zakoni#k-astronavt
besedilo: »Na astronavta deluje le sila stene, $a = \dfrac{160\,\mathrm{N}}{80\,\mathrm{kg}} = 2\,\mathrm{m/s^2}$. Sila astronavta deluje na steno (postajo) in pospeši njo.« -/
theorem k_astronavt (a M A : ℝ) (hM : 0 < M) (hA : Newton2 M A [-160]) :
    (Newton2 80 a [160] ↔ a = 160 / 80) ∧ (160 / 80 : ℝ) = 2 ∧ A ≠ 0 := by
  rw [pospesek (by norm_num)]
  rw [pospesek hM.ne'] at hA
  refine ⟨by simp, by norm_num, ?_⟩
  rw [hA]; exact div_ne_zero (by norm_num) hM.ne'

example := k_astronavt 2 400000 (-0.0004) (by norm_num) (by norm_num [Newton2])

/-- Drsalca: 3 je pospešek lažjega.
trditev: FIZ-SS-1/newtonovi-zakoni#k-drsalca-3
besedilo: »To je pospešek lažjega drsalca ($150/50$). Težji ima večjo maso.« -/
theorem k_drsalca_3 (a : ℝ) : (Newton2 50 a [150] ↔ a = 150 / 50) ∧ (150 / 50 : ℝ) = 3 ∧ (50 : ℝ) < 75 := by
  rw [pospesek (by norm_num)]; norm_num

/-- Drsalca: z vsoto mas (napačno) 1,2.
trditev: FIZ-SS-1/newtonovi-zakoni#k-drsalca-12
besedilo: »Silo si delil z vsoto mas. Na težjega deluje le sila lažjega, deli z njegovo maso.« -/
theorem k_drsalca_12 (a : ℝ) (h : Newton2 75 a [150]) : (150 / (50 + 75) : ℝ) = 1.2 ∧ a ≠ 1.2 ∧ a = 150 / 75 := by
  have := (pospesek (by norm_num)).1 h
  norm_num at this; subst this; norm_num

example := k_drsalca_12 2 (by norm_num [Newton2])

/-- Drsalca: težji 75 kg dobi 150 N, lažji 50 kg silo −150 N in pospešek velikosti 3.
trditev: FIZ-SS-1/newtonovi-zakoni#k-drsalca
besedilo: »Na težjega deluje $150\,\mathrm{N}$, zato je $a = \dfrac{150\,\mathrm{N}}{75\,\mathrm{kg}} = 2\,\mathrm{m/s^2}$. Lažji dobi po tretjem zakonu enako veliko silo nazaj in pospešek $3\,\mathrm{m/s^2}$.« -/
theorem k_drsalca (a b : ℝ) (hb : Newton2 50 b [-150]) : (Newton2 75 a [150] ↔ a = 150 / 75) ∧ (150 / 75 : ℝ) = 2 ∧ |b| = 3 := by
  rw [pospesek (by norm_num)] at hb ⊢
  refine ⟨by simp, by norm_num, ?_⟩
  rw [hb]; norm_num [abs_of_neg]

example := k_drsalca 2 (-3) (by norm_num [Newton2])

/-- Vrv: sila vrvi je pri m₁, a > 0 manjša od vlečne sile F, razlika je m₁·a.
trditev: FIZ-SS-1/newtonovi-zakoni#k-vrv-24
besedilo: »Vlečna sila deluje na prednji voziček, ne na zadnjega. Del nje pospešuje prednji voziček, zato je sila vrvi manjša: $F_\mathrm{vr} = m_2\,a$.« -/
theorem k_vrv_24 (m₁ m₂ a F Fv : ℝ) (h1 : 0 < m₁) (ha : 0 < a) (h : Newton2 m₁ a [F, -Fv] ∧ Newton2 m₂ a [Fv]) :
    F - Fv = m₁ * a ∧ Fv < F ∧ Fv = m₂ * a := by
  obtain ⟨e1, e2⟩ := (p5_obrazec _ _ _ _ _).1 h
  have := mul_pos h1 ha
  exact ⟨by linarith, by linarith, e2⟩

example := k_vrv_24 3 5 3 24 15 (by norm_num) (by norm_num) (by norm_num [Newton2])

/-- Vrv: 9 je rezultanta na prednji voziček.
trditev: FIZ-SS-1/newtonovi-zakoni#k-vrv-9
besedilo: »To je $m_1\,a$, rezultanta na prednji voziček. Vrv vleče zadnji voziček, zato vzemi njegovo maso.« -/
theorem k_vrv_9 (a Fv : ℝ) (h : Newton2 3 a [24, -Fv] ∧ Newton2 5 a [Fv]) : 3 * a = 9 ∧ 24 - Fv = 9 ∧ Fv ≠ 9 := by
  obtain ⟨e1, e2⟩ := (p5_obrazec _ _ _ _ _).1 h
  exact ⟨by linarith, by linarith, fun e => by linarith⟩

example := k_vrv_9 3 15 (by norm_num [Newton2])

/-- Vrv: iz enačb za oba vozička natanko a = 24/8 = 3 in F_vr = 5·3 = 15.
trditev: FIZ-SS-1/newtonovi-zakoni#k-vrv
besedilo: »Za sistem obeh vozičkov je sila vrvi notranja, zato je $a = \dfrac{24\,\mathrm{N}}{3\,\mathrm{kg} + 5\,\mathrm{kg}} = 3\,\mathrm{m/s^2}$. Za zadnji voziček je sila vrvi zunanja in edina vodoravna sila: $F_\mathrm{vr} = 5\,\mathrm{kg}\cdot 3\,\mathrm{m/s^2} = 15\,\mathrm{N}$.« -/
theorem k_vrv (a Fv : ℝ) : ((Newton2 3 a [24, -Fv] ∧ Newton2 5 a [Fv]) ↔ a = 24 / (3 + 5) ∧ Fv = 5 * 3) ∧
    (24 / (3 + 5) : ℝ) = 3 ∧ (5 * 3 : ℝ) = 15 := by
  rw [p5_obrazec]
  refine ⟨?_, by norm_num, by norm_num⟩
  norm_num
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨by linarith, by linarith⟩
  · rintro ⟨rfl, rfl⟩; norm_num

end Evklid.Lekcije.FIZ_SS_1.NewtonoviZakoni
