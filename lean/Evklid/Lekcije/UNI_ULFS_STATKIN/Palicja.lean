/-
vir: content/lessons/UNI-ULFS-STATKIN/palicja.md
sha256: c4c737a1389f5c05b0d1fc75ac0650174132230f685f72473222c6341ddd6f38
Model: ravninsko paličje so položaji vozlišč `x`, palice `b` (pari vozlišč), osne sile `S` in zunanje sile; idealno paličje je definicija modela: palica deluje na krajišči s silo S
v smeri osi (`prisp`, S > 0 nateg), zunanje sile so le v vozliščih, lastne teže ni. `Ravn` = v vsakem vozlišču je vektorska vsota sil nič; reakcije `reak` so neznanke z dano smerjo.
Dvosilni element je izpeljan iz ravnotežja sil in momentov ene palice, reakcije in Ritterjeve enačbe iz ravnotežja vozlišč (`celota`, `prerez`, `levi`, `strL`). `Dol` = pri vsaki
obtežbi natanko ena rešitev. Sile so v kN, dolžine v m, momenti v kN m (`mom` = x F_y − y F_x). »≈« so meje na zapisana mesta za natančne vrednosti; v vrsticah 218 in 224 je
natančna sila −10,83 oziroma −4,17 (iz že zaokroženih reakcij 8,67 in 3,33 bi bilo −10,84 in −4,16).
Ni v Leanu: da so palice v resnici ravne in členki brez trenja (predpostavke), deformacije in Hookov zakon pri nedoločenih paličjih, šest reakcij prostorskega paličja, uklon,
sekundarni momenti, zgodovina, analogija in uporaba v stroki, besedila nalog, navodila, seznam izpitnih vprašanj (248) in ponujeni odgovori kviza.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFS_STATKIN.Palicja

open Real

/-! ## Orodje: vozlišča in palice -/

/-- Točka ali vektor v ravnini s komponentama (x, y). -/
abbrev T := ℝ × ℝ
/-- Moment sile F s krajevnim vektorjem prijemališča r, pozitiven v nasprotni smeri urnega kazalca. -/
def mom (r F : T) : ℝ := r.1 * F.2 - r.2 * F.1
/-- pomozno -/
theorem kor (x a e : ℝ) (h0 : 0 < e) (h1 : 0 ≤ a - e) (h2 : (a - e) ^ 2 < x) (h3 : x < (a + e) ^ 2) : |√x - a| < e := by
  have he : 0 < a + e := by linarith
  rw [abs_lt]
  constructor
  · linarith [Real.lt_sqrt_of_sq_lt h2]
  · linarith [(Real.sqrt_lt' he).2 h3]
variable {V P R : Type} [DecidableEq V] [Fintype P] [Fintype R]

/-- Enotska smer od P proti Q (smerni vektor, deljen z dolžino palice). -/
noncomputable def enot (P Q : T) : T := (√((Q.1 - P.1) ^ 2 + (Q.2 - P.2) ^ 2))⁻¹ • (Q - P)
/-- Sila palice b = (i, j) z osno silo S na vozlišča: na krajišču i kaže proti j, na krajišču j proti i (S > 0 nateg, stran od vozlišča), drugje 0. -/
noncomputable def prisp (x : V → T) (b : V × V) (S : ℝ) (i : V) : T :=
  (if i = b.1 then S • enot (x b.1) (x b.2) else 0) + if i = b.2 then S • enot (x b.2) (x b.1) else 0
/-- Idealno paličje v ravnotežju: v vsakem vozlišču je vsota sil palic in zunanje sile f (obtežba in reakcije) nič. -/
def Ravn (x : V → T) (b : P → V × V) (S : P → ℝ) (f : V → T) : Prop :=
  ∀ i, ∑ k, prisp x (b k) (S k) i + f i = 0

/-- pomozno -/
theorem enot_neg (P Q : T) : enot Q P = -enot P Q := by
  rw [enot, enot, show (P.1 - Q.1) ^ 2 + (P.2 - Q.2) ^ 2 = (Q.1 - P.1) ^ 2 + (Q.2 - P.2) ^ 2 by ring, ← smul_neg, neg_sub]
/-- pomozno -/
theorem mom_add (r F G : T) : mom r (F + G) = mom r F + mom r G := by simp only [mom, Prod.fst_add, Prod.snd_add]; ring
/-- pomozno -/
theorem mom_sum {ι : Type} (s : Finset ι) (r : T) (F : ι → T) : mom r (∑ i ∈ s, F i) = ∑ i ∈ s, mom r (F i) := by
  simp only [mom, Prod.fst_sum, Prod.snd_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
/-- Sila rezane palice na del A paličja (prijemališče v vozlišču dela A, smer stran od dela); palice, ki niso rezane, dajo 0. -/
noncomputable def rezana (A : Finset V) (x : V → T) (b : V × V) (S : ℝ) : T × T :=
  if b.1 ∈ A ∧ b.2 ∉ A then (x b.1, S • enot (x b.1) (x b.2)) else if b.2 ∈ A ∧ b.1 ∉ A then (x b.2, S • enot (x b.2) (x b.1)) else 0
/-- pomozno – Metoda prereza: del A paličja je v ravnotežju pod zunanjimi silami in silami rezanih palic (vsota sil in momentov okoli poljubne točke O). -/
theorem prerez {x : V → T} {b : P → V × V} {S : P → ℝ} {f : V → T} (h : Ravn x b S f) (A : Finset V) (O : T) :
    ∑ i ∈ A, f i + ∑ k, (rezana A x (b k) (S k)).2 = 0 ∧
      ∑ i ∈ A, mom (x i - O) (f i) + ∑ k, mom ((rezana A x (b k) (S k)).1 - O) (rezana A x (b k) (S k)).2 = 0 := by
  have a : ∀ k, ∑ i ∈ A, prisp x (b k) (S k) i = (rezana A x (b k) (S k)).2 := fun k => by
    simp only [prisp, Finset.sum_add_distrib, Finset.sum_ite_eq', rezana]
    by_cases h1 : (b k).1 ∈ A <;> by_cases h2 : (b k).2 ∈ A <;> simp [h1, h2]
    rw [enot_neg (x (b k).1) (x (b k).2), smul_neg, add_neg_cancel]
  have c : ∀ k, ∑ i ∈ A, mom (x i - O) (prisp x (b k) (S k) i) = mom ((rezana A x (b k) (S k)).1 - O) (rezana A x (b k) (S k)).2 := fun k => by
    have e : ∀ i, mom (x i - O) (prisp x (b k) (S k) i) = (if i = (b k).1 then mom (x (b k).1 - O) (S k • enot (x (b k).1) (x (b k).2)) else 0) +
        if i = (b k).2 then mom (x (b k).2 - O) (S k • enot (x (b k).2) (x (b k).1)) else 0 := fun i => by
      rw [prisp, mom_add]
      congr 1
      · split_ifs with h
        · rw [h]
        · simp [mom]
      · split_ifs with h
        · rw [h]
        · simp [mom]
    rw [Finset.sum_congr rfl fun i _ => e i, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.sum_ite_eq', rezana]
    by_cases h1 : (b k).1 ∈ A <;> by_cases h2 : (b k).2 ∈ A <;> simp [h1, h2, mom]
    simp only [enot_neg (x (b k).1) (x (b k).2), Prod.fst_neg, Prod.snd_neg]
    simp only [enot, Prod.smul_fst, Prod.smul_snd, Prod.fst_sub, Prod.snd_sub, smul_eq_mul]; ring
  have g : ∀ i, f i = -∑ k, prisp x (b k) (S k) i := fun i => eq_neg_of_add_eq_zero_right (h i)
  constructor
  · rw [Finset.sum_congr rfl fun i _ => g i, Finset.sum_neg_distrib, Finset.sum_comm, Finset.sum_congr rfl fun k _ => a k, neg_add_cancel]
  · have e : ∀ i, mom (x i - O) (f i) = -∑ k, mom (x i - O) (prisp x (b k) (S k) i) := fun i => by
      rw [← mom_sum, g i]; simp only [mom, Prod.fst_neg, Prod.snd_neg]; ring
    rw [Finset.sum_congr rfl fun i _ => e i, Finset.sum_neg_distrib, Finset.sum_comm, Finset.sum_congr rfl fun k _ => c k, neg_add_cancel]

/-- Reakcije podpor: podpora k drži vozlišče (u k).1 v smeri (u k).2 z velikostjo r k. -/
def reak (u : R → V × T) (r : R → ℝ) (i : V) : T := ∑ k, if i = (u k).1 then r k • (u k).2 else 0
/-- Statično določeno: pri vsaki obtežbi q imajo enačbe vozlišč natanko eno rešitev (osne sile in reakcije). -/
def Dol (x : V → T) (b : P → V × V) (u : R → V × T) : Prop := ∀ q : V → T, ∃! s : (P → ℝ) × (R → ℝ), Ravn x b s.1 (q + reak u s.2)
/-- Leva stran vseh enačb vozlišč kot linearna preslikava neznank. -/
noncomputable def sis (x : V → T) (b : P → V × V) (u : R → V × T) : ((P → ℝ) × (R → ℝ)) →ₗ[ℝ] (V → T) where
  toFun s i := ∑ k, prisp x (b k) (s.1 k) i + reak u s.2 i
  map_add' s t := by
    funext i
    have a : ∀ k, prisp x (b k) (s.1 k + t.1 k) i = prisp x (b k) (s.1 k) i + prisp x (b k) (t.1 k) i := fun k => by
      simp only [prisp, add_smul]; split_ifs <;> abel
    have c : ∀ k, (if i = (u k).1 then (s.2 k + t.2 k) • (u k).2 else 0) = (if i = (u k).1 then s.2 k • (u k).2 else 0) + if i = (u k).1 then t.2 k • (u k).2 else 0 := fun k => by
      split_ifs <;> simp [add_smul]
    simp only [reak, Prod.fst_add, Prod.snd_add, Pi.add_apply, a, c, Finset.sum_add_distrib]; abel
  map_smul' m s := by
    funext i
    simp only [reak, prisp, Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, RingHom.id_apply, smul_add, Finset.smul_sum, smul_eq_mul, smul_ite, smul_zero, mul_smul]
/-- pomozno -/
theorem sis_iff (x : V → T) (b : P → V × V) (u : R → V × T) (s : (P → ℝ) × (R → ℝ)) (q : V → T) : Ravn x b s.1 (q + reak u s.2) ↔ sis x b u s = -q := by
  rw [Ravn, funext_iff]
  exact forall_congr' fun i => by rw [Pi.neg_apply, eq_neg_iff_add_eq_zero]; simp only [sis, LinearMap.coe_mk, AddHom.coe_mk, Pi.add_apply]; rw [add_assoc, add_comm (q i)]
/-- pomozno -/
theorem dim_T {W : Type} [Fintype W] : Module.finrank ℝ (W → T) = 2 * Fintype.card W := by
  rw [Module.finrank_pi_fintype]; simp [T, mul_comm]
/-- pomozno -/
theorem dim_s : Module.finrank ℝ ((P → ℝ) × (R → ℝ)) = Fintype.card P + Fintype.card R := by simp
/-- pomozno -/
theorem dol_bij (x : V → T) (b : P → V × V) (u : R → V × T) : Dol x b u ↔ Function.Bijective (sis x b u) := by
  rw [Function.bijective_iff_existsUnique, Dol]
  simp only [sis_iff]
  exact ⟨fun h q => by simpa using h (-q), fun h q => h (-q)⟩
/-- pomozno – določenost = štetje in nobene lastne napetosti: pri ničelni obtežbi so vse sile nič. -/
theorem dol_iff [Fintype V] (x : V → T) (b : P → V × V) (u : R → V × T) :
    Dol x b u ↔ 2 * Fintype.card V = Fintype.card P + Fintype.card R ∧ ∀ s : (P → ℝ) × (R → ℝ), Ravn x b s.1 (reak u s.2) → s = 0 := by
  have e : (∀ s : (P → ℝ) × (R → ℝ), Ravn x b s.1 (reak u s.2) → s = 0) ↔ Function.Injective (sis x b u) := by
    rw [injective_iff_map_eq_zero]
    exact forall_congr' fun s => by have := sis_iff x b u s 0; rw [zero_add, neg_zero] at this; rw [this]
  rw [dol_bij, e]
  constructor
  · intro h
    have := (LinearEquiv.ofBijective _ h).finrank_eq
    rw [dim_T, dim_s] at this
    exact ⟨this.symm, h.1⟩
  · rintro ⟨h, i⟩
    exact ⟨i, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank (by rw [dim_T, dim_s, h])).1 i⟩

/-- pomozno -/
theorem mera {A C : T} (h : A ≠ C) : 0 < (√((C.1 - A.1) ^ 2 + (C.2 - A.2) ^ 2))⁻¹ := by
  refine inv_pos.2 (sqrt_pos.2 ?_)
  by_contra k
  exact h (Prod.ext (by nlinarith [sq_nonneg (C.1 - A.1), sq_nonneg (C.2 - A.2)]) (by nlinarith [sq_nonneg (C.1 - A.1), sq_nonneg (C.2 - A.2)]))
/-- pomozno -/
theorem mom_ne {O A C : T} (h : mom (A - O) (C - O) ≠ 0) : O ≠ A ∧ O ≠ C :=
  ⟨fun e => h (by simp [e, mom]), fun e => h (by simp [e, mom])⟩
/-- pomozno – Smer palice iz dolžine l. -/
theorem enot_d {A C : T} {l : ℝ} (hl : 0 < l) (h : (C.1 - A.1) ^ 2 + (C.2 - A.2) ^ 2 = l ^ 2) : enot A C = ((C.1 - A.1) / l, (C.2 - A.2) / l) := by
  rw [enot, h, sqrt_sq hl.le]; ext <;> simp [div_eq_inv_mul]

/-! ## Splošni izreki -/

/-- Dvosilni element: palica od A do C (A ≠ C) v ravnotežju pod silama G (na krajišču A) in H (na krajišču C) ima nasprotno enaki sili na svoji osi, določeni z enim številom S.
trditev: UNI-ULFS-STATKIN/palicja#dvosilni
besedilo: »Iz $\sum\vec{F} = 0$ sta nasprotno enaki. Iz $\sum M = 0$ glede na eno krajišče mora nosilka sile na drugem krajišču iti skozi prvo krajišče, torej leži na premici med njima – na osi palice.« -/
theorem dvosilni {A C G H : T} (h : A ≠ C) (hF : G + H = 0) (hM : mom (C - A) H = 0) :
    G = -H ∧ (∃ t : ℝ, H = t • (C - A)) ∧ ∃! S : ℝ, G = S • enot C A ∧ H = S • enot A C := by
  have g : G = -H := eq_neg_of_add_eq_zero_left hF
  have hp : (C.1 - A.1) ^ 2 + (C.2 - A.2) ^ 2 ≠ 0 := by have := mera h; intro e; simp [e] at this
  have m := inv_pos.1 (mera h)
  have t : H = (((C.1 - A.1) * H.1 + (C.2 - A.2) * H.2) / ((C.1 - A.1) ^ 2 + (C.2 - A.2) ^ 2)) • (C - A) := by
    simp only [mom, Prod.fst_sub, Prod.snd_sub] at hM
    ext <;> simp only [Prod.smul_fst, Prod.smul_snd, Prod.fst_sub, Prod.snd_sub, smul_eq_mul] <;> rw [div_mul_eq_mul_div, eq_div_iff hp]
    · linear_combination -(C.2 - A.2) * hM
    · linear_combination (C.1 - A.1) * hM
  have e : H = (((C.1 - A.1) * H.1 + (C.2 - A.2) * H.2) / ((C.1 - A.1) ^ 2 + (C.2 - A.2) ^ 2) * √((C.1 - A.1) ^ 2 + (C.2 - A.2) ^ 2)) • enot A C := by
    rw [enot, smul_smul, mul_assoc, mul_inv_cancel₀ m.ne', mul_one]; exact t
  refine ⟨g, ⟨_, t⟩, _, ⟨by rw [enot_neg A C, smul_neg, g]; exact congrArg _ e, e⟩, ?_⟩
  rintro S ⟨-, hS⟩
  have z : enot A C ≠ 0 := smul_ne_zero (mera h).ne' (sub_ne_zero.2 h.symm)
  exact smul_left_injective ℝ z (hS.symm.trans e)
example := dvosilni (A := (0, 0)) (C := (2, 0)) (G := (-3, 0)) (H := (3, 0)) (by simp) (by simp) (by simp [mom])

/-- Isti izrek v povzetku izpitne naloge: druga sila gre skozi krajišče A, torej po osi.
trditev: UNI-ULFS-STATKIN/palicja#dvosilni-izpit
besedilo: »Iz $\sum\vec{F} = 0$ sta nasprotno enaki; iz $\sum M = 0$ glede na eno krajišče gre nosilka druge sile skozi to krajišče, torej po osi palice.« -/
theorem dvosilni_izpit {A C G H : T} (h : A ≠ C) (hF : G + H = 0) (hM : mom (C - A) H = 0) : G = -H ∧ ∃ t : ℝ, H = t • (C - A) :=
  ⟨(dvosilni h hF hM).1, (dvosilni h hF hM).2.1⟩
example := dvosilni_izpit (A := (0, 0)) (C := (2, 0)) (G := (-3, 0)) (H := (3, 0)) (by simp) (by simp) (by simp [mom])

/-- Sila palice AC na vozlišče A: pri S > 0 kaže proti C (skalarni produkt s smerjo AC je pozitiven), pri S < 0 stran od C; na vozlišče C je nasprotna.
trditev: UNI-ULFS-STATKIN/palicja#predznak
besedilo: »Dogovor: $S > 0$ pomeni **nateg** (palica vleče vozlišči skupaj), $S < 0$ **tlak** (palica ju potiska narazen).« -/
theorem predznak {A C : T} (h : A ≠ C) (S : ℝ) : (0 < S ↔ 0 < (S • enot A C).1 * (C - A).1 + (S • enot A C).2 * (C - A).2) ∧
    (S < 0 ↔ (S • enot A C).1 * (C - A).1 + (S • enot A C).2 * (C - A).2 < 0) ∧ S • enot C A = -(S • enot A C) := by
  have m := inv_pos.1 (mera h)
  have e : (S • enot A C).1 * (C - A).1 + (S • enot A C).2 * (C - A).2 = S * √((C.1 - A.1) ^ 2 + (C.2 - A.2) ^ 2) := by
    have q := sq_sqrt (show 0 ≤ (C.1 - A.1) ^ 2 + (C.2 - A.2) ^ 2 by positivity)
    simp only [enot, Prod.smul_fst, Prod.smul_snd, Prod.fst_sub, Prod.snd_sub, smul_eq_mul]
    field_simp; rw [q]
  rw [e]
  exact ⟨(mul_pos_iff_of_pos_right m).symm, ⟨fun a => mul_neg_of_neg_of_pos a m, fun a => by by_contra b; nlinarith [mul_nonneg (not_lt.1 b) m.le]⟩,
    by rw [enot_neg A C, smul_neg]⟩
example := predznak (A := (0, 0)) (C := (2, 0)) (by simp) 5

/-- Povzetek: palico v ravnotežju opiše ena osna sila S; S > 0 vleče vozlišče A proti C, S < 0 ga potiska stran.
trditev: UNI-ULFS-STATKIN/palicja#povzetek-model
besedilo: »vsaka palica je dvosilni element z osno silo $S$ ($S > 0$ nateg, $S < 0$ tlak).« -/
theorem povzetek_model {A C G H : T} (h : A ≠ C) (hF : G + H = 0) (hM : mom (C - A) H = 0) :
    ∃! S : ℝ, (-G = S • enot A C ∧ -H = S • enot C A) ∧ (0 < S ↔ 0 < (-G).1 * (C - A).1 + (-G).2 * (C - A).2) ∧ (S < 0 ↔ (-G).1 * (C - A).1 + (-G).2 * (C - A).2 < 0) := by
  obtain ⟨-, -, S, ⟨a, b⟩, c⟩ := dvosilni h hF hM
  have a' : -G = S • enot A C := by rw [a, enot_neg A C, smul_neg, neg_neg]
  refine ⟨S, ⟨⟨a', by rw [b, enot_neg A C, smul_neg]⟩, by rw [a']; exact (predznak h S).1, by rw [a']; exact (predznak h S).2.1⟩, ?_⟩
  rintro S' ⟨⟨p, q⟩, -⟩
  exact c S' ⟨by rw [enot_neg A C, smul_neg, ← p, neg_neg], by rw [enot_neg C A, smul_neg, ← q, neg_neg]⟩
example := povzetek_model (A := (0, 0)) (C := (2, 0)) (G := (-3, 0)) (H := (3, 0)) (by simp) (by simp) (by simp [mom])

/-- Smer palice iz koordinat je enotski vektor; palica dolžine l ima komponenti (Δx/l; Δy/l).
trditev: UNI-ULFS-STATKIN/palicja#smer
besedilo: »smer palice $(x_j - x_i;\ y_j - y_i)/l_{ij}$« -/
theorem smer {A C : T} (h : A ≠ C) : enot A C = ((C.1 - A.1) / √((C.1 - A.1) ^ 2 + (C.2 - A.2) ^ 2), (C.2 - A.2) / √((C.1 - A.1) ^ 2 + (C.2 - A.2) ^ 2)) ∧
    (enot A C).1 ^ 2 + (enot A C).2 ^ 2 = 1 := by
  have m := inv_pos.1 (mera h)
  have q := sq_sqrt (show 0 ≤ (C.1 - A.1) ^ 2 + (C.2 - A.2) ^ 2 by positivity)
  have e := enot_d m q.symm
  refine ⟨e, ?_⟩
  rw [e]; simp only [div_pow]; rw [q, ← add_div, div_self]
  intro k; rw [k] at m; simp at m
example := smer (A := (0, 0)) (C := (3, 4)) (by simp)

/-- Enačbi vozlišča i: vsoti komponent x in y vseh sil palic (S krat smerni kosinus, stran od vozlišča) in zunanje sile sta nič; to je za vsa vozlišča isto kot ravnotežje paličja.
trditev: UNI-ULFS-STATKIN/palicja#enacbe-vozlisca
besedilo: »sile neznanih palic nariši stran od vozlišča in zapiši $\sum F_x = 0$, $\sum F_y = 0$.« -/
theorem enacbe_vozlisca (x : V → T) (b : P → V × V) (S : P → ℝ) (f : V → T) : Ravn x b S f ↔ ∀ i,
    ∑ k, ((if i = (b k).1 then S k * (((x (b k).2).1 - (x i).1) / √(((x (b k).2).1 - (x i).1) ^ 2 + ((x (b k).2).2 - (x i).2) ^ 2)) else 0) +
        if i = (b k).2 then S k * (((x (b k).1).1 - (x i).1) / √(((x (b k).1).1 - (x i).1) ^ 2 + ((x (b k).1).2 - (x i).2) ^ 2)) else 0) + (f i).1 = 0 ∧
      ∑ k, ((if i = (b k).1 then S k * (((x (b k).2).2 - (x i).2) / √(((x (b k).2).1 - (x i).1) ^ 2 + ((x (b k).2).2 - (x i).2) ^ 2)) else 0) +
        if i = (b k).2 then S k * (((x (b k).1).2 - (x i).2) / √(((x (b k).1).1 - (x i).1) ^ 2 + ((x (b k).1).2 - (x i).2) ^ 2)) else 0) + (f i).2 = 0 := by
  refine forall_congr' fun i => ?_
  rw [Prod.ext_iff, Prod.fst_add, Prod.snd_add, Prod.fst_sum, Prod.snd_sum]
  refine and_congr (Eq.congr (congrArg (· + _) (Finset.sum_congr rfl fun k _ => ?_)) rfl) (Eq.congr (congrArg (· + _) (Finset.sum_congr rfl fun k _ => ?_)) rfl) <;>
    · simp only [prisp, Prod.fst_add, Prod.snd_add]
      congr 1 <;>
      · split_ifs with h
        · subst h; simp only [enot, Prod.smul_fst, Prod.smul_snd, Prod.fst_sub, Prod.snd_sub, smul_eq_mul, div_eq_inv_mul]
        · rfl

/-- Celo paličje: iz enačb vozlišč sledijo tri enačbe za reakcije (vsoti sil in moment okoli poljubne točke O), ker se sile palic paroma uničijo.
trditev: UNI-ULFS-STATKIN/palicja#celota
besedilo: »iz ravnotežja celega paličja izračunaj reakcije.« -/
theorem celota [Fintype V] {x : V → T} {b : P → V × V} {S : P → ℝ} {f : V → T} (h : Ravn x b S f) (O : T) :
    ∑ i, f i = 0 ∧ ∑ i, mom (x i - O) (f i) = 0 := by simpa [rezana, mom] using prerez h Finset.univ O

/-- Tri enačbe celega paličja so posledica enačb vozlišč.
trditev: UNI-ULFS-STATKIN/palicja#odvisne
besedilo: »Tri enačbe celega paličja niso dodatne: so posledica enačb vozlišč.« -/
theorem odvisne [Fintype V] {x : V → T} {b : P → V × V} {S : P → ℝ} {f : V → T}
    (h : ∀ i, (∑ k, prisp x (b k) (S k) i + f i).1 = 0 ∧ (∑ k, prisp x (b k) (S k) i + f i).2 = 0) (O : T) :
    (∑ i, f i).1 = 0 ∧ (∑ i, f i).2 = 0 ∧ ∑ i, mom (x i - O) (f i) = 0 := by
  obtain ⟨a, c⟩ := celota (fun i => Prod.ext (h i).1 (h i).2 : Ravn x b S f) O
  exact ⟨by rw [a]; rfl, by rw [a]; rfl, c⟩

/-- Enačbe vozlišč so 2v linearnih enačb za p + r neznank: leva stran je linearna preslikava med prostoroma teh razsežnosti.
trditev: UNI-ULFS-STATKIN/palicja#stetje
besedilo: »skupaj $2v$. Neznanke so osne sile $p$ palic in $r$ reakcij.« -/
theorem stetje [Fintype V] (x : V → T) (b : P → V × V) (u : R → V × T) : Module.finrank ℝ (V → T) = 2 * Fintype.card V ∧
    Module.finrank ℝ ((P → ℝ) × (R → ℝ)) = Fintype.card P + Fintype.card R ∧
    ∀ s q, Ravn x b s.1 (q + reak u s.2) ↔ sis x b u s = -q := ⟨dim_T, dim_s, fun s q => sis_iff x b u s q⟩

/-- Potrebni pogoj: če ima paličje pri vsaki obtežbi natanko eno rešitev, je 2v = p + r.
trditev: UNI-ULFS-STATKIN/palicja#pogoj
besedilo: »**Pogoj.** Ravninsko paličje je lahko statično določeno le, če je  $$2v = p + r.$$« -/
theorem pogoj [Fintype V] {x : V → T} {b : P → V × V} {u : R → V × T} (h : Dol x b u) : 2 * Fintype.card V = Fintype.card P + Fintype.card R :=
  ((dol_iff x b u).1 h).1

/-- Pri 2v > p + r obstaja obtežba, ki je nobene osne sile in reakcije ne uravnotežijo (mehanizem).
trditev: UNI-ULFS-STATKIN/palicja#mehanizem
besedilo: »Pri $2v > p + r$ je mehanizem« -/
theorem mehanizem [Fintype V] (x : V → T) (b : P → V × V) (u : R → V × T) (h : Fintype.card P + Fintype.card R < 2 * Fintype.card V) :
    ∃ q : V → T, ∀ S r, ¬Ravn x b S (q + reak u r) := by
  by_contra! k
  have s : Function.Surjective (sis x b u) := fun y => by
    obtain ⟨S, r, e⟩ := k (-y)
    exact ⟨(S, r), by simpa using (sis_iff x b u (S, r) (-y)).1 e⟩
  have := LinearMap.finrank_le_finrank_of_surjective s
  rw [dim_T, dim_s] at this; omega
example := mehanizem (V := Fin 2) (![(0, 0), (1, 0)]) (![(0, 1)]) (![(0, (1, 0))]) (by simp)

/-- Pri 2v < p + r ima sistem, če je rešljiv, neskončno mnogo rešitev (statična nedoločenost).
trditev: UNI-ULFS-STATKIN/palicja#nedoloceno
besedilo: »Pri $2v < p + r$ ima sistem neskončno mnogo rešitev« -/
theorem nedoloceno [Fintype V] (x : V → T) (b : P → V × V) (u : R → V × T) (h : 2 * Fintype.card V < Fintype.card P + Fintype.card R) (q : V → T)
    (s₀ : (P → ℝ) × (R → ℝ)) (h₀ : Ravn x b s₀.1 (q + reak u s₀.2)) : {s : (P → ℝ) × (R → ℝ) | Ravn x b s.1 (q + reak u s.2)}.Infinite := by
  obtain ⟨z, hz, z0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot (LinearMap.ker_ne_bot_of_finrank_lt (f := sis x b u) (by rw [dim_T, dim_s]; exact h))
  refine Set.infinite_of_injective_forall_mem (f := fun t : ℝ => s₀ + t • z) (fun a c e => smul_left_injective ℝ z0 (add_left_cancel e)) fun t => ?_
  rw [Set.mem_ofPred_eq, sis_iff]; rw [sis_iff] at h₀
  rw [map_add, map_smul, h₀, LinearMap.mem_ker.1 hz, smul_zero, add_zero]
example := nedoloceno (V := Fin 2) (![(0, 0), (1, 0)]) (![(0, 1)]) (![(0, (1, 0)), (0, (0, 1)), (1, (1, 0)), (1, (0, 1))]) (by simp) 0 0
  ((sis_iff _ _ _ 0 0).2 (by simp))

/-- Nekolinearni palici PA in PC iz vozlišča O: iz ravnotežja sil obeh sledi, da sta obe nič.
trditev: UNI-ULFS-STATKIN/palicja#dve-palici
besedilo: »os $x$ postavimo vzdolž prve palice, v enačbi $\sum F_y = 0$ ostane le komponenta druge, zato je ta nič; nato iz $\sum F_x = 0$ še prva.« -/
theorem dve_palici {O A C : T} (h : mom (A - O) (C - O) ≠ 0) {s t : ℝ} (e : s • enot O A + t • enot O C = 0) : s = 0 ∧ t = 0 := by
  have a := mera (mom_ne h).1
  have c := mera (mom_ne h).2
  obtain ⟨e1, e2⟩ := Prod.ext_iff.1 e
  simp only [enot, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, Prod.fst_sub, Prod.snd_sub, smul_eq_mul, Prod.fst_zero, Prod.snd_zero] at e1 e2
  simp only [mom, Prod.fst_sub, Prod.snd_sub] at h
  constructor
  · refine (mul_eq_zero.1 (?_ : s * ((√((A.1 - O.1) ^ 2 + (A.2 - O.2) ^ 2))⁻¹ * ((A.1 - O.1) * (C.2 - O.2) - (A.2 - O.2) * (C.1 - O.1))) = 0)).resolve_right (mul_ne_zero a.ne' h)
    linear_combination (C.2 - O.2) * e1 - (C.1 - O.1) * e2
  · refine (mul_eq_zero.1 (?_ : t * ((√((C.1 - O.1) ^ 2 + (C.2 - O.2) ^ 2))⁻¹ * ((A.1 - O.1) * (C.2 - O.2) - (A.2 - O.2) * (C.1 - O.1))) = 0)).resolve_right (mul_ne_zero c.ne' h)
    linear_combination (A.1 - O.1) * e2 - (A.2 - O.2) * e1
example := dve_palici (O := (0, 0)) (A := (1, 0)) (C := (0, 1)) (by simp [mom]) (s := 0) (t := 0) (by simp)

/-- Palici OA in OD na isti premici, OC ne: iz ravnotežja treh sil v neobremenjenem vozlišču sledi, da je tretja nič (projekcija pravokotno na premico).
trditev: UNI-ULFS-STATKIN/palicja#tri-palice
besedilo: »os $y$ postavimo pravokotno na skupno premico prvih dveh palic. V enačbi $\sum F_y = 0$ ostane le tretja palica, zato je njena sila nič« -/
theorem tri_palice {O A D C : T} (h : mom (A - O) (D - O) = 0) (h' : mom (A - O) (C - O) ≠ 0) {s r t : ℝ}
    (e : s • enot O A + r • enot O D + t • enot O C = 0) : t = 0 := by
  have c := mera (mom_ne h').2
  obtain ⟨e1, e2⟩ := Prod.ext_iff.1 e
  simp only [enot, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, Prod.fst_sub, Prod.snd_sub, smul_eq_mul, Prod.fst_zero, Prod.snd_zero] at e1 e2
  simp only [mom, Prod.fst_sub, Prod.snd_sub] at h h'
  refine (mul_eq_zero.1 (?_ : t * ((√((C.1 - O.1) ^ 2 + (C.2 - O.2) ^ 2))⁻¹ * ((A.1 - O.1) * (C.2 - O.2) - (A.2 - O.2) * (C.1 - O.1))) = 0)).resolve_right (mul_ne_zero c.ne' h')
  linear_combination (A.1 - O.1) * e2 - (A.2 - O.2) * e1 - r * (√((D.1 - O.1) ^ 2 + (D.2 - O.2) ^ 2))⁻¹ * h
example := tri_palice (O := (0, 0)) (A := (1, 0)) (D := (-1, 0)) (C := (0, 1)) (by simp [mom]) (by simp [mom]) (s := 0) (r := 0) (t := 0) (by simp)

/-- Isto pravilo v izpitni nalogi, z dodatkom, da sta sili kolinearnih palic na nasprotnih straneh vozlišča enaki.
trditev: UNI-ULFS-STATKIN/palicja#tri-palice-izpit
besedilo: »os $x$ vzdolž kolinearnih palic; v $\sum F_y = 0$ nastopa le tretja, zato je nič.« -/
theorem tri_palice_izpit {O A D C : T} {k : ℝ} (hk : 0 < k) (hD : D - O = -(k • (A - O))) (h' : mom (A - O) (C - O) ≠ 0) {s r t : ℝ}
    (e : s • enot O A + r • enot O D + t • enot O C = 0) : t = 0 ∧ s = r := by
  have z : t = 0 := tri_palice (by rw [hD]; simp only [mom, Prod.fst_neg, Prod.snd_neg, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring) h' e
  have a := mera (mom_ne h').1
  have d1 := (Prod.ext_iff.1 hD).1
  have d2 := (Prod.ext_iff.1 hD).2
  simp only [Prod.fst_neg, Prod.snd_neg, Prod.smul_fst, Prod.smul_snd, Prod.fst_sub, Prod.snd_sub, smul_eq_mul] at d1 d2
  have n : enot O D = -enot O A := by
    rw [enot, enot, hD, d1, d2, show (-(k * (A.1 - O.1))) ^ 2 + (-(k * (A.2 - O.2))) ^ 2 = k ^ 2 * ((A.1 - O.1) ^ 2 + (A.2 - O.2) ^ 2) by ring, sqrt_mul (sq_nonneg k), sqrt_sq hk.le,
      smul_neg, smul_smul, mul_inv, mul_right_comm, inv_mul_cancel₀ hk.ne', one_mul]
  rw [z, zero_smul, add_zero, n, smul_neg, ← sub_eq_add_neg, ← sub_smul] at e
  exact ⟨z, sub_eq_zero.1 ((smul_eq_zero.1 e).resolve_right (smul_ne_zero a.ne' (sub_ne_zero.2 (mom_ne h').1.symm)))⟩
example := tri_palice_izpit (O := (0, 0)) (A := (1, 0)) (D := (-2, 0)) (C := (0, 1)) (k := 2) (by norm_num) (by simp) (by simp [mom]) (s := 0) (r := 0) (t := 0) (by simp)

/-! ## Statična določenost in togost -/

/-- Paličje z dodanim vozliščem y (oznaka none). -/
def dodX (x : V → T) (y : T) : Option V → T := fun i => i.elim y x
/-- Stare palice in dve novi od novega vozlišča do a in c. -/
def dodB (b : P → V × V) (a c : V) : P ⊕ Bool → Option V × Option V := Sum.elim (fun k => (some (b k).1, some (b k).2)) fun t => (none, some (cond t a c))
/-- Podpore ostanejo iste. -/
def dodU (u : R → V × T) : R → Option V × T := fun k => (some (u k).1, (u k).2)
/-- Korak enostavnega paličja: dodatek 1 vozlišča z 2 nekolinearnima palicama ohrani pogoj 2v = p + r in statično določenost.
trditev: UNI-ULFS-STATKIN/palicja#korak
besedilo: »začnemo s trikotnikom in vsakič dodamo novo vozlišče z dvema palicama, ki nista na isti premici. Vsak korak doda $1$ vozlišče in $2$ palici, zato pogoj ostane izpolnjen« -/
theorem korak [Fintype V] {x : V → T} {b : P → V × V} {u : R → V × T} (h : Dol x b u) {y : T} {a c : V} (n : mom (x a - y) (x c - y) ≠ 0) :
    Fintype.card (Option V) = Fintype.card V + 1 ∧ Fintype.card (P ⊕ Bool) = Fintype.card P + 2 ∧
    2 * Fintype.card (Option V) = Fintype.card (P ⊕ Bool) + Fintype.card R ∧ Dol (dodX x y) (dodB b a c) (dodU u) := by
  obtain ⟨h1, h2⟩ := (dol_iff x b u).1 h
  have c1 : Fintype.card (Option V) = Fintype.card V + 1 := Fintype.card_option
  have c2 : Fintype.card (P ⊕ Bool) = Fintype.card P + 2 := by simp
  have c3 : 2 * Fintype.card (Option V) = Fintype.card (P ⊕ Bool) + Fintype.card R := by omega
  refine ⟨c1, c2, c3, (dol_iff _ _ _).2 ⟨c3, fun s hs => ?_⟩⟩
  have z := hs none
  simp only [Fintype.sum_sum_type, Fintype.sum_bool, dodB, prisp, reak, dodU, dodX, Sum.elim_inl, Sum.elim_inr, reduceCtorEq, ite_false, ite_true, Finset.sum_const_zero, add_zero, zero_add,
    Bool.cond_true, Bool.cond_false, Option.elim] at z
  obtain ⟨z1, z2⟩ := dve_palici n z
  have o : ((fun k => s.1 (.inl k), s.2) : (P → ℝ) × (R → ℝ)) = 0 := h2 _ fun i => by
    have w := hs (some i)
    simp only [Fintype.sum_sum_type, Fintype.sum_bool, dodB, prisp, reak, dodU, dodX, Sum.elim_inl, Sum.elim_inr, z1, z2, zero_smul, ite_self, add_zero, Option.some.injEq, Option.elim] at w
    exact w
  obtain ⟨o1, o2⟩ := Prod.ext_iff.1 o
  refine Prod.ext (funext fun k => ?_) o2
  rcases k with k | k
  · exact congrFun o1 k
  · cases k
    · exact z2
    · exact z1

/-- Palice trikotnika ABC: AB, AC, BC. -/
def b3 : Fin 3 → Fin 3 × Fin 3 := ![(0, 1), (0, 2), (1, 2)]
/-- Podpori trikotnika: A nepomična, B pomična z reakcijo v smeri n. -/
def u3 (n : T) : Fin 3 → Fin 3 × T := ![(0, (1, 0)), (0, (0, 1)), (1, n)]
/-- Trikotnik z nepomično podporo v A in pomično v B (reakcija ne gre skozi A) je statično določen.
trditev: UNI-ULFS-STATKIN/palicja#trikotnik-tog
besedilo: »enostavno paličje iz trikotnikov je togo.« -/
theorem trikotnik_tog {A B C n : T} (h : mom (B - A) (C - A) ≠ 0) (hn : mom (B - A) n ≠ 0) :
    2 * Fintype.card (Fin 3) = Fintype.card (Fin 3) + Fintype.card (Fin 3) ∧ Dol ![A, B, C] b3 (u3 n) ∧
    ∀ (y : T) (a c : Fin 3), mom (![A, B, C] a - y) (![A, B, C] c - y) ≠ 0 → Dol (dodX ![A, B, C] y) (dodB b3 a c) (dodU (u3 n)) := by
  have d : Dol ![A, B, C] b3 (u3 n) := by
    refine (dol_iff _ _ _).2 ⟨by simp, fun s hs => ?_⟩
    obtain ⟨e1, e2⟩ := celota hs A
    simp [Fin.sum_univ_three, reak, u3] at e1
    simp [Fin.sum_univ_three, reak, u3, mom] at e2
    have r2 : s.2 2 = 0 := (mul_eq_zero.1 (?_ : s.2 2 * mom (B - A) n = 0)).resolve_right hn
    swap
    · simp only [mom, Prod.fst_sub, Prod.snd_sub]; linear_combination e2
    have q := hs 2
    have p := hs 0
    simp [Fin.sum_univ_three, reak, u3, prisp, b3] at p
    simp [Fin.sum_univ_three, reak, u3, prisp, b3] at q
    have q' := dve_palici (O := C) (A := A) (C := B) (by simp only [mom, Prod.fst_sub, Prod.snd_sub] at h ⊢; intro k; apply h; linear_combination k) q
    simp [r2, Prod.ext_iff] at e1
    simp [q'.1, e1.1, e1.2, Prod.ext_iff] at p
    have ab : A ≠ B := fun k => h (by simp [k, mom])
    have p' : s.1 0 = 0 := by
      by_contra k
      have en : enot A B = 0 := Prod.ext (p.1.resolve_left k) (p.2.resolve_left k)
      exact smul_ne_zero (mera ab).ne' (sub_ne_zero.2 ab.symm) en
    refine Prod.ext (funext fun k => ?_) (funext fun k => ?_) <;> fin_cases k
    exacts [p', q'.1, q'.2, e1.1, e1.2, r2]
  exact ⟨rfl, d, fun y a c hy => (korak d hy).2.2.2⟩
example := trikotnik_tog (A := (0, 0)) (B := (4, 0)) (C := (2, 1.5)) (n := (0, 1)) (by norm_num [mom]) (by norm_num [mom])
example := pogoj (trikotnik_tog (A := (0, 0)) (B := (4, 0)) (C := (2, 1.5)) (n := (0, 1)) (by norm_num [mom]) (by norm_num [mom])).2.1
example := korak ((trikotnik_tog (A := (0, 0)) (B := (4, 0)) (C := (2, 1.5)) (n := (0, 1)) (by norm_num [mom]) (by norm_num [mom])).2.1) (y := (6, 1.5)) (a := 1) (c := 2) (by norm_num [mom])

/-- Uvodni trikotnik ima v = 3, p = 3, r = 3 in izpolni pogoj; je tudi v resnici določen.
trditev: UNI-ULFS-STATKIN/palicja#uvod-stetje
besedilo: »V primeru zgoraj: $v = 3$, $p = 3$, $r = 3$, in $2 \cdot 3 = 3 + 3$.« -/
theorem uvod_stetje : Fintype.card (Fin 3) = 3 ∧ 2 * 3 = 3 + 3 ∧ Dol ![((0 : ℝ), (0 : ℝ)), (4, 0), (2, 1.5)] b3 (u3 (0, 1)) :=
  ⟨rfl, rfl, (trikotnik_tog (by norm_num [mom]) (by norm_num [mom])).2.1⟩

/-- Kvadrat s stranico a brez diagonale: 8 > 7, obstaja obtežba brez rešitve in kvadrat se zamakne v romb (dolžine palic ostanejo). Z diagonalo je 8 = 5 + 3 in je določen.
trditev: UNI-ULFS-STATKIN/palicja#kvadrat
besedilo: »Brez diagonale: $v = 4$, $p = 4$, $r = 3$, $2v = 8 > 7$; je mehanizem, kvadrat se lahko zamakne v romb. Z diagonalo je $p = 5$ in $8 = 5 + 3$: okvir razpade na dva trikotnika in postane tog.« -/
theorem kvadrat (a : ℝ) (ha : 0 < a) : 4 + 3 < 2 * 4 ∧
    (∃ q : Fin 4 → T, ∀ S r, ¬Ravn ![(0, 0), (a, 0), (a, a), (0, a)] (![(0, 1), (1, 2), (2, 3), (3, 0)] : Fin 4 → Fin 4 × Fin 4) S (q + reak (![(0, (1, 0)), (0, (0, 1)), (1, (0, 1))] : Fin 3 → Fin 4 × T) r)) ∧
    (∀ t : ℝ, let D : T := (a * sin t, a * cos t); let C : T := (a + a * sin t, a * cos t)
      D.1 ^ 2 + D.2 ^ 2 = a ^ 2 ∧ (C.1 - D.1) ^ 2 + (C.2 - D.2) ^ 2 = a ^ 2 ∧ (C.1 - a) ^ 2 + C.2 ^ 2 = a ^ 2) ∧
    2 * 4 = 5 + 3 ∧ Dol (dodX ![(0, 0), (a, 0), (a, a)] (0, a)) (dodB b3 0 2) (dodU (u3 (0, 1))) := by
  refine ⟨by norm_num, mehanizem _ _ _ (by simp), fun t => ?_, by norm_num, (trikotnik_tog (by simp [mom]; positivity) (by simp [mom]; positivity)).2.2 _ _ _ (by simp [mom]; positivity)⟩
  have s := sin_sq_add_cos_sq t
  refine ⟨?_, ?_, ?_⟩ <;> simp only <;> first | linear_combination a ^ 2 * s | ring
example := kvadrat 1 one_pos

/-- Dve polji, obe diagonali v levem: v = 6, p = 9. -/
noncomputable def xD : Fin 6 → T := ![(0, 0), (1, 0), (2, 0), (0, 1), (1, 1), (2, 1)]
@[inherit_doc xD] def bD : Fin 9 → Fin 6 × Fin 6 := ![(0, 1), (1, 2), (3, 4), (4, 5), (0, 3), (1, 4), (2, 5), (0, 4), (1, 3)]
/-- Pogoj ni zadosten: 12 = 9 + 3, a levo polje ima lastno napetost brez obtežbe, eno samo do faktorja (enkrat nedoločeno), obstaja obtežba brez rešitve, desno polje pa se zamakne v paralelogram, ne da bi se spremenila dolžina katere palice; to velja pri vsakih treh reakcijah.
trditev: UNI-ULFS-STATKIN/palicja#ni-zadosten
besedilo: »paličje z dvema pravokotnima poljema ($v = 6$: tri spodnja in tri zgornja vozlišča; palice: $2$ v zgornjem pasu, $2$ v spodnjem, $3$ vertikale) dobi obe diagonali v levem polju, v desnem pa nobene. Potem je $p = 9$, $r = 3$ in $2v = 12 = 9 + 3$, a levo polje je enkrat statično nedoločeno, desno pa mehanizem (pravokotnik se zamakne v paralelogram). Štetje se izide, togost pa ne.« -/
theorem ni_zadosten (u : Fin 3 → Fin 6 × T) : 2 * 6 = 9 + 3 ∧ 9 = 2 + 2 + 3 + 2 ∧
    (∃ S : Fin 9 → ℝ, S ≠ 0 ∧ (∀ k, S k ≠ 0 → (bD k).1 ≠ 2 ∧ (bD k).2 ≠ 2 ∧ (bD k).2 ≠ 5) ∧ Ravn xD bD S 0 ∧ ∀ S', Ravn xD bD S' 0 → ∃ c : ℝ, S' = c • S) ∧ ¬Dol xD bD u ∧
    (∃ q : Fin 6 → T, ∀ S r, ¬Ravn xD bD S (q + reak u r)) ∧
    ∀ t : ℝ, let y : Fin 6 → T := ![(0, 0), (1, 0), (1 + cos t, sin t), (0, 1), (1, 1), (1 + cos t, 1 + sin t)]
      ∀ k, ((y (bD k).2).1 - (y (bD k).1).1) ^ 2 + ((y (bD k).2).2 - (y (bD k).1).2) ^ 2 = ((xD (bD k).2).1 - (xD (bD k).1).1) ^ 2 + ((xD (bD k).2).2 - (xD (bD k).1).2) ^ 2 := by
  have q := inv_mul_cancel₀ (sqrt_ne_zero'.2 (show (0 : ℝ) < 2 by norm_num))
  have a : ∃ S : Fin 9 → ℝ, S ≠ 0 ∧ (∀ k, S k ≠ 0 → (bD k).1 ≠ 2 ∧ (bD k).2 ≠ 2 ∧ (bD k).2 ≠ 5) ∧ Ravn xD bD S 0 ∧ ∀ S', Ravn xD bD S' 0 → ∃ c : ℝ, S' = c • S := by
    refine ⟨![1, 0, 1, 0, 1, 1, 0, -√2, -√2], fun h => by simpa using congrFun h 0, fun k => by fin_cases k <;> simp [bD], fun i => ?_, fun S h => ⟨S 0, ?_⟩⟩
    · fin_cases i <;> simp [Fin.sum_univ_succ, prisp, bD, xD, enot, Fin.ext_iff, Prod.ext_iff] <;> norm_num [mul_comm, q]
    have w := sqrt_ne_zero'.2 (show (0 : ℝ) < 2 by norm_num)
    have h0 := h 0; have h1 := h 1; have h2 := h 2; have h3 := h 3; have h5 := h 5
    simp [Fin.sum_univ_succ, prisp, bD, xD, enot, Fin.ext_iff, Prod.ext_iff] at h0 h1 h2 h3 h5
    norm_num at h0 h1 h2 h3 h5
    have e : S 8 * (√2)⁻¹ + S 0 = 0 := by linear_combination h0.1 - h0.2 - h3.2
    have e7 : S 7 = S 0 * -√2 := by linear_combination √2 * h0.1 - S 7 * q
    have e8 : S 8 = S 0 * -√2 := by linear_combination √2 * e - S 8 * q
    funext k; fin_cases k <;> simp [h2.1, h2.2, h5.1, e7, e8]
    exacts [by linear_combination h3.1 - e, by linear_combination h0.2 - h0.1, by linear_combination h1.2 - e]
  have n : ¬Function.Injective (sis xD bD u) := fun h => by
    obtain ⟨S, h1, -, h2, -⟩ := a
    have e : sis xD bD u (S, 0) = -0 := (sis_iff xD bD u (S, 0) 0).1 (by simpa [reak, funext_iff, Ravn] using h2)
    exact h1 (congrArg Prod.fst (h (e.trans (by simp)) : (S, (0 : Fin 3 → ℝ)) = 0))
  refine ⟨by norm_num, by norm_num, a, fun h => n ((dol_bij _ _ _).1 h).1, ?_, fun t k => ?_⟩
  · by_contra! k
    refine n ((LinearMap.injective_iff_surjective_of_finrank_eq_finrank (by rw [dim_T, dim_s]; simp)).2 fun y => ?_)
    obtain ⟨S, r, e⟩ := k (-y)
    exact ⟨(S, r), by simpa using (sis_iff xD bD u (S, r) (-y)).1 e⟩
  · have s := sin_sq_add_cos_sq t
    fin_cases k <;> simp [bD, xD] <;> first | linear_combination s | ring

/-- Povzetek pogoja: 2v = p + r je potreben za enolično rešitev vseh obtežb, a ni zadosten.
trditev: UNI-ULFS-STATKIN/palicja#povzetek-pogoj
besedilo: »Statična določenost: $2v = p + r$ (potreben pogoj)« -/
theorem povzetek_pogoj : (∀ (n p r : ℕ) (x : Fin n → T) (b : Fin p → Fin n × Fin n) (u : Fin r → Fin n × T), Dol x b u → 2 * n = p + r) ∧
    ∃ (x : Fin 6 → T) (b : Fin 9 → Fin 6 × Fin 6) (u : Fin 3 → Fin 6 × T), 2 * 6 = 9 + 3 ∧ ¬Dol x b u :=
  ⟨fun n p r x b u h => by simpa using pogoj h, xD, bD, ![(0, (1, 0)), (0, (0, 1)), (2, (0, 1))], by norm_num, (ni_zadosten _).2.2.2.1⟩
example := povzetek_pogoj.1 3 3 3 _ _ _ uvod_stetje.2.2

/-- Izpeljava pogoja: 2v enačb, p + r neznank; enolična rešljivost pri vsaki obtežbi zahteva enakost.
trditev: UNI-ULFS-STATKIN/palicja#pogoj-izpit
besedilo: »neznanke so $p$ osnih sil in $r$ reakcij. Enolična rešitev zahteva $2v = p + r$.« -/
theorem pogoj_izpit [Fintype V] {x : V → T} {b : P → V × V} {u : R → V × T} (h : ∀ q : V → T, ∃! s : (P → ℝ) × (R → ℝ), sis x b u s = -q) :
    Module.finrank ℝ (V → T) = 2 * Fintype.card V ∧ Module.finrank ℝ ((P → ℝ) × (R → ℝ)) = Fintype.card P + Fintype.card R ∧ 2 * Fintype.card V = Fintype.card P + Fintype.card R :=
  ⟨dim_T, dim_s, pogoj fun q => by simpa only [sis_iff] using h q⟩
example := pogoj_izpit (x := ![((0 : ℝ), (0 : ℝ)), (4, 0), (2, 1.5)]) (b := b3) (u := u3 (0, 1)) fun q => by simpa only [sis_iff] using uvod_stetje.2.2 q

/-- Matrika sistema: stolpec palice vsebuje smerne kosinuse na njenih krajiščih, stolpec reakcije smer reakcije; vrstice so komponente enačb vozlišč. -/
noncomputable def mat (x : V → T) (b : P → V × V) (u : R → V × T) : Matrix (V ⊕ V) (P ⊕ R) ℝ :=
  Matrix.of (Sum.elim (fun i => Sum.elim (fun k => (prisp x (b k) 1 i).1) fun k => if i = (u k).1 then (u k).2.1 else 0)
    fun i => Sum.elim (fun k => (prisp x (b k) 1 i).2) fun k => if i = (u k).1 then (u k).2.2 else 0)
/-- Enačbe vozlišč so A s = −f; paličje je določeno natanko tedaj, ko je A kvadratna (2v = p + r) in ima (pri poljubnem oštevilčenju stolpcev σ) neničelno determinanto. Pri pravem štetju in det A = 0 obstajajo neničelne sile brez obtežbe.
trditev: UNI-ULFS-STATKIN/palicja#matrika
besedilo: »Enačbe vseh vozlišč zapišemo kot linearni sistem $\mathbf{A}\,\mathbf{s} = -\mathbf{f}$: vektor $\mathbf{s}$ vsebuje $p$ osnih sil in $r$ reakcij, $\mathbf{f}$ zunanje sile v vozliščih ($2v$ komponent), matrika $\mathbf{A}$ pa smerne kosinuse palic. Paličje je statično določeno natanko tedaj, ko je $\mathbf{A}$ kvadratna ($2v = p + r$) in obrnljiva ($\det\mathbf{A} \neq 0$). Geometrijska spremenljivost se pokaže kot $\det\mathbf{A} = 0$, čeprav je štetje pravilno.« -/
theorem matrika [Fintype V] (x : V → T) (b : P → V × V) (u : R → V × T) :
    (∀ S r q, Ravn x b S (q + reak u r) ↔ (mat x b u).mulVec (Sum.elim S r) = -Sum.elim (fun i => (q i).1) fun i => (q i).2) ∧
    (Dol x b u → 2 * Fintype.card V = Fintype.card P + Fintype.card R) ∧ ∀ σ : V ⊕ V ≃ P ⊕ R, (Dol x b u ↔ ((mat x b u).submatrix id σ).det ≠ 0) ∧
      (((mat x b u).submatrix id σ).det = 0 → ∃ s : (P → ℝ) × (R → ℝ), s ≠ 0 ∧ Ravn x b s.1 (reak u s.2)) := by
  have p1 : ∀ (k : P) (S : ℝ) i, prisp x (b k) S i = S • prisp x (b k) 1 i := fun k S i => by simp [prisp, smul_add, smul_ite]
  have e : ∀ S r q, Ravn x b S (q + reak u r) ↔ (mat x b u).mulVec (Sum.elim S r) = -Sum.elim (fun i => (q i).1) fun i => (q i).2 := fun S r q => by
    rw [sis_iff x b u (S, r), funext_iff, funext_iff, Sum.forall, ← forall_and]
    refine forall_congr' fun i => Prod.ext_iff.trans (and_congr (Eq.congr ?_ rfl) (Eq.congr ?_ rfl)) <;>
    · simp only [sis, LinearMap.coe_mk, AddHom.coe_mk, reak, mat, Matrix.mulVec, dotProduct, Fintype.sum_sum_type, Matrix.of_apply, Sum.elim_inl, Sum.elim_inr, Prod.fst_add, Prod.snd_add, Prod.fst_sum, Prod.snd_sum]
      congr 1 <;> refine Finset.sum_congr rfl fun k _ => ?_
      · rw [p1, mul_comm]; rfl
      · split_ifs <;> simp [mul_comm]
  have z : ∀ σ : V ⊕ V ≃ P ⊕ R, (∀ s : (P → ℝ) × (R → ℝ), Ravn x b s.1 (reak u s.2) → s = 0) ↔ ((mat x b u).submatrix id σ).det ≠ 0 := fun σ => by
    rw [← not_iff_not, not_not, ← Matrix.exists_mulVec_eq_zero_iff]
    push Not
    have w : ∀ s : (P → ℝ) × (R → ℝ), Ravn x b s.1 (reak u s.2) ↔ (mat x b u).mulVec (Sum.elim s.1 s.2) = 0 := fun s => by
      have := e s.1 s.2 0; rw [zero_add] at this; rw [this]
      refine Eq.congr rfl ?_; funext i; cases i <;> simp
    constructor
    · rintro ⟨s, h1, h2⟩
      refine ⟨Sum.elim s.1 s.2 ∘ σ, fun k => h2 ?_, ?_⟩
      · have k' : Sum.elim s.1 s.2 = 0 := by funext j; simpa using congrFun k (σ.symm j)
        exact Prod.ext (funext fun j => congrFun k' (.inl j)) (funext fun j => congrFun k' (.inr j))
      · rw [Matrix.submatrix_mulVec_equiv, Function.comp_assoc, Equiv.self_comp_symm, Function.comp_id, Function.comp_id, (w s).1 h1]
    · rintro ⟨v, h1, h2⟩
      refine ⟨(fun k => v (σ.symm (.inl k)), fun k => v (σ.symm (.inr k))), (w _).2 ?_, fun k => h1 ?_⟩
      · rw [Matrix.submatrix_mulVec_equiv] at h2
        have : Sum.elim (fun k => v (σ.symm (.inl k))) (fun k => v (σ.symm (.inr k))) = v ∘ σ.symm := by funext j; cases j <;> rfl
        rw [this]; exact h2
      · funext j
        obtain ⟨i, rfl⟩ := σ.symm.surjective j
        rcases i with i | i
        · exact congrFun (congrArg Prod.fst k) i
        · exact congrFun (congrArg Prod.snd k) i
  have c : ∀ _ : V ⊕ V ≃ P ⊕ R, 2 * Fintype.card V = Fintype.card P + Fintype.card R := fun σ => by simpa [two_mul] using Fintype.card_congr σ
  refine ⟨e, pogoj, fun σ => ⟨by rw [dol_iff, z σ]; simp [c σ], fun h => ?_⟩⟩
  by_contra! k
  exact (z σ).1 (fun s hs => by by_contra q; exact k s q hs) h
example := (matrika _ _ _).2.1 uvod_stetje.2.2

/-- Prostorsko paličje: položaji v ℝ³ in enotske smeri palic; enolična rešljivost pri vsaki obtežbi zahteva 3v = p + r.
trditev: UNI-ULFS-STATKIN/palicja#prostorsko
besedilo: »vsako vozlišče da tri enačbe, pogoj je $3v = p + r$« -/
theorem prostorsko [Fintype V] (x : V → EuclideanSpace ℝ (Fin 3)) (b : P → V × V) (u : R → V × EuclideanSpace ℝ (Fin 3))
    (h : ∀ q : V → EuclideanSpace ℝ (Fin 3), ∃! s : (P → ℝ) × (R → ℝ), ∀ i,
      ∑ k, s.1 k • ((if i = (b k).1 then ‖x (b k).2 - x (b k).1‖⁻¹ • (x (b k).2 - x (b k).1) else 0) + if i = (b k).2 then ‖x (b k).1 - x (b k).2‖⁻¹ • (x (b k).1 - x (b k).2) else 0) +
        ∑ k, s.2 k • (if i = (u k).1 then (u k).2 else 0) = -q i) :
    Module.finrank ℝ (V → EuclideanSpace ℝ (Fin 3)) = 3 * Fintype.card V ∧ 3 * Fintype.card V = Fintype.card P + Fintype.card R := by
  have d : Module.finrank ℝ (V → EuclideanSpace ℝ (Fin 3)) = 3 * Fintype.card V := by rw [Module.finrank_pi_fintype]; simp [mul_comm]
  let L : ((P → ℝ) × (R → ℝ)) →ₗ[ℝ] (V → EuclideanSpace ℝ (Fin 3)) :=
    { toFun := fun s i => ∑ k, s.1 k • ((if i = (b k).1 then ‖x (b k).2 - x (b k).1‖⁻¹ • (x (b k).2 - x (b k).1) else 0) + if i = (b k).2 then ‖x (b k).1 - x (b k).2‖⁻¹ • (x (b k).1 - x (b k).2) else 0) +
        ∑ k, s.2 k • (if i = (u k).1 then (u k).2 else 0)
      map_add' := fun s t => by funext i; simp only [Prod.fst_add, Prod.snd_add, Pi.add_apply, add_smul, Finset.sum_add_distrib]; abel
      map_smul' := fun m s => by funext i; simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, RingHom.id_apply, smul_add, Finset.smul_sum, smul_eq_mul, mul_smul] }
  have j : Function.Bijective L := by
    rw [Function.bijective_iff_existsUnique]
    intro y
    simpa [L, funext_iff] using h (-y)
  have := (LinearEquiv.ofBijective _ j).finrank_eq
  rw [d, dim_s] at this
  exact ⟨d, this.symm⟩
example := prostorsko (V := Fin 1) (P := Fin 0) (R := Fin 3) 0 (![]) (fun k => (0, EuclideanSpace.single k 1)) fun q => by
  refine ⟨(0, fun k => -q 0 k), fun i => ?_, fun s h => Prod.ext (Subsingleton.elim _ _) (funext fun k => ?_)⟩
  · rw [Subsingleton.elim i 0]; ext j; fin_cases j <;> simp [Fin.sum_univ_three]
  · have := congrArg (fun v => v k) (h 0); fin_cases k <;> simpa [Fin.sum_univ_three] using this
/-! Prattovo paličje: vozlišča in palice -/
/-- Oznake vozlišč: L0, …, L4 spodaj, U1, U2, U3 zgoraj. -/
abbrev L0 : Fin 8 := 0
@[inherit_doc L0] abbrev L1 : Fin 8 := 1
@[inherit_doc L0] abbrev L2 : Fin 8 := 2
@[inherit_doc L0] abbrev L3 : Fin 8 := 3
@[inherit_doc L0] abbrev L4 : Fin 8 := 4
@[inherit_doc L0] abbrev U1 : Fin 8 := 5
@[inherit_doc L0] abbrev U2 : Fin 8 := 6
@[inherit_doc L0] abbrev U3 : Fin 8 := 7
/-- Koordinate vozlišč. -/
noncomputable def xP : Fin 8 → T := ![(0, 0), (3, 0), (6, 0), (9, 0), (12, 0), (3, 4), (6, 4), (9, 4)]
/-- Palice; ime palice ij je zaporedna številka palice med vozliščema i in j. -/
def bP : Fin 13 → Fin 8 × Fin 8 :=
  ![(L0, L1), (L1, L2), (L2, L3), (L3, L4), (U1, U2), (U2, U3), (L0, U1), (U3, L4), (U1, L1), (U2, L2), (U3, L3), (U1, L2), (U3, L2)]
@[inherit_doc bP] abbrev l0l1 : Fin 13 := 0
@[inherit_doc bP] abbrev l1l2 : Fin 13 := 1
@[inherit_doc bP] abbrev l2l3 : Fin 13 := 2
@[inherit_doc bP] abbrev l3l4 : Fin 13 := 3
@[inherit_doc bP] abbrev u1u2 : Fin 13 := 4
@[inherit_doc bP] abbrev u2u3 : Fin 13 := 5
@[inherit_doc bP] abbrev l0u1 : Fin 13 := 6
@[inherit_doc bP] abbrev u3l4 : Fin 13 := 7
@[inherit_doc bP] abbrev u1l1 : Fin 13 := 8
@[inherit_doc bP] abbrev u2l2 : Fin 13 := 9
@[inherit_doc bP] abbrev u3l3 : Fin 13 := 10
@[inherit_doc bP] abbrev u1l2 : Fin 13 := 11
@[inherit_doc bP] abbrev u3l2 : Fin 13 := 12
/-- Podpori: L0 nepomična (reakciji v smereh x in y), L4 pomična (v smeri y). -/
def pP : Fin 3 → Fin 8 × T := ![(L0, (1, 0)), (L0, (0, 1)), (L4, (0, 1))]
/-- Prattovo paličje v ravnotežju pod obtežbo q z reakcijami Ax, Ay (L0) in B (L4). -/
def Pratt (q : Fin 8 → T) (Ax Ay B : ℝ) (S : Fin 13 → ℝ) : Prop := Ravn xP bP S (q + reak pP ![Ax, Ay, B])
/-- pomozno -/
theorem pratt_en (q : Fin 8 → T) (Ax Ay B : ℝ) (S : Fin 13 → ℝ) : Pratt q Ax Ay B S ↔
    (S 0 + 3 / 5 * S 6 + (q 0).1 + Ax = 0 ∧ 4 / 5 * S 6 + (q 0).2 + Ay = 0) ∧ (-S 0 + S 1 + (q 1).1 = 0 ∧ S 8 + (q 1).2 = 0) ∧
    (-S 1 + S 2 - 3 / 5 * S 11 + 3 / 5 * S 12 + (q 2).1 = 0 ∧ S 9 + 4 / 5 * S 11 + 4 / 5 * S 12 + (q 2).2 = 0) ∧
    (-S 2 + S 3 + (q 3).1 = 0 ∧ S 10 + (q 3).2 = 0) ∧ (-S 3 - 3 / 5 * S 7 + (q 4).1 = 0 ∧ 4 / 5 * S 7 + (q 4).2 + B = 0) ∧
    (S 4 - 3 / 5 * S 6 + 3 / 5 * S 11 + (q 5).1 = 0 ∧ -(4 / 5 * S 6) - S 8 - 4 / 5 * S 11 + (q 5).2 = 0) ∧
    (-S 4 + S 5 + (q 6).1 = 0 ∧ -S 9 + (q 6).2 = 0) ∧ (-S 5 + 3 / 5 * S 7 - 3 / 5 * S 12 + (q 7).1 = 0 ∧ -(4 / 5 * S 7) - S 10 - 4 / 5 * S 12 + (q 7).2 = 0) := by
  have e : ∀ i : Fin 8, (∑ k, prisp xP (bP k) (S k) i + (q + reak pP ![Ax, Ay, B]) i = 0) ↔
      (∑ k, prisp xP (bP k) (S k) i + (q + reak pP ![Ax, Ay, B]) i).1 = 0 ∧ (∑ k, prisp xP (bP k) (S k) i + (q + reak pP ![Ax, Ay, B]) i).2 = 0 := fun i => Prod.ext_iff
  rw [Pratt, Ravn, forall_congr' e]
  simp only [Fin.forall_fin_succ, Fin.sum_univ_succ, IsEmpty.forall_iff, and_true]
  refine and_congr ?_ (and_congr ?_ (and_congr ?_ (and_congr ?_ (and_congr ?_ (and_congr ?_ (and_congr ?_ ?_)))))) <;>
    · simp [prisp, bP, xP, enot, reak, pP, Fin.sum_univ_succ, Fin.ext_iff, L0, L1, L2, L3, L4, U1, U2, U3]
      try norm_num
      all_goals (constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨by linear_combination h1, by linear_combination h2⟩)

/-! ## Trikotnik ABC z enostavno podporo -/

/-- Trikotnik A(0; 0), B(c; 0), C(m; h) v ravnotežju pod obtežbo q; A nepomična (Ax, Ay), B pomična (B navpično); S = (AB, AC, BC). -/
def Trik (c m h : ℝ) (q : Fin 3 → T) (Ax Ay B : ℝ) (S : Fin 3 → ℝ) : Prop := Ravn ![(0, 0), (c, 0), (m, h)] b3 S (q + reak (u3 (0, 1)) ![Ax, Ay, B])
/-- pomozno -/
theorem trik_en {c m h l l' : ℝ} (hc : 0 < c) (hl : 0 < l) (hl' : 0 < l') (e : m ^ 2 + h ^ 2 = l ^ 2) (e' : (m - c) ^ 2 + h ^ 2 = l' ^ 2) (q : Fin 3 → T) (Ax Ay B : ℝ) (S : Fin 3 → ℝ) :
    Trik c m h q Ax Ay B S ↔ (S 0 + m / l * S 1 + (q 0).1 + Ax = 0 ∧ h / l * S 1 + (q 0).2 + Ay = 0) ∧ (-S 0 + (m - c) / l' * S 2 + (q 1).1 = 0 ∧ h / l' * S 2 + (q 1).2 + B = 0) ∧
      (-(m / l) * S 1 - (m - c) / l' * S 2 + (q 2).1 = 0 ∧ -(h / l) * S 1 - h / l' * S 2 + (q 2).2 = 0) := by
  have a1 : enot (0, 0) (c, 0) = (1, 0) := by rw [enot_d hc (by simp)]; simp [hc.ne']
  have a2 : enot (0, 0) (m, h) = (m / l, h / l) := by rw [enot_d hl (by simpa using e)]; simp
  have a3 : enot (c, 0) (m, h) = ((m - c) / l', h / l') := by rw [enot_d hl' (by simpa using e')]; simp
  have b1 := enot_neg (0, 0) (c, 0); have b2 := enot_neg (0, 0) (m, h); have b3' := enot_neg (c, 0) (m, h)
  rw [a1] at b1; rw [a2] at b2; rw [a3] at b3'
  rw [Trik, Ravn, Fin.forall_fin_succ, Fin.forall_fin_succ, Fin.forall_fin_one]
  refine and_congr ?_ (and_congr ?_ ?_) <;>
  · simp [Fin.sum_univ_three, prisp, b3, u3, reak, a1, a2, a3, b1, b2, b3', Prod.ext_iff]
    constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨by linear_combination h1, by linear_combination h2⟩

/-- pomozno – Uvodni primer: bremenu 10 kN v C ustrezajo natanko te reakcije in sile. -/
theorem uvod (Ax Ay B : ℝ) (S : Fin 3 → ℝ) : Trik 4 2 1.5 ![0, 0, (0, -10)] Ax Ay B S ↔ Ax = 0 ∧ Ay = 5 ∧ B = 5 ∧ S 0 = 20 / 3 ∧ S 1 = -25 / 3 ∧ S 2 = -25 / 3 := by
  rw [trik_en (l := 2.5) (l' := 2.5) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)]
  simp; norm_num
  constructor
  · rintro ⟨⟨a, b⟩, ⟨c, d⟩, e, f⟩; have s1 : S 1 = -2.5 * (10 / 3) := by linarith only [a, b, c, d, e, f]
    have s2 : S 2 = -2.5 * (10 / 3) := by linarith only [f, s1]
    exact ⟨by linarith only [a, c, s1, s2], by linarith only [b, s1], by linarith only [d, s2], by linarith only [c, s2], by linarith only [s1], by linarith only [s2]⟩
  · rintro ⟨rfl, rfl, rfl, a, b, c⟩; rw [a, b, c]; norm_num
/-- Reakciji sta po 5 kN, vodoravne ni.
trditev: UNI-ULFS-STATKIN/palicja#uvod-reakcije
besedilo: »Obtežba je simetrična: $A_y = B = 5\,\mathrm{kN}$, $A_x = 0$.« -/
theorem uvod_reakcije {Ax Ay B : ℝ} {S : Fin 3 → ℝ} (h : Trik 4 2 1.5 ![0, 0, (0, -10)] Ax Ay B S) : Ay = B ∧ Ay = 5 ∧ Ax = 0 := by
  obtain ⟨a, b, c, -⟩ := (uvod _ _ _ _).1 h; exact ⟨by rw [b, c], b, a⟩
example := uvod_reakcije ((uvod 0 5 5 ![20 / 3, -25 / 3, -25 / 3]).2 (by simp))
/-- Vozlišče A: navpična in vodoravna enačba ter sili AC in AB.
trditev: UNI-ULFS-STATKIN/palicja#uvod-vozlisce
besedilo: »Navpično: $5 + 0{,}6\,S_{AC} = 0$, torej $S_{AC} \approx -8{,}33\,\mathrm{kN}$. Vodoravno: $S_{AB} + 0{,}8\,S_{AC} = 0$, torej $S_{AB} \approx 6{,}67\,\mathrm{kN}$.« -/
theorem uvod_vozlisce {Ax Ay B : ℝ} {S : Fin 3 → ℝ} (h : Trik 4 2 1.5 ![0, 0, (0, -10)] Ax Ay B S) :
    5 + 0.6 * S 1 = 0 ∧ |S 1 - -8.33| < 0.005 ∧ S 0 + 0.8 * S 1 = 0 ∧ |S 0 - 6.67| < 0.005 := by
  obtain ⟨-, -, -, a, b, -⟩ := (uvod _ _ _ _).1 h; rw [a, b]; norm_num [abs_lt]
example := uvod_vozlisce ((uvod 0 5 5 ![20 / 3, -25 / 3, -25 / 3]).2 (by simp))
/-- AB je v nategu (vozlišče A vleče proti B), AC v tlaku (potiska A stran od C).
trditev: UNI-ULFS-STATKIN/palicja#uvod-predznaka
besedilo: »$S_{AB} > 0$: spodnja palica je napeta (nateg), drži nogi trikotnika skupaj. $S_{AC} < 0$: poševna palica je stisnjena (tlak).« -/
theorem uvod_predznaka {Ax Ay B : ℝ} {S : Fin 3 → ℝ} (h : Trik 4 2 1.5 ![0, 0, (0, -10)] Ax Ay B S) :
    (0 < S 0 ∧ 0 < (S 0 • enot (0, 0) (4, 0)).1) ∧ S 1 < 0 ∧ (S 1 • enot (0, 0) (2, 1.5)).2 < 0 := by
  obtain ⟨-, -, -, a, b, -⟩ := (uvod _ _ _ _).1 h
  rw [a, b, enot_d (l := 4) (by norm_num) (by norm_num), enot_d (l := 2.5) (by norm_num) (by norm_num)]; norm_num
example := uvod_predznaka ((uvod 0 5 5 ![20 / 3, -25 / 3, -25 / 3]).2 (by simp))

/-- pomozno – Primer 4. -/
theorem streha (Ax Ay B : ℝ) (S : Fin 3 → ℝ) : Trik 6 3 4 ![0, 0, (4, -12)] Ax Ay B S ↔ Ax = -4 ∧ Ay = 10 / 3 ∧ B = 52 / 6 ∧ S 0 = 6.5 ∧ S 1 = -25 / 6 ∧ S 2 = -65 / 6 := by
  rw [trik_en (l := 5) (l' := 5) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)]
  simp; norm_num
  constructor
  · rintro ⟨⟨a, b⟩, ⟨c, d⟩, e, f⟩; have s1 : S 1 = -2.5 * (5 / 3) := by linarith only [a, b, c, d, e, f]
    have s2 : S 2 = -2.5 * (13 / 3) := by linarith only [f, s1]
    exact ⟨by linarith only [a, c, s1, s2], by linarith only [b, s1], by linarith only [d, s2], by linarith only [c, s2], by linarith only [s1], by linarith only [s2]⟩
  · rintro ⟨rfl, rfl, rfl, a, b, c⟩; rw [a, b, c]; norm_num
/-- pomozno -/
theorem streha_ob : Trik 6 3 4 ![0, 0, (4, -12)] (-4) (10 / 3) (52 / 6) ![6.5, -25 / 6, -65 / 6] := (streha _ _ _ _).2 (by simp)
/-- Za poljubno silo F v C: B iz momentov okoli A, nato vozlišči B in A dasta vse tri sile palic.
trditev: UNI-ULFS-STATKIN/palicja#formula-trikotnik
besedilo: »reakcije iz $\sum M_A = 0$; vozlišči $B$ in $A$: $\sum F_x = 0$, $\sum F_y = 0$« -/
theorem formula_trikotnik {F : T} {Ax Ay B : ℝ} {S : Fin 3 → ℝ} (h : Trik 6 3 4 ![0, 0, F] Ax Ay B S) :
    6 * B + mom (3, 4) F = 0 ∧ S 2 = -B / 0.8 ∧ S 0 = -0.6 * S 2 ∧ S 1 = -Ay / 0.8 ∧ S 0 + 0.6 * S 1 + Ax = 0 := by
  rw [trik_en (l := 5) (l' := 5) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)] at h
  simp at h; norm_num at h
  obtain ⟨⟨a, b⟩, ⟨c, d⟩, e, f⟩ := h
  refine ⟨?_, (eq_div_iff (by norm_num)).2 ?_, ?_, (eq_div_iff (by norm_num)).2 ?_, ?_⟩ <;> try simp only [mom]
  all_goals linarith only [a, b, c, d, e, f]
example := formula_trikotnik streha_ob
/-- Reakcije strešnega trikotnika.
trditev: UNI-ULFS-STATKIN/palicja#streha-reakcije
besedilo: »$6\,B - 12 \cdot 3 - 4{,}0 \cdot 4 = 0$, torej $B = 52/6\,\mathrm{kN} \approx 8{,}67\,\mathrm{kN}$; $A_y = 12 - 8{,}67 \approx 3{,}33\,\mathrm{kN}$; $A_x = -4{,}0\,\mathrm{kN}$.« -/
theorem streha_reakcije {Ax Ay B : ℝ} {S : Fin 3 → ℝ} (h : Trik 6 3 4 ![0, 0, (4, -12)] Ax Ay B S) :
    6 * B - 12 * 3 - 4 * 4 = 0 ∧ B = 52 / 6 ∧ |B - 8.67| < 0.005 ∧ Ay = 12 - B ∧ |Ay - 3.33| < 0.005 ∧ |12 - 8.67 - 3.33| < (0.005 : ℝ) ∧ Ax = -4 := by
  obtain ⟨rfl, rfl, rfl, -⟩ := (streha _ _ _ _).1 h; norm_num [abs_lt]
example := streha_reakcije streha_ob
/-- Vozlišče B (z natančno reakcijo B): sili BC in AB.
trditev: UNI-ULFS-STATKIN/palicja#streha-b
besedilo: »smer proti $C$ je $(-3; 4)/5 = (-0{,}6; 0{,}8)$. Navpično: $8{,}67 + 0{,}8\,S_{BC} = 0$, torej $S_{BC} \approx -10{,}83\,\mathrm{kN}$. Vodoravno: $-S_{AB} - 0{,}6\,S_{BC} = 0$, torej $S_{AB} = 6{,}5\,\mathrm{kN}$.« -/
theorem streha_b {Ax Ay B : ℝ} {S : Fin 3 → ℝ} (h : Trik 6 3 4 ![0, 0, (4, -12)] Ax Ay B S) :
    enot (6, 0) (3, 4) = (-0.6, 0.8) ∧ B + 0.8 * S 2 = 0 ∧ |S 2 - -10.83| < 0.005 ∧ -S 0 - 0.6 * S 2 = 0 ∧ S 0 = 6.5 := by
  obtain ⟨-, -, a, b, -, c⟩ := (streha _ _ _ _).1 h
  rw [a, b, c, enot_d (l := 5) (by norm_num) (by norm_num)]; norm_num [abs_lt]
example := streha_b streha_ob
/-- Vozlišče A: sila AC in preizkus z vodoravno enačbo; BC je stisnjena več kot dvakrat bolj kot AC.
trditev: UNI-ULFS-STATKIN/palicja#streha-a
besedilo: »Smer $A \to C$ je $(0{,}6; 0{,}8)$. Navpično: $3{,}33 + 0{,}8\,S_{AC} = 0$, torej $S_{AC} \approx -4{,}17\,\mathrm{kN}$ (tlak). Vodoravno: $-4{,}0 + 6{,}5 + 0{,}6 \cdot (-4{,}17) \approx 0$. ✓ Zaradi vetra je palica na zavetrni strani ($BC$) stisnjena več kot dvakrat bolj kot $AC$.« -/
theorem streha_a {Ax Ay B : ℝ} {S : Fin 3 → ℝ} (h : Trik 6 3 4 ![0, 0, (4, -12)] Ax Ay B S) :
    enot (0, 0) (3, 4) = (0.6, 0.8) ∧ Ay + 0.8 * S 1 = 0 ∧ |S 1 - -4.17| < 0.005 ∧ Ax + S 0 + 0.6 * S 1 = 0 ∧ |-4 + 6.5 + 0.6 * (-4.17)| < (0.005 : ℝ) ∧ S 1 < 0 ∧ 2 * |S 1| < |S 2| := by
  obtain ⟨a, d, -, b, e, c⟩ := (streha _ _ _ _).1 h
  rw [a, b, c, d, e, enot_d (l := 5) (by norm_num) (by norm_num)]; norm_num [abs_lt, abs_of_neg]
example := streha_a streha_ob

/-! ## Stenska konzola -/

/-- Konzola: A(0; 0) in B(0; −h) na steni (reakciji G, H), C(l; 0) z bremenom W; S = (AC, BC). -/
def Konz (l h W : ℝ) (G H : T) (S : Fin 2 → ℝ) : Prop := Ravn ![(0, 0), (0, -h), (l, 0)] (![(0, 2), (1, 2)] : Fin 2 → Fin 3 × Fin 3) S ![G, H, (0, -W)]
/-- pomozno -/
theorem konz_en {l h d : ℝ} (hl : 0 < l) (hd : 0 < d) (e : l ^ 2 + h ^ 2 = d ^ 2) (W : ℝ) (G H : T) (S : Fin 2 → ℝ) :
    Konz l h W G H S ↔ G = (-S 0, 0) ∧ H = (-(l / d * S 1), -(h / d * S 1)) ∧ -S 0 - l / d * S 1 = 0 ∧ -W - h / d * S 1 = 0 := by
  have a1 : enot (0, 0) (l, 0) = (1, 0) := by rw [enot_d hl (by simp)]; simp [hl.ne']
  have a2 : enot (0, -h) (l, 0) = (l / d, h / d) := by rw [enot_d hd (by simpa using e)]; simp
  have b1 := enot_neg (0, 0) (l, 0); have b2 := enot_neg (0, -h) (l, 0)
  rw [a1] at b1; rw [a2] at b2
  rw [Konz, Ravn, Fin.forall_fin_succ, Fin.forall_fin_succ, Fin.forall_fin_one]
  refine and_congr ?_ (and_congr ?_ ?_) <;> simp [Fin.sum_univ_two, prisp, a1, a2, b1, b2, Prod.ext_iff]
  · intro _; constructor <;> intro _ <;> linarith
  all_goals
    constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨by linear_combination h1, by linear_combination h2⟩
/-- pomozno – Tabla 6 kN, h = 1,5 m, l = 2 m. -/
theorem tabla (G H : T) (S : Fin 2 → ℝ) : Konz 2 1.5 6 G H S ↔ G = (-8, 0) ∧ H = (8, 6) ∧ S 0 = 8 ∧ S 1 = -10 := by
  rw [konz_en (d := 2.5) (by norm_num) (by norm_num) (by norm_num)]
  constructor
  · rintro ⟨a, b, c, d⟩
    have h1 : S 1 = -10 := by norm_num at d; linarith
    have h0 : S 0 = 8 := by rw [h1] at c; norm_num at c; linarith
    rw [a, b, h0, h1]; norm_num
  · rintro ⟨rfl, rfl, a, b⟩; rw [a, b]; norm_num
/-- Smeri palic od C in dolžina BC.
trditev: UNI-ULFS-STATKIN/palicja#konzola-smeri
besedilo: »proti $A$ je $(-1; 0)$; proti $B$ je $(-2{,}0; -1{,}5)/2{,}5 = (-0{,}8; -0{,}6)$, ker je $l_{BC} = \sqrt{2{,}0^2 + 1{,}5^2}\,\mathrm{m} = 2{,}5\,\mathrm{m}$.« -/
theorem konzola_smeri : enot (2, 0) (0, 0) = (-1, 0) ∧ enot (2, 0) (0, -1.5) = (-2 / 2.5, -1.5 / 2.5) ∧ enot (2, 0) (0, -1.5) = (-0.8, -0.6) ∧ √(2 ^ 2 + 1.5 ^ 2) = 2.5 := by
  refine ⟨?_, ?_, ?_, by rw [show (2 : ℝ) ^ 2 + 1.5 ^ 2 = 2.5 ^ 2 by norm_num, sqrt_sq (by norm_num)]⟩
  · rw [enot_d (l := 2) (by norm_num) (by norm_num)]; norm_num
  all_goals rw [enot_d (l := 2.5) (by norm_num) (by norm_num)]; norm_num
/-- Navpična enačba v C.
trditev: UNI-ULFS-STATKIN/palicja#konzola-bc
besedilo: »$-6{,}0 - 0{,}6\,S_{BC} = 0$, torej $S_{BC} = -10\,\mathrm{kN}$.« -/
theorem konzola_bc {G H : T} {S : Fin 2 → ℝ} (h : Konz 2 1.5 6 G H S) : -6 - 0.6 * S 1 = 0 ∧ S 1 = -10 := by
  obtain ⟨-, -, -, a⟩ := (tabla _ _ _).1 h; rw [a]; norm_num
example := konzola_bc ((tabla (-8, 0) (8, 6) ![8, -10]).2 (by simp))
/-- Vodoravna enačba v C.
trditev: UNI-ULFS-STATKIN/palicja#konzola-ac
besedilo: »$-S_{AC} - 0{,}8\,S_{BC} = 0$, torej $S_{AC} = -0{,}8 \cdot (-10)\,\mathrm{kN} = 8{,}0\,\mathrm{kN}$.« -/
theorem konzola_ac {G H : T} {S : Fin 2 → ℝ} (h : Konz 2 1.5 6 G H S) : -S 0 - 0.8 * S 1 = 0 ∧ S 0 = -0.8 * -10 ∧ S 0 = 8 := by
  obtain ⟨-, -, a, b⟩ := (tabla _ _ _).1 h; rw [a, b]; norm_num
example := konzola_ac ((tabla (-8, 0) (8, 6) ![8, -10]).2 (by simp))
/-- Zgornja palica je v nategu, spodnja v tlaku; obe sili sta večji od teže 6 kN.
trditev: UNI-ULFS-STATKIN/palicja#konzola-odgovor
besedilo: »zgornja palica je napeta z $8{,}0\,\mathrm{kN}$ (vleče vozlišče k steni), spodnja je stisnjena z $10\,\mathrm{kN}$ (potiska vozlišče stran od stene). Obe sili sta večji od teže table« -/
theorem konzola_odgovor {G H : T} {S : Fin 2 → ℝ} (h : Konz 2 1.5 6 G H S) : S 0 = 8 ∧ S 1 = -10 ∧ 0 < S 0 ∧ S 1 < 0 ∧ 6 < |S 0| ∧ 6 < |S 1| := by
  obtain ⟨-, -, a, b⟩ := (tabla _ _ _).1 h; rw [a, b]; norm_num
example := konzola_odgovor ((tabla (-8, 0) (8, 6) ![8, -10]).2 (by simp))
/-- Konzola z bremenom 9 kN in sin β = h/d = 0,6: sila v poševni palici.
trditev: UNI-ULFS-STATKIN/palicja#kviz-konzola
besedilo: »Navpično: $0{,}6\,|S| = 9{,}0\,\mathrm{kN}$, torej $|S| = 15\,\mathrm{kN}$. Spodnja palica potiska vozlišče stran od stene, zato je tlačena.« -/
theorem kviz_konzola {l h d : ℝ} (hl : 0 < l) (hd : 0 < d) (e : l ^ 2 + h ^ 2 = d ^ 2) (s : h / d = 0.6) {G H : T} {S : Fin 2 → ℝ} (k : Konz l h 9 G H S) :
    0.6 * |S 1| = 9 ∧ |S 1| = 15 ∧ S 1 < 0 := by
  obtain ⟨-, -, -, a⟩ := (konz_en hl hd e _ _ _ _).1 k
  rw [s] at a
  have b : S 1 = -15 := by linarith
  rw [b]; norm_num
/-- pomozno -/
theorem konz9 : Konz 4 3 9 (-12, 0) (12, 9) ![12, -15] := (konz_en (d := 5) (by norm_num) (by norm_num) (by norm_num) _ _ _ _).2 (by norm_num)
example := kviz_konzola (d := 5) (by norm_num) (by norm_num) (by norm_num) (by norm_num) konz9
/-- Napačna 5,4: breme pomnoženo s sin β; takšna sila ne uravnoteži vozlišča (navpična komponenta mora biti 9).
trditev: UNI-ULFS-STATKIN/palicja#kviz-pomnozil
besedilo: »Breme si pomnožil s $\sin\beta$, namesto da bi ga delil: navpična komponenta palice mora biti enaka bremenu.« -/
theorem kviz_pomnozil {l h d : ℝ} (hl : 0 < l) (hd : 0 < d) (e : l ^ 2 + h ^ 2 = d ^ 2) (s : h / d = 0.6) {G H : T} {S : Fin 2 → ℝ} (k : Konz l h 9 G H S) :
    9 * 0.6 = (5.4 : ℝ) ∧ |h / d * S 1| = 9 ∧ |S 1| = 9 / 0.6 ∧ |S 1| ≠ 5.4 := by
  obtain ⟨a, b, -⟩ := kviz_konzola hl hd e s k
  rw [s, abs_mul, b]; norm_num
example := kviz_pomnozil (d := 5) (by norm_num) (by norm_num) (by norm_num) (by norm_num) konz9
/-- Napačna 12 (nateg) je sila zgornje palice.
trditev: UNI-ULFS-STATKIN/palicja#kviz-vodoravna
besedilo: »$12\,\mathrm{kN}$ je sila v zgornji, vodoravni palici ($9{,}0 \cdot 0{,}8/0{,}6$). Spodnja palica je stisnjena.« -/
theorem kviz_vodoravna {l h d : ℝ} (hl : 0 < l) (hd : 0 < d) (e : l ^ 2 + h ^ 2 = d ^ 2) (s : h / d = 0.6) {G H : T} {S : Fin 2 → ℝ} (k : Konz l h 9 G H S) :
    S 0 = 12 ∧ 9 * 0.8 / 0.6 = (12 : ℝ) ∧ S 1 < 0 ∧ |S 1| ≠ 12 := by
  obtain ⟨-, b, n⟩ := kviz_konzola hl hd e s k
  obtain ⟨-, -, a, -⟩ := (konz_en hl hd e _ _ _ _).1 k
  have c : l / d = 0.8 := by
    have q : (l / d) ^ 2 + (h / d) ^ 2 = 1 := by rw [div_pow, div_pow, ← add_div, e, div_self (by positivity)]
    rw [s] at q
    have p : 0 < l / d := by positivity
    nlinarith
  rw [abs_of_neg n] at b
  rw [c] at a
  exact ⟨by linarith, by norm_num, n, by rw [abs_of_neg n, b]; norm_num⟩
example := kviz_vodoravna (d := 5) (by norm_num) (by norm_num) (by norm_num) (by norm_num) konz9

/-! ## Prattovo paličje -/

/-- pomozno – Levi del {L0, L1, U1} prereza skozi drugo polje je v ravnotežju pod zunanjimi silami in silami palic L1L2, U1U2, U1L2 (stran od dela); momenti okoli poljubne točke O. -/
theorem levi {q : Fin 8 → T} {Ax Ay B : ℝ} {S : Fin 13 → ℝ} (h : Pratt q Ax Ay B S) (O : T) :
    ((q L0).1 + (q L1).1 + (q U1).1 + Ax + S l1l2 + S u1u2 + 3 / 5 * S u1l2 = 0 ∧ (q L0).2 + (q L1).2 + (q U1).2 + Ay - 4 / 5 * S u1l2 = 0) ∧
    mom ((0, 0) - O) (q L0 + (Ax, Ay)) + mom ((3, 0) - O) (q L1) + mom ((3, 4) - O) (q U1) + mom ((3, 0) - O) (S l1l2, 0) + mom ((3, 4) - O) (S u1u2, 0) +
      mom ((3, 4) - O) (3 / 5 * S u1l2, -4 / 5 * S u1l2) = 0 := by
  obtain ⟨⟨a, b⟩, ⟨c, d⟩, -, -, -, ⟨e, f⟩, -⟩ := (pratt_en _ _ _ _ _).1 h
  refine ⟨⟨by linarith, by linarith⟩, ?_⟩
  simp only [mom, Prod.fst_sub, Prod.snd_sub, Prod.fst_add, Prod.snd_add]
  linear_combination (O.2) * (a + c + e) - O.1 * (b + d + f) - 4 * e + 3 * (d + f)
/-- Reakcije pri poljubni obtežbi: momenti okoli L0 dajo B, vsoti komponent Ay in Ax; moment sile je x F_y − y F_x.
trditev: UNI-ULFS-STATKIN/palicja#formula-prerez
besedilo: »reakcije: $\sum M_{L_0} = 0$, $\sum F_x = 0$, $\sum F_y = 0$« -/
theorem formula_prerez {q : Fin 8 → T} {Ax Ay B : ℝ} {S : Fin 13 → ℝ} (h : Pratt q Ax Ay B S) :
    12 * B + ∑ i, ((xP i).1 * (q i).2 - (xP i).2 * (q i).1) = 0 ∧ Ax + ∑ i, (q i).1 = 0 ∧ Ay + B + ∑ i, (q i).2 = 0 := by
  obtain ⟨⟨a, b⟩, ⟨c, d⟩, ⟨e, f⟩, ⟨g, i⟩, ⟨j, k⟩, ⟨l, m⟩, ⟨n, o⟩, p, r⟩ := (pratt_en _ _ _ _ _).1 h
  simp only [Fin.sum_univ_eight, xP]
  simp only [Matrix.cons_val]
  exact ⟨by linear_combination 3 * d + 6 * f + 9 * i + 12 * k + 3 * m + 6 * o + 9 * r - 4 * (l + n + p), by linear_combination a + c + e + g + j + l + n + p, by linear_combination b + d + f + i + k + m + o + r⟩
/-- Prattovo paličje je statično določeno: 16 = 13 + 3 in pri vsaki obtežbi je rešitev ena sama. Palic je 4 + 2 + 2 + 3 + 2.
trditev: UNI-ULFS-STATKIN/palicja#pratt-stetje
besedilo: »$v = 8$, $p = 4 + 2 + 2 + 3 + 2 = 13$, $r = 3$; $2 \cdot 8 = 16 = 13 + 3$. ✓ Paličje je sestavljeno iz trikotnikov, zato je togo.« -/
theorem pratt_stetje : Fintype.card (Fin 8) = 8 ∧ Fintype.card (Fin 13) = 4 + 2 + 2 + 3 + 2 ∧ 2 * 8 = 16 ∧ 16 = 13 + 3 ∧ Dol xP bP pP := by
  refine ⟨rfl, rfl, rfl, rfl, (dol_iff _ _ _).2 ⟨rfl, fun s hs => ?_⟩⟩
  have e : ![s.2 0, s.2 1, s.2 2] = s.2 := by funext i; fin_cases i <;> rfl
  have h : Pratt 0 (s.2 0) (s.2 1) (s.2 2) s.1 := by rw [Pratt, e, zero_add]; exact hs
  obtain ⟨⟨a, b⟩, ⟨c, d⟩, ⟨e, f⟩, ⟨g, i⟩, ⟨j, k⟩, ⟨l, m⟩, ⟨n, o⟩, p, r⟩ := (pratt_en _ _ _ _ _).1 h
  simp only [Pi.zero_apply, Prod.fst_zero, Prod.snd_zero] at *
  have h6 : s.1 6 = 0 := by linarith only [n, l, p, m, r, f, o, d, i]
  have h11 : s.1 11 = 0 := by linarith only [m, d, h6]
  have h12 : s.1 12 = 0 := by linarith only [f, o, h11]
  have h7 : s.1 7 = 0 := by linarith only [r, i, h12]
  have h3 : s.1 3 = 0 := by linarith only [j, h7]
  have h2 : s.1 2 = 0 := by linarith only [g, h3]
  have h1 : s.1 1 = 0 := by linarith only [e, h2, h11, h12]
  have h0 : s.1 0 = 0 := by linarith only [c, h1]
  have h4 : s.1 4 = 0 := by linarith only [l, h6, h11]
  have h5 : s.1 5 = 0 := by linarith only [n, h4]
  have r0 : s.2 0 = 0 := by linarith only [a, h0, h6]
  have r1 : s.2 1 = 0 := by linarith only [b, h6]
  have r2 : s.2 2 = 0 := by linarith only [k, h7]
  rw [add_zero] at d o i
  refine Prod.ext (funext fun k => ?_) (funext fun k => ?_) <;> fin_cases k
  exacts [h0, h1, h2, h3, h4, h5, h6, h7, d, neg_eq_zero.1 o, i, h11, h12, r0, r1, r2]
/-- Pravilo treh palic v tem paličju: vertikala nosi le breme svojega vozlišča; brez bremena v U2 je U2L2 ničelna, brez bremena v L1 oziroma L3 pa U1L1 oziroma U3L3.
trditev: UNI-ULFS-STATKIN/palicja#formula-pratt
besedilo: »pravilo treh palic za ničelno palico« -/
theorem formula_pratt {q : Fin 8 → T} {Ax Ay B : ℝ} {S : Fin 13 → ℝ} (h : Pratt q Ax Ay B S) :
    (q U2 = 0 → S u2l2 = 0 ∧ S u1u2 = S u2u3) ∧ (q L1 = 0 → S u1l1 = 0 ∧ S l0l1 = S l1l2) ∧ (q L3 = 0 → S u3l3 = 0 ∧ S l2l3 = S l3l4) := by
  obtain ⟨-, ⟨a, b⟩, -, ⟨c, d⟩, -, -, ⟨e, f⟩, -⟩ := (pratt_en _ _ _ _ _).1 h
  refine ⟨fun z => ?_, fun z => ?_, fun z => ?_⟩ <;> obtain ⟨z1, z2⟩ := Prod.ext_iff.1 z <;> simp only [Prod.fst_zero, Prod.snd_zero] at z1 z2 <;> constructor <;> linarith

/-- Obtežba Primera 2: po 12 kN navzdol v L1, L2, L3. -/
def q2 : Fin 8 → T := ![0, (0, -12), (0, -12), (0, -12), 0, 0, 0, 0]
/-- Rešitev Primera 2. -/
noncomputable def s2 : Fin 13 → ℝ := ![13.5, 13.5, 13.5, 13.5, -18, -18, -22.5, -22.5, 12, 0, 12, 7.5, 7.5]
/-- pomozno -/
theorem s2v : (s2 l0l1 = 13.5 ∧ s2 l1l2 = 13.5 ∧ s2 l2l3 = 13.5 ∧ s2 l3l4 = 13.5 ∧ s2 u1u2 = -18 ∧ s2 u2u3 = -18) ∧ s2 l0u1 = -22.5 ∧ s2 u3l4 = -22.5 ∧
    s2 u1l1 = 12 ∧ s2 u2l2 = 0 ∧ s2 u3l3 = 12 ∧ s2 u1l2 = 7.5 ∧ s2 u3l2 = 7.5 := ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
/-- pomozno -/
theorem p2r : Pratt q2 0 18 18 s2 := by rw [pratt_en]; simp [q2, s2]; norm_num
/-- pomozno – Rešitev je ena sama, ker je paličje določeno. -/
theorem p2 (Ax Ay B : ℝ) (S : Fin 13 → ℝ) : Pratt q2 Ax Ay B S ↔ Ax = 0 ∧ Ay = 18 ∧ B = 18 ∧ S = s2 := by
  refine ⟨fun h => ?_, fun ⟨a, b, c, d⟩ => by rw [a, b, c, d]; exact p2r⟩
  have e := (pratt_stetje.2.2.2.2 q2).unique (y₁ := (S, ![Ax, Ay, B])) (y₂ := (s2, ![0, 18, 18])) h p2r
  have r := (Prod.ext_iff.1 e).2
  exact ⟨congrFun r 0, congrFun r 1, congrFun r 2, (Prod.ext_iff.1 e).1⟩
/-- Reakciji sta po 18 kN.
trditev: UNI-ULFS-STATKIN/palicja#pratt-reakcije
besedilo: »$A_y = B = 36/2\,\mathrm{kN} = 18\,\mathrm{kN}$, $A_x = 0$.« -/
theorem pratt_reakcije {Ax Ay B : ℝ} {S : Fin 13 → ℝ} (h : Pratt q2 Ax Ay B S) : Ay = B ∧ B = 36 / 2 ∧ B = 18 ∧ Ax = 0 := by
  obtain ⟨rfl, rfl, rfl, -⟩ := (p2 _ _ _ _).1 h; norm_num
example := pratt_reakcije p2r
/-- V U2 ni obtežbe, zgornji palici sta kolinearni, tretja je zato ničelna.
trditev: UNI-ULFS-STATKIN/palicja#pratt-nicelna
besedilo: »v vozlišču $U_2$ ni obtežbe, palici $U_1U_2$ in $U_2U_3$ ležita na isti premici, tretja je $U_2L_2$. Torej $S_{U_2L_2} = 0$.« -/
theorem pratt_nicelna {Ax Ay B : ℝ} {S : Fin 13 → ℝ} (h : Pratt q2 Ax Ay B S) : q2 U2 = 0 ∧ mom (xP U1 - xP U2) (xP U3 - xP U2) = 0 ∧ S u2l2 = 0 :=
  ⟨rfl, by simp [xP, mom, U1, U2, U3], ((formula_pratt h).1 rfl).1⟩
example := pratt_nicelna p2r
/-- Vozlišče L0.
trditev: UNI-ULFS-STATKIN/palicja#pratt-l0
besedilo: »Smer $L_0 \to U_1$ je $(3; 4)/5 = (0{,}6; 0{,}8)$. Navpično: $18 + 0{,}8\,S_{L_0U_1} = 0$, torej $S_{L_0U_1} = -22{,}5\,\mathrm{kN}$. Vodoravno: $S_{L_0L_1} + 0{,}6 \cdot (-22{,}5) = 0$, torej $S_{L_0L_1} = 13{,}5\,\mathrm{kN}$.« -/
theorem pratt_l0 {Ax Ay B : ℝ} {S : Fin 13 → ℝ} (h : Pratt q2 Ax Ay B S) :
    enot (xP L0) (xP U1) = (3 / 5, 4 / 5) ∧ ((3 / 5, 4 / 5) : T) = (0.6, 0.8) ∧ 18 + 0.8 * S l0u1 = 0 ∧ S l0u1 = -22.5 ∧ S l0l1 + 0.6 * -22.5 = 0 ∧ S l0l1 = 13.5 := by
  obtain ⟨-, -, -, rfl⟩ := (p2 _ _ _ _).1 h
  rw [show xP L0 = (0, 0) from rfl, show xP U1 = (3, 4) from rfl, enot_d (l := 5) (by norm_num) (by norm_num)]
  simp [s2v]; norm_num
example := pratt_l0 p2r
/-- Vozlišče L1.
trditev: UNI-ULFS-STATKIN/palicja#pratt-l1
besedilo: »$S_{L_1L_2} = S_{L_0L_1} = 13{,}5\,\mathrm{kN}$; navpično $S_{U_1L_1} - 12 = 0$, torej $S_{U_1L_1} = 12\,\mathrm{kN}$« -/
theorem pratt_l1 {Ax Ay B : ℝ} {S : Fin 13 → ℝ} (h : Pratt q2 Ax Ay B S) : S l1l2 = S l0l1 ∧ S l0l1 = 13.5 ∧ S u1l1 - 12 = 0 ∧ S u1l1 = 12 ∧ 0 < S u1l1 := by
  obtain ⟨-, -, -, rfl⟩ := (p2 _ _ _ _).1 h; simp [s2v]
example := pratt_l1 p2r
/-- Vozlišče U1, smeri in navpična enačba.
trditev: UNI-ULFS-STATKIN/palicja#pratt-u1
besedilo: »smeri proti $L_0$ $(-0{,}6; -0{,}8)$, proti $L_1$ $(0; -1)$, proti $U_2$ $(1; 0)$, proti $L_2$ $(0{,}6; -0{,}8)$. Navpično: $-0{,}8 \cdot (-22{,}5) - 12 - 0{,}8\,S_{U_1L_2} = 0$, torej $S_{U_1L_2} = 6/0{,}8\,\mathrm{kN} = 7{,}5\,\mathrm{kN}$.« -/
theorem pratt_u1 {Ax Ay B : ℝ} {S : Fin 13 → ℝ} (h : Pratt q2 Ax Ay B S) :
    (enot (3, 4) (0, 0) = (-0.6, -0.8) ∧ enot (3, 4) (3, 0) = (0, -1) ∧ enot (3, 4) (6, 4) = (1, 0) ∧ enot (3, 4) (6, 0) = (0.6, -0.8)) ∧
    -0.8 * -22.5 - 12 - 0.8 * S u1l2 = 0 ∧ S u1l2 = 6 / 0.8 ∧ S u1l2 = 7.5 := by
  obtain ⟨-, -, -, rfl⟩ := (p2 _ _ _ _).1 h
  refine ⟨⟨?_, ?_, ?_, ?_⟩, by simp [s2v]; norm_num, by simp [s2v]; norm_num, by simp [s2v]⟩
  · rw [enot_d (l := 5) (by norm_num) (by norm_num)]; norm_num
  · rw [enot_d (l := 4) (by norm_num) (by norm_num)]; norm_num
  · rw [enot_d (l := 3) (by norm_num) (by norm_num)]; norm_num
  · rw [enot_d (l := 5) (by norm_num) (by norm_num)]; norm_num
example := pratt_u1 p2r
/-- Vodoravna enačba v U1.
trditev: UNI-ULFS-STATKIN/palicja#pratt-u1u2
besedilo: »$-0{,}6 \cdot (-22{,}5) + S_{U_1U_2} + 0{,}6 \cdot 7{,}5 = 0$, torej $S_{U_1U_2} = -(13{,}5 + 4{,}5)\,\mathrm{kN} = -18\,\mathrm{kN}$.« -/
theorem pratt_u1u2 {Ax Ay B : ℝ} {S : Fin 13 → ℝ} (h : Pratt q2 Ax Ay B S) : -0.6 * -22.5 + S u1u2 + 0.6 * 7.5 = 0 ∧ S u1u2 = -(13.5 + 4.5) ∧ S u1u2 = -18 := by
  obtain ⟨-, -, -, rfl⟩ := (p2 _ _ _ _).1 h; simp [s2v]; norm_num
example := pratt_u1u2 p2r
/-- Preizkus v L2: diagonali nosita breme.
trditev: UNI-ULFS-STATKIN/palicja#pratt-l2
besedilo: »vertikala je ničelna, navpično mora breme $12\,\mathrm{kN}$ nositi obe diagonali: $2 \cdot 0{,}8 \cdot 7{,}5 = 12\,\mathrm{kN}$. ✓« -/
theorem pratt_l2 {Ax Ay B : ℝ} {S : Fin 13 → ℝ} (h : Pratt q2 Ax Ay B S) : S u2l2 = 0 ∧ 0.8 * S u1l2 + 0.8 * S u3l2 = 12 ∧ 2 * 0.8 * 7.5 = (12 : ℝ) := by
  obtain ⟨-, -, -, rfl⟩ := (p2 _ _ _ _).1 h; simp [s2v]; norm_num
example := pratt_l2 p2r
/-- Vse sile leve polovice; desna je zrcalna.
trditev: UNI-ULFS-STATKIN/palicja#pratt-odgovor
besedilo: »$S_{L_0U_1} = -22{,}5\,\mathrm{kN}$ (tlak), $S_{L_0L_1} = S_{L_1L_2} = 13{,}5\,\mathrm{kN}$ (nateg), $S_{U_1L_1} = 12\,\mathrm{kN}$ (nateg), $S_{U_1L_2} = 7{,}5\,\mathrm{kN}$ (nateg), $S_{U_1U_2} = -18\,\mathrm{kN}$ (tlak), $S_{U_2L_2} = 0$. Desna polovica je zrcalna.« -/
theorem pratt_odgovor {Ax Ay B : ℝ} {S : Fin 13 → ℝ} (h : Pratt q2 Ax Ay B S) :
    (S l0u1 = -22.5 ∧ S l0l1 = 13.5 ∧ S l1l2 = 13.5 ∧ S u1l1 = 12 ∧ S u1l2 = 7.5 ∧ S u1u2 = -18 ∧ S u2l2 = 0) ∧
    S u3l4 = S l0u1 ∧ S l3l4 = S l0l1 ∧ S l2l3 = S l1l2 ∧ S u3l3 = S u1l1 ∧ S u3l2 = S u1l2 ∧ S u2u3 = S u1u2 := by
  obtain ⟨-, -, -, rfl⟩ := (p2 _ _ _ _).1 h; simp [s2v]
example := pratt_odgovor p2r

/-- Obtežba Primera 3: 20 kN v L1, 10 kN v U3 navzdol, veter 6 kN v U1. -/
def q3 : Fin 8 → T := ![0, (0, -20), 0, 0, 0, (6, 0), 0, (0, -10)]
/-- Rešitev Primera 3. -/
noncomputable def s3 : Fin 13 → ℝ := ![17.625, 17.625, 10.875, 10.875, -14.25, -14.25, -19.375, -18.125, 20, 0, 0, -5.625, 5.625]
/-- pomozno -/
theorem p3 : Pratt q3 (-6) 15.5 14.5 s3 := by rw [pratt_en]; simp [q3, s3]; norm_num
/-- pomozno -/
theorem p3s (Ax Ay B : ℝ) (S : Fin 13 → ℝ) (h : Pratt q3 Ax Ay B S) : Ax = -6 ∧ Ay = 15.5 ∧ B = 14.5 ∧ S u1u2 = -14.25 ∧ S l1l2 = 17.625 ∧ S u1l2 = -5.625 := by
  obtain ⟨a, b, c⟩ := formula_prerez h
  simp [Fin.sum_univ_eight, xP, q3] at a b c
  obtain ⟨⟨d, e⟩, f⟩ := levi h (6, 0)
  simp [mom, q3, L0, L1, U1] at d e f
  have hB : B = 14.5 := by linarith only [a]
  have hA : Ay = 15.5 := by linarith only [c, hB]
  have hu : S u1l2 = -5.625 := by linarith only [e, hA]
  have hx : Ax = -6 := by linarith only [b]
  have hz : S u1u2 = -14.25 := by linarith only [f, hA]
  exact ⟨hx, hA, hB, hz, by linarith only [d, hx, hu, hz], hu⟩
example := formula_prerez p3
example := formula_pratt p3
example := celota p3 0
example := odvisne (fun i => Prod.ext_iff.1 (p3 i)) 0
/-- Reakcije iz momentov okoli L0 in vsot sil.
trditev: UNI-ULFS-STATKIN/palicja#p3-reakcije
besedilo: »$\sum M_{L_0} = 0$ da $12\,B - 20 \cdot 3 - 10 \cdot 9 - 6{,}0 \cdot 4 = 0$ (veter ima ročico $4\,\mathrm{m}$ in vrti v smeri urnega kazalca), torej $B = 174/12\,\mathrm{kN} = 14{,}5\,\mathrm{kN}$. Nato $A_y = 30 - 14{,}5 = 15{,}5\,\mathrm{kN}$ in $A_x = -6{,}0\,\mathrm{kN}$.« -/
theorem p3_reakcije {Ax Ay B : ℝ} {S : Fin 13 → ℝ} (h : Pratt q3 Ax Ay B S) :
    12 * B - 20 * 3 - 10 * 9 - 6 * 4 = 0 ∧ mom (3, 4) (6, 0) = -(6 * 4) ∧ B = 174 / 12 ∧ B = 14.5 ∧ Ay = 30 - 14.5 ∧ Ay = 15.5 ∧ Ax = -6 := by
  obtain ⟨rfl, rfl, rfl, -⟩ := p3s _ _ _ _ h; norm_num [mom]
example := p3_reakcije p3
/-- Navpična premica x = t med 3 in 6 seka natanko palice U1U2, U1L2 in L1L2; levo od nje so natanko vozlišča L0, L1, U1.
trditev: UNI-ULFS-STATKIN/palicja#p3-prerez
besedilo: »Prerez skozi drugo polje ($3 < x < 6$) prereže $U_1U_2$, $U_1L_2$ in $L_1L_2$. Opazujemo levi del ($L_0$, $L_1$, $U_1$)« -/
theorem p3_prerez (t : ℝ) (h3 : 3 < t) (h6 : t < 6) :
    (∀ k, (xP (bP k).1).1 < t ∧ t < (xP (bP k).2).1 ∨ (xP (bP k).2).1 < t ∧ t < (xP (bP k).1).1 ↔ k = u1u2 ∨ k = u1l2 ∨ k = l1l2) ∧ ∀ i, (xP i).1 < t ↔ i = L0 ∨ i = L1 ∨ i = U1 := by
  have a : ¬t < 3 ∧ ¬6 < t ∧ 0 < t ∧ ¬t < 0 ∧ t < 9 ∧ ¬9 < t ∧ t < 12 ∧ ¬12 < t := by refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith
  constructor <;> intro k <;> fin_cases k <;> simp [xP, bP, L0, L1, L2, L3, L4, U1, U2, U3, Fin.ext_iff, u1u2, u1l2, l1l2, h3, h6, a]
example := p3_prerez 4 (by norm_num) (by norm_num)
/-- Momenti sil na levi del okoli L2(6; 0): −93, +60, −24 in −4 S; diagonala in spodnji pas nimata momenta.
trditev: UNI-ULFS-STATKIN/palicja#p3-l2
besedilo: »Momenti glede na $L_2$: reakcija $A_y$ ima ročico $6\,\mathrm{m}$ in da $-6 \cdot 15{,}5 = -93\,\mathrm{kN\,m}$; breme v $L_1$ da $+3 \cdot 20 = 60\,\mathrm{kN\,m}$; veter v $U_1$ da $-4 \cdot 6{,}0 = -24\,\mathrm{kN\,m}$; sila $S_{U_1U_2}$ v smeri $+x$ na višini $4\,\mathrm{m}$ da $-4\,S_{U_1U_2}$.« -/
theorem p3_l2 {Ax Ay B : ℝ} {S : Fin 13 → ℝ} (h : Pratt q3 Ax Ay B S) (s : ℝ) :
    (mom ((0, 0) - (6, 0)) (Ax, Ay) = -6 * 15.5 ∧ -6 * 15.5 = (-93 : ℝ)) ∧ (mom ((3, 0) - (6, 0)) (0, -20) = 3 * 20 ∧ 3 * 20 = (60 : ℝ)) ∧ (mom ((3, 4) - (6, 0)) (6, 0) = -4 * 6 ∧ -4 * 6 = (-24 : ℝ)) ∧
    mom ((3, 4) - (6, 0)) (S u1u2, 0) = -4 * S u1u2 ∧ mom ((3, 4) - (6, 0)) (0.6 * s, -0.8 * s) = 0 ∧ mom ((3, 0) - (6, 0)) (s, 0) = 0 := by
  obtain ⟨rfl, rfl, -⟩ := p3s _ _ _ _ h
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp only [mom, Prod.fst_sub, Prod.snd_sub] <;> norm_num
  ring
example := p3_l2 p3 1
/-- Momentna enačba okoli L2 in sila zgornjega pasu.
trditev: UNI-ULFS-STATKIN/palicja#p3-zgornji
besedilo: »$-93 + 60 - 24 - 4\,S_{U_1U_2} = 0$, torej $S_{U_1U_2} = -57/4\,\mathrm{kN} = -14{,}25\,\mathrm{kN}$ (tlak).« -/
theorem p3_zgornji {Ax Ay B : ℝ} {S : Fin 13 → ℝ} (h : Pratt q3 Ax Ay B S) : -93 + 60 - 24 - 4 * S u1u2 = 0 ∧ S u1u2 = -57 / 4 ∧ S u1u2 = -14.25 ∧ S u1u2 < 0 := by
  obtain ⟨-, -, -, a, -⟩ := p3s _ _ _ _ h; rw [a]; norm_num
example := p3_zgornji p3
/-- Momenti okoli U1(3; 4): −46,5, −24, 0 in +4 S; zgornji pas in diagonala nimata momenta.
trditev: UNI-ULFS-STATKIN/palicja#p3-u1
besedilo: »Glede na $U_1$: $A_y$ z ročico $3\,\mathrm{m}$ da $-3 \cdot 15{,}5 = -46{,}5\,\mathrm{kN\,m}$; $A_x = -6{,}0\,\mathrm{kN}$ na $4\,\mathrm{m}$ pod $U_1$ da $-(-4)(-6{,}0) = -24\,\mathrm{kN\,m}$; breme v $L_1$ leži navpično pod $U_1$ in nima momenta; $S_{L_1L_2}$ v smeri $+x$, $4\,\mathrm{m}$ pod $U_1$, da $+4\,S_{L_1L_2}$.« -/
theorem p3_u1 {Ax Ay B : ℝ} {S : Fin 13 → ℝ} (h : Pratt q3 Ax Ay B S) (s : ℝ) :
    (mom ((0, 0) - (3, 4)) (0, Ay) = -3 * 15.5 ∧ -3 * 15.5 = (-46.5 : ℝ)) ∧ (mom ((0, 0) - (3, 4)) (Ax, 0) = -(-4) * -6 ∧ -(-4) * -6 = (-24 : ℝ)) ∧ mom ((3, 0) - (3, 4)) (0, -20) = 0 ∧
    mom ((3, 0) - (3, 4)) (S l1l2, 0) = 4 * S l1l2 ∧ mom ((3, 4) - (3, 4)) (0.6 * s, -0.8 * s) = 0 ∧ mom ((3, 4) - (3, 4)) (s, 0) = 0 := by
  obtain ⟨rfl, rfl, -⟩ := p3s _ _ _ _ h
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp only [mom, Prod.fst_sub, Prod.snd_sub] <;> norm_num
example := p3_u1 p3 1
/-- Momentna enačba okoli U1 in sila spodnjega pasu.
trditev: UNI-ULFS-STATKIN/palicja#p3-spodnji
besedilo: »$-46{,}5 - 24 + 4\,S_{L_1L_2} = 0$, torej $S_{L_1L_2} = 70{,}5/4\,\mathrm{kN} \approx 17{,}63\,\mathrm{kN}$ (nateg).« -/
theorem p3_spodnji {Ax Ay B : ℝ} {S : Fin 13 → ℝ} (h : Pratt q3 Ax Ay B S) : -46.5 - 24 + 4 * S l1l2 = 0 ∧ S l1l2 = 70.5 / 4 ∧ |S l1l2 - 17.63| ≤ 0.005 ∧ 0 < S l1l2 := by
  obtain ⟨-, -, -, -, a, -⟩ := p3s _ _ _ _ h; rw [a]; norm_num [abs_le]
example := p3_spodnji p3
/-- Navpična projekcija levega dela da diagonalo.
trditev: UNI-ULFS-STATKIN/palicja#p3-diagonala
besedilo: »Diagonala kaže od $U_1$ proti $L_2$, smer $(0{,}6; -0{,}8)$: $15{,}5 - 20 - 0{,}8\,S_{U_1L_2} = 0$, torej $S_{U_1L_2} = -4{,}5/0{,}8\,\mathrm{kN} \approx -5{,}63\,\mathrm{kN}$ (tlak).« -/
theorem p3_diagonala {Ax Ay B : ℝ} {S : Fin 13 → ℝ} (h : Pratt q3 Ax Ay B S) :
    enot (3, 4) (6, 0) = (0.6, -0.8) ∧ 15.5 - 20 - 0.8 * S u1l2 = 0 ∧ S u1l2 = -4.5 / 0.8 ∧ |S u1l2 - -5.63| ≤ 0.005 ∧ S u1l2 < 0 := by
  obtain ⟨-, -, -, -, -, a⟩ := p3s _ _ _ _ h
  rw [a, enot_d (l := 5) (by norm_num) (by norm_num)]; norm_num [abs_le]
example := p3_diagonala p3
/-- Vodoravna projekcija levega dela: natančno nič, z zaokroženimi vrednostmi približno nič.
trditev: UNI-ULFS-STATKIN/palicja#p3-preizkus
besedilo: »Preizkus $\sum F_x = 0$ za levi del: $-6{,}0 + 6{,}0 - 14{,}25 + 17{,}63 + 0{,}6 \cdot (-5{,}63) \approx 0$. ✓« -/
theorem p3_preizkus {Ax Ay B : ℝ} {S : Fin 13 → ℝ} (h : Pratt q3 Ax Ay B S) :
    Ax + 6 + S u1u2 + S l1l2 + 0.6 * S u1l2 = 0 ∧ |-6 + 6 - 14.25 + 17.63 + 0.6 * (-5.63)| < (0.005 : ℝ) := by
  obtain ⟨a, -, -, b, c, d⟩ := p3s _ _ _ _ h; rw [a, b, c, d]; norm_num [abs_lt]
example := p3_preizkus p3
/-- Ničelni palici Primera 3.
trditev: UNI-ULFS-STATKIN/palicja#p3-nicelne
besedilo: »v vozlišču $L_3$ ni obtežbe, $L_2L_3$ in $L_3L_4$ sta na isti premici, zato $S_{U_3L_3} = 0$. V $U_2$ ni obtežbe, zato tudi $S_{U_2L_2} = 0$.« -/
theorem p3_nicelne {Ax Ay B : ℝ} {S : Fin 13 → ℝ} (h : Pratt q3 Ax Ay B S) : q3 L3 = 0 ∧ S u3l3 = 0 ∧ q3 U2 = 0 ∧ S u2l2 = 0 :=
  ⟨rfl, ((formula_pratt h).2.2 rfl).1, rfl, ((formula_pratt h).1 rfl).1⟩
example := p3_nicelne p3
/-- Odgovor Primera 3; diagonala, ki je bila v Primeru 2 napeta, je zdaj stisnjena.
trditev: UNI-ULFS-STATKIN/palicja#p3-odgovor
besedilo: »$S_{U_1U_2} = -14{,}25\,\mathrm{kN}$ (tlak), $S_{L_1L_2} \approx 17{,}6\,\mathrm{kN}$ (nateg), $S_{U_1L_2} \approx -5{,}63\,\mathrm{kN}$ (tlak); ničelni sta vertikali $U_2L_2$ in $U_3L_3$. Diagonala, ki je bila v Primeru 2 napeta, je pri tej obtežbi stisnjena« -/
theorem p3_odgovor {Ax Ay B Ax' Ay' B' : ℝ} {S S' : Fin 13 → ℝ} (h : Pratt q3 Ax Ay B S) (h' : Pratt q2 Ax' Ay' B' S') :
    S u1u2 = -14.25 ∧ |S l1l2 - 17.6| < 0.05 ∧ |S u1l2 - -5.63| ≤ 0.005 ∧ S u2l2 = 0 ∧ S u3l3 = 0 ∧ 0 < S' u1l2 ∧ S u1l2 < 0 := by
  obtain ⟨-, -, -, a, b, c⟩ := p3s _ _ _ _ h
  obtain ⟨-, d, -, e⟩ := p3_nicelne h
  obtain ⟨-, -, -, rfl⟩ := (p2 _ _ _ _).1 h'
  rw [a, b, c]; exact ⟨rfl, by norm_num [abs_lt], by norm_num [abs_le], e, d, by simp only [s2v]; norm_num, by norm_num⟩
example := p3_odgovor p3 p2r

/-- Naloga 3 (a): pri sami sili v U2 sta vozlišči L1 in L3 neobremenjeni, zato sta U1L1 in U3L3 ničelni (velja za poljubno silo F v U2).
trditev: UNI-ULFS-STATKIN/palicja#n3-nicelne
besedilo: »Vozlišče $L_1$ je neobremenjeno, $L_0L_1$ in $L_1L_2$ sta kolinearni, zato $S_{U_1L_1} = 0$; enako v $L_3$: $S_{U_3L_3} = 0$.« -/
theorem n3_nicelne {F : T} {Ax Ay B : ℝ} {S : Fin 13 → ℝ} (h : Pratt ![0, 0, 0, 0, 0, 0, F, 0] Ax Ay B S) : S l0l1 = S l1l2 ∧ S u1l1 = 0 ∧ S u3l3 = 0 :=
  ⟨((formula_pratt h).2.1 rfl).2, ((formula_pratt h).2.1 rfl).1, ((formula_pratt h).2.2 rfl).1⟩
/-- pomozno -/
theorem n3a : Pratt ![0, 0, 0, 0, 0, 0, (0, -10), 0] 0 5 5 ![3.75, 3.75, 3.75, 3.75, -7.5, -7.5, -6.25, -6.25, 0, -10, 0, 6.25, 6.25] := by rw [pratt_en]; simp; norm_num
/-- pomozno -/
theorem n3b : Pratt ![0, 0, (0, -10), 0, 0, 0, 0, 0] 0 5 5 ![3.75, 3.75, 3.75, 3.75, -7.5, -7.5, -6.25, -6.25, 0, 0, 0, 6.25, 6.25] := by rw [pratt_en]; simp; norm_num
example := n3_nicelne n3a
/-- Naloga 3 (b): sila 10 kN v U2 (S) ali v L2 (S') da isti reakciji in isto silo diagonale U1L2.
trditev: UNI-ULFS-STATKIN/palicja#n3-diagonala
besedilo: »Reakciji sta $5\,\mathrm{kN}$ ne glede na to, ali je sila v $U_2$ ali $L_2$. Iz $\sum F_y = 0$ na levem delu prereza skozi drugo polje: $5 - 0{,}8\,S_{U_1L_2} = 0$, torej $S_{U_1L_2} = 6{,}25\,\mathrm{kN}$ v obeh primerih; predznak se ne spremeni.« -/
theorem n3_diagonala {Ax Ay B Ax' Ay' B' : ℝ} {S S' : Fin 13 → ℝ} (h : Pratt ![0, 0, 0, 0, 0, 0, (0, -10), 0] Ax Ay B S) (h' : Pratt ![0, 0, (0, -10), 0, 0, 0, 0, 0] Ax' Ay' B' S') :
    (Ay = 5 ∧ B = 5 ∧ Ay' = 5 ∧ B' = 5) ∧ (5 - 0.8 * S u1l2 = 0 ∧ S u1l2 = 6.25) ∧ (5 - 0.8 * S' u1l2 = 0 ∧ S' u1l2 = 6.25) := by
  obtain ⟨a, -, c⟩ := formula_prerez h
  obtain ⟨a', -, c'⟩ := formula_prerez h'
  obtain ⟨⟨-, d⟩, -⟩ := levi h 0
  obtain ⟨⟨-, d'⟩, -⟩ := levi h' 0
  simp [Fin.sum_univ_eight, xP] at a c a' c'
  simp [L0, L1, U1] at d d'
  have B1 : B = 5 := by linarith only [a]
  have B2 : B' = 5 := by linarith only [a']
  have A1 : Ay = 5 := by linarith only [c, B1]
  have A2 : Ay' = 5 := by linarith only [c', B2]
  exact ⟨⟨A1, B1, A2, B2⟩, ⟨by linarith only [d, A1], by linarith only [d, A1]⟩, by linarith only [d', A2], by linarith only [d', A2]⟩
example := n3_diagonala n3a n3b
/-- Naloga 3 (c): enačbe so linearne, zato nasprotni obtežbi ustrezajo nasprotne reakcije in sile palic; nateg in tlak se zamenjata. Pri statično določenem paličju je to edina rešitev.
trditev: UNI-ULFS-STATKIN/palicja#n3-srk
besedilo: »Ravnotežne enačbe so linearne v obtežbi, zato vse sile zamenjajo predznak: napete palice postanejo tlačene in obratno.« -/
theorem n3_srk {x : V → T} {b : P → V × V} {u : R → V × T} {S : P → ℝ} {r : R → ℝ} {q : V → T} (h : Ravn x b S (q + reak u r)) :
    Ravn x b (-S) (-q + reak u (-r)) ∧ (Dol x b u → ∀ S' r', Ravn x b S' (-q + reak u r') → S' = -S ∧ r' = -r) ∧ ∀ k, (0 < S k ↔ (-S) k < 0) ∧ (S k < 0 ↔ 0 < (-S) k) := by
  have m : Ravn x b (-S) (-q + reak u (-r)) := by
    rw [sis_iff x b u (S, r)] at h
    rw [sis_iff x b u (-S, -r), show ((-S, -r) : (P → ℝ) × (R → ℝ)) = -(S, r) from rfl, map_neg, h]
  exact ⟨m, fun d S' r' h' => Prod.ext_iff.1 ((d (-q)).unique (y₁ := (S', r')) (y₂ := (-S, -r)) h' m), fun k => ⟨by simp, by simp⟩⟩
example := n3_srk n3a
example := (n3_srk n3a).2.1 pratt_stetje.2.2.2.2 _ _ (n3_srk n3a).1

/-! ## Metodi vozlišč in prereza na splošno -/

/-- V vozlišču z dvema nekolinearnima palicama določita vodoravna in navpična enačba obe sili natanko, pri poljubni znani sili F.
trditev: UNI-ULFS-STATKIN/palicja#povzetek-vozlisca
besedilo: »začni v vozlišču z dvema neznankama, $\sum F_x = 0$, $\sum F_y = 0$, sile riši stran od vozlišča.« -/
theorem povzetek_vozlisca {O A C : T} (h : mom (A - O) (C - O) ≠ 0) (F : T) :
    ∃! s : ℝ × ℝ, (s.1 * (enot O A).1 + s.2 * (enot O C).1 + F.1 = 0) ∧ s.1 * (enot O A).2 + s.2 * (enot O C).2 + F.2 = 0 := by
  have a := mera (mom_ne h).1
  have c := mera (mom_ne h).2
  have D : (enot O A).1 * (enot O C).2 - (enot O A).2 * (enot O C).1 ≠ 0 := by
    have := mul_ne_zero (mul_ne_zero a.ne' c.ne') h
    simp only [enot, mom, Prod.smul_fst, Prod.smul_snd, Prod.fst_sub, Prod.snd_sub, smul_eq_mul] at this ⊢
    intro k; apply this; linear_combination k
  generalize enot O A = u at D ⊢
  generalize enot O C = v at D ⊢
  refine ⟨((F.2 * v.1 - F.1 * v.2) / (u.1 * v.2 - u.2 * v.1), (F.1 * u.2 - F.2 * u.1) / (u.1 * v.2 - u.2 * v.1)), ⟨?_, ?_⟩, ?_⟩
  iterate 2 rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_add' _ _ _ D, div_eq_zero_iff]; left; ring
  rintro ⟨s, t⟩ ⟨h1, h2⟩
  ext
  · rw [eq_div_iff D]; linear_combination v.2 * h1 - v.1 * h2
  · rw [eq_div_iff D]; linear_combination u.1 * h2 - u.2 * h1
example := povzetek_vozlisca (O := (0, 0)) (A := (1, 0)) (C := (0, 1)) (by simp [mom]) (3, 4)

/-- Obe pravili za ničelne palice v neobremenjenem vozlišču.
trditev: UNI-ULFS-STATKIN/palicja#povzetek-nicelne
besedilo: »dve nekolinearni palici v neobremenjenem vozlišču; tretja palica ob dveh kolinearnih v neobremenjenem vozlišču.« -/
theorem povzetek_nicelne {O A C : T} (h : mom (A - O) (C - O) ≠ 0) : (∀ s t : ℝ, s • enot O A + t • enot O C = 0 → s = 0 ∧ t = 0) ∧
    ∀ D, mom (A - O) (D - O) = 0 → ∀ s r t : ℝ, s • enot O A + r • enot O D + t • enot O C = 0 → t = 0 :=
  ⟨fun _ _ e => dve_palici h e, fun _ d _ _ _ e => tri_palice d h e⟩
example := povzetek_nicelne (O := (0, 0)) (A := (1, 0)) (C := (0, 1)) (by simp [mom])

/-- Vzporedna pasova na različnih višinah: ni točke, glede na katero bi bila momenta obeh pasov nič, v navpični enačbi levega dela z izidom zunanjih sil F pa ostane le navpična komponenta diagonale.
trditev: UNI-ULFS-STATKIN/palicja#vzporedna-pasova
besedilo: »Pasova sta vzporedna in se ne sekata, zato Ritterjeve točke za diagonalo ni. Uporabiš navpično projekcijsko enačbo $\sum F_y = 0$: pasova sta vodoravna in v njej ne nastopata, ostane le navpična komponenta diagonale.« -/
theorem vzporedna_pasova {x y x' y' : ℝ} (h : y ≠ y') : (¬∃ O : T, mom ((x, y) - O) (1, 0) = 0 ∧ mom ((x', y') - O) (1, 0) = 0) ∧
    ∀ (F d : T) (s s' t : ℝ), F + s • ((1, 0) : T) + s' • ((1, 0) : T) + t • d = 0 → F.2 + t * d.2 = 0 ∧ (d.2 ≠ 0 → t = -F.2 / d.2) := by
  refine ⟨fun ⟨O, a, b⟩ => h ?_, fun F d s s' t e => ?_⟩
  · simp [mom] at a b; linarith
  · have k := (Prod.ext_iff.1 e).2
    simp at k
    exact ⟨k, fun q => by rw [eq_div_iff q]; linarith⟩
example := (vzporedna_pasova (x := 0) (x' := 0) (y := 0) (y' := 4) (by norm_num)).2 (0, 8) (0.6, -0.8) 0 (-6) 10 (by norm_num [Prod.ext_iff])

/-- Ritterjeva točka O leži na nosilkah drugih dveh rezanih palic (prijemališči A1, A2, smeri e1, e2): v momentni enačbi (M = moment zunanjih sil) ostane le iskana sila t in ta je določena.
trditev: UNI-ULFS-STATKIN/palicja#povzetek-prerez
besedilo: »moment glede na Ritterjevo točko (presečišče drugih dveh)« -/
theorem povzetek_prerez {O A A1 A2 e e1 e2 : T} {M s1 s2 t : ℝ} (h1 : mom (A1 - O) e1 = 0) (h2 : mom (A2 - O) e2 = 0) (h : mom (A - O) e ≠ 0)
    (k : M + mom (A1 - O) (s1 • e1) + mom (A2 - O) (s2 • e2) + mom (A - O) (t • e) = 0) : M + t * mom (A - O) e = 0 ∧ t = -M / mom (A - O) e := by
  have g : ∀ (r F : T) (s : ℝ), mom r (s • F) = s * mom r F := fun r F s => by simp only [mom, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring
  rw [g, g, g, h1, h2] at k
  exact ⟨by linarith, by rw [eq_div_iff h]; linarith⟩
example := povzetek_prerez (O := (0, 0)) (A := (0, 1)) (A1 := (1, 0)) (A2 := (0, 0)) (e := (1, 0)) (e1 := (1, 0)) (e2 := (0, 1)) (M := 2) (s1 := 0) (s2 := 0) (t := 2)
  (by simp [mom]) (by simp [mom]) (by simp [mom]) (by norm_num [mom])

/-- Kviz: okoli krajišča spodnjega pasu (točke na njegovi nosilki) iskana sila nima momenta, zato se momentna enačba izide pri vsaki njeni vrednosti; okoli presečišča drugih dveh ostane sama.
trditev: UNI-ULFS-STATKIN/palicja#kviz-ritter
besedilo: »Okoli krajišča spodnjega pasu nima momenta prav iskana sila, zato je iz te enačbe ni mogoče izračunati.« -/
theorem kviz_ritter {A O e : T} (M : ℝ) : (mom (A - A) e = 0 ∧ ∀ t t' : ℝ, M + mom (A - A) (t • e) = 0 ↔ M + mom (A - A) (t' • e) = 0) ∧
    (mom (A - O) e ≠ 0 → ∀ t t' : ℝ, M + mom (A - O) (t • e) = 0 → M + mom (A - O) (t' • e) = 0 → t = t') := by
  refine ⟨⟨by simp [mom], fun t t' => by simp [mom]⟩, fun h t t' a b => mul_right_cancel₀ h ?_⟩
  simp only [mom, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at a b ⊢; linarith
example := (kviz_ritter (A := (0, 0)) (O := (0, 4)) (e := (1, 0)) 2).2 (by norm_num [mom])

/-- Kviz o srku: enačbe so linearne, nasprotna obtežba obrne vse sile in reakcije; pri statično določenem paličju je to edina rešitev.
trditev: UNI-ULFS-STATKIN/palicja#kviz-srk
besedilo: »Enačbe ravnotežja so linearne, zato obrnjena obtežba obrne vse sile.« -/
theorem kviz_srk {x : V → T} {b : P → V × V} {u : R → V × T} {S : P → ℝ} {r : R → ℝ} {q : V → T} (h : Ravn x b S (q + reak u r)) :
    Ravn x b (-S) (-q + reak u (-r)) ∧ (Dol x b u → ∀ S' r', Ravn x b S' (-q + reak u r') → S' = -S ∧ r' = -r) ∧ ∀ k, 0 < S k → (-S) k < 0 :=
  ⟨(n3_srk h).1, (n3_srk h).2.1, fun k => ((n3_srk h).2.2 k).1.1⟩
example := kviz_srk p2r
example := (kviz_srk p2r).2.1 pratt_stetje.2.2.2.2 _ _ (kviz_srk p2r).1
/-- Statično določeno paličje pri obrnjeni obtežbi: obrnejo se tako sile v palicah kot reakcije.
trditev: UNI-ULFS-STATKIN/palicja#kviz-reakcije
besedilo: »ko se pri obrnjeni obtežbi obrnejo reakcije, se obrnejo tudi sile v palicah.« -/
theorem kviz_reakcije {x : V → T} {b : P → V × V} {u : R → V × T} {S S' : P → ℝ} {r r' : R → ℝ} {q : V → T} (d : Dol x b u) (h : Ravn x b S (q + reak u r))
    (h' : Ravn x b S' (-q + reak u r')) : S' = -S ∧ r' = -r := (n3_srk h).2.1 d S' r' h'
example := kviz_reakcije pratt_stetje.2.2.2.2 p2r (kviz_srk p2r).1

/-! ## Naloga 1: enokapna streha -/

/-- Vozlišča L0, L1, L2, L3 (0–3) in U1, U2, U3 (4–6). -/
noncomputable def xS : Fin 7 → T := ![(0, 0), (3, 0), (6, 0), (9, 0), (3, 1), (6, 2), (9, 3)]
/-- Palice: L0L1, L1L2, L2L3, L0U1, U1U2, U2U3, L1U1, L2U2, L3U3, U1L2, U2L3. -/
def bS : Fin 11 → Fin 7 × Fin 7 := ![(0, 1), (1, 2), (2, 3), (0, 4), (4, 5), (5, 6), (1, 4), (2, 5), (3, 6), (4, 2), (5, 3)]
/-- Podpori: L0 nepomična, L3 pomična. -/
def pS : Fin 3 → Fin 7 × T := ![(0, (1, 0)), (0, (0, 1)), (3, (0, 1))]
/-- Ravnotežje strehe z bremeni po 6 kN v U1, U2, U3. -/
def Str (Ax Ay B : ℝ) (S : Fin 11 → ℝ) : Prop := Ravn xS bS S (![0, 0, 0, 0, (0, -6), (0, -6), (0, -6)] + reak pS ![Ax, Ay, B])
/-- pomozno -/
theorem v10 : |√10 - 3.162278| < 0.000001 ∧ √10 * √10 = 10 ∧ 0 < √10 := ⟨kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), mul_self_sqrt (by norm_num), by positivity⟩
/-- pomozno -/
theorem e10 : (enot (3, 1) (6, 2) = (3 / √10, 1 / √10) ∧ enot (0, 0) (3, 1) = (3 / √10, 1 / √10) ∧ enot (6, 2) (9, 3) = (3 / √10, 1 / √10)) ∧ enot (3, 1) (6, 0) = (3 / √10, -1 / √10) := by
  have h : √10 ^ 2 = 10 := sq_sqrt (by norm_num)
  refine ⟨⟨?_, ?_, ?_⟩, ?_⟩ <;> rw [enot_d (l := √10) (by positivity) (by rw [h]; norm_num)] <;> norm_num
/-- pomozno – Reakcije iz ravnotežja celega paličja. -/
theorem strR {Ax Ay B : ℝ} {S : Fin 11 → ℝ} (h : Str Ax Ay B S) : 9 * B - 6 * (3 + 6 + 9) = 0 ∧ B = 12 ∧ Ay = 6 ∧ Ax = 0 := by
  obtain ⟨a, b⟩ := celota h 0
  simp [Fin.sum_univ_seven, Fin.sum_univ_three, reak, pS] at a
  simp [Fin.sum_univ_seven, Fin.sum_univ_three, reak, pS, xS, mom] at b
  have hB : B = 12 := by linarith only [b]
  exact ⟨by rw [hB]; norm_num, hB, by linarith only [a.2, hB], a.1⟩
/-- pomozno – Levi del {L0, L1, U1}: sili rezanih pasov in diagonale; projekciji in momenti okoli O. -/
theorem strL {Ax Ay B : ℝ} {S : Fin 11 → ℝ} (h : Str Ax Ay B S) (O : T) :
    (S 1 + 3 / √10 * S 4 + 3 / √10 * S 9 = 0 ∧ 1 / √10 * S 4 - 1 / √10 * S 9 = 0) ∧
    mom ((0, 0) - O) (0, 6) + mom ((3, 1) - O) (0, -6) + mom ((3, 0) - O) (S 1 • (1, 0)) + mom ((3, 1) - O) (S 4 • (3 / √10, 1 / √10)) + mom ((3, 1) - O) (S 9 • (3 / √10, -1 / √10)) = 0 := by
  obtain ⟨-, rfl, rfl, rfl⟩ := strR h
  obtain ⟨a, b⟩ := prerez h {0, 1, 4} O
  have c : enot (3, 0) (6, 0) = (1, 0) := by rw [enot_d (l := 3) (by norm_num) (by norm_num)]; norm_num
  have r : ∀ k, rezana {0, 1, 4} xS (bS k) (S k) = (![0, ((3, 0), S 1 • (1, 0)), 0, 0, ((3, 1), S 4 • (3 / √10, 1 / √10)), 0, 0, 0, 0, ((3, 1), S 9 • (3 / √10, -1 / √10)), 0] : Fin 11 → T × T) k := fun k => by
    fin_cases k <;> simp [rezana, bS, xS, e10.1.1, e10.2, c]
  have g : ∀ i ∈ ({0, 1, 4} : Finset (Fin 7)), (![0, 0, 0, 0, (0, -6), (0, -6), (0, -6)] + reak pS ![0, 6, 12] : Fin 7 → T) i = (![(0, 6), 0, 0, 0, (0, -6), 0, 0] : Fin 7 → T) i := fun i hi => by
    simp only [Finset.mem_insert, Finset.mem_singleton] at hi
    rcases hi with rfl | rfl | rfl <;> simp [reak, pS, Fin.sum_univ_three]
  rw [Finset.sum_congr rfl g] at a
  rw [Finset.sum_congr rfl fun i hi => by rw [g i hi]] at b
  simp only [r] at a b
  simp [Fin.sum_univ_succ] at a
  simp [Fin.sum_univ_succ, xS] at b
  constructor
  · constructor <;> [have := a.1; have := a.2] <;> ring_nf at this ⊢ <;> linarith only [this]
  · simp only [mom, Prod.fst_sub, Prod.snd_sub, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Prod.fst_zero, Prod.snd_zero] at b ⊢
    ring_nf at b ⊢; linarith only [b]
/-- pomozno – Vse sile strehe (rešitev). -/
theorem str0 : Str 0 6 12 ![18, 18, 9, -6 * √10, -3 * √10, 0, 0, 3, -6, -3 * √10, -3 * √13] := by
  have a := inv_mul_cancel₀ v10.2.2.ne'
  have b := inv_mul_cancel₀ (sqrt_ne_zero'.2 (show (0 : ℝ) < 13 by norm_num))
  intro i
  fin_cases i <;> simp [Fin.sum_univ_succ, prisp, bS, xS, enot, reak, pS, Fin.ext_iff, Prod.ext_iff] <;> norm_num <;>
    (try constructor) <;> field_simp <;> norm_num
/-- Štetje palic, vozlišč in reakcij strehe.
trditev: UNI-ULFS-STATKIN/palicja#n1-stetje
besedilo: »$v = 7$, $p = 3 + 3 + 3 + 2 = 11$, $r = 3$; $14 = 11 + 3$. ✓« -/
theorem n1_stetje : Fintype.card (Fin 7) = 7 ∧ Fintype.card (Fin 11) = 3 + 3 + 3 + 2 ∧ 2 * 7 = 14 ∧ 14 = 11 + 3 := ⟨rfl, rfl, rfl, rfl⟩
/-- Reakcije strehe.
trditev: UNI-ULFS-STATKIN/palicja#n1-reakcije
besedilo: »$9\,B - 6{,}0 \cdot (3 + 6 + 9) = 0$, torej $B = 12\,\mathrm{kN}$; $A_y = 18 - 12 = 6{,}0\,\mathrm{kN}$; $A_x = 0$.« -/
theorem n1_reakcije {Ax Ay B : ℝ} {S : Fin 11 → ℝ} (h : Str Ax Ay B S) : 9 * B - 6 * (3 + 6 + 9) = 0 ∧ B = 12 ∧ Ay = 18 - 12 ∧ Ay = 6 ∧ Ax = 0 := by
  obtain ⟨a, b, c, d⟩ := strR h; exact ⟨a, b, by rw [c]; norm_num, c, d⟩
example := n1_reakcije str0
/-- Navpična premica x = t med 3 in 6 seka natanko palice U1U2, U1L2, L1L2 (številke 4, 9, 1); levo so vozlišča L0, L1, U1 (0, 1, 4).
trditev: UNI-ULFS-STATKIN/palicja#n1-prerez
besedilo: »Prerez med $x = 3$ in $x = 6$ prereže $U_1U_2$, $U_1L_2$ in $L_1L_2$; opazujemo levi del ($L_0$, $L_1$, $U_1$).« -/
theorem n1_prerez (t : ℝ) (h3 : 3 < t) (h6 : t < 6) :
    (∀ k, (xS (bS k).1).1 < t ∧ t < (xS (bS k).2).1 ∨ (xS (bS k).2).1 < t ∧ t < (xS (bS k).1).1 ↔ k = 4 ∨ k = 9 ∨ k = 1) ∧ ∀ i, (xS i).1 < t ↔ i = 0 ∨ i = 1 ∨ i = 4 := by
  have a : ¬t < 3 ∧ ¬6 < t ∧ 0 < t ∧ ¬t < 0 ∧ t < 9 ∧ ¬9 < t := by refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith
  constructor <;> intro k <;> fin_cases k <;> simp [xS, bS, Fin.ext_iff, h3, h6, a]
example := n1_prerez 4 (by norm_num) (by norm_num)
/-- pomozno – Natančne sile rezanih palic. -/
theorem strS {Ax Ay B : ℝ} {S : Fin 11 → ℝ} (h : Str Ax Ay B S) : S 1 = 18 ∧ S 4 = -3 * √10 ∧ S 9 = -3 * √10 := by
  obtain ⟨-, q, p⟩ := v10
  obtain ⟨⟨a, b⟩, c⟩ := strL h (3, 1)
  simp [mom] at c
  have h1 : S 1 = 18 := by linarith only [c]
  have e : S 4 = S 9 := by field_simp at b; linarith only [b]
  rw [h1, ← e] at a
  field_simp at a
  have h4 : S 4 = -3 * √10 := by linarith only [a]
  exact ⟨h1, h4, e ▸ h4⟩
/-- Momenti okoli U1(3; 1): −18, 0 in +1·S; zgornji pas in diagonala gresta skozi U1.
trditev: UNI-ULFS-STATKIN/palicja#n1-l1l2
besedilo: »$A_y$ da $-3 \cdot 6{,}0 = -18\,\mathrm{kN\,m}$, breme v $U_1$ nima momenta, $S_{L_1L_2}$ v smeri $+x$, $1\,\mathrm{m}$ pod $U_1$, da $+1 \cdot S_{L_1L_2}$. Torej $S_{L_1L_2} = 18\,\mathrm{kN}$ (nateg).« -/
theorem n1_l1l2 {Ax Ay B : ℝ} {S : Fin 11 → ℝ} (h : Str Ax Ay B S) : (mom ((0, 0) - (3, 1)) (0, Ay) = -3 * 6 ∧ -3 * 6 = (-18 : ℝ)) ∧ mom ((3, 1) - (3, 1)) (0, -6) = 0 ∧
    mom ((3, 0) - (3, 1)) (S 1, 0) = 1 * S 1 ∧ -18 + S 1 = 0 ∧ S 1 = 18 ∧ 0 < S 1 := by
  obtain ⟨-, -, rfl, -⟩ := strR h
  rw [(strS h).1]; norm_num [mom]
example := n1_l1l2 str0
/-- pomozno -/
theorem r10 : |3 / √10 - 0.949| < 0.0005 ∧ |1 / √10 - 0.316| < 0.0005 ∧ |6 / √10 - 1.897| < 0.0005 ∧ |3 * √10 - 9.49| < 0.005 := by
  obtain ⟨a, q, p⟩ := v10
  rw [abs_lt] at a
  have i : 1 / √10 = √10 / 10 := by rw [div_eq_div_iff p.ne' (by norm_num)]; linarith
  rw [show 3 / √10 = 3 * (1 / √10) by ring, show 6 / √10 = 6 * (1 / √10) by ring, i]
  simp only [abs_lt]
  obtain ⟨a, b⟩ := a
  exact ⟨⟨by linarith only [a], by linarith only [b]⟩, ⟨by linarith only [a], by linarith only [b]⟩, ⟨by linarith only [a], by linarith only [b]⟩, by linarith only [a], by linarith only [b]⟩
/-- Smer U1U2 in momenti okoli L2(6; 0): −36, +18 in −(6/√10) S ≈ −1,897 S.
trditev: UNI-ULFS-STATKIN/palicja#n1-u1u2-momenti
besedilo: »Smer $U_1 \to U_2$ je $(3; 1)/\sqrt{10} \approx (0{,}949; 0{,}316)$. Glede na $L_2$: $A_y$ da $-6 \cdot 6{,}0 = -36\,\mathrm{kN\,m}$; breme v $U_1$ z ročico $3\,\mathrm{m}$ da $+18\,\mathrm{kN\,m}$; sila $S_{U_1U_2}$ v $U_1$ (relativni položaj $(-3; 1)$) da $(-3)(0{,}316\,S) - (1)(0{,}949\,S) \approx -1{,}897\,S$.« -/
theorem n1_u1u2_momenti {Ax Ay B : ℝ} {S : Fin 11 → ℝ} (h : Str Ax Ay B S) (s : ℝ) :
    enot (3, 1) (6, 2) = (3 / √10, 1 / √10) ∧ |3 / √10 - 0.949| < 0.0005 ∧ |1 / √10 - 0.316| < 0.0005 ∧ mom ((0, 0) - (6, 0)) (0, Ay) = -36 ∧ mom ((3, 1) - (6, 0)) (0, -6) = 18 ∧
    ((3, 1) - (6, 0) : T) = (-3, 1) ∧ mom (-3, 1) (s • enot (3, 1) (6, 2)) = -3 * (1 / √10 * s) - 1 * (3 / √10 * s) ∧ mom (-3, 1) (s • enot (3, 1) (6, 2)) = -(6 / √10) * s ∧ |6 / √10 - 1.897| < 0.0005 := by
  obtain ⟨-, -, rfl, -⟩ := strR h
  rw [e10.1.1]
  refine ⟨rfl, r10.1, r10.2.1, by norm_num [mom], by norm_num [mom], by norm_num, ?_, ?_, r10.2.2.1⟩ <;> simp only [mom, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> ring
example := n1_u1u2_momenti str0 1
/-- Sila U1U2 iz momentne enačbe (natančni koeficient 6/√10; zaokroženi da isto na dve decimalki).
trditev: UNI-ULFS-STATKIN/palicja#n1-u1u2
besedilo: »$-36 + 18 - 1{,}897\,S_{U_1U_2} = 0$, torej $S_{U_1U_2} \approx -9{,}49\,\mathrm{kN}$ (tlak); natančno $-3\sqrt{10}\,\mathrm{kN}$.« -/
theorem n1_u1u2 {Ax Ay B : ℝ} {S : Fin 11 → ℝ} (h : Str Ax Ay B S) :
    -36 + 18 - 6 / √10 * S 4 = 0 ∧ S 4 = -3 * √10 ∧ |S 4 - -9.49| < 0.005 ∧ |(-36 + 18) / 1.897 - -9.49| < (0.005 : ℝ) ∧ S 4 < 0 := by
  obtain ⟨-, q, p⟩ := v10
  have r := abs_lt.1 r10.2.2.2
  rw [(strS h).2.1]
  refine ⟨by field_simp; norm_num, rfl, by rw [abs_lt]; constructor <;> linarith [r.1, r.2], by norm_num [abs_lt], by linarith⟩
example := n1_u1u2 str0
/-- Pasova se sekata v L0; momenti okoli L0: reakcija in pasova 0, breme −18, diagonala −(6/√10) S.
trditev: UNI-ULFS-STATKIN/palicja#n1-u1l2-momenti
besedilo: »Smer $U_1 \to L_2$ je $(3; -1)/\sqrt{10} \approx (0{,}949; -0{,}316)$. Glede na $L_0$: reakcija in oba pasova nimajo momenta; breme v $U_1(3; 1)$ da $3 \cdot (-6{,}0) = -18\,\mathrm{kN\,m}$; diagonala da $3(-0{,}316\,S) - 1(0{,}949\,S) \approx -1{,}897\,S$.« -/
theorem n1_u1l2_momenti (Ay s : ℝ) : enot (3, 1) (6, 0) = (3 / √10, -1 / √10) ∧ |3 / √10 - 0.949| < 0.0005 ∧ |-1 / √10 - -0.316| < 0.0005 ∧
    (mom ((0, 0) - 0) (0, Ay) = 0 ∧ mom ((3, 0) - 0) (s, 0) = 0 ∧ mom ((3, 1) - 0) (s • enot (3, 1) (6, 2)) = 0) ∧ mom (3, 1) (0, -6) = 3 * -6 ∧ 3 * -6 = (-18 : ℝ) ∧
    mom (3, 1) (s • enot (3, 1) (6, 0)) = 3 * (-1 / √10 * s) - 1 * (3 / √10 * s) ∧ mom (3, 1) (s • enot (3, 1) (6, 0)) = -(6 / √10) * s ∧ |6 / √10 - 1.897| < 0.0005 := by
  rw [e10.1.1, e10.2]
  refine ⟨rfl, r10.1, ?_, ⟨by simp [mom], by simp [mom], ?_⟩, by norm_num [mom], by norm_num, ?_, ?_, r10.2.2.1⟩
  · rw [show -1 / √10 - -0.316 = -(1 / √10 - 0.316) by ring, abs_neg]; exact r10.2.1
  all_goals simp only [mom, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, sub_zero]; ring
example := n1_u1l2_momenti 6 1
/-- Sila diagonale U1L2.
trditev: UNI-ULFS-STATKIN/palicja#n1-u1l2
besedilo: »$-18 - 1{,}897\,S_{U_1L_2} = 0$, torej $S_{U_1L_2} \approx -9{,}49\,\mathrm{kN}$ (tlak).« -/
theorem n1_u1l2 {Ax Ay B : ℝ} {S : Fin 11 → ℝ} (h : Str Ax Ay B S) : -18 - 6 / √10 * S 9 = 0 ∧ |S 9 - -9.49| < 0.005 ∧ S 9 < 0 := by
  obtain ⟨-, q, p⟩ := v10
  have r := abs_lt.1 r10.2.2.2
  rw [(strS h).2.2]
  refine ⟨by field_simp; norm_num, by rw [abs_lt]; constructor <;> linarith [r.1, r.2], by linarith⟩
example := n1_u1l2 str0
/-- Preizkusa na levem delu: natančno nič, z zaokroženimi vrednostmi pri x približno nič.
trditev: UNI-ULFS-STATKIN/palicja#n1-preizkus
besedilo: »$0{,}949 \cdot (-9{,}49) + 0{,}949 \cdot (-9{,}49) + 18 \approx -9{,}0 - 9{,}0 + 18 = 0$. ✓ Preizkus $\sum F_y = 0$: $6{,}0 - 6{,}0 + 0{,}316 \cdot (-9{,}49) - 0{,}316 \cdot (-9{,}49) = 0$. ✓« -/
theorem n1_preizkus {Ax Ay B : ℝ} {S : Fin 11 → ℝ} (h : Str Ax Ay B S) : (3 / √10 * S 4 + 3 / √10 * S 9 + S 1 = 0 ∧ Ay - 6 + 1 / √10 * S 4 - 1 / √10 * S 9 = 0) ∧
    (|0.949 * (-9.49) - (-9)| < (0.05 : ℝ) ∧ |0.949 * (-9.49) + 0.949 * (-9.49) + 18| < (0.05 : ℝ)) ∧ -9 - 9 + 18 = (0 : ℝ) ∧ 6 - 6 + 0.316 * (-9.49) - 0.316 * (-9.49) = (0 : ℝ) := by
  obtain ⟨-, -, rfl, -⟩ := strR h
  obtain ⟨⟨a, b⟩, -⟩ := strL h 0
  exact ⟨⟨by linarith, by linarith⟩, by norm_num [abs_lt], by norm_num, by norm_num⟩
example := n1_preizkus str0
/-- Odgovor Naloge 1.
trditev: UNI-ULFS-STATKIN/palicja#n1-odgovor
besedilo: »$S_{L_1L_2} = 18\,\mathrm{kN}$ (nateg), $S_{U_1U_2} \approx -9{,}49\,\mathrm{kN}$ (tlak), $S_{U_1L_2} \approx -9{,}49\,\mathrm{kN}$ (tlak).« -/
theorem n1_odgovor {Ax Ay B : ℝ} {S : Fin 11 → ℝ} (h : Str Ax Ay B S) : (S 1 = 18 ∧ 0 < S 1) ∧ (|S 4 - -9.49| < 0.005 ∧ S 4 < 0) ∧ |S 9 - -9.49| < 0.005 ∧ S 9 < 0 := by
  have a := (n1_u1u2 h).2.2
  exact ⟨(n1_l1l2 h).2.2.2.2, ⟨a.1, a.2.2⟩, (n1_u1l2 h).2⟩
example := n1_odgovor str0
end Evklid.Lekcije.UNI_ULFS_STATKIN.Palicja
