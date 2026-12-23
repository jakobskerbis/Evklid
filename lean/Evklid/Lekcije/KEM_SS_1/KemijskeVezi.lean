/-
vir: content/lessons/KEM-SS-1/kemijske-vezi.md
sha256: b2470bdd289ac4cf17c7172958a8ce381ce88411cdaff4c53c452139f104c260
Model: `EN` so elektronegativnosti iz lekcije, `dEN a b` = |a − b|, `vez k₁ k₂ d` je merilo lekcije (k = »atom je kovina«): dve kovini
kovinska vez, sicer ΔEN do 0,4 nepolarna, do 1,7 polarna, nad 1,7 ionska. Okteti: atom z v valenčnimi elektroni in k skupnimi pari ima
v zunanji lupini v + k elektronov. Naboji ionov so cela števila, enačba nabojev v formuli AₐB_b je a·q₊ + b·q₋ = 0. Polarnost
molekule: vsota dipolov vezi, ki so vektorji v smereh vezi z enako velikostjo d > 0 (enake vezi); nepolarna molekula ima vsoto 0,
zalomljena ima med smerema vezi kot φ < π.
Ni v Leanu: zakaj vezi nastanejo in lastnosti snovi (tališče, krhkost, kovnost, prevodnost): izkustvena dejstva in delčne razlage;
stabilnost okteta; oblike molekul so podatek (zalomljena voda, ravna molekula CO₂, tetraeder CCl₄); meji 0,4 in 1,7 sta dogovor, HF je
izjema od meje 1,7; simulaciji, zgodbe (popotniki, svetilka) in vrstice z vprašanji.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.KEM_SS_1.KemijskeVezi

open InnerProductGeometry RealInnerProductSpace

/-- Elementi iz lekcije. -/
inductive El | H | C | N | O | Na | Mg | Cl | K | Ca | Br

/-- Elektronegativnosti iz lekcije. -/
noncomputable def EN : El → ℝ
  | .H => 2.2 | .C => 2.6 | .N => 3.0 | .O => 3.4 | .Na => 0.9 | .Mg => 1.3 | .Cl => 3.2 | .K => 0.8 | .Ca => 1.0 | .Br => 3.0

/-- Kovine med elementi lekcije. -/
def kovina : El → Prop
  | .Na | .Mg | .K | .Ca => True
  | _ => False

/-- Razlika elektronegativnosti. -/
noncomputable def dEN (a b : ℝ) : ℝ := |a - b|

/-- Vrste vezi. -/
inductive Vez | kovinska | ionska | polarna | nepolarna

open Classical in
/-- Merilo lekcije za vrsto vezi med atomoma, ki sta (ali nista) kovini, pri razliki d. -/
noncomputable def vez (k₁ k₂ : Prop) (d : ℝ) : Vez :=
  if k₁ ∧ k₂ then .kovinska else if 1.7 < d then .ionska else if 0.4 < d then .polarna else .nepolarna

/-- Vrsta vezi med elementoma. -/
noncomputable def vezEl (a b : El) : Vez := vez (kovina a) (kovina b) (dEN (EN a) (EN b))

/-- Merilo, zapisano s pogoji.
pomozno -/
theorem vez_merilo (k₁ k₂ : Prop) (d : ℝ) (hk : ¬(k₁ ∧ k₂)) : (1.7 < d → vez k₁ k₂ d = .ionska) ∧
    (0.4 < d → d ≤ 1.7 → vez k₁ k₂ d = .polarna) ∧ (d ≤ 0.4 → vez k₁ k₂ d = .nepolarna) := by
  refine ⟨fun h => ?_, fun h h' => ?_, fun h => ?_⟩
  · rw [vez, ite_eq_right hk, ite_eq_left h]
  · rw [vez, ite_eq_right hk, ite_eq_right (not_lt.mpr h'), ite_eq_left h]
  · rw [vez, ite_eq_right hk, ite_eq_right (not_lt.mpr (h.trans (by norm_num))), ite_eq_right (not_lt.mpr h)]

/-! ## Razlaga: okteti in skupni pari -/

/-- Razlaga 3: atom z v ≤ 8 valenčnimi elektroni ima s k skupnimi pari oktet natanko tedaj, ko je k = 8 − v (O 2, N 3, C 4); vodik
ima dva elektrona pri k = 2 − 1 = 1.
trditev: KEM-SS-1/kemijske-vezi#stevilo-vezi
besedilo: »Atom tvori toliko vezi, kolikor elektronov mu manjka do okteta (vodiku do dveh):« -/
theorem stevilo_vezi : (∀ v k : ℕ, v ≤ 8 → (v + k = 8 ↔ k = 8 - v)) ∧ (∀ k : ℕ, 1 + k = 2 ↔ k = 1) ∧
    8 - 6 = 2 ∧ 8 - 5 = 3 ∧ 8 - 4 = 4 := by
  refine ⟨fun v k h => ?_, fun k => ?_, rfl, rfl, rfl⟩ <;> omega

example := stevilo_vezi.1 6 2 (by norm_num)

/-- Razlaga 3: kisik (6 valenčnih) v vodi potrebuje dva para (dve enojni vezi); dva atoma kisika imata oktet natanko pri k = 2 skupnih
parih, dva atoma dušika (5 valenčnih) pri k = 3.
trditev: KEM-SS-1/kemijske-vezi#dvojna-trojna
besedilo: »Kisik v vodi tvori dve enojni vezi: $\mathrm{H{-}O{-}H}$. Dva atoma kisika si delita dva para, to je **dvojna vez** $\mathrm{O{=}O}$. Dušik v $\mathrm{N_2}$ tvori **trojno vez**« -/
theorem dvojna_trojna (b k : ℕ) : (6 + b * 1 = 8 ↔ b = 2) ∧ (6 + k = 8 ↔ k = 2) ∧ (5 + k = 8 ↔ k = 3) := by
  omega

/-! ## Razlaga: polarnost molekule -/

/-- Razlaga 6: smeri vezi u, v sta enotska vektorja od vodikov h kisiku, kot med njima je φ. Vsota dipolov ima kvadrat dolžine
2d²(1 + cos φ); pri zalomljeni molekuli (φ < π) je to več kot 0 in oba dipola kažeta na isto stran, v smer vsote; pri φ = π je vsota 0.
trditev: KEM-SS-1/kemijske-vezi#voda-polarna
besedilo: »Molekula je zalomljena, oba vodika sta na isti strani. Zato je ena stran molekule negativna, druga pozitivna in voda je polarna.« -/
theorem voda_polarna (u v : EuclideanSpace ℝ (Fin 3)) (d : ℝ) (hd : 0 < d) (hu : ‖u‖ = 1) (hv : ‖v‖ = 1) :
    ‖d • u + d • v‖ ^ 2 = 2 * d ^ 2 * (1 + Real.cos (angle u v)) ∧
    (angle u v < Real.pi → d • u + d • v ≠ 0 ∧ 0 < ⟪d • u, d • u + d • v⟫ ∧ 0 < ⟪d • v, d • u + d • v⟫) ∧
    (angle u v = Real.pi → d • u + d • v = 0) := by
  have c : ⟪u, v⟫ = Real.cos (angle u v) := by rw [cos_angle, hu, hv]; norm_num
  have n : ‖d • u + d • v‖ ^ 2 = 2 * d ^ 2 * (1 + Real.cos (angle u v)) := by
    rw [norm_add_sq_real, norm_smul, norm_smul, hu, hv, real_inner_smul_left, real_inner_smul_right, c, mul_one, Real.norm_eq_abs, sq_abs]
    ring
  refine ⟨n, fun h => ?_, fun h => ?_⟩
  · have k : -1 < Real.cos (angle u v) := by
      rw [← Real.cos_pi]
      exact Real.strictAntiOn_cos ⟨angle_nonneg u v, angle_le_pi u v⟩ ⟨Real.pi_pos.le, le_rfl⟩ h
    have p : 0 < d ^ 2 * (1 + Real.cos (angle u v)) := mul_pos (pow_pos hd 2) (by linarith)
    refine ⟨fun e => ?_, ?_, ?_⟩
    · rw [e, norm_zero] at n; nlinarith
    · rw [inner_add_right, real_inner_smul_left, real_inner_smul_right, real_inner_smul_left, real_inner_smul_right,
        real_inner_self_eq_norm_sq, hu, c]
      linarith
    · rw [inner_add_right, real_inner_smul_left, real_inner_smul_right, real_inner_smul_left, real_inner_smul_right,
        real_inner_self_eq_norm_sq, hv, real_inner_comm, c]
      linarith
  · rw [h, Real.cos_pi] at n
    exact norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 (by rw [n]; ring))

example := (voda_polarna (EuclideanSpace.single 0 1) (EuclideanSpace.single 1 1) 1 (by norm_num) (by simp) (by simp)).2.1 (by
  rw [inner_eq_zero_iff_angle_eq_pi_div_two _ _ |>.1 (by simp [EuclideanSpace.inner_single_left])]
  exact half_lt_self Real.pi_pos)

/-- Razlaga 6: v ravni molekuli O=C=O sta dipola enako velika in nasprotna, vsota je 0 (v poljubni smeri u); polarni vezi z d ≠ 0 torej
ne zadoščata za polarno molekulo.
trditev: KEM-SS-1/kemijske-vezi#co2-izniceno
besedilo: »Oba kisika vlečeta elektrone enako močno, a v nasprotnih smereh, kot dva enako močna človeka, ki vlečeta vrv. Učinka se izničita.« -/
theorem co2_izniceno (u : ℝ × ℝ × ℝ) (d : ℝ) : d • u + d • (-u) = 0 ∧ (d ≠ 0 → u ≠ 0 → d • u ≠ 0) :=
  ⟨by rw [smul_neg, add_neg_cancel], smul_ne_zero⟩

example := (co2_izniceno (1, 0, 0) 0.8).2 (by norm_num) (by simp)

/-! ## Primer 1: kalcijev klorid -/

/-- Formula primerov: ΔEN je nenegativna, neodvisna od vrstnega reda in enaka večji vrednosti minus manjši.
trditev: KEM-SS-1/kemijske-vezi#razlika
besedilo: »$\Delta\mathrm{EN} = |\mathrm{EN}_1 - \mathrm{EN}_2|$« -/
theorem razlika (a b : ℝ) : dEN a b = max a b - min a b ∧ dEN a b = dEN b a ∧ 0 ≤ dEN a b :=
  ⟨(max_sub_min_eq_abs' a b).symm, abs_sub_comm a b, abs_nonneg _⟩

/-- Primer 1, 1. korak: ΔEN = |1,0 − 3,2| = 2,2 > 1,7, kovina z nekovino, ionska vez.
trditev: KEM-SS-1/kemijske-vezi#kalcijev-klorid-vez
besedilo: »$\Delta\mathrm{EN} = |1{,}0 - 3{,}2| = 2{,}2$. To je nad $1{,}7$, kalcij je kovina, klor nekovina, zato je vez ionska.« -/
theorem kalcijev_klorid_vez : dEN (EN .Ca) (EN .Cl) = 2.2 ∧ (1.7 : ℝ) < 2.2 ∧ kovina .Ca ∧ ¬kovina .Cl ∧
    vezEl .Ca .Cl = .ionska := by
  have e : dEN (EN .Ca) (EN .Cl) = 2.2 := by norm_num [dEN, EN, abs_of_pos]
  refine ⟨e, by norm_num, trivial, id, ?_⟩
  rw [vezEl, e]
  exact (vez_merilo _ _ _ fun h => h.2).1 (by norm_num)

/-- Primer 1, 4. korak: a ionov Ca²⁺ in b ionov Cl⁻ je nenabitih natanko tedaj, ko je b = 2a; za en Ca²⁺ sta potrebna dva Cl⁻.
trditev: KEM-SS-1/kemijske-vezi#kalcijev-klorid-formula
besedilo: »Spojina je nenabita. En $\mathrm{Ca^{2+}}$ potrebuje dva $\mathrm{Cl^-}$: $2 + 2 \cdot (-1) = 0$.« -/
theorem kalcijev_klorid_formula : (∀ a b : ℕ, (a : ℤ) * 2 + b * (-1) = 0 ↔ b = 2 * a) ∧ (2 : ℤ) + 2 * (-1) = 0 ∧
    ∀ b : ℕ, (2 : ℤ) + b * (-1) = 0 ↔ b = 2 := by
  refine ⟨fun a b => ?_, by norm_num, fun b => ?_⟩ <;> omega

/-! ## Primer 2: dušik in amoniak -/

/-- Primer 2, 1. korak: dušik s 5 valenčnimi elektroni ima oktet natanko pri 8 − 5 = 3 vezeh.
trditev: KEM-SS-1/kemijske-vezi#dusik-tri
besedilo: »Dušiku do okteta manjkajo $8 - 5 = 3$ elektroni, zato tvori tri vezi.« -/
theorem dusik_tri (k : ℕ) : 5 + k = 8 ↔ k = 8 - 5 ∧ k = 3 := by omega

/-- Primer 2, 2. korak: atom dušika v N₂ da od 5 valenčnih elektronov k v skupne pare in obdrži s (s + k = 5), v lupini jih ima s + 2k = 8;
edina rešitev je k = 3 (trojna vez) in s = 2.
trditev: KEM-SS-1/kemijske-vezi#dusik-trojna
besedilo: »V $\mathrm{N_2}$ si atoma delita tri pare: trojna vez $\mathrm{N{\equiv}N}$.« -/
theorem dusik_trojna (k s : ℕ) : (s + k = 5 ∧ s + 2 * k = 8) ↔ k = 3 ∧ s = 2 := by omega

/-- Primer 2, 3. korak: dušik (5 + b elektronov) in b vodikov (vsak 1 + 1) so nasičeni natanko pri b = 3 enojnih vezeh.
trditev: KEM-SS-1/kemijske-vezi#amoniak-vezi
besedilo: »tvori dušik po eno vez s tremi vodiki« -/
theorem amoniak_vezi (b k : ℕ) : (5 + b * k = 8 ∧ 1 + k = 2) ↔ b = 3 ∧ k = 1 := by
  constructor
  · rintro ⟨h1, h2⟩
    obtain rfl : k = 1 := by omega
    omega
  · rintro ⟨rfl, rfl⟩
    norm_num

/-- Primer 2, 4. korak: ΔEN = 3,0 − 2,2 = 0,8 je med 0,4 in 1,7, vez N–H je polarna.
trditev: KEM-SS-1/kemijske-vezi#amoniak-polarna
besedilo: »$\Delta\mathrm{EN} = 3{,}0 - 2{,}2 = 0{,}8$. To je med $0{,}4$ in $1{,}7$, zato so vezi polarne kovalentne.« -/
theorem amoniak_polarna : dEN (EN .N) (EN .H) = 0.8 ∧ (0.4 : ℝ) < 0.8 ∧ (0.8 : ℝ) < 1.7 ∧ vezEl .N .H = .polarna := by
  have e : dEN (EN .N) (EN .H) = 0.8 := by norm_num [dEN, EN, abs_of_pos]
  refine ⟨e, by norm_num, by norm_num, ?_⟩
  rw [vezEl, e]
  exact (vez_merilo _ _ _ fun h => h.1).2.1 (by norm_num) (by norm_num)

/-- Primer 2, 5. korak: dušik ima večjo elektronegativnost od vodika.
trditev: KEM-SS-1/kemijske-vezi#dusik-en
besedilo: »Dušik je bolj elektronegativen« -/
theorem dusik_en : EN .H < EN .N := by norm_num [EN]

/-! ## Primera 3 in 4 -/

/-- Primer 3, 2. korak: NaCl, ΔEN = 3,2 − 0,9 = 2,3, ionska vez.
trditev: KEM-SS-1/kemijske-vezi#sol
besedilo: »Sol: $\Delta\mathrm{EN} = 3{,}2 - 0{,}9 = 2{,}3$, ionska vez« -/
theorem sol : dEN (EN .Cl) (EN .Na) = 2.3 ∧ (3.2 : ℝ) - 0.9 = 2.3 ∧ vezEl .Cl .Na = .ionska := by
  have e : dEN (EN .Cl) (EN .Na) = 2.3 := by norm_num [dEN, EN, abs_of_pos]
  refine ⟨e, by norm_num, ?_⟩
  rw [vezEl, e]
  exact (vez_merilo _ _ _ fun h => h.1).1 (by norm_num)

/-- Primer 3, 3. korak: C–O ima ΔEN = 0,8, O–H 1,2; obe vezi sta (polarni) kovalentni, ker nista nad 1,7.
trditev: KEM-SS-1/kemijske-vezi#sladkor
besedilo: »Sladkor: same nekovine. Za vez $\mathrm{C{-}O}$ je $\Delta\mathrm{EN} = 3{,}4 - 2{,}6 = 0{,}8$, za $\mathrm{O{-}H}$ je $3{,}4 - 2{,}2 = 1{,}2$. Vezi so kovalentne« -/
theorem sladkor : dEN (EN .O) (EN .C) = 0.8 ∧ dEN (EN .O) (EN .H) = 1.2 ∧ (¬kovina .C ∧ ¬kovina .H ∧ ¬kovina .O) ∧
    vezEl .O .C = .polarna ∧ vezEl .O .H = .polarna := by
  have e : dEN (EN .O) (EN .C) = 0.8 := by norm_num [dEN, EN, abs_of_pos]
  have e' : dEN (EN .O) (EN .H) = 1.2 := by norm_num [dEN, EN, abs_of_pos]
  refine ⟨e, e', ⟨id, id, id⟩, ?_, ?_⟩
  · rw [vezEl, e]
    exact (vez_merilo _ _ _ fun h => h.1).2.1 (by norm_num) (by norm_num)
  · rw [vezEl, e']
    exact (vez_merilo _ _ _ fun h => h.1).2.1 (by norm_num) (by norm_num)

/-- Primer 4, 1. korak: ΔEN = 3,2 − 2,6 = 0,6, vez C–Cl je polarna, klor je bolj elektronegativen.
trditev: KEM-SS-1/kemijske-vezi#ccl4-vez
besedilo: »$\Delta\mathrm{EN} = 3{,}2 - 2{,}6 = 0{,}6$, zato so vezi $\mathrm{C{-}Cl}$ polarne; klor ima $\delta^-$.« -/
theorem ccl4_vez : dEN (EN .Cl) (EN .C) = 0.6 ∧ vezEl .Cl .C = .polarna ∧ EN .C < EN .Cl := by
  have e : dEN (EN .Cl) (EN .C) = 0.6 := by norm_num [dEN, EN, abs_of_pos]
  refine ⟨e, ?_, by norm_num [EN]⟩
  rw [vezEl, e]
  exact (vez_merilo _ _ _ fun h => h.1).2.1 (by norm_num) (by norm_num)

/-- Primer 4: smeri iz središča pravilnega tetraedra v oglišča so (1,1,1), (1,−1,−1), (−1,1,−1), (−1,−1,1): vse so enako dolge in vsak par
oklepa isti kot (enak skalarni produkt), vsota štirih enakih dipolov v teh smereh pa je 0.
trditev: KEM-SS-1/kemijske-vezi#ccl4-izniceno
besedilo: »Štirje atomi klora vlečejo enako močno v štiri simetrične smeri, zato se učinki izničijo.« -/
theorem ccl4_izniceno (d : ℝ) :
    let t : Fin 4 → Fin 3 → ℝ := ![![1, 1, 1], ![1, -1, -1], ![-1, 1, -1], ![-1, -1, 1]]
    (∀ i, ∑ j, t i j * t i j = 3) ∧ (∀ i k, i ≠ k → ∑ j, t i j * t k j = -1) ∧ ∀ j, ∑ i, d * t i j = 0 := by
  intro t
  refine ⟨?_, ?_, ?_⟩
  · intro i
    fin_cases i <;> norm_num [t, Fin.sum_univ_succ]
  · intro i k h
    fin_cases i <;> fin_cases k <;> first | exact absurd rfl h | norm_num [t, Fin.sum_univ_succ]
  · intro j
    fin_cases j <;> simp [t, Fin.sum_univ_succ]

example := (ccl4_izniceno 0.6).2.1 0 1 (by decide)

/-! ## Pogoste napake in povzetek -/

/-- Pogosta napaka: pri NaCl da seštevanje 0,9 + 3,2 = 4,1, prava razlika je 2,3.
trditev: KEM-SS-1/kemijske-vezi#sestevanje
besedilo: »Pri $\mathrm{NaCl}$ ($0{,}9$ in $3{,}2$) dobiš $4{,}1$ namesto $2{,}3$« -/
theorem sestevanje : EN .Na + EN .Cl = 4.1 ∧ dEN (EN .Na) (EN .Cl) = 2.3 ∧ (4.1 : ℝ) ≠ 2.3 := by
  refine ⟨by norm_num [EN], ?_, by norm_num⟩
  rw [(razlika _ _).2.1, sol.1]

/-- Pogosta napaka: pri enakih atomih je ΔEN = 0 tudi pri kovini (natrij), vez pa je po merilu kovinska; pri nekovini (klor) je nepolarna.
trditev: KEM-SS-1/kemijske-vezi#natrij-kovinska
besedilo: »Pri kovini, na primer natriju, je tudi $\Delta\mathrm{EN} = 0$, vez pa je kovinska« -/
theorem natrij_kovinska : dEN (EN .Na) (EN .Na) = 0 ∧ vezEl .Na .Na = .kovinska ∧ dEN (EN .Cl) (EN .Cl) = 0 ∧
    vezEl .Cl .Cl = .nepolarna := by
  have e : ∀ a : ℝ, dEN a a = 0 := fun a => by rw [dEN, sub_self, abs_zero]
  refine ⟨e _, ?_, e _, ?_⟩
  · rw [vezEl, vez, ite_eq_left ⟨trivial, trivial⟩]
  · rw [vezEl, e]
    exact (vez_merilo _ _ _ fun h => h.1).2.2 (by norm_num)

/-- Povzetek: merilo za vez, v kateri atoma nista obe kovini: do 0,4 nepolarna, do 1,7 polarna, nad tem ionska; vsaka razlika d ≥ 0
spada v natanko en razred.
trditev: KEM-SS-1/kemijske-vezi#meje
besedilo: »do približno $0{,}4$ nepolarna, do $1{,}7$ polarna kovalentna, nad tem ionska« -/
theorem meje (d : ℝ) : (vez False False d = .nepolarna ↔ d ≤ 0.4) ∧ (vez False False d = .polarna ↔ 0.4 < d ∧ d ≤ 1.7) ∧
    (vez False False d = .ionska ↔ 1.7 < d) := by
  obtain ⟨h1, h2, h3⟩ := vez_merilo False False d fun h => h.1
  rcases lt_or_ge 1.7 d with h | h
  · rw [h1 h]
    refine ⟨⟨fun q => (by cases q), fun q => by linarith⟩, ⟨fun q => (by cases q), fun q => by linarith [q.2]⟩, ?_⟩
    exact ⟨fun _ => h, fun _ => rfl⟩
  · rcases lt_or_ge 0.4 d with g | g
    · rw [h2 g h]
      refine ⟨⟨fun q => (by cases q), fun q => by linarith⟩, ⟨fun _ => ⟨g, h⟩, fun _ => rfl⟩, ?_⟩
      exact ⟨fun q => (by cases q), fun q => by linarith⟩
    · rw [h3 g]
      refine ⟨⟨fun _ => g, fun _ => rfl⟩, ⟨fun q => (by cases q), fun q => by linarith [q.1]⟩, ?_⟩
      exact ⟨fun q => (by cases q), fun q => by linarith⟩

/-! ## Korak za korakom s številkami -/

/-- 3. korak: KBr, ΔEN = 3,0 − 0,8 = 2,2 > 1,7, kovina z nekovino, ionska vez.
trditev: KEM-SS-1/kemijske-vezi#kbr
besedilo: »**Kovina in nekovina** ($\mathrm{KBr}$): $\Delta\mathrm{EN} = 3{,}0 - 0{,}8 = 2{,}2$, nad $1{,}7$, ionska vez.« -/
theorem kbr : kovina .K ∧ ¬kovina .Br ∧ dEN (EN .Br) (EN .K) = 2.2 ∧ (1.7 : ℝ) < 2.2 ∧ vezEl .Br .K = .ionska := by
  have e : dEN (EN .Br) (EN .K) = 2.2 := by norm_num [dEN, EN, abs_of_pos]
  refine ⟨trivial, id, e, by norm_num, ?_⟩
  rw [vezEl, e]
  exact (vez_merilo _ _ _ fun h => h.1).1 (by norm_num)

/-- 4. korak: HBr, ΔEN = 3,0 − 2,2 = 0,8, polarna kovalentna; brom je bolj elektronegativen.
trditev: KEM-SS-1/kemijske-vezi#hbr
besedilo: »**Nekovini** ($\mathrm{HBr}$): $\Delta\mathrm{EN} = 3{,}0 - 2{,}2 = 0{,}8$, polarna kovalentna; $\delta^-$ ima brom.« -/
theorem hbr : ¬kovina .H ∧ ¬kovina .Br ∧ dEN (EN .Br) (EN .H) = 0.8 ∧ vezEl .Br .H = .polarna ∧ EN .H < EN .Br := by
  have e : dEN (EN .Br) (EN .H) = 0.8 := by norm_num [dEN, EN, abs_of_pos]
  refine ⟨id, id, e, ?_, by norm_num [EN]⟩
  rw [vezEl, e]
  exact (vez_merilo _ _ _ fun h => h.1).2.1 (by norm_num) (by norm_num)

/-- 5. korak: Br₂, ΔEN = 0, nepolarna kovalentna.
trditev: KEM-SS-1/kemijske-vezi#br2
besedilo: »**Enaki nekovini** ($\mathrm{Br_2}$): $\Delta\mathrm{EN} = 3{,}0 - 3{,}0 = 0$, nepolarna kovalentna.« -/
theorem br2 : ¬kovina .Br ∧ dEN (EN .Br) (EN .Br) = 0 ∧ vezEl .Br .Br = .nepolarna := by
  have e : dEN (EN .Br) (EN .Br) = 0 := by rw [dEN, sub_self, abs_zero]
  refine ⟨id, e, ?_⟩
  rw [vezEl, e]
  exact (vez_merilo _ _ _ fun h => h.1).2.2 (by norm_num)

/-! ## Preveri se -/

/-- MgO: razlika in vrsta vezi.
pomozno -/
theorem mgo : dEN (EN .Mg) (EN .O) = 2.1 ∧ vezEl .Mg .O = .ionska := by
  have e : dEN (EN .Mg) (EN .O) = 2.1 := by norm_num [dEN, EN, abs_of_pos]
  refine ⟨e, ?_⟩
  rw [vezEl, e]
  exact (vez_merilo _ _ _ fun h => h.2).1 (by norm_num)

/-- Kviz 2, napačen odgovor 4,7: to je vsota, razlika je 3,4 − 1,3 = 2,1.
trditev: KEM-SS-1/kemijske-vezi#kviz-vsota
besedilo: »Vrednosti si seštel. Razlika elektronegativnosti je razlika: $3{,}4 - 1{,}3$.« -/
theorem kviz_vsota : EN .Mg + EN .O = 4.7 ∧ (3.4 : ℝ) - 1.3 = 2.1 ∧ dEN (EN .Mg) (EN .O) = 3.4 - 1.3 := by
  refine ⟨by norm_num [EN], by norm_num, ?_⟩
  rw [mgo.1]
  norm_num

/-- Kviz 2: razlika 2,1 je nad mejo 1,7, zato vez ni polarna.
trditev: KEM-SS-1/kemijske-vezi#kviz-nad-mejo
besedilo: »Razlika je pravilna, a $2{,}1$ je nad mejo $1{,}7$« -/
theorem kviz_nad_mejo : dEN (EN .Mg) (EN .O) = 2.1 ∧ (1.7 : ℝ) < 2.1 ∧ vezEl .Mg .O ≠ .polarna := by
  refine ⟨mgo.1, by norm_num, ?_⟩
  rw [mgo.2]
  exact fun h => by cases h

/-- Kviz 2: MgO, |1,3 − 3,4| = 2,1 > 1,7, ionska vez; iona Mg²⁺ in O²⁻ se izničita v razmerju 1 : 1.
trditev: KEM-SS-1/kemijske-vezi#kviz-mgo
besedilo: »$\Delta\mathrm{EN} = |1{,}3 - 3{,}4| = 2{,}1 > 1{,}7$, zato je vez ionska: nastaneta $\mathrm{Mg^{2+}}$ in $\mathrm{O^{2-}}$.« -/
theorem kviz_mgo : dEN (EN .Mg) (EN .O) = |1.3 - 3.4| ∧ |(1.3 : ℝ) - 3.4| = 2.1 ∧ (2.1 : ℝ) > 1.7 ∧
    vezEl .Mg .O = .ionska ∧ ∀ a b : ℤ, a * 2 + b * (-2) = 0 ↔ a = b :=
  ⟨rfl, mgo.1, by norm_num, mgo.2, fun a b => by omega⟩

/-- Kviz 4, korak 1: 3,4 − 2,6 = 0,8.
trditev: KEM-SS-1/kemijske-vezi#kviz-co2-racun
besedilo: »Račun je pravilen: $3{,}4 - 2{,}6 = 0{,}8$.« -/
theorem kviz_co2_racun : (3.4 : ℝ) - 2.6 = 0.8 ∧ dEN (EN .O) (EN .C) = 0.8 := ⟨by norm_num, sladkor.1⟩

/-- Kviz 4, korak 2: 0,8 je med 0,4 in 1,7, vez C=O je polarna.
trditev: KEM-SS-1/kemijske-vezi#kviz-co2-polarni
besedilo: »$0{,}8$ je med $0{,}4$ in $1{,}7$, zato sta vezi res polarni.« -/
theorem kviz_co2_polarni : (0.4 : ℝ) < 0.8 ∧ (0.8 : ℝ) < 1.7 ∧ vezEl .O .C = .polarna :=
  ⟨by norm_num, by norm_num, sladkor.2.2.2.1⟩

/-- Kviz 4: dipola velikosti 0,8 v nasprotnih smereh ±u se izničita, čeprav je vsak zase različen od 0.
trditev: KEM-SS-1/kemijske-vezi#kviz-co2
besedilo: »Vezi vlečeta v nasprotnih smereh in se izničita, zato je molekula nepolarna.« -/
theorem kviz_co2 (u : ℝ × ℝ × ℝ) (hu : u ≠ 0) :
    (0.8 : ℝ) • u ≠ 0 ∧ (0.8 : ℝ) • (-u) ≠ 0 ∧ (0.8 : ℝ) • u + (0.8 : ℝ) • (-u) = 0 :=
  ⟨smul_ne_zero (by norm_num) hu, smul_ne_zero (by norm_num) (neg_ne_zero.mpr hu), (co2_izniceno u 0.8).1⟩

example := kviz_co2 (1, 0, 0) (by simp)

/-- Kviz 6, napačen odgovor 3: toliko odda en atom aluminija, v formulski enoti Al₂O₃ sta dva (skupaj 6).
trditev: KEM-SS-1/kemijske-vezi#kviz-al-tri
besedilo: »Toliko elektronov odda en atom aluminija. V formulski enoti sta dva.« -/
theorem kviz_al_tri : 2 * 3 = 6 ∧ 3 ≠ 6 ∧ 6 / 2 = 3 := by decide

/-- Kviz 6, napačen odgovor 2: toliko sprejme en atom kisika do okteta (6 + 2 = 8), atomi so trije (skupaj 6).
trditev: KEM-SS-1/kemijske-vezi#kviz-al-dva
besedilo: »Toliko elektronov sprejme en atom kisika. Atomi kisika so trije.« -/
theorem kviz_al_dva : 6 + 2 = 8 ∧ 3 * 2 = 6 ∧ 2 ≠ 6 := by decide

/-- Kviz 6: a atomov Al (vsak odda 3) in b atomov O (vsak sprejme 2) se uravnoteži natanko pri (a, b) = (2k, 3k); najmanjši tak par je
Al₂O₃, kjer preide 2·3 = 3·2 = 6 elektronov.
trditev: KEM-SS-1/kemijske-vezi#kviz-al
besedilo: »Vsak $\mathrm{Al}$ odda $3$ elektrone ($\mathrm{Al^{3+}}$), vsak $\mathrm{O}$ jih sprejme $2$ ($\mathrm{O^{2-}}$). V $\mathrm{Al_2O_3}$: $2 \cdot 3 = 3 \cdot 2 = 6$ elektronov.« -/
theorem kviz_al : (∀ a b : ℕ, a * 3 = b * 2 ↔ ∃ k, a = 2 * k ∧ b = 3 * k) ∧ 2 * 3 = 3 * 2 ∧ 3 * 2 = 6 ∧
    (2 : ℤ) * 3 + 3 * (-2) = 0 := by
  refine ⟨fun a b => ⟨fun h => ⟨a / 2, by omega, by omega⟩, ?_⟩, rfl, rfl, rfl⟩
  rintro ⟨k, rfl, rfl⟩
  ring

/-- Kviz 7, napačen odgovor 2: vezi sta dve, vsaka dvojna ima dva para, skupaj 2 · 2 = 4.
trditev: KEM-SS-1/kemijske-vezi#kviz-pari-vezi
besedilo: »Vezi sta dve, a vsaka je dvojna: vsako dvojno vez tvorita dva skupna para.« -/
theorem kviz_pari_vezi (k : ℕ) : ((6 + k = 8 ∧ 4 + 2 * k = 8) ↔ k = 2) ∧ 2 * 2 = 4 ∧ 2 ≠ 4 := by omega

/-- Kviz 7, napačen odgovor 8: 4 pari so 4 · 2 = 8 elektronov.
trditev: KEM-SS-1/kemijske-vezi#kviz-pari-elektroni
besedilo: »To je število veznih elektronov, ne parov. En par sta dva elektrona.« -/
theorem kviz_pari_elektroni (p : ℕ) : p * 2 = 8 ↔ p = 4 := by omega

/-- Kviz 7: ogljik (4 valenčni) ima oktet natanko pri 4 skupnih parih; s k pari do vsakega od dveh kisikov (6 valenčnih) je k = 2,
skupaj 4 pari oziroma 8 elektronov.
trditev: KEM-SS-1/kemijske-vezi#kviz-pari
besedilo: »Ogljik ima $4$ valenčne elektrone in mu do okteta manjkajo $4$, zato tvori $4$ vezi: dve dvojni vezi s kisikom, skupaj $4$ skupne pare ($8$ elektronov).« -/
theorem kviz_pari (n k : ℕ) : (4 + n = 8 ↔ n = 4) ∧ ((4 + 2 * k = 8 ∧ 6 + k = 8) ↔ k = 2) ∧ 2 * 2 = 4 ∧ 4 * 2 = 8 := by
  omega

end Evklid.Lekcije.KEM_SS_1.KemijskeVezi
