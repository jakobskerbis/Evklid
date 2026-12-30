/-
vir: content/lessons/KEM-TEK-SS/kemijska-vez-in-geometrija-molekul.md
sha256: ba62fa190f0b4c66c877c2dc187f6944702e41559c756d05f7516c72a6297f2e
Model: štetja elektronov so cela oziroma racionalna števila. `qf` je formalni naboj, `Enev` število neveznih parov na osrednjem atomu iz obrazca
lekcije. Razporeditve 2 do 6 domen so dane s celoštevilskimi smermi iz osrednjega atoma v prostoru (`d2` … `d6`; dolžina smeri ni
pomembna, kot `kotSt` je v stopinjah). Oblika molekule je množica smeri, ki ostanejo atomom, ko nevezne pare postavimo na njihova mesta:
gugalnica je bipiramida brez ene ekvatorialne lege, T-oblika brez dveh, linearna (XeF₂) brez treh, trikotna piramida je tetraeder brez
enega mesta, kvadrat oktaeder brez dveh nasprotnih. Dipolni moment molekule je vektorska vsota `vsota` dipolov vezi v teh idealnih smereh
(simetrično enake lege imajo enako utež); `Nepolarna` pomeni, da je vsota 0. `hib` da število orbital s, p in d, ko jih za n hibridov
jemljemo po vrsti s, p, d. Vrednosti elektronegativnosti in dipolni moment vezi so podatki lekcije. `Zao d x a`: a je x, zaokrožen na d
decimalk.
Ni v Leanu: da se domene res razporedijo tako (načelo odboja VSEPR) in da gredo nevezni pari v ekvatorialne lege (dokazano je le, da imajo tam
manj sosed pod 90°), izmerjeni koti 107°, 104,5° in 116,8°, stiskanje kotov, obstoj hibridnih orbital, prekrivanje orbital (σ, π), da je
struktura z manjšimi formalnimi naboji boljša (merilo lekcije), vrelišča, megla, vodikove vezi, mikrovalovna pečica, baloni, risbe, besedila
nalog, vprašanja in ponujeni odgovori.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_TEK_SS.KemijskaVezInGeometrijaMolekul

open Real

/-- Kot v stopinjah kot radiani. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180

/-- `a` je vrednost `x`, zaokrožena na `d` decimalk. -/
def Zao (d : ℕ) (x a : ℝ) : Prop := |x - a| ≤ 1 / 2 / 10 ^ d

/-- Smer iz osrednjega atoma. -/
abbrev Smer := Fin 3 → ℤ

/-- Skalarni produkt smeri. -/
def skal (u v : Smer) : ℤ := u 0 * v 0 + u 1 * v 1 + u 2 * v 2

/-- Kot med smerema v stopinjah. -/
noncomputable def kotSt (u v : Smer) : ℝ := arccos ((skal u v : ℝ) / √((skal u u * skal v v : ℤ) : ℝ)) * 180 / π

/-- Dve domeni: nasprotni smeri. -/
def d2 : Fin 2 → Smer := ![![1, 1, 1], ![-1, -1, -1]]
/-- Tri domene v ravnini x + y + z = 0. -/
def d3 : Fin 3 → Smer := ![![2, -1, -1], ![-1, 2, -1], ![-1, -1, 2]]
/-- Štiri domene: tetraeder. -/
def d4 : Fin 4 → Smer := ![![1, 1, 1], ![1, -1, -1], ![-1, 1, -1], ![-1, -1, 1]]
/-- Pet domen: osni legi 0 in 1, ekvatorialne 2, 3 in 4. -/
def d5 : Fin 5 → Smer := ![![1, 1, 1], ![-1, -1, -1], ![2, -1, -1], ![-1, 2, -1], ![-1, -1, 2]]
/-- Šest domen: oktaeder; nasprotni so pari (0, 1), (2, 3), (4, 5). -/
def d6 : Fin 6 → Smer := ![![1, 0, 0], ![-1, 0, 0], ![0, 1, 0], ![0, -1, 0], ![0, 0, 1], ![0, 0, -1]]

/-- Vektorska vsota dipolov vezi: vsaka vez ima utež (velikost) in smer. -/
def vsota (s : List (ℝ × Smer)) (j : Fin 3) : ℝ := (s.map fun p => p.1 * (p.2 j : ℝ)).sum

/-- Molekula je nepolarna, če je vsota dipolov vezi nič. -/
def Nepolarna (s : List (ℝ × Smer)) : Prop := ∀ j, vsota s j = 0

/-- Prostorninski produkt treh smeri; 0 pomeni, da smeri ležijo v isti ravnini z osrednjim atomom. -/
def det (u v w : Smer) : ℤ :=
  u 0 * (v 1 * w 2 - v 2 * w 1) - u 1 * (v 0 * w 2 - v 2 * w 0) + u 2 * (v 0 * w 1 - v 1 * w 0)

/-- Formalni naboj atoma. -/
def qf (V N B : ℚ) : ℚ := V - N - B / 2

/-- Število neveznih parov na osrednjem atomu; `sp` je vsota elektronov, ki jih vezani atomi potrebujejo do okteta. -/
def Enev (V sp q : ℚ) : ℚ := (V - sp - q) / 2

/-- Osrednji atom: redi vezi do vezanih atomov in število neveznih parov. -/
structure Sredina where
  /-- Redi vezi (1 enojna, 2 dvojna, 3 trojna). -/
  redi : List ℕ
  /-- Nevezni pari. -/
  pari : ℕ

/-- Število elektronskih domen: vsaka vez, ne glede na red, in vsak nevezni par sta ena domena. -/
def Sredina.domene (s : Sredina) : ℕ := s.redi.length + s.pari

/-- Orbitale (s, p, d), ki dajo n hibridnih orbital: najprej s, nato do tri p, ostanek d. -/
def hib (n : ℕ) : ℕ × ℕ × ℕ := (min n 1, min (n - 1) 3, n - 4)

/-- Valenčni elektroni atomov. -/
inductive Atom
  | H | B | C | N | O | F | P | S | Cl | Xe

/-- Število valenčnih elektronov. -/
def val : Atom → ℚ
  | .H => 1 | .B => 3 | .C => 4 | .N => 5 | .O => 6 | .F => 7 | .P => 5 | .S => 6 | .Cl => 7 | .Xe => 8

/-- Elektroni, ki jih vezani atom potrebuje do polne lupine (2 pri vodiku, 8 sicer). -/
def p (a : Atom) : ℚ := (match a with | .H => 2 | _ => 8) - val a

/-! ## Orodja -/

/-- Kosinus kota med smerema iz celih števil določi kot.
pomozno -/
theorem kot_iz (u v : Smer) (a b : ℤ) (x : ℝ) (hb : 0 < b) (h1 : skal u v = a) (h2 : skal u u * skal v v = b ^ 2) (hx : 0 ≤ x)
    (hx' : x ≤ 180) (h : cos (st x) = a / b) : kotSt u v = x := by
  have hp := pi_pos
  have e : √((skal u u * skal v v : ℤ) : ℝ) = b := by
    rw [h2]; push_cast; exact sqrt_sq (by exact_mod_cast hb.le)
  rw [kotSt, e, h1, ← h, arccos_cos (by rw [st]; positivity) (by rw [st, div_le_iff₀ (by norm_num)]; nlinarith), st]
  field_simp

/-- cos 180°, cos 120° in cos 90°.
pomozno -/
theorem cosi : cos (st 180) = -1 ∧ cos (st 120) = -1 / 2 ∧ cos (st 90) = 0 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [show st 180 = π by rw [st]; ring, cos_pi]
  · rw [show st 120 = π - π / 3 by rw [st]; ring, cos_pi_sub, cos_pi_div_three]; norm_num
  · rw [show st 90 = π / 2 by rw [st]; ring, cos_pi_div_two]

/-- Meje za kosinus majhnega kota.
pomozno -/
theorem osnova {z lo hi a b : ℝ} (h0 : 0 < lo) (h1 : lo ≤ z) (h2 : z ≤ hi) (h3 : hi ≤ 1)
    (ha : a ≤ 1 - hi ^ 2 / 2 - hi ^ 4 * (5 / 96)) (hb : 1 - lo ^ 2 / 2 + hi ^ 4 * (5 / 96) ≤ b) : a ≤ cos z ∧ cos z ≤ b := by
  have hz : 0 < z := h0.trans_le h1
  have k := abs_le.1 (cos_bound (x := z) (by rw [abs_of_pos hz]; linarith))
  rw [abs_of_pos hz] at k
  have q1 : lo ^ 2 ≤ z ^ 2 := by gcongr
  have q2 : z ^ 2 ≤ hi ^ 2 := by gcongr
  have q3 : z ^ 4 ≤ hi ^ 4 := by gcongr
  constructor <;> linarith [k.1, k.2]

/-- Meje za kosinus dvojnega kota.
pomozno -/
theorem podvoji {x y a b a' b' : ℝ} (h : a ≤ cos x ∧ cos x ≤ b) (hy : y = 2 * x) (h0 : 0 ≤ a) (h1 : a' ≤ 2 * a ^ 2 - 1)
    (h2 : 2 * b ^ 2 - 1 ≤ b') : a' ≤ cos y ∧ cos y ≤ b' := by
  have q1 : a ^ 2 ≤ cos x ^ 2 := by have := h.1; gcongr
  have q2 : cos x ^ 2 ≤ b ^ 2 := by have := h0.trans h.1; have := h.2; gcongr
  rw [hy, cos_two_mul]
  constructor <;> linarith

/-- Številske meje za cos 52,25°, iz meje pri majhnem kotu in 3 podvojitev.
pomozno -/
theorem cos_52 : 0.61133730772 ≤ cos (st 52.25) ∧ cos (st 52.25) ≤ 0.61231526248 := by
  have p1 := pi_gt_d20
  have p2 := pi_lt_d20
  have b0 : 0.99349413871 ≤ cos (st 52.25 / 8) ∧ cos (st 52.25 / 8) ≤ 0.993511727 :=
    osnova (lo := 0.11399181677087) (hi := 0.11399181677088) (by norm_num) (by rw [st]; linarith) (by rw [st]; linarith) (by norm_num) (by norm_num) (by norm_num)
  have b1 : 0.9740612073 ≤ cos (st 52.25 / 4) ∧ cos (st 52.25 / 4) ≤ 0.97413110338 :=
    podvoji b0 (by ring) (by norm_num) (by norm_num) (by norm_num)
  have b2 : 0.89759047113 ≤ cos (st 52.25 / 2) ∧ cos (st 52.25 / 2) ≤ 0.89786281315 :=
    podvoji b1 (by ring) (by norm_num) (by norm_num) (by norm_num)
  have b3 : 0.61133730772 ≤ cos (st 52.25) ∧ cos (st 52.25) ≤ 0.61231526248 :=
    podvoji b2 (by ring) (by norm_num) (by norm_num) (by norm_num)
  exact b3

/-- Številske meje za cos 109,45°, iz meje pri majhnem kotu in 7 podvojitev.
pomozno -/
theorem cos_10945 : -0.33302176966 ≤ cos (st 109.45) ∧ cos (st 109.45) ≤ -0.33297984618 := by
  have p1 := pi_gt_d20
  have p2 := pi_lt_d20
  have b0 : 0.99988863559 ≤ cos (st 109.45 / 128) ∧ cos (st 109.45 / 128) ≤ 0.99988864077 :=
    osnova (lo := 0.01492392864302) (hi := 0.01492392864303) (by norm_num) (by rw [st]; linarith) (by rw [st]; linarith) (by norm_num) (by norm_num) (by norm_num)
  have b1 : 0.99955456716 ≤ cos (st 109.45 / 64) ∧ cos (st 109.45 / 64) ≤ 0.99955458789 :=
    podvoji b0 (by ring) (by norm_num) (by norm_num) (by norm_num)
  have b2 : 0.99821866546 ≤ cos (st 109.45 / 32) ∧ cos (st 109.45 / 32) ≤ 0.99821874835 :=
    podvoji b1 (by ring) (by norm_num) (by norm_num) (by norm_num)
  have b3 : 0.99288100814 ≤ cos (st 109.45 / 16) ∧ cos (st 109.45 / 16) ≤ 0.99288133912 :=
    podvoji b2 (by ring) (by norm_num) (by norm_num) (by norm_num)
  have b4 : 0.97162539265 ≤ cos (st 109.45 / 8) ∧ cos (st 109.45 / 8) ≤ 0.97162670715 :=
    podvoji b3 (by ring) (by norm_num) (by norm_num) (by norm_num)
  have b5 : 0.88811180728 ≤ cos (st 109.45 / 4) ∧ cos (st 109.45 / 4) ≤ 0.8881169161 :=
    podvoji b4 (by ring) (by norm_num) (by norm_num) (by norm_num)
  have b6 : 0.57748516446 ≤ cos (st 109.45 / 2) ∧ cos (st 109.45 / 2) ≤ 0.57750331333 :=
    podvoji b5 (by ring) (by norm_num) (by norm_num) (by norm_num)
  have b7 : -0.33302176966 ≤ cos (st 109.45) ∧ cos (st 109.45) ≤ -0.33297984618 :=
    podvoji b6 (by ring) (by norm_num) (by norm_num) (by norm_num)
  exact b7

/-- Številske meje za cos 109,55°, iz meje pri majhnem kotu in 7 podvojitev.
pomozno -/
theorem cos_10955 : -0.33466710473 ≤ cos (st 109.55) ∧ cos (st 109.55) ≤ -0.33462508321 := by
  have p1 := pi_gt_d20
  have p2 := pi_lt_d20
  have b0 : 0.99988843199 ≤ cos (st 109.55 / 128) ∧ cos (st 109.55 / 128) ≤ 0.99988843719 :=
    osnova (lo := 0.01493756402781) (hi := 0.01493756402782) (by norm_num) (by rw [st]; linarith) (by rw [st]; linarith) (by norm_num) (by norm_num) (by norm_num)
  have b1 : 0.99955375285 ≤ cos (st 109.55 / 64) ∧ cos (st 109.55 / 64) ≤ 0.99955377366 :=
    podvoji b0 (by ring) (by norm_num) (by norm_num) (by norm_num)
  have b2 : 0.99821540967 ≤ cos (st 109.55 / 32) ∧ cos (st 109.55 / 32) ≤ 0.99821549288 :=
    podvoji b1 (by ring) (by norm_num) (by norm_num) (by norm_num)
  have b3 : 0.9928680082 ≤ cos (st 109.55 / 16) ∧ cos (st 109.55 / 16) ≤ 0.99286834046 :=
    podvoji b2 (by ring) (by norm_num) (by norm_num) (by norm_num)
  have b4 : 0.97157376341 ≤ cos (st 109.55 / 8) ∧ cos (st 109.55 / 8) ≤ 0.97157508298 :=
    podvoji b3 (by ring) (by norm_num) (by norm_num) (by norm_num)
  have b5 : 0.88791115549 ≤ cos (st 109.55 / 4) ∧ cos (st 109.55 / 4) ≤ 0.88791628374 :=
    podvoji b4 (by ring) (by norm_num) (by norm_num) (by norm_num)
  have b6 : 0.57677244008 ≤ cos (st 109.55 / 2) ∧ cos (st 109.55 / 2) ≤ 0.57679065387 :=
    podvoji b5 (by ring) (by norm_num) (by norm_num) (by norm_num)
  have b7 : -0.33466710473 ≤ cos (st 109.55) ∧ cos (st 109.55) ≤ -0.33462508321 :=
    podvoji b6 (by ring) (by norm_num) (by norm_num) (by norm_num)
  exact b7

/-- Koti med domenami: 180° pri dveh, 120° pri treh.
pomozno -/
theorem koti23 : kotSt (d2 0) (d2 1) = 180 ∧ ∀ i j, i ≠ j → kotSt (d3 i) (d3 j) = 120 := by
  have h : ∀ i j, i ≠ j → skal (d3 i) (d3 j) = -3 ∧ skal (d3 i) (d3 i) * skal (d3 j) (d3 j) = 6 ^ 2 := by decide
  refine ⟨kot_iz _ _ (-3) 3 _ (by norm_num) (by decide) (by decide) (by norm_num) (by norm_num) (by rw [cosi.1]; norm_num), fun i j k => ?_⟩
  exact kot_iz _ _ (-3) 6 _ (by norm_num) (h i j k).1 (h i j k).2 (by norm_num) (by norm_num) (by rw [cosi.2.1]; norm_num)

/-- Kot med poljubnima smerema tetraedra je arccos(−1/3), zaokroženo 109,5°.
pomozno -/
theorem kot4 (i j : Fin 4) (k : i ≠ j) : Zao 1 (kotSt (d4 i) (d4 j)) 109.5 := by
  have h : ∀ i j, i ≠ j → skal (d4 i) (d4 j) = -1 ∧ skal (d4 i) (d4 i) * skal (d4 j) (d4 j) = 3 ^ 2 := by decide
  have hp := pi_pos
  have e : √((skal (d4 i) (d4 i) * skal (d4 j) (d4 j) : ℤ) : ℝ) = 3 := by
    rw [(h i j k).2]; rw [show (((3 : ℤ) ^ 2 : ℤ) : ℝ) = 3 ^ 2 by norm_num]; exact sqrt_sq (by norm_num)
  have r : ∀ x : ℝ, 0 ≤ x → x ≤ 180 → arccos (cos (st x)) = st x := fun x h0 h1 =>
    arccos_cos (x := st x) (by rw [st]; positivity) (by rw [st, div_le_iff₀ (by norm_num)]; nlinarith)
  have a1 : st 109.45 ≤ arccos (((-1 : ℤ) : ℝ) / 3) := by
    rw [← r 109.45 (by norm_num) (by norm_num)]
    exact arccos_le_arccos (by have := cos_10945.1; push_cast; linarith)
  have a2 : arccos (((-1 : ℤ) : ℝ) / 3) ≤ st 109.55 := by
    rw [← r 109.55 (by norm_num) (by norm_num)]
    exact arccos_le_arccos (by have := cos_10955.2; push_cast; linarith)
  rw [st] at a1 a2
  rw [Zao, kotSt, e, (h i j k).1, abs_le]
  constructor
  · rw [le_sub_iff_add_le, le_div_iff₀ hp]; norm_num at *; linarith
  · rw [sub_le_iff_le_add, div_le_iff₀ hp]; norm_num at *; linarith

/-- Koti v trikotni bipiramidi: osni–ekvatorialni 90°, ekvatorialni med seboj 120°, osna med seboj 180°.
pomozno -/
theorem koti5 : (∀ i j : Fin 5, i < 2 → 2 ≤ j → kotSt (d5 i) (d5 j) = 90) ∧
    (∀ i j : Fin 5, 2 ≤ i → 2 ≤ j → i ≠ j → kotSt (d5 i) (d5 j) = 120) ∧ kotSt (d5 0) (d5 1) = 180 := by
  have h1 : ∀ i j : Fin 5, 2 ≤ i → 2 ≤ j → i ≠ j → skal (d5 i) (d5 j) = -3 ∧ skal (d5 i) (d5 i) * skal (d5 j) (d5 j) = 6 ^ 2 := by decide
  have h0 : ∀ i j : Fin 5, i < 2 → 2 ≤ j → skal (d5 i) (d5 j) = 0 := by decide
  refine ⟨fun i j a b => ?_, fun i j a b c => ?_, ?_⟩
  · have hp := pi_pos
    rw [kotSt, h0 i j a b, Int.cast_zero, zero_div, arccos_zero]; field_simp; norm_num
  · exact kot_iz _ _ (-3) 6 _ (by norm_num) (h1 i j a b c).1 (h1 i j a b c).2 (by norm_num) (by norm_num) (by rw [cosi.2.1]; norm_num)
  · exact kot_iz _ _ (-3) 3 _ (by norm_num) (by decide) (by decide) (by norm_num) (by norm_num) (by rw [cosi.1]; norm_num)

/-- Koti v oktaedru: 90°, le nasprotni legi oklepata 180°.
pomozno -/
theorem koti6 : (∀ i j : Fin 6, i ≠ j → i.val / 2 ≠ j.val / 2 → kotSt (d6 i) (d6 j) = 90) ∧
    ∀ i j : Fin 6, i ≠ j → i.val / 2 = j.val / 2 → kotSt (d6 i) (d6 j) = 180 := by
  have h0 : ∀ i j : Fin 6, i ≠ j → i.val / 2 ≠ j.val / 2 → skal (d6 i) (d6 j) = 0 := by decide
  have h1 : ∀ i j : Fin 6, i ≠ j → i.val / 2 = j.val / 2 → skal (d6 i) (d6 j) = -1 ∧ skal (d6 i) (d6 i) * skal (d6 j) (d6 j) = 1 ^ 2 := by
    decide
  refine ⟨fun i j a b => ?_, fun i j a b => ?_⟩
  · have hp := pi_pos
    rw [kotSt, h0 i j a b, Int.cast_zero, zero_div, arccos_zero]; field_simp; norm_num
  · exact kot_iz _ _ (-1) 1 _ (by norm_num) (h1 i j a b).1 (h1 i j a b).2 (by norm_num) (by norm_num) (by rw [cosi.1]; norm_num)

/-- Simetrične oblike z enakimi vezmi: vsota dipolov je nič (pri bipiramidi smeta biti osni in ekvatorialni dipol različna).
pomozno -/
theorem simetricne (m a e : ℝ) : Nepolarna [(m, d2 0), (m, d2 1)] ∧ Nepolarna [(m, d3 0), (m, d3 1), (m, d3 2)] ∧
    Nepolarna [(m, d4 0), (m, d4 1), (m, d4 2), (m, d4 3)] ∧ Nepolarna [(m, d6 0), (m, d6 1), (m, d6 2), (m, d6 3)] ∧
    Nepolarna [(a, d5 0), (a, d5 1), (e, d5 2), (e, d5 3), (e, d5 4)] ∧
    Nepolarna [(m, d6 0), (m, d6 1), (m, d6 2), (m, d6 3), (m, d6 4), (m, d6 5)] := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intro j <;> fin_cases j <;> simp [vsota, d2, d3, d4, d5, d6] <;> ring

/-- Tetraeder, v katerem ima eno mesto drugačno utež (0 za nevezni par), ima neničelno vsoto.
pomozno -/
theorem tetra_polarna (c h : ℝ) (k : h ≠ c) : ¬ Nepolarna [(h, d4 0), (c, d4 1), (c, d4 2), (c, d4 3)] := by
  intro q
  have := q 0
  simp [vsota, d4] at this
  exact k (by linarith)

/-- Gugalnica (bipiramida brez ekvatorialne lege 4) ima neničelno vsoto, če je ekvatorialni dipol neničelen.
pomozno -/
theorem gugalnica_polarna (a e : ℝ) (he : e ≠ 0) : ¬ Nepolarna [(a, d5 0), (a, d5 1), (e, d5 2), (e, d5 3)] := by
  intro q
  have := q 2
  simp [vsota, d5] at this
  exact he (by linarith)

/-! ## Uvod in razlaga -/

/-- 44/18 je med 2,4 in 2,5 (zaokroženo 2,44).
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#dvainpolkrat
besedilo: »Molekula $\mathrm{CO_2}$ ($M = 44\,\mathrm{g/mol}$) je skoraj dvainpolkrat težja od molekule vode ($M = 18\,\mathrm{g/mol}$).« -/
theorem dvainpolkrat : (2.4 : ℝ) < 44 / 18 ∧ (44 / 18 : ℝ) < 2.5 ∧ Zao 2 (44 / 18) 2.44 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [Zao, abs_le]; norm_num

/-- Elektroni okoli osrednjega atoma so vezni in nevezni; z V valenčnimi elektroni in enojnimi vezmi jih je pri BF₃ 6, pri SF₆ 12.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#razsirjen-oktet
besedilo: »$\mathrm{BF_3}$ ima okoli bora 6 elektronov, $\mathrm{SF_6}$ okoli žvepla 12« -/
theorem razsirjen_oktet : 2 * 3 + 2 * Enev (val .B) (3 * p .F) 0 = 6 ∧ 2 * 6 + 2 * Enev (val .S) (6 * p .F) 0 = 12 := by
  norm_num [Enev, val, p]

/-- Ozon: resonančni strukturi imata reda vezi (2, 1) in (1, 2), v povprečju sta oba enaka 3/2.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#ozon-resonanca
besedilo: »prava molekula je njihovo povprečje, obe vezi $\mathrm{O{-}O}$ sta enaki.« -/
theorem ozon_resonanca : ∀ i : Fin 2, ((![2, 1] : Fin 2 → ℚ) i + (![1, 2] : Fin 2 → ℚ) i) / 2 = 3 / 2 := by
  intro i; fin_cases i <;> norm_num

example := ozon_resonanca 0

/-- Atomu pripadajo vsi nevezni elektroni in polovica veznih; formalni naboj je razlika med V in tem številom.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#formalni-pomen
besedilo: »**Formalni naboj** $q_\mathrm{f}$ pove, koliko elektronov ima atom v strukturi manj ali več, kot bi jih imel sam:« -/
theorem formalni_pomen (V N : ℚ) (redi : List ℕ) :
    qf V N (2 * (redi.sum : ℚ)) = V - (N + redi.sum) ∧ (qf V N (2 * (redi.sum : ℚ)) < 0 ↔ V < N + redi.sum) := by
  have e : qf V N (2 * (redi.sum : ℚ)) = V - (N + redi.sum) := by rw [qf]; ring
  exact ⟨e, by rw [e, sub_neg]⟩

/-- Če so porabljeni vsi valenčni elektroni delca z nabojem q (vez reda r med i in j je v `r i j` in `r j i`, zato prispeva 2r elektronov),
je vsota formalnih nabojev vseh atomov enaka q.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#formalni-naboj
besedilo: »$$q_\mathrm{f} = V - N - \frac{B}{2}$$« -/
theorem formalni_naboj {k : ℕ} (V N : Fin k → ℚ) (r : Fin k → Fin k → ℚ) (q : ℚ) (h : ∑ i, N i + ∑ i, ∑ j, r i j = ∑ i, V i - q) :
    (∀ i, qf (V i) (N i) (2 * ∑ j, r i j) = V i - N i - (2 * ∑ j, r i j) / 2) ∧ ∑ i, qf (V i) (N i) (2 * ∑ j, r i j) = q := by
  refine ⟨fun i => rfl, ?_⟩
  have e : ∀ i, qf (V i) (N i) (2 * ∑ j, r i j) = V i - N i - ∑ j, r i j := fun i => by rw [qf]; ring
  rw [Finset.sum_congr rfl fun i _ => e i, Finset.sum_sub_distrib, Finset.sum_sub_distrib]
  linarith

example := formalni_naboj (k := 2) (fun _ => 1) (fun _ => 0) (fun i j => if i = j then 0 else 1) 0 (by norm_num [Fin.sum_univ_succ])

/-- Vez poljubnega reda in vsak nevezni par sta po ena domena.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#domena
besedilo: »enojna, dvojna ali trojna vez šteje kot ena domena, prav tako vsak nevezni par.« -/
theorem domena (redi : List ℕ) (r : ℕ) (e : ℕ) : (Sredina.mk (r :: redi) e).domene = (Sredina.mk redi e).domene + 1 ∧
    (Sredina.mk redi (e + 1)).domene = (Sredina.mk redi e).domene + 1 := by
  simp only [Sredina.domene, List.length_cons]; omega

/-- Izpeljava: vseh elektronov je V + Σv − q; vsak vezani atom ima z vezmi vred v + p elektronov (polno lupino), ostanek na osrednjem atomu
so nevezni pari.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#nevezni-pari
besedilo: »$$E = \frac{V - \sum p - q}{2}$$« -/
theorem nevezni_pari {k : ℕ} (V q E : ℚ) (v pp : Fin k → ℚ) (h : 2 * E + ∑ i, (v i + pp i) = V + ∑ i, v i - q) :
    E = (V - ∑ i, pp i - q) / 2 ∧ E = Enev V (∑ i, pp i) q := by
  rw [Finset.sum_add_distrib] at h
  have : E = (V - ∑ i, pp i - q) / 2 := by linarith
  exact ⟨this, this⟩

example := nevezni_pari (k := 2) 6 0 2 (fun _ => 1) (fun _ => 1) (by norm_num)

/-- Do polne lupine potrebujejo vodik in halogena 1 elektron, kisik in žveplo 2.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#potreba
besedilo: »koliko elektronov potrebuje vsak vezani atom do okteta ($1$ za $\mathrm{H}$ in halogene, $2$ za $\mathrm{O}$ in $\mathrm{S}$)« -/
theorem potreba : p .H = 1 ∧ p .F = 1 ∧ p .Cl = 1 ∧ p .O = 2 ∧ p .S = 2 := by norm_num [p, val]

/-- Število domen je število vezanih atomov in neveznih parov, za poljubne rede vezi.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#stevilo-domen
besedilo: »$$N_\mathrm{d} = X + E$$« -/
theorem stevilo_domen (X E : ℕ) (redi : List ℕ) (h : redi.length = X) : (Sredina.mk redi E).domene = X + E := by
  rw [Sredina.domene, h]

example := stevilo_domen 2 0 [2, 2] rfl

/-- Dve domeni: 180°, sp.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#dve
besedilo: »| 2 | linearna | $180°$ | $sp$ |« -/
theorem dve : kotSt (d2 0) (d2 1) = 180 ∧ hib 2 = (1, 1, 0) := ⟨koti23.1, rfl⟩

/-- Tri domene: vsak par oklepa 120° in vse smeri ležijo v ravnini; sp².
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#tri
besedilo: »| 3 | trikotna | $120°$ | $sp^2$ |« -/
theorem tri : (∀ i j, i ≠ j → kotSt (d3 i) (d3 j) = 120) ∧ det (d3 0) (d3 1) (d3 2) = 0 ∧ hib 3 = (1, 2, 0) :=
  ⟨koti23.2, by decide, rfl⟩

example := tri.1 0 1 (by decide)

/-- Štiri domene: vsak par oklepa 109,5°; sp³.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#stiri
besedilo: »| 4 | tetraedrska | $109{,}5°$ | $sp^3$ |« -/
theorem stiri : (∀ i j, i ≠ j → Zao 1 (kotSt (d4 i) (d4 j)) 109.5) ∧ hib 4 = (1, 3, 0) := ⟨kot4, rfl⟩

example := stiri.1 0 1 (by decide)

/-- Pet domen: sosednje so pod 90° (osna in ekvatorialna) ali 120° (ekvatorialni); sp³d.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#pet
besedilo: »| 5 | bipiramida | $90°$, $120°$ | $sp^3d$ |« -/
theorem pet : (∀ i j : Fin 5, i < 2 → 2 ≤ j → kotSt (d5 i) (d5 j) = 90) ∧
    (∀ i j : Fin 5, 2 ≤ i → 2 ≤ j → i ≠ j → kotSt (d5 i) (d5 j) = 120) ∧ hib 5 = (1, 3, 1) := ⟨koti5.1, koti5.2.1, rfl⟩

example := pet.1 0 2 (by decide) (by decide)
example := pet.2.1 2 3 (by decide) (by decide) (by decide)

/-- Šest domen: sosednje so pod 90° (vsaka ima štiri sosede); sp³d².
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#sest
besedilo: »| 6 | oktaedrska | $90°$ | $sp^3d^2$ |« -/
theorem sest : (∀ i j : Fin 6, i ≠ j → i.val / 2 ≠ j.val / 2 → kotSt (d6 i) (d6 j) = 90) ∧
    (∀ i : Fin 6, (Finset.univ.filter fun j : Fin 6 => i ≠ j ∧ i.val / 2 ≠ j.val / 2).card = 4) ∧ hib 6 = (1, 3, 2) :=
  ⟨koti6.1, by decide, rfl⟩

example := sest.1 0 2 (by decide) (by decide)

/-- Metan: X = 4, E = 0, štiri domene, koti 109,5°.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#metan
besedilo: »| $\mathrm{CH_4}$ | 4 | 0 | tetraeder, $109{,}5°$ |« -/
theorem metan : Enev (val .C) (4 * p .H) 0 = 0 ∧ (Sredina.mk [1, 1, 1, 1] 0).domene = 4 ∧ ∀ i j, i ≠ j → Zao 1 (kotSt (d4 i) (d4 j)) 109.5 :=
  ⟨by norm_num [Enev, val, p], rfl, kot4⟩

example := metan.2.2 0 1 (by decide)

/-- Amonijak: X = 3, E = 1, štiri domene.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#amonijak
besedilo: »$\mathrm{NH_3}$ | 3 | 1 |« -/
theorem amonijak : Enev (val .N) (3 * p .H) 0 = 1 ∧ (Sredina.mk [1, 1, 1] 1).domene = 4 := ⟨by norm_num [Enev, val, p], rfl⟩

/-- Voda: X = 2, E = 2, štiri domene.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#voda
besedilo: »$\mathrm{H_2O}$ | 2 | 2 |« -/
theorem voda : Enev (val .O) (2 * p .H) 0 = 2 ∧ (Sredina.mk [1, 1] 2).domene = 4 := ⟨by norm_num [Enev, val, p], rfl⟩

/-- Bipiramida ima dve osni in tri ekvatorialne lege; ekvatorialna ima pod 90° dve sosedi, osna tri.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#ekvatorialna
besedilo: »Trikotna bipiramida ima dve osni legi (zgoraj in spodaj) in tri ekvatorialne (v trikotniku okoli sredine). Pri petih domenah gredo nevezni pari v ekvatorialne lege, kjer imajo pod kotom $90°$ le dve sosednji domeni namesto treh.« -/
theorem ekvatorialna : (Finset.univ.filter fun i : Fin 5 => i < 2).card = 2 ∧ (Finset.univ.filter fun i : Fin 5 => 2 ≤ i).card = 3 ∧
    (∀ i : Fin 5, 2 ≤ i → (Finset.univ.filter fun j => skal (d5 i) (d5 j) = 0).card = 2) ∧
    (∀ i : Fin 5, i < 2 → (Finset.univ.filter fun j => skal (d5 i) (d5 j) = 0).card = 3) ∧
    ∀ i j : Fin 5, skal (d5 i) (d5 j) = 0 → kotSt (d5 i) (d5 j) = 90 := by
  refine ⟨by decide, by decide, by decide, by decide, fun i j h => ?_⟩
  have hp := pi_pos
  rw [kotSt, h, Int.cast_zero, zero_div, arccos_zero]; field_simp; norm_num

example := ekvatorialna.2.2.1 2 (by decide)
example := ekvatorialna.2.2.2.1 0 (by decide)
example := ekvatorialna.2.2.2.2 0 2 (by decide)

/-- BCl₃: E = 0, tri domene, ravnina, 120°; PCl₃: E = 1, štiri domene, tri vezi iz tetraedra ne ležijo v ravnini z osrednjim atomom.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#bcl3-pcl3
besedilo: »Bor: $E = \frac{3 - 3}{2} = 0$, tri domene, trikotna ravninska oblika s koti $120°$. Fosfor: $E = \frac{5 - 3}{2} = 1$, štiri domene, trikotna piramida. Enaka formula še ne pomeni enake oblike.« -/
theorem bcl3_pcl3 : Enev (val .B) (3 * p .Cl) 0 = (3 - 3) / 2 ∧ Enev (val .B) (3 * p .Cl) 0 = 0 ∧ (Sredina.mk [1, 1, 1] 0).domene = 3 ∧
    det (d3 0) (d3 1) (d3 2) = 0 ∧ (∀ i j, i ≠ j → kotSt (d3 i) (d3 j) = 120) ∧ Enev (val .P) (3 * p .Cl) 0 = (5 - 3) / 2 ∧
    Enev (val .P) (3 * p .Cl) 0 = 1 ∧ (Sredina.mk [1, 1, 1] 1).domene = 4 ∧ det (d4 1) (d4 2) (d4 3) ≠ 0 :=
  ⟨by norm_num [Enev, val, p], by norm_num [Enev, val, p], rfl, by decide, koti23.2, by norm_num [Enev, val, p],
    by norm_num [Enev, val, p], rfl, by decide⟩

example := bcl3_pcl3.2.2.2.2.1 0 1 (by decide)

/-- Dipola vezi velikosti μ v ravnini, simetrična glede na os y, s kotom θ med seboj. -/
noncomputable def dipola (μ θ : ℝ) : (ℝ × ℝ) × (ℝ × ℝ) := ((μ * sin (θ / 2), μ * cos (θ / 2)), (-(μ * sin (θ / 2)), μ * cos (θ / 2)))

/-- Dipola imata velikost μ in oklepata kot θ (skalarni produkt μ² cos θ); vodoravni komponenti se odštejeta, navpični seštejeta, velikost
vsote je 2 μ cos(θ/2).
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#dipol-kotna
besedilo: »$$\mu = 2\,\mu_\mathrm{v}\cos\frac{\theta}{2}$$« -/
theorem dipol_kotna (μ θ : ℝ) (hμ : 0 ≤ μ) (h0 : 0 ≤ θ) (h1 : θ ≤ π) : let d := dipola μ θ
    √(d.1.1 ^ 2 + d.1.2 ^ 2) = μ ∧ d.1.1 * d.2.1 + d.1.2 * d.2.2 = μ ^ 2 * cos θ ∧
      √((d.1.1 + d.2.1) ^ 2 + (d.1.2 + d.2.2) ^ 2) = 2 * μ * cos (θ / 2) := by
  have hc : 0 ≤ cos (θ / 2) := cos_nonneg_of_mem_Icc ⟨by linarith, by linarith⟩
  have e : cos θ = cos (θ / 2) ^ 2 - sin (θ / 2) ^ 2 := by rw [← cos_two_mul']; congr 1; ring
  have s := sin_sq_add_cos_sq (θ / 2)
  refine ⟨?_, ?_, ?_⟩ <;> simp only [dipola]
  · rw [show (μ * sin (θ / 2)) ^ 2 + (μ * cos (θ / 2)) ^ 2 = μ ^ 2 * (sin (θ / 2) ^ 2 + cos (θ / 2) ^ 2) by ring, s, mul_one, sqrt_sq hμ]
  · rw [e]; ring
  · rw [show (μ * sin (θ / 2) + -(μ * sin (θ / 2))) ^ 2 + (μ * cos (θ / 2) + μ * cos (θ / 2)) ^ 2 = (2 * μ * cos (θ / 2)) ^ 2 by ring,
      sqrt_sq (by positivity)]

example := dipol_kotna 1.51 (π / 2) (by norm_num) (by positivity) (by linarith [pi_pos])

/-- Pri θ = 180° je μ = 0 za vsak dipol vezi; razlika elektronegativnosti pri C=O je 0,89.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#co2-nepolaren
besedilo: »Pri $\theta = 180°$ je $\cos 90° = 0$, zato je $\mathrm{CO_2}$ nepolaren, čeprav je vez $\mathrm{C{=}O}$ polarna ($\Delta\chi = 3{,}44 - 2{,}55 = 0{,}89$).« -/
theorem co2_nepolaren (μ : ℝ) : cos (st 90) = 0 ∧ 2 * μ * cos (st 180 / 2) = 0 ∧ Nepolarna [(μ, d2 0), (μ, d2 1)] ∧ (3.44 - 2.55 : ℝ) = 0.89 := by
  refine ⟨cosi.2.2, ?_, (simetricne μ 0 0).1, by norm_num⟩
  rw [show st 180 / 2 = st 90 by rw [st, st]; ring, cosi.2.2, mul_zero]

/-- Vse naštete simetrične oblike z enakimi zunanjimi atomi imajo vsoto dipolov 0.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#simetricne-oblike
besedilo: »Simetrične oblike z enakimi zunanjimi atomi (linearna, trikotna ravninska, tetraeder, kvadrat, oktaeder, bipiramida) so nepolarne.« -/
theorem simetricne_oblike (m a e : ℝ) : Nepolarna [(m, d2 0), (m, d2 1)] ∧ Nepolarna [(m, d3 0), (m, d3 1), (m, d3 2)] ∧
    Nepolarna [(m, d4 0), (m, d4 1), (m, d4 2), (m, d4 3)] ∧ Nepolarna [(m, d6 0), (m, d6 1), (m, d6 2), (m, d6 3)] ∧
    Nepolarna [(m, d6 0), (m, d6 1), (m, d6 2), (m, d6 3), (m, d6 4), (m, d6 5)] ∧
    Nepolarna [(a, d5 0), (a, d5 1), (e, d5 2), (e, d5 3), (e, d5 4)] :=
  ⟨(simetricne m a e).1, (simetricne m a e).2.1, (simetricne m a e).2.2.1, (simetricne m a e).2.2.2.1, (simetricne m a e).2.2.2.2.2,
    (simetricne m a e).2.2.2.2.1⟩

/-- CCl₄: štirje enaki dipoli imajo vsoto 0; če je dipol ene vezi (C–H) drugačen, vsota ni nič.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#ccl4-chcl3
besedilo: »Pri $\mathrm{CCl_4}$ so štirje enaki dipoli razporejeni simetrično in se odštejejo. Pri $\mathrm{CHCl_3}$ je en klor zamenjan z vodikom, katerega vez s C je skoraj nepolarna. Simetrija se poruši, vsota dipolov ni več nič.« -/
theorem ccl4_chcl3 (c h : ℝ) (k : h ≠ c) : Nepolarna [(c, d4 0), (c, d4 1), (c, d4 2), (c, d4 3)] ∧
    ¬ Nepolarna [(h, d4 0), (c, d4 1), (c, d4 2), (c, d4 3)] := ⟨(simetricne c 0 0).2.2.1, tetra_polarna c h k⟩

example := ccl4_chcl3 1 0 (by norm_num)

/-- Ena orbitala s in tri p dajo štiri hibride; za vsako število domen od 1 naprej je hibridnih orbital toliko kot domen.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#hibridi
besedilo: »Rešitev je **hibridizacija**: ena orbitala $s$ in tri orbitale $p$ se zmešajo v štiri enake hibridne orbitale $sp^3$. Število hibridnih orbital je vedno enako številu domen $N_\mathrm{d}$.« -/
theorem hibridi (n : ℕ) (h : 1 ≤ n) : hib 4 = (1, 3, 0) ∧ 1 + 3 = 4 ∧ (hib n).1 + (hib n).2.1 + (hib n).2.2 = n := by
  refine ⟨rfl, rfl, ?_⟩
  simp only [hib]; omega

example := hibridi 4 (by norm_num)

/-! ## Primer 1 -/

/-- Osrednji atom z vezmi danih redov in e neveznimi pari: q_f = V − 2e − Σ redov, domen je X + E.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#p1-obrazec
besedilo: »$q_\mathrm{f} = V - N - \dfrac{B}{2}$; $N_\mathrm{d} = X + E$« -/
theorem p1_obrazec (V : ℚ) (s : Sredina) : qf V (2 * s.pari) (2 * (s.redi.sum : ℚ)) = V - 2 * s.pari - s.redi.sum ∧
    s.domene = s.redi.length + s.pari := ⟨by rw [qf]; ring, rfl⟩

/-- 16 valenčnih elektronov; O=C=O: nevezni 4, 0, 4 in dve dvojni vezi, O≡C–O: nevezni 2, 0, 6 ter trojna in enojna.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#p1-valencni
besedilo: »Valenčnih elektronov je $4 + 2 \cdot 6 = 16$; obe strukturi jih imata 16.« -/
theorem p1_valencni : val .C + 2 * val .O = 4 + 2 * 6 ∧ val .C + 2 * val .O = 16 ∧ (4 + 0 + 4) + 2 * (2 + 2) = 16 ∧
    (2 + 0 + 6) + 2 * (3 + 1) = 16 := by norm_num [val]

/-- O=C=O: formalni naboji kisika in ogljika so 0.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#p1-prva
besedilo: »$\mathrm{O{=}C{=}O}$: vsak kisik ima 4 nevezne in 4 vezne elektrone, $q_\mathrm{f} = 6 - 4 - 2 = 0$. Ogljik: $q_\mathrm{f} = 4 - 0 - 4 = 0$.« -/
theorem p1_prva : qf (val .O) 4 4 = 6 - 4 - 2 ∧ qf (val .O) 4 4 = 0 ∧ qf (val .C) 0 8 = 4 - 0 - 4 ∧ qf (val .C) 0 8 = 0 := by
  norm_num [qf, val]

/-- O≡C–O: +1 na kisiku s trojno vezjo, −1 na kisiku z enojno, ogljik 0.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#p1-druga
besedilo: »$\mathrm{O{\equiv}C{-}O}$: kisik s trojno vezjo ima $q_\mathrm{f} = 6 - 2 - 3 = 1$, kisik z enojno $q_\mathrm{f} = 6 - 6 - 1 = -1$, ogljik $0$.« -/
theorem p1_druga : qf (val .O) 2 6 = 6 - 2 - 3 ∧ qf (val .O) 2 6 = 1 ∧ qf (val .O) 6 2 = 6 - 6 - 1 ∧ qf (val .O) 6 2 = -1 ∧
    qf (val .C) 0 (6 + 2) = 0 := by norm_num [qf, val]

/-- Vsota absolutnih vrednosti formalnih nabojev je pri prvi strukturi 0, pri drugi 2.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#p1-primerjava
besedilo: »Prva struktura nima formalnih nabojev, zato je boljša.« -/
theorem p1_primerjava : (qf (val .O) 4 4 = 0 ∧ qf (val .C) 0 8 = 0) ∧
    |qf (val .O) 4 4| + |qf (val .C) 0 8| + |qf (val .O) 4 4| < |qf (val .O) 2 6| + |qf (val .C) 0 8| + |qf (val .O) 6 2| := by
  norm_num [qf, val]

/-- Ogljik v O=C=O: E = 0 in dve domeni, čeprav je vsota redov vezi 4.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#p1-domeni
besedilo: »Ogljik ima 2 vezana atoma in nič neveznih parov: $N_\mathrm{d} = 2 + 0 = 2$, ker dvojna vez šteje kot ena domena.« -/
theorem p1_domeni : Enev (val .C) (2 * p .O) 0 = 0 ∧ (Sredina.mk [2, 2] 0).domene = 2 + 0 ∧ (Sredina.mk [2, 2] 0).domene = 2 := by
  refine ⟨by norm_num [Enev, val, p], rfl, rfl⟩

/-- Odgovor: naboji nič, dve domeni pod 180°, hibridizacija iz ene orbitale s in ene p.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#p1-odgovor
besedilo: »Odgovor: $\mathrm{O{=}C{=}O}$ z ničelnimi formalnimi naboji; molekula je linearna ($180°$), ogljik je hibridiziran $sp$.« -/
theorem p1_odgovor : qf (val .O) 4 4 = 0 ∧ qf (val .C) 0 8 = 0 ∧ kotSt (d2 0) (d2 1) = 180 ∧ hib (Sredina.mk [2, 2] 0).domene = (1, 1, 0) :=
  ⟨p1_prva.2.1, p1_prva.2.2.2, koti23.1, rfl⟩

/-! ## Primer 2 -/

/-- Osrednji atom z X halogeni (p = 1): domen je (V + X − q)/2.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#p2-obrazec
besedilo: »$E = \dfrac{V - \sum p - q}{2}$; $N_\mathrm{d} = X + E$« -/
theorem p2_obrazec (V q : ℚ) (X : ℕ) (E : ℕ) (hE : (E : ℚ) = Enev V (X * p .F) q) :
    (E : ℚ) = (V - X - q) / 2 ∧ ((X + E : ℕ) : ℚ) = (V + X - q) / 2 := by
  have e : p .F = 1 := by norm_num [p, val]
  rw [e, mul_one, Enev] at hE
  exact ⟨hE, by push_cast; rw [hE]; ring⟩

example := p2_obrazec 6 0 4 1 (by norm_num [Enev, p, val])

/-- SF₄ ima 34 valenčnih elektronov.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#p2-valencni
besedilo: »Vseh valenčnih elektronov je $6 + 4 \cdot 7 = 34$, kar bomo uporabili za kontrolo.« -/
theorem p2_valencni : val .S + 4 * val .F = 6 + 4 * 7 ∧ val .S + 4 * val .F = 34 := by norm_num [val]

/-- Žveplo v SF₄ ima en nevezni par.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#p2-nevezni
besedilo: »$E = \dfrac{6 - 4 - 0}{2} = 1$: žveplo ima en nevezni par.« -/
theorem p2_nevezni : Enev (val .S) (4 * p .F) 0 = (6 - 4 - 0) / 2 ∧ Enev (val .S) (4 * p .F) 0 = 1 := by norm_num [Enev, val, p]

/-- Pet domen; hibridi iz ene s, treh p in ene d.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#p2-domene
besedilo: »$N_\mathrm{d} = 4 + 1 = 5$: domene tvorijo trikotno bipiramido, hibridizacija je $sp^3d$.« -/
theorem p2_domene : (Sredina.mk [1, 1, 1, 1] 1).domene = 4 + 1 ∧ (Sredina.mk [1, 1, 1, 1] 1).domene = 5 ∧ hib 5 = (1, 3, 1) := ⟨rfl, rfl, rfl⟩

/-- Ekvatorialna lega ima pod 90° natanko dve sosedi, osna tri.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#p2-lega
besedilo: »Nevezni par gre v ekvatorialno lego, ker ima tam le dve sosednji domeni pod $90°$.« -/
theorem p2_lega : (∀ i : Fin 5, 2 ≤ i → (Finset.univ.filter fun j => skal (d5 i) (d5 j) = 0).card = 2) ∧
    ∀ i : Fin 5, i < 2 → 2 < (Finset.univ.filter fun j => skal (d5 i) (d5 j) = 0).card := by decide

example := p2_lega.1 4 (by decide)
example := p2_lega.2 0 (by decide)

/-- Kontrola: 4 vezi po 2 elektrona, 4 · 3 · 2 na fluorih, 2 na žveplu, skupaj toliko kot valenčnih elektronov.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#p2-kontrola
besedilo: »Kontrola: 4 vezi so 8 elektronov, vsak F ima 3 nevezne pare (24 elektronov), S ima 2: $8 + 24 + 2 = 34$.« -/
theorem p2_kontrola : 4 * 2 = 8 ∧ 4 * (3 * 2) = 24 ∧ 8 + 24 + 2 = 34 ∧ (34 : ℚ) = val .S + 4 * val .F := by norm_num [val]

/-- Dipoli vezi v gugalnici se ne odštejejo, tudi če se osni in ekvatorialni razlikujejo.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#p2-dipoli
besedilo: »Gugalnica ni simetrična, dipoli vezi $\mathrm{S{-}F}$ se ne odštejejo.« -/
theorem p2_dipoli (a e : ℝ) (he : e ≠ 0) : ¬ Nepolarna [(a, d5 0), (a, d5 1), (e, d5 2), (e, d5 3)] := gugalnica_polarna a e he

example := p2_dipoli 1 1 (by norm_num)

/-- Odgovor za SF₄: en nevezni par, pet domen, sp³d, gugalnica je polarna.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#p2-odgovor
besedilo: »Odgovor: $\mathrm{SF_4}$ ima obliko gugalnice, žveplo je $sp^3d$, molekula je polarna.« -/
theorem p2_odgovor (a e : ℝ) (he : e ≠ 0) : Enev (val .S) (4 * p .F) 0 = 1 ∧ hib (Sredina.mk [1, 1, 1, 1] 1).domene = (1, 3, 1) ∧
    ¬ Nepolarna [(a, d5 0), (a, d5 1), (e, d5 2), (e, d5 3)] := ⟨p2_nevezni.2, rfl, gugalnica_polarna a e he⟩

example := p2_odgovor 1 1 (by norm_num)

/-! ## Primer 3 -/

/-- Velikost vsote dveh enakih dipolov pod kotom θ (v stopinjah, od 0 do 180).
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#p3-obrazec
besedilo: »$\mu = 2\,\mu_\mathrm{v}\cos\dfrac{\theta}{2}$« -/
theorem p3_obrazec (μ x : ℝ) (hμ : 0 ≤ μ) (h0 : 0 ≤ x) (h1 : x ≤ 180) : let d := dipola μ (st x)
    √((d.1.1 + d.2.1) ^ 2 + (d.1.2 + d.2.2) ^ 2) = 2 * μ * cos (st (x / 2)) := by
  have hp := pi_pos
  have := (dipol_kotna μ (st x) hμ (by rw [st]; positivity) (by rw [st, div_le_iff₀ (by norm_num)]; nlinarith)).2.2
  rw [show st (x / 2) = st x / 2 by rw [st, st]; ring]
  exact this

example := p3_obrazec 1.51 104.5 (by norm_num) (by norm_num) (by norm_num)

/-- Kisik v vodi: E = 2, štiri domene, dve vezi v različnih smereh tetraedra (kotna oblika, nista nasprotni).
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#p3-kisik
besedilo: »Kisik ima 2 vezi in $E = \frac{6 - 2}{2} = 2$, zato 4 domene in kotno obliko.« -/
theorem p3_kisik : Enev (val .O) (2 * p .H) 0 = (6 - 2) / 2 ∧ Enev (val .O) (2 * p .H) 0 = 2 ∧ (Sredina.mk [1, 1] 2).domene = 4 ∧
    ∀ i j, i ≠ j → kotSt (d4 i) (d4 j) < 180 := by
  refine ⟨by norm_num [Enev, val, p], by norm_num [Enev, val, p], rfl, fun i j h => ?_⟩
  have := (abs_le.1 (kot4 i j h)).2
  norm_num at this; linarith

example := p3_kisik.2.2.2 0 1 (by decide)

/-- Vodoravna komponenta vsote je 0, navpična 2 μ cos(θ/2).
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#p3-komponenti
besedilo: »Vodoravni komponenti se odštejeta, navpični se seštejeta.« -/
theorem p3_komponenti (μ θ : ℝ) : (dipola μ θ).1.1 + (dipola μ θ).2.1 = 0 ∧ (dipola μ θ).1.2 + (dipola μ θ).2.2 = 2 * (μ * cos (θ / 2)) := by
  simp only [dipola]; constructor <;> ring

/-- Polovica 104,5 je 52,25.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#p3-polovica
besedilo: »Polovični kot: $\frac{\theta}{2} = 52{,}25°$.« -/
theorem p3_polovica (θ : ℝ) (h : θ = 104.5) : θ / 2 = 52.25 := by rw [h]; norm_num

example := p3_polovica 104.5 rfl

/-- Linearna molekula: polovični kot 90°, kosinus 0, zato μ = 0 pri vsakem dipolu vezi.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#p3-linearna
besedilo: »Pri linearni molekuli bi bil $\frac{\theta}{2} = 90°$ in $\cos 90° = 0$, torej $\mu = 0$.« -/
theorem p3_linearna (μ θ : ℝ) (h : θ = 180) : θ / 2 = 90 ∧ cos (st 90) = 0 ∧ 2 * μ * cos (st (θ / 2)) = 0 := by
  have e : θ / 2 = 90 := by rw [h]; norm_num
  exact ⟨e, cosi.2.2, by rw [e, cosi.2.2, mul_zero]⟩

example := p3_linearna 1.51 180 rfl

/-- 2 · 1,51 · cos 52,25° je zaokroženo 1,85.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#p3-dipol
besedilo: »$\mu \approx 1{,}85\,\mathrm{D}$.« -/
theorem p3_dipol : Zao 2 (2 * 1.51 * cos (st 52.25)) 1.85 ∧ st 52.25 = st 104.5 / 2 := by
  have h := cos_52
  refine ⟨?_, by rw [st, st]; ring⟩
  rw [Zao, abs_le]
  constructor <;> norm_num <;> linarith [h.1, h.2]

/-! ## Pogoste napake in povzetek -/

/-- Kdor šteje rede vezi, dobi štiri domene in kot 109,5°; pravilno sta dve domeni (180°).
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#napaka-domeni
besedilo: »Kdor v $\mathrm{CO_2}$ šteje štiri domene, dobi kot $109{,}5°$. Večkratna vez je ena domena« -/
theorem napaka_domeni : [2, 2].sum = 4 ∧ (∀ i j, i ≠ j → Zao 1 (kotSt (d4 i) (d4 j)) 109.5) ∧ (Sredina.mk [2, 2] 0).domene = 2 ∧
    kotSt (d2 0) (d2 1) = 180 ∧ ∀ r : ℕ, (Sredina.mk [r] 0).domene = 1 := ⟨rfl, kot4, rfl, koti23.1, fun _ => rfl⟩

example := napaka_domeni.2.1 0 1 (by decide)

/-- CO₂ (linearna), BF₃ (trikotna ravninska), CCl₄ (tetraeder) in XeF₄ (kvadrat: E = 2, šest domen): vsota poljubnih enakih dipolov je 0.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#napaka-polarne
besedilo: »$\mathrm{CO_2}$, $\mathrm{BF_3}$, $\mathrm{CCl_4}$ in $\mathrm{XeF_4}$ imajo polarne vezi, molekule pa so nepolarne, ker se dipoli odštejejo.« -/
theorem napaka_polarne (m : ℝ) : Nepolarna [(m, d2 0), (m, d2 1)] ∧ Nepolarna [(m, d3 0), (m, d3 1), (m, d3 2)] ∧
    Nepolarna [(m, d4 0), (m, d4 1), (m, d4 2), (m, d4 3)] ∧ Nepolarna [(m, d6 0), (m, d6 1), (m, d6 2), (m, d6 3)] ∧
    Enev (val .Xe) (4 * p .F) 0 = 2 ∧ (Sredina.mk [1, 1, 1, 1] 2).domene = 6 :=
  ⟨(simetricne m 0 0).1, (simetricne m 0 0).2.1, (simetricne m 0 0).2.2.1, (simetricne m 0 0).2.2.2.1, by norm_num [Enev, val, p], rfl⟩

/-- Amonijak: štiri domene, a le trije atomi, ki z dušikom ne ležijo v ravnini (piramida).
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#napaka-razporeditev
besedilo: »Amonijak ima tetraedrsko razporeditev domen, oblika pa je trikotna piramida, ker nevezni par ni atom.« -/
theorem napaka_razporeditev : (Sredina.mk [1, 1, 1] 1).domene = 4 ∧ (Sredina.mk [1, 1, 1] 1).redi.length = 3 ∧
    det (d4 1) (d4 2) (d4 3) ≠ 0 := by decide

/-- ClF₃: E = 2, pet domen, vezi osna, osna in ena ekvatorialna oklepajo 90°, 90° in 180° (T); XeF₂: E = 3, osni vezi pod 180°.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#napaka-osna
besedilo: »$\mathrm{ClF_3}$ je zato T-oblika, ne trikotna ravninska, $\mathrm{XeF_2}$ pa linearen.« -/
theorem napaka_osna : Enev (val .Cl) (3 * p .F) 0 = 2 ∧ (Sredina.mk [1, 1, 1] 2).domene = 5 ∧ kotSt (d5 0) (d5 2) = 90 ∧ kotSt (d5 1) (d5 2) = 90 ∧
    kotSt (d5 0) (d5 1) = 180 ∧ Enev (val .Xe) (2 * p .F) 0 = 3 ∧ (Sredina.mk [1, 1] 3).domene = 5 :=
  ⟨by norm_num [Enev, val, p], rfl, koti5.1 0 2 (by decide) (by decide), koti5.1 1 2 (by decide) (by decide), koti5.2.2,
    by norm_num [Enev, val, p], rfl⟩

/-- V nevtralni molekuli je vsota formalnih nabojev 0, zato pozitivnega naboja nikoli ni brez negativnega.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#povzetek-naboj
besedilo: »formalnimi naboji $q_\mathrm{f} = V - N - \frac{B}{2}$.« -/
theorem povzetek_naboj {k : ℕ} (V N : Fin k → ℚ) (r : Fin k → Fin k → ℚ) (h : ∑ i, N i + ∑ i, ∑ j, r i j = ∑ i, V i) :
    ∑ i, qf (V i) (N i) (2 * ∑ j, r i j) = 0 ∧ ((∃ i, 0 < qf (V i) (N i) (2 * ∑ j, r i j)) → ∃ i, qf (V i) (N i) (2 * ∑ j, r i j) < 0) := by
  have e := (formalni_naboj V N r 0 (by rw [h, sub_zero])).2
  refine ⟨e, fun ⟨i, hi⟩ => ?_⟩
  by_contra c
  push Not at c
  have := Finset.sum_pos' (fun j _ => c j) ⟨i, Finset.mem_univ i, hi⟩
  linarith

example := (povzetek_naboj (k := 2) (fun _ => 1) (![0, 2]) (fun _ _ => 0) (by simp [Fin.sum_univ_succ])).2
  ⟨0, by simp [qf]⟩

/-- Domen je X + E in število ni odvisno od redov vezi; obrazec za E da 2 N_d = 2X + V − Σp − q.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#povzetek-vsepr
besedilo: »VSEPR: nevezni pari $E = \frac{V - \sum p - q}{2}$, domene $N_\mathrm{d} = X + E$; večkratna vez je ena domena.« -/
theorem povzetek_vsepr (V sp q : ℚ) (redi : List ℕ) (E : ℕ) (hE : (E : ℚ) = (V - sp - q) / 2) : (Sredina.mk redi E).domene = redi.length + E ∧
    2 * ((Sredina.mk redi E).domene : ℚ) = 2 * redi.length + V - sp - q ∧
    ∀ redi' : List ℕ, redi'.length = redi.length → (Sredina.mk redi' E).domene = (Sredina.mk redi E).domene := by
  refine ⟨rfl, ?_, fun r h => by simp only [Sredina.domene, h]⟩
  simp only [Sredina.domene]; push_cast; rw [hE]; ring

example := (povzetek_vsepr 6 2 0 [1, 1] 2 (by norm_num)).2.2 [2, 2] rfl

/-- Vse razporeditve s koti in vsemi hibridizacijami.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#povzetek-razporeditve
besedilo: »$N_\mathrm{d} = 2, 3, 4, 5, 6$ da razporeditev linearno, trikotno, tetraedrsko, bipiramido, oktaeder in hibridizacijo $sp$, $sp^2$, $sp^3$, $sp^3d$, $sp^3d^2$.« -/
theorem povzetek_razporeditve : kotSt (d2 0) (d2 1) = 180 ∧ (∀ i j, i ≠ j → kotSt (d3 i) (d3 j) = 120) ∧
    (∀ i j, i ≠ j → Zao 1 (kotSt (d4 i) (d4 j)) 109.5) ∧ (∀ i j : Fin 5, i < 2 → 2 ≤ j → kotSt (d5 i) (d5 j) = 90) ∧
    (∀ i j : Fin 6, i ≠ j → i.val / 2 ≠ j.val / 2 → kotSt (d6 i) (d6 j) = 90) ∧
    [2, 3, 4, 5, 6].map hib = [(1, 1, 0), (1, 2, 0), (1, 3, 0), (1, 3, 1), (1, 3, 2)] :=
  ⟨koti23.1, koti23.2, kot4, koti5.1, koti6.1, rfl⟩

example := povzetek_razporeditve.2.1 0 1 (by decide)
example := povzetek_razporeditve.2.2.1 0 1 (by decide)
example := povzetek_razporeditve.2.2.2.1 0 2 (by decide) (by decide)
example := povzetek_razporeditve.2.2.2.2.1 0 2 (by decide) (by decide)

/-- Če je vsota smeri vezi nič, je molekula z enakimi dipoli nepolarna, tudi ko dipoli vezi niso nič.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#povzetek-dipol
besedilo: »Dipolni moment molekule je vektorska vsota dipolov vezi; simetrične molekule so nepolarne kljub polarnim vezem.« -/
theorem povzetek_dipol (s : List Smer) (m : ℝ) (h : ∀ j, (s.map fun u => (u j : ℝ)).sum = 0) : Nepolarna (s.map fun u => (m, u)) := by
  intro j
  have e : ∀ s : List Smer, vsota (s.map fun u => (m, u)) j = m * (s.map fun u => (u j : ℝ)).sum := by
    intro s
    induction s with
    | nil => simp [vsota]
    | cons a t ih => simp only [vsota, List.map_cons, List.sum_cons] at *; rw [ih]; ring
  rw [e, h, mul_zero]

example := povzetek_dipol [d2 0, d2 1] 1 (by intro j; fin_cases j <;> simp [d2])

/-! ## Preveri se -/

/-- Dušik v amonijaku: štiri domene (ne 3), atomi niso v ravnini.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#k-dusik
besedilo: »Dušik ima 4 domene, ne 3, zato atomi ne ležijo v ravnini.« -/
theorem k_dusik : (Sredina.mk [1, 1, 1] 1).domene = 4 ∧ (Sredina.mk [1, 1, 1] 1).domene ≠ 3 ∧ det (d4 1) (d4 2) (d4 3) ≠ 0 := by decide

/-- NH₃: X = 3, E = 1, N_d = 4, tetraedrske domene, piramida.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#k-amonijak
besedilo: »$X = 3$, $E = \frac{5 - 3}{2} = 1$, $N_\mathrm{d} = 4$: domene so tetraedrske, atomi pa tvorijo trikotno piramido« -/
theorem k_amonijak : Enev (val .N) (3 * p .H) 0 = (5 - 3) / 2 ∧ Enev (val .N) (3 * p .H) 0 = 1 ∧ (Sredina.mk [1, 1, 1] 1).domene = 4 ∧
    (∀ i j, i ≠ j → Zao 1 (kotSt (d4 i) (d4 j)) 109.5) ∧ det (d4 1) (d4 2) (d4 3) ≠ 0 :=
  ⟨by norm_num [Enev, val, p], by norm_num [Enev, val, p], rfl, kot4, by decide⟩

example := k_amonijak.2.2.2.1 0 1 (by decide)

/-- Ozon: E = 1, tri domene; brez neveznega para bi bili dve (180°).
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#k-ozon-linearna
besedilo: »Molekula bi bila linearna le brez neveznega para. Osrednji kisik ima tri domene.« -/
theorem k_ozon_linearna : Enev (val .O) (2 * p .O) 0 = 1 ∧ (Sredina.mk [2, 1] 1).domene = 3 ∧ (Sredina.mk [2, 1] 0).domene = 2 ∧
    kotSt (d2 0) (d2 1) = 180 ∧ ∀ i j, i ≠ j → kotSt (d3 i) (d3 j) ≠ 180 := by
  refine ⟨by norm_num [Enev, val, p], rfl, rfl, koti23.1, fun i j h => ?_⟩
  rw [koti23.2 i j h]; norm_num

example := k_ozon_linearna.2.2.2.2 0 1 (by decide)

/-- 109,5° je kot pri štirih domenah; ozon jih ima tri v obeh resonančnih strukturah.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#k-ozon-tetra
besedilo: »To je kot pri štirih domenah. Vez z resonanco šteje kot ena domena, zato so domene tri.« -/
theorem k_ozon_tetra : (∀ i j, i ≠ j → Zao 1 (kotSt (d4 i) (d4 j)) 109.5) ∧ (Sredina.mk [2, 1] 1).domene = 3 ∧ (Sredina.mk [1, 2] 1).domene = 3 :=
  ⟨kot4, rfl, rfl⟩

example := k_ozon_tetra.1 0 1 (by decide)

/-- Voda ima na osrednjem atomu dva nevezna para, ozon enega.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#k-ozon-voda
besedilo: »ki ima dva nevezna para. Ozon ima na osrednjem atomu le enega.« -/
theorem k_ozon_voda : Enev (val .O) (2 * p .H) 0 = 2 ∧ Enev (val .O) (2 * p .O) 0 = 1 := by norm_num [Enev, val, p]

/-- Tri domene: 120°.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#k-ozon
besedilo: »Tri domene dajo $120°$« -/
theorem k_ozon : (Sredina.mk [2, 1] 1).domene = 3 ∧ ∀ i j, i ≠ j → kotSt (d3 i) (d3 j) = 120 := ⟨rfl, koti23.2⟩

example := k_ozon.2 0 1 (by decide)

/-- Razlika elektronegativnosti O in C.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#k-razlika
besedilo: »$\Delta\chi = 0{,}89$« -/
theorem k_razlika : (3.44 - 2.55 : ℝ) = 0.89 ∧ (0.89 : ℝ) ≠ 0 := by norm_num

/-- CHCl₃: E = 0, a z drugačnim dipolom vezi C–H je polaren.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#k-chcl3
besedilo: »Tudi $\mathrm{CHCl_3}$ nima neveznih parov na ogljiku, pa je polaren.« -/
theorem k_chcl3 (c h : ℝ) (k : h ≠ c) : Enev (val .C) (p .H + 3 * p .Cl) 0 = 0 ∧ ¬ Nepolarna [(h, d4 0), (c, d4 1), (c, d4 2), (c, d4 3)] :=
  ⟨by norm_num [Enev, val, p], tetra_polarna c h k⟩

example := k_chcl3 1 0 (by norm_num)

/-- 2 μ cos 90° = 0 in vsota nasprotnih enakih dipolov je 0.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#k-co2
besedilo: »$\mu = 2\,\mu_\mathrm{v}\cos 90° = 0$: linearna simetrična molekula je nepolarna.« -/
theorem k_co2 (μ : ℝ) : 2 * μ * cos (st 90) = 0 ∧ Nepolarna [(μ, d2 0), (μ, d2 1)] := ⟨by rw [cosi.2.2, mul_zero], (simetricne μ 0 0).1⟩

/-- AF₄ s V = 4: brez neveznega para, štiri domene, tetraeder.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#k-14
besedilo: »Element 14. skupine nima neveznega para, $\mathrm{AF_4}$ bi bil tetraeder.« -/
theorem k_14 : Enev 4 (4 * p .F) 0 = 0 ∧ (Sredina.mk [1, 1, 1, 1] 0).domene = 4 ∧ ∀ i j, i ≠ j → Zao 1 (kotSt (d4 i) (d4 j)) 109.5 :=
  ⟨by norm_num [Enev, val, p], rfl, kot4⟩

example := k_14.2.2 0 1 (by decide)

/-- AF₄ s V = 8: dva nevezna para na nasprotnih mestih oktaedra, štirje atomi v ravnini z = 0 pod 90° (kvadrat).
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#k-18
besedilo: »Element 18. skupine bi imel dva nevezna para in kvadratno ravninsko obliko, kot $\mathrm{XeF_4}$.« -/
theorem k_18 : Enev (val .Xe) (4 * p .F) 0 = 2 ∧ (∀ i : Fin 6, i < 4 → d6 i 2 = 0) ∧ kotSt (d6 0) (d6 2) = 90 ∧ kotSt (d6 2) (d6 1) = 90 ∧
    kotSt (d6 1) (d6 3) = 90 ∧ kotSt (d6 3) (d6 0) = 90 :=
  ⟨by norm_num [Enev, val, p], by decide, koti6.1 _ _ (by decide) (by decide), koti6.1 _ _ (by decide) (by decide),
    koti6.1 _ _ (by decide) (by decide), koti6.1 _ _ (by decide) (by decide)⟩

example := k_18.2.1 0 (by decide)

/-- Pri skupinah 13 do 18 je valenčnih elektronov 10 manj od številke skupine: V = 6 je 16. skupina, ne 6.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#k-6
besedilo: »Dobil si število valenčnih elektronov. V periodnem sistemu z 18 skupinami je to 16. skupina.« -/
theorem k_6 (g V : ℕ) (_ : 13 ≤ g) (h : V + 10 = g) : V = 6 ↔ g = 16 := by omega

example := k_6 16 6 (by norm_num) rfl

/-- Pet domen pri štirih vezeh pomeni E = 1; iz 1 = (V − 4)/2 sledi natanko V = 6, skupina 10 + 6 = 16.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#k-gugalnica
besedilo: »Gugalnica pomeni $N_\mathrm{d} = 5$ in $E = 1$. Iz $1 = \frac{V - 4}{2}$ sledi $V = 6$, to je 16. skupina, na primer $\mathrm{SF_4}$.« -/
theorem k_gugalnica (V : ℚ) : ((Sredina.mk [1, 1, 1, 1] 1).domene = 5 ∧ ∀ E, 4 + E = 5 → E = 1) ∧ (1 = Enev V (4 * p .F) 0 ↔ 1 = (V - 4) / 2) ∧
    (1 = (V - 4) / 2 ↔ V = 6) ∧ 10 + 6 = 16 ∧ val .S = 6 := by
  refine ⟨⟨rfl, fun E h => by omega⟩, ?_, ?_, rfl, rfl⟩
  · have e : p .F = 1 := by norm_num [p, val]
    rw [e, Enev, mul_one, sub_zero]
  · constructor <;> intro h <;> linarith

example := (k_gugalnica 6).1.2 1 rfl

/-- Ksenon v XeF₂: trije nevezni pari, pet domen (ne štiri), natanko tri ekvatorialne lege.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#k-xenon-pari
besedilo: »Ksenon ima tri nevezne pare in pet domen, ne štiri. Nevezni pari zasedejo vse tri ekvatorialne lege.« -/
theorem k_xenon_pari : Enev (val .Xe) (2 * p .F) 0 = 3 ∧ (Sredina.mk [1, 1] 3).domene = 5 ∧ (Sredina.mk [1, 1] 3).domene ≠ 4 ∧
    (Finset.univ.filter fun i : Fin 5 => 2 ≤ i).card = 3 := ⟨by norm_num [Enev, val, p], rfl, by decide, by decide⟩

/-- Osna dipola Xe–F sta enaka in nasprotna: vsota je 0.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#k-xenon-dipola
besedilo: »Oba dipola $\mathrm{Xe{-}F}$ sta enaka in kažeta v nasprotni smeri, zato se odštejeta.« -/
theorem k_xenon_dipola (a : ℝ) : (∀ j, d5 1 j = -d5 0 j) ∧ Nepolarna [(a, d5 0), (a, d5 1)] := by
  refine ⟨by decide, fun j => ?_⟩
  fin_cases j <;> simp [vsota, d5]

/-- XeF₂: E = 3, pet domen, sp³d, osna fluora pod 180°.
trditev: KEM-TEK-SS/kemijska-vez-in-geometrija-molekul#k-xenon
besedilo: »$E = \frac{8 - 2}{2} = 3$, $N_\mathrm{d} = 5$, hibridizacija $sp^3d$. Trije nevezni pari so ekvatorialno, fluora pa osno pod kotom $180°$.« -/
theorem k_xenon : Enev (val .Xe) (2 * p .F) 0 = (8 - 2) / 2 ∧ Enev (val .Xe) (2 * p .F) 0 = 3 ∧ (Sredina.mk [1, 1] 3).domene = 5 ∧
    hib 5 = (1, 3, 1) ∧ kotSt (d5 0) (d5 1) = 180 :=
  ⟨by norm_num [Enev, val, p], by norm_num [Enev, val, p], rfl, rfl, koti5.2.2⟩

end Evklid.Lekcije.KEM_TEK_SS.KemijskaVezInGeometrijaMolekul
