/-
vir: content/lessons/FIZ-OS-8/lom-svetlobe.md
sha256: 06f195a2674167dc563eb4e7eb0c3dc42b4b9af82ce6f660bd49115ba86c1f47
Model: koti so v radianih, stopinja je st = π/180. Optično gostoto meri število n > 0 (razlaga, simulacija); zakon loma je
privzet v obliki n₁ · sin α = n₂ · sin β za kota od vpadne pravokotnice med 0° in 90°, pravila lekcije (proti
pravokotnici, stran od nje, naravnost) so iz njega izpeljana. Vpadni kot α in kot γ med žarkom in mejo sestavljata pravi
kot. Tanka leča z goriščno razdaljo f > 0 je opisana z enačbo leče 1/a + 1/b = 1/f (zbiralna) oziroma 1/a + 1/b = −1/f
(razpršilna); a > 0 je razdalja predmeta, b ≠ 0 razdalja slike (b > 0 za lečo: realna slika, b < 0 pred lečo: navidezna),
povečava je −b/a (pozitivna: pokončna slika, negativna: obrnjena; absolutna vrednost: razmerje velikosti). Meritve so v cm.
Navidezna lega predmeta v globini h je privzeta na navpičnici nad njim, kjer jo seka podaljšek lomljenega žarka (globina h').
Ni v Leanu: zakon loma in enačba leče sama (naravna zakona), izmerjeni koti v tabeli in približki 38°, 29°, 32° (meritve),
katera snov je optično gostejša, odboj dela svetlobe, oblike leč in pot žarkov skozi njih, lom na robu in v sredini leče,
primeri uporabe (fotoaparat, očala, projektor), segrevanje v gorišču, simulacija, navodila, zgodba kot besedilo.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_OS_8.LomSvetlobe

open Real

/-- Stopinja v radianih. -/
noncomputable def st : ℝ := π / 180

/-- Žarek prehaja iz snovi z optično gostoto n₁ (kot α od pravokotnice) v snov z n₂ (kot β): zakon loma. -/
structure Lom (n₁ n₂ α β : ℝ) : Prop where
  n₁_poz : 0 < n₁
  n₂_poz : 0 < n₂
  α_nn : 0 ≤ α
  α_le : α ≤ π / 2
  β_nn : 0 ≤ β
  β_le : β ≤ π / 2
  zakon : n₁ * sin α = n₂ * sin β

/-- Lomljeni žarek pri prehodu v ne redkejšo snov vedno obstaja (za primere izpolnljivosti).
pomozno -/
theorem lom_obstaja {n₁ n₂ α : ℝ} (h₁ : 0 < n₁) (h : n₁ ≤ n₂) (h₀ : 0 ≤ α) (hα : α ≤ π / 2) :
    Lom n₁ n₂ α (arcsin (n₁ / n₂ * sin α)) := by
  have h₂ : 0 < n₂ := h₁.trans_le h
  have hs : 0 ≤ sin α := sin_nonneg_of_nonneg_of_le_pi h₀ (by linarith [pi_pos])
  have hq : n₁ / n₂ ≤ 1 := (div_le_one h₂).mpr h
  have hq' : 0 ≤ n₁ / n₂ := by positivity
  have hx : 0 ≤ n₁ / n₂ * sin α := by positivity
  have hx' : n₁ / n₂ * sin α ≤ 1 := by nlinarith [sin_le_one α]
  refine ⟨h₁, h₂, h₀, hα, arcsin_nonneg.mpr hx, arcsin_le_pi_div_two _, ?_⟩
  rw [sin_arcsin (by linarith) hx']
  field_simp

/-- Pot svetlobe je obrnljiva: zakon loma je simetričen.
pomozno -/
theorem Lom.obrni {n₁ n₂ α β : ℝ} (h : Lom n₁ n₂ α β) : Lom n₂ n₁ β α :=
  ⟨h.n₂_poz, h.n₁_poz, h.β_nn, h.β_le, h.α_nn, h.α_le, h.zakon.symm⟩

/-- Med 0 in π/2 je večji sinus večji kot.
pomozno -/
theorem kot_iz_sinusa {α β : ℝ} (h₀ : 0 ≤ α) (h₁ : α ≤ π / 2) (h₂ : 0 ≤ β) (h₃ : β ≤ π / 2) :
    sin α < sin β ↔ α < β :=
  strictMonoOn_sin.lt_iff_lt ⟨by linarith [pi_pos], h₁⟩ ⟨by linarith [pi_pos], h₃⟩

/-- pomozno -/
theorem sin_poz {n₁ n₂ α β : ℝ} (h : Lom n₁ n₂ α β) (hα : 0 < α) : 0 < sin α :=
  sin_pos_of_pos_of_lt_pi hα (by linarith [h.α_le, pi_pos])

/-- pomozno -/
theorem proti {n₁ n₂ α β : ℝ} (h : Lom n₁ n₂ α β) (hn : n₁ < n₂) (hα : 0 < α) : β < α := by
  rw [← kot_iz_sinusa h.β_nn h.β_le h.α_nn h.α_le]
  have := sin_poz h hα
  have h2 := h.n₂_poz
  have := h.zakon
  by_contra hc
  nlinarith

/-- pomozno -/
theorem stran {n₁ n₂ α β : ℝ} (h : Lom n₁ n₂ α β) (hn : n₂ < n₁) (hα : 0 < α) : α < β := by
  rw [← kot_iz_sinusa h.α_nn h.α_le h.β_nn h.β_le]
  have := sin_poz h hα
  have h2 := h.n₂_poz
  have := h.zakon
  by_contra hc
  nlinarith

/-- pomozno -/
theorem naravnost {n₁ n₂ α β : ℝ} (h : Lom n₁ n₂ α β) : α = 0 ↔ β = 0 := by
  have aux : ∀ {n₁ n₂ α β : ℝ}, Lom n₁ n₂ α β → α = 0 → β = 0 := by
    intro n₁ n₂ α β h h0
    by_contra hβ
    have := sin_poz h.obrni (lt_of_le_of_ne h.β_nn (Ne.symm hβ))
    have h3 := h.zakon
    rw [h0, sin_zero, mul_zero] at h3
    have := mul_pos h.n₂_poz this
    linarith
  exact ⟨aux h, aux h.obrni⟩

/-- Pri istem vpadnem kotu je v optično gostejši snovi lomni kot manjši.
pomozno -/
theorem gostejsa_bolj {n n₂ n₃ α β₂ β₃ : ℝ} (h₂ : Lom n n₂ α β₂) (h₃ : Lom n n₃ α β₃) (hn : n₂ < n₃) (hα : 0 < α) :
    β₃ < β₂ := by
  rw [← kot_iz_sinusa h₃.β_nn h₃.β_le h₂.β_nn h₂.β_le]
  have h1 := mul_pos h₂.n₁_poz (sin_poz h₂ hα)
  have h4 := h₂.zakon
  have h5 := h₃.zakon
  have h6 := h₂.n₂_poz
  have h7 : 0 < sin β₃ := by
    have : 0 < n₃ * sin β₃ := by rw [← h5]; exact h1
    exact (mul_pos_iff_of_pos_left h₃.n₂_poz).mp this
  by_contra hc
  nlinarith

/-- Zgled: iz zraka (1) pod 30° v snov z n = 2.
pomozno -/
theorem zgled (n : ℝ) (hn : 1 ≤ n) : Lom 1 n (π / 6) (arcsin (1 / n * sin (π / 6))) :=
  lom_obstaja one_pos hn (by positivity) (by linarith [pi_pos])

/-! ## Razlaga: kaj pokaže tabela in pravilo loma -/

/-- Pravilnost 1.
trditev: FIZ-OS-8/lom-svetlobe#tabela-1
besedilo: »Žarek, ki pade pravokotno na gladino ($\alpha = 0^\circ$), gre naravnost naprej.« -/
theorem tabela_1 (n₁ n₂ β : ℝ) (h : Lom n₁ n₂ 0 β) : β = 0 := (naravnost h).mp rfl

example := tabela_1 1 2 _ (lom_obstaja one_pos (by norm_num) le_rfl (by positivity))

/-- Pravilnost 2: pri α ≠ 0 je v optično gostejši snovi β < α, smer se torej spremeni.
trditev: FIZ-OS-8/lom-svetlobe#tabela-2
besedilo: »Pri vseh drugih kotih žarek na meji spremeni smer. V vodi in steklu je bliže pravokotnici kot v zraku: $\beta < \alpha$.« -/
theorem tabela_2 (n₁ n₂ α β : ℝ) (h : Lom n₁ n₂ α β) (hn : n₁ < n₂) (hα : α ≠ 0) : β ≠ α ∧ β < α :=
  have := proti h hn (lt_of_le_of_ne h.α_nn hα.symm)
  ⟨this.ne, this⟩

example := tabela_2 1 2 _ _ (zgled 2 (by norm_num)) (by norm_num) (by positivity)

/-- Pravilnost 3: steklo je optično gostejše od vode (n_v < n_s), zato je pri istem α > 0 lomni kot v steklu manjši.
trditev: FIZ-OS-8/lom-svetlobe#tabela-3
besedilo: »V steklu se žarek pravokotnici približa bolj kot v vodi.« -/
theorem tabela_3 (nz nv ns α βv βs : ℝ) (hv : Lom nz nv α βv) (hs : Lom nz ns α βs) (hn : nv < ns) (hα : 0 < α) :
    βs < βv := gostejsa_bolj hv hs hn hα

example := tabela_3 1 2 3 _ _ _ (zgled 2 (by norm_num)) (zgled 3 (by norm_num)) (by norm_num) (by positivity)

/-- Pravilo loma: v optično gostejšo snov, α > 0.
trditev: FIZ-OS-8/lom-svetlobe#pravilo-proti
besedilo: »Pri prehodu v optično gostejšo snov se žarek lomi **proti** vpadni pravokotnici ($\beta < \alpha$).« -/
theorem pravilo_proti (n₁ n₂ α β : ℝ) (h : Lom n₁ n₂ α β) (hn : n₁ < n₂) (hα : 0 < α) : β < α := proti h hn hα

example := pravilo_proti 1 2 _ _ (zgled 2 (by norm_num)) (by norm_num) (by positivity)

/-- Pravilo loma: v optično redkejšo snov, α > 0.
trditev: FIZ-OS-8/lom-svetlobe#pravilo-stran
besedilo: »Pri prehodu v optično redkejšo snov se lomi **stran od** vpadne pravokotnice ($\beta > \alpha$).« -/
theorem pravilo_stran (n₁ n₂ α β : ℝ) (h : Lom n₁ n₂ α β) (hn : n₂ < n₁) (hα : 0 < α) : α < β := stran h hn hα

example := pravilo_stran 2 1 (π / 6) (π / 2) ⟨by norm_num, one_pos, by positivity, by linarith [pi_pos],
  by positivity, le_rfl, by rw [sin_pi_div_six, sin_pi_div_two]; norm_num⟩ (by norm_num) (by positivity)

/-- Pravilo loma: pravokotni žarek; velja v obe smeri (brez loma v pravokotnici gre natanko pravokotni žarek).
trditev: FIZ-OS-8/lom-svetlobe#pravilo-pravokotno
besedilo: »Žarek, ki pade pravokotno na mejo, se ne lomi.« -/
theorem pravilo_pravokotno (n₁ n₂ α β : ℝ) (h : Lom n₁ n₂ α β) (hn : n₁ ≠ n₂) : (α = 0 → β = α) ∧ (β = α → α = 0) := by
  refine ⟨fun h0 => by rw [(naravnost h).mp h0, h0], fun he => ?_⟩
  by_contra h0
  have hp := lt_of_le_of_ne h.α_nn (Ne.symm h0)
  rcases lt_or_gt_of_ne hn with hl | hl
  · exact (proti h hl hp).ne he
  · exact (stran h hl hp).ne he.symm

example := (pravilo_pravokotno 1 2 0 _ (lom_obstaja one_pos (by norm_num) le_rfl (by positivity)) (by norm_num)).1 rfl

/-- Premisli: če gre žarek iz zraka (n = 1) pod 30° v vodo pod 22°, gre iz vode pod 22° v zrak natanko pod 30°, stran od
pravokotnice.
trditev: FIZ-OS-8/lom-svetlobe#obrnljiva
besedilo: »Pot svetlobe je obrnljiva: v tabeli gre žarek iz zraka pod $30^\circ$ v vodo pod $22^\circ$, torej gre iz vode pod $22^\circ$ v zrak pod $30^\circ$. Lomi se stran od pravokotnice, ker gre v optično redkejšo snov.« -/
theorem obrnljiva (nv γ : ℝ) (h : Lom 1 nv (30 * st) (22 * st)) (h' : Lom nv 1 (22 * st) γ) :
    Lom nv 1 (22 * st) (30 * st) ∧ γ = 30 * st ∧ 22 * st < γ := by
  have e : sin γ = sin (30 * st) := by have := h.zakon; have := h'.zakon; linarith
  have hγ : γ = 30 * st := injOn_sin ⟨by linarith [h'.β_nn, pi_pos], h'.β_le⟩
    ⟨by linarith [h.α_nn, pi_pos], h.α_le⟩ e
  refine ⟨h.obrni, hγ, ?_⟩
  rw [hγ]; unfold st; linarith [pi_pos]

/-- pomozno -/
theorem voda_22 : Lom 1 (sin (30 * st) / sin (22 * st)) (30 * st) (22 * st) := by
  have h1 : 0 < sin (30 * st) := sin_pos_of_pos_of_lt_pi (by unfold st; positivity) (by unfold st; linarith [pi_pos])
  have h2 : 0 < sin (22 * st) := sin_pos_of_pos_of_lt_pi (by unfold st; positivity) (by unfold st; linarith [pi_pos])
  refine ⟨one_pos, by positivity, by unfold st; positivity, by unfold st; linarith [pi_pos], by unfold st; positivity,
    by unfold st; linarith [pi_pos], by rw [one_mul, div_mul_cancel₀ _ h2.ne']⟩

example := obrnljiva _ _ voda_22 voda_22.obrni

/-- Simulacija: število n; čim večji je n druge snovi, tem manjši je lomni kot pri vpadnem kotu 40°.
trditev: FIZ-OS-8/lom-svetlobe#simulacija-n
besedilo: »čim večji je $n$, tem bolj se žarek nagne k pravokotnici.« -/
theorem simulacija_n (nz n n' β β' : ℝ) (h : Lom nz n (40 * st) β) (h' : Lom nz n' (40 * st) β') :
    n < n' → β' < β := fun hn => gostejsa_bolj h h' hn (by unfold st; positivity)

example := simulacija_n 1 2 3 _ _
  (lom_obstaja one_pos (by norm_num) (by unfold st; positivity) (by unfold st; linarith [pi_pos]))
  (lom_obstaja one_pos (by norm_num) (by unfold st; positivity) (by unfold st; linarith [pi_pos])) (by norm_num)

/-- Žarek iz globine h pride na gladino x = h·tan α od navpičnice in gre v zrak pod kotom β; oko ga podaljša naravnost
do navidezne globine h' (h'·tan β = x). Ker je β > α, je h' < h.
pomozno -/
theorem navidezna_globina {n₁ n₂ α β h h' : ℝ} (hl : Lom n₁ n₂ α β) (hn : n₂ < n₁) (hα : 0 < α) (hβ : β < π / 2)
    (hh : 0 < h) (he : h * tan α = h' * tan β) : 0 < h' ∧ h' < h := by
  have hab := stran hl hn hα
  have h1 : 0 < tan α := tan_pos_of_pos_of_lt_pi_div_two hα (hab.trans hβ)
  have h2 : tan α < tan β := tan_lt_tan_of_nonneg_of_lt_pi_div_two hα.le hβ hab
  have h3 : 0 < h' := by
    have : 0 < h' * tan β := by rw [← he]; positivity
    exact (pos_iff_pos_of_mul_pos this).mpr (h1.trans h2)
  refine ⟨h3, ?_⟩
  by_contra hc
  nlinarith

/-- Rešitev uganke: kovanec v globini h oko vidi v manjši globini h' (višje).
trditev: FIZ-OS-8/lom-svetlobe#kovanec
besedilo: »Oko pa žarek podaljša naravnost nazaj, kot da ni nikjer zavil. Kovanec vidiš višje, kot v resnici leži.« -/
theorem kovanec (nv nz α β h h' : ℝ) (hl : Lom nv nz α β) (hn : nz < nv) (hα : 0 < α) (hβ : β < π / 2)
    (hh : 0 < h) (he : h * tan α = h' * tan β) : h' < h := (navidezna_globina hl hn hα hβ hh he).2

/-- Zgled: n₁ = 2, n₂ = √2, α = 30°, β = 45°.
pomozno -/
theorem zgled_ven : Lom 2 (√2) (π / 6) (π / 4) := by
  refine ⟨by norm_num, by positivity, by positivity, by linarith [pi_pos], by positivity, by linarith [pi_pos], ?_⟩
  rw [sin_pi_div_six, sin_pi_div_four]
  nlinarith [Real.mul_self_sqrt (show (0 : ℝ) ≤ 2 by norm_num)]

/-- pomozno -/
theorem koren_2 : √2 < 2 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num

example := kovanec 2 (√2) (π / 6) (π / 4) 1 (tan (π / 6)) zgled_ven koren_2 (by positivity) (by linarith [pi_pos]) one_pos
  (by rw [tan_pi_div_four]; ring)

/-! ## Leče -/

/-- Zbiralna leča: enačba leče. -/
structure Zbiralna (f a b : ℝ) : Prop where
  f_poz : 0 < f
  a_poz : 0 < a
  b_ne : b ≠ 0
  enacba : 1 / a + 1 / b = 1 / f

/-- Razpršilna leča: enačba leče z navideznim goriščem. -/
structure Razprsilna (f a b : ℝ) : Prop where
  f_poz : 0 < f
  a_poz : 0 < a
  b_ne : b ≠ 0
  enacba : 1 / a + 1 / b = -(1 / f)

/-- Povečava s predznakom. -/
noncomputable def povecava (a b : ℝ) : ℝ := -b / a

/-- Slika je za lečo. -/
def Realna (b : ℝ) : Prop := 0 < b
/-- Slika je na strani predmeta. -/
def Navidezna (b : ℝ) : Prop := b < 0
/-- Povečava je pozitivna. -/
def Pokoncna (a b : ℝ) : Prop := 0 < povecava a b
/-- Povečava je negativna. -/
def Obrnjena (a b : ℝ) : Prop := povecava a b < 0
/-- Slika je večja od predmeta. -/
def Povecana (a b : ℝ) : Prop := 1 < |povecava a b|
/-- Slika je manjša od predmeta. -/
def Pomanjsana (a b : ℝ) : Prop := |povecava a b| < 1
/-- Slika je enako velika kot predmet. -/
def EnakoVelika (a b : ℝ) : Prop := |povecava a b| = 1

/-- pomozno -/
theorem lega {f a b : ℝ} (h : Zbiralna f a b) : b * (a - f) = a * f := by
  have h1 := h.f_poz.ne'
  have h2 := h.a_poz.ne'
  have h3 := h.b_ne
  have := h.enacba
  field_simp at this
  linarith

/-- pomozno -/
theorem realna_stran {f a b : ℝ} (h : Zbiralna f a b) (hf : f < a) :
    Realna b ∧ Obrnjena a b ∧ |povecava a b| = f / (a - f) := by
  have hl := lega h
  have ha := h.a_poz
  have hd : 0 < a - f := by linarith
  have hb : 0 < b := by
    have : 0 < b * (a - f) := by rw [hl]; exact mul_pos ha h.f_poz
    exact (pos_iff_pos_of_mul_pos this).mpr hd
  have hp : povecava a b < 0 := by unfold povecava; rw [neg_div]; exact neg_neg_of_pos (by positivity)
  refine ⟨hb, hp, ?_⟩
  rw [abs_of_neg hp, povecava, neg_div, neg_neg, div_eq_div_iff ha.ne' hd.ne']
  linarith

/-- pomozno -/
theorem navidezna_stran {f a b : ℝ} (h : Zbiralna f a b) (hf : a < f) :
    Navidezna b ∧ Pokoncna a b ∧ Povecana a b := by
  have hl := lega h
  have ha := h.a_poz
  have hff := h.f_poz
  have hb : b < 0 := by
    by_contra hc
    have : 0 < a * f := by positivity
    nlinarith
  have hp : 0 < povecava a b := by unfold povecava; exact div_pos (by linarith) ha
  refine ⟨hb, hp, ?_⟩
  unfold Povecana
  rw [abs_of_pos hp, povecava, lt_div_iff₀ ha]
  nlinarith

/-- Lega predmeta natanko določa vrsto slike (vse štiri vrstice tabele).
pomozno -/
theorem slike {f a b : ℝ} (h : Zbiralna f a b) :
    (2 * f < a ↔ Realna b ∧ Obrnjena a b ∧ Pomanjsana a b) ∧
    (a = 2 * f ↔ Realna b ∧ Obrnjena a b ∧ EnakoVelika a b) ∧
    (f < a ∧ a < 2 * f ↔ Realna b ∧ Obrnjena a b ∧ Povecana a b) ∧
    (a < f ↔ Navidezna b ∧ Pokoncna a b ∧ Povecana a b) := by
  have hff := h.f_poz
  have hne : a ≠ f := by
    rintro rfl
    have := lega h
    simp at this
    linarith
  rcases lt_or_gt_of_ne hne with hl | hl
  · obtain ⟨h1, h2, h3⟩ := navidezna_stran h hl
    unfold Realna Navidezna at *
    refine ⟨⟨fun _ => by linarith, fun h => by linarith [h.1]⟩, ⟨fun _ => by linarith, fun h => by linarith [h.1]⟩,
      ⟨fun h => by linarith [h.1], fun h => by linarith [h.1]⟩, fun _ => ⟨h1, h2, h3⟩, fun _ => hl⟩
  · obtain ⟨h1, h2, h3⟩ := realna_stran h hl
    have hd : 0 < a - f := by linarith
    have e1 : Pomanjsana a b ↔ 2 * f < a := by
      unfold Pomanjsana; rw [h3, div_lt_one hd]; constructor <;> intro <;> linarith
    have e2 : EnakoVelika a b ↔ a = 2 * f := by
      unfold EnakoVelika; rw [h3, div_eq_one_iff_eq hd.ne']; constructor <;> intro <;> linarith
    have e3 : Povecana a b ↔ a < 2 * f := by
      unfold Povecana; rw [h3, one_lt_div hd]; constructor <;> intro <;> linarith
    refine ⟨by rw [e1]; tauto, by rw [e2]; tauto, by rw [e3]; tauto, fun _ => by linarith, fun h => ?_⟩
    have := h.1
    unfold Realna Navidezna at *
    linarith

/-- pomozno -/
theorem slika_na_2f {f a b : ℝ} (h : Zbiralna f a b) (ha : a = 2 * f) : b = 2 * f := by
  have hl := lega h
  have hf := h.f_poz
  rw [ha] at hl
  have : f * (b - 2 * f) = 0 := by linarith
  linarith [(mul_eq_zero.mp this).resolve_left hf.ne']

/-- Tabela slik: dlje od 2f.
trditev: FIZ-OS-8/lom-svetlobe#dlje-od-2f
besedilo: »dlje od $2f$ | realna, obrnjena, pomanjšana« -/
theorem dlje_od_2f (f a b : ℝ) (h : Zbiralna f a b) : 2 * f < a ↔ Realna b ∧ Obrnjena a b ∧ Pomanjsana a b :=
  (slike h).1

example := dlje_od_2f 10 30 15 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Tabela slik: na 2f; slika je tudi na 2f za lečo.
trditev: FIZ-OS-8/lom-svetlobe#na-2f
besedilo: »na $2f$ | realna, obrnjena, enako velika, na $2f$ za lečo« -/
theorem na_2f (f a b : ℝ) (h : Zbiralna f a b) :
    (a = 2 * f ↔ Realna b ∧ Obrnjena a b ∧ EnakoVelika a b) ∧ (a = 2 * f → b = 2 * f) :=
  ⟨(slike h).2.1, slika_na_2f h⟩

example := (na_2f 10 20 20 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩).2 (by norm_num)

/-- Tabela slik: med f in 2f.
trditev: FIZ-OS-8/lom-svetlobe#med-f-in-2f
besedilo: »med $f$ in $2f$ | realna, obrnjena, povečana« -/
theorem med_f_in_2f (f a b : ℝ) (h : Zbiralna f a b) :
    (f < a ∧ a < 2 * f) ↔ Realna b ∧ Obrnjena a b ∧ Povecana a b := (slike h).2.2.1

example := med_f_in_2f 10 15 30 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Tabela slik: bliže od f.
trditev: FIZ-OS-8/lom-svetlobe#blize-od-f
besedilo: »bliže od $f$ | navidezna, pokončna, povečana« -/
theorem blize_od_f (f a b : ℝ) (h : Zbiralna f a b) : a < f ↔ Navidezna b ∧ Pokoncna a b ∧ Povecana a b :=
  (slike h).2.2.2

example := blize_od_f 12 8 (-24) ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Razpršilna leča: pri vsaki razdalji predmeta.
trditev: FIZ-OS-8/lom-svetlobe#razprsilna
besedilo: »Razpršilna leča da vedno navidezno, pokončno in pomanjšano sliko.« -/
theorem razprsilna (f a b : ℝ) (h : Razprsilna f a b) : Navidezna b ∧ Pokoncna a b ∧ Pomanjsana a b := by
  have ha := h.a_poz
  have hff := h.f_poz
  have hl : b * (a + f) = -(a * f) := by
    have h1 := h.f_poz.ne'
    have h2 := h.a_poz.ne'
    have h3 := h.b_ne
    have := h.enacba
    field_simp at this
    linarith
  have hp' : 0 < a * f := by positivity
  have hb : b < 0 := by by_contra hc; nlinarith
  have hp : 0 < povecava a b := by unfold povecava; exact div_pos (by linarith) ha
  refine ⟨hb, hp, ?_⟩
  unfold Pomanjsana
  rw [abs_of_pos hp, povecava, div_lt_one ha]
  nlinarith

example := razprsilna 10 10 (-5) ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-! ## Primer 1: sončni žarek na vodi -/

/-- Primer 1, obrazec: α + γ = 90° (pravokotnica oklepa z gladino 90°); v optično gostejši snovi je β < α.
trditev: FIZ-OS-8/lom-svetlobe#formula-1
besedilo: »$\alpha = 90^\circ - \gamma$; v optično gostejši snovi je $\beta < \alpha$« -/
theorem formula_1 (n₁ n₂ α β γ : ℝ) (hγ : γ + α = 90 * st) (hγ' : γ < 90 * st) (h : Lom n₁ n₂ α β) (hn : n₁ < n₂) :
    α = 90 * st - γ ∧ β < α :=
  ⟨by linarith, proti h hn (by linarith)⟩

example := formula_1 1 2 (π / 6) _ (60 * st) (by unfold st; ring) (by unfold st; linarith [pi_pos])
  (zgled 2 (by norm_num)) (by norm_num)

/-- Primer 1, 1. korak.
trditev: FIZ-OS-8/lom-svetlobe#zarek-1
besedilo: »Vpadni kot merimo od pravokotnice, ki z gladino oklepa $90^\circ$: $\alpha = 90^\circ - 35^\circ = 55^\circ$.« -/
theorem zarek_1 (α : ℝ) (h : 35 * st + α = 90 * st) : α = 90 * st - 35 * st ∧ α = 55 * st :=
  ⟨by linarith, by linarith⟩

example := zarek_1 (55 * st) (by ring)

/-- Primer 1, odgovor: lomni kot je manjši od 55°.
trditev: FIZ-OS-8/lom-svetlobe#zarek-3
besedilo: »Odgovor: vpadni kot je $55^\circ$, lomni kot je manjši od njega« -/
theorem zarek_3 (nz nv α β : ℝ) (h : 35 * st + α = 90 * st) (hl : Lom nz nv α β) (hn : nz < nv) :
    α = 55 * st ∧ β < 55 * st := by
  have e : α = 55 * st := by linarith
  have h0 : 0 < 55 * st := by unfold st; positivity
  exact ⟨e, by rw [← e]; exact proti hl hn (by rw [e]; exact h0)⟩

example := zarek_3 1 2 (55 * st) _ (by ring)
  (lom_obstaja one_pos (by norm_num) (by unfold st; positivity) (by unfold st; linarith [pi_pos])) (by norm_num)

/-! ## Primer 2: goriščna razdalja lupe -/

/-- Povprečje treh meritev. -/
noncomputable def povprecje (f₁ f₂ f₃ : ℝ) : ℝ := (f₁ + f₂ + f₃) / 3

/-- Največji odmik od povprečja. -/
noncomputable def odmik (f₁ f₂ f₃ : ℝ) : ℝ :=
  max (max |f₁ - povprecje f₁ f₂ f₃| |f₂ - povprecje f₁ f₂ f₃|) |f₃ - povprecje f₁ f₂ f₃|

/-- Primer 2, obrazec: vsaka meritev je v razmiku povprečje ± Δf, eden od odmikov je enak Δf.
trditev: FIZ-OS-8/lom-svetlobe#formula-2
besedilo: »$\bar{f} = \dfrac{f_1 + f_2 + f_3}{3}$, $\Delta f$ je največji odmik meritve od povprečja.« -/
theorem formula_2 (f₁ f₂ f₃ : ℝ) : 3 * povprecje f₁ f₂ f₃ = f₁ + f₂ + f₃ ∧
    (∀ x ∈ ({f₁, f₂, f₃} : Set ℝ), |x - povprecje f₁ f₂ f₃| ≤ odmik f₁ f₂ f₃) ∧
    ∃ x ∈ ({f₁, f₂, f₃} : Set ℝ), |x - povprecje f₁ f₂ f₃| = odmik f₁ f₂ f₃ := by
  refine ⟨by unfold povprecje; ring, ?_, ?_⟩
  · rintro x (rfl | rfl | rfl) <;> simp [odmik]
  · unfold odmik
    rcases max_choice (max |f₁ - povprecje f₁ f₂ f₃| |f₂ - povprecje f₁ f₂ f₃|) |f₃ - povprecje f₁ f₂ f₃| with h | h
    · rcases max_choice |f₁ - povprecje f₁ f₂ f₃| |f₂ - povprecje f₁ f₂ f₃| with h' | h'
      · exact ⟨f₁, by simp, by rw [h, h']⟩
      · exact ⟨f₂, by simp, by rw [h, h']⟩
    · exact ⟨f₃, by simp, by rw [h]⟩

example := (formula_2 11.6 12.3 12.1).2.1 11.6 (by simp)

/-- Primer 2, 2. korak.
trditev: FIZ-OS-8/lom-svetlobe#lupa-2
besedilo: »Povprečje: $\bar{f} = \dfrac{11{,}6 + 12{,}3 + 12{,}1}{3}\,\text{cm} = \dfrac{36}{3}\,\text{cm} = 12{,}0\,\text{cm}$.« -/
theorem lupa_2 : povprecje 11.6 12.3 12.1 = 36 / 3 ∧ (36 : ℝ) / 3 = 12.0 := by norm_num [povprecje]

/-- Primer 2, 3. korak.
trditev: FIZ-OS-8/lom-svetlobe#lupa-3
besedilo: »Odmiki od povprečja so $0{,}4\,\text{cm}$; $0{,}3\,\text{cm}$ in $0{,}1\,\text{cm}$. Največji je $0{,}4\,\text{cm}$.« -/
theorem lupa_3 : |(11.6 : ℝ) - 12.0| = 0.4 ∧ |(12.3 : ℝ) - 12.0| = 0.3 ∧ |(12.1 : ℝ) - 12.0| = 0.1 ∧
    max (max (0.4 : ℝ) 0.3) 0.1 = 0.4 := by
  norm_num [abs_of_neg, abs_of_pos]

/-- Primer 2, odgovor: povprečje 12,0, največji odmik 0,4.
trditev: FIZ-OS-8/lom-svetlobe#lupa-4
besedilo: »Odgovor: goriščna razdalja lupe je $f = (12{,}0 \pm 0{,}4)\,\text{cm}$.« -/
theorem lupa_4 : povprecje 11.6 12.3 12.1 = 12.0 ∧ odmik 11.6 12.3 12.1 = 0.4 := by
  have h : povprecje 11.6 12.3 12.1 = 12.0 := by norm_num [povprecje]
  refine ⟨h, ?_⟩
  unfold odmik
  rw [h, lupa_3.1, lupa_3.2.1, lupa_3.2.2.1, lupa_3.2.2.2]

/-! ## Primer 3: lupa nad receptom -/

/-- Primer 3, 1. korak.
trditev: FIZ-OS-8/lom-svetlobe#recept-1
besedilo: »Pri $a_1 = 8\,\text{cm}$ je recept bliže od $f = 12\,\text{cm}$. Slika je navidezna, pokončna in povečana.« -/
theorem recept_1 (b : ℝ) (h : Zbiralna 12 8 b) :
    (8 : ℝ) < 12 ∧ Navidezna b ∧ Pokoncna 8 b ∧ Povecana 8 b ∧ b = -24 :=
  have h' := (slike h).2.2.2.mp (by norm_num)
  ⟨by norm_num, h'.1, h'.2.1, h'.2.2, by linarith [lega h]⟩

example := recept_1 (-24) ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Primer 3, 2. korak: 2f za f = 12.
trditev: FIZ-OS-8/lom-svetlobe#recept-2
besedilo: »Izračunamo dvojno goriščno razdaljo: $2f = 2 \cdot 12\,\text{cm} = 24\,\text{cm}$.« -/
theorem recept_2 (f : ℝ) (h : f = 12) : 2 * f = 2 * 12 ∧ 2 * f = 24 := by subst h; norm_num

example := recept_2 12 rfl

/-- Primer 3, 3. korak.
trditev: FIZ-OS-8/lom-svetlobe#recept-3
besedilo: »Razdalja $a_2 = 30\,\text{cm}$ je večja od $24\,\text{cm}$, zato je recept dlje od $2f$.« -/
theorem recept_3 (f a₂ : ℝ) (hf : f = 12) (ha : a₂ = 30) : 24 < a₂ ∧ 2 * f < a₂ := by subst hf ha; norm_num

example := recept_3 12 30 rfl rfl

/-- Primer 3, 4. korak.
trditev: FIZ-OS-8/lom-svetlobe#recept-4
besedilo: »Za predmet dlje od $2f$ je slika realna, obrnjena in pomanjšana.« -/
theorem recept_4 (f a b : ℝ) (h : Zbiralna f a b) (ha : 2 * f < a) : Realna b ∧ Obrnjena a b ∧ Pomanjsana a b :=
  (slike h).1.mp ha

example := recept_4 12 30 20 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩ (by norm_num)

/-- Primer 3, odgovor: pri 30 cm pomanjšano in obrnjeno, pri 8 cm povečano; ista lupa ne povečuje vedno.
trditev: FIZ-OS-8/lom-svetlobe#recept-5
besedilo: »Odgovor: Ana zdaj vidi črke pomanjšane in obrnjene na glavo. Ista lupa torej ne povečuje vedno.« -/
theorem recept_5 (b₁ b₂ : ℝ) (h₁ : Zbiralna 12 8 b₁) (h₂ : Zbiralna 12 30 b₂) :
    Pomanjsana 30 b₂ ∧ Obrnjena 30 b₂ ∧ Povecana 8 b₁ ∧ ¬ Povecana 30 b₂ := by
  have h := (slike h₂).1.mp (by norm_num)
  refine ⟨h.2.2, h.2.1, ((slike h₁).2.2.2.mp (by norm_num)).2.2, fun hc => ?_⟩
  exact lt_asymm h.2.2 hc

example := recept_5 (-24) 20 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩
  ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-! ## Primer 4: sveča -/

/-- Primer 4, obrazec: predmet na 2f da sliko na 2f; velja tudi obratno.
trditev: FIZ-OS-8/lom-svetlobe#formula-4
besedilo: »predmet na $2f$ da sliko na $2f$ za lečo.« -/
theorem formula_4 (f a b : ℝ) (h : Zbiralna f a b) : a = 2 * f ↔ b = 2 * f := by
  refine ⟨slika_na_2f h, fun hb => ?_⟩
  have hl := lega h
  have hf := h.f_poz
  rw [hb] at hl
  have : f * (a - 2 * f) = 0 := by linarith
  linarith [(mul_eq_zero.mp this).resolve_left hf.ne']

example := formula_4 10 20 20 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Primer 4: papir je 20 cm za lečo; slika je realna, obrnjena in enako velika.
trditev: FIZ-OS-8/lom-svetlobe#sveca
besedilo: »$2f = 2 \cdot 10\,\text{cm} = 20\,\text{cm}$, sveča je torej natanko na $2f$. Papir je $b = 20\,\text{cm}$ za lečo. Slika plamena je realna, obrnjena in enako velika kot plamen.« -/
theorem sveca (b : ℝ) (h : Zbiralna 10 20 b) :
    (2 : ℝ) * 10 = 20 ∧ b = 20 ∧ Realna b ∧ Obrnjena 20 b ∧ EnakoVelika 20 b :=
  ⟨by norm_num, by linarith [lega h], (slike h).2.1.mp (by norm_num)⟩

example := sveca 20 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-! ## Pogoste napake -/

/-- Lom proti pravokotnici (α > 0) je natanko pri prehodu v optično gostejšo snov, stran od nje pri prehodu v redkejšo.
trditev: FIZ-OS-8/lom-svetlobe#ne-vedno-k-pravokotnici
besedilo: »Le pri prehodu v optično gostejšo snov. Iz vode ali stekla v zrak se lomi stran od pravokotnice.« -/
theorem ne_vedno (n₁ n₂ α β : ℝ) (h : Lom n₁ n₂ α β) (hα : 0 < α) : (β < α ↔ n₁ < n₂) ∧ (α < β ↔ n₂ < n₁) := by
  have aux : n₁ = n₂ → α = β := by
    rintro rfl
    have := mul_left_cancel₀ h.n₁_poz.ne' h.zakon
    exact injOn_sin ⟨by linarith [pi_pos], h.α_le⟩ ⟨by linarith [h.β_nn, pi_pos], h.β_le⟩ this
  refine ⟨⟨fun hb => ?_, fun hn => proti h hn hα⟩, ⟨fun hb => ?_, fun hn => stran h hn hα⟩⟩
  · by_contra hc
    rcases (not_lt.mp hc).lt_or_eq with hl | he
    · exact lt_asymm hb (stran h hl hα)
    · exact hb.ne' (aux he.symm)
  · by_contra hc
    rcases (not_lt.mp hc).lt_or_eq with hl | he
    · exact lt_asymm hb (proti h hl hα)
    · exact hb.ne (aux he)

example := ne_vedno 1 2 _ _ (zgled 2 (by norm_num)) (by positivity)

/-- Z gladino 60° pomeni od pravokotnice 30° (ne 60°).
trditev: FIZ-OS-8/lom-svetlobe#od-pravokotnice
besedilo: »Žarek, ki z gladino oklepa $60^\circ$, ima vpadni kot $30^\circ$.« -/
theorem od_pravokotnice (α : ℝ) (h : 60 * st + α = 90 * st) : α = 30 * st ∧ α ≠ 60 * st := by
  have e : α = 30 * st := by linarith
  refine ⟨e, fun h => ?_⟩
  have : 0 < st := by unfold st; positivity
  linarith

example := od_pravokotnice (30 * st) (by ring)

/-- Zbiralna leča da pokončno in povečano sliko natanko pri a < f, pri a > 2f je slika obrnjena in pomanjšana.
trditev: FIZ-OS-8/lom-svetlobe#zbiralna-ne-poveca-vedno
besedilo: »Pokončno in povečano sliko da le, če je predmet bliže od $f$. Če je predmet dlje od $2f$, je slika obrnjena in pomanjšana.« -/
theorem zbiralna_ne_poveca_vedno (f a b : ℝ) (h : Zbiralna f a b) :
    (Pokoncna a b ∧ Povecana a b ↔ a < f) ∧ (2 * f < a → Obrnjena a b ∧ Pomanjsana a b) := by
  refine ⟨⟨fun hp => ?_, fun ha => ((slike h).2.2.2.mp ha).2⟩, fun ha => ((slike h).1.mp ha).2⟩
  by_contra hc
  rcases (not_lt.mp hc).lt_or_eq with hl | he
  · exact lt_asymm (realna_stran h hl).2.1 hp.1
  · have := lega h
    rw [← he] at this
    have h1 := h.f_poz
    simp at this
    linarith

example := (zbiralna_ne_poveca_vedno 12 30 20 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩).2 (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: vsa tri pravila skupaj.
trditev: FIZ-OS-8/lom-svetlobe#povzetek-lom
besedilo: »V optično gostejšo snov se žarek lomi proti pravokotnici ($\beta < \alpha$), v optično redkejšo stran od nje ($\beta > \alpha$). Pravokotno vpadli žarek se ne lomi.« -/
theorem povzetek_lom (n₁ n₂ α β : ℝ) (h : Lom n₁ n₂ α β) :
    (n₁ < n₂ → 0 < α → β < α) ∧ (n₂ < n₁ → 0 < α → α < β) ∧ (α = 0 → β = 0) :=
  ⟨proti h, stran h, (naravnost h).mp⟩

example := (povzetek_lom 1 2 _ _ (zgled 2 (by norm_num))).1 (by norm_num) (by positivity)

/-- Povzetek: razpršilna leča.
trditev: FIZ-OS-8/lom-svetlobe#povzetek-razprsilna
besedilo: »da vedno navidezno, pokončno, pomanjšano sliko.« -/
theorem povzetek_razprsilna (f b : ℝ) : ∀ a, Razprsilna f a b → b < 0 ∧ 0 < povecava a b ∧ |povecava a b| < 1 :=
  fun a h => razprsilna f a b h

example := povzetek_razprsilna 10 (-5) 10 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Povzetek: zbiralna leča.
trditev: FIZ-OS-8/lom-svetlobe#povzetek-zbiralna
besedilo: »Zbiralna leča: predmet bliže od $f$ → pokončna, povečana navidezna slika (lupa); dlje od $2f$ → obrnjena, pomanjšana realna; na $2f$ → enako velika na $2f$.« -/
theorem povzetek_zbiralna (f a b : ℝ) (h : Zbiralna f a b) :
    (a < f → Pokoncna a b ∧ Povecana a b ∧ Navidezna b) ∧ (2 * f < a → Obrnjena a b ∧ Pomanjsana a b ∧ Realna b) ∧
    (a = 2 * f → EnakoVelika a b ∧ b = 2 * f) := by
  have hs := slike h
  refine ⟨fun ha => ?_, fun ha => ?_, fun ha => ⟨(hs.2.1.mp ha).2.2, slika_na_2f h ha⟩⟩
  · have := hs.2.2.2.mp ha; tauto
  · have := hs.1.mp ha; tauto

example := (povzetek_zbiralna 12 8 (-24) ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩).1 (by norm_num)

/-! ## Drugače: korak za korakom (f = 5 cm, 2f = 10 cm) -/

/-- Predmet na 3 cm.
trditev: FIZ-OS-8/lom-svetlobe#lupa-5-na-3
besedilo: »| $3\,\text{cm}$ | manj kot $f$ | navidezna, pokončna, povečana |« -/
theorem lupa_5_na_3 (b : ℝ) (h : Zbiralna 5 3 b) : (3 : ℝ) < 5 ∧ Navidezna b ∧ Pokoncna 3 b ∧ Povecana 3 b :=
  ⟨by norm_num, (slike h).2.2.2.mp (by norm_num)⟩

example := lupa_5_na_3 (-7.5) ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Predmet na 8 cm.
trditev: FIZ-OS-8/lom-svetlobe#lupa-5-na-8
besedilo: »| $8\,\text{cm}$ | med $f$ in $2f$ | realna, obrnjena, povečana |« -/
theorem lupa_5_na_8 (b : ℝ) (h : Zbiralna 5 8 b) :
    (5 : ℝ) < 8 ∧ (8 : ℝ) < 2 * 5 ∧ Realna b ∧ Obrnjena 8 b ∧ Povecana 8 b :=
  ⟨by norm_num, by norm_num, (slike h).2.2.1.mp (by norm_num)⟩

example := lupa_5_na_8 (40 / 3) ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Predmet na 10 cm.
trditev: FIZ-OS-8/lom-svetlobe#lupa-5-na-10
besedilo: »| $10\,\text{cm}$ | enako $2f$ | realna, obrnjena, enako velika |« -/
theorem lupa_5_na_10 (b : ℝ) (h : Zbiralna 5 10 b) :
    (10 : ℝ) = 2 * 5 ∧ Realna b ∧ Obrnjena 10 b ∧ EnakoVelika 10 b :=
  ⟨by norm_num, (slike h).2.1.mp (by norm_num)⟩

example := lupa_5_na_10 10 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Predmet na 15 cm.
trditev: FIZ-OS-8/lom-svetlobe#lupa-5-na-15
besedilo: »| $15\,\text{cm}$ | več kot $2f$ | realna, obrnjena, pomanjšana |« -/
theorem lupa_5_na_15 (b : ℝ) (h : Zbiralna 5 15 b) :
    (2 : ℝ) * 5 < 15 ∧ Realna b ∧ Obrnjena 15 b ∧ Pomanjsana 15 b :=
  ⟨by norm_num, (slike h).1.mp (by norm_num)⟩

example := lupa_5_na_15 7.5 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Zgodba: svetloba od cmoka (globina h) pride v zrak bolj položno (β > α), oko ga postavi v manjšo globino.
trditev: FIZ-OS-8/lom-svetlobe#cmok
besedilo: »Tam preide v zrak, ki je optično redkejši, in se lomi stran od pravokotnice. V Nejčevo oko pride bolj položno, kot je odšla od cmoka. Nejčeve oči žarek podaljšajo naravnost nazaj in cmok »postavijo« višje, kot v resnici leži.« -/
theorem cmok (nv nz α β h h' : ℝ) (hl : Lom nv nz α β) (hn : nz < nv) (hα : 0 < α) (hβ : β < π / 2)
    (hh : 0 < h) (he : h * tan α = h' * tan β) : α < β ∧ h' < h :=
  ⟨stran hl hn hα, (navidezna_globina hl hn hα hβ hh he).2⟩

example := cmok 2 (√2) (π / 6) (π / 4) 1 (tan (π / 6)) zgled_ven koren_2 (by positivity) (by linarith [pi_pos]) one_pos
  (by rw [tan_pi_div_four]; ring)

/-! ## Preveri se -/

/-- Kviz 1: proti pravokotnici natanko v optično gostejšo snov, stran od nje natanko v redkejšo (iz vode v zrak, n₂ < n₁).
trditev: FIZ-OS-8/lom-svetlobe#kviz-1-proti
besedilo: »Proti pravokotnici se lomi le pri prehodu v optično gostejšo snov. Iz vode v zrak se lomi stran od nje.« -/
theorem kviz_1_proti (n₁ n₂ α β : ℝ) (h : Lom n₁ n₂ α β) (hα : 0 < α) :
    (β < α ↔ n₁ < n₂) ∧ (α < β ↔ n₂ < n₁) := ne_vedno n₁ n₂ α β h hα

example := (kviz_1_proti 1 2 _ _ (zgled 2 (by norm_num)) (by positivity)).1.mpr (by norm_num)
example := (kviz_1_proti 2 (√2) (π / 6) (π / 4) zgled_ven (by positivity)).2.mpr koren_2

/-- Kviz 1, razlaga.
trditev: FIZ-OS-8/lom-svetlobe#kviz-1
besedilo: »Pri $\alpha = 0^\circ$ je tudi $\beta = 0^\circ$: pravokotni žarek ne spremeni smeri.« -/
theorem kviz_1 (n₁ n₂ α β : ℝ) (h : Lom n₁ n₂ α β) : α = 0 → β = 0 ∧ β = α :=
  fun h0 => ⟨(naravnost h).mp h0, by rw [(naravnost h).mp h0, h0]⟩

example := kviz_1 1 2 0 _ (lom_obstaja one_pos (by norm_num) le_rfl (by positivity)) rfl

/-- Kviz 2: kot z mejo 60° da vpadni kot 30°, lomni kot v steklu je še manjši (torej ni 60°).
trditev: FIZ-OS-8/lom-svetlobe#kviz-2-meja
besedilo: »Vpadni kot je $90^\circ - 60^\circ = 30^\circ$, lomni pa je še manjši.« -/
theorem kviz_2_meja (nz ns α β : ℝ) (h : 60 * st + α = 90 * st) (hl : Lom nz ns α β) (hn : nz < ns) :
    α = 90 * st - 60 * st ∧ α = 30 * st ∧ β < 30 * st := by
  have e : α = 30 * st := by linarith
  have h0 : 0 < 30 * st := by unfold st; positivity
  exact ⟨by linarith, e, by rw [← e]; exact proti hl hn (by rw [e]; exact h0)⟩

/-- pomozno -/
theorem zgled_30 : Lom 1 2 (30 * st) (arcsin (1 / 2 * sin (30 * st))) :=
  lom_obstaja one_pos (by norm_num) (by unfold st; positivity) (by unfold st; linarith [pi_pos])

example := kviz_2_meja 1 2 (30 * st) _ (by ring) zgled_30 (by norm_num)

/-- Kviz 2: enak lomni kot bi pomenil enaki optični gostoti (za α > 0), steklo pa je optično gostejše.
trditev: FIZ-OS-8/lom-svetlobe#kviz-2-enak
besedilo: »Lomni kot bi bil enak le, če se žarek ne bi lomil, a steklo je optično gostejše od zraka.« -/
theorem kviz_2_enak (nz ns α β : ℝ) (h : Lom nz ns α β) (hα : 0 < α) : (β = α ↔ nz = ns) ∧ (nz < ns → β ≠ α) := by
  refine ⟨⟨fun he => ?_, fun he => ?_⟩, fun hn => (proti h hn hα).ne⟩
  · by_contra hc
    exact hα.ne' ((pravilo_pravokotno nz ns α β h hc).2 he)
  · by_contra hc
    have hv := ne_vedno nz ns α β h hα
    rcases lt_or_gt_of_ne hc with hl | hl
    · exact (hv.1.mp hl).ne he
    · exact (hv.2.mp hl).ne he.symm

example := (kviz_2_enak 1 2 _ _ (zgled 2 (by norm_num)) (by positivity)).2 (by norm_num)

/-- Kviz 2: pri α > 0 je β > α natanko pri lomu v optično redkejšo snov (iz stekla v zrak), β < α pa natanko v obratni smeri.
trditev: FIZ-OS-8/lom-svetlobe#kviz-2-vecji
besedilo: »Lomni kot, večji od vpadnega, pomeni lom stran od pravokotnice. Tako se žarek lomi iz stekla v zrak, ne obratno.« -/
theorem kviz_2_vecji (n₁ n₂ α β : ℝ) (h : Lom n₁ n₂ α β) (hα : 0 < α) :
    (β < α ↔ n₁ < n₂) ∧ (α < β ↔ n₂ < n₁) := ne_vedno n₁ n₂ α β h hα

example := (kviz_2_vecji 2 (√2) (π / 6) (π / 4) zgled_ven (by positivity)).2.mp (by linarith [pi_pos])

/-- Kviz 2, razlaga: β < 30°; od ponujenih 60°, 30°, 19°, 41° je možen le 19°.
trditev: FIZ-OS-8/lom-svetlobe#kviz-2
besedilo: »Vpadni kot je $90^\circ - 60^\circ = 30^\circ$. V optično gostejšem steklu se žarek lomi proti pravokotnici, zato je $\beta < 30^\circ$. Edina taka možnost je $19^\circ$.« -/
theorem kviz_2 (nz ns α β x : ℝ) (h : 60 * st + α = 90 * st) (hl : Lom nz ns α β) (hn : nz < ns)
    (hx : x ∈ ({60, 30, 19, 41} : Set ℝ)) (hb : β = x * st) : α = 30 * st ∧ β < 30 * st ∧ x = 19 := by
  obtain ⟨-, h1, h2⟩ := kviz_2_meja nz ns α β h hl hn
  refine ⟨h1, h2, ?_⟩
  have hs : 0 < st := by unfold st; positivity
  rw [hb] at h2
  have h3 : x < 30 := lt_of_mul_lt_mul_right h2 hs.le
  rcases hx with rfl | rfl | rfl | rfl <;> norm_num at *

/-- pomozno -/
theorem steklo_19 : Lom 1 (sin (30 * st) / sin (19 * st)) (30 * st) (19 * st) ∧ 1 < sin (30 * st) / sin (19 * st) := by
  have h2 : 0 < sin (19 * st) := sin_pos_of_pos_of_lt_pi (by unfold st; positivity) (by unfold st; linarith [pi_pos])
  have h1 : sin (19 * st) < sin (30 * st) := by
    rw [kot_iz_sinusa] <;> first | (unfold st; positivity) | (unfold st; linarith [pi_pos])
  have h3 := h2.trans h1
  refine ⟨⟨one_pos, by positivity, by unfold st; positivity, by unfold st; linarith [pi_pos], by unfold st; positivity,
    by unfold st; linarith [pi_pos], by rw [one_mul, div_mul_cancel₀ _ h2.ne']⟩, by rwa [one_lt_div h2]⟩

example := kviz_2 1 _ (30 * st) (19 * st) 19 (by ring) steklo_19.1 steklo_19.2 (by simp) rfl

/-- Kviz 3: pokončno in povečano sliko da zbiralna leča natanko pri a < f.
trditev: FIZ-OS-8/lom-svetlobe#kviz-3-poveca
besedilo: »Pokončno in povečano sliko da zbiralna leča le, če je predmet bliže od $f$.« -/
theorem kviz_3_poveca (f a b : ℝ) (h : Zbiralna f a b) : Pokoncna a b ∧ Povecana a b ↔ a < f :=
  (zbiralna_ne_poveca_vedno f a b h).1

example := kviz_3_poveca 10 25 (50 / 3) ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Kviz 3, razlaga: f = 10; pri 25 cm je slika realna, obrnjena in pomanjšana; pokončna povečana je pri a < 10.
trditev: FIZ-OS-8/lom-svetlobe#kviz-3
besedilo: »Ker je $25\,\text{cm} > 2f = 20\,\text{cm}$, je slika realna, obrnjena in pomanjšana. Nika mora lupo približati receptu na manj kot $10\,\text{cm}$.« -/
theorem kviz_3 (b : ℝ) (h : Zbiralna 10 25 b) :
    (2 : ℝ) * 10 = 20 ∧ (20 : ℝ) < 25 ∧ Realna b ∧ Obrnjena 25 b ∧ Pomanjsana 25 b ∧
    ∀ a b', Zbiralna 10 a b' → (Pokoncna a b' ∧ Povecana a b' ↔ a < 10) := by
  have hs := (slike h).1.mp (by norm_num)
  exact ⟨by norm_num, by norm_num, hs.1, hs.2.1, hs.2.2, fun a b' h' => (zbiralna_ne_poveca_vedno 10 a b' h').1⟩

example := (kviz_3 (50 / 3) ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩).2.2.2.2.2 8 (-40)
  ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Kviz 4: pri istem vpadnem kotu α > 0 različni optični gostoti dasta različna lomna kota.
trditev: FIZ-OS-8/lom-svetlobe#kviz-4-razlicna
besedilo: »Enak vpadni kot ne pomeni enakega lomnega kota: različne snovi žarek zasučejo različno močno.« -/
theorem kviz_4_razlicna (nz n n' α β β' : ℝ) (h : Lom nz n α β) (h' : Lom nz n' α β') (hα : 0 < α) (hn : n ≠ n') :
    β ≠ β' := by
  rcases lt_or_gt_of_ne hn with hl | hl
  · exact (gostejsa_bolj h h' hl hα).ne'
  · exact (gostejsa_bolj h' h hl hα).ne

example := kviz_4_razlicna 1 2 3 _ _ _ (zgled 2 (by norm_num)) (zgled 3 (by norm_num)) (by positivity) (by norm_num)

/-- Kviz 4, razlaga: vpadni kot 45°, olje (n_o) optično gostejše od vode (n_v).
trditev: FIZ-OS-8/lom-svetlobe#kviz-4
besedilo: »Optično gostejša snov žarek bolj približa pravokotnici.« -/
theorem kviz_4 (nz nv no βv βo : ℝ) (hv : Lom nz nv (45 * st) βv) (ho : Lom nz no (45 * st) βo) (hn : nv < no) :
    βo < βv := gostejsa_bolj hv ho hn (by unfold st; positivity)

example := kviz_4 1 2 3 _ _
  (lom_obstaja one_pos (by norm_num) (by unfold st; positivity) (by unfold st; linarith [pi_pos]))
  (lom_obstaja one_pos (by norm_num) (by unfold st; positivity) (by unfold st; linarith [pi_pos])) (by norm_num)

/-- Kviz 5, razlaga: na gladini lom stran od pravokotnice, potopljeni del v globini h je videti v manjši globini h'.
trditev: FIZ-OS-8/lom-svetlobe#kviz-5
besedilo: »Na gladini gre svetloba v optično redkejši zrak in se lomi stran od pravokotnice. Oko podaljša žarke naravnost nazaj, zato je potopljeni del videti višje« -/
theorem kviz_5 (nv nz α β h h' : ℝ) (hl : Lom nv nz α β) (hn : nz < nv) (hα : 0 < α) (hβ : β < π / 2)
    (hh : 0 < h) (he : h * tan α = h' * tan β) : α < β ∧ 0 < h' ∧ h' < h :=
  ⟨stran hl hn hα, navidezna_globina hl hn hα hβ hh he⟩

example := kviz_5 2 (√2) (π / 6) (π / 4) 1 (tan (π / 6)) zgled_ven koren_2 (by positivity) (by linarith [pi_pos]) one_pos
  (by rw [tan_pi_div_four]; ring)

end Evklid.Lekcije.FIZ_OS_8.LomSvetlobe
