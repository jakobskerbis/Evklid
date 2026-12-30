/-
vir: content/lessons/UNI-UMFE-ET1/metode-analize-vezij.md
sha256: 90978f43c169cc104b1fdeef9d34a3084965423019d4549b7b324bc29d352805
Model: količine so realna števila v osnovnih enotah SI, enote so izpuščene (mA, mV, MΩ so faktorji potenc 10). Kirchhoffova zakona in Ohmov
zakon so predpostavke: vezje je končen usmerjen graf (`Graf`, veje e od z e do k e, vsako vozlišče je dosegljivo po vejah), KZT so enačbe
vozliščne matrike `B`, KZN je pogoj na napetosti vzdolž zank (`Kroznica`, krožni tokovi z B·x = 0). Konkretna vezja: `Dva` (dva vira na skupnem uporu R₃), `Okenci`
(zančna tokova), `Linija` (telegraf), `Most` (mostič z virom), `Breme` (Theveninov vir z bremenom), `Trikot` in `Zvezda` (tokovi, ki
tečejo v točke A, B, C s potenciali VA, VB, VC). Upornost med dvema točkama pri odprti tretji je tisti R, za katerega je napetost R·I pri
vsakem toku. »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta.
Ni v Leanu: zakona sama (predpostavki); Theveninov izrek za poljubno linearno vezje (dokazan je v datoteki lekcije
UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir; tu za vezja iz primerov); kdaj je katera metoda krajša; definicije vozlišča,
veje in zanke; da noben par upornikov v mostiču ni zaporeden ali vzporeden; polnjenje in staranje akumulatorja; nelinearna vezja, SPICE;
zgodovina, zgodbe, analogija z višinami, besedila nalog (podatki so v predpostavkah izrekov), risba, navodila in opozorila.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_UMFE_ET1.MetodeAnalizeVezij

open Matrix

/-- Dve veji z viroma U₁, U₂ in uporoma R₁, R₂ (od D do A) ter upor R₃ od A do D; V je potencial A glede na D. -/
structure Dva (U₁ U₂ R₁ R₂ R₃ V I₁ I₂ I₃ : ℝ) : Prop where
  prva : R₁ * I₁ = U₁ - V
  druga : R₂ * I₂ = U₂ - V
  tretja : R₃ * I₃ = V
  kzt : I₁ + I₂ = I₃
/-- Zančna enačba levega in desnega okenca. -/
structure Okenci (U₁ U₂ R₁ R₂ R₃ Ia Ib : ℝ) : Prop where
  levo : U₁ = R₁ * Ia + R₃ * (Ia - Ib)
  desno : -U₂ = R₃ * (Ib - Ia) + R₂ * Ib
/-- Theveninov vir z bremenom R_p. -/
structure Breme (Uth Rth Rp I U : ℝ) : Prop where
  vir : U = Uth - Rth * I
  ohm : U = Rp * I
/-- Baterija U, linija R₁ do Celja, tam R₂ proti zemlji, linija R₃ do Maribora; V je potencial v Celju, iz sponk v Mariboru teče I pri napetosti W. -/
structure Linija (U R₁ R₂ R₃ I V W : ℝ) : Prop where
  kzt : (U - V) / R₁ = V / R₂ + I
  sponke : W = V - R₃ * I
/-- Mostič na viru U: P–B je R₁, B–Q je R₂, P–C je R₃, C–Q je R₄; potenciala glede na Q, I teče od B proti C. -/
structure Most (U R₁ R₂ R₃ R₄ I VB VC : ℝ) : Prop where
  kztB : (U - VB) / R₁ = VB / R₂ + I
  kztC : (U - VC) / R₃ + I = VC / R₄
/-- Trikot upornikov: tokovi IA, IB, IC tečejo od zunaj v točke s potenciali VA, VB, VC. -/
structure Trikot (Rab Rbc Rca VA VB VC IA IB IC : ℝ) : Prop where
  a : IA = (VA - VB) / Rab + (VA - VC) / Rca
  b : IB = (VB - VA) / Rab + (VB - VC) / Rbc
  c : IC = (VC - VA) / Rca + (VC - VB) / Rbc
/-- Zvezda upornikov s središčem na potencialu VS. -/
def Zvezda (Ra Rb Rc VA VB VC IA IB IC : ℝ) : Prop := ∃ VS, VA - VS = Ra * IA ∧ VB - VS = Rb * IB ∧ VC - VS = Rc * IC ∧ IA + IB + IC = 0
/-- R je upornost trikota med A in B, ko je C odprta. -/
def UporT (Rab Rbc Rca R : ℝ) : Prop := ∀ VA VB VC IA IB, Trikot Rab Rbc Rca VA VB VC IA IB 0 → VA - VB = R * IA
/-- R je upornost zvezde med A in B, ko je C odprta. -/
def UporZ (Ra Rb Rc R : ℝ) : Prop := ∀ VA VB VC IA IB, Zvezda Ra Rb Rc VA VB VC IA IB 0 → VA - VB = R * IA
/-- Pogoj enakovrednosti: enaka upornost med vsakim parom točk, ko je tretja odprta (druga dva para dobimo s ciklično zamenjavo oznak). -/
def Enakovredni (Rab Rbc Rca Ra Rb Rc : ℝ) : Prop := (∀ R, UporT Rab Rbc Rca R ↔ UporZ Ra Rb Rc R) ∧ (∀ R, UporT Rbc Rca Rab R ↔ UporZ Rb Rc Ra R) ∧
  ∀ R, UporT Rca Rab Rbc R ↔ UporZ Rc Ra Rb R

/-! ## Pomožno -/
/-- pomozno -/
theorem med {y c e : ℝ} (h1 : c - e < y) (h2 : y < c + e) : |y - c| < e := abs_lt.2 ⟨by linarith, by linarith⟩

/-- pomozno -/
theorem dva {U₁ U₂ R₁ R₂ R₃ V I₁ I₂ I₃ : ℝ} (h1 : R₁ ≠ 0) (h2 : R₂ ≠ 0) (h3 : R₃ ≠ 0) : Dva U₁ U₂ R₁ R₂ R₃ V I₁ I₂ I₃ ↔
    I₁ = (U₁ - V) / R₁ ∧ I₂ = (U₂ - V) / R₂ ∧ I₃ = V / R₃ ∧ (U₁ - V) / R₁ + (U₂ - V) / R₂ = V / R₃ := by
  constructor
  · rintro ⟨a, b, c, d⟩
    have a' : I₁ = (U₁ - V) / R₁ := by rw [eq_div_iff h1]; linarith
    have b' : I₂ = (U₂ - V) / R₂ := by rw [eq_div_iff h2]; linarith
    have c' : I₃ = V / R₃ := by rw [eq_div_iff h3]; linarith
    exact ⟨a', b', c', by rw [← a', ← b', ← c', d]⟩
  · rintro ⟨rfl, rfl, rfl, d⟩
    exact ⟨by field_simp, by field_simp, by field_simp, d⟩
/-- pomozno -/
theorem breme {Uth Rth Rp I U : ℝ} (hR : 0 < Rth) (hL : 0 ≤ Rp) : Breme Uth Rth Rp I U ↔ I = Uth / (Rth + Rp) ∧ U = Rp * I := by
  have hs : 0 < Rth + Rp := by linarith
  constructor
  · rintro ⟨a, b⟩
    exact ⟨by rw [eq_div_iff hs.ne']; linarith, b⟩
  · rintro ⟨a, b⟩
    refine ⟨?_, b⟩
    rw [b, a]; field_simp; ring
/-- pomozno -/
theorem linija {U R₁ R₂ R₃ I V W : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) : Linija U R₁ R₂ R₃ I V W ↔ V = U * (R₂ / (R₁ + R₂)) - R₁ * R₂ / (R₁ + R₂) * I ∧ W = V - R₃ * I := by
  constructor
  · rintro ⟨k, s⟩
    refine ⟨?_, s⟩
    field_simp at k ⊢; linarith
  · rintro ⟨k, s⟩
    refine ⟨?_, s⟩
    rw [k]; field_simp; ring
/-- pomozno -/
theorem most {U R₁ R₂ R₃ R₄ I VB VC : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) : Most U R₁ R₂ R₃ R₄ I VB VC ↔
    VB = U * (R₂ / (R₁ + R₂)) - R₁ * R₂ / (R₁ + R₂) * I ∧ VC = U * (R₄ / (R₃ + R₄)) + R₃ * R₄ / (R₃ + R₄) * I := by
  constructor
  · rintro ⟨a, b⟩
    constructor
    · field_simp at a ⊢; linarith
    · field_simp at b ⊢; linarith
  · rintro ⟨a, b⟩
    constructor
    · rw [a]; field_simp; ring
    · rw [b]; field_simp; ring

/-! ## Število neodvisnih enačb -/
/-- Vezje kot usmerjen graf: veja e teče od vozlišča z e do vozlišča k e; iz vsakega vozlišča pridemo po vejah (v poljubni smeri) v vsako drugo. -/
structure Graf {V E : Type} (z k : E → V) : Prop where
  povezan : ∀ u v, Relation.EqvGen (fun u v => ∃ e, z e = u ∧ k e = v) u v
/-- Vozliščna matrika: vrstica vozlišča v je KZT (tok veje priteče v konec in odteče iz začetka). -/
def B {V E : Type} [DecidableEq V] (z k : E → V) : Matrix V E ℝ := Matrix.of fun v e => (if k e = v then 1 else 0) - (if z e = v then 1 else 0)
/-- Prostor krožnih tokov (KZT velja v vsakem vozlišču); njegova razsežnost je število neodvisnih zank in s tem neodvisnih enačb KZN. -/
abbrev Kroznica {V E : Type} [DecidableEq V] [Fintype E] (z k : E → V) : Submodule ℝ (E → ℝ) := LinearMap.ker (B z k).mulVecLin

/-- pomozno -/
theorem rang {V E : Type} [Fintype V] [DecidableEq V] [Nonempty V] [Fintype E] [DecidableEq E] {z k : E → V} (h : Graf z k) :
    (B z k).rank + 1 = Fintype.card V ∧ Module.finrank ℝ (Kroznica z k) + Fintype.card V = Fintype.card E + 1 := by
  have mv : ∀ (φ : V → ℝ) (e : E), ((B z k)ᵀ *ᵥ φ) e = φ (k e) - φ (z e) := fun φ e => by
    simp [B, Matrix.mulVec, dotProduct, sub_mul, Finset.sum_sub_distrib]
  have ker : LinearMap.ker (B z k)ᵀ.mulVecLin = Submodule.span ℝ {fun _ : V => (1 : ℝ)} := by
    ext φ
    rw [LinearMap.mem_ker, Submodule.mem_span_singleton]
    constructor
    · intro hφ
      obtain ⟨v₀⟩ := ‹Nonempty V›
      refine ⟨φ v₀, ?_⟩
      have key : ∀ u v, φ u = φ v := fun u v => by
        induction h.povezan u v with
        | rel u v h =>
          obtain ⟨e, rfl, rfl⟩ := h
          have := congrFun hφ e
          rw [Matrix.mulVecLin_apply, mv] at this
          simp only [Pi.zero_apply] at this; linarith
        | refl => rfl
        | symm _ _ _ i => exact i.symm
        | trans _ _ _ _ _ i j => exact i.trans j
      ext v; simp [key v₀ v]
    · rintro ⟨c, rfl⟩
      ext e; rw [Matrix.mulVecLin_apply, mv]; simp
  have r1 := LinearMap.finrank_range_add_finrank_ker (B z k)ᵀ.mulVecLin
  have hne : (fun _ : V => (1 : ℝ)) ≠ 0 := fun e => by obtain ⟨v⟩ := ‹Nonempty V›; exact one_ne_zero (congrFun e v)
  rw [ker, finrank_span_singleton hne, Module.finrank_fintype_fun_eq_card] at r1
  have r2 := LinearMap.finrank_range_add_finrank_ker (B z k).mulVecLin
  rw [Module.finrank_fintype_fun_eq_card] at r2
  have r3 : (B z k).rank + 1 = Fintype.card V := by rw [← Matrix.rank_transpose]; exact r1
  refine ⟨r3, ?_⟩
  have : Module.finrank ℝ (LinearMap.range (B z k).mulVecLin) = (B z k).rank := rfl
  rw [this] at r2
  have r4 : Module.finrank ℝ (Kroznica z k) = Module.finrank ℝ (LinearMap.ker (B z k).mulVecLin) := rfl
  omega

/-- Vezje z zemljevida: vozlišči A (0) in D (1), veji 1 in 2 od D do A, veja 3 od A do D.
pomozno -/
theorem graf_3 : Graf (V := Fin 2) (E := Fin 3) ![1, 1, 0] ![0, 0, 1] := by
  refine ⟨fun u v => ?_⟩
  have h : Relation.EqvGen (fun u v => ∃ e : Fin 3, (![1, 1, 0] : Fin 3 → Fin 2) e = u ∧ (![0, 0, 1] : Fin 3 → Fin 2) e = v) 0 1 := .rel _ _ ⟨2, rfl, rfl⟩
  fin_cases u <;> fin_cases v
  · exact .refl _
  · exact h
  · exact h.symm
  · exact .refl _

/-- KZT v A pri vezju z zemljevida je I₁ + I₂ = I₃; povezano vezje z n vozlišči in b vejami ima n − 1 neodvisnih enačb KZT (rang vozliščne matrike) in
b − n + 1 neodvisnih zank; pri zemljevidu 1 in 2.
trditev: UNI-UMFE-ET1/metode-analize-vezij#stevilo-enacb
besedilo: »V vozlišču $A$ torej $I_1 + I_2 = I_3$. Po vsaki zanki je vsota napetosti enaka nič (zakon za napetosti, KZN), tako kot je po krožnem izletu vsota vzponov in spustov nič. Vezje z $n$ vozlišči in $b$ vejami da $n - 1$ neodvisnih vozliščnih enačb in $b - n + 1$ neodvisnih zančnih enačb. Pri nas je to $1$ in $2$.« -/
theorem stevilo_enacb : (∀ I : Fin 3 → ℝ, (B (![1, 1, 0] : Fin 3 → Fin 2) (![0, 0, 1] : Fin 3 → Fin 2) *ᵥ I) 0 = 0 ↔ I 0 + I 1 = I 2) ∧
    (∀ (V E : Type) [Fintype V] [DecidableEq V] [Nonempty V] [Fintype E] [DecidableEq E] (z k : E → V), Graf z k →
      (B z k).rank = Fintype.card V - 1 ∧ (Module.finrank ℝ (Kroznica z k) : ℤ) = Fintype.card E - Fintype.card V + 1) ∧
    (B (![1, 1, 0] : Fin 3 → Fin 2) (![0, 0, 1] : Fin 3 → Fin 2)).rank = 1 ∧ Module.finrank ℝ (Kroznica (![1, 1, 0] : Fin 3 → Fin 2) (![0, 0, 1] : Fin 3 → Fin 2)) = 2 := by
  refine ⟨fun I => ?_, fun V E _ _ _ _ _ z k h => ?_, ?_, ?_⟩
  · simp [B, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
    constructor <;> intro h <;> linarith
  · have := rang h; constructor <;> omega
  · have := (rang graf_3).1; simp at this; omega
  · have := (rang graf_3).2; simp at this; omega
example := stevilo_enacb.2.1 _ _ _ _ graf_3

/-- Pet vozlišč da štiri enačbe; dve vozlišči z desetimi vejami eno vozliščno enačbo (pri poljubnem številu vej) in 9 zančnih.
trditev: UNI-UMFE-ET1/metode-analize-vezij#pet-vozlisc
besedilo: »Pri petih vozliščih štiri (vsa razen referenčnega). Pri dveh vozliščih le eno, ne glede na to, koliko vzporednih vej ju povezuje; zančnih enačb bi bilo tam $10 - 2 + 1 = 9$.« -/
theorem pet_vozlisc {V E : Type} [Fintype V] [DecidableEq V] [Nonempty V] [Fintype E] [DecidableEq E] {z k : E → V} (h : Graf z k) :
    (Fintype.card V = 5 → (B z k).rank = 4) ∧ (Fintype.card V = 2 → (B z k).rank = 1 ∧ (Fintype.card E = 10 → Module.finrank ℝ (Kroznica z k) = 10 - 2 + 1 ∧ 10 - 2 + 1 = 9)) := by
  have := rang h
  refine ⟨fun a => by omega, fun a => ⟨by omega, fun b => ⟨by omega, by norm_num⟩⟩⟩

/-- pomozno -/
theorem graf_10 : Graf (V := Fin 2) (E := Fin 10) (fun _ => 0) (fun _ => 1) := by
  refine ⟨fun u v => ?_⟩
  have h : Relation.EqvGen (fun u v => ∃ _ : Fin 10, (0 : Fin 2) = u ∧ (1 : Fin 2) = v) 0 1 := .rel _ _ ⟨0, rfl, rfl⟩
  fin_cases u <;> fin_cases v
  · exact .refl _
  · exact h
  · exact h.symm
  · exact .refl _
/-- pomozno -/
theorem graf_5 : Graf (V := Fin 5) (E := Fin 4) (fun _ => 0) (fun e => e.succ) := by
  have h : ∀ v : Fin 5, Relation.EqvGen (fun u v => ∃ e : Fin 4, (0 : Fin 5) = u ∧ e.succ = v) 0 v := fun v => by
    refine Fin.cases (.refl _) (fun e => .rel _ _ ⟨e, rfl, rfl⟩) v
  exact ⟨fun u v => (h u).symm.trans _ _ _ (h v)⟩
example := (pet_vozlisc graf_5).1 rfl
example := (pet_vozlisc graf_10).2 rfl
example := ((pet_vozlisc graf_10).2 rfl).2 rfl

/-- Vsota vseh vozliščnih enačb je 0 = 0, zato je sistem vseh n enačb odvisen; neodvisnih je n − 1.
trditev: UNI-UMFE-ET1/metode-analize-vezij#prevec-enacb
besedilo: »Zapiše KZT za vsa vozlišča, tudi referenčno, in dobi odvisen sistem. Neodvisnih je le $n - 1$.« -/
theorem prevec {V E : Type} [Fintype V] [DecidableEq V] [Nonempty V] [Fintype E] [DecidableEq E] {z k : E → V} (h : Graf z k) :
    (∀ e, ∑ v, B z k v e = 0) ∧ ¬ LinearIndependent ℝ (B z k).row ∧ (B z k).rank = Fintype.card V - 1 := by
  have s : ∀ e, ∑ v, B z k v e = 0 := fun e => by simp [B, Finset.sum_sub_distrib]
  refine ⟨s, fun li => ?_, by have := (rang h).1; omega⟩
  have := Fintype.linearIndependent_iff.1 li (fun _ => 1) (by ext e; rw [Finset.sum_apply]; simpa [Matrix.row] using s e) (Classical.arbitrary V)
  exact one_ne_zero this
example := prevec graf_3

/-! ## Metoda vozliščnih potencialov -/
/-- Neznanka je le V_A: vezje je rešeno natanko tedaj, ko V_A ustreza eni enačbi, tokovi (npr. I₃ = V_A/R₃) pa so izraženi z njim.
trditev: UNI-UMFE-ET1/metode-analize-vezij#vozliscna-metoda
besedilo: »Neznanka je potem samo potencial $V_A$. Tok vsake veje izrazimo z njim in Ohmovim zakonom, npr. $I_3 = \frac{V_A}{R_3}$. Ko izraze vstavimo v KZT, dobimo eno samo enačbo.« -/
theorem vozliscna {U₁ U₂ R₁ R₂ R₃ V I₁ I₂ I₃ : ℝ} (h1 : R₁ ≠ 0) (h2 : R₂ ≠ 0) (h3 : R₃ ≠ 0) : Dva U₁ U₂ R₁ R₂ R₃ V I₁ I₂ I₃ ↔
    (I₁ = (U₁ - V) / R₁ ∧ I₂ = (U₂ - V) / R₂ ∧ I₃ = V / R₃) ∧ (U₁ - V) / R₁ + (U₂ - V) / R₂ = V / R₃ := by rw [dva h1 h2 h3]; tauto

/-- pomozno -/
theorem dva_je : Dva 12 3 2 2 4 6 3 (-1.5) 1.5 := by constructor <;> norm_num
example := (vozliscna (by norm_num) (by norm_num) (by norm_num)).1 dva_je

/-- KZT v A.
trditev: UNI-UMFE-ET1/metode-analize-vezij#kzt-a
besedilo: »KZT v $A$: $\dfrac{U_1 - V_A}{R_1} + \dfrac{U_2 - V_A}{R_2} = \dfrac{V_A}{R_3}$« -/
theorem kzt_a {U₁ U₂ R₁ R₂ R₃ V I₁ I₂ I₃ : ℝ} (h1 : R₁ ≠ 0) (h2 : R₂ ≠ 0) (h3 : R₃ ≠ 0) (h : Dva U₁ U₂ R₁ R₂ R₃ V I₁ I₂ I₃) :
    (U₁ - V) / R₁ + (U₂ - V) / R₂ = V / R₃ := ((dva h1 h2 h3).1 h).2.2.2
example := kzt_a (by norm_num) (by norm_num) (by norm_num) dva_je

/-- Korak 1: tok veje iz razlike potencialov.
trditev: UNI-UMFE-ET1/metode-analize-vezij#vozlisce-1
besedilo: »potencial na vrhu vira je $U_1$, na drugi strani $R_1$ pa $V_A$, zato $I_1 = \frac{U_1 - V_A}{R_1}$« -/
theorem vozlisce_1 {U₁ U₂ R₁ R₂ R₃ V I₁ I₂ I₃ : ℝ} (h1 : R₁ ≠ 0) (h2 : R₂ ≠ 0) (h : Dva U₁ U₂ R₁ R₂ R₃ V I₁ I₂ I₃) : I₁ = (U₁ - V) / R₁ ∧ I₂ = (U₂ - V) / R₂ :=
  ⟨by rw [eq_div_iff h1]; linarith [h.prva], by rw [eq_div_iff h2]; linarith [h.druga]⟩
example := vozlisce_1 (by norm_num) (by norm_num) dva_je

/-- Vezje z zemljevida s podatki primera. -/
abbrev Zem (V I₁ I₂ I₃ : ℝ) : Prop := Dva 12 3 2 2 4 V I₁ I₂ I₃
/-- pomozno -/
theorem zem {V I₁ I₂ I₃ : ℝ} (h : Zem V I₁ I₂ I₃) : V = 6 ∧ I₁ = 3 ∧ I₂ = -1.5 ∧ I₃ = 1.5 := by
  obtain ⟨a, b, c, d⟩ := h
  norm_num; refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

/-- Korak 2.
trditev: UNI-UMFE-ET1/metode-analize-vezij#vozlisce-2
besedilo: »Vstavimo: $\frac{12 - V_A}{2} + \frac{3 - V_A}{2} = \frac{V_A}{4}$.« -/
theorem vozlisce_2 {V I₁ I₂ I₃ : ℝ} (h : Zem V I₁ I₂ I₃) : (12 - V) / 2 + (3 - V) / 2 = V / 4 := kzt_a (by norm_num) (by norm_num) (by norm_num) h
example := vozlisce_2 dva_je

/-- Korak 3: vsaka enačba je enakovredna prejšnji.
trditev: UNI-UMFE-ET1/metode-analize-vezij#vozlisce-3
besedilo: »Pomnožimo s $4$, da se znebimo ulomkov: $24 - 2V_A + 6 - 2V_A = V_A$, torej $30 = 5V_A$ in $V_A = 6\,\mathrm{V}$.« -/
theorem vozlisce_3 (V : ℝ) : ((12 - V) / 2 + (3 - V) / 2 = V / 4 ↔ 24 - 2 * V + 6 - 2 * V = V) ∧ (24 - 2 * V + 6 - 2 * V = V ↔ 30 = 5 * V) ∧ (30 = 5 * V ↔ V = 6) := by
  refine ⟨?_, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Korak 4: tokovi.
trditev: UNI-UMFE-ET1/metode-analize-vezij#vozlisce-4
besedilo: »Tokovi: $I_1 = (12 - 6)/2 = 3\,\mathrm{A}$, $I_2 = (3 - 6)/2 = -1{,}5\,\mathrm{A}$, $I_3 = 6/4 = 1{,}5\,\mathrm{A}$.« -/
theorem vozlisce_4 {V I₁ I₂ I₃ : ℝ} (h : Zem V I₁ I₂ I₃) : (I₁ = (12 - 6) / 2 ∧ I₁ = 3) ∧ (I₂ = (3 - 6) / 2 ∧ I₂ = -1.5) ∧ I₃ = 6 / 4 ∧ I₃ = 1.5 := by
  obtain ⟨-, a, b, c⟩ := zem h; rw [a, b, c]; norm_num
example := vozlisce_4 dva_je

/-- Korak 5: preizkus KZT.
trditev: UNI-UMFE-ET1/metode-analize-vezij#vozlisce-5
besedilo: »KZT: $3 + (-1{,}5) = 1{,}5$. Drži.« -/
theorem vozlisce_5 {V I₁ I₂ I₃ : ℝ} (h : Zem V I₁ I₂ I₃) : I₁ + I₂ = 3 + -1.5 ∧ I₁ + I₂ = 1.5 ∧ I₁ + I₂ = I₃ := by
  obtain ⟨-, a, b, c⟩ := zem h; rw [a, b, c]; norm_num
example := vozlisce_5 dva_je

/-- Odgovor: I₂ < 0, od A v desni vir teče −I₂ = 1,5 A.
trditev: UNI-UMFE-ET1/metode-analize-vezij#vozlisce-odgovor
besedilo: »Odgovor: $V_A = 6\,\mathrm{V}$. Skozi $R_3$ teče $1{,}5\,\mathrm{A}$. Tok $I_2$ je negativen: $1{,}5\,\mathrm{A}$ teče od $A$ v desni vir« -/
theorem vozlisce_6 {V I₁ I₂ I₃ : ℝ} (h : Zem V I₁ I₂ I₃) : V = 6 ∧ I₃ = 1.5 ∧ I₂ < 0 ∧ -I₂ = 1.5 := by
  obtain ⟨v, a, b, c⟩ := zem h; rw [v, b, c]; norm_num
example := vozlisce_6 dva_je

/-! ## Metoda zančnih tokov -/
/-- Zančna metoda da isto vezje: I₁ = I_a, I₂ = −I_b, tok v skupni veji je I₃ = I_a − I_b; dve enačbi z dvema neznankama.
trditev: UNI-UMFE-ET1/metode-analize-vezij#zancna-metoda
besedilo: »V zunanjih vejah teče samo en zančni tok. V skupni veji z $R_3$ tečeta oba, v nasprotnih smereh, zato je tok tam $I_a - I_b$. Za vsako okence zapišemo KZN in dobimo dve enačbi z dvema neznankama.« -/
theorem zancna {U₁ U₂ R₁ R₂ R₃ Ia Ib : ℝ} : Okenci U₁ U₂ R₁ R₂ R₃ Ia Ib ↔ ∃ V, Dva U₁ U₂ R₁ R₂ R₃ V Ia (-Ib) (Ia - Ib) := by
  constructor
  · rintro ⟨a, b⟩
    exact ⟨R₃ * (Ia - Ib), by linarith, by linarith, rfl, by ring⟩
  · rintro ⟨V, a, b, c, -⟩
    exact ⟨by linarith, by linarith⟩

/-- pomozno -/
theorem ok_je : Okenci 12 3 2 2 4 3 1.5 := by constructor <;> norm_num
/-- pomozno -/
theorem dva_ab {U₁ U₂ R₁ R₂ R₃ V I₁ I₂ I₃ : ℝ} (h : Dva U₁ U₂ R₁ R₂ R₃ V I₁ I₂ I₃) : Okenci U₁ U₂ R₁ R₂ R₃ I₁ (-I₂) :=
  zancna.2 ⟨V, by rw [neg_neg, sub_neg_eq_add, h.kzt]; exact h⟩
/-- pomozno -/
theorem okenci {Ia Ib : ℝ} (h : Okenci 12 3 2 2 4 Ia Ib) : Ia = 3 ∧ Ib = 1.5 := by
  obtain ⟨a, b⟩ := h; norm_num; constructor <;> linarith

/-- Levo okence (KZN iz padcev napetosti na vejah).
trditev: UNI-UMFE-ET1/metode-analize-vezij#levo-okence
besedilo: »Levo okence: $U_1 = R_1 I_a + R_3 (I_a - I_b)$« -/
theorem levo_okence {U₁ U₂ R₁ R₂ R₃ V Ia Ib : ℝ} (h : Dva U₁ U₂ R₁ R₂ R₃ V Ia (-Ib) (Ia - Ib)) : U₁ = R₁ * Ia + R₃ * (Ia - Ib) := (zancna.2 ⟨V, h⟩).levo
example := levo_okence (U₁ := 12) (U₂ := 3) (R₁ := 2) (R₂ := 2) (R₃ := 4) (V := 6) (Ia := 3) (Ib := 1.5) (by constructor <;> norm_num)

/-- Desno okence.
trditev: UNI-UMFE-ET1/metode-analize-vezij#desno-okence
besedilo: »Desno okence: $-U_2 = R_3 (I_b - I_a) + R_2 I_b$« -/
theorem desno_okence {U₁ U₂ R₁ R₂ R₃ V Ia Ib : ℝ} (h : Dva U₁ U₂ R₁ R₂ R₃ V Ia (-Ib) (Ia - Ib)) : -U₂ = R₃ * (Ib - Ia) + R₂ * Ib := (zancna.2 ⟨V, h⟩).desno
example := desno_okence (U₁ := 12) (U₂ := 3) (R₁ := 2) (R₂ := 2) (R₃ := 4) (V := 6) (Ia := 3) (Ib := 1.5) (by constructor <;> norm_num)

/-- Korak 1.
trditev: UNI-UMFE-ET1/metode-analize-vezij#zanka-1
besedilo: »Vstavimo: $12 = 6 I_a - 4 I_b$.« -/
theorem zanka_1 {Ia Ib : ℝ} (h : Okenci 12 3 2 2 4 Ia Ib) : 12 = 6 * Ia - 4 * Ib := by linarith [h.levo]
example := zanka_1 ok_je

/-- Korak 2.
trditev: UNI-UMFE-ET1/metode-analize-vezij#zanka-2
besedilo: »Vstavimo: $-3 = -4 I_a + 6 I_b$.« -/
theorem zanka_2 {Ia Ib : ℝ} (h : Okenci 12 3 2 2 4 Ia Ib) : -3 = -4 * Ia + 6 * Ib := by linarith [h.desno]
example := zanka_2 ok_je

/-- Korak 3: 3·(prva) + 2·(druga).
trditev: UNI-UMFE-ET1/metode-analize-vezij#zanka-3
besedilo: »Prvo enačbo pomnožimo s $3$, drugo z $2$ in ju seštejemo, da $I_b$ izpade: $36 - 6 = 10 I_a$, torej $I_a = 30/10 = 3\,\mathrm{A}$.« -/
theorem zanka_3 {Ia Ib : ℝ} (h1 : 12 = 6 * Ia - 4 * Ib) (h2 : -3 = -4 * Ia + 6 * Ib) : 3 * (6 * Ia - 4 * Ib) + 2 * (-4 * Ia + 6 * Ib) = 10 * Ia ∧ 36 - 6 = 10 * Ia ∧ Ia = 30 / 10 ∧ Ia = 3 :=
  ⟨by ring, by linarith, by linarith, by linarith⟩
example := zanka_3 (zanka_1 ok_je) (zanka_2 ok_je)

/-- Korak 4.
trditev: UNI-UMFE-ET1/metode-analize-vezij#zanka-4
besedilo: »Iz druge enačbe: $6 I_b = -3 + 12 = 9$, torej $I_b = 9/6 = 1{,}5\,\mathrm{A}$.« -/
theorem zanka_4 {Ia Ib : ℝ} (h : Okenci 12 3 2 2 4 Ia Ib) : 6 * Ib = -3 + 12 ∧ 6 * Ib = 9 ∧ Ib = 9 / 6 ∧ Ib = 1.5 := by rw [(okenci h).2]; norm_num
example := zanka_4 ok_je

/-- Korak 5.
trditev: UNI-UMFE-ET1/metode-analize-vezij#zanka-5
besedilo: »Tok skozi $R_3$: $I_a - I_b = 3 - 1{,}5 = 1{,}5\,\mathrm{A}$, navzdol.« -/
theorem zanka_5 {Ia Ib : ℝ} (h : Okenci 12 3 2 2 4 Ia Ib) : Ia - Ib = 3 - 1.5 ∧ Ia - Ib = 1.5 ∧ 0 < Ia - Ib := by rw [(okenci h).1, (okenci h).2]; norm_num
example := zanka_5 ok_je

/-- Odgovor: ujema se z vozliščno metodo; tok skozi U₂ od plusa proti minusu (−I₂ = I_b) je pozitiven.
trditev: UNI-UMFE-ET1/metode-analize-vezij#zanka-odgovor
besedilo: »Odgovor: $I_a = 3\,\mathrm{A}$, $I_b = 1{,}5\,\mathrm{A}$, skozi $R_3$ teče $1{,}5\,\mathrm{A}$, enako kot v primeru 1. Desni zančni tok teče v smeri urinega kazalca skozi $U_2$ od plusa proti minusu« -/
theorem zanka_6 {Ia Ib V I₁ I₂ I₃ : ℝ} (h : Okenci 12 3 2 2 4 Ia Ib) (k : Zem V I₁ I₂ I₃) : Ia = 3 ∧ Ib = 1.5 ∧ Ia - Ib = 1.5 ∧ Ia - Ib = I₃ ∧ -I₂ = Ib ∧ 0 < Ib := by
  obtain ⟨-, a, b, c⟩ := zem k; rw [(okenci h).1, (okenci h).2, b, c]; norm_num
example := zanka_6 ok_je dva_je

/-! ## Theveninov nadomestni vir -/
/-- pomozno -/
theorem br_je {Uth Rth Rp : ℝ} (hR : 0 < Rth) (hL : 0 ≤ Rp) : Breme Uth Rth Rp (Uth / (Rth + Rp)) (Rp * (Uth / (Rth + Rp))) := (breme hR hL).2 ⟨rfl, rfl⟩

/-- Tok v bremenu R_p.
trditev: UNI-UMFE-ET1/metode-analize-vezij#tok-bremena
besedilo: »$$I_\mathrm{p} = \frac{U_\mathrm{Th}}{R_\mathrm{Th} + R_\mathrm{p}}$$« -/
theorem tok_bremena {Uth Rth Rp I U : ℝ} (hR : 0 < Rth) (hL : 0 ≤ Rp) (h : Breme Uth Rth Rp I U) : I = Uth / (Rth + Rp) := ((breme hR hL).1 h).1
example := tok_bremena one_pos zero_le_two (br_je (Uth := 5) one_pos zero_le_two)

/-- Kratek stik je breme R_p = 0; iz U_Th in I_k dobimo R_Th.
trditev: UNI-UMFE-ET1/metode-analize-vezij#kratek-stik
besedilo: »Steče $I_k = \frac{U_\mathrm{Th}}{R_\mathrm{Th}}$, ker je $R_\mathrm{p} = 0$. Zato $R_\mathrm{Th} = \frac{U_\mathrm{Th}}{I_k}$: dve meritvi na sponkah zadoščata, notranjosti škatle ni treba poznati.« -/
theorem kratek_stik {Uth Rth Ik U : ℝ} (hU : Uth ≠ 0) (hR : 0 < Rth) (h : Breme Uth Rth 0 Ik U) : Ik = Uth / Rth ∧ Rth = Uth / Ik := by
  have e : Ik = Uth / Rth := by rw [((breme hR le_rfl).1 h).1, add_zero]
  exact ⟨e, by rw [e]; field_simp⟩
example := kratek_stik (by norm_num) one_pos (br_je (Uth := 5) one_pos le_rfl)

/-- Upornost sponk v Mariboru pri U = 0. -/
def UporL (R₁ R₂ R₃ R : ℝ) : Prop := ∀ I V W, Linija 0 R₁ R₂ R₃ I V W → W = -(R * I)
/-- pomozno -/
theorem lin_je {U R₁ R₂ R₃ : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) (I : ℝ) : Linija U R₁ R₂ R₃ I (U * (R₂ / (R₁ + R₂)) - R₁ * R₂ / (R₁ + R₂) * I)
    (U * (R₂ / (R₁ + R₂)) - R₁ * R₂ / (R₁ + R₂) * I - R₃ * I) := (linija h1 h2).2 ⟨rfl, rfl⟩
/-- pomozno -/
theorem uporL {R₁ R₂ R₃ R : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) : UporL R₁ R₂ R₃ R ↔ R = R₁ * R₂ / (R₁ + R₂) + R₃ := by
  constructor
  · intro h
    have := h 1 _ _ (lin_je h1 h2 1); linarith
  · intro h I V W k
    obtain ⟨a, b⟩ := (linija h1 h2).1 k
    rw [b, a, h]; ring

/-- Obrazci: napetost odprtih sponk, upornost pri kratko sklenjeni bateriji, tok sprejemnika R_p.
trditev: UNI-UMFE-ET1/metode-analize-vezij#obrazci-3
besedilo: »$U_\mathrm{Th} = U \dfrac{R_2}{R_1 + R_2}$, $R_\mathrm{Th} = \dfrac{R_1 R_2}{R_1 + R_2} + R_3$, $I_\mathrm{p} = \dfrac{U_\mathrm{Th}}{R_\mathrm{Th} + R_\mathrm{p}}$« -/
theorem obrazci_3 {U R₁ R₂ R₃ Rp Uth Rth V₀ I V W : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) (h3 : 0 < R₃) (hp : 0 ≤ Rp) (h0 : Linija U R₁ R₂ R₃ 0 V₀ Uth) (hR : UporL R₁ R₂ R₃ Rth)
    (h : Linija U R₁ R₂ R₃ I V W) (ohm : W = Rp * I) : Uth = U * (R₂ / (R₁ + R₂)) ∧ Rth = R₁ * R₂ / (R₁ + R₂) + R₃ ∧ I = Uth / (Rth + Rp) := by
  have a := (linija h1 h2).1 h0
  have r := (uporL h1 h2).1 hR
  have b := (linija h1 h2).1 h
  have u : Uth = U * (R₂ / (R₁ + R₂)) := by rw [a.2, a.1]; ring
  have hr : 0 < Rth := by rw [r]; positivity
  exact ⟨u, r, ((breme hr hp).1 ⟨by rw [b.2, b.1, u, r]; ring, ohm⟩).1⟩

/-- Telegrafska linija iz primera. -/
abbrev Tel (I V W : ℝ) : Prop := Linija 60 400 600 260 I V W
/-- pomozno -/
theorem tel {I V W : ℝ} : Tel I V W ↔ V = 36 - 240 * I ∧ W = 36 - 500 * I := by
  rw [Tel, linija (by norm_num) (by norm_num)]
  constructor <;> rintro ⟨a, b⟩ <;> norm_num at a b ⊢ <;> constructor <;> linarith
example := obrazci_3 (Rp := 100) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (lin_je (U := 60) (R₁ := 400) (R₂ := 600) (R₃ := 260) (by norm_num) (by norm_num) 0)
  ((uporL (by norm_num) (by norm_num)).2 rfl) ((tel (I := 0.06) (W := 100 * 0.06)).2 ⟨rfl, by norm_num⟩) rfl

/-- Korak 1: brez toka skozi R₃ je napetost v Mariboru enaka napetosti v Celju.
trditev: UNI-UMFE-ET1/metode-analize-vezij#telegraf-1
besedilo: »Sprejemnik odklopimo. Skozi $R_3$ potem ne teče tok, zato je napetost v Mariboru enaka napetosti na napravi v Celju (delilnik): $U_\mathrm{Th} = 60 \cdot 600/1000 = 36\,\mathrm{V}$.« -/
theorem telegraf_1 {V W : ℝ} (h : Tel 0 V W) : W = V ∧ W = 60 * 600 / 1000 ∧ W = 36 := by obtain ⟨a, b⟩ := tel.1 h; rw [a, b]; norm_num
example := telegraf_1 (tel.2 ⟨rfl, rfl⟩)

/-- Korak 2.
trditev: UNI-UMFE-ET1/metode-analize-vezij#telegraf-2
besedilo: »Baterijo nadomestimo s kratkim stikom. Iz Maribora vidimo $R_3$ zaporedno z vzporedno vezavo $R_1$ in $R_2$: $R_\mathrm{Th} = 240 + 260 = 500\,\Omega$, ker je $400 \cdot 600/1000 = 240$.« -/
theorem telegraf_2 (R : ℝ) : UporL 400 600 260 R ↔ R = 400 * 600 / 1000 + 260 ∧ (400 * 600 / 1000 : ℝ) = 240 ∧ (240 + 260 : ℝ) = 500 := by
  rw [uporL (by norm_num) (by norm_num)]; norm_num

/-- pomozno -/
theorem tel_I {I V W Rp : ℝ} (hp : 0 ≤ Rp) (h : Tel I V W) (ohm : W = Rp * I) : I = 36 / (500 + Rp) := ((breme (by norm_num) hp).1 ⟨(tel.1 h).2, ohm⟩).1
/-- Korak 3.
trditev: UNI-UMFE-ET1/metode-analize-vezij#telegraf-3
besedilo: »Sprejemnik s $100\,\Omega$: $I_\mathrm{p} = 36/600 = 0{,}06\,\mathrm{A}$.« -/
theorem telegraf_3 {I V W : ℝ} (h : Tel I V W) (ohm : W = 100 * I) : I = 36 / 600 ∧ I = 0.06 := by rw [tel_I (by norm_num) h ohm]; norm_num
example := telegraf_3 (I := 0.06) (tel.2 ⟨rfl, by norm_num⟩) rfl

/-- Korak 4.
trditev: UNI-UMFE-ET1/metode-analize-vezij#telegraf-4
besedilo: »Sprejemnik s $400\,\Omega$: $I_\mathrm{p} = 36/900 = 0{,}04\,\mathrm{A}$.« -/
theorem telegraf_4 {I V W : ℝ} (h : Tel I V W) (ohm : W = 400 * I) : I = 36 / 900 ∧ I = 0.04 := by rw [tel_I (by norm_num) h ohm]; norm_num
example := telegraf_4 (I := 0.04) (tel.2 ⟨rfl, by norm_num⟩) rfl

/-- Odgovor.
trditev: UNI-UMFE-ET1/metode-analize-vezij#telegraf-odgovor
besedilo: »Odgovor: skozi sprejemnik teče $60\,\mathrm{mA}$ oziroma $40\,\mathrm{mA}$« -/
theorem telegraf_5 {I V W I' V' W' : ℝ} (h : Tel I V W) (ohm : W = 100 * I) (h' : Tel I' V' W') (ohm' : W' = 400 * I') : I = 60e-3 ∧ I' = 40e-3 := by
  rw [(telegraf_3 h ohm).2, (telegraf_4 h' ohm').2]; norm_num
example := telegraf_5 (I := 0.06) (I' := 0.04) (tel.2 ⟨rfl, by norm_num⟩) rfl (tel.2 ⟨rfl, by norm_num⟩) rfl

/-! ## Zvezda in trikot -/
/-- pomozno -/
theorem uporT {Rab Rbc Rca R : ℝ} (h1 : 0 < Rab) (h2 : 0 < Rbc) (h3 : 0 < Rca) : UporT Rab Rbc Rca R ↔ R = Rab * (Rbc + Rca) / (Rab + Rbc + Rca) := by
  constructor
  · intro h
    have k := h 1 0 (Rbc / (Rbc + Rca)) (1 / Rab + (1 - Rbc / (Rbc + Rca)) / Rca) (-(1 / Rab + (1 - Rbc / (Rbc + Rca)) / Rca))
      ⟨by ring, by field_simp; ring, by field_simp; ring⟩
    field_simp at k ⊢
    exact mul_left_cancel₀ h3.ne' (by linarith)
  · rintro rfl VA VB VC IA IB ⟨a, -, c⟩
    have hC : VC = (VA * Rbc + VB * Rca) / (Rbc + Rca) := by field_simp at c ⊢; linarith
    rw [a, hC]; field_simp; ring
/-- pomozno -/
theorem uporZ {Ra Rb Rc R : ℝ} : UporZ Ra Rb Rc R ↔ R = Ra + Rb := by
  constructor
  · intro h
    have := h Ra (-Rb) 0 1 (-1) ⟨0, by ring, by ring, by ring, by ring⟩; linarith
  · rintro rfl VA VB VC IA IB ⟨VS, a, b, -, d⟩
    have : IB = -IA := by linarith
    subst this; linarith
/-- pomozno -/
theorem enak {Rab Rbc Rca Ra Rb Rc : ℝ} (h1 : 0 < Rab) (h2 : 0 < Rbc) (h3 : 0 < Rca) : Enakovredni Rab Rbc Rca Ra Rb Rc ↔ Ra + Rb = Rab * (Rbc + Rca) / (Rab + Rbc + Rca) ∧
    Rb + Rc = Rbc * (Rca + Rab) / (Rab + Rbc + Rca) ∧ Rc + Ra = Rca * (Rab + Rbc) / (Rab + Rbc + Rca) := by
  have e : ∀ x y : ℝ, (∀ R, R = x ↔ R = y) ↔ y = x := fun x y => ⟨fun h => ((h x).1 rfl).symm, fun h R => by rw [h]⟩
  unfold Enakovredni
  simp only [uporT h1 h2 h3, uporT h2 h3 h1, uporT h3 h1 h2, uporZ, e]
  rw [show Rbc + Rca + Rab = Rab + Rbc + Rca by ring, show Rca + Rab + Rbc = Rab + Rbc + Rca by ring]
/-- pomozno -/
theorem zvezda {Rab Rbc Rca Ra Rb Rc : ℝ} (h1 : 0 < Rab) (h2 : 0 < Rbc) (h3 : 0 < Rca) : Enakovredni Rab Rbc Rca Ra Rb Rc ↔
    Ra = Rab * Rca / (Rab + Rbc + Rca) ∧ Rb = Rab * Rbc / (Rab + Rbc + Rca) ∧ Rc = Rbc * Rca / (Rab + Rbc + Rca) := by
  rw [enak h1 h2 h3]
  constructor
  · rintro ⟨a, b, c⟩
    refine ⟨?_, ?_, ?_⟩ <;> field_simp at a b c ⊢ <;> linarith
  · rintro ⟨rfl, rfl, rfl⟩
    refine ⟨?_, ?_, ?_⟩ <;> field_simp <;> ring

/-- Iz trikota v zvezdo: pogoj enakih upornosti med pari točk določi R_A.
trditev: UNI-UMFE-ET1/metode-analize-vezij#trikot-zvezda
besedilo: »$$R_A = \frac{R_{AB} R_{CA}}{R_{AB} + R_{BC} + R_{CA}}$$« -/
theorem trikot_zvezda {Rab Rbc Rca Ra Rb Rc : ℝ} (h1 : 0 < Rab) (h2 : 0 < Rbc) (h3 : 0 < Rca) (h : Enakovredni Rab Rbc Rca Ra Rb Rc) : Ra = Rab * Rca / (Rab + Rbc + Rca) :=
  ((zvezda h1 h2 h3).1 h).1

/-- pomozno -/
theorem en_je : Enakovredni 20 30 50 10 6 15 := (zvezda (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num)
example := trikot_zvezda (by norm_num) (by norm_num) (by norm_num) en_je

/-- pomozno -/
theorem trikot {Rab Rbc Rca Ra Rb Rc : ℝ} (h1 : 0 < Rab) (h2 : 0 < Rbc) (h3 : 0 < Rca) (h : Enakovredni Rab Rbc Rca Ra Rb Rc) :
    Rab = Ra + Rb + Ra * Rb / Rc ∧ Rbc = Rb + Rc + Rb * Rc / Ra ∧ Rca = Rc + Ra + Rc * Ra / Rb := by
  obtain ⟨a, b, c⟩ := (zvezda h1 h2 h3).1 h
  refine ⟨?_, ?_, ?_⟩ <;> rw [a, b, c] <;> field_simp <;> ring
/-- Iz zvezde v trikot.
trditev: UNI-UMFE-ET1/metode-analize-vezij#zvezda-trikot
besedilo: »$$R_{AB} = R_A + R_B + \frac{R_A R_B}{R_C}$$« -/
theorem zvezda_trikot {Rab Rbc Rca Ra Rb Rc : ℝ} (h1 : 0 < Rab) (h2 : 0 < Rbc) (h3 : 0 < Rca) (h : Enakovredni Rab Rbc Rca Ra Rb Rc) :
    Rab = Ra + Rb + Ra * Rb / Rc := (trikot h1 h2 h3 h).1
example := zvezda_trikot (by norm_num) (by norm_num) (by norm_num) en_je

/-- pomozno -/
theorem enaki {R Y : ℝ} (hR : 0 < R) : Enakovredni R R R Y Y Y ↔ Y = R / 3 := by
  rw [zvezda hR hR hR, show R * R / (R + R + R) = R / 3 by field_simp; ring]; tauto
/-- Trije enaki uporniki.
trditev: UNI-UMFE-ET1/metode-analize-vezij#enaki-uporniki
besedilo: »Pri treh enakih upornikih velja $R_Y = \frac{R_\Delta}{3}$« -/
theorem enaki_uporniki {R Y : ℝ} (hR : 0 < R) (h : Enakovredni R R R Y Y Y) : Y = R / 3 := (enaki hR).1 h
example := enaki_uporniki (R := 30) (Y := 10) (by norm_num) ((enaki (by norm_num)).2 (by norm_num))

/-- Zvezda s temi upori se navzven obnaša kot trikot: pri vsakih potencialih točk tečejo vanju isti tokovi (torej tudi, ko je zraven poljubno drugo vezje).
trditev: UNI-UMFE-ET1/metode-analize-vezij#zvezda-obrazci
besedilo: »$R_A = \dfrac{R_{AB} R_{CA}}{\Sigma}$, $R_B = \dfrac{R_{AB} R_{BC}}{\Sigma}$, $R_C = \dfrac{R_{BC} R_{CA}}{\Sigma}$, $\Sigma = R_{AB} + R_{BC} + R_{CA}$« -/
theorem zvezda_obrazci {Rab Rbc Rca Ra Rb Rc S : ℝ} (h1 : 0 < Rab) (h2 : 0 < Rbc) (h3 : 0 < Rca) (hS : S = Rab + Rbc + Rca) (ha : Ra = Rab * Rca / S) (hb : Rb = Rab * Rbc / S)
    (hc : Rc = Rbc * Rca / S) (VA VB VC IA IB IC : ℝ) : Trikot Rab Rbc Rca VA VB VC IA IB IC ↔ Zvezda Ra Rb Rc VA VB VC IA IB IC := by
  subst hS ha hb hc
  constructor
  · rintro ⟨rfl, rfl, rfl⟩
    refine ⟨VA - Rab * Rca / (Rab + Rbc + Rca) * ((VA - VB) / Rab + (VA - VC) / Rca), by ring, ?_, ?_, ?_⟩ <;> field_simp <;> ring
  · rintro ⟨VS, a, b, c, d⟩
    have a' : IA = (VA - VS) * (Rab + Rbc + Rca) / (Rab * Rca) := by rw [a]; field_simp
    have b' : IB = (VB - VS) * (Rab + Rbc + Rca) / (Rab * Rbc) := by rw [b]; field_simp
    have c' : IC = (VC - VS) * (Rab + Rbc + Rca) / (Rbc * Rca) := by rw [c]; field_simp
    have s : VS = (VA * Rbc + VB * Rca + VC * Rab) / (Rab + Rbc + Rca) := by
      rw [a', b', c'] at d
      have : (Rab + Rbc + Rca) * ((VA - VS) * Rbc + (VB - VS) * Rca + (VC - VS) * Rab) = 0 := by field_simp at d; linarith
      rcases mul_eq_zero.1 this with h | h
      · linarith
      · rw [eq_div_iff (by positivity)]; linarith
    refine ⟨?_, ?_, ?_⟩
    · rw [a', s]; field_simp; ring
    · rw [b', s]; field_simp; ring
    · rw [c', s]; field_simp; ring
example := zvezda_obrazci (Rab := 20) (Rbc := 30) (Rca := 50) (Ra := 10) (Rb := 6) (Rc := 15) (S := 100) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Korak 1: vsota.
trditev: UNI-UMFE-ET1/metode-analize-vezij#mosticek-1
besedilo: »Vsota: $20 + 30 + 50 = 100$.« -/
theorem mosticek_1 : (20 + 30 + 50 : ℝ) = 100 := by norm_num

/-- Korak 2: upori zvezde.
trditev: UNI-UMFE-ET1/metode-analize-vezij#mosticek-2
besedilo: »$R_A = 20 \cdot 50/100 = 10\,\Omega$, $R_B = 20 \cdot 30/100 = 6\,\Omega$, $R_C = 30 \cdot 50/100 = 15\,\Omega$.« -/
theorem mosticek_2 {Ra Rb Rc : ℝ} (h : Enakovredni 20 30 50 Ra Rb Rc) : (Ra = 20 * 50 / 100 ∧ Ra = 10) ∧ (Rb = 20 * 30 / 100 ∧ Rb = 6) ∧ Rc = 30 * 50 / 100 ∧ Rc = 15 := by
  obtain ⟨a, b, c⟩ := (zvezda (by norm_num) (by norm_num) (by norm_num)).1 h
  rw [a, b, c]; norm_num
example := mosticek_2 en_je

/-- Upornost celega mostička (tok I v A, iz B in C prek 14 Ω in 5 Ω v D) je 20 Ω, enako kot po zamenjavi z zvezdo.
trditev: UNI-UMFE-ET1/metode-analize-vezij#mosticek-3
besedilo: »Poti od $S$ do $D$: $6 + 14 = 20\,\Omega$ in $15 + 5 = 20\,\Omega$. Vzporedno: $10\,\Omega$. Zaporedno z $R_A$: $R_{AD} = 10 + 10 = 20\,\Omega$.« -/
theorem mosticek_3 {VA VB VC VD I : ℝ} (h : Trikot 20 30 50 VA VB VC I (-((VB - VD) / 14)) (-((VC - VD) / 5))) :
    (6 + 14 = (20 : ℝ) ∧ 15 + 5 = (20 : ℝ)) ∧ (20 * 20 / (20 + 20) : ℝ) = 10 ∧ (10 + 10 : ℝ) = 20 ∧ VA - VD = 20 * I := by
  obtain ⟨a, b, c⟩ := h
  exact ⟨by norm_num, by norm_num, by norm_num, by linarith⟩
example := mosticek_3 (VA := 20) (VB := 7) (VC := 2.5) (VD := 0) (I := 1) (by constructor <;> norm_num)

/-! ## Pogoste napake in povzetek -/
/-- Če puščico I₂ obrnemo (J teče od A v desni vir), isto vezje da J = −I₂; v primeru J = 1,5 A.
trditev: UNI-UMFE-ET1/metode-analize-vezij#negativen-tok
besedilo: »Minus pove le, da tok teče v nasprotni smeri od puščice.« -/
theorem negativen {U₁ U₂ R₁ R₂ R₃ V I₁ J I₃ : ℝ} : (R₁ * I₁ = U₁ - V ∧ R₂ * J = V - U₂ ∧ R₃ * I₃ = V ∧ I₁ = J + I₃ ↔ Dva U₁ U₂ R₁ R₂ R₃ V I₁ (-J) I₃) ∧
    (Zem V I₁ (-J) I₃ → J = 1.5 ∧ 0 < J) := by
  refine ⟨⟨fun ⟨a, b, c, d⟩ => ⟨a, by linarith, c, by linarith⟩, fun ⟨a, b, c, d⟩ => ⟨a, by linarith, c, by linarith⟩⟩, fun h => ?_⟩
  have : J = 1.5 := by linarith [(zem h).2.2.1]
  rw [this]; norm_num
example := (negativen (U₁ := 0) (U₂ := 0) (R₁ := 0) (R₂ := 0) (R₃ := 0) (V := 6) (I₁ := 3) (J := 1.5) (I₃ := 1.5)).2 (by constructor <;> norm_num)

/-- Zapis R₃·I_a je pravilen le, če je R₃·I_b = 0; v primeru bi dal 18 V namesto 12 V.
trditev: UNI-UMFE-ET1/metode-analize-vezij#skupna-veja
besedilo: »V KZN za levo okence zapiše $R_3 I_a$ namesto $R_3 (I_a - I_b)$. V skupni veji tečeta oba zančna tokova. Popravek: pri vsakem uporu se vprašaj, katera okenca ga delijo.« -/
theorem skupna_veja {U₁ U₂ R₁ R₂ R₃ Ia Ib : ℝ} (h : Okenci U₁ U₂ R₁ R₂ R₃ Ia Ib) : (U₁ = R₁ * Ia + R₃ * Ia ↔ R₃ * Ib = 0) ∧ (2 * 3 + 4 * 3 : ℝ) = 18 ∧ (18 : ℝ) ≠ 12 := by
  have := h.levo
  refine ⟨⟨fun k => by linarith, fun k => by linarith⟩, by norm_num, by norm_num⟩
example := skupna_veja ok_je

/-- Če vir (levo od R₁) prekinemo, skozi R₁ ne teče tok in dobimo R₂ + R₃, kar ni upornost pri kratkem stiku vira; pri telegrafu 860 Ω namesto 500 Ω.
trditev: UNI-UMFE-ET1/metode-analize-vezij#prekinjen-vir
besedilo: »Upornost med sponkama izračuna tako, da vir pusti v vezju ali ga prekine namesto kratko sklene. Napetostni vir ima idealno nič notranje upornosti, zato ga nadomesti kratek stik.« -/
theorem prekinjen {R₁ R₂ R₃ R V W : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) (hR : UporL R₁ R₂ R₃ R) (kzt : 0 = V / R₂ + 1) (sponke : W = V - R₃ * 1) :
    W = -((R₂ + R₃) * 1) ∧ R₂ + R₃ ≠ R ∧ (600 + 260 : ℝ) = 860 ∧ (860 : ℝ) ≠ 500 := by
  have hV : V = -R₂ := by field_simp at kzt; linarith
  rw [(uporL h1 h2).1 hR]
  refine ⟨by rw [sponke, hV]; ring, fun e => ?_, by norm_num, by norm_num⟩
  have : R₂ * (R₁ + R₂) = R₁ * R₂ := by
    have : R₂ = R₁ * R₂ / (R₁ + R₂) := by linarith
    rwa [eq_div_iff (by positivity)] at this
  nlinarith [mul_pos h2 h2]
example := prekinjen (R₁ := 400) (R₂ := 600) (R₃ := 260) (V := -600) (W := -860) (by norm_num) (by norm_num) ((uporL (by norm_num) (by norm_num)).2 rfl) (by norm_num) (by norm_num)

/-- R_BC·R_CA/Σ je R_C; enak R_A je le, če je R_AB = R_BC. V primeru je 15 namesto 10.
trditev: UNI-UMFE-ET1/metode-analize-vezij#napacen-par
besedilo: »Za $R_A$ vzame upornika, ki se ne stikata v $A$ (npr. $R_{BC} R_{CA}$). Popravek: v števcu sta tista dva, ki »objemata« oglišče $A$.« -/
theorem napacen_par {Rab Rbc Rca Ra Rb Rc : ℝ} (h1 : 0 < Rab) (h2 : 0 < Rbc) (h3 : 0 < Rca) (h : Enakovredni Rab Rbc Rca Ra Rb Rc) :
    Rbc * Rca / (Rab + Rbc + Rca) = Rc ∧ (Rc = Ra ↔ Rbc = Rab) ∧ (30 * 50 / 100 : ℝ) = 15 ∧ (15 : ℝ) ≠ 10 := by
  obtain ⟨a, -, c⟩ := (zvezda h1 h2 h3).1 h
  refine ⟨c.symm, ?_, by norm_num, by norm_num⟩
  rw [a, c, div_left_inj₀ (by positivity), mul_left_inj' h3.ne']
example := napacen_par (by norm_num) (by norm_num) (by norm_num) en_je

/-- Upornost mostiča med B in C pri kratko sklenjenem viru. -/
def UporM (R₁ R₂ R₃ R₄ R : ℝ) : Prop := ∀ I VB VC, Most 0 R₁ R₂ R₃ R₄ I VB VC → VB - VC = -(R * I)
/-- pomozno -/
theorem mo_je {U R₁ R₂ R₃ R₄ : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (I : ℝ) : Most U R₁ R₂ R₃ R₄ I
    (U * (R₂ / (R₁ + R₂)) - R₁ * R₂ / (R₁ + R₂) * I) (U * (R₄ / (R₃ + R₄)) + R₃ * R₄ / (R₃ + R₄) * I) := (most h1 h2 h3 h4).2 ⟨rfl, rfl⟩
/-- pomozno -/
theorem uporM {R₁ R₂ R₃ R₄ R : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) : UporM R₁ R₂ R₃ R₄ R ↔ R = R₁ * R₂ / (R₁ + R₂) + R₃ * R₄ / (R₃ + R₄) := by
  constructor
  · intro h
    have := h 1 _ _ (mo_je h1 h2 h3 h4 1); linarith
  · intro h I VB VC k
    obtain ⟨a, b⟩ := (most h1 h2 h3 h4).1 k
    rw [b, a, h]; ring

/-- Povzetek, dokazan za poljuben mostič: U_Th pri odprtih sponkah B in C, R_Th pri kratko sklenjenem viru, breme R_p med B in C.
trditev: UNI-UMFE-ET1/metode-analize-vezij#povzetek-thevenin
besedilo: »Thevenin: del vezja z dvema sponkama $\to$ $U_\mathrm{Th}$ (odprte sponke) in $R_\mathrm{Th}$ (napetostni viri kratko sklenjeni); $I_\mathrm{p} = \frac{U_\mathrm{Th}}{R_\mathrm{Th} + R_\mathrm{p}}$.« -/
theorem povzetek_thevenin {U R₁ R₂ R₃ R₄ Rp Rth B₀ C₀ I VB VC : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) (hp : 0 ≤ Rp) (h0 : Most U R₁ R₂ R₃ R₄ 0 B₀ C₀)
    (hR : UporM R₁ R₂ R₃ R₄ Rth) (h : Most U R₁ R₂ R₃ R₄ I VB VC) (ohm : VB - VC = Rp * I) : I = (B₀ - C₀) / (Rth + Rp) := by
  have a := (most h1 h2 h3 h4).1 h0
  have r := (uporM h1 h2 h3 h4).1 hR
  have b := (most h1 h2 h3 h4).1 h
  have hr : 0 < Rth := by rw [r]; positivity
  exact ((breme hr hp).1 ⟨by rw [b.1, b.2, a.1, a.2, r]; ring, ohm⟩).1

/-- pomozno -/
theorem most_1 {I VB VC : ℝ} : Most 10 100 150 200 50 I VB VC ↔ VB = 6 - 60 * I ∧ VC = 2 + 40 * I := by
  rw [most (by norm_num) (by norm_num) (by norm_num) (by norm_num)]
  constructor <;> rintro ⟨a, b⟩ <;> norm_num at a b ⊢ <;> constructor <;> linarith
/-- pomozno -/
theorem m0 : Most 10 100 150 200 50 0 6 2 := most_1.2 (by norm_num)
/-- pomozno -/
theorem m5 : Most 10 100 150 200 50 0.02 4.8 2.8 := most_1.2 (by norm_num)
/-- pomozno -/
theorem mR {R : ℝ} : UporM 100 150 200 50 R ↔ R = 100 := by rw [uporM (by norm_num) (by norm_num) (by norm_num) (by norm_num)]; norm_num
example := povzetek_thevenin (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) m0 (mR.2 rfl) m5 (Rp := 100) (by norm_num)

/-- Trikot v zvezdo z oznako Σ in enaki uporniki.
trditev: UNI-UMFE-ET1/metode-analize-vezij#povzetek-zvezda
besedilo: »Trikot $\to$ zvezda: $R_A = \frac{R_{AB} R_{CA}}{\Sigma}$; pri enakih upornikih $R_Y = R_\Delta / 3$.« -/
theorem povzetek_zvezda {Rab Rbc Rca Ra Rb Rc S : ℝ} (h1 : 0 < Rab) (h2 : 0 < Rbc) (h3 : 0 < Rca) (hS : S = Rab + Rbc + Rca) (h : Enakovredni Rab Rbc Rca Ra Rb Rc) :
    Ra = Rab * Rca / S ∧ ∀ R Y, 0 < R → (Enakovredni R R R Y Y Y ↔ Y = R / 3) := ⟨by rw [hS]; exact ((zvezda h1 h2 h3).1 h).1, fun _ _ => enaki⟩
example := povzetek_zvezda (by norm_num) (by norm_num) (by norm_num) rfl en_je
example := (povzetek_zvezda (by norm_num) (by norm_num) (by norm_num) rfl en_je).2 3 1 (by norm_num)

/-- Zveza za linijo: upornost sponk pri kratko sklenjeni bateriji je napetost odprtih sponk deljena s tokom kratkega stika.
trditev: UNI-UMFE-ET1/metode-analize-vezij#izpit-kratek-stik
besedilo: »določitev $U_\mathrm{Th}$ in $R_\mathrm{Th}$ ter zvezo $R_\mathrm{Th} = \frac{U_\mathrm{Th}}{I_k}$;« -/
theorem izpit_ks {U R₁ R₂ R₃ R V₀ Uth V Ik : ℝ} (hU : U ≠ 0) (h1 : 0 < R₁) (h2 : 0 < R₂) (h3 : 0 < R₃) (h0 : Linija U R₁ R₂ R₃ 0 V₀ Uth) (hk : Linija U R₁ R₂ R₃ Ik V 0)
    (hR : UporL R₁ R₂ R₃ R) : R = Uth / Ik := by
  have a := (linija h1 h2).1 h0
  have b := (linija h1 h2).1 hk
  have r := (uporL h1 h2).1 hR
  have hr : 0 < R := by rw [r]; positivity
  have u : Uth = R * Ik := by rw [a.2, a.1, r]; linarith [b.1, b.2]
  have hI : Ik ≠ 0 := by
    rintro rfl
    have : U * (R₂ / (R₁ + R₂)) = 0 := by linarith [b.1, b.2]
    exact (mul_ne_zero hU (by positivity)) this
  rw [u]; field_simp
example := izpit_ks (by norm_num) (by norm_num) (by norm_num) (by norm_num) (tel.2 ⟨rfl, rfl⟩) ((tel (I := 0.072) (V := 18.72) (W := 0)).2 (by norm_num)) ((uporL (by norm_num) (by norm_num)).2 rfl)

/-- Obe pretvorbi pri istem pogoju: enakovrednost velja natanko pri formulah za zvezdo in natanko pri formulah za trikot; enaki uporniki R/3.
trditev: UNI-UMFE-ET1/metode-analize-vezij#izpit-pretvorba
besedilo: »formule za pretvorbo trikot $\to$ zvezda in zvezda $\to$ trikot s pogojem enakovrednosti ter poseben primer $R_Y = \frac{R_\Delta}{3}$.« -/
theorem izpit_pretvorba {Rab Rbc Rca Ra Rb Rc : ℝ} (h1 : 0 < Rab) (h2 : 0 < Rbc) (h3 : 0 < Rca) (ha : 0 < Ra) (hb : 0 < Rb) (hc : 0 < Rc) :
    (Enakovredni Rab Rbc Rca Ra Rb Rc ↔ Ra = Rab * Rca / (Rab + Rbc + Rca) ∧ Rb = Rab * Rbc / (Rab + Rbc + Rca) ∧ Rc = Rbc * Rca / (Rab + Rbc + Rca)) ∧
    (Enakovredni Rab Rbc Rca Ra Rb Rc ↔ Rab = Ra + Rb + Ra * Rb / Rc ∧ Rbc = Rb + Rc + Rb * Rc / Ra ∧ Rca = Rc + Ra + Rc * Ra / Rb) ∧ (Enakovredni Rab Rab Rab Ra Ra Ra ↔ Ra = Rab / 3) := by
  refine ⟨zvezda h1 h2 h3, ⟨trikot h1 h2 h3, ?_⟩, enaki h1⟩
  rintro ⟨a, b, c⟩
  rw [zvezda h1 h2 h3, a, b, c]
  refine ⟨?_, ?_, ?_⟩ <;> field_simp <;> ring
example := izpit_pretvorba (Rab := 20) (Rbc := 30) (Rca := 50) (Ra := 10) (Rb := 6) (Rc := 15) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Naloga 1: mostič z merilnikom -/
/-- Korak 1: potenciala pri odklopljenem merilniku.
trditev: UNI-UMFE-ET1/metode-analize-vezij#most-1
besedilo: »V_B = 10 \cdot \frac{150}{100 + 150} = 6\,\mathrm{V}$, $V_C = 10 \cdot \frac{50}{200 + 50} = 2\,\mathrm{V}$.« -/
theorem n1_1 {VB VC : ℝ} (h : Most 10 100 150 200 50 0 VB VC) : (VB = 10 * (150 / (100 + 150)) ∧ VB = 6) ∧ VC = 10 * (50 / (200 + 50)) ∧ VC = 2 := by
  obtain ⟨a, b⟩ := most_1.1 h; rw [a, b]; norm_num
example := n1_1 m0

/-- Korak 2: napetost odprtih sponk.
trditev: UNI-UMFE-ET1/metode-analize-vezij#most-2
besedilo: »Napetost odprtih sponk: $U_\mathrm{Th} = V_B - V_C = 6 - 2 = 4\,\mathrm{V}$ (sponka $B$ je na višjem potencialu).« -/
theorem n1_2 {VB VC : ℝ} (h : Most 10 100 150 200 50 0 VB VC) : VB - VC = 6 - 2 ∧ VB - VC = 4 ∧ VC < VB := by
  obtain ⟨a, b⟩ := most_1.1 h; rw [a, b]; norm_num
example := n1_2 m0

/-- Korak 3: pri kratko sklenjenem viru (P in Q ista točka) je med B in Q upornost 60 Ω, med C in Q 40 Ω.
trditev: UNI-UMFE-ET1/metode-analize-vezij#most-3
besedilo: »Med $B$ in to točko sta vzporedno $R_1$ in $R_2$: $\frac{100 \cdot 150}{250} = 60\,\Omega$. Med $C$ in to točko sta vzporedno $R_3$ in $R_4$: $\frac{200 \cdot 50}{250} = 40\,\Omega$.« -/
theorem n1_3 {I VB VC : ℝ} (h : Most 0 100 150 200 50 I VB VC) : VB = -(100 * 150 / 250 * I) ∧ (100 * 150 / 250 : ℝ) = 60 ∧ VC = 200 * 50 / 250 * I ∧ (200 * 50 / 250 : ℝ) = 40 := by
  obtain ⟨a, b⟩ := (most (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 h
  norm_num at a b ⊢; exact ⟨by linarith, by linarith⟩
example := n1_3 (I := 1) (VB := -60) (VC := 40) (by constructor <;> norm_num)

/-- Korak 4.
trditev: UNI-UMFE-ET1/metode-analize-vezij#most-4
besedilo: »Para sta med $B$ in $C$ zaporedna: $R_\mathrm{Th} = 60 + 40 = 100\,\Omega$.« -/
theorem n1_4 {R : ℝ} (h : UporM 100 150 200 50 R) : R = 60 + 40 ∧ R = 100 := by rw [mR.1 h]; norm_num
example := n1_4 (mR.2 rfl)

/-- Korak 5: tok skozi merilnik iz Theveninovega vira, zaključenega s 100 Ω.
trditev: UNI-UMFE-ET1/metode-analize-vezij#most-5
besedilo: »Tok skozi merilnik: $I_5 = \frac{U_\mathrm{Th}}{R_\mathrm{Th} + R_5} = \frac{4}{100 + 100} = 0{,}02\,\mathrm{A}$, od $B$ proti $C$.« -/
theorem n1_5 {B₀ C₀ Rth I VB VC : ℝ} (h0 : Most 10 100 150 200 50 0 B₀ C₀) (hR : UporM 100 150 200 50 Rth) (h : Most 10 100 150 200 50 I VB VC) (ohm : VB - VC = 100 * I) :
    I = (B₀ - C₀) / (Rth + 100) ∧ I = 4 / (100 + 100) ∧ I = 0.02 ∧ 0 < I := by
  have e := povzetek_thevenin (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h0 hR h ohm
  have : I = 0.02 := by rw [e, (n1_2 h0).2.1, mR.1 hR]; norm_num
  exact ⟨e, by rw [this]; norm_num, this, by rw [this]; norm_num⟩
example := n1_5 m0 (mR.2 rfl) m5 (by norm_num)

/-- pomozno -/
theorem m_kzt {I VB VC : ℝ} (h : Most 10 100 150 200 50 I VB VC) (ohm : VB - VC = 100 * I) :
    (10 - VB) / 100 = VB / 150 + (VB - VC) / 100 ∧ (10 - VC) / 200 + (VB - VC) / 100 = VC / 50 := by
  have : I = (VB - VC) / 100 := by linarith
  subst this; exact ⟨h.kztB, h.kztC⟩
/-- Korak 6: KZT v B.
trditev: UNI-UMFE-ET1/metode-analize-vezij#most-6
besedilo: »KZT v $B$: $\frac{10 - V_B}{100} = \frac{V_B}{150} + \frac{V_B - V_C}{100}$. Pomnožimo s $300$: $8 V_B - 3 V_C = 30$.« -/
theorem n1_6 {I VB VC : ℝ} (h : Most 10 100 150 200 50 I VB VC) (ohm : VB - VC = 100 * I) : (10 - VB) / 100 = VB / 150 + (VB - VC) / 100 ∧ 8 * VB - 3 * VC = 30 := by
  have := (m_kzt h ohm).1; exact ⟨this, by linarith⟩
example := n1_6 m5 (by norm_num)

/-- Korak 7: KZT v C.
trditev: UNI-UMFE-ET1/metode-analize-vezij#most-7
besedilo: »KZT v $C$: $\frac{10 - V_C}{200} + \frac{V_B - V_C}{100} = \frac{V_C}{50}$. Pomnožimo z $200$: $-2 V_B + 7 V_C = 10$.« -/
theorem n1_7 {I VB VC : ℝ} (h : Most 10 100 150 200 50 I VB VC) (ohm : VB - VC = 100 * I) : (10 - VC) / 200 + (VB - VC) / 100 = VC / 50 ∧ -2 * VB + 7 * VC = 10 := by
  have := (m_kzt h ohm).2; exact ⟨this, by linarith⟩
example := n1_7 m5 (by norm_num)

/-- Korak 8: rešitev sistema.
trditev: UNI-UMFE-ET1/metode-analize-vezij#most-8
besedilo: »Drugo enačbo pomnožimo s $4$ in prištejemo prvi: $25 V_C = 70$, torej $V_C = 2{,}8\,\mathrm{V}$. Iz prve: $V_B = \frac{30 + 3 \cdot 2{,}8}{8} = 4{,}8\,\mathrm{V}$.« -/
theorem n1_8 {VB VC : ℝ} (h1 : 8 * VB - 3 * VC = 30) (h2 : -2 * VB + 7 * VC = 10) : 4 * (-2 * VB + 7 * VC) + (8 * VB - 3 * VC) = 25 * VC ∧ 25 * VC = 70 ∧ VC = 2.8 ∧ VB = (30 + 3 * 2.8) / 8 ∧ VB = 4.8 :=
  ⟨by ring, by linarith, by linarith, by linarith, by linarith⟩
example := n1_8 (VB := 4.8) (VC := 2.8) (by norm_num) (by norm_num)

/-- pomozno -/
theorem n1_v {I VB VC : ℝ} (h : Most 10 100 150 200 50 I VB VC) (ohm : VB - VC = 100 * I) : VB = 4.8 ∧ VC = 2.8 := by
  have := n1_8 (n1_6 h ohm).2 (n1_7 h ohm).2; exact ⟨this.2.2.2.2, this.2.2.1⟩
/-- Korak 9: ujemanje obeh metod.
trditev: UNI-UMFE-ET1/metode-analize-vezij#most-9
besedilo: »$I_5 = \frac{4{,}8 - 2{,}8}{100} = 0{,}02\,\mathrm{A}$. Ujema se s točko 5.« -/
theorem n1_9 {I VB VC : ℝ} (h : Most 10 100 150 200 50 I VB VC) (ohm : VB - VC = 100 * I) : I = (4.8 - 2.8) / 100 ∧ I = 0.02 := by
  obtain ⟨b, c⟩ := n1_v h ohm; rw [b, c] at ohm; constructor <;> linarith
example := n1_9 m5 (by norm_num)

/-- Korak 10: tok vira je vsota tokov od P proti B in C.
trditev: UNI-UMFE-ET1/metode-analize-vezij#most-10
besedilo: »Tok vira je vsota tokov skozi $R_1$ in $R_3$: $\frac{10 - 4{,}8}{100} + \frac{10 - 2{,}8}{200} = 0{,}052 + 0{,}036 = 0{,}088\,\mathrm{A}$.« -/
theorem n1_10 {I VB VC Iv : ℝ} (h : Most 10 100 150 200 50 I VB VC) (ohm : VB - VC = 100 * I) (kztP : Iv = (10 - VB) / 100 + (10 - VC) / 200) :
    Iv = (10 - 4.8) / 100 + (10 - 2.8) / 200 ∧ Iv = 0.052 + 0.036 ∧ Iv = 0.088 := by obtain ⟨b, c⟩ := n1_v h ohm; rw [kztP, b, c]; norm_num
example := n1_10 m5 (by norm_num) rfl

/-- Odgovor v mA.
trditev: UNI-UMFE-ET1/metode-analize-vezij#most-11
besedilo: »Odgovor: skozi merilnik teče $20\,\mathrm{mA}$ od $B$ proti $C$, vir daje $88\,\mathrm{mA}$.« -/
theorem n1_11 {I VB VC Iv : ℝ} (h : Most 10 100 150 200 50 I VB VC) (ohm : VB - VC = 100 * I) (kztP : Iv = (10 - VB) / 100 + (10 - VC) / 200) : I = 20e-3 ∧ Iv = 88e-3 := by
  rw [(n1_9 h ohm).2, (n1_10 h ohm kztP).2.2]; norm_num
example := n1_11 m5 (by norm_num) rfl

/-! ## Naloga 2: izpeljava zvezde -/
/-- Korak 2: upornost med A in B v obeh vezjih.
trditev: UNI-UMFE-ET1/metode-analize-vezij#izpeljava-2
besedilo: »Med $A$ in $B$ ($C$ odprta) je v trikotu $R_{AB}$ vzporedno z zaporedno vezavo $R_{BC} + R_{CA}$, v zvezdi pa sta zaporedno $R_A$ in $R_B$. Z oznako $\Sigma = R_{AB} + R_{BC} + R_{CA}$: $R_A + R_B = \frac{R_{AB}(R_{BC} + R_{CA})}{\Sigma}$.« -/
theorem n2_2 {Rab Rbc Rca Ra Rb Rc : ℝ} (h1 : 0 < Rab) (h2 : 0 < Rbc) (h3 : 0 < Rca) (h : Enakovredni Rab Rbc Rca Ra Rb Rc) : (∀ R, UporT Rab Rbc Rca R ↔ R = Rab * (Rbc + Rca) / (Rab + (Rbc + Rca))) ∧
    (∀ R, UporZ Ra Rb Rc R ↔ R = Ra + Rb) ∧ Ra + Rb = Rab * (Rbc + Rca) / (Rab + Rbc + Rca) :=
  ⟨fun R => by rw [uporT h1 h2 h3, add_assoc], fun _ => uporZ, ((enak h1 h2 h3).1 h).1⟩
example := n2_2 (by norm_num) (by norm_num) (by norm_num) en_je

/-- Korak 3: druga para.
trditev: UNI-UMFE-ET1/metode-analize-vezij#izpeljava-3
besedilo: »Enako za druga para: $R_B + R_C = \frac{R_{BC}(R_{CA} + R_{AB})}{\Sigma}$ in $R_C + R_A = \frac{R_{CA}(R_{AB} + R_{BC})}{\Sigma}$.« -/
theorem n2_3 {Rab Rbc Rca Ra Rb Rc : ℝ} (h1 : 0 < Rab) (h2 : 0 < Rbc) (h3 : 0 < Rca) (h : Enakovredni Rab Rbc Rca Ra Rb Rc) :
    Rb + Rc = Rbc * (Rca + Rab) / (Rab + Rbc + Rca) ∧ Rc + Ra = Rca * (Rab + Rbc) / (Rab + Rbc + Rca) := ((enak h1 h2 h3).1 h).2
example := n2_3 (by norm_num) (by norm_num) (by norm_num) en_je

/-- Korak 5: števec na desni (pred tem levo stran seštejemo in odštejemo v 2·R_A).
trditev: UNI-UMFE-ET1/metode-analize-vezij#izpeljava-5
besedilo: »Na desni je števec $R_{AB} R_{BC} + R_{AB} R_{CA} + R_{CA} R_{AB} + R_{CA} R_{BC} - R_{BC} R_{CA} - R_{BC} R_{AB} = 2 R_{AB} R_{CA}$.« -/
theorem n2_5 (Rab Rbc Rca Ra Rb Rc : ℝ) : Rab * (Rbc + Rca) + Rca * (Rab + Rbc) - Rbc * (Rca + Rab) = Rab * Rbc + Rab * Rca + Rca * Rab + Rca * Rbc - Rbc * Rca - Rbc * Rab ∧
    Rab * Rbc + Rab * Rca + Rca * Rab + Rca * Rbc - Rbc * Rca - Rbc * Rab = 2 * (Rab * Rca) ∧ (Ra + Rb) + (Rc + Ra) - (Rb + Rc) = 2 * Ra := ⟨by ring, by ring, by ring⟩

/-- Korak 6: vsi trije upori.
trditev: UNI-UMFE-ET1/metode-analize-vezij#izpeljava-6
besedilo: »Torej $R_A = \frac{R_{AB} R_{CA}}{\Sigma}$. S ciklično zamenjavo oznak dobimo $R_B = \frac{R_{AB} R_{BC}}{\Sigma}$ in $R_C = \frac{R_{BC} R_{CA}}{\Sigma}$.« -/
theorem n2_6 {Rab Rbc Rca Ra Rb Rc : ℝ} (h1 : 0 < Rab) (h2 : 0 < Rbc) (h3 : 0 < Rca) (h : Enakovredni Rab Rbc Rca Ra Rb Rc) :
    Ra = Rab * Rca / (Rab + Rbc + Rca) ∧ Rb = Rab * Rbc / (Rab + Rbc + Rca) ∧ Rc = Rbc * Rca / (Rab + Rbc + Rca) := (zvezda h1 h2 h3).1 h
example := n2_6 (by norm_num) (by norm_num) (by norm_num) en_je

/-- Korak 7: enaki uporniki.
trditev: UNI-UMFE-ET1/metode-analize-vezij#izpeljava-7
besedilo: »Preverjanje s posebnim primerom: pri treh enakih upornikih $R_\Delta$ je $R_Y = \frac{R_\Delta^2}{3 R_\Delta} = \frac{R_\Delta}{3}$.« -/
theorem n2_7 {R Y : ℝ} (hR : 0 < R) (h : Enakovredni R R R Y Y Y) : Y = R ^ 2 / (3 * R) ∧ R ^ 2 / (3 * R) = R / 3 := by
  have : R ^ 2 / (3 * R) = R / 3 := by field_simp
  exact ⟨by rw [this]; exact (enaki hR).1 h, this⟩
example := n2_7 (R := 30) (Y := 10) (by norm_num) ((enaki (by norm_num)).2 (by norm_num))

/-! ## Naloga 3: dve meritvi -/
/-- Zaprta škatla pri obeh bremenih. -/
abbrev Skatla (Uth Rth I₁ I₂ : ℝ) : Prop := Breme Uth Rth 10 I₁ 4 ∧ Breme Uth Rth 40 I₂ 8
/-- pomozno -/
theorem sk_je : Skatla 12 20 0.4 0.2 := ⟨⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩⟩

/-- Korak 1.
trditev: UNI-UMFE-ET1/metode-analize-vezij#skatla-1
besedilo: »Toka bremen: $\frac{4}{10} = 0{,}4\,\mathrm{A}$ in $\frac{8}{40} = 0{,}2\,\mathrm{A}$.« -/
theorem n3_1 {Uth Rth I₁ I₂ : ℝ} (h : Skatla Uth Rth I₁ I₂) : (I₁ = 4 / 10 ∧ I₁ = 0.4) ∧ I₂ = 8 / 40 ∧ I₂ = 0.2 := by
  have a := h.1.ohm; have b := h.2.ohm; refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith
example := n3_1 sk_je

/-- Korak 2.
trditev: UNI-UMFE-ET1/metode-analize-vezij#skatla-2
besedilo: »Za nadomestni vir velja $U_\mathrm{Th} = U_\mathrm{p} + R_\mathrm{Th} I_\mathrm{p}$, kjer je $U_\mathrm{p}$ napetost na bremenu. Dve meritvi: $U_\mathrm{Th} = 4 + 0{,}4 R_\mathrm{Th}$ in $U_\mathrm{Th} = 8 + 0{,}2 R_\mathrm{Th}$.« -/
theorem n3_2 {Uth Rth I₁ I₂ : ℝ} (h : Skatla Uth Rth I₁ I₂) : Uth = 4 + Rth * I₁ ∧ Uth = 4 + 0.4 * Rth ∧ Uth = 8 + 0.2 * Rth := by
  obtain ⟨⟨-, a⟩, -, b⟩ := n3_1 h
  have p := h.1.vir; have q := h.2.vir; rw [a] at p; rw [b] at q
  exact ⟨by rw [a]; linarith, by linarith, by linarith⟩
example := n3_2 sk_je

/-- Korak 3.
trditev: UNI-UMFE-ET1/metode-analize-vezij#skatla-3
besedilo: »Enačbi izenačimo: $0{,}2 R_\mathrm{Th} = 4$, torej $R_\mathrm{Th} = 20\,\Omega$.« -/
theorem n3_3 {Uth Rth : ℝ} (h1 : Uth = 4 + 0.4 * Rth) (h2 : Uth = 8 + 0.2 * Rth) : 0.2 * Rth = 4 ∧ Rth = 20 := ⟨by linarith, by linarith⟩
example := n3_3 (Uth := 12) (Rth := 20) (by norm_num) (by norm_num)

/-- pomozno -/
theorem n3 {Uth Rth I₁ I₂ : ℝ} (h : Skatla Uth Rth I₁ I₂) : Uth = 12 ∧ Rth = 20 := by
  obtain ⟨-, a, b⟩ := n3_2 h
  exact ⟨by linarith, by linarith⟩
/-- Korak 4.
trditev: UNI-UMFE-ET1/metode-analize-vezij#skatla-4
besedilo: »$U_\mathrm{Th} = 4 + 0{,}4 \cdot 20 = 12\,\mathrm{V}$.« -/
theorem n3_4 {Uth Rth I₁ I₂ : ℝ} (h : Skatla Uth Rth I₁ I₂) : Uth = 4 + 0.4 * 20 ∧ Uth = 12 := by rw [(n3 h).1]; norm_num
example := n3_4 sk_je

/-- Korak 5: kratek stik je breme 0.
trditev: UNI-UMFE-ET1/metode-analize-vezij#skatla-5
besedilo: »Tok kratkega stika: $I_k = \frac{U_\mathrm{Th}}{R_\mathrm{Th}} = \frac{12}{20} = 0{,}6\,\mathrm{A}$.« -/
theorem n3_5 {Uth Rth I₁ I₂ Ik U : ℝ} (h : Skatla Uth Rth I₁ I₂) (k : Breme Uth Rth 0 Ik U) : Ik = Uth / Rth ∧ Ik = 12 / 20 ∧ Ik = 0.6 := by
  obtain ⟨a, b⟩ := n3 h; subst a b
  rw [((breme (by norm_num) le_rfl).1 k).1]; norm_num

/-- pomozno -/
theorem ks_je : Breme 12 20 0 0.6 0 := ⟨by norm_num, by norm_num⟩
example := n3_5 sk_je ks_je

/-- Korak 6: preverjanje pri 40 Ω.
trditev: UNI-UMFE-ET1/metode-analize-vezij#skatla-6
besedilo: »Preverjanje: pri $40\,\Omega$ je $I_\mathrm{p} = \frac{12}{20 + 40} = 0{,}2\,\mathrm{A}$ in napetost $40 \cdot 0{,}2 = 8\,\mathrm{V}$. Drži.« -/
theorem n3_6 {I U : ℝ} (h : Breme 12 20 40 I U) : I = 12 / (20 + 40) ∧ I = 0.2 ∧ U = 40 * 0.2 ∧ U = 8 := by
  obtain ⟨a, b⟩ := (breme (by norm_num) (by norm_num)).1 h
  rw [b, a]; norm_num
example := n3_6 (I := 0.2) (U := 8) ⟨by norm_num, by norm_num⟩

/-- Korak 8: skozi dve točki z različnima tokovoma gre natanko ena premica; odprte sponke in kratek stik dasta U_Th = U₀ in R_Th = U₀/I_k.
trditev: UNI-UMFE-ET1/metode-analize-vezij#skatla-8
besedilo: »nadomestni vir ima le dva parametra, zveza med napetostjo in tokom na sponkah pa je premica $U_\mathrm{p} = U_\mathrm{Th} - R_\mathrm{Th} I_\mathrm{p}$. Premico določata dve točki, zato zadoščata dve različni bremeni; odprte sponke in kratek stik sta le posebna izbira teh dveh točk.« -/
theorem n3_8 {I₁ I₂ U₁ U₂ : ℝ} (h : I₁ ≠ I₂) : (∃! p : ℝ × ℝ, U₁ = p.1 - p.2 * I₁ ∧ U₂ = p.1 - p.2 * I₂) ∧
    ∀ U₀ Ik Uth Rth : ℝ, Ik ≠ 0 → (U₀ = Uth - Rth * 0 ∧ 0 = Uth - Rth * Ik ↔ Uth = U₀ ∧ Rth = U₀ / Ik) := by
  have hd : I₂ - I₁ ≠ 0 := sub_ne_zero.2 h.symm
  constructor
  · refine ⟨(U₁ + (U₁ - U₂) / (I₂ - I₁) * I₁, (U₁ - U₂) / (I₂ - I₁)), ⟨by simp, by field_simp; ring⟩, ?_⟩
    rintro ⟨u, r⟩ ⟨a, b⟩
    simp only at a b
    have : r = (U₁ - U₂) / (I₂ - I₁) := by rw [eq_div_iff hd]; linarith
    simp only [Prod.mk.injEq]
    exact ⟨by rw [← this]; linarith, this⟩
  · intro U₀ Ik Uth Rth hk
    rw [eq_div_iff hk]
    constructor <;> rintro ⟨a, b⟩ <;> constructor <;> linarith
example := n3_8 (I₁ := 0.4) (I₂ := 0.2) (U₁ := 4) (U₂ := 8) (by norm_num)
example := (n3_8 (I₁ := 0.4) (I₂ := 0.2) (U₁ := 4) (U₂ := 8) (by norm_num)).2 12 0.6 12 20 (by norm_num)

/-- Odgovor.
trditev: UNI-UMFE-ET1/metode-analize-vezij#skatla-9
besedilo: »Odgovor: $U_\mathrm{Th} = 12\,\mathrm{V}$, $R_\mathrm{Th} = 20\,\Omega$, $I_k = 0{,}6\,\mathrm{A}$.« -/
theorem n3_9 {Uth Rth I₁ I₂ Ik U : ℝ} (h : Skatla Uth Rth I₁ I₂) (k : Breme Uth Rth 0 Ik U) : Uth = 12 ∧ Rth = 20 ∧ Ik = 0.6 := ⟨(n3 h).1, (n3 h).2, (n3_5 h k).2.2⟩
example := n3_9 sk_je ks_je

/-! ## Uporaba in kviz -/
/-- Akumulator: napetosti na sponkah pri tokovih 0 in 200 A.
trditev: UNI-UMFE-ET1/metode-analize-vezij#akumulator
besedilo: »Na notranji upornosti se torej izgubi $2\,\mathrm{V}$, zato je $R_\mathrm{Th} = \frac{2}{200} = 0{,}01\,\Omega$« -/
theorem akumulator {Uth Rth : ℝ} (h0 : 12.6 = Uth - Rth * 0) (h : 10.6 = Uth - Rth * 200) : Rth * 200 = 2 ∧ Rth = 2 / 200 ∧ Rth = 0.01 := ⟨by linarith, by linarith, by linarith⟩
example := akumulator (Uth := 12.6) (Rth := 0.01) (by norm_num) (by norm_num)

/-- Mostiček iz štirih lističev 350 Ω na 5 V: R_Th = 350 Ω; listič, večji za 0,1 %, da 1,25 mV; vhod 1 MΩ zniža napetost za 0,035 % (delež razlike).
trditev: UNI-UMFE-ET1/metode-analize-vezij#merilni-mosticek
besedilo: »Načrtovalec mostiček nadomesti s Theveninovim virom z $R_\mathrm{Th} = 350\,\Omega$. Če se en listič spremeni za $0{,}1\,\%$, je $U_\mathrm{Th} \approx 1{,}25\,\mathrm{mV}$. Ojačevalnik mora imeti vhodno upornost veliko večjo od $R_\mathrm{Th}$: pri $1\,\mathrm{M\Omega}$ je napaka le $0{,}035\,\%$.« -/
theorem merilni {R VB VC I U Uth : ℝ} (hR : UporM 350 350 350 350 R) (h : Most 5 350 (350 * 1.001) 350 350 0 VB VC) (hU : Uth ≠ 0) (k : Breme Uth 350 1e6 I U) :
    R = 350 ∧ |(VB - VC) - 1.25e-3| < 0.005e-3 ∧ |(Uth - U) / Uth - 0.035 / 100| < 0.0005 / 100 := by
  obtain ⟨b, c⟩ := (most (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 h
  obtain ⟨i, u⟩ := (breme (by norm_num) (by norm_num)).1 k
  have e : (Uth - U) / Uth = 350 / 1000350 := by rw [u, i]; field_simp; norm_num
  refine ⟨by rw [(uporM (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 hR]; norm_num, ?_, ?_⟩
  · rw [b, c]; apply med <;> norm_num
  · rw [e]; apply med <;> norm_num
example := merilni ((uporM (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 rfl) (mo_je (by norm_num) (by norm_num) (by norm_num) (by norm_num) 0) (Uth := 5) (by norm_num) (br_je (by norm_num) (by norm_num))

/-- Trikot 10, 20, 30 iz kviza. -/
abbrev Kv (Ra Rb Rc : ℝ) : Prop := Enakovredni 10 20 30 Ra Rb Rc
/-- pomozno -/
theorem kv {Ra Rb Rc : ℝ} : Kv Ra Rb Rc ↔ Ra = 5 ∧ Rb = 10 / 3 ∧ Rc = 10 := by rw [Kv, zvezda (by norm_num) (by norm_num) (by norm_num)]; norm_num

/-- 3,3 Ω je R_B, ne R_A.
trditev: UNI-UMFE-ET1/metode-analize-vezij#kviz-rb
besedilo: »To je $\frac{R_{AB} R_{BC}}{60}$, to je $R_B$. Za $R_A$ vzameš upornika, ki se stikata v $A$.« -/
theorem kviz_rb {Ra Rb Rc : ℝ} (h : Kv Ra Rb Rc) : 10 * 20 / 60 = Rb ∧ |Rb - 3.3| < 0.05 ∧ Rb ≠ Ra := by
  obtain ⟨a, b, -⟩ := kv.1 h; rw [a, b]; exact ⟨by norm_num, by apply med <;> norm_num, by norm_num⟩
example := kviz_rb (kv.2 ⟨rfl, rfl, rfl⟩)

/-- 10 Ω je R_C.
trditev: UNI-UMFE-ET1/metode-analize-vezij#kviz-rc
besedilo: »To je $\frac{R_{BC} R_{CA}}{60} = R_C$: v števcu je upornik nasproti $A$.« -/
theorem kviz_rc {Ra Rb Rc : ℝ} (h : Kv Ra Rb Rc) : 20 * 30 / 60 = Rc ∧ Rc = 10 ∧ Rc ≠ Ra := by obtain ⟨a, -, c⟩ := kv.1 h; rw [a, c]; norm_num
example := kviz_rc (kv.2 ⟨rfl, rfl, rfl⟩)

/-- 40 Ω je vsota.
trditev: UNI-UMFE-ET1/metode-analize-vezij#kviz-vsota
besedilo: »To je vsota $R_{AB} + R_{CA}$. Upornika množimo in delimo z vsoto vseh treh.« -/
theorem kviz_vsota {Ra Rb Rc : ℝ} (h : Kv Ra Rb Rc) : (10 + 30 : ℝ) = 40 ∧ Ra ≠ 40 := by rw [(kv.1 h).1]; norm_num
example := kviz_vsota (kv.2 ⟨rfl, rfl, rfl⟩)

/-- Pravilni odgovor.
trditev: UNI-UMFE-ET1/metode-analize-vezij#kviz-ra
besedilo: »$R_A = \frac{R_{AB} R_{CA}}{R_{AB} + R_{BC} + R_{CA}} = \frac{10 \cdot 30}{60} = 5\,\Omega$.« -/
theorem kviz_ra {Ra Rb Rc : ℝ} (h : Kv Ra Rb Rc) : Ra = 10 * 30 / (10 + 20 + 30) ∧ (10 * 30 / (10 + 20 + 30) : ℝ) = 10 * 30 / 60 ∧ Ra = 5 := by rw [(kv.1 h).1]; norm_num
example := kviz_ra (kv.2 ⟨rfl, rfl, rfl⟩)

/-- Napetost na bremenu gre proti nič, ko gre R_p proti nič.
trditev: UNI-UMFE-ET1/metode-analize-vezij#kviz-proti-nic
besedilo: »napetost na bremenu je $R_\mathrm{p} I_\mathrm{p}$. Pada proti nič, ko gre $R_\mathrm{p}$ proti nič.« -/
theorem kviz_nic {Uth Rth : ℝ} (hR : 0 < Rth) {I U : ℝ → ℝ} (h : ∀ R, 0 ≤ R → Breme Uth Rth R (I R) (U R)) : (∀ R, 0 ≤ R → U R = R * I R) ∧ Filter.Tendsto U (nhdsWithin 0 (Set.Ioi 0)) (nhds 0) := by
  refine ⟨fun R hr => (h R hr).ohm, ?_⟩
  have c : ContinuousAt (fun R => R * (Uth / (Rth + R))) 0 := by
    refine continuousAt_id.mul (continuousAt_const.div (continuousAt_const.add continuousAt_id) ?_)
    simpa using hR.ne'
  have := c.tendsto.mono_left (nhdsWithin_le_nhds (s := Set.Ioi 0))
  rw [zero_mul] at this
  refine this.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with R hr
  obtain ⟨a, b⟩ := (breme hR (le_of_lt hr)).1 (h R (le_of_lt hr)); rw [b, a]
example := kviz_nic (Uth := 5) one_pos (fun _ hr => br_je one_pos hr)

/-- Pri vsakem končnem bremenu je napetost manjša od U_Th za padec na R_Th.
trditev: UNI-UMFE-ET1/metode-analize-vezij#kviz-ni-enaka
besedilo: »Ne, ker skozi $R_\mathrm{Th}$ teče tok in na njej se izgubi del napetosti.« -/
theorem kviz_padec {Uth Rth Rp I U : ℝ} (hU : 0 < Uth) (hR : 0 < Rth) (hp : 0 ≤ Rp) (h : Breme Uth Rth Rp I U) : 0 < I ∧ Uth - U = Rth * I ∧ U < Uth := by
  have i : 0 < I := by rw [((breme hR hp).1 h).1]; positivity
  exact ⟨i, by linarith [h.vir], by linarith [h.vir, mul_pos hR i]⟩
example := kviz_padec (by norm_num) one_pos zero_le_two (br_je (Uth := 5) one_pos zero_le_two)

/-- Pravilni odgovor: večji R_p pomeni manjši tok, manjši padec in višjo napetost; v limiti je U_Th.
trditev: UNI-UMFE-ET1/metode-analize-vezij#kviz-narasca
besedilo: »Večji $R_\mathrm{p}$ pomeni manjši tok, zato manjši padec na $R_\mathrm{Th}$. Pri zelo veliki upornosti bremena je vezje skoraj odprto in napetost je skoraj $U_\mathrm{Th}$.« -/
theorem kviz_narasca {Uth Rth : ℝ} (hU : 0 < Uth) (hR : 0 < Rth) {I U : ℝ → ℝ} (h : ∀ R, 0 ≤ R → Breme Uth Rth R (I R) (U R)) :
    (∀ R R', 0 ≤ R → R < R' → I R' < I R ∧ Rth * I R' < Rth * I R ∧ U R < U R') ∧ Filter.Tendsto U Filter.atTop (nhds Uth) := by
  constructor
  · intro R R' hr hrr
    have hr' : 0 ≤ R' := by linarith
    have i : I R' < I R := by
      rw [((breme hR hr).1 (h R hr)).1, ((breme hR hr').1 (h R' hr')).1]
      exact div_lt_div_of_pos_left hU (by linarith) (by linarith)
    have j := mul_lt_mul_of_pos_left i hR
    exact ⟨i, j, by linarith [(h R hr).vir, (h R' hr').vir]⟩
  · have t : Filter.Tendsto (fun R => Uth - Rth * (Uth / (Rth + R))) Filter.atTop (nhds (Uth - Rth * 0)) :=
      tendsto_const_nhds.sub (tendsto_const_nhds.mul (tendsto_const_nhds.div_atTop (Filter.tendsto_atTop_add_const_left _ _ Filter.tendsto_id)))
    rw [mul_zero, sub_zero] at t
    refine t.congr' ?_
    filter_upwards [Filter.eventually_ge_atTop 0] with R hr
    rw [(h R hr).vir, ((breme hR hr).1 (h R hr)).1]
example := kviz_narasca (Uth := 5) (by norm_num) one_pos (fun _ hr => br_je one_pos hr)
example := (kviz_narasca (Uth := 5) (by norm_num) one_pos (fun _ hr => br_je one_pos hr)).1 1 2 (by norm_num) (by norm_num)

/-- Desno okence v smeri zanke: padca R₃·(I_b − I_a) in R₂·I_b ter vir U₂, prehojen od plusa do minusa, se seštejejo v nič.
trditev: UNI-UMFE-ET1/metode-analize-vezij#kviz-korak-3
besedilo: »Ta enačba je pravilna: v skupni veji je $I_b - I_a$, vir $U_2$ prehodimo od plusa do minusa.« -/
theorem kviz_korak_3 {U₁ U₂ R₁ R₂ R₃ V Ia Ib : ℝ} (h : Dva U₁ U₂ R₁ R₂ R₃ V Ia (-Ib) (Ia - Ib)) : R₃ * (Ib - Ia) + R₂ * Ib + U₂ = 0 := by linarith [(zancna.2 ⟨V, h⟩).desno]
example := kviz_korak_3 (U₁ := 12) (U₂ := 3) (R₁ := 2) (R₂ := 2) (R₃ := 4) (V := 6) (Ia := 3) (Ib := 1.5) (by constructor <;> norm_num)

/-- Enačbi okenc sta neodvisni: pri pozitivnih uporih imata natanko eno rešitev.
trditev: UNI-UMFE-ET1/metode-analize-vezij#kviz-korak-4
besedilo: »Dve okenci dasta dve neodvisni enačbi, to je pravo število.« -/
theorem kviz_korak_4 {R₁ R₂ R₃ : ℝ} (U₁ U₂ : ℝ) (h1 : 0 < R₁) (h2 : 0 < R₂) (h3 : 0 < R₃) : ∃! p : ℝ × ℝ, Okenci U₁ U₂ R₁ R₂ R₃ p.1 p.2 := by
  have hD : 0 < R₁ * R₂ + R₁ * R₃ + R₂ * R₃ := by positivity
  refine ⟨((U₁ * (R₂ + R₃) - U₂ * R₃) / (R₁ * R₂ + R₁ * R₃ + R₂ * R₃), (U₁ * R₃ - U₂ * (R₁ + R₃)) / (R₁ * R₂ + R₁ * R₃ + R₂ * R₃)), ⟨by field_simp; ring, by field_simp; ring⟩, ?_⟩
  rintro ⟨x, y⟩ ⟨a, b⟩
  simp only at a b
  simp only [Prod.mk.injEq]
  constructor
  · rw [eq_div_iff hD.ne', a]; linear_combination -R₃ * b
  · rw [eq_div_iff hD.ne', a]; linear_combination -(R₁ + R₃) * b
example := kviz_korak_4 (R₁ := 2) (R₂ := 2) (R₃ := 4) 12 3 (by norm_num) (by norm_num) (by norm_num)

/-- Korak 2 študenta je napačen: pravilna enačba ima razliko tokov, študentova bi v primeru dala I_a = 2 A namesto 3 A.
trditev: UNI-UMFE-ET1/metode-analize-vezij#kviz-korak-2
besedilo: »V skupni veji z $R_3$ tečeta oba zančna tokova v nasprotnih smereh. Pravilno: $U_1 = R_1 I_a + R_3 (I_a - I_b)$.« -/
theorem kviz_korak_2 {U₁ U₂ R₁ R₂ R₃ V Ia Ib : ℝ} (h : Dva U₁ U₂ R₁ R₂ R₃ V Ia (-Ib) (Ia - Ib)) : U₁ = R₁ * Ia + R₃ * (Ia - Ib) ∧
    (∀ x : ℝ, 12 = 2 * x + 4 * x ↔ x = 2) ∧ ∀ x y : ℝ, Okenci 12 3 2 2 4 x y → x = 3 :=
  ⟨levo_okence h, fun x => ⟨fun h => by linarith, fun h => by linarith⟩, fun _ _ k => (okenci k).1⟩
example := kviz_korak_2 (U₁ := 12) (U₂ := 3) (R₁ := 2) (R₂ := 2) (R₃ := 4) (V := 6) (Ia := 3) (Ib := 1.5) (by constructor <;> norm_num)
example := (kviz_korak_2 (U₁ := 12) (U₂ := 3) (R₁ := 2) (R₂ := 2) (R₃ := 4) (V := 6) (Ia := 3) (Ib := 1.5) (by constructor <;> norm_num)).2.2 3 1.5 ok_je

/-- Powerbank: odprte sponke 5,0 V, s telefonom 4,8 V pri 1,0 A. -/
structure Bank (Uth Rth Rp : ℝ) : Prop where
  odprto : 5.0 = Uth - Rth * 0
  tel : Breme Uth Rth Rp 1.0 4.8
/-- pomozno -/
theorem bank_je : Bank 5 0.2 4.8 := ⟨by norm_num, by norm_num, by norm_num⟩

/-- 4,8 Ω je upornost telefona.
trditev: UNI-UMFE-ET1/metode-analize-vezij#kviz-telefon
besedilo: »To je $\frac{4{,}8\,\mathrm{V}}{1\,\mathrm{A}}$, upornost telefona, ne powerbanka.« -/
theorem kviz_telefon {Uth Rth Rp : ℝ} (h : Bank Uth Rth Rp) : 4.8 / 1 = Rp ∧ Rth ≠ Rp := by
  have a := h.odprto; have b := h.tel.vir; have c := h.tel.ohm
  have : Rp = 4.8 := by linarith
  exact ⟨by rw [this]; norm_num, fun e => by rw [e, this] at b; linarith⟩
example := kviz_telefon bank_je

/-- 5,0 Ω je R_Th + R_p.
trditev: UNI-UMFE-ET1/metode-analize-vezij#kviz-vsota-uporov
besedilo: »Napetost odprtih sponk deljena s tokom bremena ni $R_\mathrm{Th}$; tako bi dobil $R_\mathrm{Th} + R_\mathrm{p}$.« -/
theorem kviz_vsota_uporov {Uth Rth Rp I U : ℝ} (hI : I ≠ 0) (h : Breme Uth Rth Rp I U) : Uth / I = Rth + Rp := by
  rw [div_eq_iff hI]; linarith [h.vir, h.ohm]
example := kviz_vsota_uporov (by norm_num) bank_je.tel

/-- Decimalna napaka.
trditev: UNI-UMFE-ET1/metode-analize-vezij#kviz-decimalke
besedilo: »Napaka v decimalkah: $\frac{0{,}2\,\mathrm{V}}{1{,}0\,\mathrm{A}}$ je $0{,}2\,\Omega$.« -/
theorem kviz_decimalke : (0.2 / 1.0 : ℝ) = 0.2 ∧ (0.2 : ℝ) ≠ 0.02 := by norm_num

/-- Pravilni odgovor.
trditev: UNI-UMFE-ET1/metode-analize-vezij#kviz-powerbank
besedilo: »Na notranji upornosti se izgubi $5{,}0 - 4{,}8 = 0{,}2\,\mathrm{V}$, zato $R_\mathrm{Th} = \frac{0{,}2\,\mathrm{V}}{1{,}0\,\mathrm{A}} = 0{,}2\,\Omega$.« -/
theorem kviz_powerbank {Uth Rth Rp : ℝ} (h : Bank Uth Rth Rp) : Rth * 1.0 = 5.0 - 4.8 ∧ (5.0 - 4.8 : ℝ) = 0.2 ∧ Rth = 0.2 / 1.0 ∧ Rth = 0.2 := by
  have a := h.odprto; have b := h.tel.vir
  have : Rth = 0.2 := by linarith
  rw [this]; norm_num
example := kviz_powerbank bank_je

end Evklid.Lekcije.UNI_UMFE_ET1.MetodeAnalizeVezij
