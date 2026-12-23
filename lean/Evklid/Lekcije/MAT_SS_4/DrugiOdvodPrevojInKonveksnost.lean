/-
vir: content/lessons/MAT-SS-4/drugi-odvod-prevoj-in-konveksnost.md
sha256: bdb200096305f5072e61cde900bad314a3925d89a7302fec33c5e7d46b386daf
Model: »konveksna/konkavna na intervalu« je StrictConvexOn/StrictConcaveOn (stroga oblika); »graf nad/pod svojimi
tangentami« je NadTangentami/PodTangentami (dokazano kot posledica); »prevoj« je Prevoj f x₀: tik levo od x₀ je f
strogo konkavna in tik desno strogo konveksna ali obratno. `Prevoj` ne zahteva zveznosti ne tangente; izreki, ki ga
dokažejo ali iz njega kaj sklepajo, so le za odvedljive funkcije (`brez_prevoja`: strogo konveksna funkcija ga nima).
»Zamenja predznak« je ZamenjaPredznak (strogo: < 0 na eni,
> 0 na drugi strani). Menjava predznaka f'' ⇒ prevoj; obratno je dokazano f''(x₀) = 0 ter f'' ≤ 0 na eni in f'' ≥ 0 na
drugi strani (posamezne ničle f'' ob x₀ stroga menjava izključi, prevoj pa ne). Splošna pravila imajo f dvakrat
odvedljivo povsod na ℝ (Dvakrat f f₁ f₂); f'' v primerih je deriv^[2]. Enote (m, s, m/s) so izpuščene; »≐«/»≈« je
odstopanje pod pol enote zadnjega navedenega mesta.
Ni v Leanu: poskus z ravnilom, zgodbi o raketi in roverju (dokazani sta le splošni pravili o naklonu), risbi,
simulacija; pomen h'' kot pospeška (fizikalni pomen); »prevoj, kjer funkcija ni definirana« za 1/x (pojem
definicijskega območja; dokazano je le f''(x) = 2/x³ in menjava predznaka); branje abscis 0,4 in 2,6 z grafa (dokazani
sta natančni ničli (3 ± √5)/2 z mejama); besedila nalog, vprašanja in ponujeni odgovori, postopek (navodila),
točkovanje, seznam simbolov; vrstica »> 0 | minimum« v tabeli Povzetka je prekratka za citat (dokazana je kot
`ponovitev_minimum`).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_4.DrugiOdvodPrevojInKonveksnost

open Real Filter Topology Set

/-! ## Pravila -/
/-- Razlaga 1: drugi odvod je odvod odvoda, f''(x) = (f'(x))'.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#drugi-odvod
besedilo: »Odvod $f'$ je spet funkcija, zato ga lahko še enkrat odvajamo. Dobimo **drugi odvod** $f''$: $$f''(x) = \bigl(f'(x)\bigr)'$$« -/
theorem drugi_odvod {f f₁ f₂ : ℝ → ℝ} (h₁ : ∀ x, HasDerivAt f (f₁ x) x)
    (h₂ : ∀ x, HasDerivAt f₁ (f₂ x) x) (x : ℝ) : deriv^[2] f x = f₂ x := by
  have e : deriv f = f₁ := funext fun x => (h₁ x).deriv
  show deriv (deriv f) x = f₂ x
  rw [e]; exact (h₂ x).deriv
/-- Razlaga 3: f'' > 0 na (notranjosti) intervala ⇒ f je tam konveksna.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#konveksna
besedilo: »$f''(x) > 0$ na intervalu: $f$ je tam konveksna;« -/
theorem konveksna {f f₁ f₂ : ℝ → ℝ} {D : Set ℝ} (h₁ : ∀ x, HasDerivAt f (f₁ x) x)
    (h₂ : ∀ x, HasDerivAt f₁ (f₂ x) x) (hD : Convex ℝ D) (hp : ∀ x ∈ interior D, 0 < f₂ x) :
    StrictConvexOn ℝ D f :=
  strictConvexOn_of_deriv2_pos hD (fun x _ => (h₁ x).continuousAt.continuousWithinAt)
    fun x hx => by rw [drugi_odvod h₁ h₂ x]; exact hp x hx
/-- Razlaga 3: f'' < 0 na (notranjosti) intervala ⇒ f je tam konkavna.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#konkavna
besedilo: »$f''(x) < 0$ na intervalu: $f$ je tam konkavna.« -/
theorem konkavna {f f₁ f₂ : ℝ → ℝ} {D : Set ℝ} (h₁ : ∀ x, HasDerivAt f (f₁ x) x)
    (h₂ : ∀ x, HasDerivAt f₁ (f₂ x) x) (hD : Convex ℝ D) (hn : ∀ x ∈ interior D, f₂ x < 0) :
    StrictConcaveOn ℝ D f :=
  strictConcaveOn_of_deriv2_neg hD (fun x _ => (h₁ x).continuousAt.continuousWithinAt)
    fun x hx => by rw [drugi_odvod h₁ h₂ x]; exact hn x hx
/-- Pomožno: −x² na ℝ ima f' = −2x in f'' = −2 < 0 (predpostavke `konkavna` in `test_maksimum`).
pomozno -/
theorem konkavna_izpolnljivo : (∀ x : ℝ, HasDerivAt (fun x : ℝ => -x ^ 2) (-2 * x) x) ∧
    (∀ x : ℝ, HasDerivAt (fun x : ℝ => -2 * x) ((fun _ => (-2:ℝ)) x) x) ∧
    ∀ x ∈ interior (univ : Set ℝ), (fun _ => (-2:ℝ)) x < 0 :=
  ⟨fun x => ((hasDerivAt_pow 2 x).neg).congr_deriv (by norm_num),
    fun x => ((hasDerivAt_id' x).const_mul (-2)).congr_deriv (by ring), fun _ _ => by norm_num⟩
/-- Razlaga 3 (pomen): graf konveksne funkcije leži nad vsako svojo tangento,
f(x) + f'(x)(y − x) ≤ f(y).
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#nad-tangento
besedilo: »Funkcija je na intervalu **konveksna**, če njen graf tam leži nad vsako svojo tangento (oblika »skodelice«, $\cup$).« -/
theorem nad_tangento {f : ℝ → ℝ} {D : Set ℝ} {x y f' : ℝ} (hf : ConvexOn ℝ D f) (hx : x ∈ D)
    (hy : y ∈ D) (hd : HasDerivAt f f' x) : f x + f' * (y - x) ≤ f y := by
  rcases lt_trichotomy x y with h | rfl | h
  · have := hf.le_slope_of_hasDerivAt hx hy h hd
    rw [slope_def_field, le_div_iff₀ (by linarith)] at this
    linarith
  · simp
  · have := hf.slope_le_of_hasDerivAt hy hx h hd
    rw [slope_def_field, div_le_iff₀ (by linarith)] at this
    linarith
/-- Razlaga 3 (pomen): graf konkavne funkcije leži pod vsako svojo tangento.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#pod-tangento
besedilo: »Je **konkavna**, če graf leži pod tangentami (oblika »kupole«, $\cap$).« -/
theorem pod_tangento {f : ℝ → ℝ} {D : Set ℝ} {x y f' : ℝ} (hf : ConcaveOn ℝ D f) (hx : x ∈ D)
    (hy : y ∈ D) (hd : HasDerivAt f f' x) : f y ≤ f x + f' * (y - x) := by
  have := nad_tangento hf.neg hx hy hd.neg
  simp only [Pi.neg_apply] at this
  linarith
/-- Razlaga 4: če f'' v x₀ obstaja (f' je odvedljiva blizu x₀) in v x₀ zamenja predznak, je
f''(x₀) = 0 (v prevoju ima f' ekstrem).
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#prevoj-potrebni-pogoj
besedilo: »Pravilo: v prevoju $f''$ **zamenja predznak**. Če $f''(x_0)$ obstaja, je zato $f''(x_0) = 0$.« -/
theorem prevoj_potrebni_pogoj {f : ℝ → ℝ} {x₀ δ : ℝ} (hδ : 0 < δ)
    (hd : ∀ x ∈ Ioo (x₀ - δ) (x₀ + δ), DifferentiableAt ℝ (deriv f) x)
    (hs : ((∀ x ∈ Ioo (x₀ - δ) x₀, deriv (deriv f) x < 0) ∧ ∀ x ∈ Ioo x₀ (x₀ + δ), 0 < deriv (deriv f) x) ∨
      ((∀ x ∈ Ioo (x₀ - δ) x₀, 0 < deriv (deriv f) x) ∧ ∀ x ∈ Ioo x₀ (x₀ + δ), deriv (deriv f) x < 0)) :
    deriv (deriv f) x₀ = 0 := by
  have hc : ContinuousAt (deriv f) x₀ := (hd x₀ ⟨by linarith, by linarith⟩).continuousAt
  have d0 : DifferentiableOn ℝ (deriv f) (Ioo (x₀ - δ) x₀) := fun x hx =>
    (hd x ⟨hx.1, by linarith [hx.2]⟩).differentiableWithinAt
  have d1 : DifferentiableOn ℝ (deriv f) (Ioo x₀ (x₀ + δ)) := fun x hx =>
    (hd x ⟨by linarith [hx.1], hx.2⟩).differentiableWithinAt
  rcases hs with ⟨hl, hr⟩ | ⟨hl, hr⟩
  · exact (isLocalMin_of_deriv_Ioo (by linarith) (by linarith) hc d0 d1
      (fun x hx => (hl x hx).le) (fun x hx => (hr x hx).le)).deriv_eq_zero
  · exact (isLocalMax_of_deriv_Ioo (by linarith) (by linarith) hc d0 d1
      (fun x hx => (hl x hx).le) (fun x hx => (hr x hx).le)).deriv_eq_zero
/-- Razlaga 6 in Ustno vprašanje 3: f'(a) = 0 in f''(a) > 0 ⇒ v a je lokalni minimum.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#test-minimum
besedilo: »$f'(a) = 0$ in $f''(a) > 0$: graf je okoli $a$ skodelica, v $a$ je **minimum**;« -/
theorem test_minimum {f f₁ f₂ : ℝ → ℝ} {a : ℝ} (h₁ : ∀ x, HasDerivAt f (f₁ x) x)
    (h₂ : ∀ x, HasDerivAt f₁ (f₂ x) x) (ha : f₁ a = 0) (hp : 0 < f₂ a) : IsLocalMin f a :=
  isLocalMin_of_deriv_deriv_pos (by rw [show deriv (deriv f) a = f₂ a from drugi_odvod h₁ h₂ a]; exact hp)
    (by rw [(h₁ a).deriv]; exact ha) (h₁ a).continuousAt
/-- Razlaga 6 in Ustno vprašanje 3: f'(a) = 0 in f''(a) < 0 ⇒ v a je lokalni maksimum.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#test-maksimum
besedilo: »$f'(a) = 0$ in $f''(a) < 0$: graf je kupola, v $a$ je **maksimum**;« -/
theorem test_maksimum {f f₁ f₂ : ℝ → ℝ} {a : ℝ} (h₁ : ∀ x, HasDerivAt f (f₁ x) x)
    (h₂ : ∀ x, HasDerivAt f₁ (f₂ x) x) (ha : f₁ a = 0) (hn : f₂ a < 0) : IsLocalMax f a :=
  isLocalMax_of_deriv_deriv_neg (by rw [show deriv (deriv f) a = f₂ a from drugi_odvod h₁ h₂ a]; exact hn)
    (by rw [(h₁ a).deriv]; exact ha) (h₁ a).continuousAt

/-! ## Pojmi: par odvodov, lega ob tangentah, menjava predznaka, prevoj -/
/-- f₁ je prvi in f₂ drugi odvod funkcije f (povsod na ℝ). -/
def Dvakrat (f f₁ f₂ : ℝ → ℝ) : Prop := (∀ x, HasDerivAt f (f₁ x) x) ∧ ∀ x, HasDerivAt f₁ (f₂ x) x
/-- Graf f leži nad D nad vsako svojo tangento (dotika se je le v dotikališču). -/
def NadTangentami (f : ℝ → ℝ) (D : Set ℝ) : Prop :=
  ∀ x ∈ D, ∀ y ∈ D, x ≠ y → ∀ k, HasDerivAt f k x → f x + k * (y - x) < f y
/-- Graf f leži nad D pod vsako svojo tangento (dotika se je le v dotikališču). -/
def PodTangentami (f : ℝ → ℝ) (D : Set ℝ) : Prop :=
  ∀ x ∈ D, ∀ y ∈ D, x ≠ y → ∀ k, HasDerivAt f k x → f y < f x + k * (y - x)
/-- g v x₀ zamenja predznak iz − v +. -/
def MinusPlus (g : ℝ → ℝ) (x₀ : ℝ) : Prop :=
  ∃ δ > 0, (∀ x ∈ Ioo (x₀ - δ) x₀, g x < 0) ∧ ∀ x ∈ Ioo x₀ (x₀ + δ), 0 < g x
/-- g v x₀ zamenja predznak iz + v −. -/
def PlusMinus (g : ℝ → ℝ) (x₀ : ℝ) : Prop :=
  ∃ δ > 0, (∀ x ∈ Ioo (x₀ - δ) x₀, 0 < g x) ∧ ∀ x ∈ Ioo x₀ (x₀ + δ), g x < 0
/-- g v x₀ zamenja predznak (v eno ali drugo smer). -/
def ZamenjaPredznak (g : ℝ → ℝ) (x₀ : ℝ) : Prop := MinusPlus g x₀ ∨ PlusMinus g x₀
/-- (x₀, f(x₀)) je prevoj: tik levo in tik desno od x₀ je f ena stran strogo konkavna, druga strogo konveksna. -/
def Prevoj (f : ℝ → ℝ) (x₀ : ℝ) : Prop :=
  ∃ δ > 0, (StrictConcaveOn ℝ (Icc (x₀ - δ) x₀) f ∧ StrictConvexOn ℝ (Icc x₀ (x₀ + δ)) f) ∨
    (StrictConvexOn ℝ (Icc (x₀ - δ) x₀) f ∧ StrictConcaveOn ℝ (Icc x₀ (x₀ + δ)) f)

/-! Funkcije primerov: F1 (Primer 1), F2 (Primer 2), H3 (Primer 3, raketa), F4 (Primer 4), M1 in M2 (nalogi za maturo). -/
abbrev F1 : ℝ → ℝ := fun x => x ^ 3 - 3 * x ^ 2 + 2
abbrev F2 : ℝ → ℝ := fun x => x ^ 4 - 6 * x ^ 2
abbrev H3 : ℝ → ℝ := fun t => 6 * t ^ 2 - t ^ 3
noncomputable abbrev F4 : ℝ → ℝ := fun x => x * exp (-x)
abbrev M1 : ℝ → ℝ := fun x => x ^ 4 - 4 * x ^ 3 + 10
noncomputable abbrev M2 : ℝ → ℝ := fun x => (x ^ 2 - 3) * exp x
/-- Pomožno: prvi odvod kot funkcija.
pomozno -/
theorem prvi {f f₁ f₂ : ℝ → ℝ} (h : Dvakrat f f₁ f₂) : deriv f = f₁ := funext fun x => (h.1 x).deriv
/-- Pomožno: drugi odvod kot funkcija.
pomozno -/
theorem drugi {f f₁ f₂ : ℝ → ℝ} (h : Dvakrat f f₁ f₂) : deriv^[2] f = f₂ :=
  funext (drugi_odvod h.1 h.2)
/-- Pomožno: graf strogo konveksne funkcije je strogo nad tangentami.
pomozno -/
theorem strogo_nad {f : ℝ → ℝ} {D : Set ℝ} (hf : StrictConvexOn ℝ D f) : NadTangentami f D := by
  intro x hx y hy hne k hk
  have hm := hf.2 hx hy hne (show (0:ℝ) < 1 / 2 by norm_num) (show (0:ℝ) < 1 / 2 by norm_num) (by norm_num)
  have hmD := hf.1 hx hy (show (0:ℝ) ≤ 1 / 2 by norm_num) (show (0:ℝ) ≤ 1 / 2 by norm_num) (by norm_num)
  have ht := nad_tangento hf.convexOn hx hmD hk
  simp only [smul_eq_mul] at hm ht; linarith
/-- Pomožno: graf strogo konkavne funkcije je strogo pod tangentami.
pomozno -/
theorem strogo_pod {f : ℝ → ℝ} {D : Set ℝ} (hf : StrictConcaveOn ℝ D f) : PodTangentami f D := fun x hx y hy hne k hk => by
  have := strogo_nad hf.neg x hx y hy hne (-k) hk.neg
  simp only [Pi.neg_apply] at this; linarith
/-- Pomožno: f'' > 0 ⇒ f' narašča, f je konveksna, graf je nad tangentami.
pomozno -/
theorem poz {f f₁ f₂ : ℝ → ℝ} {D : Set ℝ} (h : Dvakrat f f₁ f₂) (hD : Convex ℝ D) (hp : ∀ x ∈ interior D, 0 < f₂ x) :
    StrictMonoOn f₁ D ∧ StrictConvexOn ℝ D f ∧ NadTangentami f D :=
  have c := konveksna h.1 h.2 hD hp
  ⟨strictMonoOn_of_deriv_pos hD (fun x _ => (h.2 x).continuousAt.continuousWithinAt)
    fun x hx => by rw [(h.2 x).deriv]; exact hp x hx, c, strogo_nad c⟩
/-- Pomožno: f'' < 0 ⇒ f' pada, f je konkavna, graf je pod tangentami.
pomozno -/
theorem neg {f f₁ f₂ : ℝ → ℝ} {D : Set ℝ} (h : Dvakrat f f₁ f₂) (hD : Convex ℝ D) (hn : ∀ x ∈ interior D, f₂ x < 0) :
    StrictAntiOn f₁ D ∧ StrictConcaveOn ℝ D f ∧ PodTangentami f D :=
  have c := konkavna h.1 h.2 hD hn
  ⟨strictAntiOn_of_deriv_neg hD (fun x _ => (h.2 x).continuousAt.continuousWithinAt)
    fun x hx => by rw [(h.2 x).deriv]; exact hn x hx, c, strogo_pod c⟩
/-- Pomožno: menjava predznaka f'' da prevoj.
pomozno -/
theorem prevoj_iz {f f₁ f₂ : ℝ → ℝ} {x₀ : ℝ} (h : Dvakrat f f₁ f₂) (hs : ZamenjaPredznak f₂ x₀) : Prevoj f x₀ := by
  rcases hs with ⟨δ, hδ, l, r⟩ | ⟨δ, hδ, l, r⟩
  · exact ⟨δ, hδ, .inl ⟨(neg h (convex_Icc _ _) (by rwa [interior_Icc])).2.1, (poz h (convex_Icc _ _) (by rwa [interior_Icc])).2.1⟩⟩
  · exact ⟨δ, hδ, .inr ⟨(poz h (convex_Icc _ _) (by rwa [interior_Icc])).2.1, (neg h (convex_Icc _ _) (by rwa [interior_Icc])).2.1⟩⟩
/-- Pomožno: ob prevoju f' na eni strani pada, na drugi narašča.
pomozno -/
theorem odvod_ob_prevoju {f f₁ : ℝ → ℝ} {x₀ : ℝ} (h : ∀ x, HasDerivAt f (f₁ x) x) (hp : Prevoj f x₀) :
    ∃ δ > 0, (AntitoneOn f₁ (Icc (x₀ - δ) x₀) ∧ MonotoneOn f₁ (Icc x₀ (x₀ + δ))) ∨
      (MonotoneOn f₁ (Icc (x₀ - δ) x₀) ∧ AntitoneOn f₁ (Icc x₀ (x₀ + δ))) := by
  have e : deriv f = f₁ := funext fun x => (h x).deriv
  have d : ∀ x, DifferentiableAt ℝ f x := fun x => (h x).differentiableAt
  obtain ⟨δ, hδ, ⟨a, b⟩ | ⟨a, b⟩⟩ := hp
  · exact ⟨δ, hδ, .inl ⟨e ▸ a.concaveOn.antitoneOn_deriv fun x _ => d x, e ▸ b.convexOn.monotoneOn_deriv fun x _ => d x⟩⟩
  · exact ⟨δ, hδ, .inr ⟨e ▸ a.convexOn.monotoneOn_deriv fun x _ => d x, e ▸ b.concaveOn.antitoneOn_deriv fun x _ => d x⟩⟩
/-- Pomožno: v prevoju ima f' lokalni ekstrem.
pomozno -/
theorem ekstrem_odvoda {f f₁ : ℝ → ℝ} {x₀ : ℝ} (h : ∀ x, HasDerivAt f (f₁ x) x) (hp : Prevoj f x₀) : IsLocalExtr f₁ x₀ := by
  obtain ⟨δ, hδ, h⟩ := odvod_ob_prevoju h hp; have n : Ioo (x₀ - δ) (x₀ + δ) ∈ 𝓝 x₀ := Ioo_mem_nhds (by linarith) (by linarith)
  rcases h with ⟨a, b⟩ | ⟨a, b⟩
  on_goal 1 => left
  on_goal 2 => right
  all_goals
    filter_upwards [n] with x hx
    rcases le_total x x₀ with hh | hh
    · exact a ⟨hx.1.le, hh⟩ ⟨by linarith, le_rfl⟩ hh
    · exact b ⟨le_rfl, by linarith⟩ ⟨hh, hx.2.le⟩ hh
/-- Pomožno: če f''(x₀) = c obstaja in je v x₀ prevoj, je c = 0.
pomozno -/
theorem nicla {f f₁ : ℝ → ℝ} {x₀ c : ℝ} (h : ∀ x, HasDerivAt f (f₁ x) x) (hc : HasDerivAt f₁ c x₀) (hp : Prevoj f x₀) : c = 0 :=
  (ekstrem_odvoda h hp).hasDerivAt_eq_zero hc
/-- Pomožno: v prevoju tangenta graf preseka (razlika graf − tangenta zamenja predznak).
pomozno -/
theorem preseka {f : ℝ → ℝ} {x₀ k : ℝ} (hk : HasDerivAt f k x₀) (hp : Prevoj f x₀) : ZamenjaPredznak (fun x => f x - (f x₀ + k * (x - x₀))) x₀ := by
  obtain ⟨δ, hδ, ⟨a, b⟩ | ⟨a, b⟩⟩ := hp
  · exact .inl ⟨δ, hδ, fun x hx => sub_neg.mpr (strogo_pod a x₀ ⟨by linarith, le_rfl⟩ x ⟨hx.1.le, hx.2.le⟩ hx.2.ne' k hk),
      fun x hx => sub_pos.mpr (strogo_nad b x₀ ⟨le_rfl, by linarith⟩ x ⟨hx.1.le, hx.2.le⟩ hx.1.ne k hk)⟩
  · exact .inr ⟨δ, hδ, fun x hx => sub_pos.mpr (strogo_nad a x₀ ⟨by linarith, le_rfl⟩ x ⟨hx.1.le, hx.2.le⟩ hx.2.ne' k hk),
      fun x hx => sub_neg.mpr (strogo_pod b x₀ ⟨le_rfl, by linarith⟩ x ⟨hx.1.le, hx.2.le⟩ hx.1.ne k hk)⟩
/-- Pomožno: povsod strogo konveksna funkcija nima prevoja.
pomozno -/
theorem brez_prevoja {f : ℝ → ℝ} (hf : StrictConvexOn ℝ univ f) (x₀ : ℝ) : ¬ Prevoj f x₀ := by
  have ne : ∀ a b : ℝ, a < b → ¬ StrictConcaveOn ℝ (Icc a b) f := fun a b hab hc =>
    absurd (hc.2 ⟨le_rfl, hab.le⟩ ⟨hab.le, le_rfl⟩ hab.ne (show (0:ℝ) < 1 / 2 by norm_num)
      (show (0:ℝ) < 1 / 2 by norm_num) (by norm_num))
      (lt_asymm (hf.2 (Set.mem_univ a) (Set.mem_univ b) hab.ne (by norm_num) (by norm_num) (by norm_num)))
  rintro ⟨δ, hδ, ⟨a, _⟩ | ⟨_, a⟩⟩ <;> exact ne _ _ (by linarith) a
/-- Pomožno: kjer je naraščajoči g odvedljiv, je g' ≥ 0.
pomozno -/
theorem nenegativen {g : ℝ → ℝ} {a b x c : ℝ} (hm : MonotoneOn g (Icc a b)) (hx : x ∈ Ioo a b) (hd : HasDerivAt g c x) : 0 ≤ c := by
  have := hm.derivWithin_nonneg (x := x)
  rwa [hd.hasDerivWithinAt.derivWithin
    (uniqueDiffOn_Icc (hx.1.trans hx.2) x ⟨hx.1.le, hx.2.le⟩)] at this
/-- Pomožno: x² (f'' = 2) in −x² (f'' = −2) na ℝ.
pomozno -/
theorem kv : Dvakrat (fun x : ℝ => x ^ 2) (fun x => 2 * x) (fun _ => 2) ∧ Dvakrat (fun x : ℝ => -x ^ 2) (fun x => -2 * x) (fun _ => -2) :=
  ⟨⟨fun x => (hasDerivAt_pow 2 x).congr_deriv (by norm_num), fun x => ((hasDerivAt_id' x).const_mul 2).congr_deriv (by ring)⟩,
    konkavna_izpolnljivo.1, konkavna_izpolnljivo.2.1⟩
/-- Pomožno: predznaka f'' pri x² in −x² na ℝ.
pomozno -/
theorem kv_p : (∀ x ∈ interior (univ : Set ℝ), 0 < (fun _ : ℝ => (2:ℝ)) x) ∧ ∀ x ∈ interior (univ : Set ℝ), (fun _ : ℝ => (-2:ℝ)) x < 0 :=
  ⟨fun _ _ => by norm_num, fun _ _ => by norm_num⟩
/-- Pomožno: x³ (f'' = 6x) na ℝ.
pomozno -/
theorem k3 : Dvakrat (fun x : ℝ => x ^ 3) (fun x => 3 * x ^ 2) (fun x => 6 * x) :=
  ⟨fun x => (hasDerivAt_pow 3 x).congr_deriv (by norm_num), fun x => ((hasDerivAt_pow 2 x).const_mul 3).congr_deriv (by push_cast; ring)⟩
/-- Pomožno: predznak 6x levo in desno od 0 ter njegova menjava v 0.
pomozno -/
theorem k3_p : (∀ x ∈ interior (Ici (0:ℝ)), 0 < (fun x : ℝ => 6 * x) x) ∧
    (∀ x ∈ interior (Iic (0:ℝ)), (fun x : ℝ => 6 * x) x < 0) ∧ MinusPlus (fun x : ℝ => 6 * x) 0 := by
  rw [interior_Ici, interior_Iic]; exact ⟨fun x (hx : 0 < x) => by beta_reduce; linarith, fun x (hx : x < 0) => by beta_reduce; linarith, 1, one_pos,
    fun x hx => by beta_reduce; linarith [hx.2], fun x hx => by beta_reduce; linarith [hx.1]⟩
/-- Pomožno: x⁴ (f'' = 12x²) in −x⁴ (f'' = −12x²) na ℝ.
pomozno -/
theorem k4 : Dvakrat (fun x : ℝ => x ^ 4) (fun x => 4 * x ^ 3) (fun x => 12 * x ^ 2) ∧
    Dvakrat (fun x : ℝ => -x ^ 4) (fun x => -4 * x ^ 3) (fun x => -12 * x ^ 2) :=
  ⟨⟨fun x => (hasDerivAt_pow 4 x).congr_deriv (by norm_num), fun x => ((hasDerivAt_pow 3 x).const_mul 4).congr_deriv (by push_cast; ring)⟩,
    fun x => (hasDerivAt_pow 4 x).neg.congr_deriv (by push_cast; ring),
    fun x => ((hasDerivAt_pow 3 x).const_mul (-4)).congr_deriv (by push_cast; ring)⟩
/-- Pomožno: x³ − 3x (f'' = 6x) na ℝ.
pomozno -/
theorem k3m : Dvakrat (fun x : ℝ => x ^ 3 - 3 * x) (fun x => 3 * x ^ 2 - 3) (fun x => 6 * x) :=
  ⟨fun x => ((hasDerivAt_pow 3 x).sub ((hasDerivAt_id' x).const_mul 3)).congr_deriv (by push_cast; ring),
    fun x => (((hasDerivAt_pow 2 x).const_mul 3).sub_const 3).congr_deriv (by push_cast; ring)⟩
/-- Pomožno: če je g > 0 povsod razen morda v 0, g v 0 ne zamenja predznaka.
pomozno -/
theorem brez_menjave {g : ℝ → ℝ} (h : ∀ x, x ≠ 0 → 0 < g x) : ¬ ZamenjaPredznak g 0 := by
  rintro (⟨δ, hδ, l, _⟩ | ⟨δ, hδ, _, r⟩)
  · exact lt_asymm (l (-δ / 2) ⟨by linarith, by linarith⟩) (h _ (by linarith))
  · exact lt_asymm (r (δ / 2) ⟨by linarith, by linarith⟩) (h _ (by linarith))

/-! ## Razlaga, 1–5: splošna pravila -/
/-- Razlaga 1, Povzetek in Ponovitev: drugi odvod (`iteratedDeriv 2`) je odvod prvega odvoda.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#drugi-odvod-zapis
besedilo: »$f''(x) = \bigl(f'(x)\bigr)'$« -/
theorem drugi_odvod_zapis (f : ℝ → ℝ) (x : ℝ) : iteratedDeriv 2 f x = deriv (deriv f) x ∧ iteratedDeriv 1 f x = deriv f x := by
  rw [iteratedDeriv_succ, iteratedDeriv_one]; exact ⟨rfl, rfl⟩
/-- Razlaga 2, tabela: (x²)'' = 2 > 0, graf je nad vsako svojo tangento.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#tabela-kvadrat
besedilo: »| $x^2$ | $2 > 0$ | nad |« -/
theorem tabela_kvadrat : (∀ x : ℝ, deriv^[2] (fun x : ℝ => x ^ 2) x = 2) ∧ (2:ℝ) > 0 ∧ NadTangentami (fun x : ℝ => x ^ 2) univ :=
  ⟨fun x => by rw [drugi kv.1], two_pos, (poz kv.1 convex_univ kv_p.1).2.2⟩
/-- Razlaga 2, tabela: (−x²)'' = −2 < 0, graf je pod vsako svojo tangento.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#tabela-minus-kvadrat
besedilo: »| $-x^2$ | $-2 < 0$ | pod |« -/
theorem tabela_minus_kvadrat : (∀ x : ℝ, deriv^[2] (fun x : ℝ => -x ^ 2) x = -2) ∧ (-2:ℝ) < 0 ∧ PodTangentami (fun x : ℝ => -x ^ 2) univ :=
  ⟨fun x => by rw [drugi kv.2], by norm_num, (neg kv.2 convex_univ kv_p.2).2.2⟩
/-- Razlaga 2, tabela: (x³)'' = 6x, graf je levo od 0 pod tangentami, desno nad njimi.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#tabela-kub
besedilo: »| $x^3$ | $6x$ | pod, nato nad |« -/
theorem tabela_kub : (∀ x : ℝ, deriv^[2] (fun x : ℝ => x ^ 3) x = 6 * x) ∧
    PodTangentami (fun x : ℝ => x ^ 3) (Iic 0) ∧ NadTangentami (fun x : ℝ => x ^ 3) (Ici 0) :=
  ⟨fun x => by rw [drugi k3], (neg k3 (convex_Iic 0) k3_p.2.1).2.2, (poz k3 (convex_Ici 0) k3_p.1).2.2⟩
/-- Razlaga 2: kjer je f'' > 0, f' narašča in graf je nad tangentami; kjer je g'' < 0, je graf g pod njimi.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#zakaj-nad
besedilo: »Kjer je $f''$ pozitiven, leži graf nad tangentami. Kjer je negativen, leži pod njimi. Zakaj? Pri $f'' > 0$ odvod $f'$ narašča, nakloni tangent se z večanjem $x$ večajo in graf se upogiba navzgor, stran od tangente.« -/
theorem zakaj_nad {f f₁ f₂ g g₁ g₂ : ℝ → ℝ} {D : Set ℝ} (hf : Dvakrat f f₁ f₂) (hg : Dvakrat g g₁ g₂)
    (hD : Convex ℝ D) (hp : ∀ x ∈ interior D, 0 < f₂ x) (hn : ∀ x ∈ interior D, g₂ x < 0) :
    StrictMonoOn f₁ D ∧ NadTangentami f D ∧ PodTangentami g D :=
  ⟨(poz hf hD hp).1, (poz hf hD hp).2.2, (neg hg hD hn).2.2⟩
example := zakaj_nad kv.1 kv.2 convex_univ kv_p.1 kv_p.2

/-! ## Razlaga, 1–3: primeri -/
/-- Razlaga 1: prvi odvod (odvod funkcije), kot je zapisan v lekciji.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#kub-d1
besedilo: »Za $f(x) = x^3$ je $f'(x) = 3x^2$« -/
theorem kub_d1 (x : ℝ) : HasDerivAt (fun x : ℝ => x ^ 3) (3 * x ^ 2) x :=
  (hasDerivAt_pow 3 x).congr_deriv (by norm_num)
/-- Razlaga 1: drugi odvod (odvod prvega odvoda), kot je zapisan v lekciji.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#kub-d2
besedilo: »Za $f(x) = x^3$ je $f'(x) = 3x^2$ in $f''(x) = 6x$.« -/
theorem kub_d2 (x : ℝ) : HasDerivAt (fun x : ℝ => 3 * x ^ 2) (6 * x) x :=
  ((hasDerivAt_pow 2 x).const_mul 3).congr_deriv (by push_cast; ring)
/-- Razlaga 1 in 2 (tabela): (x³)' = 3x², (x³)'' = 6x; (x²)'' = 2 > 0, (−x²)'' = −2 < 0.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#tabela
besedilo: »| $x^2$ | $2 > 0$ | nad | | $-x^2$ | $-2 < 0$ | pod | | $x^3$ | $6x$ | pod, nato nad |« -/
theorem tabela (x : ℝ) :
    deriv^[2] (fun x : ℝ => x ^ 3) x = 6 * x ∧ deriv^[2] (fun x : ℝ => x ^ 2) x = 2 ∧
    deriv^[2] (fun x : ℝ => -x ^ 2) x = -2 := by
  refine ⟨drugi_odvod kub_d1 kub_d2 x, drugi_odvod (f₁ := fun x => 2 * x) (f₂ := fun _ => 2)
    (fun x => (hasDerivAt_pow 2 x).congr_deriv (by norm_num))
    (fun x => ((hasDerivAt_id' x).const_mul 2).congr_deriv (by ring)) x,
    drugi_odvod (f₁ := fun x => -(2 * x)) (f₂ := fun _ => -2)
    (fun x => (hasDerivAt_pow 2 x).neg.congr_deriv (by norm_num))
    (fun x => ((hasDerivAt_id' x).const_mul 2).neg.congr_deriv (by ring)) x⟩
/-- Razlaga 3, Premisli: (ln x)' = 1/x, (1/x)' = −1/x² < 0 za x > 0; ln narašča in je konkavna.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#ln-konkavna
besedilo: »Konkavna. $g'(x) = \frac{1}{x}$ in $g''(x) = -\frac{1}{x^2} < 0$ za vsak $x > 0$. Naraščanje določa predznak **prvega** odvoda, ukrivljenost pa predznak **drugega**. Graf $\ln x$ se dviga vse počasneje, zato leži pod tangentami.« -/
theorem ln_konkavna (x : ℝ) (hx : 0 < x) :
    HasDerivAt log (1 / x) x ∧ HasDerivAt (fun x : ℝ => 1 / x) (-1 / x ^ 2) x ∧ -1 / x ^ 2 < 0 ∧
    StrictMonoOn log (Ioi 0) ∧ StrictConcaveOn ℝ (Ioi 0) log := by
  refine ⟨by rw [one_div]; exact hasDerivAt_log hx.ne', ?_, by
    apply div_neg_of_neg_of_pos (by norm_num) (by positivity), strictMonoOn_log, strictConcaveOn_log_Ioi⟩
  exact ((hasDerivAt_const x (1:ℝ)).div (hasDerivAt_id' x) hx.ne').congr_deriv (by ring)
/-- Razlaga 3, Premisli: ln x ves čas (na x > 0) narašča.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#ln-narasca
besedilo: »Funkcija $g(x) = \ln x$ ves čas narašča.« -/
theorem ln_narasca : StrictMonoOn (fun x : ℝ => log x) (Ioi 0) ∧ ∀ x : Ioi (0:ℝ), 0 < deriv log x :=
  ⟨strictMonoOn_log, fun x => by rw [Real.deriv_log]; exact inv_pos.mpr x.2⟩

/-! ## Razlaga, 4: prevoj na grafu x³ − 3x -/
/-- Razlaga 4: prvi odvod (odvod funkcije), kot je zapisan v lekciji.
pomozno -/
theorem f_d1 (x : ℝ) : HasDerivAt (fun x : ℝ => x ^ 3 - 3 * x) (3 * x ^ 2 - 3) x :=
  ((hasDerivAt_pow 3 x).sub ((hasDerivAt_id' x).const_mul 3)).congr_deriv (by push_cast; ring)
/-- Razlaga 4, slika: premice y = 2 v (−1, 2), y = −2 v (1, −2) in y = −3x v (0, 0) so tangente na graf x³ − 3x (vrednost in odvod se ujemata).
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#slika-tangente
besedilo: »Na sliki je graf $f(x) = x^3 - 3x$ s tremi tangentami.« -/
theorem slika_tangente : (fun x : ℝ => x ^ 3 - 3 * x) (-1) = 2 ∧ HasDerivAt (fun x : ℝ => x ^ 3 - 3 * x) 0 (-1) ∧
    (fun x : ℝ => x ^ 3 - 3 * x) 1 = -2 ∧ HasDerivAt (fun x : ℝ => x ^ 3 - 3 * x) 0 1 ∧
    (fun x : ℝ => x ^ 3 - 3 * x) 0 = -3 * 0 ∧ HasDerivAt (fun x : ℝ => x ^ 3 - 3 * x) (-3) 0 :=
  ⟨by norm_num, (k3m.1 _).congr_deriv (by norm_num), by norm_num, (k3m.1 _).congr_deriv (by norm_num),
    by norm_num, (k3m.1 _).congr_deriv (by norm_num)⟩
/-- Razlaga 4: drugi odvod (odvod prvega odvoda), kot je zapisan v lekciji.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#f-d2
besedilo: »Tu je $f''(x) = 6x$.« -/
theorem f_d2 (x : ℝ) : HasDerivAt (fun x : ℝ => 3 * x ^ 2 - 3) (6 * x) x :=
  (((hasDerivAt_pow 2 x).const_mul 3).sub_const 3).congr_deriv (by push_cast; ring)
/-- Razlaga 4: za f(x) = x³ − 3x je f'' = 6x; levo od 0 je f konkavna in tangenta y = 2 v A(−1, 2) leži nad
grafom, desno konveksna in tangenta y = −2 v B(1, −2) pod grafom; tangenta y = −3x v P(0, 0) graf preseka
(f(x) − (−3x) = x³).
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#tri-tangente
besedilo: »Tu je $f''(x) = 6x$. Levo od $0$ je negativen (graf konkaven, tangenta v $A$ nad grafom), desno pozitiven (graf konveksen, tangenta v $B$ pod grafom). V $P(0, 0)$ zamenja predznak: to je prevoj.« -/
theorem tri_tangente :
    StrictConcaveOn ℝ (Iic 0) (fun x : ℝ => x ^ 3 - 3 * x) ∧
    StrictConvexOn ℝ (Ici 0) (fun x : ℝ => x ^ 3 - 3 * x) ∧
    (-1:ℝ) ^ 3 - 3 * (-1) = 2 ∧ (3:ℝ) * (-1) ^ 2 - 3 = 0 ∧ (∀ x : ℝ, x ≤ 0 → x ^ 3 - 3 * x ≤ 2) ∧
    (1:ℝ) ^ 3 - 3 * 1 = -2 ∧ (3:ℝ) * 1 ^ 2 - 3 = 0 ∧ (∀ x : ℝ, 0 ≤ x → -2 ≤ x ^ 3 - 3 * x) ∧
    (3:ℝ) * 0 ^ 2 - 3 = -3 ∧ (∀ x : ℝ, x < 0 → x ^ 3 - 3 * x < -3 * x) ∧
    (∀ x : ℝ, 0 < x → -3 * x < x ^ 3 - 3 * x) := by
  refine ⟨konkavna f_d1 f_d2 (convex_Iic 0) fun x hx => ?_,
    konveksna f_d1 f_d2 (convex_Ici 0) fun x hx => ?_, by norm_num, by norm_num,
    fun x hx => by nlinarith [sq_nonneg (x + 1)], by norm_num, by norm_num,
    fun x hx => by nlinarith [sq_nonneg (x - 1)], by norm_num,
    fun x hx => by nlinarith [pow_pos (neg_pos.mpr hx) 3], fun x hx => by nlinarith [pow_pos hx 3]⟩
  · rw [interior_Iic] at hx; have : x < 0 := hx; linarith
  · rw [interior_Ici] at hx; have : 0 < x := hx; linarith
/-- Predpostavke trditve `prevoj_potrebni_pogoj` so izpolnljive: x³ v 0 (f'' = 6x zamenja predznak),
in f''(0) = 0.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#prevoj-x3
besedilo: »Pri $x^3$ se predznak zamenja iz $-$ v $+$: v $(0, 0)$ je prevoj.« -/
theorem prevoj_x3 :
    (∀ x ∈ Ioo ((0:ℝ) - 1) (0 + 1), DifferentiableAt ℝ (deriv (fun x : ℝ => x ^ 3)) x) ∧
    (∀ x ∈ Ioo ((0:ℝ) - 1) 0, deriv (deriv (fun x : ℝ => x ^ 3)) x < 0) ∧
    (∀ x ∈ Ioo (0:ℝ) (0 + 1), 0 < deriv (deriv (fun x : ℝ => x ^ 3)) x) ∧
    deriv (deriv (fun x : ℝ => x ^ 3)) 0 = 0 := by
  have e : deriv (fun x : ℝ => x ^ 3) = fun x => 3 * x ^ 2 := funext fun x => (kub_d1 x).deriv
  have e2 : ∀ x, deriv (deriv (fun x : ℝ => x ^ 3)) x = 6 * x := fun x => by rw [e]; exact (kub_d2 x).deriv
  refine ⟨fun x _ => by rw [e]; exact (kub_d2 x).differentiableAt, fun x hx => ?_, fun x hx => ?_,
    by rw [e2]; ring⟩
  · rw [e2]; linarith [hx.2]
  · rw [e2]; linarith [hx.1]
/-- Razlaga 4, Premisli: (x⁴)'' = 12x² in v 0 je 0.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#x4-nicla
besedilo: »Za $f(x) = x^4$ je $f''(x) = 12x^2$ in $f''(0) = 0$.« -/
theorem x4_nicla : (∀ x : ℝ, deriv^[2] (fun x : ℝ => x ^ 4) x = 12 * x ^ 2) ∧ deriv^[2] (fun x : ℝ => x ^ 4) 0 = 0 := by
  rw [drugi k4.1]; exact ⟨fun _ => rfl, by norm_num⟩
/-- Razlaga 5: ob prevoju f' na eni strani narašča, na drugi pada, zato ima v x₀ ekstrem.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#prevoj-ekstrem-odvoda
besedilo: »V prevoju $f''$ zamenja predznak, zato $f'$ na eni strani narašča, na drugi pada. Naklon tangente je tam največji ali najmanjši v okolici: $f'$ ima ekstrem.« -/
theorem prevoj_ekstrem_odvoda {f f₁ : ℝ → ℝ} {x₀ : ℝ} (h : ∀ x, HasDerivAt f (f₁ x) x) (hp : Prevoj f x₀) :
    (∃ δ > 0, (AntitoneOn f₁ (Icc (x₀ - δ) x₀) ∧ MonotoneOn f₁ (Icc x₀ (x₀ + δ))) ∨
      (MonotoneOn f₁ (Icc (x₀ - δ) x₀) ∧ AntitoneOn f₁ (Icc x₀ (x₀ + δ)))) ∧ IsLocalExtr f₁ x₀ :=
  ⟨odvod_ob_prevoju h hp, ekstrem_odvoda h hp⟩
example := prevoj_ekstrem_odvoda k3.1 (prevoj_iz k3 (.inl k3_p.2.2))
/-- Razlaga 4, Premisli, Pogoste napake 1 in Preveri se 3: za x⁴ je f'' = 12x², f''(0) = 0, a f'' > 0 na
obeh straneh 0; x⁴ je konveksna povsod in ima v 0 minimum, prevoja ni.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#x4-brez-prevoja
besedilo: »Nima. $12x^2 > 0$ na obeh straneh ničle, zato je $x^4$ konveksna povsod in v $(0, 0)$ ima minimum. Pogoj $f''(x_0) = 0$ je **potreben, ni pa zadosten**: odločilna je menjava predznaka.« -/
theorem x4_brez_prevoja :
    (∀ x : ℝ, deriv^[2] (fun x : ℝ => x ^ 4) x = 12 * x ^ 2) ∧ (12:ℝ) * 0 ^ 2 = 0 ∧
    (∀ x : ℝ, x ≠ 0 → 0 < 12 * x ^ 2) ∧ StrictConvexOn ℝ univ (fun x : ℝ => x ^ 4) ∧
    IsLocalMin (fun x : ℝ => x ^ 4) 0 := by
  refine ⟨fun x => drugi_odvod (f₁ := fun x => 4 * x ^ 3) (f₂ := fun x => 12 * x ^ 2)
    (fun x => (hasDerivAt_pow 4 x).congr_deriv (by norm_num))
    (fun x => ((hasDerivAt_pow 3 x).const_mul 4).congr_deriv (by push_cast; ring)) x, by norm_num,
    fun x hx => by positivity, Even.strictConvexOn_pow (by decide) (by norm_num), ?_⟩
  exact Filter.Eventually.of_forall fun x => by show (0:ℝ) ^ 4 ≤ x ^ 4; rw [zero_pow (by norm_num)]; positivity

/-! ## Razlaga, 6: f''(a) = 0 ne odloči -/
/-- Razlaga 6 in Pogoste napake 5: pri x⁴, −x⁴ in x³ je v 0 f' = 0 in f'' = 0, v 0 pa je po vrsti
minimum, maksimum in nobenega ekstrema.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#test-ne-odloci
besedilo: »$f'(a) = 0$ in $f''(a) = 0$: drugi odvod ne odloči. Pri $x^4$, $-x^4$ in $x^3$ je v $0$ po vrsti minimum, maksimum in nobenega ekstrema. Vrni se k predznaku $f'$.« -/
theorem test_ne_odloci :
    IsLocalMin (fun x : ℝ => x ^ 4) 0 ∧ IsLocalMax (fun x : ℝ => -x ^ 4) 0 ∧
    ¬ IsLocalMin (fun x : ℝ => x ^ 3) 0 ∧ ¬ IsLocalMax (fun x : ℝ => x ^ 3) 0 ∧
    (4:ℝ) * 0 ^ 3 = 0 ∧ (12:ℝ) * 0 ^ 2 = 0 ∧ (3:ℝ) * 0 ^ 2 = 0 ∧ (6:ℝ) * 0 = 0 := by
  have hm : StrictMono (fun x : ℝ => x ^ 3) := Odd.strictMono_pow (by decide)
  refine ⟨x4_brez_prevoja.2.2.2.2, Filter.Eventually.of_forall fun x => ?_, fun h => ?_, fun h => ?_,
    by norm_num, by norm_num, by norm_num, by norm_num⟩
  · simp only; have : 0 ≤ x ^ 4 := by positivity
    linarith
  · obtain ⟨x, hx, hx0⟩ := (h.filter_mono (nhdsWithin_le_nhds (s := Iio 0))).and
      self_mem_nhdsWithin |>.exists
    exact absurd (hm (show x < (0:ℝ) from hx0)) (not_lt.mpr hx)
  · obtain ⟨x, hx, hx0⟩ := (h.filter_mono (nhdsWithin_le_nhds (s := Ioi 0))).and
      self_mem_nhdsWithin |>.exists
    exact absurd (hm (show (0:ℝ) < x from hx0)) (not_lt.mpr hx)
/-- Razlaga 7 (simulacija): f'(x) = 3x² − 3 ima pri x = 0 najmanjšo vrednost −3.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#odvod-najmanjsi
besedilo: »Vrednost $f'$ najprej pada, pri $x_0 = 0$ doseže najmanjšo vrednost $-3$, nato spet raste.« -/
theorem odvod_najmanjsi (x : ℝ) : (3:ℝ) * 0 ^ 2 - 3 = -3 ∧ -3 ≤ 3 * x ^ 2 - 3 := by
  constructor
  · norm_num
  · nlinarith [sq_nonneg x]

/-! ## Povzetek in Ponovitev -/
/-- Povzetek, tabela: f'' > 0 ⇒ konveksna.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#povzetek-konveksna
besedilo: »| $> 0$ | konveksna | $\cup$ |« -/
theorem povzetek_konveksna {f : ℝ → ℝ} {D : Set ℝ} (hc : Continuous f) (hD : Convex ℝ D)
    (hp : ∀ x ∈ interior D, 0 < deriv^[2] f x) : StrictConvexOn ℝ D f :=
  strictConvexOn_of_deriv2_pos hD hc.continuousOn hp
example := povzetek_konveksna (f := fun x : ℝ => x ^ 2) (by fun_prop) convex_univ
  (by rw [drugi kv.1]; exact kv_p.1)
/-- Povzetek, tabela: f'' < 0 ⇒ konkavna.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#povzetek-konkavna
besedilo: »| $< 0$ | konkavna | $\cap$ |« -/
theorem povzetek_konkavna {f : ℝ → ℝ} {D : Set ℝ} (hc : Continuous f) (hD : Convex ℝ D)
    (hn : ∀ x ∈ interior D, deriv^[2] f x < 0) : StrictConcaveOn ℝ D f :=
  strictConcaveOn_of_deriv2_neg hD hc.continuousOn hn
example := povzetek_konkavna (f := fun x : ℝ => -x ^ 2) (by fun_prop) convex_univ
  (by rw [drugi kv.2]; exact kv_p.2)
/-- Povzetek: ob prevoju f'' zamenja predznak (na eni strani ≤ 0, na drugi ≥ 0), v x₀ je 0, tangenta pa preseka graf (razlika graf − tangenta strogo zamenja predznak).
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#povzetek-prevoj
besedilo: »V prevoju $f''$ zamenja predznak in tangenta preseka graf.« -/
theorem povzetek_prevoj {f f₁ f₂ : ℝ → ℝ} {x₀ : ℝ} (h : Dvakrat f f₁ f₂) (hp : Prevoj f x₀) :
    (∃ δ > 0, ((∀ x ∈ Ioo (x₀ - δ) x₀, f₂ x ≤ 0) ∧ ∀ x ∈ Ioo x₀ (x₀ + δ), 0 ≤ f₂ x) ∨
      ((∀ x ∈ Ioo (x₀ - δ) x₀, 0 ≤ f₂ x) ∧ ∀ x ∈ Ioo x₀ (x₀ + δ), f₂ x ≤ 0)) ∧ f₂ x₀ = 0 ∧
    ZamenjaPredznak (fun x => f x - (f x₀ + f₁ x₀ * (x - x₀))) x₀ := by
  refine ⟨?_, nicla h.1 (h.2 x₀) hp, preseka (h.1 x₀) hp⟩
  have np : ∀ {a b x : ℝ}, AntitoneOn f₁ (Icc a b) → x ∈ Ioo a b → f₂ x ≤ 0 := fun hm hx => by
    linarith [nenegativen hm.neg hx (h.2 _).neg]
  obtain ⟨δ, hδ, ⟨a, b⟩ | ⟨a, b⟩⟩ := odvod_ob_prevoju h.1 hp
  · exact ⟨δ, hδ, .inl ⟨fun x hx => np a hx, fun x hx => nenegativen b hx (h.2 x)⟩⟩
  · exact ⟨δ, hδ, .inr ⟨fun x hx => nenegativen a hx (h.2 x), fun x hx => np b hx⟩⟩
example := povzetek_prevoj k3 (prevoj_iz k3 (.inl k3_p.2.2))
/-- Povzetek: f''(x₀) = 0 je za prevoj potreben, ne pa zadosten: x⁴ ima f''(0) = 0, prevoja v 0 pa ni.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#potreben-pogoj
besedilo: »$f''(x_0) = 0$ je le **potreben** pogoj: pri $x^4$ v $0$ prevoja ni.« -/
theorem potreben_pogoj {f f₁ : ℝ → ℝ} {x₀ c : ℝ} (h : ∀ x, HasDerivAt f (f₁ x) x) (hc : HasDerivAt f₁ c x₀) (hp : Prevoj f x₀) :
    c = 0 ∧ deriv^[2] (fun x : ℝ => x ^ 4) 0 = 0 ∧ ¬ Prevoj (fun x : ℝ => x ^ 4) 0 :=
  ⟨nicla h hc hp, x4_nicla.2, brez_prevoja x4_brez_prevoja.2.2.2.1 0⟩
example := potreben_pogoj k3.1 (k3.2 0) (prevoj_iz k3 (.inl k3_p.2.2))
/-- Povzetek, test ekstrema: pri f'(a) = 0 in f''(a) < 0 je v a lokalni maksimum.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#povzetek-maksimum
besedilo: »| $< 0$ | maksimum |« -/
theorem povzetek_maksimum {f : ℝ → ℝ} {a : ℝ} (hc : ContinuousAt f a) (ha : deriv f a = 0)
    (hn : deriv^[2] f a < 0) : IsLocalMax f a := isLocalMax_of_deriv_deriv_neg hn ha hc
example := povzetek_maksimum (f := fun x : ℝ => -x ^ 2) (a := 0) (by fun_prop)
  (by rw [prvi kv.2]; norm_num) (by rw [drugi kv.2]; norm_num)
/-- Povzetek, test ekstrema: pri f'(0) = 0 in f''(0) = 0 so možni minimum (x⁴), maksimum (−x⁴) in nič od tega (x³), zato test ne odloči.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#povzetek-ne-odloci
besedilo: »| $= 0$ | ne odloči |« -/
theorem povzetek_ne_odloci : (deriv (fun x : ℝ => x ^ 4) 0 = 0 ∧ deriv^[2] (fun x : ℝ => x ^ 4) 0 = 0 ∧ IsLocalMin (fun x : ℝ => x ^ 4) 0) ∧
    (deriv (fun x : ℝ => -x ^ 4) 0 = 0 ∧ deriv^[2] (fun x : ℝ => -x ^ 4) 0 = 0 ∧ IsLocalMax (fun x : ℝ => -x ^ 4) 0) ∧
    (deriv (fun x : ℝ => x ^ 3) 0 = 0 ∧ deriv^[2] (fun x : ℝ => x ^ 3) 0 = 0 ∧ ¬ IsLocalExtr (fun x : ℝ => x ^ 3) 0) := by
  rw [drugi k4.1, drugi k4.2, drugi k3, prvi k4.1, prvi k4.2, prvi k3]; obtain ⟨a, b, c, d, -⟩ := test_ne_odloci
  exact ⟨⟨by norm_num, by norm_num, a⟩, ⟨by norm_num, by norm_num, b⟩, by norm_num, by norm_num, fun e => e.elim c d⟩
/-- Ponovitev: f'' > 0 ⇒ konveksna, g'' < 0 ⇒ konkavna.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#ponovitev-oblika
besedilo: »$f'' > 0$: konveksna ($\cup$); $f'' < 0$: konkavna ($\cap$)« -/
theorem ponovitev_oblika {f f₁ f₂ g g₁ g₂ : ℝ → ℝ} {D : Set ℝ} (hf : Dvakrat f f₁ f₂)
    (hg : Dvakrat g g₁ g₂) (hD : Convex ℝ D) (hp : ∀ x ∈ interior D, 0 < f₂ x)
    (hn : ∀ x ∈ interior D, g₂ x < 0) : StrictConvexOn ℝ D f ∧ StrictConcaveOn ℝ D g :=
  ⟨(poz hf hD hp).2.1, (neg hg hD hn).2.1⟩
example := ponovitev_oblika kv.1 kv.2 convex_univ kv_p.1 kv_p.2
/-- Ponovitev: če f'' v x₀ zamenja predznak, je tam f''(x₀) = 0 in (x₀, f(x₀)) je prevoj.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#ponovitev-prevoj
besedilo: »Prevoj: $f''(x_0) = 0$ in $f''$ zamenja predznak« -/
theorem ponovitev_prevoj {f f₁ f₂ : ℝ → ℝ} {x₀ : ℝ} (h : Dvakrat f f₁ f₂) (hs : ZamenjaPredznak f₂ x₀) : Prevoj f x₀ ∧ f₂ x₀ = 0 :=
  ⟨prevoj_iz h hs, nicla h.1 (h.2 x₀) (prevoj_iz h hs)⟩
example := ponovitev_prevoj k3 (.inl k3_p.2.2)
/-- Ponovitev: f'(a) = 0 in f''(a) > 0 ⇒ lokalni minimum.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#ponovitev-minimum
besedilo: »$f'(a) = 0$ in $f''(a) > 0$: minimum« -/
theorem ponovitev_minimum {f : ℝ → ℝ} {a : ℝ} (hc : ContinuousAt f a) (ha : deriv f a = 0)
    (hp : 0 < deriv^[2] f a) : IsLocalMin f a := isLocalMin_of_deriv_deriv_pos hp ha hc
example := ponovitev_minimum (f := fun x : ℝ => x ^ 2) (a := 0) (by fun_prop)
  (by rw [prvi kv.1]; norm_num) (by rw [drugi kv.1]; norm_num)
/-- Ponovitev: f'(a) = 0 in f''(a) < 0 ⇒ lokalni maksimum.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#ponovitev-maksimum
besedilo: »$f'(a) = 0$ in $f''(a) < 0$: maksimum« -/
theorem ponovitev_maksimum {f f₁ f₂ : ℝ → ℝ} {a : ℝ} (h : Dvakrat f f₁ f₂) (ha : f₁ a = 0)
    (hn : f₂ a < 0) : IsLocalMax f a := test_maksimum h.1 h.2 ha hn
example := ponovitev_maksimum (a := 0) kv.2 (by norm_num) (by norm_num)
/-- Pazi na: v prevoju je f''(x₀) = 0, f'(x₀) pa ne nujno: x³ − 3x ima v 0 prevoj, f'(0) = −3; v 1 je f'(1) = 0, prevoja pa ni.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#pazi-nicla
besedilo: »Za prevoj rešiš $f''(x) = 0$, ne $f'(x) = 0$.« -/
theorem pazi_nicla {f f₁ f₂ : ℝ → ℝ} {x₀ : ℝ} (h : Dvakrat f f₁ f₂) (hp : Prevoj f x₀) :
    f₂ x₀ = 0 ∧ Prevoj (fun x : ℝ => x ^ 3 - 3 * x) 0 ∧ deriv (fun x : ℝ => x ^ 3 - 3 * x) 0 = -3 ∧
    deriv (fun x : ℝ => x ^ 3 - 3 * x) 1 = 0 ∧ ¬ Prevoj (fun x : ℝ => x ^ 3 - 3 * x) 1 := by
  rw [prvi k3m]
  exact ⟨nicla h.1 (h.2 x₀) hp, prevoj_iz k3m (.inl k3_p.2.2), by norm_num, by norm_num, fun q => absurd (nicla k3m.1 (k3m.2 1) q) (by norm_num)⟩
example := pazi_nicla k3 (prevoj_iz k3 (.inl k3_p.2.2))

/-! ## Rešeni primeri -/
/-- Primer 1: prvi odvod (odvod funkcije), kot je zapisan v lekciji.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#p1-d1
besedilo: »Prvi odvod: $f'(x) = 3x^2 - 6x$.« -/
theorem p1_d1 (x : ℝ) : HasDerivAt (fun x : ℝ => x ^ 3 - 3 * x ^ 2 + 2) (3 * x ^ 2 - 6 * x) x :=
  (((hasDerivAt_pow 3 x).sub ((hasDerivAt_pow 2 x).const_mul 3)).add_const 2).congr_deriv
    (by push_cast; ring)
/-- Primer 1: drugi odvod (odvod prvega odvoda), kot je zapisan v lekciji.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#p1-d2
besedilo: »Drugi odvod: $f''(x) = 6x - 6 = 6(x - 1)$.« -/
theorem p1_d2 (x : ℝ) : HasDerivAt (fun x : ℝ => 3 * x ^ 2 - 6 * x) (6 * x - 6) x :=
  (((hasDerivAt_pow 2 x).const_mul 3).sub ((hasDerivAt_id' x).const_mul 6)).congr_deriv
    (by push_cast; ring)
/-- Primer 1, obrazec: f'' > 0 na D ⇒ konveksna, f'' < 0 na E ⇒ konkavna, menjava predznaka v x₀ ⇒ prevoj.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#formula1
besedilo: »$f''(x) > 0$: konveksna; $f''(x) < 0$: konkavna; prevoj tam, kjer $f''$ zamenja predznak.« -/
theorem formula1 {f f₁ f₂ : ℝ → ℝ} {D E : Set ℝ} {x₀ : ℝ} (h : Dvakrat f f₁ f₂) (hD : Convex ℝ D)
    (hE : Convex ℝ E) (hp : ∀ x ∈ interior D, 0 < f₂ x) (hn : ∀ x ∈ interior E, f₂ x < 0)
    (hs : ZamenjaPredznak f₂ x₀) : StrictConvexOn ℝ D f ∧ StrictConcaveOn ℝ E f ∧ Prevoj f x₀ :=
  ⟨(poz h hD hp).2.1, (neg h hE hn).2.1, prevoj_iz h hs⟩
example := formula1 k3 (convex_Ici 0) (convex_Iic 0) k3_p.1 k3_p.2.1 (.inl k3_p.2.2)
/-- Primer 1, korak 3: f''(x) = 0 natanko pri x = 1 in prevoj je natanko tam.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#primer1-kandidatka
besedilo: »Rešimo enačbo $6x - 6 = 0$: $x = 1$, edina kandidatka za prevoj.« -/
theorem primer1_kandidatka (x : ℝ) : (6 * x - 6 = 0 ↔ x = 1) ∧ (deriv^[2] F1 x = 0 ↔ x = 1) ∧ (Prevoj F1 x ↔ x = 1) := by
  have e : 6 * x - 6 = 0 ↔ x = 1 := ⟨fun h => by linarith, fun h => by subst h; norm_num⟩
  refine ⟨e, by rw [drugi ⟨p1_d1, p1_d2⟩]; exact e, fun h => e.1 (nicla p1_d1 (p1_d2 x) h), ?_⟩
  rintro rfl
  exact prevoj_iz ⟨p1_d1, p1_d2⟩ (.inl ⟨1, one_pos, fun x hx => by beta_reduce; linarith [hx.2], fun x hx => by beta_reduce; linarith [hx.1]⟩)
/-- Primer 1, korak 4: f''(0) = −6 < 0, f''(2) = 6 > 0; f'' v 1 zamenja predznak.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#primer1-predznak
besedilo: »Predznak preverimo na vsaki strani: $f''(0) = -6 < 0$, $f''(2) = 6 > 0$. Predznak se zamenja.« -/
theorem primer1_predznak : deriv^[2] F1 0 = -6 ∧ (-6:ℝ) < 0 ∧ deriv^[2] F1 2 = 6 ∧ (6:ℝ) > 0 ∧ ZamenjaPredznak (deriv^[2] F1) 1 := by
  rw [drugi ⟨p1_d1, p1_d2⟩]; exact ⟨by norm_num, by norm_num, by norm_num, by norm_num,
    .inl ⟨1, one_pos, fun x hx => by beta_reduce; linarith [hx.2], fun x hx => by beta_reduce; linarith [hx.1]⟩⟩
/-- Primer 1, korak 5: ordinata prevoja f(1) = 1 − 3 + 2 = 0.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#primer1-ordinata
besedilo: »Ordinata prevoja: $f(1) = 1 - 3 + 2 = 0$.« -/
theorem primer1_ordinata : F1 1 = 1 - 3 + 2 ∧ (1:ℝ) - 3 + 2 = 0 ∧ Prevoj F1 1 :=
  ⟨by norm_num, by norm_num, (primer1_kandidatka 1).2.2.2 rfl⟩
/-- Primer 1: f' = 3x² − 6x, f'' = 6x − 6 = 6(x − 1); 6x − 6 = 0 ⇔ x = 1; f''(0) = −6 < 0, f''(2) = 6 > 0;
f(1) = 1 − 3 + 2 = 0; f je konkavna na (−∞, 1), konveksna na (1, ∞), prevoj T(1, 0).
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#primer1
besedilo: »Odgovor: $f$ je konkavna na $(-\infty, 1)$, konveksna na $(1, \infty)$, prevoj je $T(1, 0)$.« -/
theorem primer1 (x : ℝ) :
    6 * x - 6 = 6 * (x - 1) ∧ (6 * x - 6 = 0 ↔ x = 1) ∧ (6:ℝ) * 0 - 6 = -6 ∧ (6:ℝ) * 2 - 6 = 6 ∧
    (1:ℝ) ^ 3 - 3 * 1 ^ 2 + 2 = 1 - 3 + 2 ∧ (1:ℝ) - 3 + 2 = 0 ∧
    StrictConcaveOn ℝ (Iio 1) (fun x : ℝ => x ^ 3 - 3 * x ^ 2 + 2) ∧
    StrictConvexOn ℝ (Ioi 1) (fun x : ℝ => x ^ 3 - 3 * x ^ 2 + 2) := by
  refine ⟨by ring, ⟨fun h => by linarith, fun h => by subst h; norm_num⟩, by norm_num, by norm_num,
    by norm_num, by norm_num, konkavna p1_d1 p1_d2 (convex_Iio 1) fun y hy => ?_,
    konveksna p1_d1 p1_d2 (convex_Ioi 1) fun y hy => ?_⟩
  · rw [interior_Iio] at hy; have : y < 1 := hy; linarith
  · rw [interior_Ioi] at hy; have : 1 < y := hy; linarith
/-- Primer 2: prvi odvod (odvod funkcije), kot je zapisan v lekciji.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#p2-d1
besedilo: »$f'(x) = 4x^3 - 12x = 4x(x^2 - 3)$« -/
theorem p2_d1 (x : ℝ) : HasDerivAt (fun x : ℝ => x ^ 4 - 6 * x ^ 2) (4 * x ^ 3 - 12 * x) x :=
  ((hasDerivAt_pow 4 x).sub ((hasDerivAt_pow 2 x).const_mul 6)).congr_deriv (by push_cast; ring)
/-- Primer 2: drugi odvod (odvod prvega odvoda), kot je zapisan v lekciji.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#p2-d2
besedilo: »$f''(x) = 12x^2 - 12 = 12(x - 1)(x + 1)$« -/
theorem p2_d2 (x : ℝ) : HasDerivAt (fun x : ℝ => 4 * x ^ 3 - 12 * x) (12 * x ^ 2 - 12) x :=
  (((hasDerivAt_pow 3 x).const_mul 4).sub ((hasDerivAt_id' x).const_mul 12)).congr_deriv
    (by push_cast; ring)
/-- Primer 2, obrazec: menjava predznaka f'' da prevoj; f' = 0 in f'' > 0 (v a) minimum, f' = 0 in f'' < 0 (v b) maksimum.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#formula2
besedilo: »Prevoj: $f''$ zamenja predznak. Ekstrem: $f'(a) = 0$ in $f''(a) > 0$ (minimum) ali $f''(a) < 0$ (maksimum).« -/
theorem formula2 {f f₁ f₂ : ℝ → ℝ} {x₀ a b : ℝ} (h : Dvakrat f f₁ f₂) (hs : ZamenjaPredznak f₂ x₀)
    (ha : f₁ a = 0) (hp : 0 < f₂ a) (hb : f₁ b = 0) (hn : f₂ b < 0) : Prevoj f x₀ ∧ IsLocalMin f a ∧ IsLocalMax f b :=
  ⟨prevoj_iz h hs, test_minimum h.1 h.2 ha hp, test_maksimum h.1 h.2 hb hn⟩
example := formula2 (x₀ := 0) (a := 1) (b := -1) k3m (.inl k3_p.2.2) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)
/-- Pomožno: 12x² − 12 zamenja predznak v −1 in v 1.
pomozno -/
theorem p2_z : PlusMinus (fun x : ℝ => 12 * x ^ 2 - 12) (-1) ∧ MinusPlus (fun x : ℝ => 12 * x ^ 2 - 12) 1 := by
  refine ⟨⟨1, one_pos, fun x hx => ?_, fun x hx => ?_⟩, 1, one_pos, fun x hx => ?_, fun x hx => ?_⟩ <;>
    beta_reduce <;> nlinarith [hx.1, hx.2]
/-- Primer 2, korak 3: predznaki f''(−2) = 36, f''(0) = −12, f''(2) = 36; menjava v obeh ničlah.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#primer2-predznak
besedilo: »Predznak $f''$ po intervalih: $f''(-2) = 36 > 0$, $f''(0) = -12 < 0$, $f''(2) = 36 > 0$. Na vsaki ničli se zamenja.« -/
theorem primer2_predznak : deriv^[2] F2 (-2) = 36 ∧ (36:ℝ) > 0 ∧ deriv^[2] F2 0 = -12 ∧ (-12:ℝ) < 0 ∧ deriv^[2] F2 2 = 36 ∧
    ZamenjaPredznak (deriv^[2] F2) (-1) ∧ ZamenjaPredznak (deriv^[2] F2) 1 := by
  rw [drugi ⟨p2_d1, p2_d2⟩]; exact ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, .inr p2_z.1, .inl p2_z.2⟩
/-- Primer 2, korak 4: f(1) = 1 − 6 = −5 = f(−1), f je soda; v ±1 sta prevoja.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#primer2-ordinati
besedilo: »Ordinati: $f(1) = 1 - 6 = -5$ in enako $f(-1) = -5$, ker je funkcija soda.« -/
theorem primer2_ordinati : F2 1 = 1 - 6 ∧ (1:ℝ) - 6 = -5 ∧ F2 (-1) = -5 ∧ Function.Even F2 ∧ Prevoj F2 (-1) ∧ Prevoj F2 1 :=
  ⟨by norm_num, by norm_num, by norm_num, fun x => by ring, prevoj_iz ⟨p2_d1, p2_d2⟩ (.inr p2_z.1), prevoj_iz ⟨p2_d1, p2_d2⟩ (.inl p2_z.2)⟩
/-- Primer 2, koraki 1–4: f' = 4x³ − 12x = 4x(x² − 3), f'' = 12x² − 12 = 12(x − 1)(x + 1), ničli ±1,
f'' < 0 natanko na (−1, 1); f''(−2) = 36, f''(0) = −12, f''(2) = 36; f(±1) = 1 − 6 = −5.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#primer2-prevoja
besedilo: »$f'(x) = 4x^3 - 12x = 4x(x^2 - 3)$. 2. $f''(x) = 12x^2 - 12 = 12(x - 1)(x + 1)$, ničli sta $x = -1$ in $x = 1$. 3. Predznak $f''$ po intervalih: $f''(-2) = 36 > 0$, $f''(0) = -12 < 0$, $f''(2) = 36 > 0$. Na vsaki ničli se zamenja. 4. Ordinati: $f(1) = 1 - 6 = -5$ in enako $f(-1) = -5$, ker je funkcija soda.« -/
theorem primer2_prevoja (x : ℝ) :
    4 * x ^ 3 - 12 * x = 4 * x * (x ^ 2 - 3) ∧ 12 * x ^ 2 - 12 = 12 * (x - 1) * (x + 1) ∧
    (12 * x ^ 2 - 12 = 0 ↔ x = -1 ∨ x = 1) ∧ (12 * x ^ 2 - 12 < 0 ↔ -1 < x ∧ x < 1) ∧
    (12:ℝ) * (-2) ^ 2 - 12 = 36 ∧ (12:ℝ) * 0 ^ 2 - 12 = -12 ∧ (12:ℝ) * 2 ^ 2 - 12 = 36 ∧
    (1:ℝ) ^ 4 - 6 * 1 ^ 2 = 1 - 6 ∧ (1:ℝ) - 6 = -5 ∧ (-1:ℝ) ^ 4 - 6 * (-1) ^ 2 = -5 := by
  refine ⟨by ring, by ring, ⟨fun h => ?_, ?_⟩, ⟨fun h => ⟨by nlinarith, by nlinarith⟩,
    fun h => by nlinarith [h.1, h.2]⟩, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num⟩
  · have : (x - 1) * (x + 1) = 0 := by nlinarith
    rcases mul_eq_zero.mp this with h | h
    · right; linarith
    · left; linarith
  · rintro (rfl | rfl) <;> norm_num
/-- Primer 2, korak 7: f je konveksna na (−∞, −1) in (1, ∞), konkavna na (−1, 1).
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#primer2-konveksnost
besedilo: »Odgovor: $f$ je konveksna na $(-\infty, -1)$ in na $(1, \infty)$, konkavna na $(-1, 1)$« -/
theorem primer2_konveksnost :
    StrictConvexOn ℝ (Iio (-1)) (fun x : ℝ => x ^ 4 - 6 * x ^ 2) ∧
    StrictConcaveOn ℝ (Ioo (-1) 1) (fun x : ℝ => x ^ 4 - 6 * x ^ 2) ∧
    StrictConvexOn ℝ (Ioi 1) (fun x : ℝ => x ^ 4 - 6 * x ^ 2) := by
  refine ⟨konveksna p2_d1 p2_d2 (convex_Iio _) fun y hy => ?_,
    konkavna p2_d1 p2_d2 (convex_Ioo _ _) fun y hy => ?_,
    konveksna p2_d1 p2_d2 (convex_Ioi _) fun y hy => ?_⟩
  · rw [interior_Iio] at hy; have : y < -1 := hy; nlinarith
  · rw [interior_Ioo] at hy; nlinarith [hy.1, hy.2]
  · rw [interior_Ioi] at hy; have : 1 < y := hy; nlinarith
/-- Primer 2, koraki 5–6: stacionarne točke so 0 in ±√3; f''(0) = −12 < 0, maksimum f(0) = 0;
f''(√3) = 12 · 3 − 12 = 24 > 0, minimuma f(±√3) = 9 − 18 = −9.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#primer2-ekstremi
besedilo: »$f''(0) = -12 < 0$, zato je v $0$ maksimum $f(0) = 0$. $f''(\sqrt{3}) = 12 \cdot 3 - 12 = 24 > 0$, zato sta v $\pm\sqrt{3}$ minimuma $f(\pm\sqrt{3}) = 9 - 18 = -9$.« -/
theorem primer2_ekstremi (x : ℝ) :
    (4 * x ^ 3 - 12 * x = 0 ↔ x = -√3 ∨ x = 0 ∨ x = √3) ∧
    IsLocalMax (fun x : ℝ => x ^ 4 - 6 * x ^ 2) 0 ∧ (0:ℝ) ^ 4 - 6 * 0 ^ 2 = 0 ∧
    12 * √3 ^ 2 - 12 = 12 * 3 - 12 ∧ (12:ℝ) * 3 - 12 = 24 ∧
    IsLocalMin (fun x : ℝ => x ^ 4 - 6 * x ^ 2) (√3) ∧
    IsLocalMin (fun x : ℝ => x ^ 4 - 6 * x ^ 2) (-√3) ∧
    √3 ^ 4 - 6 * √3 ^ 2 = 9 - 18 ∧ (-√3) ^ 4 - 6 * (-√3) ^ 2 = 9 - 18 ∧ (9:ℝ) - 18 = -9 := by
  have s3 : √3 ^ 2 = 3 := sq_sqrt (by norm_num)
  have s4 : √3 ^ 4 = 9 := by rw [show √3 ^ 4 = (√3 ^ 2) ^ 2 by ring, s3]; norm_num
  refine ⟨⟨fun h => ?_, ?_⟩, test_maksimum p2_d1 p2_d2 (by norm_num) (by norm_num), by norm_num,
    by rw [s3], by norm_num, test_minimum p2_d1 p2_d2 (by rw [show √3 ^ 3 = √3 ^ 2 * √3 by ring, s3]; ring)
      (by rw [s3]; norm_num),
    test_minimum p2_d1 p2_d2 (by rw [show (-√3) ^ 3 = -(√3 ^ 2 * √3) by ring, s3]; ring)
      (by rw [neg_sq, s3]; norm_num), by rw [s4, s3]; norm_num, by rw [neg_sq, show (-√3) ^ 4 = √3 ^ 4 by ring, s4, s3]; norm_num,
    by norm_num⟩
  · have : 4 * x * ((x - √3) * (x + √3)) = 0 := by linear_combination h + (-4 * x) * s3
    rcases mul_eq_zero.mp this with h | h
    · right; left; linarith
    · rcases mul_eq_zero.mp h with h | h
      · right; right; linarith
      · left; linarith
  · rintro (rfl | rfl | rfl)
    · rw [show (-√3) ^ 3 = -(√3 ^ 2 * √3) by ring, s3]; ring
    · norm_num
    · rw [show √3 ^ 3 = √3 ^ 2 * √3 by ring, s3]; ring
/-- Primer 2, korak 5: f'(x) = 0 natanko pri 0 in ±√3.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#primer2-stacionarne
besedilo: »Stacionarne točke iz $f'(x) = 0$: $x = 0$ in $x = \pm\sqrt{3}$.« -/
theorem primer2_stacionarne (x : ℝ) : deriv F2 x = 0 ↔ x = 0 ∨ x = √3 ∨ x = -√3 := by
  rw [prvi ⟨p2_d1, p2_d2⟩]; exact (primer2_ekstremi x).1.trans (by tauto)
/-- Primer 3: prvi odvod (odvod funkcije), kot je zapisan v lekciji.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#p3-d1
besedilo: »$v(t) = h'(t) = 12t - 3t^2$« -/
theorem p3_d1 (t : ℝ) : HasDerivAt (fun t : ℝ => 6 * t ^ 2 - t ^ 3) (12 * t - 3 * t ^ 2) t :=
  (((hasDerivAt_pow 2 t).const_mul 6).sub (hasDerivAt_pow 3 t)).congr_deriv (by push_cast; ring)
/-- Primer 3: drugi odvod (odvod prvega odvoda), kot je zapisan v lekciji.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#p3-d2
besedilo: »Pospešek: $h''(t) = 12 - 6t$.« -/
theorem p3_d2 (t : ℝ) : HasDerivAt (fun t : ℝ => 12 * t - 3 * t ^ 2) (12 - 6 * t) t :=
  (((hasDerivAt_id' t).const_mul 12).sub ((hasDerivAt_pow 2 t).const_mul 3)).congr_deriv
    (by push_cast; ring)
/-- Primer 3, obrazec: v = h', pospešek h'' = p; če p v c zamenja predznak iz + v −, je v(c) največja hitrost na [a, b] in v c je prevoj grafa h.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#formula3
besedilo: »$v(t) = h'(t)$, pospešek je $h''(t)$. Če $h''$ na intervalu zamenja predznak samo enkrat, in sicer iz $+$ v $-$, je tam največja hitrost: to je prevoj grafa $h$.« -/
theorem formula3 {h v p : ℝ → ℝ} {a b c : ℝ} (hd : Dvakrat h v p) (hac : a < c) (hcb : c < b)
    (hl : ∀ t ∈ Ioo a c, 0 < p t) (hr : ∀ t ∈ Ioo c b, p t < 0) : deriv h = v ∧ deriv^[2] h = p ∧ IsMaxOn v (Icc a b) c ∧ Prevoj h c := by
  have m := (poz hd (convex_Icc a c) (by rwa [interior_Icc])).1; have n := (neg hd (convex_Icc c b) (by rwa [interior_Icc])).1
  refine ⟨prvi hd, drugi hd, fun t ht => ?_, prevoj_iz hd (.inr ⟨min (c - a) (b - c), by
    rw [gt_iff_lt, lt_min_iff]; exact ⟨by linarith, by linarith⟩, fun t ht => hl t ⟨?_, ht.2⟩, fun t ht => hr t ⟨ht.1, ?_⟩⟩)⟩
  · show v t ≤ v c
    rcases le_total t c with h1 | h1
    · exact m.monotoneOn ⟨ht.1, h1⟩ ⟨hac.le, le_rfl⟩ h1
    · exact n.antitoneOn ⟨le_rfl, hcb.le⟩ ⟨h1, ht.2⟩ h1
  · linarith [ht.1, min_le_left (c - a) (b - c)]
  · linarith [ht.2, min_le_right (c - a) (b - c)]
example := formula3 (a := 0) (b := 4) (c := 2) ⟨p3_d1, p3_d2⟩ (by norm_num) (by norm_num)
  (fun t ht => by linarith [ht.2]) (fun t ht => by linarith [ht.1])
/-- Primer 3, korak 3: h''(t) = 0 ⇔ t = 2; za t < 2 je h'' > 0, hitrost narašča, h je konveksna; za t > 2 je h'' < 0, hitrost pada, h je konkavna.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#primer3-pospesek
besedilo: »Rešimo enačbo $12 - 6t = 0$: $t = 2\,\mathrm{s}$. Za $t < 2$ je $h''(t) > 0$ (raketa pospešuje, graf $h$ je konveksen), za $t > 2$ je $h''(t) < 0$ (raketa zavira, graf je konkaven).« -/
theorem primer3_pospesek : (∀ t : ℝ, 12 - 6 * t = 0 ↔ t = 2) ∧ (∀ t : ℝ, 0 < deriv^[2] H3 t ↔ t < 2) ∧ (∀ t : ℝ, deriv^[2] H3 t < 0 ↔ 2 < t) ∧
    StrictMonoOn (deriv H3) (Iic 2) ∧ StrictConvexOn ℝ (Iic 2) H3 ∧ StrictAntiOn (deriv H3) (Ici 2) ∧ StrictConcaveOn ℝ (Ici 2) H3 := by
  have m := poz ⟨p3_d1, p3_d2⟩ (convex_Iic 2) (by rw [interior_Iic]; exact fun t (ht : t < 2) => by linarith)
  have n := neg ⟨p3_d1, p3_d2⟩ (convex_Ici 2) (by rw [interior_Ici]; exact fun t (ht : 2 < t) => by linarith)
  rw [drugi ⟨p3_d1, p3_d2⟩, prvi ⟨p3_d1, p3_d2⟩]
  refine ⟨fun t => ?_, fun t => ?_, fun t => ?_, m.1, m.2.1, n.1, n.2.1⟩ <;> beta_reduce <;>
    constructor <;> intro h <;> linarith
/-- Primer 3, korak 4: v(2) = 12 · 2 − 3 · 4 = 12, največja hitrost sploh.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#primer3-hitrost
besedilo: »Hitrost tedaj: $v(2) = 12 \cdot 2 - 3 \cdot 4 = 12$, torej $12\,\mathrm{m/s}$.« -/
theorem primer3_hitrost : deriv H3 2 = 12 * 2 - 3 * 4 ∧ (12:ℝ) * 2 - 3 * 4 = 12 ∧ ∀ t : ℝ, deriv H3 t ≤ 12 := by
  rw [prvi ⟨p3_d1, p3_d2⟩]; exact ⟨by norm_num, by norm_num, fun t => by nlinarith [sq_nonneg (t - 2)]⟩
/-- Primer 3, korak 5: v(0) = 0 in v(4) = 48 − 48 = 0, obe manjši od 12.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#primer3-robova
besedilo: »Robova za primerjavo: $v(0) = 0$ in $v(4) = 48 - 48 = 0$, obe manjši od $12\,\mathrm{m/s}$.« -/
theorem primer3_robova : deriv H3 0 = 0 ∧ deriv H3 4 = 48 - 48 ∧ (48:ℝ) - 48 = 0 ∧ deriv H3 0 < 12 ∧ deriv H3 4 < 12 := by
  rw [prvi ⟨p3_d1, p3_d2⟩]; norm_num
/-- Primer 3, korak 6: h(2) = 6 · 4 − 8 = 16.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#primer3-visina
besedilo: »Višina: $h(2) = 6 \cdot 4 - 8 = 16$, torej $16\,\mathrm{m}$.« -/
theorem primer3_visina : H3 2 = 6 * 4 - 8 ∧ (6:ℝ) * 4 - 8 = 16 := by norm_num
/-- Primer 3: v = h' = 12t − 3t², h'' = 12 − 6t; 12 − 6t = 0 ⇔ t = 2; h konveksna na [0, 2], konkavna
na [2, 4]; v(2) = 12 · 2 − 3 · 4 = 12 je največja hitrost (v(0) = 0, v(4) = 48 − 48 = 0);
h(2) = 6 · 4 − 8 = 16; vrh leta je pri t = 4 (maksimum h na [0, 4], h'(4) = 0, h''(4) = −12 ≠ 0, torej ni
prevoj).
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#primer3
besedilo: »Odgovor: raketa se najhitreje dviga po $2\,\mathrm{s}$, s hitrostjo $12\,\mathrm{m/s}$, na višini $16\,\mathrm{m}$. Točka $(2, 16)$ je prevoj grafa višine: pred njo je graf konveksen, za njo konkaven. Vrh leta pri $t = 4\,\mathrm{s}$ ni prevoj, ampak maksimum.« -/
theorem primer3 (t : ℝ) :
    (12 - 6 * t = 0 ↔ t = 2) ∧
    StrictConvexOn ℝ (Icc 0 2) (fun t : ℝ => 6 * t ^ 2 - t ^ 3) ∧
    StrictConcaveOn ℝ (Icc 2 4) (fun t : ℝ => 6 * t ^ 2 - t ^ 3) ∧
    (12:ℝ) * 2 - 3 * 2 ^ 2 = 12 * 2 - 3 * 4 ∧ (12:ℝ) * 2 - 3 * 4 = 12 ∧ 12 * t - 3 * t ^ 2 ≤ 12 ∧
    (12:ℝ) * 0 - 3 * 0 ^ 2 = 0 ∧ (12:ℝ) * 4 - 3 * 4 ^ 2 = 48 - 48 ∧ (48:ℝ) - 48 = 0 ∧
    (6:ℝ) * 2 ^ 2 - 2 ^ 3 = 6 * 4 - 8 ∧ (6:ℝ) * 4 - 8 = 16 ∧
    IsMaxOn (fun t : ℝ => 6 * t ^ 2 - t ^ 3) (Icc 0 4) 4 ∧ (12:ℝ) - 6 * 4 = -12 := by
  refine ⟨⟨fun h => by linarith, fun h => by subst h; norm_num⟩,
    konveksna p3_d1 p3_d2 (convex_Icc _ _) fun y hy => ?_,
    konkavna p3_d1 p3_d2 (convex_Icc _ _) fun y hy => ?_, by norm_num, by norm_num,
    by nlinarith [sq_nonneg (t - 2)], by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    fun s hs => ?_, by norm_num⟩
  · rw [interior_Icc] at hy; linarith [hy.2]
  · rw [interior_Icc] at hy; linarith [hy.1]
  · have hs' : s ∈ Icc (0:ℝ) 4 := hs
    show 6 * s ^ 2 - s ^ 3 ≤ 6 * 4 ^ 2 - 4 ^ 3
    nlinarith [mul_nonneg (sq_nonneg (s - 4)) (show (0:ℝ) ≤ s + 2 by linarith [hs'.1])]
/-- Primer 4, obrazec: odvod produkta (u w)' = u' w + u w'.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#formula4
besedilo: »$(u\,w)' = u'\,w + u\,w'$« -/
theorem formula4 {u w : ℝ → ℝ} {u' w' x : ℝ} (hu : HasDerivAt u u' x) (hw : HasDerivAt w w' x) :
    HasDerivAt (fun x => u x * w x) (u' * w x + u x * w') x := hu.mul hw
example := formula4 (x := 1) (hasDerivAt_id' 1) (kv.1.1 1)
/-- Primer 4: prvi odvod (odvod funkcije), kot je zapisan v lekciji.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#p4-d1
besedilo: »$f'(x) = e^{-x} - x\,e^{-x} = (1 - x)\,e^{-x}$« -/
theorem p4_d1 (x : ℝ) : HasDerivAt (fun x : ℝ => x * exp (-x)) (exp (-x) - x * exp (-x)) x :=
  ((hasDerivAt_id' x).mul (hasDerivAt_neg x).exp).congr_deriv (by ring)
/-- Primer 4: prvi odvod (odvod funkcije), kot je zapisan v lekciji.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#p4-d1-crtica
besedilo: »$f'(x) = e^{-x} - x\,e^{-x} = (1 - x)\,e^{-x}$« -/
theorem p4_d1' (x : ℝ) : HasDerivAt (fun x : ℝ => x * exp (-x)) ((1 - x) * exp (-x)) x :=
  (p4_d1 x).congr_deriv (by ring)
/-- Primer 4: drugi odvod (odvod prvega odvoda), kot je zapisan v lekciji.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#p4-d2
besedilo: »$f''(x) = -e^{-x} - (1 - x)\,e^{-x} = (x - 2)\,e^{-x}$« -/
theorem p4_d2 (x : ℝ) :
    HasDerivAt (fun x : ℝ => (1 - x) * exp (-x)) (-exp (-x) - (1 - x) * exp (-x)) x :=
  (((hasDerivAt_id' x).const_sub 1).mul (hasDerivAt_neg x).exp).congr_deriv (by ring)
/-- Primer 4: drugi odvod (odvod prvega odvoda), kot je zapisan v lekciji.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#p4-d2-crtica
besedilo: »$f''(x) = -e^{-x} - (1 - x)\,e^{-x} = (x - 2)\,e^{-x}$« -/
theorem p4_d2' (x : ℝ) : HasDerivAt (fun x : ℝ => (1 - x) * exp (-x)) ((x - 2) * exp (-x)) x :=
  (p4_d2 x).congr_deriv (by ring)
/-- Primer 4, korak 3: e^{−x} > 0, zato ima f'' povsod predznak izraza x − 2.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#primer4-predznak
besedilo: »Ker je $e^{-x} > 0$, ima $f''$ predznak izraza $x - 2$.« -/
theorem primer4_predznak (x : ℝ) : 0 < exp (-x) ∧ (0 < deriv^[2] F4 x ↔ 0 < x - 2) ∧ (deriv^[2] F4 x < 0 ↔ x - 2 < 0) ∧
    (deriv^[2] F4 x = 0 ↔ x - 2 = 0) := by
  have e := exp_pos (-x); rw [drugi ⟨p4_d1', p4_d2'⟩]
  exact ⟨e, mul_pos_iff_of_pos_right e, by rw [← neg_pos, ← neg_mul, mul_pos_iff_of_pos_right e, neg_pos], mul_eq_zero_iff_right e.ne'⟩
/-- Primer 4: f' = e^{−x} − x e^{−x} = (1 − x)e^{−x}, stacionarna točka x = 1; f'' = −e^{−x} − (1 − x)e^{−x}
= (x − 2)e^{−x}; f''(1) = −e^{−1} < 0, maksimum f(1) = e^{−1} ≈ 0,37; prevoj T(2, 2e^{−2}) ≈ (2; 0,27):
levo od 2 je f konkavna, desno konveksna.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#primer4
besedilo: »$f''(1) = -e^{-1} < 0$, zato je v $x = 1$ maksimum $f(1) = e^{-1} \approx 0{,}37$. $f''$ zamenja predznak v $x = 2$ (levo negativen, desno pozitiven), zato je prevoj $T(2, 2e^{-2}) \approx (2; 0{,}27)$. Levo od $2$ je $f$ konkavna, desno konveksna.« -/
theorem primer4 (x : ℝ) :
    exp (-x) - x * exp (-x) = (1 - x) * exp (-x) ∧ ((1 - x) * exp (-x) = 0 ↔ x = 1) ∧
    -exp (-x) - (1 - x) * exp (-x) = (x - 2) * exp (-x) ∧
    (1 - 2) * exp (-1) = -exp (-1) ∧ -exp (-1) < 0 ∧
    IsLocalMax (fun x : ℝ => x * exp (-x)) 1 ∧ 1 * exp (-1) = exp (-1) ∧
    (0.365 < exp (-1) ∧ exp (-1) < 0.375) ∧
    StrictConcaveOn ℝ (Iio 2) (fun x : ℝ => x * exp (-x)) ∧
    StrictConvexOn ℝ (Ioi 2) (fun x : ℝ => x * exp (-x)) ∧
    (0.265 < 2 * exp (-2) ∧ 2 * exp (-2) < 0.275) := by
  have e1 := exp_one_gt_d9
  have e2 := exp_one_lt_d9
  have hE1 : exp (-1) = 1 / exp 1 := by rw [exp_neg, one_div]
  have hE2 : exp (-2) = 1 / (exp 1 * exp 1) := by
    rw [show (-2:ℝ) = -(1 + 1) by norm_num, exp_neg, exp_add, one_div]
  have hp : 0 < exp 1 := exp_pos 1
  refine ⟨by ring, ⟨fun h => ?_, fun h => by subst h; ring⟩, by ring, by ring,
    neg_neg_of_pos (exp_pos _),
    test_maksimum p4_d1' p4_d2' (by ring) (by norm_num; exact exp_pos _), by ring, ⟨?_, ?_⟩,
    konkavna p4_d1' p4_d2' (convex_Iio _) fun y hy => ?_,
    konveksna p4_d1' p4_d2' (convex_Ioi _) fun y hy => ?_, ⟨?_, ?_⟩⟩
  · rcases mul_eq_zero.mp h with h | h
    · linarith
    · exact absurd h (exp_pos _).ne'
  · rw [hE1, lt_div_iff₀ hp]; nlinarith
  · rw [hE1, div_lt_iff₀ hp]; nlinarith
  · rw [interior_Iio] at hy; have : y < 2 := hy
    exact mul_neg_of_neg_of_pos (by linarith) (exp_pos _)
  · rw [interior_Ioi] at hy; have : 2 < y := hy
    exact mul_pos (by linarith) (exp_pos _)
  · rw [hE2, mul_one_div, lt_div_iff₀ (by positivity)]; nlinarith
  · rw [hE2, mul_one_div, div_lt_iff₀ (by positivity)]; nlinarith

/-! ## Pogoste napake -/
/-- Pogoste napake 1: pri x⁴ je f''(0) = 0, a f'' = 12x² je na obeh straneh 0 pozitiven (ne zamenja predznaka), zato v 0 ni prevoja, ampak minimum.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#napaka-kandidatka
besedilo: »Pri $x^4$ je $f''(0) = 0$, a $f'' = 12x^2$ je na obeh straneh pozitiven, zato prevoja ni (tam je minimum). Ničla $f''$ je samo kandidatka.« -/
theorem napaka_kandidatka : deriv^[2] (fun x : ℝ => x ^ 4) 0 = 0 ∧ (∀ x : ℝ, deriv^[2] (fun x : ℝ => x ^ 4) x = 12 * x ^ 2) ∧
    (∀ x : ℝ, 0 < deriv^[2] (fun x : ℝ => x ^ 4) x ↔ x ≠ 0) ∧ ¬ ZamenjaPredznak (deriv^[2] (fun x : ℝ => x ^ 4)) 0 ∧ ¬ Prevoj (fun x : ℝ => x ^ 4) 0 ∧
    IsLocalMin (fun x : ℝ => x ^ 4) 0 := by
  rw [drugi k4.1]
  exact ⟨by norm_num, fun _ => rfl, fun x => ⟨by rintro h rfl; norm_num at h, fun h => by positivity⟩, brez_menjave fun x hx => by positivity,
    brez_prevoja x4_brez_prevoja.2.2.2.1 0, x4_brez_prevoja.2.2.2.2⟩
/-- Pogoste napake 2: e^{−x} pada ((e^{−x})' = −e^{−x} < 0) in je konveksna ((e^{−x})'' = e^{−x} > 0).
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#eksp-pada-konveksna
besedilo: »$e^{-x}$ pada in je konveksna.« -/
theorem eksp_pada_konveksna :
    StrictAnti (fun x : ℝ => exp (-x)) ∧ StrictConvexOn ℝ univ (fun x : ℝ => exp (-x)) := by
  have d1 : ∀ x : ℝ, HasDerivAt (fun x : ℝ => exp (-x)) (-exp (-x)) x := fun x =>
    (hasDerivAt_neg x).exp.congr_deriv (by ring)
  have d2 : ∀ x : ℝ, HasDerivAt (fun x : ℝ => -exp (-x)) (exp (-x)) x := fun x => (d1 x).neg.congr_deriv (by ring)
  refine ⟨strictAnti_of_deriv_neg fun x => by rw [(d1 x).deriv]; exact neg_neg_of_pos (exp_pos _),
    konveksna d1 d2 convex_univ fun x _ => exp_pos _⟩
/-- Pogoste napake 3: v prevoju ima f' ekstrem in f''(x₀) = 0; pri raketi h = 6t² − t³ je v prevoju t = 2 hitrost največja, višina pa tam ni največja (h(2) < h(4)).
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#napaka-vodoravna
besedilo: »V prevoju ima $f'$ ekstrem, zato tam rešiš $f''(x) = 0$. Pri raketi je to trenutek največje hitrosti, ne vrh.« -/
theorem napaka_vodoravna {f f₁ f₂ : ℝ → ℝ} {x₀ : ℝ} (h : Dvakrat f f₁ f₂) (hp : Prevoj f x₀) : IsLocalExtr f₁ x₀ ∧ f₂ x₀ = 0 ∧ Prevoj H3 2 ∧
    IsMaxOn (deriv H3) (Icc 0 4) 2 ∧ H3 2 < H3 4 := by
  obtain ⟨e, -, m, q⟩ := formula3 (a := 0) (b := 4) (c := 2) ⟨p3_d1, p3_d2⟩ (by norm_num) (by norm_num)
    (fun t ht => by linarith [ht.2]) (fun t ht => by linarith [ht.1])
  exact ⟨ekstrem_odvoda h.1 hp, nicla h.1 (h.2 x₀) hp, q, e ▸ m, by norm_num⟩
example := napaka_vodoravna k3 (prevoj_iz k3 (.inl k3_p.2.2))
/-- Pogoste napake 4: za f(x) = 1/x je f'(x) = −1/x² in f''(x) = 2/x³ (x ≠ 0), ki pri 0 zamenja predznak.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#ena-skozi-x
besedilo: »Za $f(x) = \frac{1}{x}$ je $f''(x) = \frac{2}{x^3}$, ki pri $0$ zamenja predznak.« -/
theorem ena_skozi_x (x : ℝ) (hx : x ≠ 0) :
    HasDerivAt (fun x : ℝ => 1 / x) (-1 / x ^ 2) x ∧ HasDerivAt (fun x : ℝ => -1 / x ^ 2) (2 / x ^ 3) x ∧
    (x < 0 → 2 / x ^ 3 < 0) ∧ (0 < x → 0 < 2 / x ^ 3) := by
  refine ⟨((hasDerivAt_const x (1:ℝ)).div (hasDerivAt_id' x) hx).congr_deriv (by ring), ?_,
    fun h => div_neg_of_pos_of_neg two_pos (Odd.pow_neg (by decide) h), fun h => by positivity⟩
  exact ((hasDerivAt_const x (-1:ℝ)).div (hasDerivAt_pow 2 x) (pow_ne_zero 2 hx)).congr_deriv
    (by field_simp; ring)
/-- Pogoste napake 5: pri f'(0) = f''(0) = 0 ima x⁴ v 0 minimum (f' = 4x³ zamenja predznak iz − v +), x³ pa nima ekstrema (f' = 3x² predznaka ne zamenja).
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#napaka-ekstrem
besedilo: »Pri $f'(a) = 0$ in $f''(a) = 0$ drugi odvod ne pove ničesar: $x^4$ ima v $0$ minimum, $x^3$ nima ekstrema. Odloči predznak $f'$ okoli $a$.« -/
theorem napaka_ekstrem : (deriv (fun x : ℝ => x ^ 4) 0 = 0 ∧ deriv^[2] (fun x : ℝ => x ^ 4) 0 = 0 ∧
      IsLocalMin (fun x : ℝ => x ^ 4) 0 ∧ MinusPlus (deriv (fun x : ℝ => x ^ 4)) 0) ∧
    (deriv (fun x : ℝ => x ^ 3) 0 = 0 ∧ deriv^[2] (fun x : ℝ => x ^ 3) 0 = 0 ∧
      ¬ IsLocalExtr (fun x : ℝ => x ^ 3) 0 ∧ ¬ ZamenjaPredznak (deriv (fun x : ℝ => x ^ 3)) 0) := by
  obtain ⟨⟨a, b, c⟩, -, d, e, g⟩ := povzetek_ne_odloci
  refine ⟨⟨a, b, c, ?_⟩, d, e, g, ?_⟩
  · rw [prvi k4.1]
    refine ⟨1, one_pos, fun x hx => ?_, fun x hx => ?_⟩
    · beta_reduce; linarith [Odd.pow_neg (n := 3) (by decide) hx.2]
    · beta_reduce; linarith [pow_pos hx.1 3]
  · rw [prvi k3]; exact brez_menjave fun x hx => by positivity

/-! ## Za maturo -/
/-- Naloga 1: prvi odvod (odvod funkcije), kot je zapisan v lekciji.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#m1-d1
besedilo: »a) $f'(x) = 4x^3 - 12x^2 = 4x^2(x - 3)$.« -/
theorem m1_d1 (x : ℝ) : HasDerivAt (fun x : ℝ => x ^ 4 - 4 * x ^ 3 + 10) (4 * x ^ 3 - 12 * x ^ 2) x :=
  (((hasDerivAt_pow 4 x).sub ((hasDerivAt_pow 3 x).const_mul 4)).add_const 10).congr_deriv
    (by push_cast; ring)
/-- Naloga 1: drugi odvod (odvod prvega odvoda), kot je zapisan v lekciji.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#m1-d2
besedilo: »a) $f''(x) = 12x^2 - 24x = 12x(x - 2)$.« -/
theorem m1_d2 (x : ℝ) : HasDerivAt (fun x : ℝ => 4 * x ^ 3 - 12 * x ^ 2) (12 * x ^ 2 - 24 * x) x :=
  (((hasDerivAt_pow 3 x).const_mul 4).sub ((hasDerivAt_pow 2 x).const_mul 12)).congr_deriv
    (by push_cast; ring)
/-- Pomožno: 12x² − 24x zamenja predznak v 0 in v 2.
pomozno -/
theorem m1_z : PlusMinus (fun x : ℝ => 12 * x ^ 2 - 24 * x) 0 ∧ MinusPlus (fun x : ℝ => 12 * x ^ 2 - 24 * x) 2 := by
  refine ⟨⟨1, one_pos, fun x hx => ?_, fun x hx => ?_⟩, 1, one_pos, fun x hx => ?_, fun x hx => ?_⟩ <;>
    beta_reduce <;> nlinarith [hx.1, hx.2]
/-- Naloga 1 a), b): f' = 4x³ − 12x² = 4x²(x − 3), f'' = 12x² − 24x = 12x(x − 2); ničli f'' sta 0 in 2,
f'' < 0 natanko na (0, 2); f''(−1) = 36, f''(1) = −12, f''(3) = 36; f konveksna na (−∞, 0) in (2, ∞),
konkavna na (0, 2); f(0) = 10, f(2) = 16 − 32 + 10 = −6.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#matura1-ab
besedilo: »b) $f$ je konveksna na $(-\infty, 0)$ in na $(2, \infty)$, konkavna na $(0, 2)$. V obeh ničlah $f''$ zamenja predznak. 5. b) $f(0) = 10$ in $f(2) = 16 - 32 + 10 = -6$, zato sta prevoja $P_1(0, 10)$ in $P_2(2, -6)$.« -/
theorem matura1_ab (x : ℝ) :
    4 * x ^ 3 - 12 * x ^ 2 = 4 * x ^ 2 * (x - 3) ∧ 12 * x ^ 2 - 24 * x = 12 * x * (x - 2) ∧
    (12 * x ^ 2 - 24 * x = 0 ↔ x = 0 ∨ x = 2) ∧ (12 * x ^ 2 - 24 * x < 0 ↔ 0 < x ∧ x < 2) ∧
    (12:ℝ) * (-1) ^ 2 - 24 * (-1) = 36 ∧ (12:ℝ) * 1 ^ 2 - 24 * 1 = -12 ∧ (12:ℝ) * 3 ^ 2 - 24 * 3 = 36 ∧
    StrictConvexOn ℝ (Iio 0) (fun x : ℝ => x ^ 4 - 4 * x ^ 3 + 10) ∧
    StrictConcaveOn ℝ (Ioo 0 2) (fun x : ℝ => x ^ 4 - 4 * x ^ 3 + 10) ∧
    StrictConvexOn ℝ (Ioi 2) (fun x : ℝ => x ^ 4 - 4 * x ^ 3 + 10) ∧
    (0:ℝ) ^ 4 - 4 * 0 ^ 3 + 10 = 10 ∧ (2:ℝ) ^ 4 - 4 * 2 ^ 3 + 10 = 16 - 32 + 10 ∧ (16:ℝ) - 32 + 10 = -6 := by
  refine ⟨by ring, by ring, ⟨fun h => ?_, ?_⟩, ⟨fun h => ⟨by nlinarith, by nlinarith⟩,
    fun h => by nlinarith [h.1, h.2]⟩, by norm_num, by norm_num, by norm_num,
    konveksna m1_d1 m1_d2 (convex_Iio _) fun y hy => ?_,
    konkavna m1_d1 m1_d2 (convex_Ioo _ _) fun y hy => ?_,
    konveksna m1_d1 m1_d2 (convex_Ioi _) fun y hy => ?_, by norm_num, by norm_num, by norm_num⟩
  · have : x * (x - 2) = 0 := by nlinarith
    rcases mul_eq_zero.mp this with h | h
    · left; exact h
    · right; linarith
  · rintro (rfl | rfl) <;> norm_num
  · rw [interior_Iio] at hy; have : y < 0 := hy; nlinarith
  · rw [interior_Ioo] at hy; nlinarith [hy.1, hy.2]
  · rw [interior_Ioi] at hy; have : 2 < y := hy; nlinarith
/-- Naloga 1 b), korak 3: ničli f'' sta 0 in 2, predznaki f''(−1) = 36, f''(1) = −12, f''(3) = 36.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#matura1-predznak
besedilo: »b) Ničli drugega odvoda sta $x = 0$ in $x = 2$. Predznak: $f''(-1) = 36 > 0$, $f''(1) = -12 < 0$, $f''(3) = 36 > 0$.« -/
theorem matura1_predznak : (∀ x : ℝ, deriv^[2] M1 x = 0 ↔ x = 0 ∨ x = 2) ∧ deriv^[2] M1 (-1) = 36 ∧ (36:ℝ) > 0 ∧ deriv^[2] M1 1 = -12 ∧ (-12:ℝ) < 0 ∧
    deriv^[2] M1 3 = 36 := by
  rw [drugi ⟨m1_d1, m1_d2⟩]; exact ⟨fun x => (matura1_ab x).2.2.1, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
/-- Naloga 1 b), korak 5: f(0) = 10, f(2) = 16 − 32 + 10 = −6; prevoja sta natanko pri 0 in 2.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#matura1-prevoja
besedilo: »b) $f(0) = 10$ in $f(2) = 16 - 32 + 10 = -6$, zato sta prevoja $P_1(0, 10)$ in $P_2(2, -6)$.« -/
theorem matura1_prevoja : M1 0 = 10 ∧ M1 2 = 16 - 32 + 10 ∧ (16:ℝ) - 32 + 10 = -6 ∧ ∀ x : ℝ, Prevoj M1 x ↔ x = 0 ∨ x = 2 := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun x => ⟨fun h => (matura1_ab x).2.2.1.1 (nicla m1_d1 (m1_d2 x) h), ?_⟩⟩
  rintro (rfl | rfl)
  · exact prevoj_iz ⟨m1_d1, m1_d2⟩ (.inr m1_z.1)
  · exact prevoj_iz ⟨m1_d1, m1_d2⟩ (.inl m1_z.2)
/-- Naloga 1 c), korak 6: 4x²(x − 3) = 0, torej f'(x) = 0, natanko pri x = 0 in x = 3.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#matura1-stacionarni
besedilo: »c) Iz $4x^2(x - 3) = 0$ dobimo stacionarni točki $x = 0$ in $x = 3$.« -/
theorem matura1_stacionarni (x : ℝ) : (4 * x ^ 2 * (x - 3) = 0 ↔ x = 0 ∨ x = 3) ∧ (deriv M1 x = 0 ↔ x = 0 ∨ x = 3) := by
  have e : 4 * x ^ 2 * (x - 3) = 0 ↔ x = 0 ∨ x = 3 := by simp [sub_eq_zero]
  exact ⟨e, by rw [prvi ⟨m1_d1, m1_d2⟩]; beta_reduce; rw [(matura1_ab x).1]; exact e⟩
/-- Naloga 1 c): stacionarni točki sta 0 in 3; f''(3) = 108 − 72 = 36 > 0, lokalni minimum
f(3) = 81 − 108 + 10 = −17; f''(0) = 0 ne odloči, 4x²(x − 3) je levo in desno od 0 negativen, v 0 ni
ekstrema.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#matura1-c
besedilo: »c) $f''(3) = 108 - 72 = 36 > 0$, zato je v $x = 3$ lokalni minimum $f(3) = 81 - 108 + 10 = -17$, točka $(3, -17)$. 8. c) $f''(0) = 0$, zato drugi odvod o vrsti ne odloči. Izraz $4x^2(x - 3)$ je levo in desno od $0$ negativen, $f'$ predznaka ne zamenja, zato v $x = 0$ ni ekstrema: točka $(0, 10)$ je prevoj z vodoravno tangento.« -/
theorem matura1_c (x : ℝ) :
    (4 * x ^ 2 * (x - 3) = 0 ↔ x = 0 ∨ x = 3) ∧ (12:ℝ) * 3 ^ 2 - 24 * 3 = 108 - 72 ∧
    (108:ℝ) - 72 = 36 ∧ IsLocalMin (fun x : ℝ => x ^ 4 - 4 * x ^ 3 + 10) 3 ∧
    (3:ℝ) ^ 4 - 4 * 3 ^ 3 + 10 = 81 - 108 + 10 ∧ (81:ℝ) - 108 + 10 = -17 ∧
    (12:ℝ) * 0 ^ 2 - 24 * 0 = 0 ∧ (∀ y : ℝ, y ≠ 0 → y < 3 → 4 * y ^ 2 * (y - 3) < 0) ∧
    ¬ IsLocalMax (fun x : ℝ => x ^ 4 - 4 * x ^ 3 + 10) 0 ∧
    ¬ IsLocalMin (fun x : ℝ => x ^ 4 - 4 * x ^ 3 + 10) 0 := by
  refine ⟨⟨fun h => ?_, ?_⟩, by norm_num, by norm_num, test_minimum m1_d1 m1_d2 (by norm_num) (by norm_num),
    by norm_num, by norm_num, by norm_num, fun y hy h3 => ?_, fun h => ?_, fun h => ?_⟩
  · rcases mul_eq_zero.mp h with h | h
    · left; have : x ^ 2 = 0 := by linarith
      exact pow_eq_zero_iff (n := 2) (by norm_num) |>.mp this
    · right; linarith
  · rintro (rfl | rfl) <;> norm_num
  · have : 0 < y ^ 2 := by positivity
    nlinarith
  · obtain ⟨y, ⟨hy, hy1⟩, hy0⟩ := ((h.filter_mono (nhdsWithin_le_nhds (s := Iio 0))).and
      (nhdsWithin_le_nhds (Ioo_mem_nhds (show (-1:ℝ) < 0 by norm_num) (show (0:ℝ) < 1 by norm_num)))).and
      self_mem_nhdsWithin |>.exists
    have hy0' : y < 0 := hy0
    have : 0 < y ^ 3 * (y - 4) := mul_pos_of_neg_of_neg (Odd.pow_neg (by decide) hy0') (by linarith)
    simp only at hy; nlinarith
  · obtain ⟨y, ⟨hy, hy1⟩, hy0⟩ := ((h.filter_mono (nhdsWithin_le_nhds (s := Ioi 0))).and
      (nhdsWithin_le_nhds (Ioo_mem_nhds (show (-1:ℝ) < 0 by norm_num) (show (0:ℝ) < 1 by norm_num)))).and
      self_mem_nhdsWithin |>.exists
    have hy0' : 0 < y := hy0
    have : y ^ 3 * (y - 4) < 0 := mul_neg_of_pos_of_neg (by positivity) (by linarith [hy1.2])
    simp only at hy; nlinarith
/-- Naloga 1 c), korak 7: f''(3) = 108 − 72 = 36 > 0, f'(3) = 0, lokalni minimum f(3) = 81 − 108 + 10 = −17.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#matura1-minimum
besedilo: »c) $f''(3) = 108 - 72 = 36 > 0$, zato je v $x = 3$ lokalni minimum $f(3) = 81 - 108 + 10 = -17$, točka $(3, -17)$.« -/
theorem matura1_minimum : deriv^[2] M1 3 = 108 - 72 ∧ (108:ℝ) - 72 = 36 ∧ (36:ℝ) > 0 ∧ deriv M1 3 = 0 ∧ IsLocalMin M1 3 ∧
    M1 3 = 81 - 108 + 10 ∧ (81:ℝ) - 108 + 10 = -17 := by
  rw [drugi ⟨m1_d1, m1_d2⟩, prvi ⟨m1_d1, m1_d2⟩]
  exact ⟨by norm_num, by norm_num, by norm_num, by norm_num, test_minimum m1_d1 m1_d2 (by norm_num) (by norm_num), by norm_num, by norm_num⟩
/-- Naloga 1 c), korak 8: f''(0) = 0; f' = 4x²(x − 3) je tik levo in tik desno od 0 negativen (predznaka ne zamenja), v 0 ni ekstrema; (0, 10) je prevoj z vodoravno tangento.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#matura1-brez-ekstrema
besedilo: »c) $f''(0) = 0$, zato drugi odvod o vrsti ne odloči. Izraz $4x^2(x - 3)$ je levo in desno od $0$ negativen, $f'$ predznaka ne zamenja, zato v $x = 0$ ni ekstrema: točka $(0, 10)$ je prevoj z vodoravno tangento.« -/
theorem matura1_brez_ekstrema : deriv^[2] M1 0 = 0 ∧ (∀ x : ℝ, deriv M1 x = 4 * x ^ 2 * (x - 3)) ∧
    (∀ x : ℝ, 4 * x ^ 2 * (x - 3) < 0 ↔ x ≠ 0 ∧ x < 3) ∧ ¬ ZamenjaPredznak (deriv M1) 0 ∧ ¬ IsLocalExtr M1 0 ∧ M1 0 = 10 ∧ Prevoj M1 0 ∧
    deriv M1 0 = 0 := by
  have c := matura1_c 0; have s : ∀ x : ℝ, 4 * x ^ 2 * (x - 3) < 0 ↔ x ≠ 0 ∧ x < 3 := fun x =>
    ⟨fun h => ⟨by rintro rfl; norm_num at h, by by_contra q; nlinarith [sq_nonneg x, not_lt.mp q]⟩, fun h => c.2.2.2.2.2.2.2.1 x h.1 h.2⟩
  have e : deriv M1 = fun x => 4 * x ^ 2 * (x - 3) := by
    rw [prvi ⟨m1_d1, m1_d2⟩]; funext x; ring
  rw [drugi ⟨m1_d1, m1_d2⟩, e]
  refine ⟨by norm_num, fun _ => rfl, s, ?_, fun h => h.elim c.2.2.2.2.2.2.2.2.2 c.2.2.2.2.2.2.2.2.1, by norm_num,
    (matura1_prevoja.2.2.2 0).2 (.inl rfl), by norm_num⟩
  rintro (⟨δ, hδ, _, r⟩ | ⟨δ, hδ, l, _⟩)
  · have hm : 0 < min (δ / 2) 1 := lt_min (by linarith) one_pos; have := r (min (δ / 2) 1) ⟨hm, by linarith [min_le_left (δ / 2) 1]⟩
    exact absurd this (lt_asymm ((s _).2 ⟨hm.ne', by linarith [min_le_right (δ / 2) 1]⟩))
  · exact absurd (l (-δ / 2) ⟨by linarith, by linarith⟩) (lt_asymm ((s _).2 ⟨by linarith, by linarith⟩))
/-- Naloga 1, odgovor: intervali konveksnosti, prevoja (0, 10) in (2, −6), minimum (3, −17), v 0 ni ekstrema.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#matura1-odgovor
besedilo: »Odgovor: $f$ je konveksna na $(-\infty, 0)$ in $(2, \infty)$, konkavna na $(0, 2)$; prevoja sta $P_1(0, 10)$ in $P_2(2, -6)$; lokalni minimum je $(3, -17)$, v $x = 0$ ekstrema ni.« -/
theorem matura1_odgovor : StrictConvexOn ℝ (Iio 0) M1 ∧ StrictConvexOn ℝ (Ioi 2) M1 ∧ StrictConcaveOn ℝ (Ioo 0 2) M1 ∧
    (∀ x : ℝ, Prevoj M1 x ↔ x = 0 ∨ x = 2) ∧ M1 0 = 10 ∧ M1 2 = -6 ∧ (∀ x : ℝ, IsLocalMin M1 x ↔ x = 3) ∧ M1 3 = -17 ∧ ¬ IsLocalExtr M1 0 := by
  have a := (matura1_ab 0).2.2.2.2.2.2.2; have n := matura1_brez_ekstrema.2.2.2.2.1
  refine ⟨a.1, a.2.2.1, a.2.1, matura1_prevoja.2.2.2, by norm_num, by norm_num, fun x => ⟨fun h => ?_, ?_⟩, by norm_num, n⟩
  · rcases (matura1_stacionarni x).2.1 h.deriv_eq_zero with rfl | q
    · exact absurd (.inl h) n
    · exact q
  · rintro rfl; exact matura1_minimum.2.2.2.2.1
/-- Naloga 2: prvi odvod (odvod funkcije), kot je zapisan v lekciji.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#m2-d1
besedilo: »$f'(x) = 2x\,e^x + (x^2 - 3)\,e^x = (x^2 + 2x - 3)\,e^x$« -/
theorem m2_d1 (x : ℝ) :
    HasDerivAt (fun x : ℝ => (x ^ 2 - 3) * exp x) (2 * x * exp x + (x ^ 2 - 3) * exp x) x :=
  (((hasDerivAt_pow 2 x).sub_const 3).mul (hasDerivAt_exp x)).congr_deriv (by push_cast; ring)
/-- Naloga 2: prvi odvod (odvod funkcije), kot je zapisan v lekciji.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#m2-d1-crtica
besedilo: »$f'(x) = 2x\,e^x + (x^2 - 3)\,e^x = (x^2 + 2x - 3)\,e^x$« -/
theorem m2_d1' (x : ℝ) : HasDerivAt (fun x : ℝ => (x ^ 2 - 3) * exp x) ((x ^ 2 + 2 * x - 3) * exp x) x :=
  (m2_d1 x).congr_deriv (by ring)
/-- Naloga 2: drugi odvod (odvod prvega odvoda), kot je zapisan v lekciji.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#m2-d2
besedilo: »$f''(x) = (2x + 2)\,e^x + (x^2 + 2x - 3)\,e^x = (x^2 + 4x - 1)\,e^x$« -/
theorem m2_d2 (x : ℝ) :
    HasDerivAt (fun x : ℝ => (x ^ 2 + 2 * x - 3) * exp x)
      ((2 * x + 2) * exp x + (x ^ 2 + 2 * x - 3) * exp x) x :=
  ((((hasDerivAt_pow 2 x).add ((hasDerivAt_id' x).const_mul 2)).sub_const 3).mul
    (hasDerivAt_exp x)).congr_deriv (by simp only [Pi.add_apply]; push_cast; ring)
/-- Naloga 2: drugi odvod (odvod prvega odvoda), kot je zapisan v lekciji.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#m2-d2-crtica
besedilo: »$f''(x) = (2x + 2)\,e^x + (x^2 + 2x - 3)\,e^x = (x^2 + 4x - 1)\,e^x$« -/
theorem m2_d2' (x : ℝ) :
    HasDerivAt (fun x : ℝ => (x ^ 2 + 2 * x - 3) * exp x) ((x ^ 2 + 4 * x - 1) * exp x) x :=
  (m2_d2 x).congr_deriv (by ring)
/-- Naloga 2 a), b): f' = 2x eˣ + (x² − 3)eˣ = (x² + 2x − 3)eˣ, f'' = (2x + 2)eˣ + (x² + 2x − 3)eˣ
= (x² + 4x − 1)eˣ; f' = 0 ⇔ (x + 3)(x − 1) = 0 ⇔ x = −3 ali 1; f''(−3) = (9 − 12 − 1)e^{−3} = −4e^{−3} < 0,
maksimum f(−3) = 6e^{−3} ≐ 0,2987; f''(1) = 4e > 0, minimum f(1) = −2e ≐ −5,4366.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#matura2-ab
besedilo: »b) Ker je $e^x > 0$, je $f'(x) = 0$ natanko pri $x^2 + 2x - 3 = (x + 3)(x - 1) = 0$, torej pri $x = -3$ in $x = 1$. 4. b) $f''(-3) = (9 - 12 - 1)\,e^{-3} = -4e^{-3} < 0$: lokalni maksimum $f(-3) = 6e^{-3} \doteq 0{,}2987$, točka $(-3; 0{,}30)$. 5. b) $f''(1) = 4e > 0$: lokalni minimum $f(1) = -2e \doteq -5{,}4366$, točka $(1; -5{,}44)$.« -/
theorem matura2_ab (x : ℝ) :
    2 * x * exp x + (x ^ 2 - 3) * exp x = (x ^ 2 + 2 * x - 3) * exp x ∧
    (2 * x + 2) * exp x + (x ^ 2 + 2 * x - 3) * exp x = (x ^ 2 + 4 * x - 1) * exp x ∧
    x ^ 2 + 2 * x - 3 = (x + 3) * (x - 1) ∧
    ((x ^ 2 + 2 * x - 3) * exp x = 0 ↔ x = -3 ∨ x = 1) ∧
    ((-3) ^ 2 + 4 * (-3) - 1) * exp (-3) = (9 - 12 - 1) * exp (-3) ∧
    (9 - 12 - 1) * exp (-3) = -4 * exp (-3) ∧ -4 * exp (-3) < 0 ∧
    IsLocalMax (fun x : ℝ => (x ^ 2 - 3) * exp x) (-3) ∧ ((-3) ^ 2 - 3) * exp (-3) = 6 * exp (-3) ∧
    (0.29865 < 6 * exp (-3) ∧ 6 * exp (-3) < 0.29875) ∧
    ((1:ℝ) ^ 2 + 4 * 1 - 1) * exp 1 = 4 * exp 1 ∧ 0 < 4 * exp 1 ∧
    IsLocalMin (fun x : ℝ => (x ^ 2 - 3) * exp x) 1 ∧ ((1:ℝ) ^ 2 - 3) * exp 1 = -2 * exp 1 ∧
    (-5.43665 < -2 * exp 1 ∧ -2 * exp 1 < -5.43655) := by
  have e1 := exp_one_gt_d9
  have e2 := exp_one_lt_d9
  have hE3 : exp (-3) = 1 / (exp 1 * exp 1 * exp 1) := by
    rw [show (-3:ℝ) = -(1 + 1 + 1) by norm_num, exp_neg, exp_add, exp_add, one_div]
  have hp : 0 < exp 1 := exp_pos 1
  refine ⟨by ring, by ring, by ring, ⟨fun h => ?_, ?_⟩, by norm_num, by norm_num,
    by nlinarith [exp_pos (-3)], test_maksimum m2_d1' m2_d2' (by norm_num) (by norm_num; exact exp_pos _),
    by norm_num, ⟨?_, ?_⟩, by norm_num, by positivity,
    test_minimum m2_d1' m2_d2' (by norm_num) (by norm_num; exact exp_pos _), by norm_num,
    ⟨by linarith, by linarith⟩⟩
  · rcases mul_eq_zero.mp h with h | h
    · have : (x + 3) * (x - 1) = 0 := by linarith
      rcases mul_eq_zero.mp this with h | h
      · left; linarith
      · right; linarith
    · exact absurd h (exp_pos _).ne'
  · rintro (rfl | rfl) <;> norm_num
  · rw [hE3, mul_one_div, lt_div_iff₀ (by positivity)]; nlinarith [mul_pos hp hp]
  · rw [hE3, mul_one_div, div_lt_iff₀ (by positivity)]; nlinarith [mul_pos hp hp]
/-- Naloga 2 b), korak 3: eˣ > 0, zato f'(x) = 0 ⇔ x² + 2x − 3 = (x + 3)(x − 1) = 0 ⇔ x = −3 ali x = 1.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#matura2-stacionarni
besedilo: »b) Ker je $e^x > 0$, je $f'(x) = 0$ natanko pri $x^2 + 2x - 3 = (x + 3)(x - 1) = 0$, torej pri $x = -3$ in $x = 1$.« -/
theorem matura2_stacionarni (x : ℝ) : 0 < exp x ∧ (deriv M2 x = 0 ↔ x ^ 2 + 2 * x - 3 = 0) ∧ x ^ 2 + 2 * x - 3 = (x + 3) * (x - 1) ∧
    (deriv M2 x = 0 ↔ x = -3 ∨ x = 1) := by
  rw [prvi ⟨m2_d1', m2_d2'⟩]; exact ⟨exp_pos x, mul_eq_zero_iff_right (exp_pos x).ne', by ring, (matura2_ab x).2.2.2.1⟩
/-- Naloga 2 b), korak 4: f''(−3) = (9 − 12 − 1)e^{−3} = −4e^{−3} < 0, lokalni maksimum f(−3) = 6e^{−3} ≐ 0,2987 ≐ 0,30.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#matura2-maksimum
besedilo: »b) $f''(-3) = (9 - 12 - 1)\,e^{-3} = -4e^{-3} < 0$: lokalni maksimum $f(-3) = 6e^{-3} \doteq 0{,}2987$, točka $(-3; 0{,}30)$.« -/
theorem matura2_maksimum : deriv^[2] M2 (-3) = (9 - 12 - 1) * exp (-3) ∧ (9 - 12 - 1) * exp (-3) = -4 * exp (-3) ∧ -4 * exp (-3) < 0 ∧
    IsLocalMax M2 (-3) ∧ M2 (-3) = 6 * exp (-3) ∧ |6 * exp (-3) - 0.2987| < 0.00005 ∧ |6 * exp (-3) - 0.30| < 0.005 := by
  obtain ⟨-, -, -, -, a, b, c, d, e, ⟨f, g⟩, -⟩ := matura2_ab 0; rw [drugi ⟨m2_d1', m2_d2'⟩]
  exact ⟨a, b, c, d, e, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith⟩
/-- Naloga 2 b), korak 5: f''(1) = 4e > 0, lokalni minimum f(1) = −2e ≐ −5,4366 ≐ −5,44.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#matura2-minimum
besedilo: »b) $f''(1) = 4e > 0$: lokalni minimum $f(1) = -2e \doteq -5{,}4366$, točka $(1; -5{,}44)$.« -/
theorem matura2_minimum : deriv^[2] M2 1 = 4 * exp 1 ∧ 4 * exp 1 > 0 ∧ IsLocalMin M2 1 ∧ M2 1 = -2 * exp 1 ∧ |-2 * exp 1 - (-5.4366)| < 0.00005 ∧
    |-2 * exp 1 - (-5.44)| < 0.005 := by
  obtain ⟨-, -, -, -, -, -, -, -, -, -, a, b, c, d, f, g⟩ := matura2_ab 0; rw [drugi ⟨m2_d1', m2_d2'⟩]
  exact ⟨a, b, c, d, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith⟩
/-- Naloga 2 c), d): f'' = 0 ⇔ x² + 4x − 1 = 0 ⇔ x = −2 ± √5 (≐ −4,2361 in 0,2361); ničli sta enostavni,
polinom je med njima negativen, zunaj pozitiven: f je konkavna na (−2 − √5, −2 + √5), konveksna zunaj;
ordinati sta (6 + 4√5)e^{−2−√5} in (6 − 4√5)e^{−2+√5}.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#matura2-cd
besedilo: »d) Polinom $x^2 + 4x - 1$ je negativen med ničlama in pozitiven zunaj njiju. Zato je $f$ konveksna na $(-\infty, -2 - \sqrt{5})$ in na $(-2 + \sqrt{5}, \infty)$, konkavna pa na $(-2 - \sqrt{5}, -2 + \sqrt{5})$, približno na $(-4{,}24; 0{,}24)$.« -/
theorem matura2_cd (x : ℝ) :
    (x ^ 2 + 4 * x - 1 = 0 ↔ x = -2 - √5 ∨ x = -2 + √5) ∧
    (x ^ 2 + 4 * x - 1 < 0 ↔ -2 - √5 < x ∧ x < -2 + √5) ∧
    (-4.23615 < -2 - √5 ∧ -2 - √5 < -4.23605) ∧ (0.23605 < -2 + √5 ∧ -2 + √5 < 0.23615) ∧
    StrictConcaveOn ℝ (Ioo (-2 - √5) (-2 + √5)) (fun x : ℝ => (x ^ 2 - 3) * exp x) ∧
    StrictConvexOn ℝ (Iio (-2 - √5)) (fun x : ℝ => (x ^ 2 - 3) * exp x) ∧
    StrictConvexOn ℝ (Ioi (-2 + √5)) (fun x : ℝ => (x ^ 2 - 3) * exp x) ∧
    ((-2 - √5) ^ 2 - 3) * exp (-2 - √5) = (6 + 4 * √5) * exp (-2 - √5) ∧
    ((-2 + √5) ^ 2 - 3) * exp (-2 + √5) = (6 - 4 * √5) * exp (-2 + √5) := by
  have s5 : √5 ^ 2 = 5 := sq_sqrt (by norm_num)
  have s0 : 0 < √5 := by positivity
  have fac : ∀ y : ℝ, y ^ 2 + 4 * y - 1 = (y - (-2 - √5)) * (y - (-2 + √5)) := fun y => by
    nlinarith [s5]
  have b1 : 2.23605 < √5 := by
    rw [show (2.23605:ℝ) = √(2.23605 ^ 2) by rw [sqrt_sq (by norm_num)]]
    exact sqrt_lt_sqrt (by norm_num) (by norm_num)
  have b2 : √5 < 2.23615 := by
    rw [show (2.23615:ℝ) = √(2.23615 ^ 2) by rw [sqrt_sq (by norm_num)]]
    exact sqrt_lt_sqrt (by norm_num) (by norm_num)
  refine ⟨⟨fun h => ?_, ?_⟩, ⟨fun h => ?_, fun h => ?_⟩, ⟨by linarith, by linarith⟩,
    ⟨by linarith, by linarith⟩, konkavna m2_d1' m2_d2' (convex_Ioo _ _) fun y hy => ?_,
    konveksna m2_d1' m2_d2' (convex_Iio _) fun y hy => ?_,
    konveksna m2_d1' m2_d2' (convex_Ioi _) fun y hy => ?_, ?_, ?_⟩
  · rw [fac] at h
    rcases mul_eq_zero.mp h with h | h
    · left; linarith
    · right; linarith
  · rintro (rfl | rfl) <;> nlinarith [s5]
  · rw [fac] at h
    rcases lt_or_ge x (-2 - √5) with h1 | h1
    · nlinarith
    · rcases lt_or_ge x (-2 + √5) with h2 | h2
      · exact ⟨lt_of_le_of_ne h1 (by rintro rfl; simp at h), h2⟩
      · nlinarith
  · rw [fac]; exact mul_neg_of_pos_of_neg (by linarith [h.1]) (by linarith [h.2])
  · rw [interior_Ioo] at hy
    have h1 : y ^ 2 + 4 * y - 1 < 0 := by
      rw [fac]; exact mul_neg_of_pos_of_neg (by linarith [hy.1]) (by linarith [hy.2])
    exact mul_neg_of_neg_of_pos h1 (exp_pos _)
  · rw [interior_Iio] at hy; have : y < -2 - √5 := hy
    have h1 : 0 < y ^ 2 + 4 * y - 1 := by
      rw [fac]; exact mul_pos_of_neg_of_neg (by linarith) (by linarith)
    exact mul_pos h1 (exp_pos _)
  · rw [interior_Ioi] at hy; have : -2 + √5 < y := hy
    have h1 : 0 < y ^ 2 + 4 * y - 1 := by
      rw [fac]; exact mul_pos (by linarith) (by linarith)
    exact mul_pos h1 (exp_pos _)
  · congr 1; nlinarith [s5]
  · congr 1; nlinarith [s5]
/-- Naloga 2 c), korak 6: f''(x) = 0 ⇔ x² + 4x − 1 = 0 ⇔ x = −2 ∓ √5; −2 − √5 ≐ −4,2361, −2 + √5 ≐ 0,2361.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#matura2-abscisi
besedilo: »c) $f''(x) = 0$ pri $x^2 + 4x - 1 = 0$: $x_{1,2} = -2 \pm \sqrt{5}$, torej $x_1 \doteq -4{,}2361$ in $x_2 \doteq 0{,}2361$.« -/
theorem matura2_abscisi (x : ℝ) : (deriv^[2] M2 x = 0 ↔ x ^ 2 + 4 * x - 1 = 0) ∧ (x ^ 2 + 4 * x - 1 = 0 ↔ x = -2 - √5 ∨ x = -2 + √5) ∧
    |-2 - √5 - (-4.2361)| < 0.00005 ∧ |-2 + √5 - 0.2361| < 0.00005 := by
  obtain ⟨a, -, ⟨b, c⟩, ⟨d, e⟩, -⟩ := matura2_cd x; rw [drugi ⟨m2_d1', m2_d2'⟩]
  exact ⟨mul_eq_zero_iff_right (exp_pos x).ne', a, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith⟩
/-- Pomožno: pozitiven faktor ne spremeni menjave predznaka.
pomozno -/
theorem zp_mul {g p : ℝ → ℝ} {x₀ : ℝ} (h : ZamenjaPredznak g x₀) (hp : ∀ x, 0 < p x) : ZamenjaPredznak (fun x => g x * p x) x₀ := by
  rcases h with ⟨δ, hδ, l, r⟩ | ⟨δ, hδ, l, r⟩
  · exact .inl ⟨δ, hδ, fun x hx => mul_neg_of_neg_of_pos (l x hx) (hp x), fun x hx => mul_pos (r x hx) (hp x)⟩
  · exact .inr ⟨δ, hδ, fun x hx => mul_pos (l x hx) (hp x), fun x hx => mul_neg_of_neg_of_pos (r x hx) (hp x)⟩
/-- Naloga 2 c), korak 7: polinom x² + 4x − 1 = (x − x₁)(x − x₂), x₁ ≠ x₂, v obeh ničlah zamenja predznak, eˣ > 0 ga ne spremeni, zato ga zamenja tudi f''; prevoja sta natanko pri −2 − √5 in −2 + √5.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#matura2-prevoja
besedilo: »c) Ničli kvadratnega polinoma sta enostavni, zato $x^2 + 4x - 1$ v obeh zamenja predznak; faktor $e^x > 0$ predznaka ne spremeni, zato ga zamenja tudi $f''$. Obe točki sta prevoja.« -/
theorem matura2_prevoja : (∀ x : ℝ, x ^ 2 + 4 * x - 1 = (x - (-2 - √5)) * (x - (-2 + √5))) ∧ -2 - √5 ≠ -2 + √5 ∧
    ZamenjaPredznak (fun x : ℝ => x ^ 2 + 4 * x - 1) (-2 - √5) ∧ ZamenjaPredznak (fun x : ℝ => x ^ 2 + 4 * x - 1) (-2 + √5) ∧ (∀ x : ℝ, 0 < exp x) ∧
    ZamenjaPredznak (deriv^[2] M2) (-2 - √5) ∧ ZamenjaPredznak (deriv^[2] M2) (-2 + √5) ∧ ∀ x : ℝ, Prevoj M2 x ↔ x = -2 - √5 ∨ x = -2 + √5 := by
  have s5 : √5 ^ 2 = 5 := sq_sqrt (by norm_num); have s1 : 1 < √5 := by rw [lt_sqrt (by norm_num)]; norm_num
  have fac : ∀ x : ℝ, x ^ 2 + 4 * x - 1 = (x - (-2 - √5)) * (x - (-2 + √5)) := fun x => by linear_combination s5
  have z1 : ZamenjaPredznak (fun x : ℝ => x ^ 2 + 4 * x - 1) (-2 - √5) := by
    refine .inr ⟨1, one_pos, fun x hx => ?_, fun x hx => ?_⟩ <;> beta_reduce <;> rw [fac]
    · exact mul_pos_of_neg_of_neg (by linarith [hx.2]) (by linarith [hx.2])
    · exact mul_neg_of_pos_of_neg (by linarith [hx.1]) (by linarith [hx.2])
  have z2 : ZamenjaPredznak (fun x : ℝ => x ^ 2 + 4 * x - 1) (-2 + √5) := by
    refine .inl ⟨1, one_pos, fun x hx => ?_, fun x hx => ?_⟩ <;> beta_reduce <;> rw [fac]
    · exact mul_neg_of_pos_of_neg (by linarith [hx.1]) (by linarith [hx.2])
    · exact mul_pos (by linarith [hx.1]) (by linarith [hx.1])
  rw [drugi ⟨m2_d1', m2_d2'⟩]
  refine ⟨fac, by linarith, z1, z2, exp_pos, zp_mul z1 exp_pos, zp_mul z2 exp_pos, fun x => ⟨fun h => ?_, ?_⟩⟩
  · exact (matura2_cd x).1.1 ((mul_eq_zero_iff_right (exp_pos x).ne').1 (nicla m2_d1' (m2_d2' x) h))
  · rintro (rfl | rfl)
    · exact prevoj_iz ⟨m2_d1', m2_d2'⟩ (zp_mul z1 exp_pos)
    · exact prevoj_iz ⟨m2_d1', m2_d2'⟩ (zp_mul z2 exp_pos)
/-- Pomožno: 1,266255 < e^(√5 − 2) < 1,266265 in 54,598 < e⁴ < 54,5983.
pomozno -/
theorem eksp_meje : (1.266255 < exp (√5 - 2) ∧ exp (√5 - 2) < 1.266265) ∧ (54.598 < exp 4 ∧ exp 4 < 54.5983) ∧ (2.236067 < √5 ∧ √5 < 2.236068) := by
  have b1 : 2.236067 < √5 := by rw [lt_sqrt (by norm_num)]; norm_num
  have b2 : √5 < 2.236068 := by rw [sqrt_lt' (by norm_num)]; norm_num
  have e4 : exp 4 = exp 1 ^ 4 := by rw [← exp_nat_mul]; norm_num
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, b1, b2⟩
  · refine lt_of_lt_of_le ?_ ((sum_le_exp_of_nonneg (show (0:ℝ) ≤ 0.236067 by norm_num) 7).trans
      (exp_le_exp.mpr (by linarith)))
    norm_num [Finset.sum_range_succ, Nat.factorial]
  · refine lt_of_le_of_lt ((exp_le_exp.mpr (show √5 - 2 ≤ 0.236068 by linarith)).trans
      (exp_bound' (by norm_num) (by norm_num) (show 0 < 7 by norm_num))) ?_
    norm_num [Finset.sum_range_succ, Nat.factorial]
  · rw [e4]; exact lt_of_lt_of_le (by norm_num) (pow_le_pow_left₀ (by norm_num) exp_one_gt_d9.le 4)
  · rw [e4]; exact lt_of_le_of_lt (pow_le_pow_left₀ (exp_pos 1).le exp_one_lt_d9.le 4) (by norm_num)
/-- Naloga 2 c), korak 8: f(x₁) = (6 + 4√5)e^(−2 − √5) ≐ 0,2162 ≐ 0,22 in f(x₂) = (6 − 4√5)e^(−2 + √5) ≐ −3,7282 ≐ −3,73; prevoja P₁(−4,24; 0,22) in P₂(0,24; −3,73).
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#matura2-ordinati
besedilo: »c) $f(x_1) = (6 + 4\sqrt{5})\,e^{-2 - \sqrt{5}} \doteq 0{,}2162$ in $f(x_2) = (6 - 4\sqrt{5})\,e^{-2 + \sqrt{5}} \doteq -3{,}7282$. Prevoja sta $P_1(-4{,}24; 0{,}22)$ in $P_2(0{,}24; -3{,}73)$.« -/
theorem matura2_ordinati : M2 (-2 - √5) = (6 + 4 * √5) * exp (-2 - √5) ∧ |(6 + 4 * √5) * exp (-2 - √5) - 0.2162| < 0.00005 ∧
    M2 (-2 + √5) = (6 - 4 * √5) * exp (-2 + √5) ∧ |(6 - 4 * √5) * exp (-2 + √5) - (-3.7282)| < 0.00005 ∧
    Prevoj M2 (-2 - √5) ∧ |-2 - √5 - (-4.24)| < 0.005 ∧ |(6 + 4 * √5) * exp (-2 - √5) - 0.22| < 0.005 ∧
    Prevoj M2 (-2 + √5) ∧ |-2 + √5 - 0.24| < 0.005 ∧ |(6 - 4 * √5) * exp (-2 + √5) - (-3.73)| < 0.005 := by
  obtain ⟨-, -, -, -, -, -, -, o1, o2⟩ := matura2_cd 0; obtain ⟨-, -, -, -, -, -, -, q⟩ := matura2_prevoja
  obtain ⟨⟨t1, t2⟩, ⟨f1, f2⟩, s1, s2⟩ := eksp_meje; have e2 : exp (-2 + √5) = exp (√5 - 2) := by congr 1; ring
  have e1 : exp (-2 - √5) = 1 / (exp 4 * exp (√5 - 2)) := by rw [← exp_add, one_div, ← exp_neg]; congr 1; ring
  have p : 0 < exp 4 * exp (√5 - 2) := by positivity
  have u1 : 0.21615 < (6 + 4 * √5) * exp (-2 - √5) := by
    rw [e1, mul_one_div, lt_div_iff₀ p]; have : exp 4 * exp (√5 - 2) ≤ 54.5983 * 1.266265 := by gcongr
    linarith
  have u2 : (6 + 4 * √5) * exp (-2 - √5) < 0.21617 := by
    rw [e1, mul_one_div, div_lt_iff₀ p]; have : 54.598 * 1.266255 ≤ exp 4 * exp (√5 - 2) := by gcongr
    linarith
  have w1 : -3.72825 < (6 - 4 * √5) * exp (-2 + √5) := by rw [e2]; nlinarith
  have w2 : (6 - 4 * √5) * exp (-2 + √5) < -3.72816 := by rw [e2]; nlinarith
  refine ⟨o1, ?_, o2, ?_, (q _).2 (.inl rfl), ?_, ?_, (q _).2 (.inr rfl), ?_, ?_⟩ <;> rw [abs_lt] <;>
    constructor <;> linarith

/-! ## Ustna vprašanja -/
/-- Ustno 1: konveksna funkcija je nad tangentami, konkavna pod njimi; f'' > 0 ⇒ konveksna (f' narašča, graf je nad tangentami), g'' < 0 ⇒ konkavna.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#ustno1
besedilo: »Funkcija je na intervalu konveksna, če njen graf tam leži nad vsako svojo tangento, in konkavna, če leži pod njimi. Za dvakrat odvedljivo funkcijo velja: če je $f''(x) > 0$ na intervalu, je $f$ tam konveksna. Če je $f''(x) < 0$ na intervalu, je $f$ tam konkavna. Razlog je, da pri $f'' > 0$ odvod $f'$ narašča, nakloni tangent se večajo in graf se upogiba navzgor, stran od tangent.« -/
theorem ustno1 {f f₁ f₂ g g₁ g₂ : ℝ → ℝ} {D : Set ℝ} (hf : Dvakrat f f₁ f₂) (hg : Dvakrat g g₁ g₂)
    (hD : Convex ℝ D) (hp : ∀ x ∈ interior D, 0 < f₂ x) (hn : ∀ x ∈ interior D, g₂ x < 0) :
    StrictConvexOn ℝ D f ∧ StrictMonoOn f₁ D ∧ NadTangentami f D ∧ StrictConcaveOn ℝ D g ∧ PodTangentami g D :=
  ⟨(poz hf hD hp).2.1, (poz hf hD hp).1, (poz hf hD hp).2.2, (neg hg hD hn).2⟩
example := ustno1 kv.1 kv.2 convex_univ kv_p.1 kv_p.2
/-- Ustno 2: v prevoju f''(x₀) = c obstaja ⇒ c = 0; prevoji so med ničlami f'', menjava predznaka pove, da je tam prevoj; pri x⁴ je f''(0) = 0, f'' = 12x² pozitiven na obeh straneh, v 0 ni prevoja, ampak minimum.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#ustno2
besedilo: »Prevoje iščeš med ničlami drugega odvoda in pri vsaki preveriš, ali $f''$ v njej zamenja predznak. Pri $f(x) = x^4$ je $f''(0) = 0$, a $f''(x) = 12x^2$ je na obeh straneh pozitiven, zato v $(0, 0)$ ni prevoja, ampak minimum.« -/
theorem ustno2 {f f₁ f₂ : ℝ → ℝ} {x₀ x₁ : ℝ} (h : Dvakrat f f₁ f₂) (hp : Prevoj f x₀) (hs : ZamenjaPredznak f₂ x₁) :
    f₂ x₀ = 0 ∧ Prevoj f x₁ ∧ deriv^[2] (fun x : ℝ => x ^ 4) 0 = 0 ∧ (∀ x : ℝ, deriv^[2] (fun x : ℝ => x ^ 4) x = 12 * x ^ 2) ∧
    (∀ x : ℝ, 0 < deriv^[2] (fun x : ℝ => x ^ 4) x ↔ x ≠ 0) ∧ ¬ Prevoj (fun x : ℝ => x ^ 4) 0 ∧ IsLocalMin (fun x : ℝ => x ^ 4) 0 :=
  have n := napaka_kandidatka
  ⟨nicla h.1 (h.2 x₀) hp, prevoj_iz h hs, n.1, n.2.1, n.2.2.1, n.2.2.2.2⟩
example := ustno2 k3 (prevoj_iz k3 (.inl k3_p.2.2)) (.inl k3_p.2.2)
/-- Pomožno: g(a) = 0 in g'(a) > 0 ⇒ g v a zamenja predznak iz − v +.
pomozno -/
theorem minus_plus {g : ℝ → ℝ} {a c : ℝ} (hd : HasDerivAt g c a) (ha : g a = 0) (hc : 0 < c) : MinusPlus g a := by
  have h := eventually_nhdsWithin_sign_eq_of_deriv_pos (by rw [hd.deriv]; exact hc) ha; obtain ⟨δ, hδ, hb⟩ := Metric.eventually_nhds_iff.mp h
  refine ⟨δ, hδ, fun x hx => ?_, fun x hx => ?_⟩
  · have := hb (show dist x a < δ by rw [Real.dist_eq, abs_lt]; constructor <;> linarith [hx.1, hx.2])
    rwa [sign_neg (show x - a < 0 by linarith [hx.2]), sign_eq_neg_one_iff] at this
  · have := hb (show dist x a < δ by rw [Real.dist_eq, abs_lt]; constructor <;> linarith [hx.1, hx.2])
    rwa [sign_pos (show 0 < x - a by linarith [hx.1]), sign_eq_one_iff] at this
/-- Pomožno: g(a) = 0 in g'(a) < 0 ⇒ g v a zamenja predznak iz + v −.
pomozno -/
theorem plus_minus {g : ℝ → ℝ} {a c : ℝ} (hd : HasDerivAt g c a) (ha : g a = 0) (hc : c < 0) : PlusMinus g a := by
  obtain ⟨δ, hδ, l, r⟩ := minus_plus hd.neg (by simp [ha]) (neg_pos.mpr hc)
  exact ⟨δ, hδ, fun x hx => by simpa using l x hx, fun x hx => by simpa using r x hx⟩
/-- Ustno 3: f'(a) = 0, f''(a) > 0 ⇒ f' je tik levo od a negativen, tik desno pozitiven, v a je lokalni minimum; g'(b) = 0, g''(b) < 0 ⇒ g' gre iz + v −, v b je lokalni maksimum; x⁴, −x⁴, x³ (v 0 sta oba odvoda 0): test ne odloči.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#ustno3
besedilo: »Če je $f''(a) > 0$, je v $a$ lokalni minimum: $f'$ v $a$ narašča, zato je tik levo od $a$ negativen, tik desno pa pozitiven. Če je $f''(a) < 0$, je v $a$ lokalni maksimum, ker $f'$ tam preide iz pozitivnih v negativne vrednosti. Če je $f''(a) = 0$, test ne odloči: $x^4$, $-x^4$ in $x^3$ imajo v $0$ po vrsti minimum, maksimum in nobenega ekstrema« -/
theorem ustno3 {f f₁ f₂ g g₁ g₂ : ℝ → ℝ} {a b : ℝ} (hf : Dvakrat f f₁ f₂) (ha : f₁ a = 0) (hp : 0 < f₂ a)
    (hg : Dvakrat g g₁ g₂) (hb : g₁ b = 0) (hn : g₂ b < 0) : IsLocalMin f a ∧ MinusPlus f₁ a ∧ IsLocalMax g b ∧ PlusMinus g₁ b ∧
    (deriv (fun x : ℝ => x ^ 4) 0 = 0 ∧ deriv^[2] (fun x : ℝ => x ^ 4) 0 = 0 ∧ IsLocalMin (fun x : ℝ => x ^ 4) 0) ∧
    (deriv (fun x : ℝ => -x ^ 4) 0 = 0 ∧ deriv^[2] (fun x : ℝ => -x ^ 4) 0 = 0 ∧ IsLocalMax (fun x : ℝ => -x ^ 4) 0) ∧
    (deriv (fun x : ℝ => x ^ 3) 0 = 0 ∧ deriv^[2] (fun x : ℝ => x ^ 3) 0 = 0 ∧ ¬ IsLocalExtr (fun x : ℝ => x ^ 3) 0) :=
  ⟨test_minimum hf.1 hf.2 ha hp, minus_plus (hf.2 a) ha hp, test_maksimum hg.1 hg.2 hb hn, plus_minus (hg.2 b) hb hn, povzetek_ne_odloci⟩
example := ustno3 (a := 0) (b := 0) kv.1 (by norm_num) (by norm_num) kv.2 (by norm_num) (by norm_num)

/-! ## Drugače in Preveri se -/
/-- Drugače: (x³)'' = 6x in (x⁴)'' = 12x², pri obeh je f''(0) = 0.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#drugace-odvoda
besedilo: »kjer je pri obeh $f''(0) = 0$. Izračunaj drugi odvod malo levo in malo desno; $(x^3)'' = 6x$ in $(x^4)'' = 12x^2$.« -/
theorem drugace_odvoda : deriv^[2] (fun x : ℝ => x ^ 3) 0 = 0 ∧ deriv^[2] (fun x : ℝ => x ^ 4) 0 = 0 ∧
    (∀ x : ℝ, deriv^[2] (fun x : ℝ => x ^ 3) x = 6 * x) ∧ ∀ x : ℝ, deriv^[2] (fun x : ℝ => x ^ 4) x = 12 * x ^ 2 := by
  rw [drugi k3, drugi k4.1]; norm_num
/-- Drugače, korak 3: tangenta na x³ v 0 je y = 0; (−0,1)³ = −0,001 < 0, 0,1³ = 0,001 > 0; graf jo preseka.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#drugace-tangenta
besedilo: »Preizkus s tangento: tangenta na $x^3$ v $0$ je os $x$. Vrednost $(-0{,}1)^3 = -0{,}001$ je pod njo, $0{,}1^3 = 0{,}001$ nad njo: tangenta graf res preseka.« -/
theorem drugace_tangenta : HasDerivAt (fun x : ℝ => x ^ 3) 0 0 ∧ (∀ x : ℝ, (0:ℝ) ^ 3 + 0 * (x - 0) = 0) ∧
    (fun x : ℝ => x ^ 3) (-0.1) = -0.001 ∧ (-0.001:ℝ) < 0 ∧ (fun x : ℝ => x ^ 3) 0.1 = 0.001 ∧
    (0:ℝ) < 0.001 ∧ (∀ x : ℝ, x ^ 3 < 0 ↔ x < 0) ∧ ∀ x : ℝ, 0 < x ^ 3 ↔ 0 < x :=
  ⟨(k3.1 0).congr_deriv (by norm_num), fun x => by ring, by norm_num, by norm_num, by norm_num, by norm_num,
    fun _ => Odd.pow_neg_iff (by decide), fun _ => Odd.pow_pos_iff (by decide)⟩
/-- Drugače, korak 4: (±0,1)⁴ = 0,0001; tangenta na x⁴ v 0 je y = 0, graf je povsod drugod nad njo.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#drugace-x4-tangenta
besedilo: »Pri $x^4$ sta obe vrednosti $0{,}0001$ nad osjo $x$: graf leži nad tangento, ne preseka je.« -/
theorem drugace_x4_tangenta : (fun x : ℝ => x ^ 4) (-0.1) = 0.0001 ∧ (fun x : ℝ => x ^ 4) 0.1 = 0.0001 ∧
    (0:ℝ) < 0.0001 ∧ HasDerivAt (fun x : ℝ => x ^ 4) 0 0 ∧ ∀ x : ℝ, 0 < x ^ 4 ↔ x ≠ 0 :=
  ⟨by norm_num, by norm_num, by norm_num, (k4.1.1 0).congr_deriv (by norm_num), fun x => ⟨by rintro h rfl; norm_num at h, fun h => by positivity⟩⟩
/-- Zgodba, splošno pravilo: kjer je f'' > 0, naklon f' raste in f je konveksna.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#zgodba-kotanja
besedilo: »Naklon raste, to je $f'' > 0$: pokrajina je tu konveksna, skodelica.« -/
theorem zgodba_kotanja {f f₁ f₂ : ℝ → ℝ} {D : Set ℝ} (h : Dvakrat f f₁ f₂) (hD : Convex ℝ D)
    (hp : ∀ x ∈ interior D, 0 < f₂ x) : StrictMonoOn f₁ D ∧ StrictConvexOn ℝ D f :=
  ⟨(poz h hD hp).1, (poz h hD hp).2.1⟩
example := zgodba_kotanja kv.1 convex_univ kv_p.1
/-- Zgodba, splošno pravilo: kjer je f'' < 0, se naklon f' manjša in f je konkavna.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#zgodba-greben
besedilo: »Zdaj je $f'' < 0$: pokrajina je konkavna, kupola.« -/
theorem zgodba_greben {f f₁ f₂ : ℝ → ℝ} {D : Set ℝ} (h : Dvakrat f f₁ f₂) (hD : Convex ℝ D)
    (hn : ∀ x ∈ interior D, f₂ x < 0) : StrictAntiOn f₁ D ∧ StrictConcaveOn ℝ D f :=
  ⟨(neg h hD hn).1, (neg h hD hn).2.1⟩
example := zgodba_greben kv.2 convex_univ kv_p.2
/-- Pomožno: −x² (f'' = −2 < 0) levo od 0 narašča, desno pada.
pomozno -/
theorem kv_smer : StrictMonoOn (fun x : ℝ => -x ^ 2) (Iic 0) ∧ StrictAntiOn (fun x : ℝ => -x ^ 2) (Ici 0) := by
  constructor <;> intro x hx y hy hxy <;> simp only [mem_Iic, mem_Ici] at hx hy <;> beta_reduce <;> nlinarith
/-- Preveri se 1: f' < 0 ⇒ f pada; g'' < 0 pove le, da je g konkavna: −x² ima povsod f'' = −2 < 0, levo od 0 pa narašča.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#kviz1-pada
besedilo: »Padanje je predznak prvega odvoda ($f' < 0$). Predznak drugega odvoda pove ukrivljenost.« -/
theorem kviz1_pada {f f₁ g g₁ g₂ : ℝ → ℝ} {D : Set ℝ} (hf : ∀ x, HasDerivAt f (f₁ x) x)
    (hg : Dvakrat g g₁ g₂) (hD : Convex ℝ D) (hp : ∀ x ∈ interior D, f₁ x < 0) (hn : ∀ x ∈ interior D, g₂ x < 0) :
    StrictAntiOn f D ∧ StrictConcaveOn ℝ D g ∧ (∀ x : ℝ, deriv^[2] (fun x : ℝ => -x ^ 2) x < 0) ∧ StrictMonoOn (fun x : ℝ => -x ^ 2) (Iic 0) :=
  ⟨strictAntiOn_of_deriv_neg hD (fun x _ => (hf x).continuousAt.continuousWithinAt)
    fun x hx => by rw [(hf x).deriv]; exact hp x hx, (neg hg hD hn).2.1, fun x => by rw [drugi kv.2]; norm_num, kv_smer.1⟩
example := kviz1_pada (f := fun x : ℝ => -x) (f₁ := fun _ => -1) (fun x => (hasDerivAt_id' x).neg) kv.2 convex_univ
  (fun _ _ => by norm_num) kv_p.2
/-- Preveri se 1: nad tangentami leži graf pri f'' > 0; pri g'' < 0 (in vsaj dveh točkah) ne leži nad njimi.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#kviz1-imeni
besedilo: »nad tangentami (skodelica) leži graf pri $f'' > 0$.« -/
theorem kviz1_imeni {f f₁ f₂ g g₁ g₂ : ℝ → ℝ} {D : Set ℝ} {x y : ℝ} (hf : Dvakrat f f₁ f₂)
    (hg : Dvakrat g g₁ g₂) (hD : Convex ℝ D) (hp : ∀ x ∈ interior D, 0 < f₂ x)
    (hn : ∀ x ∈ interior D, g₂ x < 0) (hx : x ∈ D) (hy : y ∈ D) (hxy : x ≠ y) : NadTangentami f D ∧ ¬ NadTangentami g D :=
  ⟨(poz hf hD hp).2.2, fun h => lt_asymm (h x hx y hy hxy _ (hg.1 x))
    ((neg hg hD hn).2.2 x hx y hy hxy _ (hg.1 x))⟩
example := kviz1_imeni kv.1 kv.2 convex_univ kv_p.1 kv_p.2 (Set.mem_univ 0) (Set.mem_univ 1) (by norm_num)
/-- Preveri se 1, razlaga: f'' < 0 ⇒ f' pada in graf je pod tangentami; f pri tem lahko narašča ali pada (−x²).
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#kviz1
besedilo: »$f'' < 0$ pomeni, da odvod $f'$ pada, nakloni tangent se manjšajo in graf se upogiba navzdol, pod tangente. Funkcija pri tem lahko narašča ali pada.« -/
theorem kviz1 {f f₁ f₂ : ℝ → ℝ} {D : Set ℝ} (h : Dvakrat f f₁ f₂) (hD : Convex ℝ D) (hn : ∀ x ∈ interior D, f₂ x < 0) :
    StrictAntiOn f₁ D ∧ PodTangentami f D ∧ (∀ x : ℝ, deriv^[2] (fun x : ℝ => -x ^ 2) x < 0) ∧
    StrictMonoOn (fun x : ℝ => -x ^ 2) (Iic 0) ∧ StrictAntiOn (fun x : ℝ => -x ^ 2) (Ici 0) :=
  ⟨(neg h hD hn).1, (neg h hD hn).2.2, fun x => by rw [drugi kv.2]; norm_num, kv_smer⟩
example := kviz1 kv.2 convex_univ kv_p.2
/-- Drugače (tabela): (x³)'' = 6x da −0,6, 0, 0,6; (x⁴)'' = 12x² da 0,12, 0, 0,12; (−0,1)³ = −0,001 je pod
tangento y = 0, 0,1³ = 0,001 nad njo; (±0,1)⁴ = 0,0001.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#drugace
besedilo: »| $-0{,}1$ | $-0{,}6$ | $0{,}12$ | | $0$ | $0$ | $0$ | | $0{,}1$ | $0{,}6$ | $0{,}12$ | 1. Pri $x^3$ se predznak zamenja iz $-$ v $+$: v $(0, 0)$ je prevoj. 2. Pri $x^4$ je predznak na obeh straneh $+$: prevoja ni, funkcija je povsod konveksna. 3. Preizkus s tangento: tangenta na $x^3$ v $0$ je os $x$. Vrednost $(-0{,}1)^3 = -0{,}001$ je pod njo, $0{,}1^3 = 0{,}001$ nad njo: tangenta graf res preseka. 4. Pri $x^4$ sta obe vrednosti $0{,}0001$ nad osjo $x$: graf leži nad tangento, ne preseka je.« -/
theorem drugace :
    (6:ℝ) * (-0.1) = -0.6 ∧ (6:ℝ) * 0 = 0 ∧ (6:ℝ) * 0.1 = 0.6 ∧ (12:ℝ) * (-0.1) ^ 2 = 0.12 ∧
    (12:ℝ) * 0 ^ 2 = 0 ∧ (12:ℝ) * 0.1 ^ 2 = 0.12 ∧ (-0.1:ℝ) ^ 3 = -0.001 ∧ (0.1:ℝ) ^ 3 = 0.001 ∧
    (-0.1:ℝ) ^ 4 = 0.0001 ∧ (0.1:ℝ) ^ 4 = 0.0001 := by norm_num
/-- Preveri se 2: za f' = x² − 3x + 1 je f'' = 2x − 3 = 0 ⇔ x = 1,5; f' ima tam najmanjšo vrednost −1,25;
ničli f' sta (3 ± √5)/2 ≈ 0,4 in 2,6.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#kviz2
besedilo: »V prevoju ima $f'$ ekstrem. Najnižja točka parabole je na sredini med ničlama, pri $x = 1{,}5$.« -/
theorem kviz2 (x : ℝ) :
    HasDerivAt (fun x : ℝ => x ^ 2 - 3 * x + 1) (2 * x - 3) x ∧ (2 * x - 3 = 0 ↔ x = 1.5) ∧
    -1.25 ≤ x ^ 2 - 3 * x + 1 ∧ (1.5:ℝ) ^ 2 - 3 * 1.5 + 1 = -1.25 ∧
    (x ^ 2 - 3 * x + 1 = 0 ↔ x = (3 - √5) / 2 ∨ x = (3 + √5) / 2) ∧
    (0.35 < (3 - √5) / 2 ∧ (3 - √5) / 2 < 0.45) ∧ (2.55 < (3 + √5) / 2 ∧ (3 + √5) / 2 < 2.65) := by
  have s5 : √5 ^ 2 = 5 := sq_sqrt (by norm_num)
  have b1 : 2.1 < √5 := by
    rw [show (2.1:ℝ) = √(2.1 ^ 2) by rw [sqrt_sq (by norm_num)]]
    exact sqrt_lt_sqrt (by norm_num) (by norm_num)
  have b2 : √5 < 2.3 := by
    rw [show (2.3:ℝ) = √(2.3 ^ 2) by rw [sqrt_sq (by norm_num)]]
    exact sqrt_lt_sqrt (by norm_num) (by norm_num)
  refine ⟨?_, ⟨fun h => by linarith, fun h => by subst h; norm_num⟩, by nlinarith [sq_nonneg (x - 1.5)],
    by norm_num, ⟨fun h => ?_, ?_⟩, ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  · exact (((hasDerivAt_pow 2 x).sub ((hasDerivAt_id' x).const_mul 3)).add_const 1).congr_deriv
      (by push_cast; ring)
  · have : (x - (3 - √5) / 2) * (x - (3 + √5) / 2) = 0 := by nlinarith [s5]
    rcases mul_eq_zero.mp this with h | h
    · left; linarith
    · right; linarith
  · rintro (rfl | rfl) <;> nlinarith [s5]
/-- Preveri se 3: x³ ima v 0 vodoravno tangento (f'(0) = 0) in prevoj, ker f'' zamenja predznak.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#kviz3-vodoravna
besedilo: »Lahko je: $x^3$ ima v $0$ vodoravno tangento in prevoj. Odloča predznak $f''$, ne $f'$.« -/
theorem kviz3_vodoravna : HasDerivAt (fun x : ℝ => x ^ 3) 0 0 ∧ Prevoj (fun x : ℝ => x ^ 3) 0 ∧
    ZamenjaPredznak (deriv^[2] (fun x : ℝ => x ^ 3)) 0 := by
  rw [drugi k3]; exact ⟨(k3.1 0).congr_deriv (by norm_num), prevoj_iz k3 (.inl k3_p.2.2), .inl k3_p.2.2⟩
/-- Preveri se 3: če f''(x₀) obstaja in je v x₀ prevoj, je f''(x₀) = 0 (torej ≠ 0 ni mogoče); pogoj ni zadosten (x⁴).
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#kviz3-potreben
besedilo: »če $f''(x_0)$ obstaja, je v prevoju vedno $f''(x_0) = 0$. Ta pogoj je potreben, ni pa zadosten.« -/
theorem kviz3_potreben {f : ℝ → ℝ} {x₀ : ℝ} (h : Differentiable ℝ f) (hc : DifferentiableAt ℝ (deriv f) x₀) (hp : Prevoj f x₀) :
    deriv (deriv f) x₀ = 0 ∧ deriv (deriv (fun x : ℝ => x ^ 4)) 0 = 0 ∧ ¬ Prevoj (fun x : ℝ => x ^ 4) 0 :=
  ⟨nicla (fun x => (h x).hasDerivAt) hc.hasDerivAt hp, x4_nicla.2, napaka_kandidatka.2.2.2.2.1⟩
example := kviz3_potreben (f := fun x : ℝ => x ^ 3) (x₀ := 0) (by fun_prop)
  (by rw [prvi k3]; exact (k3.2 0).differentiableAt) (prevoj_iz k3 (.inl k3_p.2.2))
/-- Pomožno: x³ + kx² + 1 ima f' = 3x² + 2kx in f'' = 6x + 2k.
pomozno -/
theorem k3k (k : ℝ) : Dvakrat (fun x : ℝ => x ^ 3 + k * x ^ 2 + 1) (fun x => 3 * x ^ 2 + 2 * k * x) (fun x => 6 * x + 2 * k) :=
  ⟨fun x => (((hasDerivAt_pow 3 x).add ((hasDerivAt_pow 2 x).const_mul k)).add_const 1).congr_deriv
      (by push_cast; ring), fun x => (((hasDerivAt_pow 2 x).const_mul 3).add ((hasDerivAt_id' x).const_mul (2 * k))).congr_deriv
      (by push_cast; ring)⟩
/-- Preveri se 4 (−3): f'(2) = 0 da k = −3 (stacionarna točka), prevoj pri 2 pa zahteva f''(2) = 0, torej k = −6; za k = −3 v 2 ni prevoja.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#kviz4-stacionarna
besedilo: »Rešil si $f'(2) = 0$ in dobil stacionarno točko.« -/
theorem kviz4_stacionarna (k : ℝ) : (deriv (fun x : ℝ => x ^ 3 + k * x ^ 2 + 1) 2 = 0 ↔ k = -3) ∧
    (deriv^[2] (fun x : ℝ => x ^ 3 + k * x ^ 2 + 1) 2 = 0 ↔ k = -6) ∧ (Prevoj (fun x : ℝ => x ^ 3 + k * x ^ 2 + 1) 2 ↔ k = -6) ∧
    ¬ Prevoj (fun x : ℝ => x ^ 3 + (-3) * x ^ 2 + 1) 2 := by
  have p : ∀ k : ℝ, Prevoj (fun x : ℝ => x ^ 3 + k * x ^ 2 + 1) 2 → k = -6 := fun k h => by
    have := nicla (k3k k).1 ((k3k k).2 2) h
    linarith
  rw [prvi (k3k k), drugi (k3k k)]
  refine ⟨?_, ?_, ⟨p k, ?_⟩, fun h => by linarith [p _ h]⟩
  iterate 2 · constructor <;> intro h <;> beta_reduce at * <;> linarith
  · rintro rfl; exact prevoj_iz (k3k _) (.inl ⟨1, one_pos, fun x hx => by beta_reduce; linarith [hx.2], fun x hx => by beta_reduce; linarith [hx.1]⟩)
/-- Preveri se 4 (6): 12 + 2k = 0 ⇔ k = −6; za k = 6 v 2 ni prevoja.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#kviz4-predznak
besedilo: »Predznak: iz $12 + 2k = 0$ sledi $k = -6$.« -/
theorem kviz4_predznak : (∀ k : ℝ, 12 + 2 * k = 0 ↔ k = -6) ∧ ¬ Prevoj (fun x : ℝ => x ^ 3 + 6 * x ^ 2 + 1) 2 :=
  ⟨fun k => ⟨fun h => by linarith, fun h => by subst h; norm_num⟩, fun h => absurd ((kviz4_stacionarna 6).2.2.1.1 h) (by norm_num)⟩
/-- Preveri se 4: za f(x) = x³ + kx² + 1 je f''(x) = 6x + 2k; f''(2) = 12 + 2k = 0 ⇔ k = −6, takrat je
f'' = 6x − 12, ki v 2 zamenja predznak; (napačno: f'(2) = 12 + 4k = 0 da k = −3).
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#kviz4
besedilo: »$f''(x) = 6x + 2k$. Iz $f''(2) = 12 + 2k = 0$ sledi $k = -6$. Takrat je $f''(x) = 6x - 12$, ki pri $x = 2$ res zamenja predznak.« -/
theorem kviz4 (k x : ℝ) :
    deriv^[2] (fun x : ℝ => x ^ 3 + k * x ^ 2 + 1) x = 6 * x + 2 * k ∧ (6 * 2 + 2 * k = 0 ↔ k = -6) ∧
    (x < 2 → 6 * x - 12 < 0) ∧ (2 < x → 0 < 6 * x - 12) ∧ (3 * 2 ^ 2 + 2 * k * 2 = 0 ↔ k = -3) := by
  refine ⟨drugi_odvod (f₁ := fun x => 3 * x ^ 2 + 2 * k * x) (f₂ := fun x => 6 * x + 2 * k)
    (fun x => (((hasDerivAt_pow 3 x).add ((hasDerivAt_pow 2 x).const_mul k)).add_const 1).congr_deriv
      (by push_cast; ring))
    (fun x => (((hasDerivAt_pow 2 x).const_mul 3).add ((hasDerivAt_id' x).const_mul (2 * k))).congr_deriv
      (by push_cast; ring)) x,
    ⟨fun h => by linarith, fun h => by subst h; norm_num⟩, fun h => by linarith, fun h => by linarith,
    ⟨fun h => by linarith, fun h => by subst h; norm_num⟩⟩

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/
/-- Preveri se 5, razlaga (splošno za svetlost L z L'' < 0 pred t₀ in L'' > 0 po njem): pred t₀ se L' manjša, graf je konkaven; po t₀ L' raste, graf je konveksen; v t₀ je prevoj in L' ima tam minimum na [a, b].
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#kviz5
besedilo: »Dokler padanje pospešuje, se $L'$ manjša ($L'' < 0$, graf konkaven); potem se padanje umirja ($L'' > 0$, graf konveksen). Menjava je prevoj, v njem ima $L'$ minimum.« -/
theorem kviz5 {L L₁ L₂ : ℝ → ℝ} {a b t₀ : ℝ} (h : Dvakrat L L₁ L₂) (ha : a < t₀) (hb : t₀ < b)
    (hl : ∀ t ∈ Ioo a t₀, L₂ t < 0) (hr : ∀ t ∈ Ioo t₀ b, 0 < L₂ t) :
    StrictAntiOn L₁ (Icc a t₀) ∧ StrictConcaveOn ℝ (Icc a t₀) L ∧ StrictMonoOn L₁ (Icc t₀ b) ∧
    StrictConvexOn ℝ (Icc t₀ b) L ∧ Prevoj L t₀ ∧ IsMinOn L₁ (Icc a b) t₀ := by
  have n := neg h (convex_Icc a t₀) (by rwa [interior_Icc]); have m := poz h (convex_Icc t₀ b) (by rwa [interior_Icc])
  refine ⟨n.1, n.2.1, m.1, m.2.1, prevoj_iz h (.inl ⟨min (t₀ - a) (b - t₀), lt_min (by linarith) (by linarith),
    fun t ht => hl t ⟨?_, ht.2⟩, fun t ht => hr t ⟨ht.1, ?_⟩⟩), fun t ht => ?_⟩
  · linarith [ht.1, min_le_left (t₀ - a) (b - t₀)]
  · linarith [ht.2, min_le_right (t₀ - a) (b - t₀)]
  · show L₁ t₀ ≤ L₁ t
    rcases le_total t t₀ with h1 | h1
    · exact n.1.antitoneOn ⟨ht.1, h1⟩ ⟨ha.le, le_rfl⟩ h1
    · exact m.1.monotoneOn ⟨le_rfl, hb.le⟩ ⟨h1, ht.2⟩ h1
example := kviz5 (a := -1) (b := 1) (t₀ := 0) k3m (by norm_num) (by norm_num) (fun t ht => by linarith [ht.2])
  (fun t ht => by linarith [ht.1])
/-- Preveri se 5: ko svetlost pada (L' < 0) sprva vse hitreje, potem vse počasneje, je L'(t₀) najbolj negativen (najmanjši), ne 0.
trditev: MAT-SS-4/drugi-odvod-prevoj-in-konveksnost#kviz5-ne-nic
besedilo: »Ko pada najhitreje, je $L'$ najbolj negativen, ne $0$.« -/
theorem kviz5_ne_nic {L L₁ L₂ : ℝ → ℝ} {a b t₀ : ℝ} (h : Dvakrat L L₁ L₂) (ha : a < t₀) (hb : t₀ < b)
    (hl : ∀ t ∈ Ioo a t₀, L₂ t < 0) (hr : ∀ t ∈ Ioo t₀ b, 0 < L₂ t) (hpada : ∀ t ∈ Ioo a b, L₁ t < 0) :
    IsMinOn L₁ (Icc a b) t₀ ∧ L₁ t₀ < 0 ∧ L₁ t₀ ≠ 0 :=
  have n := hpada t₀ ⟨ha, hb⟩
  ⟨(kviz5 h ha hb hl hr).2.2.2.2.2, n, n.ne⟩
example := kviz5_ne_nic (a := -1) (b := 1) (t₀ := 0) k3m (by norm_num) (by norm_num) (fun t ht => by linarith [ht.2])
  (fun t ht => by linarith [ht.1]) (fun t ht => by nlinarith [ht.1, ht.2])

/-! ## Primeri izpolnljivosti (izreki prvega dela, uporabljeni na x², −x², x³, x⁴ in pri x = 1) -/

example := drugi_odvod k3.1 k3.2 1
example := konveksna kv.1.1 kv.1.2 convex_univ kv_p.1
example := konkavna kv.2.1 kv.2.2 convex_univ kv_p.2
example := nad_tangento (hf := (poz kv.1 convex_univ kv_p.1).2.1.convexOn) (hx := Set.mem_univ 0) (hy := Set.mem_univ 1) (hd := kv.1.1 0)
example := pod_tangento (hf := (neg kv.2 convex_univ kv_p.2).2.1.concaveOn) (hx := Set.mem_univ 0) (hy := Set.mem_univ 1) (hd := kv.2.1 0)
example := prevoj_potrebni_pogoj (hδ := one_pos) (hd := prevoj_x3.1) (hs := Or.inl ⟨prevoj_x3.2.1, prevoj_x3.2.2.1⟩)
example := test_minimum (a := 0) kv.1.1 kv.1.2 (by norm_num) (by norm_num)
example := test_maksimum (a := 0) kv.2.1 kv.2.2 (by norm_num) (by norm_num)
example := ln_konkavna 1 one_pos
example := tri_tangente.2.2.2.2.1 (-1) (by norm_num)
example := tri_tangente.2.2.2.2.2.2.2.1 1 (by norm_num)
example := prevoj_x3.2.2.1 (1 / 2) (by norm_num)
example := x4_brez_prevoja.2.2.1 1 (by norm_num)
example := ena_skozi_x 1 one_ne_zero
example := (matura1_c 0).2.2.2.2.2.2.2.1 1 (by norm_num) (by norm_num)
example := (kviz4 (-6) 1).2.2.1 (by norm_num)

end Evklid.Lekcije.MAT_SS_4.DrugiOdvodPrevojInKonveksnost
