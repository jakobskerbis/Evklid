/-
vir: content/lessons/FIZ-SS-1/prozni-trki-in-trki-v-ravnini.md
sha256: 7920489139dc2aa5e85ab366e17de7c759a809e24db64980b4701538a3d6e1a5
Model: vektor v ravnini je par komponent (ℝ × ℝ), `vel` je njegova velikost √(x² + y²), `pik` skalarni produkt, `vek r α` vektor velikosti
r pod kotom α stopinj glede na os x. Prožni trk na premici `Prozni m₁ m₂ v₁ v₂ u₁ u₂` je natanko definicija iz lekcije: ohranita se
gibalna količina in vsota m·v²/2 (u₁, u₂ sta hitrosti po trku, v lekciji s črtico). Ti enačbi izpolni tudi »trka ni bilo« (u₁ = v₁), zato je
pogoj u₁ ≠ v₁ povsod izrecno predpostavljen. Odboj od stene `Odboj`: os x je vzporedna s steno, os y kaže proti steni; sunek sile F·Δt =
m·v′ − m·v, sila stene nima komponente x (brez trenja), velikost hitrosti se ohrani, žogica prileti proti steni in odleti od nje.
Količine so realna števila v osnovnih enotah SI, enote so izpuščene; »≈« je dokazan z mejami (napaka največ pol zadnjega mesta).
Ni v Leanu: poskusi s kovanci in meritve na drči kot dejstva, kateri resnični trki so skoraj prožni, trenje in vrtenje pravih
kovancev, pretvorba v notranjo energijo (dokazana je le razlika kinetičnih energij), definicija Δp in definicija kinetične energije,
risbe, simulacija, zgodba, vrstni red korakov.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_1.ProzniTrkiInTrkiVRavnini

open Real (sin cos tan)
open scoped Real

/-- Velikost vektorja v ravnini. -/
noncomputable def vel (a : ℝ × ℝ) : ℝ := √(a.1 ^ 2 + a.2 ^ 2)
/-- Skalarni produkt; za neničelna vektorja je 0 natanko pri pravem kotu. -/
def pik (a b : ℝ × ℝ) : ℝ := a.1 * b.1 + a.2 * b.2
/-- Kot x stopinj v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180
/-- Vektor velikosti r pod kotom α stopinj glede na os x. -/
noncomputable def vek (r α : ℝ) : ℝ × ℝ := (r * cos (st α), r * sin (st α))
/-- Kinetična energija. -/
noncomputable def Wk (m v : ℝ) : ℝ := m * v ^ 2 / 2

/-- Prožni trk na premici: ohranita se gibalna količina in kinetična energija. -/
structure Prozni (m₁ m₂ v₁ v₂ u₁ u₂ : ℝ) : Prop where
  gibalna : m₁ * v₁ + m₂ * v₂ = m₁ * u₁ + m₂ * u₂
  energija : Wk m₁ v₁ + Wk m₂ v₂ = Wk m₁ u₁ + Wk m₂ u₂

/-- Prožni odboj od gladke stene, vzporedne z osjo x; os y kaže proti steni. -/
structure Odboj (m dt : ℝ) (v u F : ℝ × ℝ) : Prop where
  masa : 0 < m
  cas : 0 < dt
  sunek : dt • F = m • u - m • v
  gladka : F.1 = 0
  velikost : vel u = vel v
  proti : 0 < v.2
  od : u.2 < 0

/-- pomozno -/
theorem koren {x b d : ℝ} (hb : 0 ≤ b - d) (hd : 0 < d) (h1 : (b - d) ^ 2 < x) (h2 : x < (b + d) ^ 2) : |√x - b| < d := by
  have h3 := (Real.lt_sqrt hb).2 h1
  have h4 := (Real.sqrt_lt' (by linarith)).2 h2
  rw [abs_lt]; constructor <;> linarith

local macro "ocena" : tactic => `(tactic| (rw [abs_lt]; constructor <;> norm_num))
local macro "kor" : tactic => `(tactic| exact koren (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- pomozno -/
theorem cos30 : cos (st 30) = √3 / 2 := by
  rw [← Real.cos_pi_div_six]; congr 1; unfold st; ring
/-- pomozno -/
theorem sin30 : sin (st 30) = 1 / 2 := by
  rw [← Real.sin_pi_div_six]; congr 1; unfold st; ring
/-- pomozno -/
theorem cos60 : cos (st 60) = 1 / 2 := by
  rw [← Real.cos_pi_div_three]; congr 1; unfold st; ring
/-- pomozno -/
theorem sin60 : sin (st 60) = √3 / 2 := by
  rw [← Real.sin_pi_div_three]; congr 1; unfold st; ring
/-- pomozno -/
theorem koren3 : 1.73205 < √3 ∧ √3 < 1.73206 :=
  ⟨(Real.lt_sqrt (by norm_num)).2 (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩

/-- pomozno -/
theorem vel_vek {r : ℝ} (hr : 0 ≤ r) (α : ℝ) : vel (vek r α) = r := by
  unfold vel vek
  rw [show (r * cos (st α)) ^ 2 + (r * sin (st α)) ^ 2 = r ^ 2 * (sin (st α) ^ 2 + cos (st α) ^ 2) by ring,
    Real.sin_sq_add_cos_sq, mul_one, Real.sqrt_sq hr]

/-! ## Sunek sile kot vektor -/

/-- Pri stalni sili (2. Newtonov zakon F = m·a, a je odvod hitrosti) je F·Δt sprememba m·v, za vektorje.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#sunek-vektorsko
besedilo: »$$\vec F\,\Delta t = \Delta\vec p$$« -/
theorem sunek_vektorsko {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (m : ℝ) (F a : E) (v : ℝ → E)
    (hN : F = m • a) (hv : ∀ t, HasDerivAt v a t) (t dt : ℝ) : dt • F = m • v (t + dt) - m • v t := by
  have hd : ∀ t, HasDerivAt (fun x => v x - x • a) 0 t := fun t => by
    have h := (hv t).sub ((hasDerivAt_id t).smul_const a)
    simp only [id, one_smul, sub_self] at h
    exact h
  have h := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) (t + dt) t
  simp only [add_smul] at h
  have h2 : v (t + dt) = v t + dt • a := by
    rw [sub_eq_iff_eq_add] at h; rw [h]; abel
  rw [hN, h2, smul_add, smul_comm]; abel

example := sunek_vektorsko 2 (6 : ℝ) 3 (fun t => t * 3) (by norm_num)
  (fun t => by simpa using (hasDerivAt_id t).mul_const (3 : ℝ)) 0 1

/-- Komponenti hitrosti 10 m/s pod kotom 30° glede na steno.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#komponenti-hitrosti
besedilo: »**vzporedno s steno** $v_\parallel = v\cos 30^\circ \approx 8{,}66\,\mathrm{m/s}$ in **pravokotno na steno** $v_\perp = v\sin 30^\circ = 5\,\mathrm{m/s}$« -/
theorem komponenti_hitrosti : (vek 10 30).1 = 10 * cos (st 30) ∧ |(vek 10 30).1 - 8.66| < 0.005 ∧
    (vek 10 30).2 = 10 * sin (st 30) ∧ (vek 10 30).2 = 5 := by
  have h := koren3
  refine ⟨rfl, ?_, rfl, ?_⟩
  · simp only [vek]; rw [cos30, abs_lt]; constructor <;> norm_num <;> linarith
  · simp only [vek]; rw [sin30]; norm_num

/-- Pri odboju vzporedna komponenta ostane, pravokotna se obrne.
pomozno -/
theorem Odboj.komponenti {m dt : ℝ} {v u F : ℝ × ℝ} (h : Odboj m dt v u F) : u.1 = v.1 ∧ u.2 = -v.2 := by
  have h1 := congrArg Prod.fst h.sunek
  simp only [Prod.smul_fst, Prod.fst_sub, smul_eq_mul, h.gladka, mul_zero] at h1
  have e1 : u.1 = v.1 := mul_left_cancel₀ h.masa.ne' (by linarith)
  refine ⟨e1, ?_⟩
  have h2 := h.velikost
  unfold vel at h2
  rw [Real.sqrt_inj (by positivity) (by positivity), e1] at h2
  have h3 : (u.2 - v.2) * (u.2 + v.2) = 0 := by linarith
  rcases mul_eq_zero.1 h3 with h4 | h4
  · linarith [h.proti, h.od]
  · linarith

/-- Zgled odboja z danimi komponentami hitrosti (za dokaz izpolnljivosti).
pomozno -/
theorem vzorec {m dt x y : ℝ} (hm : 0 < m) (ht : 0 < dt) (hy : 0 < y) :
    Odboj m dt (x, y) (x, -y) (0, -(2 * m * y) / dt) := by
  refine ⟨hm, ht, ?_, rfl, by simp [vel], hy, by simpa using hy⟩
  ext
  · simp
  · simp only [Prod.smul_snd, Prod.snd_sub, smul_eq_mul]; field_simp; ring

/-- Iz sunka sile, ki deluje le pravokotno na steno, in ohranjene velikosti hitrosti sledi odbojni zakon.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#odbojni-zakon
besedilo: »Vzporedna komponenta se zato ne spremeni, pravokotna pa se obrne.« -/
theorem odbojni_zakon (m dt : ℝ) (v u F : ℝ × ℝ) (h : Odboj m dt v u F) : u.1 = v.1 ∧ u.2 = -v.2 := h.komponenti

example := odbojni_zakon 1 1 _ _ _ (vzorec (x := 3) (y := 4) (by norm_num) (by norm_num) (by norm_num))

/-- Razlika vektorjev je natanko puščica d, za katero je p + d = p′.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#razlika-vektorjev
besedilo: »saj velja $\vec p + \Delta\vec p = \vec p\,'$« -/
theorem razlika_vektorjev (p q d : ℝ × ℝ) : p + d = q ↔ d = q - p := by
  rw [eq_sub_iff_add_eq, add_comm]

/-- Sprememba gibalne količine pri odboju: komponenti 0 in −2·m·v⊥, velikost 2·m·v⊥, smer sile stene, ki je pravokotna
na steno in kaže od nje.
pomozno -/
theorem Odboj.sprememba {m dt : ℝ} {v u F : ℝ × ℝ} (h : Odboj m dt v u F) :
    m • u - m • v = (0, -(2 * m * v.2)) ∧ vel (m • u - m • v) = 2 * m * v.2 ∧ F.1 = 0 ∧ F.2 < 0 ∧ vel F = 2 * m * v.2 / dt := by
  obtain ⟨h1, h2⟩ := h.komponenti
  have hp : 0 < 2 * m * v.2 := mul_pos (mul_pos two_pos h.masa) h.proti
  have e : m • u - m • v = (0, -(2 * m * v.2)) := by
    ext
    · simp [h1]
    · simp only [Prod.snd_sub, Prod.smul_snd, smul_eq_mul, h2]; ring
  have e2 : dt * F.2 = -(2 * m * v.2) := by
    have := congrArg Prod.snd (h.sunek.trans e); simpa using this
  have e3 : F.2 = -(2 * m * v.2 / dt) := by rw [← neg_div, eq_div_iff h.cas.ne']; linarith
  have hq : 0 < 2 * m * v.2 / dt := div_pos hp h.cas
  refine ⟨e, ?_, h.gladka, by rw [e3]; linarith, ?_⟩
  · rw [e]; unfold vel; simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, zero_add, neg_sq]
    exact Real.sqrt_sq hp.le
  · unfold vel; rw [h.gladka, e3]
    simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, zero_add, neg_sq]
    exact Real.sqrt_sq hq.le

/-- Pravokotna komponenta gre z +m·v⊥ na −m·v⊥, vzporedna ostane; Δp je velika 2·m·v⊥ in ima smer sunka stene (od stene).
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#sprememba-gibalne
besedilo: »Pravokotna komponenta gibalne količine se spremeni z $+m v_\perp$ na $-m v_\perp$, zato je sprememba velika $\Delta p = 2\,m\,v_\perp$. Vzporedna se ne spremeni. Smer $\Delta\vec p$ je smer sunka stene, torej pravokotno od stene« -/
theorem sprememba_gibalne (m dt : ℝ) (v u F : ℝ × ℝ) (h : Odboj m dt v u F) :
    m * u.2 = -(m * v.2) ∧ vel (m • u - m • v) = 2 * m * v.2 ∧ m * u.1 = m * v.1 ∧ m • u - m • v = dt • F ∧
      (m • u - m • v).1 = 0 ∧ (m • u - m • v).2 < 0 := by
  obtain ⟨h1, h2⟩ := h.komponenti
  have hp : 0 < 2 * m * v.2 := mul_pos (mul_pos two_pos h.masa) h.proti
  refine ⟨by rw [h2]; ring, h.sprememba.2.1, by rw [h1], h.sunek.symm, ?_, ?_⟩ <;> rw [h.sprememba.1]
  simpa using hp

example := sprememba_gibalne 1 1 _ _ _ (vzorec (x := 3) (y := 4) (by norm_num) (by norm_num) (by norm_num))

/-- Pravokotni let (v⊥ = 10): dvakrat večja sprememba kot pri 30° z enako velikostjo hitrosti.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#pravokotni-let
besedilo: »Dvakrat večji. Zdaj je vsa hitrost pravokotna na steno, $v_\perp = 10\,\mathrm{m/s}$« -/
theorem pravokotni_let (m dt dt' : ℝ) (v u F u' F' : ℝ × ℝ) (h : Odboj m dt (vek 10 30) u F) (h' : Odboj m dt' v u' F')
    (hv : vel v = 10) (h0 : v.1 = 0) :
    v.2 = 10 ∧ vel (m • u' - m • v) = 2 * vel (m • u - m • vek 10 30) := by
  have e : v.2 = 10 := by
    unfold vel at hv
    rw [h0] at hv
    simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, zero_add] at hv
    rwa [Real.sqrt_sq h'.proti.le] at hv
  refine ⟨e, ?_⟩
  rw [h'.sprememba.2.1, h.sprememba.2.1, e, komponenti_hitrosti.2.2.2]; ring

/-- Odboj hitrosti 10 m/s pod 30° obstaja (priča za izpolnljivost).
pomozno -/
theorem prica30 {m dt : ℝ} (hm : 0 < m) (ht : 0 < dt) :
    Odboj m dt (vek 10 30) ((vek 10 30).1, -(vek 10 30).2) (0, -(2 * m * (vek 10 30).2) / dt) :=
  vzorec hm ht (by rw [sin30]; norm_num)

example := pravokotni_let 1 1 1 (0, 10) _ _ _ _ (prica30 (by norm_num) (by norm_num))
  (vzorec (x := 0) (y := 10) (by norm_num) (by norm_num) (by norm_num))
  (by unfold vel; rw [Real.sqrt_eq_iff_eq_sq] <;> norm_num) rfl

/-- Žogica 2,7 g pravokotno z 10 m/s.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#pravokotno-stevilo
besedilo: »$$\Delta p = 2 \cdot 0{,}0027 \cdot 10 = 0{,}054$$« -/
theorem pravokotno_stevilo (dt : ℝ) (v u F : ℝ × ℝ) (h : Odboj 0.0027 dt v u F) (hv : v.2 = 10) :
    vel ((0.0027 : ℝ) • u - (0.0027 : ℝ) • v) = 2 * 0.0027 * 10 ∧ (2 * 0.0027 * 10 : ℝ) = 0.054 := by
  rw [h.sprememba.2.1, hv]; norm_num

example := pravokotno_stevilo 1 _ _ _ (vzorec (x := 0) (y := 10) (by norm_num) (by norm_num) (by norm_num)) rfl

/-- Žogica 2,7 g pod 30° z 10 m/s.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#posevno-stevilo
besedilo: »Pri poševnem odboju je bila $0{,}027\,\mathrm{N\,s}$« -/
theorem posevno_stevilo (dt : ℝ) (u F : ℝ × ℝ) (h : Odboj 0.0027 dt (vek 10 30) u F) :
    vel ((0.0027 : ℝ) • u - (0.0027 : ℝ) • vek 10 30) = 0.027 := by
  rw [h.sprememba.2.1, komponenti_hitrosti.2.2.2]; norm_num

example := posevno_stevilo 1 _ _ (prica30 (by norm_num) (by norm_num))

/-! ## Prožni trk na premici -/

/-- Vrstica A: meritve izpolnijo obe ohranitvi (prožni trk).
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#vrstica-a
besedilo: »| A: $0{,}2$; $0{,}2$ | $0{,}6$; $0$ | $0$; $0{,}6$ |« -/
theorem vrstica_a : Prozni 0.2 0.2 0.6 0 0 0.6 := ⟨by norm_num, by norm_num [Wk]⟩
/-- Vrstica B.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#vrstica-b
besedilo: »| B: $0{,}2$; $0{,}6$ | $0{,}6$; $0$ | $-0{,}3$; $0{,}3$ |« -/
theorem vrstica_b : Prozni 0.2 0.6 0.6 0 (-0.3) 0.3 := ⟨by norm_num, by norm_num [Wk]⟩
/-- Vrstica C.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#vrstica-c
besedilo: »| C: $0{,}6$; $0{,}2$ | $0{,}6$; $0$ | $0{,}3$; $0{,}9$ |« -/
theorem vrstica_c : Prozni 0.6 0.2 0.6 0 0.3 0.9 := ⟨by norm_num, by norm_num [Wk]⟩

/-- Kinetične energije pred in po za vrstice A, B, C.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#energije-tabele
besedilo: »Pri A in B dobiš pred in po $0{,}036\,\mathrm{J}$, pri C pred in po $0{,}108\,\mathrm{J}$« -/
theorem energije_tabele : (Wk 0.2 0.6 + Wk 0.2 0 = 0.036 ∧ Wk 0.2 0 + Wk 0.2 0.6 = 0.036) ∧
    (Wk 0.2 0.6 + Wk 0.6 0 = 0.036 ∧ Wk 0.2 (-0.3) + Wk 0.6 0.3 = 0.036) ∧
    (Wk 0.6 0.6 + Wk 0.2 0 = 0.108 ∧ Wk 0.6 0.3 + Wk 0.2 0.9 = 0.108) := by norm_num [Wk]

/-- Kosa ledu: skupna hitrost sledi iz ohranitve gibalne količine; energija pred in po.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#kosa-ledu
besedilo: »kjer se kosa ledu po $2\,\mathrm{kg}$ s hitrostma $4$ in $-1\,\mathrm{m/s}$ sprimeta in nadaljujeta z $1{,}5\,\mathrm{m/s}$: pred trkom imata $17\,\mathrm{J}$, po njem le $4{,}5\,\mathrm{J}$« -/
theorem kosa_ledu (w : ℝ) (h : 2 * 4 + 2 * (-1) = 2 * w + 2 * w) :
    w = 1.5 ∧ Wk 2 4 + Wk 2 (-1) = 17 ∧ Wk 2 w + Wk 2 w = 4.5 := by
  have e : w = 1.5 := by norm_num; linarith
  rw [e]; norm_num [Wk]

example := kosa_ledu 1.5 (by norm_num)

/-- Ohranitev gibalne količine iz 3. Newtonovega zakona: sunka S₁, S₂, ki ju telesi dobita, sta nasprotno enaka.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#ohranitev-gibalne
besedilo: »$$m_1 v_1 + m_2 v_2 = m_1 v_1' + m_2 v_2'$$« -/
theorem ohranitev_gibalne (m₁ m₂ v₁ v₂ u₁ u₂ S₁ S₂ : ℝ) (h1 : S₁ = m₁ * u₁ - m₁ * v₁) (h2 : S₂ = m₂ * u₂ - m₂ * v₂)
    (h3 : S₁ = -S₂) : m₁ * v₁ + m₂ * v₂ = m₁ * u₁ + m₂ * u₂ := by linarith

example := ohranitev_gibalne 0.2 0.6 0.6 0 (-0.3) 0.3 (-0.18) 0.18 (by norm_num) (by norm_num) (by norm_num)

/-- V vseh treh vrsticah je hitrost približevanja 0,6 in razmikanja 0,6.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#relativna-v-tabeli
besedilo: »Drsnika se pred trkom približujeta z $0{,}6\,\mathrm{m/s}$ in se po njem razmikata z $0{,}6\,\mathrm{m/s}$, v vseh treh vrsticah« -/
theorem relativna_v_tabeli : ((0.6 : ℝ) - 0 = 0.6 ∧ (0.6 : ℝ) - 0 = 0.6) ∧ ((0.6 : ℝ) - 0 = 0.6 ∧ (0.3 : ℝ) - (-0.3) = 0.6) ∧
    ((0.6 : ℝ) - 0 = 0.6 ∧ (0.9 : ℝ) - 0.3 = 0.6) := by norm_num

/-- Preurejena ohranitev gibalne količine.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#preurejena-gibalna
besedilo: »$$m_1 (v_1 - v_1') = m_2 (v_2' - v_2)$$« -/
theorem preurejena_gibalna (m₁ m₂ v₁ v₂ u₁ u₂ : ℝ) :
    m₁ * v₁ + m₂ * v₂ = m₁ * u₁ + m₂ * u₂ ↔ m₁ * (v₁ - u₁) = m₂ * (u₂ - v₂) := by constructor <;> intro h <;> linarith

/-- Preurejena ohranitev kinetične energije.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#preurejena-energija
besedilo: »$$m_1 (v_1^2 - v_1'^2) = m_2 (v_2'^2 - v_2^2)$$« -/
theorem preurejena_energija (m₁ m₂ v₁ v₂ u₁ u₂ : ℝ) :
    m₁ * v₁ ^ 2 / 2 + m₂ * v₂ ^ 2 / 2 = m₁ * u₁ ^ 2 / 2 + m₂ * u₂ ^ 2 / 2 ↔
      m₁ * (v₁ ^ 2 - u₁ ^ 2) = m₂ * (u₂ ^ 2 - v₂ ^ 2) := by constructor <;> intro h <;> linarith

/-- Deljenje enačb: dovoljeno, ker je m₁ ≠ 0 in u₁ ≠ v₁ (trk se je zgodil).
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#deljenje-enacb
besedilo: »je razlika kvadratov, $v_1^2 - v_1'^2 = (v_1 - v_1')(v_1 + v_1')$. Hitrosti se pri trku spremenita ($v_1' \ne v_1$), zato drugo enačbo delimo s prvo in dobimo $v_1 + v_1' = v_2 + v_2'$« -/
theorem deljenje_enacb (m₁ m₂ v₁ v₂ u₁ u₂ : ℝ) (hm : m₁ ≠ 0) (hu : u₁ ≠ v₁) (h : Prozni m₁ m₂ v₁ v₂ u₁ u₂) :
    v₁ ^ 2 - u₁ ^ 2 = (v₁ - u₁) * (v₁ + u₁) ∧ v₁ + u₁ = v₂ + u₂ := by
  refine ⟨by ring, ?_⟩
  have h1 := (preurejena_gibalna ..).1 h.gibalna
  have h2 := (preurejena_energija ..).1 h.energija
  have h0 : m₁ * (v₁ - u₁) ≠ 0 := mul_ne_zero hm (sub_ne_zero.2 hu.symm)
  refine mul_left_cancel₀ h0 ?_
  linear_combination h2 - (v₂ + u₂) * h1

example := deljenje_enacb 0.2 0.6 0.6 0 (-0.3) 0.3 (by norm_num) (by norm_num) vrstica_b

/-- Pri ohranjeni gibalni količini in pravem trku (u₁ ≠ v₁, m₁ ≠ 0) je trk prožen natanko tedaj, ko sta hitrosti približevanja
in razmikanja enaki.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#relativna-hitrost
besedilo: »$$v_1 - v_2 = v_2' - v_1'$$« -/
theorem relativna_hitrost (m₁ m₂ v₁ v₂ u₁ u₂ : ℝ) (hm : m₁ ≠ 0) (hu : u₁ ≠ v₁)
    (h : m₁ * v₁ + m₂ * v₂ = m₁ * u₁ + m₂ * u₂) : Prozni m₁ m₂ v₁ v₂ u₁ u₂ ↔ v₁ - v₂ = u₂ - u₁ := by
  constructor
  · intro H; linarith [(deljenje_enacb m₁ m₂ v₁ v₂ u₁ u₂ hm hu H).2]
  · intro H
    refine ⟨h, (preurejena_energija ..).2 ?_⟩
    have h1 := (preurejena_gibalna ..).1 h
    linear_combination (v₁ + u₁) * h1 + m₂ * (u₂ - v₂) * H

example := relativna_hitrost 0.2 0.6 0.6 0 (-0.3) 0.3 (by norm_num) (by norm_num) (by norm_num)

/-- Splošna rešitev prožnega trka.
pomozno -/
theorem resitev {m₁ m₂ v₁ v₂ u₁ u₂ : ℝ} (h1 : 0 < m₁) (h2 : 0 < m₂) (hu : u₁ ≠ v₁) (h : Prozni m₁ m₂ v₁ v₂ u₁ u₂) :
    u₁ = ((m₁ - m₂) * v₁ + 2 * m₂ * v₂) / (m₁ + m₂) ∧ u₂ = u₁ + (v₁ - v₂) := by
  have hr := (deljenje_enacb m₁ m₂ v₁ v₂ u₁ u₂ h1.ne' hu h).2
  have e : u₂ = u₁ + (v₁ - v₂) := by linarith
  refine ⟨?_, e⟩
  have h3 := h.gibalna
  rw [e] at h3
  rw [eq_div_iff (by linarith)]; linarith

/-- Enačbi za prožni trk (tudi za v₂ ≠ 0) imata natanko eno rešitev (m₁ + m₂ ≠ 0).
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#linearni-enacbi
besedilo: »Pri prožnem trku je **hitrost razmikanja enaka hitrosti približevanja**. Skupaj z ohranitvijo gibalne količine da dve linearni enačbi za neznanki $v_1'$ in $v_2'$« -/
theorem linearni_enacbi (m₁ m₂ v₁ v₂ : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) :
    (∀ u₁ u₂, u₁ ≠ v₁ → Prozni m₁ m₂ v₁ v₂ u₁ u₂ → u₂ - u₁ = v₁ - v₂) ∧
      ∃! u : ℝ × ℝ, m₁ * v₁ + m₂ * v₂ = m₁ * u.1 + m₂ * u.2 ∧ v₁ - v₂ = u.2 - u.1 := by
  have hs : m₁ + m₂ ≠ 0 := by linarith
  refine ⟨fun u₁ u₂ hu h => by linarith [(resitev h1 h2 hu h).2], ?_⟩
  refine ⟨(((m₁ - m₂) * v₁ + 2 * m₂ * v₂) / (m₁ + m₂), ((m₁ - m₂) * v₁ + 2 * m₂ * v₂) / (m₁ + m₂) + (v₁ - v₂)),
    ⟨?_, ?_⟩, ?_⟩
  · field_simp; ring
  · ring
  · rintro ⟨a, b⟩ ⟨e1, e2⟩
    simp only at e1 e2
    have ea : a = ((m₁ - m₂) * v₁ + 2 * m₂ * v₂) / (m₁ + m₂) := by
      rw [eq_div_iff hs]; linear_combination -e1 + m₂ * e2
    rw [Prod.mk.injEq]
    exact ⟨ea, by rw [← ea]; linarith⟩

example := linearni_enacbi 0.2 0.6 0.6 0 (by norm_num) (by norm_num)
example := (linearni_enacbi 0.2 0.6 0.6 0 (by norm_num) (by norm_num)).1 _ _ (by norm_num) vrstica_b

/-- Mirujoče drugo telo: hitrost prvega po trku.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#hitrost-prvega
besedilo: »$$v_1' = \frac{m_1 - m_2}{m_1 + m_2}\,v_1$$« -/
theorem hitrost_prvega (m₁ m₂ v₁ u₁ u₂ : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (hu : u₁ ≠ v₁) (h : Prozni m₁ m₂ v₁ 0 u₁ u₂) :
    u₁ = (m₁ - m₂) / (m₁ + m₂) * v₁ := by
  rw [(resitev h1 h2 hu h).1]; ring

example := hitrost_prvega 0.2 0.6 0.6 (-0.3) 0.3 (by norm_num) (by norm_num) (by norm_num) vrstica_b

/-- Mirujoče drugo telo: hitrost drugega po trku; par iz obeh obrazcev je res prožni trk.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#hitrost-drugega
besedilo: »$$v_2' = \frac{2\,m_1}{m_1 + m_2}\,v_1$$« -/
theorem hitrost_drugega (m₁ m₂ v₁ : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) :
    (∀ u₁ u₂, u₁ ≠ v₁ → Prozni m₁ m₂ v₁ 0 u₁ u₂ → u₂ = 2 * m₁ / (m₁ + m₂) * v₁) ∧
      Prozni m₁ m₂ v₁ 0 ((m₁ - m₂) / (m₁ + m₂) * v₁) (2 * m₁ / (m₁ + m₂) * v₁) := by
  have hs : m₁ + m₂ ≠ 0 := by linarith
  refine ⟨fun u₁ u₂ hu h => ?_, ⟨?_, ?_⟩⟩
  · rw [(resitev h1 h2 hu h).2, hitrost_prvega m₁ m₂ v₁ u₁ u₂ h1 h2 hu h]; field_simp; ring
  · field_simp; ring
  · unfold Wk; field_simp; ring

example := hitrost_drugega 0.2 0.6 0.6 (by norm_num) (by norm_num)
example := (hitrost_drugega 0.2 0.6 0.6 (by norm_num) (by norm_num)).1 (-0.3) 0.3 (by norm_num) vrstica_b

/-- Enaki masi: izmenjava hitrosti, za poljuben v₂; pri v₂ = 0 se prvi ustavi.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#enaki-masi
besedilo: »**Enaki masi** ($m_1 = m_2$): $v_1' = 0$, $v_2' = v_1$. Telesi si izmenjata hitrosti« -/
theorem enaki_masi (m v₁ v₂ u₁ u₂ : ℝ) (hm : 0 < m) (hu : u₁ ≠ v₁) (h : Prozni m m v₁ v₂ u₁ u₂) :
    u₁ = v₂ ∧ u₂ = v₁ ∧ (v₂ = 0 → u₁ = 0 ∧ u₂ = v₁) := by
  have e := resitev hm hm hu h
  have e1 : u₁ = v₂ := by rw [e.1]; field_simp; ring
  have e2 : u₂ = v₁ := by rw [e.2, e1]; ring
  exact ⟨e1, e2, fun h0 => ⟨by rw [e1, h0], e2⟩⟩

example := enaki_masi 0.2 0.6 0 0 0.6 (by norm_num) (by norm_num) vrstica_a
example := (enaki_masi 0.2 0.6 0 0 0.6 (by norm_num) (by norm_num) vrstica_a).2.2 rfl

/-- Napaka približka je največ 2·(m₁/m₂)·|v₁|, torej poljubno majhna, ko je m₂ ≫ m₁.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#lahko-v-tezko
besedilo: »**Lahko telo zadene zelo težko** ($m_2 \gg m_1$): $v_1' \approx -v_1$, $v_2' \approx 0$« -/
theorem lahko_v_tezko (m₁ m₂ v₁ u₁ u₂ : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (hu : u₁ ≠ v₁) (h : Prozni m₁ m₂ v₁ 0 u₁ u₂) :
    |u₁ - (-v₁)| ≤ 2 * (m₁ / m₂) * |v₁| ∧ |u₂ - 0| ≤ 2 * (m₁ / m₂) * |v₁| := by
  have hs : 0 < m₁ + m₂ := by linarith
  have hk : 2 * m₁ / (m₁ + m₂) ≤ 2 * (m₁ / m₂) := by
    rw [← mul_div_assoc]; exact div_le_div_of_nonneg_left (by linarith) h2 (by linarith)
  have e1 : u₁ - (-v₁) = 2 * m₁ / (m₁ + m₂) * v₁ := by
    rw [hitrost_prvega m₁ m₂ v₁ u₁ u₂ h1 h2 hu h]; field_simp; ring
  rw [e1, sub_zero, (hitrost_drugega m₁ m₂ v₁ h1 h2).1 u₁ u₂ hu h, abs_mul, abs_of_pos (by positivity)]
  exact ⟨mul_le_mul_of_nonneg_right hk (abs_nonneg _), mul_le_mul_of_nonneg_right hk (abs_nonneg _)⟩

example := lahko_v_tezko 0.2 0.6 0.6 (-0.3) 0.3 (by norm_num) (by norm_num) (by norm_num) vrstica_b

/-- Napaka približka je največ 2·(m₂/m₁)·|v₁|; za m₁ > m₂ in v₁ > 0 lahko telo odleti hitreje, kot je priletelo težko.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#tezko-v-lahko
besedilo: »**Težko telo zadene lahko** ($m_1 \gg m_2$): $v_1' \approx v_1$, $v_2' \approx 2\,v_1$. Lahko telo odleti s skoraj dvojno hitrostjo težkega; zato žogica za golf po udarcu leti hitreje od glave palice« -/
theorem tezko_v_lahko (m₁ m₂ v₁ u₁ u₂ : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (hu : u₁ ≠ v₁) (h : Prozni m₁ m₂ v₁ 0 u₁ u₂) :
    |u₁ - v₁| ≤ 2 * (m₂ / m₁) * |v₁| ∧ |u₂ - 2 * v₁| ≤ 2 * (m₂ / m₁) * |v₁| ∧ (m₂ < m₁ → 0 < v₁ → v₁ < u₂) := by
  have hs : 0 < m₁ + m₂ := by linarith
  have hk : 2 * m₂ / (m₁ + m₂) ≤ 2 * (m₂ / m₁) := by
    rw [← mul_div_assoc]; exact div_le_div_of_nonneg_left (by linarith) h1 (by linarith)
  have e2 := (hitrost_drugega m₁ m₂ v₁ h1 h2).1 u₁ u₂ hu h
  have e1 : u₁ - v₁ = -(2 * m₂ / (m₁ + m₂) * v₁) := by
    rw [hitrost_prvega m₁ m₂ v₁ u₁ u₂ h1 h2 hu h]; field_simp; ring
  have e3 : u₂ - 2 * v₁ = -(2 * m₂ / (m₁ + m₂) * v₁) := by rw [e2]; field_simp; ring
  rw [e1, e3, abs_neg, abs_mul, abs_of_pos (by positivity)]
  refine ⟨mul_le_mul_of_nonneg_right hk (abs_nonneg _), mul_le_mul_of_nonneg_right hk (abs_nonneg _), fun hm hv => ?_⟩
  rw [e2, div_mul_eq_mul_div, lt_div_iff₀ hs]; nlinarith

example := tezko_v_lahko 0.6 0.2 0.6 0.3 0.9 (by norm_num) (by norm_num) (by norm_num) vrstica_c
example := (tezko_v_lahko 0.6 0.2 0.6 0.3 0.9 (by norm_num) (by norm_num) (by norm_num) vrstica_c).2.2 (by norm_num) (by norm_num)

/-- Cent (2,3 g) v mirujoč kovanec za 2 evra (8,5 g): nazaj, po velikosti manj kot prej (v₁ > 0).
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#cent-v-evra
besedilo: »Manjša in kaže nazaj. $v_1' = \frac{2{,}3 - 8{,}5}{10{,}8}\,v_1 \approx -0{,}57\,v_1$« -/
theorem cent_v_evra (v₁ u₁ u₂ : ℝ) (hv : 0 < v₁) (hu : u₁ ≠ v₁) (h : Prozni 2.3 8.5 v₁ 0 u₁ u₂) :
    u₁ < 0 ∧ |u₁| < |v₁| ∧ u₁ = (2.3 - 8.5) / 10.8 * v₁ ∧ |((2.3 - 8.5) / 10.8 : ℝ) - (-0.57)| < 0.005 := by
  have e : u₁ = (2.3 - 8.5) / 10.8 * v₁ := by
    rw [hitrost_prvega 2.3 8.5 v₁ u₁ u₂ (by norm_num) (by norm_num) hu h]; norm_num
  have hn : u₁ < 0 := by rw [e]; exact mul_neg_of_neg_of_pos (by norm_num) hv
  refine ⟨hn, ?_, e, by ocena⟩
  rw [abs_of_neg hn, abs_of_pos hv, e]; norm_num; linarith

example := cent_v_evra 1 _ _ (by norm_num) (by norm_num) (hitrost_drugega 2.3 8.5 1 (by norm_num) (by norm_num)).2

/-- Nastavitev simulacije: hitrosti po trku in energija 4,5 J pred in po.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#simulacija-napoved
besedilo: »Napovej z zgornjima izrazoma: $v_1' = -2\,\mathrm{m/s}$, $v_2' = 1\,\mathrm{m/s}$. Zaženi in preveri, da se izpiše kinetična energija $4{,}5\,\mathrm{J}$ pred trkom in po njem« -/
theorem simulacija_napoved (u₁ u₂ : ℝ) (hu : u₁ ≠ 3) (h : Prozni 1 5 3 0 u₁ u₂) :
    u₁ = -2 ∧ u₂ = 1 ∧ Wk 1 3 + Wk 5 0 = 4.5 ∧ Wk 1 u₁ + Wk 5 u₂ = 4.5 := by
  have e1 : u₁ = -2 := by rw [hitrost_prvega 1 5 3 u₁ u₂ (by norm_num) (by norm_num) hu h]; norm_num
  have e2 : u₂ = 1 := by rw [(hitrost_drugega 1 5 3 (by norm_num) (by norm_num)).1 u₁ u₂ hu h]; norm_num
  rw [e1, e2]; norm_num [Wk]

example := simulacija_napoved (-2) 1 (by norm_num) ⟨by norm_num, by norm_num [Wk]⟩

/-! ## Trki v ravnini -/

/-- Vektorja sta enaka natanko tedaj, ko sta enaki obe komponenti.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#enakost-vektorjev
besedilo: »Vektorja sta enaka, kadar sta enaki obe komponenti« -/
theorem enakost_vektorjev (a b : ℝ × ℝ) : a = b ↔ a.1 = b.1 ∧ a.2 = b.2 := Prod.ext_iff

/-- Komponenta x vektorske ohranitve; skupaj s komponento y ji je enakovredna.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#ohranitev-x
besedilo: »$$p_{1x} + p_{2x} = p_{1x}' + p_{2x}'$$« -/
theorem ohranitev_x (p₁ p₂ q₁ q₂ : ℝ × ℝ) :
    (p₁ + p₂ = q₁ + q₂ → p₁.1 + p₂.1 = q₁.1 + q₂.1) ∧
      (p₁ + p₂ = q₁ + q₂ ↔ p₁.1 + p₂.1 = q₁.1 + q₂.1 ∧ p₁.2 + p₂.2 = q₁.2 + q₂.2) :=
  ⟨fun h => congrArg Prod.fst h, Prod.ext_iff⟩

example := (ohranitev_x (1, 2) (3, 4) (4, 6) (0, 0)).1 (by norm_num)

/-- Komponenta y vektorske ohranitve.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#ohranitev-y
besedilo: »$$p_{1y} + p_{2y} = p_{1y}' + p_{2y}'$$« -/
theorem ohranitev_y (p₁ p₂ q₁ q₂ : ℝ × ℝ) (h : p₁ + p₂ = q₁ + q₂) : p₁.2 + p₂.2 = q₁.2 + q₂.2 := congrArg Prod.snd h

example := ohranitev_y (1, 2) (3, 4) (4, 6) (0, 0) (by norm_num)

/-- Komponenti iz velikosti p > 0 in kota α; obratno velikost po Pitagorovem izreku in, kadar je cos α ≠ 0, tan α = p_y/p_x
(pri cos α = 0 sta v Leanu obe strani 0, trditev je tam brez pomena).
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#komponente-in-nazaj
besedilo: »Komponente dobimo s kotnimi funkcijami kot pri silah ($p_x = p\cos\alpha$, $p_y = p\sin\alpha$). Iz komponent po trku izračunamo velikost s Pitagorovim izrekom in smer s tangensom« -/
theorem komponente_in_nazaj (p α : ℝ) (hp : 0 < p) :
    vek p α = (p * cos (st α), p * sin (st α)) ∧ √((vek p α).1 ^ 2 + (vek p α).2 ^ 2) = p ∧
      tan (st α) = (vek p α).2 / (vek p α).1 := by
  refine ⟨rfl, vel_vek hp.le α, ?_⟩
  simp only [vek]; rw [mul_div_mul_left _ _ hp.ne', Real.tan_eq_sin_div_cos]

example := komponente_in_nazaj 5 30 (by norm_num)

/-! ## Primer 1: žogica ob ploščice -/

/-- Obrazec: odboj hitrosti v pod kotom α glede na steno; Δp = m·v′ − m·v je pravokotna na steno, F = Δp/Δt.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#obrazec-zogica
besedilo: »$\Delta\vec p = m\,\vec v' - m\,\vec v$, pravokotno na steno $\Delta p = 2\,m\,v\sin\alpha$; $F = \frac{\Delta p}{\Delta t}$« -/
theorem obrazec_zogica (m dt v α : ℝ) (u F : ℝ × ℝ) (h : Odboj m dt (vek v α) u F) :
    (m • u - m • vek v α).1 = 0 ∧ vel (m • u - m • vek v α) = 2 * m * v * sin (st α) ∧
      vel F = vel (m • u - m • vek v α) / dt := by
  refine ⟨by rw [h.sprememba.1], by rw [h.sprememba.2.1]; simp only [vek]; ring, by rw [h.sprememba.2.2.2.2, h.sprememba.2.1]⟩

example := obrazec_zogica 1 1 10 30 _ _ (prica30 (by norm_num) (by norm_num))

/-- 1. korak: vzporedna komponenta gibalne količine pred odbojem in po njem.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#zogica-vzporedna
besedilo: »$$p_\parallel = 0{,}0027 \cdot 8{,}66 \approx 0{,}0234\,\mathrm{kg\,m/s}$$« -/
theorem zogica_vzporedna (dt : ℝ) (u F : ℝ × ℝ) (h : Odboj 0.0027 dt (vek 10 30) u F) :
    0.0027 * u.1 = 0.0027 * (vek 10 30).1 ∧ |(0.0027 * 8.66 : ℝ) - 0.0234| < 0.00005 ∧ |0.0027 * u.1 - 0.0234| < 0.00005 := by
  have e := h.komponenti.1
  have h1 := abs_lt.1 komponenti_hitrosti.2.1
  norm_num at h1
  refine ⟨by rw [e], by ocena, ?_⟩
  rw [e, abs_lt]; constructor <;> norm_num <;> linarith

example := zogica_vzporedna 1 _ _ (prica30 (by norm_num) (by norm_num))

/-- 2. korak: pravokotna komponenta m·v pred odbojem; po njem je nasprotno enaka.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#zogica-pravokotna
besedilo: »$$p_\perp = m\,v\sin 30^\circ$$« -/
theorem zogica_pravokotna (m dt v : ℝ) (u F : ℝ × ℝ) (h : Odboj m dt (vek v 30) u F) :
    m * (vek v 30).2 = m * v * sin (st 30) ∧ m * u.2 = -(m * v * sin (st 30)) := by
  rw [h.komponenti.2]; simp only [vek]; constructor <;> ring

example := zogica_pravokotna 1 1 10 _ _ (prica30 (by norm_num) (by norm_num))

/-- 2. korak, vrednost.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#zogica-pravokotna-stevilo
besedilo: »$$p_\perp = 0{,}0027 \cdot 5 = 0{,}0135\,\mathrm{kg\,m/s}$$« -/
theorem zogica_pravokotna_stevilo : 0.0027 * (vek 10 30).2 = 0.0027 * 5 ∧ (0.0027 * 5 : ℝ) = 0.0135 := by
  rw [komponenti_hitrosti.2.2.2]; norm_num

/-- 3. korak: sprememba, pravokotno od stene.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#zogica-sprememba
besedilo: »Sprememba: $\Delta p = 2 \cdot 0{,}0135 = 0{,}027\,\mathrm{N\,s}$, usmerjena pravokotno od stene« -/
theorem zogica_sprememba (dt : ℝ) (u F : ℝ × ℝ) (h : Odboj 0.0027 dt (vek 10 30) u F) :
    vel ((0.0027 : ℝ) • u - (0.0027 : ℝ) • vek 10 30) = 2 * 0.0135 ∧ (2 * 0.0135 : ℝ) = 0.027 ∧
      ((0.0027 : ℝ) • u - (0.0027 : ℝ) • vek 10 30).1 = 0 ∧ ((0.0027 : ℝ) • u - (0.0027 : ℝ) • vek 10 30).2 < 0 :=
  ⟨by rw [posevno_stevilo dt u F h]; norm_num, by norm_num, (sprememba_gibalne _ _ _ _ _ h).2.2.2.2⟩

example := zogica_sprememba 1 _ _ (prica30 (by norm_num) (by norm_num))

/-- 4. korak: povprečna sila pri Δt = 1 ms.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#zogica-sila
besedilo: »Sila: $F = \frac{0{,}027}{0{,}001} = 27\,\mathrm{N}$, prav tako pravokotno od stene.« -/
theorem zogica_sila (u F : ℝ × ℝ) (h : Odboj 0.0027 0.001 (vek 10 30) u F) :
    vel F = 0.027 / 0.001 ∧ (0.027 / 0.001 : ℝ) = 27 ∧ F.1 = 0 ∧ F.2 < 0 := by
  rw [(obrazec_zogica _ _ _ _ _ _ h).2.2, posevno_stevilo _ _ _ h]
  exact ⟨rfl, by norm_num, h.sprememba.2.2.1, h.sprememba.2.2.2.1⟩

example := zogica_sila _ _ (prica30 (by norm_num) (by norm_num))

/-- 5. korak: odgovor; teža je m·g z g = 9,81, razmerje 27 : teža je okoli 1000 (na stotice).
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#zogica-odgovor
besedilo: »Odgovor: $\Delta\vec p$ je velika $0{,}027\,\mathrm{N\,s}$ in kaže pravokotno od stene; stena deluje na žogico s povprečno silo $27\,\mathrm{N}$, kar je okoli $1000$-krat več od teže žogice ($0{,}026\,\mathrm{N}$).« -/
theorem zogica_odgovor (u F : ℝ × ℝ) (h : Odboj 0.0027 0.001 (vek 10 30) u F) :
    vel ((0.0027 : ℝ) • u - (0.0027 : ℝ) • vek 10 30) = 0.027 ∧ ((0.0027 : ℝ) • u - (0.0027 : ℝ) • vek 10 30).1 = 0 ∧
      ((0.0027 : ℝ) • u - (0.0027 : ℝ) • vek 10 30).2 < 0 ∧ vel F = 27 ∧ |(0.0027 * 9.81 : ℝ) - 0.026| < 0.0005 ∧
      |vel F / (0.0027 * 9.81) - 1000| < 50 := by
  have e : vel F = 27 := by rw [(zogica_sila u F h).1]; norm_num
  refine ⟨posevno_stevilo _ _ _ h, (zogica_sprememba _ _ _ h).2.2.1, (zogica_sprememba _ _ _ h).2.2.2, e, by ocena, ?_⟩
  rw [e]; ocena

example := zogica_odgovor _ _ (prica30 (by norm_num) (by norm_num))

/-! ## Primer 2: drsnika na zračni drči -/

/-- Obrazec: pri prožnem trku (m₁, m₂ > 0, u₁ ≠ v₁) veljata obe linearni enačbi in imata eno samo rešitev.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#obrazec-drsnika
besedilo: »$m_1 v_1 + m_2 v_2 = m_1 v_1' + m_2 v_2'$ in $v_1 - v_2 = v_2' - v_1'$« -/
theorem obrazec_drsnika (m₁ m₂ v₁ v₂ u₁ u₂ : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (hu : u₁ ≠ v₁) (h : Prozni m₁ m₂ v₁ v₂ u₁ u₂) :
    (m₁ * v₁ + m₂ * v₂ = m₁ * u₁ + m₂ * u₂ ∧ v₁ - v₂ = u₂ - u₁) ∧
      ∀ w₁ w₂, m₁ * v₁ + m₂ * v₂ = m₁ * w₁ + m₂ * w₂ ∧ v₁ - v₂ = w₂ - w₁ → w₁ = u₁ ∧ w₂ = u₂ := by
  have hr := (relativna_hitrost m₁ m₂ v₁ v₂ u₁ u₂ h1.ne' hu h.gibalna).1 h
  refine ⟨⟨h.gibalna, hr⟩, fun w₁ w₂ ⟨a, b⟩ => ?_⟩
  have e : w₁ = u₁ := by
    refine mul_left_cancel₀ (by linarith : m₁ + m₂ ≠ 0) ?_
    linear_combination h.gibalna - a + m₂ * b - m₂ * hr
  exact ⟨e, by linarith⟩

/-- Trk s hitrostma −0,14 in 0,66 je prožen (priča za izpolnljivost).
pomozno -/
theorem prica_drsnika : Prozni 0.30 0.20 0.50 (-0.30) (-0.14) 0.66 := ⟨by norm_num, by norm_num [Wk]⟩

example := obrazec_drsnika 0.30 0.20 0.50 (-0.30) (-0.14) 0.66 (by norm_num) (by norm_num) (by norm_num) prica_drsnika
example := (obrazec_drsnika 0.30 0.20 0.50 (-0.30) (-0.14) 0.66 (by norm_num) (by norm_num) (by norm_num) prica_drsnika).2
  (-0.14) 0.66 (by norm_num)

/-- 1. korak: posamezni gibalni količini.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#drsnika-gibalni
besedilo: »Gibalni količini pred trkom sta $0{,}30 \cdot 0{,}50 = 0{,}15$ in $0{,}20 \cdot (-0{,}30) = -0{,}06$« -/
theorem drsnika_gibalni : (0.30 * 0.50 : ℝ) = 0.15 ∧ (0.20 * (-0.30) : ℝ) = -0.06 := by norm_num

/-- 1. korak: skupna gibalna količina, pred trkom in po njem.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#drsnika-skupaj
besedilo: »$$p = 0{,}15 - 0{,}06 = 0{,}09\,\mathrm{kg\,m/s}$$« -/
theorem drsnika_skupaj (u₁ u₂ : ℝ) (h : Prozni 0.30 0.20 0.50 (-0.30) u₁ u₂) :
    (0.15 - 0.06 : ℝ) = 0.09 ∧ 0.30 * u₁ + 0.20 * u₂ = 0.09 := by
  have := h.gibalna; norm_num at this ⊢; linarith

example := drsnika_skupaj _ _ prica_drsnika

/-- 2. korak: hitrost približevanja in zveza med hitrostma po trku.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#drsnika-priblizevanje
besedilo: »Hitrost približevanja: $0{,}50 - (-0{,}30) = 0{,}80\,\mathrm{m/s}$, zato velja $v_2' = v_1' + 0{,}80\,\mathrm{m/s}$.« -/
theorem drsnika_priblizevanje (u₁ u₂ : ℝ) (hu : u₁ ≠ 0.50) (h : Prozni 0.30 0.20 0.50 (-0.30) u₁ u₂) :
    (0.50 - (-0.30) : ℝ) = 0.80 ∧ u₂ = u₁ + 0.80 := by
  have := (obrazec_drsnika _ _ _ _ _ _ (by norm_num) (by norm_num) hu h).1.2
  norm_num at this ⊢; linarith

example := drsnika_priblizevanje _ _ (by norm_num) prica_drsnika

/-- 3. korak: vstavljeno v ohranitev.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#drsnika-enacba
besedilo: »$$0{,}30\,v_1' + 0{,}20\,(v_1' + 0{,}80) = 0{,}09$$« -/
theorem drsnika_enacba (u₁ u₂ : ℝ) (hu : u₁ ≠ 0.50) (h : Prozni 0.30 0.20 0.50 (-0.30) u₁ u₂) :
    0.30 * u₁ + 0.20 * (u₁ + 0.80) = 0.09 := by
  rw [← (drsnika_priblizevanje u₁ u₂ hu h).2]; exact (drsnika_skupaj u₁ u₂ h).2

example := drsnika_enacba _ _ (by norm_num) prica_drsnika

/-- 3. korak: rešitev enačbe.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#drsnika-prva
besedilo: »Torej $0{,}50\,v_1' = -0{,}07$ in $v_1' = -0{,}14\,\mathrm{m/s}$.« -/
theorem drsnika_prva (u : ℝ) : (0.30 * u + 0.20 * (u + 0.80) = 0.09 ↔ 0.50 * u = -0.07) ∧ (0.50 * u = -0.07 ↔ u = -0.14) := by
  norm_num
  constructor <;> constructor <;> intro h <;> linarith

/-- 4. korak: druga hitrost.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#drsnika-druga
besedilo: »Drugi drsnik: $v_2' = -0{,}14 + 0{,}80 = 0{,}66\,\mathrm{m/s}$.« -/
theorem drsnika_druga (u₁ u₂ : ℝ) (hu : u₁ ≠ 0.50) (h : Prozni 0.30 0.20 0.50 (-0.30) u₁ u₂) :
    u₁ = -0.14 ∧ u₂ = -0.14 + 0.80 ∧ (-0.14 + 0.80 : ℝ) = 0.66 := by
  have e := (drsnika_prva u₁).2.1 ((drsnika_prva u₁).1.1 (drsnika_enacba u₁ u₂ hu h))
  exact ⟨e, by rw [(drsnika_priblizevanje u₁ u₂ hu h).2, e], by norm_num⟩

example := drsnika_druga _ _ (by norm_num) prica_drsnika

/-- 5. korak: energije posameznih drsnikov in vsoti.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#drsnika-energija
besedilo: »Preizkus z energijo. Pred trkom $\frac{0{,}30 \cdot 0{,}25}{2} = 0{,}0375\,\mathrm{J}$ in $\frac{0{,}20 \cdot 0{,}09}{2} = 0{,}009\,\mathrm{J}$, skupaj $0{,}0465\,\mathrm{J}$. Po trku $\frac{0{,}30 \cdot 0{,}0196}{2} = 0{,}00294\,\mathrm{J}$ in $\frac{0{,}20 \cdot 0{,}4356}{2} = 0{,}04356\,\mathrm{J}$, skupaj spet $0{,}0465\,\mathrm{J}$.« -/
theorem drsnika_energija : (Wk 0.30 0.50 = 0.30 * 0.25 / 2 ∧ (0.30 * 0.25 / 2 : ℝ) = 0.0375) ∧
    (Wk 0.20 (-0.30) = 0.20 * 0.09 / 2 ∧ (0.20 * 0.09 / 2 : ℝ) = 0.009) ∧ (0.0375 + 0.009 : ℝ) = 0.0465 ∧
    (Wk 0.30 (-0.14) = 0.30 * 0.0196 / 2 ∧ (0.30 * 0.0196 / 2 : ℝ) = 0.00294) ∧
    (Wk 0.20 0.66 = 0.20 * 0.4356 / 2 ∧ (0.20 * 0.4356 / 2 : ℝ) = 0.04356) ∧ (0.00294 + 0.04356 : ℝ) = 0.0465 := by
  norm_num [Wk]

/-- 6. korak: odgovor (desno je pozitivno).
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#drsnika-odgovor
besedilo: »Odgovor: težji drsnik se odbije v levo s hitrostjo $0{,}14\,\mathrm{m/s}$, lažji odpelje v desno s hitrostjo $0{,}66\,\mathrm{m/s}$.« -/
theorem drsnika_odgovor (u₁ u₂ : ℝ) (hu : u₁ ≠ 0.50) (h : Prozni 0.30 0.20 0.50 (-0.30) u₁ u₂) :
    u₁ < 0 ∧ |u₁| = 0.14 ∧ 0 < u₂ ∧ |u₂| = 0.66 := by
  have e := drsnika_druga u₁ u₂ hu h
  rw [e.2.1, e.2.2, e.1]
  exact ⟨by norm_num, by rw [abs_neg]; exact abs_of_pos (by norm_num), by norm_num, abs_of_pos (by norm_num)⟩

example := drsnika_odgovor _ _ (by norm_num) prica_drsnika

/-! ## Primer 3: kovanca na mizi -/

/-- Obrazec: drugi kovanec miruje, prvi se giblje po osi x.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#obrazec-kovanca
besedilo: »$p_{1x} = p_{1x}' + p_{2x}'$ in $0 = p_{1y}' + p_{2y}'$« -/
theorem obrazec_kovanca (p q₁ q₂ : ℝ × ℝ) (h0 : p.2 = 0) (h : p + (0, 0) = q₁ + q₂) :
    p.1 = q₁.1 + q₂.1 ∧ 0 = q₁.2 + q₂.2 := by
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp only [Prod.fst_add, Prod.snd_add, add_zero] at h1 h2
  exact ⟨h1, by rw [← h2, h0]⟩

example := obrazec_kovanca (3, 0) (1, 1) (2, -1) rfl (by norm_num)

/-- 1. korak: pri enakih masah m ≠ 0 se masa krajša; ohranitev je v₁ = v₁′ + v₂′.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#kovanca-krajsanje
besedilo: »Masi sta enaki, zato se v obeh enačbah krajšata in računamo kar s hitrostmi« -/
theorem kovanca_krajsanje (m : ℝ) (v u₁ u₂ : ℝ × ℝ) (hm : m ≠ 0) :
    m • v + m • (0, 0) = m • u₁ + m • u₂ ↔ v = u₁ + u₂ := by
  rw [← smul_add, ← smul_add, smul_right_inj hm, show ((0 : ℝ), (0 : ℝ)) = 0 from rfl, add_zero]

example := kovanca_krajsanje 0.0075 (0.6, 0) (0.1, 0.2) (0.5, -0.2) (by norm_num)

/-- 2. korak, komponenta x.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#kovanca-x
besedilo: »$$v_{1x}' = 0{,}30 \cdot \cos 60^\circ = 0{,}15\,\mathrm{m/s}$$« -/
theorem kovanca_x : (vek 0.30 60).1 = 0.30 * cos (st 60) ∧ 0.30 * cos (st 60) = 0.15 := by
  refine ⟨rfl, ?_⟩; rw [cos60]; norm_num

/-- 2. korak, komponenta y (0,2598…).
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#kovanca-y
besedilo: »$$v_{1y}' = 0{,}30 \cdot \sin 60^\circ \approx 0{,}26\,\mathrm{m/s}$$« -/
theorem kovanca_y : (vek 0.30 60).2 = 0.30 * sin (st 60) ∧ |0.30 * sin (st 60) - 0.26| < 0.005 := by
  have h := koren3
  refine ⟨rfl, ?_⟩; rw [sin60, abs_lt]; constructor <;> norm_num <;> linarith

/-- Drugi kovanec iz ohranitve gibalne količine: natančni komponenti.
pomozno -/
theorem drugi_kovanec {m : ℝ} {u : ℝ × ℝ} (hm : m ≠ 0) (h : m • (0.60, 0) + m • (0, 0) = m • vek 0.30 60 + m • u) :
    u.1 = 0.45 ∧ u.2 = -(0.15 * √3) := by
  have e := obrazec_kovanca (0.60, 0) (vek 0.30 60) u rfl (by
    have := (kovanca_krajsanje m (0.60, 0) (vek 0.30 60) u hm).1 h
    rw [show ((0 : ℝ), (0 : ℝ)) = 0 from rfl, add_zero]; exact this)
  have e2 := e.2
  have e1 := e.1
  rw [kovanca_x.1, kovanca_x.2] at e1
  rw [kovanca_y.1, sin60] at e2
  norm_num at e1 e2 ⊢
  exact ⟨by linarith, by linarith⟩

/-- Tak trk obstaja (priča za izpolnljivost).
pomozno -/
theorem prica_kovanca : (0.0075 : ℝ) • ((0.60 : ℝ), (0 : ℝ)) + (0.0075 : ℝ) • ((0 : ℝ), (0 : ℝ)) =
    (0.0075 : ℝ) • vek 0.30 60 + (0.0075 : ℝ) • ((0.60, 0) - vek 0.30 60) := by
  rw [kovanca_krajsanje _ _ _ _ (by norm_num)]; abel

/-- 3. korak: komponenti drugega kovanca; y = −0,2598 ≈ −0,26.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#kovanca-drugi
besedilo: »Smer $x$: $0{,}60 = 0{,}15 + v_{2x}'$, torej $v_{2x}' = 0{,}45\,\mathrm{m/s}$. Smer $y$: $0 = 0{,}26 + v_{2y}'$, torej $v_{2y}' \approx -0{,}26\,\mathrm{m/s}$.« -/
theorem kovanca_drugi (u : ℝ × ℝ) (h : (0.0075 : ℝ) • (0.60, 0) + (0.0075 : ℝ) • (0, 0) = (0.0075 : ℝ) • vek 0.30 60 + (0.0075 : ℝ) • u) :
    0.60 = 0.15 + u.1 ∧ u.1 = 0.45 ∧ 0 = (vek 0.30 60).2 + u.2 ∧ |u.2 - (-0.26)| < 0.005 := by
  have e := drugi_kovanec (by norm_num) h
  have h3 := koren3
  refine ⟨by rw [e.1]; norm_num, e.1, ?_, ?_⟩
  · rw [e.2]; simp only [vek]; rw [sin60]; ring
  · rw [e.2, abs_lt]; constructor <;> norm_num <;> linarith

example := kovanca_drugi _ prica_kovanca

/-- 4. korak: velikost, z zaokroženima komponentama in natančno (√0,27 = 0,5196…).
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#kovanca-velikost
besedilo: »$$v_2' = \sqrt{0{,}45^2 + 0{,}26^2} \approx 0{,}52\,\mathrm{m/s}$$« -/
theorem kovanca_velikost (u : ℝ × ℝ) (h : (0.0075 : ℝ) • (0.60, 0) + (0.0075 : ℝ) • (0, 0) = (0.0075 : ℝ) • vek 0.30 60 + (0.0075 : ℝ) • u) :
    |√(0.45 ^ 2 + 0.26 ^ 2) - 0.52| < 0.005 ∧ vel u = √0.27 ∧ |vel u - 0.52| < 0.005 := by
  have e := drugi_kovanec (by norm_num) h
  have e1 : vel u = √0.27 := by
    unfold vel; rw [e.1, e.2, neg_sq, mul_pow, Real.sq_sqrt (by norm_num)]; norm_num
  exact ⟨by kor, e1, by rw [e1]; kor⟩

example := kovanca_velikost _ prica_kovanca

/-- 4. korak: smer. Razmerje zaokroženih komponent ≈ 0,58; natančno je drugi kovanec vektor velikosti √0,27 pod kotom −30°.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#kovanca-smer
besedilo: »Smer: $\tan\beta = \frac{0{,}26}{0{,}45} \approx 0{,}58$, torej $\beta \approx 30^\circ$ na drugo stran osi $x$.« -/
theorem kovanca_smer (u : ℝ × ℝ) (h : (0.0075 : ℝ) • (0.60, 0) + (0.0075 : ℝ) • (0, 0) = (0.0075 : ℝ) • vek 0.30 60 + (0.0075 : ℝ) • u) :
    |(0.26 / 0.45 : ℝ) - 0.58| < 0.005 ∧ |tan (st 30) - 0.58| < 0.005 ∧ tan (st 30) = -u.2 / u.1 ∧ u = vek (vel u) (-30) := by
  have e := drugi_kovanec (by norm_num) h
  have h3 := koren3
  have hs : √3 * √3 = 3 := Real.mul_self_sqrt (by norm_num)
  have ht : tan (st 30) = √3 / 3 := by
    rw [Real.tan_eq_sin_div_cos, sin30, cos30, div_eq_div_iff (by linarith) (by norm_num)]; linarith
  have e27 : √0.27 = 0.3 * √3 := by
    rw [Real.sqrt_eq_iff_eq_sq (by norm_num) (by positivity), mul_pow, Real.sq_sqrt (by norm_num)]; norm_num
  refine ⟨by ocena, ?_, ?_, ?_⟩
  · rw [ht, abs_lt]; constructor <;> norm_num <;> linarith
  · rw [ht, e.1, e.2, neg_neg, div_eq_div_iff (by norm_num) (by norm_num)]; ring
  · rw [(kovanca_velikost u h).2.1, e27]
    have h30 : st (-30) = -st 30 := by unfold st; ring
    ext
    · simp only [vek]; rw [h30, Real.cos_neg, cos30, e.1]; linear_combination -0.15 * hs
    · simp only [vek]; rw [h30, Real.sin_neg, sin30, e.2]; ring

example := kovanca_smer _ prica_kovanca

/-- 5. korak: vsoti kvadratov hitrosti; z zaokroženim 0,52 ≈ 0,36, natančno enako; trk je prožen za vsako maso m.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#kovanca-energija
besedilo: »Energija: pred trkom je $v_1^2 = 0{,}36\,\mathrm{m^2/s^2}$, po njem $0{,}30^2 + 0{,}52^2 \approx 0{,}36\,\mathrm{m^2/s^2}$ (masa in polovica se krajšata). Kinetična energija se ohrani, trk je prožen.« -/
theorem kovanca_energija (u : ℝ × ℝ) (h : (0.0075 : ℝ) • (0.60, 0) + (0.0075 : ℝ) • (0, 0) = (0.0075 : ℝ) • vek 0.30 60 + (0.0075 : ℝ) • u) :
    (0.60 ^ 2 : ℝ) = 0.36 ∧ |(0.30 ^ 2 + 0.52 ^ 2 : ℝ) - 0.36| < 0.005 ∧ 0.30 ^ 2 + vel u ^ 2 = 0.36 ∧
      ∀ m, Wk m 0.60 + Wk m 0 = Wk m 0.30 + Wk m (vel u) := by
  have e : vel u ^ 2 = 0.27 := by rw [(kovanca_velikost u h).2.1, Real.sq_sqrt (by norm_num)]
  exact ⟨by norm_num, by ocena, by rw [e]; norm_num, fun m => by unfold Wk; rw [e]; ring⟩

example := kovanca_energija _ prica_kovanca

/-- 6. korak: odgovor; vektorja hitrosti po trku sta pravokotna.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#kovanca-odgovor
besedilo: »Odgovor: drugi kovanec zdrsi s hitrostjo $0{,}52\,\mathrm{m/s}$ pod kotom $30^\circ$ na drugo stran prvotne smeri. Poti oklepata $60^\circ + 30^\circ = 90^\circ$« -/
theorem kovanca_odgovor (u : ℝ × ℝ) (h : (0.0075 : ℝ) • (0.60, 0) + (0.0075 : ℝ) • (0, 0) = (0.0075 : ℝ) • vek 0.30 60 + (0.0075 : ℝ) • u) :
    |vel u - 0.52| < 0.005 ∧ u = vek (vel u) (-30) ∧ (60 + 30 : ℝ) = 90 ∧ pik (vek 0.30 60) u = 0 := by
  have e := drugi_kovanec (by norm_num) h
  have hs : √3 * √3 = 3 := Real.mul_self_sqrt (by norm_num)
  refine ⟨(kovanca_velikost u h).2.2, (kovanca_smer u h).2.2.2, by norm_num, ?_⟩
  unfold pik; rw [e.1, e.2, kovanca_x.1, kovanca_x.2, kovanca_y.1, sin60]; linear_combination -0.0225 * hs

example := kovanca_odgovor _ prica_kovanca

/-- Enaki masi m > 0, drugo telo miruje, prožen trk v ravnini: v₁ = v₁′ + v₂′, v₁² = v₁′² + v₂′²; hitrosti po trku sta pravokotni.
Če trk ni čelni (nobena hitrost po trku ni nič), je kot med njima natanko pravi.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#pravi-kot
besedilo: »Pri enakih masah velja vektorsko $\vec v_1 = \vec v_1\,' + \vec v_2\,'$, iz energije pa $v_1^2 = v_1'^2 + v_2'^2$. Trikotnik iz teh puščic torej izpolnjuje Pitagorov izrek, zato je pravokoten: pravi kot je med $\vec v_1\,'$ in $\vec v_2\,'$. To velja za vsak prožen trk, ki ni čelni, če sta masi enaki in drugo telo miruje« -/
theorem pravi_kot (m : ℝ) (v u₁ u₂ : ℝ × ℝ) (hm : 0 < m) (hp : m • v + m • (0, 0) = m • u₁ + m • u₂)
    (hE : Wk m (vel v) + Wk m 0 = Wk m (vel u₁) + Wk m (vel u₂)) (h1 : u₁ ≠ 0) (h2 : u₂ ≠ 0) :
    v = u₁ + u₂ ∧ vel v ^ 2 = vel u₁ ^ 2 + vel u₂ ^ 2 ∧ pik u₁ u₂ = 0 ∧ 0 < vel u₁ ∧ 0 < vel u₂ ∧
      Real.arccos (pik u₁ u₂ / (vel u₁ * vel u₂)) = π / 2 := by
  have e := (kovanca_krajsanje m v u₁ u₂ hm.ne').1 hp
  have e2 : vel v ^ 2 = vel u₁ ^ 2 + vel u₂ ^ 2 := by
    unfold Wk at hE; exact mul_left_cancel₀ hm.ne' (by linarith)
  have hk : ∀ a : ℝ × ℝ, vel a ^ 2 = a.1 ^ 2 + a.2 ^ 2 := fun a => Real.sq_sqrt (by positivity)
  have hz : pik u₁ u₂ = 0 := by
    have h3 := e2
    rw [hk, hk, hk, e, Prod.fst_add, Prod.snd_add] at h3
    unfold pik; linarith
  have hpos : ∀ a : ℝ × ℝ, a ≠ 0 → 0 < vel a := fun a ha => by
    refine Real.sqrt_pos.2 (lt_of_le_of_ne (by positivity) fun h0 => ha ?_)
    ext
    · exact pow_eq_zero_iff two_ne_zero |>.1 (by linarith [sq_nonneg a.1, sq_nonneg a.2])
    · exact pow_eq_zero_iff two_ne_zero |>.1 (by linarith [sq_nonneg a.1, sq_nonneg a.2])
  refine ⟨e, e2, hz, hpos _ h1, hpos _ h2, ?_⟩
  rw [hz, zero_div, Real.arccos_zero]

example := pravi_kot 1 (1, 1) (1, 0) (0, 1) (by norm_num) (by norm_num)
  (by unfold Wk vel; rw [Real.sq_sqrt, Real.sq_sqrt, Real.sq_sqrt] <;> norm_num)
  (fun h => by simpa using congrArg Prod.fst h) (fun h => by simpa using congrArg Prod.snd h)

/-! ## Primer 4: trk na križišču -/

/-- Obrazec: vozili se zagozdita, avto vozi po osi x (vzhod), kombi po osi y (sever).
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#obrazec-krizisce
besedilo: »$m_A v_A = (m_A + m_B)\,v'\cos\alpha$ in $m_B v_B = (m_A + m_B)\,v'\sin\alpha$« -/
theorem obrazec_krizisce (mA mB vA vB v α : ℝ) :
    mA • (vA, (0 : ℝ)) + mB • ((0 : ℝ), vB) = (mA + mB) • vek v α ↔
      mA * vA = (mA + mB) * v * cos (st α) ∧ mB * vB = (mA + mB) * v * sin (st α) := by
  rw [Prod.ext_iff]
  simp [vek, mul_assoc]

/-- 1. korak: gibalna količina razbitine.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#razbitina
besedilo: »Gibalna količina razbitine: $p' = 3000 \cdot 7 = 21000\,\mathrm{N\,s}$.« -/
theorem razbitina (v α : ℝ) (hv : v = 7) : vel ((1200 + 1800 : ℝ) • vek v α) = 3000 * 7 ∧ (3000 * 7 : ℝ) = 21000 := by
  have e : (1200 + 1800 : ℝ) • vek v α = vek (3000 * 7) α := by
    rw [hv]; ext <;> simp only [vek, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> ring
  exact ⟨by rw [e, vel_vek (by norm_num)], by norm_num⟩

example := razbitina 7 40 rfl

/-- Meje za cos 40° iz cos 120° = −1/2 = 4c³ − 3c.
pomozno -/
theorem cos40 : 0.766044 < cos (st 40) ∧ cos (st 40) < 0.766045 := by
  have h3 : 4 * cos (st 40) ^ 3 - 3 * cos (st 40) = -1 / 2 := by
    rw [← Real.cos_three_mul, show 3 * st 40 = π - π / 3 by unfold st; ring, Real.cos_pi_sub, Real.cos_pi_div_three]; norm_num
  have h2 : 0.7 < cos (st 40) := by
    have h4 : cos (π / 4) < cos (st 40) := by
      apply Real.cos_lt_cos_of_nonneg_of_le_pi_div_two <;> (try unfold st) <;> linarith [Real.pi_pos]
    rw [Real.cos_pi_div_four] at h4
    have : (1.4 : ℝ) < √2 := (Real.lt_sqrt (by norm_num)).2 (by norm_num)
    norm_num at this ⊢; linarith
  generalize cos (st 40) = c at h3 h2 ⊢
  norm_num at h2
  constructor
  · by_contra h; push Not at h
    nlinarith [mul_nonneg (sub_nonneg.2 h) (by nlinarith : (0 : ℝ) ≤ 4 * (c ^ 2 + c * 0.766044 + 0.766044 ^ 2) - 3)]
  · by_contra h; push Not at h
    nlinarith [mul_nonneg (sub_nonneg.2 h) (by nlinarith : (0 : ℝ) ≤ 4 * (c ^ 2 + c * 0.766045 + 0.766045 ^ 2) - 3)]

/-- pomozno -/
theorem sin40 : 0.642786 < sin (st 40) ∧ sin (st 40) < 0.642789 := by
  have h0 : 0 < sin (st 40) := Real.sin_pos_of_pos_of_lt_pi (by unfold st; positivity) (by unfold st; linarith [Real.pi_pos])
  have h := cos40
  have h1 := Real.sin_sq_add_cos_sq (st 40)
  generalize cos (st 40) = c at h h1
  generalize sin (st 40) = s at h0 h1 ⊢
  norm_num at h ⊢
  constructor <;> nlinarith

/-- 2. korak: komponenti gibalne količine razbitine; vzhodna je avtova, severna kombijeva.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#krizisce-komponenti
besedilo: »Komponenti v $\mathrm{N\,s}$: proti vzhodu $21000 \cdot \cos 40^\circ \approx 16087$, proti severu $21000 \cdot \sin 40^\circ \approx 13499$. Pred trkom je imel komponento proti vzhodu le avto, proti severu le kombi.« -/
theorem krizisce_komponenti (vA vB : ℝ)
    (h : (1200 : ℝ) • (vA, (0 : ℝ)) + (1800 : ℝ) • ((0 : ℝ), vB) = (1200 + 1800 : ℝ) • vek 7 40) :
    1200 * vA = 21000 * cos (st 40) ∧ |21000 * cos (st 40) - 16087| < 0.5 ∧
      1800 * vB = 21000 * sin (st 40) ∧ |21000 * sin (st 40) - 13499| < 0.5 := by
  have e := (obrazec_krizisce 1200 1800 vA vB 7 40).1 h
  have hc := cos40
  have hs := sin40
  norm_num at hc hs
  refine ⟨by rw [e.1]; norm_num, ?_, by rw [e.2]; norm_num, ?_⟩ <;> (rw [abs_lt]; constructor <;> norm_num <;> linarith)

/-- Taki hitrosti obstajata (priča za izpolnljivost).
pomozno -/
theorem prica_krizisce : (1200 : ℝ) • (17.5 * cos (st 40), (0 : ℝ)) + (1800 : ℝ) • ((0 : ℝ), 35 / 3 * sin (st 40)) =
    (1200 + 1800 : ℝ) • vek 7 40 := by
  rw [obrazec_krizisce]; constructor <;> ring

example := krizisce_komponenti _ _ prica_krizisce

/-- 3. korak: hitrosti v m/s in km/h (1 m/s = 3,6 km/h).
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#krizisce-hitrosti
besedilo: »$v_A = \frac{16087}{1200} \approx 13{,}4\,\mathrm{m/s}$, to je približno $48\,\mathrm{km/h}$. $v_B = \frac{13499}{1800} \approx 7{,}5\,\mathrm{m/s}$, to je približno $27\,\mathrm{km/h}$.« -/
theorem krizisce_hitrosti (vA vB : ℝ)
    (h : (1200 : ℝ) • (vA, (0 : ℝ)) + (1800 : ℝ) • ((0 : ℝ), vB) = (1200 + 1800 : ℝ) • vek 7 40) :
    |(16087 / 1200 : ℝ) - 13.4| < 0.05 ∧ |vA - 13.4| < 0.05 ∧ |3.6 * vA - 48| < 0.5 ∧
      |(13499 / 1800 : ℝ) - 7.5| < 0.05 ∧ |vB - 7.5| < 0.05 ∧ |3.6 * vB - 27| < 0.5 := by
  have e := krizisce_komponenti vA vB h
  have hc := cos40
  have hs := sin40
  norm_num at hc hs
  refine ⟨by ocena, ?_, ?_, by ocena, ?_, ?_⟩ <;> (rw [abs_lt]; constructor <;> norm_num <;> linarith [e.1, e.2.2.1])

example := krizisce_hitrosti _ _ prica_krizisce

/-! ## Pogoste napake in povzetek -/

/-- Velikost hitrosti ostane, a Δp ni nič: velika je 2·m·v⊥ > 0.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#napaka-nic
besedilo: »Velikost ostane, smer ne. Razlika vektorjev je $2\,m\,v_\perp$« -/
theorem napaka_nic (m dt : ℝ) (v u F : ℝ × ℝ) (h : Odboj m dt v u F) :
    vel u = vel v ∧ u ≠ v ∧ vel (m • u - m • v) = 2 * m * v.2 ∧ 0 < 2 * m * v.2 := by
  refine ⟨h.velikost, fun e => ?_, h.sprememba.2.1, mul_pos (mul_pos two_pos h.masa) h.proti⟩
  have := h.od; rw [e] at this; linarith [h.proti]

example := napaka_nic 1 1 _ _ _ (vzorec (x := 3) (y := 4) (by norm_num) (by norm_num) (by norm_num))

/-- Smer Δp je smer sunka sile; komponente vzdolž stene nima, kaže od stene.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#smer-spremembe
besedilo: »Sprememba gibalne količine ima smer sunka sile. Stena potiska le pravokotno nanjo, zato $\Delta\vec p$ kaže pravokotno od stene« -/
theorem smer_spremembe (m dt : ℝ) (v u F : ℝ × ℝ) (h : Odboj m dt v u F) :
    m • u - m • v = dt • F ∧ (m • u - m • v).1 = 0 ∧ (m • u - m • v).2 < 0 := (sprememba_gibalne m dt v u F h).2.2.2

example := smer_spremembe 1 1 _ _ _ (vzorec (x := 3) (y := 4) (by norm_num) (by norm_num) (by norm_num))

/-- Kosa ledu se sprimeta: 17 J → 4,5 J, gibalna količina se ohrani; tak trk ni prožen.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#neprozni-trk
besedilo: »Pri sprijetih kosih ledu iz lekcije »Gibalna količina« je od $17\,\mathrm{J}$ ostalo $4{,}5\,\mathrm{J}$« -/
theorem neprozni_trk (w : ℝ) (h : 2 * 4 + 2 * (-1) = 2 * w + 2 * w) :
    Wk 2 4 + Wk 2 (-1) = 17 ∧ Wk 2 w + Wk 2 w = 4.5 ∧ ¬ Prozni 2 2 4 (-1) w w := by
  have e := kosa_ledu w h
  refine ⟨e.2.1, e.2.2, fun H => ?_⟩
  have := H.energija; rw [e.2.1, e.2.2] at this; norm_num at this

example := neprozni_trk 1.5 (by norm_num)

/-- Izmenjava hitrosti (u₁ = v₂ in u₂ = v₁) pri v₁ ≠ v₂ je mogoča le pri enakih masah; številki iz Primera 2.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#izmenjava-le-enaki
besedilo: »To velja le za enaki masi. Pri $0{,}30$ in $0{,}20\,\mathrm{kg}$ v Primeru 2 sta hitrosti po trku $-0{,}14$ in $0{,}66\,\mathrm{m/s}$« -/
theorem izmenjava_le_enaki (m₁ m₂ v₁ v₂ : ℝ) (hv : v₁ ≠ v₂) :
    (Prozni m₁ m₂ v₁ v₂ v₂ v₁ ↔ m₁ = m₂) ∧ ∀ u₁ u₂, u₁ ≠ 0.50 → Prozni 0.30 0.20 0.50 (-0.30) u₁ u₂ → u₁ = -0.14 ∧ u₂ = 0.66 := by
  refine ⟨⟨fun h => ?_, ?_⟩, fun u₁ u₂ hu h => ?_⟩
  · have h1 := h.gibalna
    have : (m₁ - m₂) * (v₁ - v₂) = 0 := by linarith
    exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_right (sub_ne_zero.2 hv))
  · rintro rfl; exact ⟨by ring, by unfold Wk; ring⟩
  · have e := drsnika_druga u₁ u₂ hu h
    exact ⟨e.1, e.2.1.trans e.2.2⟩

example := izmenjava_le_enaki 0.30 0.20 0.50 (-0.30) (by norm_num)
example := (izmenjava_le_enaki 0.30 0.20 0.50 (-0.30) (by norm_num)).2 _ _ (by norm_num) prica_drsnika

/-- Povzetek: izrek o gibalni količini za vektorje v ravnini (stalna sila, 2. Newtonov zakon).
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#povzetek-izrek
besedilo: »Izrek o gibalni količini je vektorski: $\vec F\,\Delta t = \Delta\vec p = m\,\vec v' - m\,\vec v$.« -/
theorem povzetek_izrek (m : ℝ) (F a : ℝ × ℝ) (v : ℝ → ℝ × ℝ) (hN : F = m • a) (hv : ∀ t, HasDerivAt v a t) (t dt : ℝ) :
    dt • F = m • v (t + dt) - m • v t := sunek_vektorsko m F a v hN hv t dt

example := povzetek_izrek 2 (6, 0) (3, 0) (fun t => (t * 3, 1)) (by ext <;> norm_num) (fun t => by
  simpa using ((hasDerivAt_id t).mul_const (3 : ℝ)).prodMk (hasDerivAt_const t (1 : ℝ))) 0 1

/-- Povzetek: poševni odboj.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#povzetek-odboj
besedilo: »Poševni odboj od stene: vzporedna komponenta ostane, pravokotna se obrne; $\Delta p = 2\,m\,v_\perp$, pravokotno od stene.« -/
theorem povzetek_odboj (m dt : ℝ) (v u F : ℝ × ℝ) (h : Odboj m dt v u F) :
    u.1 = v.1 ∧ u.2 = -v.2 ∧ vel (m • u - m • v) = 2 * m * v.2 ∧ (m • u - m • v).1 = 0 ∧ (m • u - m • v).2 < 0 :=
  ⟨h.komponenti.1, h.komponenti.2, h.sprememba.2.1, (smer_spremembe m dt v u F h).2⟩

example := povzetek_odboj 1 1 _ _ _ (vzorec (x := 3) (y := 4) (by norm_num) (by norm_num) (by norm_num))

/-! ## Korak za korakom (vrstica B) -/

/-- 2. korak: skupna gibalna količina pred trkom in po njem.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#recept-gibalna
besedilo: »**Gibalna količina.** $0{,}2 \cdot 0{,}6 = 0{,}12\,\mathrm{kg\,m/s}$ mora ostati.« -/
theorem recept_gibalna (u₁ u₂ : ℝ) (h : Prozni 0.2 0.6 0.6 0 u₁ u₂) :
    (0.2 * 0.6 : ℝ) = 0.12 ∧ 0.2 * u₁ + 0.6 * u₂ = 0.12 := by
  have := h.gibalna; norm_num at this ⊢; linarith

example := recept_gibalna _ _ vrstica_b

/-- 3. korak: relativna hitrost.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#recept-relativna
besedilo: »**Relativna hitrost.** Približujeta se z $0{,}6\,\mathrm{m/s}$, zato $v_2' = v_1' + 0{,}6$.« -/
theorem recept_relativna (u₁ u₂ : ℝ) (hu : u₁ ≠ 0.6) (h : Prozni 0.2 0.6 0.6 0 u₁ u₂) : (0.6 - 0 : ℝ) = 0.6 ∧ u₂ = u₁ + 0.6 := by
  have := (resitev (by norm_num) (by norm_num) hu h).2
  exact ⟨by norm_num, by rw [this]; norm_num⟩

example := recept_relativna _ _ (by norm_num) vrstica_b

/-- 4. korak: enačba in njena rešitev.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#recept-vstavi
besedilo: »**Vstavi.** $0{,}2\,v_1' + 0{,}6\,(v_1' + 0{,}6) = 0{,}12$, torej $0{,}8\,v_1' = -0{,}24$ in $v_1' = -0{,}3\,\mathrm{m/s}$.« -/
theorem recept_vstavi (u : ℝ) : (0.2 * u + 0.6 * (u + 0.6) = 0.12 ↔ 0.8 * u = -0.24) ∧ (0.8 * u = -0.24 ↔ u = -0.3) := by
  norm_num
  constructor <;> constructor <;> intro h <;> linarith

/-- 5. korak: druga hitrost.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#recept-drugi
besedilo: »**Drugi.** $v_2' = -0{,}3 + 0{,}6 = 0{,}3\,\mathrm{m/s}$.« -/
theorem recept_drugi (u₁ u₂ : ℝ) (hu : u₁ ≠ 0.6) (h : Prozni 0.2 0.6 0.6 0 u₁ u₂) :
    u₂ = -0.3 + 0.6 ∧ (-0.3 + 0.6 : ℝ) = 0.3 := by
  have e := (recept_relativna u₁ u₂ hu h).2
  have e1 := (recept_gibalna u₁ u₂ h).2
  rw [e] at e1
  rw [e, (recept_vstavi u₁).2.1 ((recept_vstavi u₁).1.1 e1)]; norm_num

example := recept_drugi _ _ (by norm_num) vrstica_b

/-- 6. korak: energiji pred in po.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#recept-preizkus
besedilo: »**Preizkus.** $\frac{0{,}2 \cdot 0{,}36}{2} = 0{,}036\,\mathrm{J}$ pred; $\frac{0{,}2 \cdot 0{,}09}{2} + \frac{0{,}6 \cdot 0{,}09}{2} = 0{,}036\,\mathrm{J}$ po.« -/
theorem recept_preizkus : (Wk 0.2 0.6 = 0.2 * 0.36 / 2 ∧ (0.2 * 0.36 / 2 : ℝ) = 0.036) ∧
    Wk 0.2 (-0.3) + Wk 0.6 0.3 = 0.2 * 0.09 / 2 + 0.6 * 0.09 / 2 ∧ (0.2 * 0.09 / 2 + 0.6 * 0.09 / 2 : ℝ) = 0.036 := by
  norm_num [Wk]

/-! ## Preveri se -/

/-- Enaki masi, drugi miruje: ohranitvi izpolnita le »trka ni bilo« in u₁ = 0, u₂ = v₁.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#kviz-izmenjava
besedilo: »Pri $m_1 = m_2$, $v_2 = 0$ in $v_1' \ne v_1$ obe enačbi skupaj dasta $v_1' = 0$ in $v_2' = v_1$: kovanca si izmenjata hitrosti.« -/
theorem kviz_izmenjava (m v₁ u₁ u₂ : ℝ) (hm : 0 < m) :
    Prozni m m v₁ 0 u₁ u₂ ↔ (u₁ = v₁ ∧ u₂ = 0) ∨ (u₁ = 0 ∧ u₂ = v₁) := by
  constructor
  · intro h
    by_cases hu : u₁ = v₁
    · refine .inl ⟨hu, ?_⟩
      have := h.gibalna; rw [hu] at this
      exact mul_left_cancel₀ hm.ne' (by linarith)
    · exact .inr ((enaki_masi m v₁ 0 u₁ u₂ hm hu h).2.2 rfl)
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · exact ⟨rfl, rfl⟩
    · exact ⟨by ring, by unfold Wk; ring⟩

example := kviz_izmenjava 1 1 0 1 (by norm_num)

/-- Sunka, ki ju telesi dobita, sta nasprotno enaka natanko tedaj, ko se gibalna količina ohrani.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#kviz-sunka
besedilo: »Sunka sta po 3. Newtonovem zakonu enako velika in nasprotna« -/
theorem kviz_sunka (m₁ m₂ v₁ v₂ u₁ u₂ : ℝ) :
    (m₁ * v₁ + m₂ * v₂ = m₁ * u₁ + m₂ * u₂ ↔ m₁ * u₁ - m₁ * v₁ = -(m₂ * u₂ - m₂ * v₂)) ∧
      (m₁ * v₁ + m₂ * v₂ = m₁ * u₁ + m₂ * u₂ → |m₁ * u₁ - m₁ * v₁| = |m₂ * u₂ - m₂ * v₂|) := by
  have e : m₁ * v₁ + m₂ * v₂ = m₁ * u₁ + m₂ * u₂ ↔ m₁ * u₁ - m₁ * v₁ = -(m₂ * u₂ - m₂ * v₂) := by
    constructor <;> intro h <;> linarith
  exact ⟨e, fun h => by rw [e.1 h, abs_neg]⟩

example := (kviz_sunka _ _ _ _ _ _).2 vrstica_b.gibalna

/-- Kepici testa po 0,05 kg, pravokotno, vsaka 2 m/s, se sprimeta: skupna hitrost je (1, 1).
pomozno -/
theorem kepici {w : ℝ × ℝ} (h : (0.05 : ℝ) • ((2 : ℝ), (0 : ℝ)) + (0.05 : ℝ) • ((0 : ℝ), (2 : ℝ)) = (0.05 + 0.05 : ℝ) • w) :
    w = (1, 1) := by
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at h1 h2
  norm_num at h1 h2
  ext
  · linarith
  · linarith

/-- pomozno -/
theorem prica_kepici : (0.05 : ℝ) • ((2 : ℝ), (0 : ℝ)) + (0.05 : ℝ) • ((0 : ℝ), (2 : ℝ)) = (0.05 + 0.05 : ℝ) • ((1 : ℝ), (1 : ℝ)) := by
  ext <;> simp <;> norm_num

/-- Napačen odgovor 2: (2 + 2)/2; pravi je √2.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#kepici-napaka-dva
besedilo: »Hitrosti si seštel kot števili in delil z 2. Pravokotni gibalni količini sestaviš s Pitagorovim izrekom.« -/
theorem kepici_napaka_dva (w : ℝ × ℝ) (h : (0.05 : ℝ) • ((2 : ℝ), (0 : ℝ)) + (0.05 : ℝ) • ((0 : ℝ), (2 : ℝ)) = (0.05 + 0.05 : ℝ) • w) :
    ((2 + 2) / 2 : ℝ) = 2 ∧ vel w ≠ 2 ∧ (0.05 + 0.05) * vel w = √((0.05 * 2) ^ 2 + (0.05 * 2) ^ 2) := by
  rw [kepici h]
  have e : vel (1, 1) = √2 := by unfold vel; norm_num
  rw [e]
  refine ⟨by norm_num, fun h2 => ?_, ?_⟩
  · have := (Real.sqrt_lt' (by norm_num : (0 : ℝ) < 2)).2 (by norm_num : (2 : ℝ) < 2 ^ 2)
    linarith
  · have hq : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
    rw [eq_comm, Real.sqrt_eq_iff_eq_sq (by norm_num) (by positivity), mul_pow (0.05 + 0.05 : ℝ), hq]; norm_num

example := kepici_napaka_dva _ prica_kepici

/-- Napačen odgovor 2,83 je velikost vsote hitrosti; deljena z 2 (masa 100 g namesto 50 g) da skupno hitrost.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#kepici-napaka-vsota
besedilo: »To je velikost vsote hitrosti. Deliti moraš še z dvojno maso, ker se giblje $100\,\mathrm{g}$.« -/
theorem kepici_napaka_vsota (w : ℝ × ℝ) (h : (0.05 : ℝ) • ((2 : ℝ), (0 : ℝ)) + (0.05 : ℝ) • ((0 : ℝ), (2 : ℝ)) = (0.05 + 0.05 : ℝ) • w) :
    |vel ((2, 0) + (0, 2)) - 2.83| < 0.005 ∧ vel w = vel ((2, 0) + (0, 2)) / 2 ∧ (50 + 50 : ℝ) = 100 := by
  have e8 : vel ((2, 0) + (0, 2)) = √8 := by unfold vel; norm_num
  have e2 : vel (1, 1) = √2 := by unfold vel; norm_num
  rw [kepici h, e8, e2]
  refine ⟨by kor, ?_, by norm_num⟩
  rw [show (8 : ℝ) = 2 ^ 2 * 2 by norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]; ring

example := kepici_napaka_vsota _ prica_kepici

/-- Skupna hitrost kepic: √2 ≈ 1,41 m/s pod 45°.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#kepici-resitev
besedilo: »Vsaka smer ima $0{,}05 \cdot 2 = 0{,}1\,\mathrm{kg\,m/s}$. Skupna gibalna količina je $\sqrt{0{,}1^2 + 0{,}1^2} \approx 0{,}141\,\mathrm{kg\,m/s}$, hitrost $\frac{0{,}141}{0{,}1} = 1{,}41\,\mathrm{m/s}$ pod $45^\circ$.« -/
theorem kepici_resitev (w : ℝ × ℝ) (h : (0.05 : ℝ) • ((2 : ℝ), (0 : ℝ)) + (0.05 : ℝ) • ((0 : ℝ), (2 : ℝ)) = (0.05 + 0.05 : ℝ) • w) :
    (0.05 * 2 : ℝ) = 0.1 ∧ |√(0.1 ^ 2 + 0.1 ^ 2) - 0.141| < 0.0005 ∧ (0.141 / 0.1 : ℝ) = 1.41 ∧
      vel w = √(0.1 ^ 2 + 0.1 ^ 2) / 0.1 ∧ |vel w - 1.41| < 0.005 ∧ w = vek (vel w) 45 := by
  have e : vel (1, 1) = √2 := by unfold vel; norm_num
  have hs : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  have h45 : st 45 = π / 4 := by unfold st; ring
  rw [kepici h, e]
  refine ⟨by norm_num, by kor, by norm_num, ?_, by kor, ?_⟩
  · rw [show (0.1 ^ 2 + 0.1 ^ 2 : ℝ) = 0.1 ^ 2 * 2 by norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
    field_simp
  · ext
    · simp only [vek]; rw [h45, Real.cos_pi_div_four]; linarith
    · simp only [vek]; rw [h45, Real.sin_pi_div_four]; linarith

example := kepici_resitev _ prica_kepici

/-- Napačen odgovor 0,2: s +0,30 namesto −0,30 bi iz ohranitve dobil 0,2; pravi pogoj da 0,4.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#predznak-napaka
besedilo: »Hitrost $0{,}30\,\mathrm{m/s}$ nazaj si vstavil s pozitivnim predznakom. Prvi drsnik ima po trku $-0{,}30\,\mathrm{m/s}$.« -/
theorem predznak_napaka (m : ℝ) :
    (0.20 * 0.90 = 0.20 * 0.30 + m * 0.60 ↔ m = 0.2) ∧ (0.20 * 0.90 = 0.20 * (-0.30) + m * 0.60 ↔ m = 0.4) := by
  norm_num
  constructor <;> constructor <;> intro h <;> linarith

/-- Prožni trk: prvi 0,20 kg z 0,90 m/s, po trku −0,30 m/s, drugi (masa m) miruje; hitrost drugega.
pomozno -/
theorem drugi_drsnik {m u₂ : ℝ} (h : Prozni 0.20 m 0.90 0 (-0.30) u₂) : u₂ = 0.60 := by
  have := (deljenje_enacb 0.20 m 0.90 0 (-0.30) u₂ (by norm_num) (by norm_num) h).2
  norm_num at this ⊢; linarith

/-- Napačen odgovor 0,27: z u₂ = 0,90; prava hitrost razmikanja 0,90 da u₂ = 0,60.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#razmikanje-napaka
besedilo: »Privzel si, da drugi odpelje z $0{,}90\,\mathrm{m/s}$. Hitrost razmikanja je $0{,}90\,\mathrm{m/s}$, zato je $v_2' = -0{,}30 + 0{,}90 = 0{,}60\,\mathrm{m/s}$.« -/
theorem razmikanje_napaka (m u₂ : ℝ) (h : Prozni 0.20 m 0.90 0 (-0.30) u₂) :
    (∀ x : ℝ, 0.20 * 0.90 = 0.20 * (-0.30) + x * 0.90 → |x - 0.27| < 0.005) ∧ u₂ - (-0.30) = 0.90 ∧
      u₂ = -0.30 + 0.90 ∧ (-0.30 + 0.90 : ℝ) = 0.60 := by
  refine ⟨fun x hx => ?_, by rw [drugi_drsnik h]; norm_num, by rw [drugi_drsnik h]; norm_num, by norm_num⟩
  norm_num at hx
  rw [abs_lt]; constructor <;> norm_num <;> linarith

/-- pomozno -/
theorem prica_masa : Prozni 0.20 0.40 0.90 0 (-0.30) 0.60 := ⟨by norm_num, by norm_num [Wk]⟩

example := razmikanje_napaka _ _ prica_masa
example := (razmikanje_napaka _ _ prica_masa).1 (4 / 15) (by norm_num)

/-- Masa drugega drsnika.
trditev: FIZ-SS-1/prozni-trki-in-trki-v-ravnini#masa-drugega
besedilo: »$v_2' = v_1' + (v_1 - v_2) = 0{,}60\,\mathrm{m/s}$. Ohranitev: $0{,}20 \cdot 0{,}90 = 0{,}20 \cdot (-0{,}30) + m_2 \cdot 0{,}60$, torej $m_2 = \frac{0{,}24}{0{,}60} = 0{,}40\,\mathrm{kg}$.« -/
theorem masa_drugega (m u₂ : ℝ) (h : Prozni 0.20 m 0.90 0 (-0.30) u₂) :
    u₂ = -0.30 + (0.90 - 0) ∧ u₂ = 0.60 ∧ 0.20 * 0.90 = 0.20 * (-0.30) + m * 0.60 ∧ m = 0.24 / 0.60 ∧
      (0.24 / 0.60 : ℝ) = 0.40 := by
  have e := drugi_drsnik h
  have h1 := h.gibalna
  rw [e] at h1
  have h2 : (0.20 * 0.90 : ℝ) = 0.20 * (-0.30) + m * 0.60 := by linarith
  refine ⟨by rw [e]; norm_num, e, h2, ?_, by norm_num⟩
  rw [((predznak_napaka m).2).1 h2]; norm_num

example := masa_drugega _ _ prica_masa

end Evklid.Lekcije.FIZ_SS_1.ProzniTrkiInTrkiVRavnini
