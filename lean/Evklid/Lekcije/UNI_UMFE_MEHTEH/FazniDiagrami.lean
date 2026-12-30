/-
vir: content/lessons/UNI-UMFE-MEHTEH/fazni-diagrami.md
sha256: 6bc601f2c8fb865c4f936e940adf7f63c2f4a7b8cea96bf97bd36fd45e0e9661
Model: sestave so v masnih odstotkih, temperature v °C, mase v kg, deleži so števila med 0 in 1; enote so izpuščene. `Vzvod cA cB c₀ WA WB` je
masna bilanca zlitine s sestavo c₀ iz dveh faz (ali sestavin) s sestavama cA in cB: deleža imata vsoto 1 in ohrani se masa druge komponente;
`Zlitina` je ista bilanca z masami. Vsi deleži v primerih so izpeljani iz nje. Pravilo faz: `Ravn K P F` pomeni, da je v okolici ravnotežja
1 + P(K − 1) spremenljivk (temperatura in sestave P faz) vezanih s K(P − 1) neodvisnimi linearnimi (lineariziranimi) pogoji enakosti kemijskih
potencialov, F pa je razsežnost prostora dovoljenih sprememb; neodvisnost pogojev je predpostavka modela. Črta A₃ je daljica med (0; 912) in
(0,77; 727). »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta; »=« pri zaokroženih vrednostih je dokazan le kot ≈.
Ni v Leanu: diagrami in odčitane vrednosti (tališča, točke E in S, največje topnosti, sestava cementita), meritve ohlajevalnih krivulj, definicije
komponente, faze, likvidusa, solidusa in solvusa; da se preostala talina oziroma avstenit res obogati do točke E oziroma S (uporabljeno kot
sestava na krajišču vezne premice); zgradba (lamele, mreža cementita po mejah zrn), trdota in krhkost; izcejanje, peritektik, metastabilnost;
uporaba v stroki; enakost ploščinskega in masnega deleža; besedila nalog (podatki so v predpostavkah izrekov) in vprašanja. Reakcije
(L → α + β …) so navedene v lekciji kot dejstva.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_UMFE_MEHTEH.FazniDiagrami

open Module

/-- Zlitina z maso m in sestavo c₀ iz faz z masama mA, mB in sestavama cA, cB: ohranitev mase in ohranitev mase druge komponente. -/
structure Zlitina (cA cB c₀ m mA mB : ℝ) : Prop where
  masa : 0 < m
  vsota : mA + mB = m
  snov : cA * mA + cB * mB = c₀ * m

/-- Ista bilanca z masnima deležema WA in WB. -/
structure Vzvod (cA cB c₀ WA WB : ℝ) : Prop where
  vsota : WA + WB = 1
  snov : cA * WA + cB * WB = c₀

/-- Temperatura T leži na daljici A₃ (premica skozi (0; 912) in (0,77; 727)) pri sestavi c. -/
def NaA3 (c T : ℝ) : Prop := 0 ≤ c ∧ c ≤ 0.77 ∧ (T - 912) * (0.77 - 0) = (727 - 912) * (c - 0)

/-- Sistem s K komponentami in P fazami ima F prostostnih stopenj: spremembe 1 + P(K − 1) spremenljivk zadoščajo K(P − 1) neodvisnim pogojem. -/
def Ravn (K P F : ℕ) : Prop :=
  ∃ A : (Fin (1 + P * (K - 1)) → ℝ) →ₗ[ℝ] (Fin (K * (P - 1)) → ℝ), Function.Surjective A ∧ F = finrank ℝ (LinearMap.ker A)

/-! ## Pomožno -/

/-- pomozno -/
theorem vz_iff {cA cB c₀ WA WB : ℝ} (h : cA ≠ cB) :
    Vzvod cA cB c₀ WA WB ↔ WA = (cB - c₀) / (cB - cA) ∧ WB = (c₀ - cA) / (cB - cA) := by
  have d : cB - cA ≠ 0 := sub_ne_zero.2 h.symm
  rw [eq_div_iff d, eq_div_iff d]
  constructor
  · rintro ⟨h1, h2⟩
    have : WA = 1 - WB := by linarith
    subst this
    constructor <;> linarith
  · rintro ⟨h1, h2⟩
    constructor <;> refine mul_right_cancel₀ d ?_
    · linear_combination h1 + h2
    · linear_combination cA * h1 + cB * h2

/-- pomozno -/
theorem vz_je {cA cB : ℝ} (h : cA ≠ cB) (c₀ : ℝ) : Vzvod cA cB c₀ ((cB - c₀) / (cB - cA)) ((c₀ - cA) / (cB - cA)) :=
  (vz_iff h).2 ⟨rfl, rfl⟩

/-- pomozno -/
theorem zl_je {cA cB m : ℝ} (h : cA ≠ cB) (hm : 0 < m) (c₀ : ℝ) :
    Zlitina cA cB c₀ m ((cB - c₀) / (cB - cA) * m) ((c₀ - cA) / (cB - cA) * m) := by
  have v := vz_je h c₀
  exact ⟨hm, by rw [← add_mul, v.vsota, one_mul], by linear_combination m * v.snov⟩

/-- pomozno -/
theorem zl_vz {cA cB c₀ m mA mB : ℝ} (h : Zlitina cA cB c₀ m mA mB) : Vzvod cA cB c₀ (mA / m) (mB / m) := by
  have := h.masa.ne'
  constructor
  · rw [← add_div, h.vsota, div_self this]
  · rw [← mul_div_assoc, ← mul_div_assoc, ← add_div, h.snov, mul_div_cancel_right₀ _ this]

/-- pomozno -/
theorem d77 (c : ℝ) : c / 0.77 = c * (100 / 77) := by rw [div_eq_mul_inv]; norm_num

/-- pomozno -/
theorem a3_iff {c T : ℝ} (h0 : 0 ≤ c) (h1 : c ≤ 0.77) : NaA3 c T ↔ T = 912 - 185 * (c / 0.77) := by
  unfold NaA3
  rw [d77]
  constructor
  · rintro ⟨-, -, h⟩; linarith
  · intro h; exact ⟨h0, h1, by rw [h]; ring⟩

/-! ## Pravilo faz -/

/-- Izrek: 1 + P(K − 1) spremenljivk in K(P − 1) neodvisnih pogojev pusti K − P + 1 prostih smeri (K, P ≥ 1); pri negativnem številu takega
ravnotežja z neodvisnimi pogoji ni.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#gibbs
besedilo: »$$F = K - P + 1$$«
besedilo-kratko: obrazec stoji v lekciji sam v svoji vrstici -/
theorem gibbs {K P F : ℕ} (hK : 1 ≤ K) (hP : 1 ≤ P) : Ravn K P F ↔ (F : ℤ) = K - P + 1 := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hK
  obtain ⟨p, rfl⟩ := Nat.exists_eq_add_of_le hP
  constructor
  · rintro ⟨A, hA, hF⟩
    have h := LinearMap.finrank_range_add_finrank_ker A
    rw [LinearMap.range_eq_top.2 hA, finrank_top, finrank_fin_fun, finrank_fin_fun, ← hF] at h
    simp only [Nat.add_sub_cancel_left] at h
    zify at h; push_cast; linarith
  · intro h
    have l : (1 + k) * (1 + p - 1) ≤ 1 + (1 + p) * (1 + k - 1) := by
      simp only [Nat.add_sub_cancel_left]; zify; push_cast at h; linarith [Int.natCast_nonneg F]
    refine ⟨LinearMap.funLeft ℝ ℝ (Fin.castLE l), LinearMap.funLeft_surjective_of_injective ℝ ℝ _ (Fin.castLE_injective l), ?_⟩
    have g := LinearMap.finrank_range_add_finrank_ker (LinearMap.funLeft ℝ ℝ (Fin.castLE l))
    rw [LinearMap.range_eq_top.2 (LinearMap.funLeft_surjective_of_injective ℝ ℝ _ (Fin.castLE_injective l)), finrank_top, finrank_fin_fun,
      finrank_fin_fun] at g
    simp only [Nat.add_sub_cancel_left] at g
    zify at g ⊢; push_cast at h; linarith

example := gibbs (K := 2) (P := 2) (F := 1) (by norm_num) (by norm_num)

/-- Brez prostostnih stopenj se nobena spremenljivka (tudi temperatura) ne more spremeniti.
pomozno -/
theorem brez_prostosti {K P : ℕ} (h : ∀ F, Ravn K P F → F = 0)
    (A : (Fin (1 + P * (K - 1)) → ℝ) →ₗ[ℝ] (Fin (K * (P - 1)) → ℝ)) (hA : Function.Surjective A) (x : Fin (1 + P * (K - 1)) → ℝ) (hx : A x = 0) :
    x = 0 := by
  have e := h _ ⟨A, hA, rfl⟩
  rw [Submodule.finrank_eq_zero] at e
  exact (Submodule.mem_bot ℝ).1 (e ▸ LinearMap.mem_ker.2 hx)

/-- Razlaga: čista kovina med strjevanjem (K = 1, P = 2) ima natanko F = 0; vsaka dovoljena sprememba spremenljivk, tudi temperature, je nič.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#gibbs-kovina
besedilo: »Čista kovina med strjevanjem: $K = 1$, $P = 2$, zato $F = 0$. Temperatura je določena, krivulja ima plato.« -/
theorem gibbs_kovina : (∀ F, Ravn 1 2 F ↔ F = 0) ∧
    ∀ A : (Fin (1 + 2 * (1 - 1)) → ℝ) →ₗ[ℝ] (Fin (1 * (2 - 1)) → ℝ), Function.Surjective A → ∀ x, A x = 0 → x 0 = 0 := by
  have h : ∀ F, Ravn 1 2 F ↔ F = 0 := fun F => by rw [gibbs (by norm_num) (by norm_num)]; omega
  exact ⟨h, fun A hA x hx => congrFun (brez_prostosti (fun F => (h F).1) A hA x hx) 0⟩

example := gibbs_kovina.2 LinearMap.id Function.surjective_id 0 rfl

/-- Razlaga: zlitina dveh komponent z dvema fazama ima F = 1.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#gibbs-zlitina
besedilo: »$K = 2$, $P = 2$, zato $F = 1$.« -/
theorem gibbs_zlitina (F : ℕ) : Ravn 2 2 F ↔ F = 1 := by rw [gibbs (by norm_num) (by norm_num)]; omega

/-- Premisli: tri faze v binarnem sistemu dajo F = 0; temperatura se ne more spremeniti.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#gibbs-tri-faze
besedilo: »$K = 2$ in $P = 3$, zato $F = 2 - 3 + 1 = 0$. Temperatura je določena« -/
theorem gibbs_tri_faze : (∀ F, Ravn 2 3 F ↔ F = 0) ∧
    ∀ A : (Fin (1 + 3 * (2 - 1)) → ℝ) →ₗ[ℝ] (Fin (2 * (3 - 1)) → ℝ), Function.Surjective A → ∀ x, A x = 0 → x 0 = 0 := by
  have h : ∀ F, Ravn 2 3 F ↔ F = 0 := fun F => by rw [gibbs (by norm_num) (by norm_num)]; omega
  exact ⟨h, fun A hA x hx => congrFun (brez_prostosti (fun F => (h F).1) A hA x hx) 0⟩

example := gibbs_tri_faze.2 LinearMap.id Function.surjective_id 0 rfl

/-- Povzetek: F = 0 pri čisti kovini (K = 1, P = 2) in evtektiku (K = 2, P = 3), F = 1 pri zlitini v dvofaznem področju (K = P = 2).
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#gibbs-povzetek
besedilo: »$F = K - P + 1$: čista kovina in evtektik se strdita pri stalni temperaturi ($F = 0$), zlitina v dvofaznem področju v intervalu ($F = 1$).« -/
theorem gibbs_povzetek : (∀ K P F : ℕ, 1 ≤ K → 1 ≤ P → Ravn K P F → (F : ℤ) = K - P + 1) ∧ (∀ F, Ravn 1 2 F ↔ F = 0) ∧ (∀ F, Ravn 2 3 F ↔ F = 0) ∧
    ∀ F, Ravn 2 2 F ↔ F = 1 :=
  ⟨fun _ _ _ hK hP => (gibbs hK hP).1, gibbs_kovina.1, gibbs_tri_faze.1, gibbs_zlitina⟩

example := gibbs_povzetek.1 2 2 1 (by norm_num) (by norm_num) ((gibbs_zlitina 1).2 rfl)

/-- Naloga 2, korak 1: pravilo za dvokomponentni sistem pove, da sta v ravnotežju največ tri faze.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#naloga2-pravilo
besedilo: »Pravilo: v ravnotežju s $K$ komponentami in $P$ fazami pri stalnem tlaku je $F = K - P + 1$.« -/
theorem naloga2_pravilo {P F : ℕ} (hP : 1 ≤ P) (h : Ravn 2 P F) : (F : ℤ) = 2 - P + 1 ∧ P ≤ 3 := by
  have := (gibbs (by norm_num) hP).1 h
  push_cast at this
  exact ⟨this, by omega⟩

example := naloga2_pravilo (by norm_num) (gibbs_tri_faze.1 0 |>.2 rfl)

/-- Naloga 2, korak 2: L, α in β hkrati, F = 0.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#naloga2-evtektik
besedilo: »med strjevanjem so hkrati L, $\alpha$ in $\beta$, torej $F = 2 - 3 + 1 = 0$.« -/
theorem naloga2_evtektik (F : ℕ) : Ravn 2 3 F ↔ (F : ℤ) = 2 - 3 + 1 ∧ F = 0 := by
  rw [gibbs_tri_faze.1]; omega

/-- Naloga 2, korak 3: L in α, F = 1.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#naloga2-interval
besedilo: »najprej sta prisotni le L in $\alpha$, $F = 2 - 2 + 1 = 1$.« -/
theorem naloga2_interval (F : ℕ) : Ravn 2 2 F ↔ (F : ℤ) = 2 - 2 + 1 ∧ F = 1 := by
  rw [gibbs_zlitina]; omega

/-- Preveri se 1: pri evtektični sestavi se temperatura (spremenljivka 0) med tremi fazami ne more spremeniti.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#kviz-evtektik
besedilo: »Pri evtektični sestavi so hkrati L, $\alpha$ in $\beta$, zato $F = 0$ in temperatura obstane« -/
theorem kviz_evtektik {F : ℕ} (A : (Fin (1 + 3 * (2 - 1)) → ℝ) →ₗ[ℝ] (Fin (2 * (3 - 1)) → ℝ)) (hA : Function.Surjective A)
    (hF : F = finrank ℝ (LinearMap.ker A)) : F = 0 ∧ ∀ x, A x = 0 → x 0 = 0 :=
  ⟨(gibbs_tri_faze.1 F).1 ⟨A, hA, hF⟩, gibbs_tri_faze.2 A hA⟩

example := kviz_evtektik LinearMap.id Function.surjective_id rfl

/-- Preveri se 3: čista kovina 0, zlitina 1.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#kviz-prostost
besedilo: »Pri čisti kovini je $F = 1 - 2 + 1 = 0$, pri zlitini $F = 2 - 2 + 1 = 1$« -/
theorem kviz_prostost {F₁ F₂ : ℕ} (h1 : Ravn 1 2 F₁) (h2 : Ravn 2 2 F₂) : (F₁ : ℤ) = 1 - 2 + 1 ∧ F₁ = 0 ∧ (F₂ : ℤ) = 2 - 2 + 1 ∧ F₂ = 1 := by
  have a := (gibbs_kovina.1 _).1 h1
  have b := (gibbs_zlitina _).1 h2
  subst a b; norm_num

example := kviz_prostost ((gibbs_kovina.1 0).2 rfl) ((gibbs_zlitina 1).2 rfl)

/-! ## Vzvodno pravilo -/

/-- Izrek, delež taline: iz mas obeh faz (ohranitev mase zlitine in druge komponente).
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#vzvod-talina
besedilo: »$$W_\mathrm{L} = \frac{c_\alpha - c_0}{c_\alpha - c_\mathrm{L}}$$« -/
theorem vzvod_talina {cL cα c₀ m mL mα : ℝ} (h : cL ≠ cα) (z : Zlitina cL cα c₀ m mL mα) : mL / m = (cα - c₀) / (cα - cL) :=
  ((vz_iff h).1 (zl_vz z)).1

example := vzvod_talina (by norm_num) (zl_je (cA := 31.5) (cB := 42.5) (m := 5) (by norm_num) (by norm_num) 35)

/-- Izrek, delež trdne raztopine.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#vzvod-trdna
besedilo: »$$W_\alpha = \frac{c_0 - c_\mathrm{L}}{c_\alpha - c_\mathrm{L}}$$« -/
theorem vzvod_trdna {cL cα c₀ m mL mα : ℝ} (h : cL ≠ cα) (z : Zlitina cL cα c₀ m mL mα) : mα / m = (c₀ - cL) / (cα - cL) :=
  ((vz_iff h).1 (zl_vz z)).2

example := vzvod_trdna (by norm_num) (zl_je (cA := 31.5) (cB := 42.5) (m := 5) (by norm_num) (by norm_num) 35)

/-- Izpeljava: prehod od mas k deležem.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#izpeljava-delezi
besedilo: »Ohranitev mase da $m_\mathrm{L} + m_\alpha = m$ oziroma $W_\mathrm{L} + W_\alpha = 1$. Ohranitev mase niklja da $c_0\,m = c_\mathrm{L}\,m_\mathrm{L} + c_\alpha\,m_\alpha$. Delimo z $m$ in vstavimo $W_\alpha = 1 - W_\mathrm{L}$:« -/
theorem izpeljava_delezi {cL cα c₀ m mL mα : ℝ} (hm : 0 < m) :
    Zlitina cL cα c₀ m mL mα ↔ mL / m + mα / m = 1 ∧ c₀ = cL * (mL / m) + cα * (mα / m) ∧ mα / m = 1 - mL / m := by
  constructor
  · intro z; have v := zl_vz z; exact ⟨v.vsota, v.snov.symm, by linarith [v.vsota]⟩
  · rintro ⟨h1, h2, -⟩
    refine ⟨hm, ?_, ?_⟩
    · field_simp at h1; exact h1
    · field_simp at h2; linarith

example := izpeljava_delezi (cL := 1) (cα := 3) (c₀ := 2) (m := 2) (mL := 1) (mα := 1) (by norm_num)

/-- Izpeljava: bilanca z enim samim deležem.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#izpeljava-bilanca
besedilo: »$$c_0 = c_\mathrm{L}\,W_\mathrm{L} + c_\alpha\,(1 - W_\mathrm{L})$$« -/
theorem izpeljava_bilanca {cL cα c₀ WL Wα : ℝ} : Vzvod cL cα c₀ WL Wα ↔ c₀ = cL * WL + cα * (1 - WL) ∧ Wα = 1 - WL := by
  constructor
  · rintro ⟨h1, h2⟩
    have : Wα = 1 - WL := by linarith
    exact ⟨by rw [← this, h2], this⟩
  · rintro ⟨h1, h2⟩; exact ⟨by rw [h2]; ring, by rw [h2, h1]⟩

/-- Izpeljava: sklep za W_L in W_α.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#izpeljava-sklep
besedilo: »Od tod $W_\mathrm{L}\,(c_\alpha - c_\mathrm{L}) = c_\alpha - c_0$, kar je prva formula. Druga sledi iz $W_\alpha = 1 - W_\mathrm{L}$. ∎« -/
theorem izpeljava_sklep {cL cα c₀ WL Wα : ℝ} (h : cL ≠ cα) (e : c₀ = cL * WL + cα * (1 - WL)) (hα : Wα = 1 - WL) :
    WL * (cα - cL) = cα - c₀ ∧ WL = (cα - c₀) / (cα - cL) ∧ Wα = (c₀ - cL) / (cα - cL) :=
  ⟨by rw [e]; ring, (vz_iff h).1 (izpeljava_bilanca.2 ⟨e, hα⟩)⟩

example := izpeljava_sklep (cL := 1) (cα := 3) (c₀ := 2) (WL := 1 / 2) (Wα := 1 / 2) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: delež je nasprotni krak, deljen s celo dolžino; kraka sta v obratnem razmerju deležev (c₀ znotraj vezne premice).
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#vzvod-povzetek
besedilo: »vzvodno pravilo njune masne deleže: $W_\mathrm{L} = \frac{c_\alpha - c_0}{c_\alpha - c_\mathrm{L}}$. Izpeljava iz ohranitve mase.« -/
theorem vzvod_povzetek {cL cα c₀ m mL mα : ℝ} (h1 : cL < c₀) (h2 : c₀ < cα) (z : Zlitina cL cα c₀ m mL mα) :
    mL / m = (cα - c₀) / (cα - cL) ∧ mL * (c₀ - cL) = mα * (cα - c₀) := by
  refine ⟨vzvod_talina (h1.trans h2).ne z, ?_⟩
  have a := z.vsota; have b := z.snov
  rw [← a] at b; linarith

example := vzvod_povzetek (by norm_num) (by norm_num) (zl_je (cA := 31.5) (cB := 42.5) (m := 5) (by norm_num) (by norm_num) 35)

/-- Pogoste napake: čim bližje je c₀ meji faze, tem več je te faze; na likvidusu (c₀ = c_L) je W_L = 1. Obrnjeni krak bi tam dal 0.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#obrnjen-vzvod
besedilo: »Delež faze je nasprotni krak: bližje kot je $c_0$ meji neke faze, več je te faze. Preizkus: ko $c_0$ zdrsne na likvidus, mora biti $W_\mathrm{L} = 1$.« -/
theorem obrnjen_vzvod {cL cα : ℝ} (h : cL < cα) :
    (∀ c c' WL Wα WL' Wα', Vzvod cL cα c WL Wα → Vzvod cL cα c' WL' Wα' → c < c' → WL' < WL ∧ Wα < Wα') ∧
      (∀ WL Wα, Vzvod cL cα cL WL Wα → WL = 1) ∧ (cL - cL) / (cα - cL) ≠ 1 := by
  have p : 0 < cα - cL := by linarith
  refine ⟨fun c c' _ _ _ _ v v' hc => ?_, fun _ _ v => by rw [((vz_iff h.ne).1 v).1, div_self p.ne'], by simp⟩
  obtain ⟨rfl, rfl⟩ := (vz_iff h.ne).1 v
  obtain ⟨rfl, rfl⟩ := (vz_iff h.ne).1 v'
  exact ⟨div_lt_div_of_pos_right (by linarith) p, div_lt_div_of_pos_right (by linarith) p⟩

example := (obrnjen_vzvod (cL := 1) (cα := 3) (by norm_num)).1 1 2 1 0 (1 / 2) (1 / 2) ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩ (by norm_num)
example := (obrnjen_vzvod (cL := 1) (cα := 3) (by norm_num)).2.1 1 0 ⟨by norm_num, by norm_num⟩

/-- Naloga 2, korak 4: ista izpeljava za fazi α in β iz mas.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#naloga2-izpeljava
besedilo: »Izpeljava: $m_\alpha + m_\beta = m$ in $c_\alpha m_\alpha + c_\beta m_\beta = c_0 m$. Z $W_\alpha = 1 - W_\beta$ dobimo $c_\alpha (1 - W_\beta) + c_\beta W_\beta = c_0$, torej $W_\beta = \dfrac{c_0 - c_\alpha}{c_\beta - c_\alpha}$ in $W_\alpha = \dfrac{c_\beta - c_0}{c_\beta - c_\alpha}$.« -/
theorem naloga2_izpeljava {cα cβ c₀ m mα mβ : ℝ} (h : cα ≠ cβ) (z : Zlitina cα cβ c₀ m mα mβ) :
    mα / m = 1 - mβ / m ∧ cα * (1 - mβ / m) + cβ * (mβ / m) = c₀ ∧ mβ / m = (c₀ - cα) / (cβ - cα) ∧ mα / m = (cβ - c₀) / (cβ - cα) := by
  have v := zl_vz z
  have e : mα / m = 1 - mβ / m := by linarith [v.vsota]
  exact ⟨e, by rw [← e]; exact v.snov, vzvod_trdna h z, vzvod_talina h z⟩

example := naloga2_izpeljava (by norm_num) (zl_je (cA := 8) (cB := 91.2) (m := 1) (by norm_num) (by norm_num) 50)

/-! ## Primer 1: Cu-Ni -/

/-- Obrazec v Primeru 1: drugi delež je dopolnilo prvega.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#primer1-obrazec
besedilo: »$W_\mathrm{L} = \dfrac{c_\alpha - c_0}{c_\alpha - c_\mathrm{L}}$, $W_\alpha = 1 - W_\mathrm{L}$« -/
theorem primer1_obrazec {cL cα c₀ WL Wα : ℝ} (h : cL ≠ cα) : Vzvod cL cα c₀ WL Wα ↔ WL = (cα - c₀) / (cα - cL) ∧ Wα = 1 - WL := by
  rw [vz_iff h]
  have d : cα - cL ≠ 0 := sub_ne_zero.2 h.symm
  constructor
  · rintro ⟨rfl, rfl⟩; exact ⟨rfl, by field_simp; ring⟩
  · rintro ⟨rfl, rfl⟩; exact ⟨rfl, by field_simp; ring⟩

example := primer1_obrazec (cL := 31.5) (cα := 42.5) (c₀ := 35) (WL := 1) (Wα := 0) (by norm_num)

/-- pomozno -/
theorem p1 {WL Wα : ℝ} (v : Vzvod 31.5 42.5 35 WL Wα) : WL = 15 / 22 ∧ Wα = 7 / 22 := by
  obtain ⟨rfl, rfl⟩ := (vz_iff (by norm_num)).1 v; norm_num

/-- Primer 1, korak 1: točka je znotraj leče, zato sta oba deleža pozitivna (splošno natanko za c₀ med mejama).
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#primer1-leca
besedilo: »ker je $31{,}5 < 35 < 42{,}5$; vzvodno pravilo torej smemo uporabiti.« -/
theorem primer1_leca : (31.5 < (35 : ℝ) ∧ (35 : ℝ) < 42.5) ∧
    ∀ cL cα c₀ WL Wα : ℝ, cL < cα → Vzvod cL cα c₀ WL Wα → (0 < WL ∧ 0 < Wα ↔ cL < c₀ ∧ c₀ < cα) := by
  refine ⟨by norm_num, fun cL cα c₀ WL Wα h v => ?_⟩
  obtain ⟨rfl, rfl⟩ := (vz_iff h.ne).1 v
  have p : 0 < cα - cL := by linarith
  rw [div_pos_iff_of_pos_right p, div_pos_iff_of_pos_right p, sub_pos, sub_pos, and_comm]

example := primer1_leca.2 31.5 42.5 35 _ _ (by norm_num) (vz_je (by norm_num) 35)

/-- Primer 1, korak 2.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#primer1-talina
besedilo: »Talina: $W_\mathrm{L} = \dfrac{42{,}5 - 35}{42{,}5 - 31{,}5} = \dfrac{7{,}5}{11} \approx 0{,}682$.« -/
theorem primer1_talina {WL Wα : ℝ} (v : Vzvod 31.5 42.5 35 WL Wα) :
    WL = (42.5 - 35) / (42.5 - 31.5) ∧ ((42.5 - 35) / (42.5 - 31.5) : ℝ) = 7.5 / 11 ∧ |WL - 0.682| < 0.0005 := by
  rw [(p1 v).1, abs_lt]; norm_num

example := primer1_talina (vz_je (by norm_num) 35)

/-- Primer 1, korak 3.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#primer1-kristali
besedilo: »Kristali: $W_\alpha = 1 - 0{,}682 = 0{,}318$.« -/
theorem primer1_kristali {WL Wα : ℝ} (v : Vzvod 31.5 42.5 35 WL Wα) : Wα = 1 - WL ∧ (1 - 0.682 : ℝ) = 0.318 ∧ |Wα - 0.318| < 0.0005 := by
  rw [(p1 v).1, (p1 v).2, abs_lt]; norm_num

example := primer1_kristali (vz_je (by norm_num) 35)

/-- Primer 1, korak 4: masi faz v 5 kg zlitine.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#primer1-masi
besedilo: »Masi: $m_\mathrm{L} = 0{,}682 \cdot 5\,\mathrm{kg} \approx 3{,}41\,\mathrm{kg}$ in $m_\alpha \approx 1{,}59\,\mathrm{kg}$.« -/
theorem primer1_masi {mL mα : ℝ} (z : Zlitina 31.5 42.5 35 5 mL mα) :
    |mL - 3.41| < 0.005 ∧ |0.682 * 5 - 3.41| < (0.005 : ℝ) ∧ |mα - 1.59| < 0.005 := by
  have h := p1 (zl_vz z)
  rw [div_eq_iff (by norm_num), div_eq_iff (by norm_num)] at h
  rw [h.1, h.2]; simp only [abs_lt]; norm_num

example := primer1_masi (zl_je (by norm_num) (by norm_num) 35)

/-- Primer 1, odgovor: masi na eno decimalko; sestava 35 je bližja talini, zato je je več (pri dveh fazah splošno).
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#primer1-odgovor
besedilo: »je okoli $3{,}4\,\mathrm{kg}$ taline z $31{,}5\,\%$ Ni in $1{,}6\,\mathrm{kg}$ kristalov z $42{,}5\,\%$ Ni. Talina je bližje sestavi $c_0$, zato je je več.« -/
theorem primer1_odgovor {mL mα : ℝ} (z : Zlitina 31.5 42.5 35 5 mL mα) : |mL - 3.4| < 0.05 ∧ |mα - 1.6| < 0.05 ∧ mα < mL ∧
    ∀ cL cα c₀ WL Wα : ℝ, cL < c₀ → c₀ < cα → Vzvod cL cα c₀ WL Wα → (Wα < WL ↔ c₀ - cL < cα - c₀) := by
  have h := p1 (zl_vz z)
  rw [div_eq_iff (by norm_num), div_eq_iff (by norm_num)] at h
  refine ⟨by rw [h.1, abs_lt]; norm_num, by rw [h.2, abs_lt]; norm_num, by rw [h.1, h.2]; norm_num, fun cL cα c₀ WL Wα h1 h2 v => ?_⟩
  obtain ⟨rfl, rfl⟩ := (vz_iff (h1.trans h2).ne).1 v
  exact div_lt_div_iff_of_pos_right (by linarith)

example := primer1_odgovor (zl_je (by norm_num) (by norm_num) 35)
example := (primer1_odgovor (zl_je (by norm_num) (by norm_num) 35)).2.2.2 31.5 42.5 35 _ _ (by norm_num) (by norm_num) (vz_je (by norm_num) 35)

/-! ## Primer 2: spajka Ag-Cu -/

/-- Obrazca v Primeru 2: delež evtektika na vezni premici do c_E, delež faze β na premici do c_β.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#primer2-obrazca
besedilo: »Sestavini: $W_\mathrm{e} = \dfrac{c_0 - c_\alpha}{c_\mathrm{E} - c_\alpha}$; faze: $W_\beta = \dfrac{c_0 - c_\alpha}{c_\beta - c_\alpha}$« -/
theorem primer2_obrazca {cα cE cβ c₀ Wp We Wα Wβ : ℝ} (h1 : cα ≠ cE) (h2 : cα ≠ cβ) (s : Vzvod cα cE c₀ Wp We) (f : Vzvod cα cβ c₀ Wα Wβ) :
    We = (c₀ - cα) / (cE - cα) ∧ Wβ = (c₀ - cα) / (cβ - cα) := ⟨((vz_iff h1).1 s).2, ((vz_iff h2).1 f).2⟩

example := primer2_obrazca (by norm_num) (by norm_num) (vz_je (cA := 8) (cB := 71.9) (by norm_num) 50) (vz_je (cB := 91.2) (by norm_num) 50)

/-- pomozno -/
theorem p2 {Wp We : ℝ} (s : Vzvod 8 71.9 50 Wp We) : Wp = 219 / 639 ∧ We = 420 / 639 := by
  obtain ⟨rfl, rfl⟩ := (vz_iff (by norm_num)).1 s; norm_num

/-- pomozno -/
theorem p2f {Wα Wβ : ℝ} (f : Vzvod 8 91.2 50 Wα Wβ) : Wα = 412 / 832 ∧ Wβ = 420 / 832 := by
  obtain ⟨rfl, rfl⟩ := (vz_iff (by norm_num)).1 f; norm_num

/-- Primer 2, korak 1: ker je 50 < 71,9 (in nad 8,0), je delež primarnih kristalov α pozitiven; splošno je pozitiven natanko levo od E.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#primer2-podevtekticna
besedilo: »Ker je $50 < 71{,}9$, je spajka podevtektična: najprej se izločajo primarni kristali $\alpha$.« -/
theorem primer2_podevtekticna {Wp We : ℝ} (s : Vzvod 8 71.9 50 Wp We) : (50 : ℝ) < 71.9 ∧ 0 < Wp ∧
    ∀ c W W' : ℝ, Vzvod 8 71.9 c W W' → (0 < W ↔ c < 71.9) := by
  refine ⟨by norm_num, by rw [(p2 s).1]; norm_num, fun c W W' v => ?_⟩
  rw [((vz_iff (by norm_num)).1 v).1, div_pos_iff_of_pos_right (by norm_num), sub_pos]

example := primer2_podevtekticna (vz_je (by norm_num) 50)
example := (primer2_podevtekticna (vz_je (by norm_num) 50)).2.2 60 _ _ (vz_je (by norm_num) 60)

/-- Primer 2, korak 2.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#primer2-evtektik
besedilo: »Delež evtektika je zato enak deležu te taline: $W_\mathrm{e} = \dfrac{50 - 8}{71{,}9 - 8} = \dfrac{42}{63{,}9} \approx 0{,}657$.« -/
theorem primer2_evtektik {Wp We : ℝ} (s : Vzvod 8 71.9 50 Wp We) :
    We = (50 - 8) / (71.9 - 8) ∧ ((50 - 8) / (71.9 - 8) : ℝ) = 42 / 63.9 ∧ |We - 0.657| < 0.0005 := by
  rw [(p2 s).2, abs_lt]; norm_num

example := primer2_evtektik (vz_je (by norm_num) 50)

/-- Primer 2, korak 3.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#primer2-primarni
besedilo: »Primarni $\alpha$: $W_\mathrm{p} = 1 - 0{,}657 = 0{,}343$.« -/
theorem primer2_primarni {Wp We : ℝ} (s : Vzvod 8 71.9 50 Wp We) : Wp = 1 - We ∧ (1 - 0.657 : ℝ) = 0.343 ∧ |Wp - 0.343| < 0.0005 := by
  rw [(p2 s).1, (p2 s).2, abs_lt]; norm_num

example := primer2_primarni (vz_je (by norm_num) 50)

/-- Primer 2, korak 4.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#primer2-fazi
besedilo: »Za faze vezna premica seže čez vse dvofazno področje do $91{,}2\,\%$: $W_\beta = \dfrac{50 - 8}{91{,}2 - 8} = \dfrac{42}{83{,}2} \approx 0{,}505$, zato $W_\alpha \approx 0{,}495$.« -/
theorem primer2_fazi {Wα Wβ : ℝ} (f : Vzvod 8 91.2 50 Wα Wβ) :
    Wβ = (50 - 8) / (91.2 - 8) ∧ ((50 - 8) / (91.2 - 8) : ℝ) = 42 / 83.2 ∧ |Wβ - 0.505| < 0.0005 ∧ |Wα - 0.495| < 0.0005 := by
  rw [(p2f f).1, (p2f f).2]; simp only [abs_lt]; norm_num

example := primer2_fazi (vz_je (by norm_num) 50)

/-- Primer 2, odgovor: deleža sestavin in faz; faza α je primarni α in del evtektika (eα je delež α v evtektiku).
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#primer2-odgovor
besedilo: »Odgovor: mikrostruktura ima okoli $34\,\%$ primarnega $\alpha$ in $66\,\%$ evtektika; po fazah je okoli $50\,\%$ $\alpha$ in $50\,\%$ $\beta$. Del faze $\alpha$ je namreč tudi v evtektiku.« -/
theorem primer2_odgovor {Wp We Wα Wβ eα eβ : ℝ} (s : Vzvod 8 71.9 50 Wp We) (f : Vzvod 8 91.2 50 Wα Wβ) (e : Vzvod 8 91.2 71.9 eα eβ) :
    |Wp - 34 / 100| < 0.5 / 100 ∧ |We - 66 / 100| < 0.5 / 100 ∧ |Wα - 50 / 100| < 0.5 / 100 ∧ |Wβ - 50 / 100| < 0.5 / 100 ∧
      Wα = Wp + We * eα ∧ 0 < We * eα := by
  have he : eα = 193 / 832 := by rw [((vz_iff (by norm_num)).1 e).1]; norm_num
  rw [(p2 s).1, (p2 s).2, (p2f f).1, (p2f f).2, he]; simp only [abs_lt]; norm_num

example := primer2_odgovor (vz_je (by norm_num) 50) (vz_je (by norm_num) 50) (vz_je (by norm_num) 71.9)

/-! ## Primer 3: rezilo skalpela -/

/-- Obrazci v Primeru 3: A₃ iz daljice, perlit na premici do c_S, cementit na premici do c_cem.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#primer3-obrazci
besedilo: »$A_3 \approx 912\,^\circ\mathrm{C} - 185\,^\circ\mathrm{C} \cdot \dfrac{c_0}{0{,}77\,\%}$; $W_\mathrm{per} = \dfrac{c_0 - c_\alpha}{c_\mathrm{S} - c_\alpha}$; $W_\mathrm{cem} = \dfrac{c_0 - c_\alpha}{c_\mathrm{cem} - c_\alpha}$« -/
theorem primer3_obrazci {c₀ T cα cS cC Wf Wper Wα WC : ℝ} (h0 : 0 ≤ c₀) (h1 : c₀ ≤ 0.77) (hS : cα ≠ cS) (hC : cα ≠ cC) (t : NaA3 c₀ T)
    (s : Vzvod cα cS c₀ Wf Wper) (f : Vzvod cα cC c₀ Wα WC) :
    T = 912 - 185 * (c₀ / 0.77) ∧ Wper = (c₀ - cα) / (cS - cα) ∧ WC = (c₀ - cα) / (cC - cα) :=
  ⟨(a3_iff h0 h1).1 t, ((vz_iff hS).1 s).2, ((vz_iff hC).1 f).2⟩

example := primer3_obrazci (c₀ := 0.6) (by norm_num) (by norm_num) (by norm_num) (by norm_num) ((a3_iff (by norm_num) (by norm_num)).2 rfl)
  (vz_je (cA := 0.022) (cB := 0.77) (by norm_num) 0.6) (vz_je (cA := 0.022) (cB := 6.67) (by norm_num) 0.6)

/-- pomozno -/
theorem p3 {Wf Wper : ℝ} (s : Vzvod 0.022 0.77 0.6 Wf Wper) : Wf = 170 / 748 ∧ Wper = 578 / 748 := by
  obtain ⟨rfl, rfl⟩ := (vz_iff (by norm_num)).1 s; norm_num

/-- pomozno -/
theorem p3f {Wα WC : ℝ} (f : Vzvod 0.022 6.67 0.6 Wα WC) : Wα = 6070 / 6648 ∧ WC = 578 / 6648 := by
  obtain ⟨rfl, rfl⟩ := (vz_iff (by norm_num)).1 f; norm_num

/-- Primer 3, korak 1.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#primer3-a3
besedilo: »Padec daljice je $912 - 727 = 185$, zato $A_3 \approx 912 - 185 \cdot \dfrac{0{,}6}{0{,}77} \approx 768$, torej okoli $768\,^\circ\mathrm{C}$.« -/
theorem primer3_a3 {T : ℝ} (t : NaA3 0.6 T) : (912 - 727 : ℝ) = 185 ∧ T = 912 - 185 * (0.6 / 0.77) ∧ |T - 768| < 0.5 ∧ T < 900 := by
  rw [(a3_iff (by norm_num) (by norm_num)).1 t, abs_lt]; norm_num

example := primer3_a3 ((a3_iff (by norm_num) (by norm_num)).2 rfl)

/-- Primer 3, korak 2: na daljici je pri temperaturi med 727 in A₃ avstenit bogatejši z ogljikom od 0,6 %, pri 727 °C doseže 0,77 %.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#primer3-bogatenje
besedilo: »preostali avstenit se bogati z ogljikom do $0{,}77\,\%$.« -/
theorem primer3_bogatenje : (∀ c c' T T', NaA3 c T → NaA3 c' T' → (T' < T ↔ c < c')) ∧ ∀ c, NaA3 c 727 ↔ c = 0.77 := by
  refine ⟨fun c c' T T' h h' => ?_, fun c => ⟨fun h => ?_, fun h => ?_⟩⟩
  · rw [(a3_iff h.1 h.2.1).1 h, (a3_iff h'.1 h'.2.1).1 h', d77, d77]
    constructor <;> intro k <;> linarith
  · have := (a3_iff h.1 h.2.1).1 h; rw [d77] at this; linarith
  · rw [h]; exact ⟨by norm_num, by norm_num, by norm_num⟩

example := primer3_bogatenje.1 0 0.77 912 727 ⟨by norm_num, by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num, by norm_num⟩

/-- Primer 3, korak 3.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#primer3-perlit
besedilo: »avstenita $W_\gamma = \dfrac{0{,}6 - 0{,}022}{0{,}77 - 0{,}022} = \dfrac{0{,}578}{0{,}748} \approx 0{,}773$. Ves se pretvori v perlit, zato je $W_\mathrm{per} \approx 0{,}773$.« -/
theorem primer3_perlit {Wf Wper : ℝ} (s : Vzvod 0.022 0.77 0.6 Wf Wper) :
    Wper = (0.6 - 0.022) / (0.77 - 0.022) ∧ ((0.6 - 0.022) / (0.77 - 0.022) : ℝ) = 0.578 / 0.748 ∧ |Wper - 0.773| < 0.0005 := by
  rw [(p3 s).2, abs_lt]; norm_num

example := primer3_perlit (vz_je (by norm_num) 0.6)

/-- Primer 3, korak 4.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#primer3-ferit
besedilo: »Proevtektoidni ferit: $W_\mathrm{pf} = 1 - 0{,}773 = 0{,}227$.« -/
theorem primer3_ferit {Wf Wper : ℝ} (s : Vzvod 0.022 0.77 0.6 Wf Wper) : Wf = 1 - Wper ∧ (1 - 0.773 : ℝ) = 0.227 ∧ |Wf - 0.227| < 0.0005 := by
  rw [(p3 s).1, (p3 s).2, abs_lt]; norm_num

example := primer3_ferit (vz_je (by norm_num) 0.6)

/-- Primer 3, korak 5.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#primer3-cementit
besedilo: »Faze: vezna premica pod $727\,^\circ\mathrm{C}$ gre od ferita do cementita, $W_\mathrm{cem} = \dfrac{0{,}6 - 0{,}022}{6{,}67 - 0{,}022} = \dfrac{0{,}578}{6{,}648} \approx 0{,}087$, zato $W_\alpha \approx 0{,}913$.« -/
theorem primer3_cementit {Wα WC : ℝ} (f : Vzvod 0.022 6.67 0.6 Wα WC) : WC = (0.6 - 0.022) / (6.67 - 0.022) ∧
    ((0.6 - 0.022) / (6.67 - 0.022) : ℝ) = 0.578 / 6.648 ∧ |WC - 0.087| < 0.0005 ∧ |Wα - 0.913| < 0.0005 := by
  rw [(p3f f).1, (p3f f).2]; simp only [abs_lt]; norm_num

example := primer3_cementit (vz_je (by norm_num) 0.6)

/-- Primer 3, odgovor.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#primer3-odgovor
besedilo: »rezilo ima okoli $77\,\%$ perlita in $23\,\%$ proevtektoidnega ferita; po fazah je okoli $91\,\%$ ferita in le $9\,\%$ cementita.« -/
theorem primer3_odgovor {Wf Wper Wα WC : ℝ} (s : Vzvod 0.022 0.77 0.6 Wf Wper) (f : Vzvod 0.022 6.67 0.6 Wα WC) :
    |Wper - 77 / 100| < 0.5 / 100 ∧ |Wf - 23 / 100| < 0.5 / 100 ∧ |Wα - 91 / 100| < 0.5 / 100 ∧ |WC - 9 / 100| < 0.5 / 100 := by
  rw [(p3 s).1, (p3 s).2, (p3f f).1, (p3f f).2]; simp only [abs_lt]; norm_num

example := primer3_odgovor (vz_je (by norm_num) 0.6) (vz_je (by norm_num) 0.6)

/-! ## Primer 4: rezilo mikrotoma -/

/-- Obrazec v Primeru 4; ostanek je perlit.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#primer4-obrazec
besedilo: »$W_\mathrm{sc} = \dfrac{c_0 - c_\mathrm{S}}{c_\mathrm{cem} - c_\mathrm{S}}$« -/
theorem primer4_obrazec {cS cC c₀ Wper Wsc : ℝ} (h : cS ≠ cC) (s : Vzvod cS cC c₀ Wper Wsc) : Wsc = (c₀ - cS) / (cC - cS) ∧ Wper = 1 - Wsc :=
  ⟨((vz_iff h).1 s).2, by linarith [s.vsota]⟩

example := primer4_obrazec (by norm_num) (vz_je (cA := 0.77) (cB := 6.67) (by norm_num) 1.2)

/-- Primer 4, korak 1: pri 1,2 > 0,77 je delež sekundarnega cementita pozitiven; splošno je pozitiven natanko nad 0,77 %.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#primer4-nadevtektoidno
besedilo: »Ker je $1{,}2 > 0{,}77$, je jeklo nadevtektoidno: pod $A_\mathrm{cm}$ se izloča sekundarni cementit, avstenit pa se osiromaši do $0{,}77\,\%$ C.« -/
theorem primer4_nadevtektoidno : (1.2 : ℝ) > 0.77 ∧ ∀ c Wper Wsc : ℝ, Vzvod 0.77 6.67 c Wper Wsc → (0 < Wsc ↔ 0.77 < c) := by
  refine ⟨by norm_num, fun c _ _ v => ?_⟩
  rw [((vz_iff (by norm_num)).1 v).2, div_pos_iff_of_pos_right (by norm_num), sub_pos]

example := primer4_nadevtektoidno.2 1.2 _ _ (vz_je (by norm_num) 1.2)

/-- Premisli po Primeru 4.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#primer4-delezi
besedilo: »$W_\mathrm{sc} = \dfrac{1{,}2 - 0{,}77}{6{,}67 - 0{,}77} = \dfrac{0{,}43}{5{,}9} \approx 0{,}073$ in $W_\mathrm{per} \approx 0{,}927$. Rezilo ima okoli $7\,\%$ sekundarnega cementita, ki tvori mrežo po mejah zrn, in $93\,\%$ perlita.« -/
theorem primer4_delezi {Wper Wsc : ℝ} (s : Vzvod 0.77 6.67 1.2 Wper Wsc) : Wsc = (1.2 - 0.77) / (6.67 - 0.77) ∧
    ((1.2 - 0.77) / (6.67 - 0.77) : ℝ) = 0.43 / 5.9 ∧ |Wsc - 0.073| < 0.0005 ∧ |Wper - 0.927| < 0.0005 ∧ |Wsc - 7 / 100| < 0.5 / 100 ∧
      |Wper - 93 / 100| < 0.5 / 100 := by
  obtain ⟨rfl, rfl⟩ := (vz_iff (by norm_num)).1 s
  simp only [abs_lt]; norm_num

example := primer4_delezi (vz_je (by norm_num) 1.2)

/-- Pogoste napake: perlit (premica do 0,77 %) in cementit kot faza (premica do 6,67 %) sta pri vsakem podevtektoidnem jeklu z več kot 0,022 % C različna
deleža; perlita je 8,9-krat več (6,648/0,748).
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#dve-premici
besedilo: »Za delež perlita vezna premica seže do $0{,}77\,\%$, za delež cementita kot faze do $6{,}67\,\%$. Dve različni vprašanji, dve različni premici.« -/
theorem dve_premici {c Wf Wper Wα WC : ℝ} (hc : 0.022 < c) (s : Vzvod 0.022 0.77 c Wf Wper) (f : Vzvod 0.022 6.67 c Wα WC) :
    Wper = 6.648 / 0.748 * WC ∧ WC < Wper := by
  obtain ⟨-, rfl⟩ := (vz_iff (by norm_num)).1 s
  obtain ⟨-, rfl⟩ := (vz_iff (by norm_num)).1 f
  refine ⟨by ring, div_lt_div_of_pos_left (by linarith) (by norm_num) (by norm_num)⟩

example := dve_premici (c := 0.6) (by norm_num) (vz_je (by norm_num) _) (vz_je (by norm_num) _)

/-! ## Naloga 1: belo lito železo -/

/-- pomozno -/
theorem n1 {Wγ WL : ℝ} (s : Vzvod 2.11 4.30 3.0 Wγ WL) : Wγ = 130 / 219 ∧ WL = 89 / 219 := by
  obtain ⟨rfl, rfl⟩ := (vz_iff (by norm_num)).1 s; norm_num

/-- Naloga 1, korak 1: 3,0 leži med 2,11 in 4,30, zato sta tik nad 1147 °C prisotni obe fazi, avstenit in talina.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#naloga1-podevtekticna
besedilo: »Ker je $2{,}11 < 3{,}0 < 4{,}30$, je zlitina podevtektična.« -/
theorem naloga1_podevtekticna {Wγ WL : ℝ} (s : Vzvod 2.11 4.30 3.0 Wγ WL) : (2.11 : ℝ) < 3.0 ∧ (3.0 : ℝ) < 4.30 ∧ 0 < Wγ ∧ 0 < WL := by
  rw [(n1 s).1, (n1 s).2]; norm_num

example := naloga1_podevtekticna (vz_je (by norm_num) 3.0)

/-- Naloga 1, korak 2.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#naloga1-talina
besedilo: »Talina: $W_\mathrm{L} = \dfrac{3{,}0 - 2{,}11}{4{,}30 - 2{,}11} = \dfrac{0{,}89}{2{,}19} \approx 0{,}406$; primarni avstenit $W_\gamma \approx 0{,}594$.« -/
theorem naloga1_talina {Wγ WL : ℝ} (s : Vzvod 2.11 4.30 3.0 Wγ WL) : WL = (3.0 - 2.11) / (4.30 - 2.11) ∧
    ((3.0 - 2.11) / (4.30 - 2.11) : ℝ) = 0.89 / 2.19 ∧ |WL - 0.406| < 0.0005 ∧ |Wγ - 0.594| < 0.0005 := by
  rw [(n1 s).1, (n1 s).2]; simp only [abs_lt]; norm_num

example := naloga1_talina (vz_je (by norm_num) 3.0)

/-- Naloga 1, korak 3: masa taline v 20 kg ulitka.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#naloga1-ledeburit
besedilo: »Vsa ta talina se pri $1147\,^\circ\mathrm{C}$ strdi v ledeburit: $m = 0{,}406 \cdot 20\,\mathrm{kg} \approx 8{,}1\,\mathrm{kg}$.« -/
theorem naloga1_ledeburit {mγ mL : ℝ} (z : Zlitina 2.11 4.30 3.0 20 mγ mL) : |0.406 * 20 - 8.1| < (0.05 : ℝ) ∧ |mL - 8.1| < 0.05 := by
  have h := (n1 (zl_vz z)).2
  rw [div_eq_iff (by norm_num)] at h
  rw [h]; simp only [abs_lt]; norm_num

example := naloga1_ledeburit (zl_je (by norm_num) (by norm_num) 3.0)

/-- Naloga 1, korak 4.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#naloga1-cementit
besedilo: »Pod $727\,^\circ\mathrm{C}$ sta fazi le ferit in cementit: $W_\mathrm{cem} = \dfrac{3{,}0 - 0{,}022}{6{,}67 - 0{,}022} = \dfrac{2{,}978}{6{,}648} \approx 0{,}448$.« -/
theorem naloga1_cementit {Wα WC : ℝ} (f : Vzvod 0.022 6.67 3.0 Wα WC) : WC = (3.0 - 0.022) / (6.67 - 0.022) ∧
    ((3.0 - 0.022) / (6.67 - 0.022) : ℝ) = 2.978 / 6.648 ∧ |WC - 0.448| < 0.0005 := by
  obtain ⟨-, rfl⟩ := (vz_iff (by norm_num)).1 f
  rw [abs_lt]; norm_num

example := naloga1_cementit (vz_je (by norm_num) 3.0)

/-- Naloga 1, odgovor.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#naloga1-odgovor
besedilo: »(a) okoli $41\,\%$ taline in $59\,\%$ avstenita; (b) okoli $8{,}1\,\mathrm{kg}$ ledeburita; (c) okoli $45\,\%$ cementita.« -/
theorem naloga1_odgovor {mγ mL Wα WC : ℝ} (z : Zlitina 2.11 4.30 3.0 20 mγ mL) (f : Vzvod 0.022 6.67 3.0 Wα WC) :
    |mL / 20 - 41 / 100| < 0.5 / 100 ∧ |mγ / 20 - 59 / 100| < 0.5 / 100 ∧ |mL - 8.1| < 0.05 ∧ |WC - 45 / 100| < 0.5 / 100 := by
  obtain ⟨-, rfl⟩ := (vz_iff (by norm_num)).1 f
  refine ⟨?_, ?_, (naloga1_ledeburit z).2, by rw [abs_lt]; norm_num⟩
  · rw [(n1 (zl_vz z)).2, abs_lt]; norm_num
  · rw [(n1 (zl_vz z)).1, abs_lt]; norm_num

example := naloga1_odgovor (zl_je (by norm_num) (by norm_num) 3.0) (vz_je (by norm_num) 3.0)

/-! ## Naloga 3: vsebnost ogljika iz deleža cementita -/

/-- Naloga 3, korak 1: za vsako sestavo c₀.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#naloga3-premica
besedilo: »Vezna premica za faze: $W_\mathrm{cem} = \dfrac{c_0 - 0{,}022}{6{,}67 - 0{,}022}$.« -/
theorem naloga3_premica {c₀ Wα WC : ℝ} : Vzvod 0.022 6.67 c₀ Wα WC ↔ WC = (c₀ - 0.022) / (6.67 - 0.022) ∧ Wα = 1 - WC := by
  constructor
  · intro v; exact ⟨((vz_iff (by norm_num)).1 v).2, by linarith [v.vsota]⟩
  · rintro ⟨h1, h2⟩
    rw [eq_div_iff (by norm_num)] at h1
    exact ⟨by linarith, by rw [h2]; linarith⟩

/-- Naloga 3, korak 2: iz deleža cementita 0,10 je sestava določena.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#naloga3-ogljik
besedilo: »Iz $W_\mathrm{cem} = 0{,}10$ sledi $c_0 = 0{,}022 + 0{,}10 \cdot 6{,}648 \approx 0{,}687$, torej okoli $0{,}69\,\%$ C.« -/
theorem naloga3_ogljik {c₀ Wα WC : ℝ} (f : Vzvod 0.022 6.67 c₀ Wα WC) (h : WC = 0.10) :
    c₀ = 0.022 + 0.10 * 6.648 ∧ |c₀ - 0.687| < 0.0005 ∧ |c₀ - 0.69| < 0.005 := by
  have e : c₀ = 0.022 + 0.10 * 6.648 := by have := (naloga3_premica.1 f).1; rw [h, eq_div_iff (by norm_num)] at this; linarith
  rw [e]; simp only [abs_lt]; norm_num

example := naloga3_ogljik (c₀ := 0.6868) (Wα := 0.90) (WC := 0.10) ⟨by norm_num, by norm_num⟩ rfl

/-- Naloga 3, korak 3: z zaokroženo in z nezaokroženo sestavo.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#naloga3-perlit
besedilo: »Perlit: $W_\mathrm{per} = \dfrac{0{,}687 - 0{,}022}{0{,}77 - 0{,}022} = \dfrac{0{,}665}{0{,}748} \approx 0{,}889$.« -/
theorem naloga3_perlit {c₀ Wα WC Wf Wper : ℝ} (f : Vzvod 0.022 6.67 c₀ Wα WC) (h : WC = 0.10) (s : Vzvod 0.022 0.77 c₀ Wf Wper) :
    ((0.687 - 0.022) / (0.77 - 0.022) : ℝ) = 0.665 / 0.748 ∧ |(0.665 / 0.748 : ℝ) - 0.889| < 0.0005 ∧ |Wper - 0.889| < 0.0005 := by
  rw [((vz_iff (by norm_num)).1 s).2, (naloga3_ogljik f h).1]; simp only [abs_lt]; norm_num

example := naloga3_perlit (c₀ := 0.6868) (Wα := 0.90) (WC := 0.10) ⟨by norm_num, by norm_num⟩ rfl (vz_je (by norm_num) _)

/-- Naloga 3, odgovor: jeklo je res podevtektoidno.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#naloga3-odgovor
besedilo: »Odgovor: jeklo ima okoli $0{,}69\,\%$ C in okoli $89\,\%$ perlita. Ker je $0{,}69 < 0{,}77$, je predpostavka o podevtektoidnem jeklu izpolnjena.« -/
theorem naloga3_odgovor {c₀ Wα WC Wf Wper : ℝ} (f : Vzvod 0.022 6.67 c₀ Wα WC) (h : WC = 0.10) (s : Vzvod 0.022 0.77 c₀ Wf Wper) :
    |c₀ - 0.69| < 0.005 ∧ |Wper - 89 / 100| < 0.5 / 100 ∧ (0.69 : ℝ) < 0.77 ∧ c₀ < 0.77 := by
  rw [((vz_iff (by norm_num)).1 s).2, (naloga3_ogljik f h).1]; simp only [abs_lt]; norm_num

example := naloga3_odgovor (c₀ := 0.6868) (Wα := 0.90) (WC := 0.10) ⟨by norm_num, by norm_num⟩ rfl (vz_je (by norm_num) _)

/-! ## Korak za korakom s številkami: jeklo z 0,4 % C -/

/-- Korak 1: 900 °C je nad črto A₃ jekla z 0,4 % C; če je vsa masa m avstenit (masa druge faze je 0), je po masni bilanci njegov delež 1 in sestava 0,4 % C.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#koraki-900
besedilo: »*$900\,^\circ\mathrm{C}$:* ves avstenit, $W_\gamma = 1$, sestava $0{,}4\,\%$ C.« -/
theorem koraki_900 {T c cB m mγ : ℝ} (t : NaA3 0.4 T) (z : Zlitina c cB 0.4 m mγ 0) : T < 900 ∧ mγ / m = 1 ∧ c = 0.4 := by
  obtain ⟨hm, a, b⟩ := z
  obtain ⟨_, _, h⟩ := t
  have e : mγ = m := by linarith
  subst e
  refine ⟨by norm_num at h; linarith, div_self hm.ne', ?_⟩
  exact mul_right_cancel₀ hm.ne' (by linarith)

example := koraki_900 (c := 0.4) (cB := 6.67) (m := 1) (mγ := 1) ((a3_iff (by norm_num) (by norm_num)).2 rfl) ⟨by norm_num, by norm_num, by norm_num⟩

/-- Korak 2: temperatura prvega ferita.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#koraki-a3
besedilo: »*Črta $A_3$:* $912 - 185 \cdot \frac{0{,}4}{0{,}77} \approx 816$, torej okoli $816\,^\circ\mathrm{C}$. Pojavi se prvi ferit.« -/
theorem koraki_a3 {T : ℝ} (t : NaA3 0.4 T) : T = 912 - 185 * (0.4 / 0.77) ∧ |T - 816| < 0.5 := by
  rw [(a3_iff (by norm_num) (by norm_num)).1 t, abs_lt]; norm_num

example := koraki_a3 ((a3_iff (by norm_num) (by norm_num)).2 rfl)

/-- Korak 3: sestava avstenita pri 760 °C z daljice in delež ferita z zaokroženima sestavama 0,63 in 0,02.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#koraki-760
besedilo: »*$760\,^\circ\mathrm{C}$:* na daljici $A_3$ odčitamo sestavo avstenita $\frac{912 - 760}{185} \cdot 0{,}77 \approx 0{,}63\,\%$ C, ferit ima okoli $0{,}02\,\%$. Ferita je $\frac{0{,}63 - 0{,}4}{0{,}63 - 0{,}02} \approx 0{,}38$.« -/
theorem koraki_760 {c Wα Wγ : ℝ} (t : NaA3 c 760) (s : Vzvod 0.02 0.63 0.4 Wα Wγ) : c = (912 - 760) / 185 * 0.77 ∧ |c - 0.63| < 0.005 ∧
    Wα = (0.63 - 0.4) / (0.63 - 0.02) ∧ |Wα - 0.38| < 0.005 := by
  have e : c = (912 - 760) / 185 * 0.77 := by have := (a3_iff t.1 t.2.1).1 t; rw [d77] at this; linarith
  rw [e, ((vz_iff (by norm_num)).1 s).1]; simp only [abs_lt]; norm_num

example := koraki_760 (c := (912 - 760) / 185 * 0.77) ((a3_iff (by norm_num) (by norm_num)).2 (by norm_num)) (vz_je (by norm_num) 0.4)

/-- Korak 4.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#koraki-727
besedilo: »*Tik nad $727\,^\circ\mathrm{C}$:* avstenit ima $0{,}77\,\%$, ferita je $\frac{0{,}77 - 0{,}4}{0{,}748} \approx 0{,}49$.« -/
theorem koraki_727 {Wα Wγ : ℝ} (s : Vzvod 0.022 0.77 0.4 Wα Wγ) : Wα = (0.77 - 0.4) / 0.748 ∧ |Wα - 0.49| < 0.005 := by
  rw [((vz_iff (by norm_num)).1 s).1, abs_lt]; norm_num

example := koraki_727 (vz_je (by norm_num) 0.4)

/-- Korak 5.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#koraki-perlit
besedilo: »preostali avstenit postane perlit, $W_\mathrm{per} \approx 0{,}51$.« -/
theorem koraki_perlit {Wα Wper : ℝ} (s : Vzvod 0.022 0.77 0.4 Wα Wper) : Wper = 1 - Wα ∧ |Wper - 0.51| < 0.005 := by
  refine ⟨by linarith [s.vsota], ?_⟩
  rw [((vz_iff (by norm_num)).1 s).2, abs_lt]; norm_num

example := koraki_perlit (vz_je (by norm_num) 0.4)

/-- Vzorec: pri vsakem podevtektoidnem jeklu (0,022 ≤ c₀ ≤ 0,77) se ocena c₀/0,77 od deleža perlita razlikuje za največ 0,03; pri 0,4 % C je perlita
približno pol.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#hitra-ocena
besedilo: »Jeklo z $0{,}4\,\%$ C ima zato približno pol perlita, kar je dobro pravilo za hitro oceno: delež perlita je približno $c_0 / 0{,}77$.« -/
theorem hitra_ocena {c₀ Wα Wper : ℝ} (h0 : 0.022 ≤ c₀) (h1 : c₀ ≤ 0.77) (s : Vzvod 0.022 0.77 c₀ Wα Wper) :
    |Wper - c₀ / 0.77| ≤ 0.03 ∧ ∀ W W', Vzvod 0.022 0.77 0.4 W W' → |W' - 1 / 2| < 0.01 := by
  refine ⟨?_, fun W W' v => by rw [((vz_iff (by norm_num)).1 v).2, abs_lt]; norm_num⟩
  rw [((vz_iff (by norm_num)).1 s).2, abs_le, show (0.77 - 0.022 : ℝ) = 0.748 by norm_num]
  constructor
  · have : (c₀ - 0.022) / 0.748 - c₀ / 0.77 = c₀ * (1 / 0.748 - 1 / 0.77) - 0.022 / 0.748 := by ring
    rw [this]; nlinarith
  · have : (c₀ - 0.022) / 0.748 - c₀ / 0.77 = c₀ * (1 / 0.748 - 1 / 0.77) - 0.022 / 0.748 := by ring
    rw [this]; nlinarith

example := hitra_ocena (c₀ := 0.6) (by norm_num) (by norm_num) (vz_je (by norm_num) _)
example := (hitra_ocena (c₀ := 0.6) (by norm_num) (by norm_num) (vz_je (by norm_num) _)).2 _ _ (vz_je (by norm_num) 0.4)

/-! ## Preveri se -/

/-- Kviz 2: 6 % je delež cementita kot faze (premica do 6,67 %), perlita je 51 %.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#kviz-cementit
besedilo: »To je delež cementita kot faze; za perlit vezna premica seže le do $0{,}77\,\%$.« -/
theorem kviz_cementit {Wα WC Wf Wper : ℝ} (f : Vzvod 0.022 6.67 0.4 Wα WC) (s : Vzvod 0.022 0.77 0.4 Wf Wper) :
    |WC - 6 / 100| < 0.5 / 100 ∧ 0.5 < Wper := by
  rw [((vz_iff (by norm_num)).1 f).2, ((vz_iff (by norm_num)).1 s).2, abs_lt]; norm_num

example := kviz_cementit (vz_je (by norm_num) 0.4) (vz_je (by norm_num) 0.4)

/-- Kviz 2: 90 % perlita ustreza sestavi okoli 0,7 % C.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#kviz-devetdeset
besedilo: »Tako veliko perlita ima šele jeklo blizu $0{,}7\,\%$ C.« -/
theorem kviz_devetdeset {c Wf Wper : ℝ} (s : Vzvod 0.022 0.77 c Wf Wper) (h : Wper = 90 / 100) : |c - 0.7| < 0.05 := by
  have := (vz_iff (by norm_num)).1 s |>.2
  rw [h, eq_div_iff (by norm_num)] at this
  rw [abs_lt]; constructor <;> linarith

example := kviz_devetdeset (c := 0.6952) (Wf := 0.1) (Wper := 90 / 100) ⟨by norm_num, by norm_num⟩ rfl

/-- Kviz 2: pravilni odgovor in hitra ocena (0,52).
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#kviz-perlit
besedilo: »$W_\mathrm{per} = \frac{0{,}4 - 0{,}022}{0{,}748} \approx 0{,}51$; hitra ocena je $0{,}4 / 0{,}77 \approx 0{,}5$.« -/
theorem kviz_perlit {Wf Wper : ℝ} (s : Vzvod 0.022 0.77 0.4 Wf Wper) :
    Wper = (0.4 - 0.022) / 0.748 ∧ |Wper - 0.51| < 0.005 ∧ |(0.4 / 0.77 : ℝ) - 0.5| < 0.05 := by
  rw [((vz_iff (by norm_num)).1 s).2]; simp only [abs_lt]; norm_num

example := kviz_perlit (vz_je (by norm_num) 0.4)

/-- pomozno -/
theorem k4 {c W : ℝ} (s : Vzvod 0.022 0.77 c 0.30 W) : 0.30 = (0.77 - c) / 0.748 ∧ c = 0.5456 := by
  have := (vz_iff (by norm_num)).1 s |>.1
  rw [show (0.77 - 0.022 : ℝ) = 0.748 by norm_num] at this
  refine ⟨this, ?_⟩
  rw [eq_div_iff (by norm_num)] at this; linarith

/-- Kviz 4: obrnjeni vzvod da 0,231, kar ni prava sestava; več ferita pomeni manj ogljika.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#kviz-obrnjen
besedilo: »To je $0{,}3 \cdot 0{,}77$: vzvod je obrnjen. Več ferita pomeni manj ogljika, a delež ferita ustreza kraku od $c_0$ do $0{,}77$.« -/
theorem kviz_obrnjen {c W : ℝ} (s : Vzvod 0.022 0.77 c 0.30 W) : |(0.3 * 0.77 : ℝ) - 0.23| < 0.005 ∧ c ≠ 0.3 * 0.77 ∧
    (∀ c c' f f' p p' : ℝ, Vzvod 0.022 0.77 c f p → Vzvod 0.022 0.77 c' f' p' → (f < f' ↔ c' < c)) ∧ 0.30 = (0.77 - c) / 0.748 := by
  refine ⟨by rw [abs_lt]; norm_num, by rw [(k4 s).2]; norm_num, fun c c' f f' p p' v v' => ?_, (k4 s).1⟩
  rw [((vz_iff (by norm_num)).1 v).1, ((vz_iff (by norm_num)).1 v').1, div_lt_div_iff_of_pos_right (by norm_num)]
  constructor <;> intro h <;> linarith

example := kviz_obrnjen (c := 0.5456) (W := 0.70) ⟨by norm_num, by norm_num⟩
example := (kviz_obrnjen (c := 0.5456) (W := 0.70) ⟨by norm_num, by norm_num⟩).2.2.1 0.4 0.6 _ _ _ _ (vz_je (by norm_num) _) (vz_je (by norm_num) _)

/-- Kviz 4: nad 0,77 % C bilanca ferit–perlit nima rešitve z nenegativnim deležem ferita.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#kviz-brez-ferita
besedilo: »Jeklo z več kot $0{,}77\,\%$ C sploh nima proevtektoidnega ferita« -/
theorem kviz_brez_ferita {c W W' : ℝ} (hc : 0.77 < c) (s : Vzvod 0.022 0.77 c W W') : W < 0 := by
  rw [((vz_iff (by norm_num)).1 s).1]; exact div_neg_of_neg_of_pos (by linarith) (by norm_num)

example := kviz_brez_ferita (c := 0.97) (by norm_num) (vz_je (by norm_num) _)

/-- Kviz 4: pravilni odgovor.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#kviz-ogljik
besedilo: »$0{,}30 = \frac{0{,}77 - c_0}{0{,}748}$, zato $c_0 = 0{,}77 - 0{,}224 \approx 0{,}55\,\%$ C.« -/
theorem kviz_ogljik {c W : ℝ} (s : Vzvod 0.022 0.77 c 0.30 W) :
    0.30 = (0.77 - c) / 0.748 ∧ |0.30 * 0.748 - 0.224| < (0.0005 : ℝ) ∧ |c - (0.77 - 0.224)| < 0.0005 ∧ |c - 0.55| < 0.005 := by
  refine ⟨(k4 s).1, by rw [abs_lt]; norm_num, ?_, ?_⟩ <;> rw [(k4 s).2, abs_lt] <;> norm_num

example := kviz_ogljik (c := 0.5456) (W := 0.70) ⟨by norm_num, by norm_num⟩

/-- Kviz 5: 7 % Si je med največjo topnostjo 1,65 % in evtektično sestavo 12,6 %; delež primarne faze z leve strani diagrama (sestava 1,65 %) je po masni
bilanci pozitiven.
trditev: UNI-UMFE-MEHTEH/fazni-diagrami#kviz-alsi
besedilo: »Zlitina je podevtektična in nad največjo topnostjo silicija v aluminiju ($1{,}65 < 7 < 12{,}6$), zato se kot pri spajki Ag-Cu najprej izloča faza z leve strani diagrama.« -/
theorem kviz_alsi {W We : ℝ} (s : Vzvod 1.65 12.6 7 W We) : (1.65 : ℝ) < 7 ∧ (7 : ℝ) < 12.6 ∧ 0 < W := by
  obtain ⟨a, b⟩ := s
  refine ⟨by norm_num, by norm_num, ?_⟩
  norm_num at b ⊢; linarith

example := kviz_alsi (vz_je (by norm_num) _)

end Evklid.Lekcije.UNI_UMFE_MEHTEH.FazniDiagrami
