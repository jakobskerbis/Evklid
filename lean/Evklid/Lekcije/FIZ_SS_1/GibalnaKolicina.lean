/-
vir: content/lessons/FIZ-SS-1/gibalna-kolicina.md
sha256: 089fed45c44318fb68ae285c0b4a821806410fbf9c7b9be04701c64ca0d0c098
Model: količine so realna števila v osnovnih enotah SI (kg, m/s, s, N); enote so izpuščene. Gibanje po premici: predznak hitrosti
je smer. `p m v` = m·v; izreka o sunku in ohranitvi sta izpeljana iz Newtonovih zakonov (predpostavke) tudi za vektorje
(E je poljuben normiran prostor) in za sile, ki se s časom spreminjajo. `Sunek F dt m v u` je izrek o gibalni količini
F·Δt = m·u − m·v za povprečno silo F, `Ohr` je ohranitev skupne gibalne količine dveh teles, `Sprimeta` ohranitev s skupno hitrostjo,
`ProzniTrk` ohranitev in enaka hitrost razmikanja kot približevanja. `g` je gram v kg, `ms` milisekunda v s. Enote kot
potence (kg, m, s) so vektorji eksponentov. »≈« in »okoli« sta dokazana z mejami na zapisana mesta (1100 in 1500 na stotice).
Ni v Leanu: izmerjeni podatki (kapljica, toča, živali), poskus z drsenjem kosov ledu in meritve trkov, da Newtonova zakona
veljata za resnična telesa, zanemaritve (trenje, upor, teža), kateri resnični trki so prožni, risbe, navodila za aplikacijo in
simulacijo, zakaj nastane vdolbina, da mačka z držo ne spremeni teže ali hitrosti doskoka.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_1.GibalnaKolicina

/-- Gibalna količina telesa z maso m in hitrostjo v (s predznakom). -/
def p (m v : ℝ) : ℝ := m * v

/-- Izrek o gibalni količini za povprečno silo F v času dt: hitrost se spremeni od v do u. -/
def Sunek (F dt m v u : ℝ) : Prop := F * dt = p m u - p m v

/-- Vsota gibalnih količin dveh teles je po trku (u₁, u₂) enaka kot pred njim (v₁, v₂). -/
def Ohr (m₁ m₂ v₁ v₂ u₁ u₂ : ℝ) : Prop := p m₁ v₁ + p m₂ v₂ = p m₁ u₁ + p m₂ u₂

/-- Popolnoma neprožni trk: ohranitev in skupna hitrost w. -/
def Sprimeta (m₁ m₂ v₁ v₂ w : ℝ) : Prop := Ohr m₁ m₂ v₁ v₂ w w

/-- Prožni trk: ohranitev, razmikanje po trku je enako hitro kot približevanje pred njim. -/
def ProzniTrk (m₁ m₂ v₁ v₂ u₁ u₂ : ℝ) : Prop := Ohr m₁ m₂ v₁ v₂ u₁ u₂ ∧ u₂ - u₁ = v₁ - v₂

/-- Gram v kilogramih. -/
noncomputable def g : ℝ := 1 / 1000

/-- Milisekunda v sekundah. -/
noncomputable def ms : ℝ := 1 / 1000

/-- Skupna hitrost je natanko določena.
pomozno -/
theorem skupna {m₁ m₂ v₁ v₂ w : ℝ} (h : 0 < m₁ + m₂) :
    Sprimeta m₁ m₂ v₁ v₂ w ↔ w = (m₁ * v₁ + m₂ * v₂) / (m₁ + m₂) := by
  rw [eq_div_iff h.ne']
  unfold Sprimeta Ohr p
  constructor <;> intro h <;> linarith

/-- Povprečna sila iz izreka.
pomozno -/
theorem sila {F dt m v u : ℝ} (h : dt ≠ 0) : Sunek F dt m v u ↔ F = m * (u - v) / dt := by
  rw [eq_div_iff h, Sunek, p, p, mul_sub]

/-! ## Razlaga 1 in 2 -/

/-- 1. Iz 2. Newtonovega zakona F = m·a in ustavljanja v − a·t = 0: a = F/m, t = v/a = m·v/F; stolpec časov v tabeli.
trditev: FIZ-SS-1/gibalna-kolicina#ustavljanje
besedilo: »Čas ustavljanja izračunamo iz $a = \dfrac{F}{m}$ in $t = \dfrac{v}{a}$:« -/
theorem ustavljanje (F m v a t : ℝ) (hF : 0 < F) (hm : 0 < m) (hN : F = m * a) (hu : v - a * t = 0) :
    a = F / m ∧ t = v / a ∧ t = m * v / F ∧
      (0.5 * 6 / 3 : ℝ) = 1 ∧ (1 * 3 / 3 : ℝ) = 1 ∧ (1.5 * 2 / 3 : ℝ) = 1 ∧ (1.5 * 4 / 3 : ℝ) = 2 := by
  have ha : a ≠ 0 := by rintro rfl; simp at hN; exact hF.ne' hN
  refine ⟨by rw [eq_div_iff hm.ne']; linarith, by rw [eq_div_iff ha]; linarith, ?_, by norm_num, by norm_num, by norm_num,
    by norm_num⟩
  rw [eq_div_iff hF.ne', hN]; linear_combination -m * hu

example := ustavljanje 3 0.5 6 6 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kosi A, B, C in D: zmnožki m·v; pri isti sili je čas ustavljanja sorazmeren z m·v.
trditev: FIZ-SS-1/gibalna-kolicina#tabela-zmnozek
besedilo: »Zmnožek $m \cdot v$ je pri vseh treh enak, $3\,\mathrm{kg\,m/s}$. Kos D ima zmnožek dvakrat večji in potrebuje dvakrat več časa.« -/
theorem tabela_zmnozek (t : ℝ) (ht : 3 * t = p 1.5 4) :
    p 0.5 6 = 3 ∧ p 1 3 = 3 ∧ p 1.5 2 = 3 ∧ p 1.5 4 = 2 * 3 ∧ t = 2 * 1 := by
  norm_num [p] at *; linarith

example := tabela_zmnozek 2 (by norm_num [p])

/-- Premisli: 2 kg pri 4,5 m/s in sila 3 N; trikratni zmnožek pomeni trikratni čas (kos A se ustavi v 1 s).
trditev: FIZ-SS-1/gibalna-kolicina#premisli-tri-sekunde
besedilo: »$3\,\mathrm{s}$. Zmnožek $m \cdot v$ je $9\,\mathrm{kg\,m/s}$, kar je trikrat več kot pri kosih A, B in C, zato traja ustavljanje trikrat dlje.« -/
theorem premisli_tri_sekunde (t t₁ : ℝ) (h : 3 * t = p 2 4.5) (h₁ : 3 * t₁ = p 0.5 6) :
    t = 3 ∧ p 2 4.5 = 9 ∧ p 2 4.5 = 3 * p 0.5 6 ∧ t = 3 * t₁ := by
  norm_num [p] at *; exact ⟨by linarith, by linarith⟩

example := premisli_tri_sekunde 3 1 (by norm_num [p]) (by norm_num [p])

/-- 2. Za m > 0 je m·v natanko vektor, ki kaže v smer hitrosti in ima velikost m·|v|.
trditev: FIZ-SS-1/gibalna-kolicina#vektor
besedilo: »$$\vec p = m\,\vec v$$« -/
theorem vektor {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (m : ℝ) (hm : 0 < m) (q v : E) :
    q = m • v ↔ SameRay ℝ q v ∧ ‖q‖ = m * ‖v‖ := by
  constructor
  · rintro rfl
    exact ⟨SameRay.sameRay_pos_smul_left v hm, by rw [norm_smul, Real.norm_eq_abs, abs_of_pos hm]⟩
  · rintro ⟨h1, h2⟩
    by_cases hv : v = 0
    · subst hv; simpa using h2
    · have h3 := sameRay_iff_norm_smul_eq.1 h1
      have h4 : ‖v‖ ≠ 0 := norm_ne_zero_iff.2 hv
      rw [h2, mul_comm, mul_smul] at h3
      exact (smul_right_injective E h4 h3).symm

example := vektor 2 (by norm_num) (6 : ℝ) 3

/-- 2. Smer hitrosti in enota: kg·m/s in N·s = (kg·m/s²)·s imata iste eksponente (kg, m, s).
trditev: FIZ-SS-1/gibalna-kolicina#smer-enota
besedilo: »Je vektor in kaže v smer hitrosti. Enota je $\mathrm{kg\,m/s}$, kar je isto kot $\mathrm{N\,s}$.« -/
theorem smer_enota {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (m : ℝ) (hm : 0 < m) (v : E) :
    SameRay ℝ (m • v) v ∧ (![1, 0, 0] + ![0, 1, 0] - ![0, 0, 1] : Fin 3 → ℤ) = ![1, 1, -2] + ![0, 0, 1] :=
  ⟨SameRay.sameRay_pos_smul_left v hm, by decide⟩

example := smer_enota 2 (by norm_num) (3 : ℝ)

/-- 2. Hitrost v nasprotno smer (v < 0) da pri m > 0 negativno gibalno količino.
trditev: FIZ-SS-1/gibalna-kolicina#negativna
besedilo: »Gibalna količina v nasprotni smeri je negativna.« -/
theorem negativna (m v : ℝ) (hm : 0 < m) : p m v < 0 ↔ v < 0 := by
  unfold p; exact ⟨fun h => (mul_neg_iff.1 h).elim (fun h => h.2) (fun h => absurd hm h.1.not_gt), mul_neg_of_pos_of_neg hm⟩

example := negativna 2 (-3) (by norm_num)

/-! ## Razlaga 3: izrek o gibalni količini -/

/-- 3. Iz 2. Newtonovega zakona F = m·a in a = Δv/Δt sledi F·Δt = m·Δv = Δp; pri ustavljanju (velikosti) F·t = m·v.
trditev: FIZ-SS-1/gibalna-kolicina#izpeljava
besedilo: »Iz tabele sledi $F \cdot t = m \cdot v$. Ni naključje. Po 2. Newtonovem zakonu je rezultanta sil $F = m\,a$ (prej $F_\mathrm{r}$, tu krajše $F$), pospešek pa je $a = \dfrac{\Delta v}{\Delta t}$. Torej $F\,\Delta t = m\,\Delta v$.« -/
theorem izpeljava (F m a v u dt : ℝ) (hdt : 0 < dt) (hN : F = m * a) (ha : a = (u - v) / dt) :
    F * dt = m * (u - v) ∧ (v = 0 → F * dt = m * u) := by
  subst hN ha
  have h : m * ((u - v) / dt) * dt = m * (u - v) := by field_simp
  exact ⟨h, fun h0 => by rw [h, h0, sub_zero]⟩

example := (izpeljava 3 0.5 6 0 6 1 (by norm_num) (by norm_num) (by norm_num)).2 rfl

/-- 3. Stalna rezultanta F: po 2. Newtonovem zakonu je odvod hitrosti a z F = m·a; sunek je sprememba gibalne količine.
trditev: FIZ-SS-1/gibalna-kolicina#izrek
besedilo: »$$F\,\Delta t = \Delta p$$« -/
theorem izrek (F m a : ℝ) (v : ℝ → ℝ) (hN : F = m * a) (hv : ∀ t, HasDerivAt v a t) (t dt : ℝ) :
    F * dt = p m (v (t + dt)) - p m (v t) := by
  have h := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := t) (b := t + dt) (fun u _ => hv u)
    (continuous_const.intervalIntegrable _ _)
  simp only [intervalIntegral.integral_const, smul_eq_mul, add_sub_cancel_left] at h
  rw [hN, p, p, ← mul_sub, ← h]; ring

example := izrek 6 2 3 (fun t => t * 3) (by norm_num) (fun t => by simpa using (hasDerivAt_id t).mul_const (3 : ℝ)) 0 1

/-- 3. Tudi za vektorje in spremenljivo silo: ∫ F dt = m·v(t₂) − m·v(t₁); F(t) = m·a(t) je 2. Newtonov zakon.
trditev: FIZ-SS-1/gibalna-kolicina#sunek-vektorji
besedilo: »Sunek rezultante sil je enak spremembi gibalne količine telesa, $\Delta p = p' - p$ (črtica pomeni »po«).« -/
theorem sunek_vektorji {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] (m : ℝ) (v a F : ℝ → E)
    (hv : ∀ t, HasDerivAt v (a t) t) (hN : ∀ t, F t = m • a t) (hc : Continuous F) (t₁ t₂ : ℝ) :
    ∫ t in t₁..t₂, F t = m • v t₂ - m • v t₁ :=
  intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => by rw [hN t]; exact (hv t).const_smul m)
    (hc.intervalIntegrable _ _)

example := sunek_vektorji 2 (fun t => t * 3) (fun _ => (3 : ℝ)) (fun _ => 6)
  (fun t => by simpa using (hasDerivAt_id t).mul_const (3 : ℝ)) (fun _ => by norm_num) continuous_const 0 1

/-- 3. Pri isti spremembi Δp > 0 daljši čas pomeni manjšo silo; kuna: 1,5 · 4 = 6, sili 6/0,05 = 120 in 6/0,2 = 30 (velikosti).
trditev: FIZ-SS-1/gibalna-kolicina#kuna
besedilo: »Kadar mora telo izgubiti določeno gibalno količino, je sila tem manjša, čim daljši je čas ustavljanja. Kuna z maso $1{,}5\,\mathrm{kg}$ skoči z veje in pristane s hitrostjo $4\,\mathrm{m/s}$. Izgubiti mora gibalno količino $6\,\mathrm{N\,s}$. S togimi nogami se ustavi v $0{,}05\,\mathrm{s}$, z upogibanjem nog v $0{,}2\,\mathrm{s}$. Povprečna rezultanta sil nanjo je $F = \dfrac{\Delta p}{\Delta t}$: s togimi nogami $120\,\mathrm{N}$, z upognjenimi le $30\,\mathrm{N}$.« -/
theorem kuna (dp F₁ F₂ t₁ t₂ Ft Fu : ℝ) (hp : 0 < dp) (h1 : 0 < t₁) (h2 : 0 < t₂) (hF1 : F₁ * t₁ = dp)
    (hF2 : F₂ * t₂ = dp) (ht : Ft * 0.05 = p 1.5 4) (hu : Fu * 0.2 = p 1.5 4) :
    F₁ = dp / t₁ ∧ (F₂ < F₁ ↔ t₁ < t₂) ∧ p 1.5 4 = 6 ∧ Ft = 120 ∧ Fu = 30 := by
  have e1 := eq_div_of_mul_eq h1.ne' hF1
  have e2 := eq_div_of_mul_eq h2.ne' hF2
  refine ⟨e1, by rw [e1, e2, div_lt_div_iff_of_pos_left hp h2 h1], by norm_num [p], ?_, ?_⟩
  · norm_num [p] at ht; linarith
  · norm_num [p] at hu; linarith

example := kuna 6 6 3 1 2 120 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [p])
  (by norm_num [p])

/-- Drsnik: ploščina pravokotnika F·Δt je integral stalne sile; pri ploščini 6 N s so sile 60, 15 in 30 = 120/4.
trditev: FIZ-SS-1/gibalna-kolicina#drsnik
besedilo: »Ploščina ostane $6\,\mathrm{N\,s}$, sila pa pada: pri $0{,}1\,\mathrm{s}$ je $60\,\mathrm{N}$, pri $0{,}4\,\mathrm{s}$ le še $15\,\mathrm{N}$. Natisnjena slika kaže čas $0{,}2\,\mathrm{s}$: sila je tam štirikrat manjša kot pri togih nogah.« -/
theorem drsnik (F : ℝ → ℝ) (hF : ∀ d, 0 < d → ∫ _ in (0 : ℝ)..d, F d = 6) :
    F 0.1 = 60 ∧ F 0.4 = 15 ∧ F 0.2 = F 0.05 / 4 := by
  have h : ∀ d, 0 < d → F d = 6 / d := fun d hd => by
    have := hF d hd
    rw [intervalIntegral.integral_const, smul_eq_mul, sub_zero] at this
    rw [eq_div_iff hd.ne', mul_comm]; exact this
  rw [h _ (by norm_num), h _ (by norm_num), h _ (by norm_num), h _ (by norm_num)]; norm_num

example := drsnik (fun d => 6 / d) (fun d hd => by
  rw [intervalIntegral.integral_const, smul_eq_mul, sub_zero, mul_div_cancel₀ _ hd.ne'])

/-- 3. Spremenljiva sila: sunek je integral F(t); s povprečno silo F = (∫F(t)dt)/Δt velja izrek v isti obliki.
trditev: FIZ-SS-1/gibalna-kolicina#povprecna-sila
besedilo: »Tudi kadar se sila med trkom spreminja, je sunek sile enak ploščini pod grafom $F(t)$; $F$ v izreku je potem povprečna sila.« -/
theorem povprecna_sila (m dt F : ℝ) (v a f : ℝ → ℝ) (hdt : 0 < dt) (hv : ∀ t, HasDerivAt v (a t) t)
    (hN : ∀ t, f t = m * a t) (hc : Continuous f) (hF : F = (∫ t in (0 : ℝ)..dt, f t) / dt) :
    ∫ t in (0 : ℝ)..dt, f t = p m (v dt) - p m (v 0) ∧ Sunek F dt m (v 0) (v dt) := by
  have h := sunek_vektorji m v a f hv hN hc 0 dt
  refine ⟨h, ?_⟩
  rw [Sunek, hF, div_mul_cancel₀ _ hdt.ne']; exact h

example := povprecna_sila 2 1 6 (fun t => t * 3) (fun _ => 3) (fun _ => 6) (by norm_num)
  (fun t => by simpa using (hasDerivAt_id t).mul_const (3 : ℝ)) (fun _ => by norm_num) continuous_const (by simp)

/-! ## Razlaga 4: trki -/

/-- Tabela trkov: v vsaki vrstici je vsota pred trkom enaka vsoti po njem (2, 6, 6).
trditev: FIZ-SS-1/gibalna-kolicina#tabela-trkov
besedilo: »v vsaki vrstici je vsota pred trkom enaka vsoti po njem ($2$; $6$; $6$).« -/
theorem tabela_trkov : (3 : ℝ) + -1 = 2 ∧ (-1 : ℝ) + 3 = 2 ∧ (6 : ℝ) + 0 = 6 ∧ (3 : ℝ) + 3 = 6 ∧ (8 : ℝ) + -2 = 6 := by
  norm_num

/-- 4. Poljubno mnogo teles, vektorsko: notranje sile f i j (telesa j na i) so po 3. Newtonovem zakonu nasprotno enake, vsota
zunanjih sil z je nič, za vsako telo velja 2. Newtonov zakon; skupna gibalna količina je ves čas enaka.
trditev: FIZ-SS-1/gibalna-kolicina#ohranitev-sistem
besedilo: »če je vsota zunanjih sil na sistem teles nič (to so sile okolice, na primer trenje ali upor), se skupna gibalna količina ne spremeni.« -/
theorem ohranitev_sistem {ι E : Type*} [Fintype ι] [NormedAddCommGroup E] [NormedSpace ℝ E] (m : ι → ℝ) (v a z : ι → ℝ → E)
    (f : ι → ι → ℝ → E) (hv : ∀ i t, HasDerivAt (v i) (a i t) t) (h2 : ∀ i t, m i • a i t = ∑ j, f i j t + z i t)
    (h3 : ∀ i j t, f i j t = -f j i t) (hz : ∀ t, ∑ i, z i t = 0) (t t' : ℝ) :
    ∑ i, m i • v i t = ∑ i, m i • v i t' := by
  have hn : ∀ t, ∑ i, ∑ j, f i j t = 0 := fun t => by
    have h : ∑ i, ∑ j, f i j t = -∑ i, ∑ j, f i j t := by
      conv_lhs => rw [Finset.sum_comm]
      simp only [← Finset.sum_neg_distrib]
      exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => h3 j i t
    have h' : (2 : ℝ) • ∑ i, ∑ j, f i j t = 0 := by rw [two_smul]; exact add_eq_zero_iff_eq_neg.2 h
    exact (smul_eq_zero.1 h').resolve_left two_ne_zero
  have hd : ∀ t, HasDerivAt (fun t => ∑ i, m i • v i t) 0 t := fun t => by
    have h := HasDerivAt.fun_sum (u := Finset.univ) (fun i _ => (hv i t).const_smul (m i))
    refine h.congr_deriv ?_
    simp only [h2, Finset.sum_add_distrib, hn, hz, add_zero]
  exact is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t t'

example := ohranitev_sistem (ι := Fin 2) (E := ℝ) (fun _ => 1) (fun i t => t * (if i = 0 then -1 else 1))
  (fun i _ => if i = 0 then -1 else 1) (fun _ _ => 0) (fun i j _ => ((i : ℕ) : ℝ) - ((j : ℕ) : ℝ))
  (fun i t => by simpa using (hasDerivAt_id t).mul_const (if i = 0 then (-1 : ℝ) else 1))
  (fun i _ => by fin_cases i <;> simp; norm_num) (fun _ _ _ => by ring) (fun _ => by simp) 0 1

/-- 4. Dve telesi: sili F in −F (3. Newtonov zakon), zunanji sili z₁ + z₂ = 0.
trditev: FIZ-SS-1/gibalna-kolicina#ohranitev
besedilo: »$$p_1 + p_2 = p_1' + p_2'$$« -/
theorem ohranitev (m₁ m₂ : ℝ) (v₁ v₂ a₁ a₂ F z₁ z₂ : ℝ → ℝ) (h1 : ∀ t, HasDerivAt v₁ (a₁ t) t)
    (h2 : ∀ t, HasDerivAt v₂ (a₂ t) t) (hF1 : ∀ t, -F t + z₁ t = m₁ * a₁ t) (hF2 : ∀ t, F t + z₂ t = m₂ * a₂ t)
    (hz : ∀ t, z₁ t + z₂ t = 0) (t t' : ℝ) : Ohr m₁ m₂ (v₁ t) (v₂ t) (v₁ t') (v₂ t') := by
  have hd : ∀ t, HasDerivAt (fun t => p m₁ (v₁ t) + p m₂ (v₂ t)) 0 t := fun t => by
    refine (((h1 t).const_mul m₁).add ((h2 t).const_mul m₂)).congr_deriv ?_
    linarith [hF1 t, hF2 t, hz t]
  exact is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t t'

example := ohranitev 1 2 (fun t => t * (-2)) (fun t => t * 1) (fun _ => -2) (fun _ => 1) (fun _ => 2) (fun _ => 0) (fun _ => 0)
  (fun t => by simpa using (hasDerivAt_id t).mul_const (-2 : ℝ)) (fun t => by simpa using (hasDerivAt_id t).mul_const (1 : ℝ))
  (fun _ => by norm_num) (fun _ => by norm_num) (fun _ => by norm_num) 0 1

/-- 4. Trk B iz tabele (3 kg in 1 kg; p: 6, 0 → 3, 3): hitrosti v = p/m, približevanje in razmikanje sta 2 m/s.
trditev: FIZ-SS-1/gibalna-kolicina#trk-b
besedilo: »V vrstici B imata kosa pred trkom hitrosti $2$ in $0\,\mathrm{m/s}$, po njem $1$ in $3\,\mathrm{m/s}$: približujeta in razmikata se z $2\,\mathrm{m/s}$.« -/
theorem trk_b (v₁ v₂ u₁ u₂ : ℝ) (h1 : p 3 v₁ = 6) (h2 : p 1 v₂ = 0) (h3 : p 3 u₁ = 3) (h4 : p 1 u₂ = 3) :
    v₁ = 2 ∧ v₂ = 0 ∧ u₁ = 1 ∧ u₂ = 3 ∧ v₁ - v₂ = 2 ∧ u₂ - u₁ = 2 := by
  unfold p at *
  exact ⟨by linarith, by linarith, by linarith, by linarith, by linarith, by linarith⟩

example := trk_b 2 0 1 3 (by norm_num [p]) (by norm_num [p]) (by norm_num [p]) (by norm_num [p])

/-- 4. Ohranitev s skupno hitrostjo u₁ = u₂ = v' po trku je natanko ta enačba in v' natanko določa.
trditev: FIZ-SS-1/gibalna-kolicina#sprimeta
besedilo: »$$m_1 v_1 + m_2 v_2 = (m_1 + m_2)\,v'$$« -/
theorem sprimeta (m₁ m₂ v₁ v₂ w : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) :
    (Ohr m₁ m₂ v₁ v₂ w w ↔ m₁ * v₁ + m₂ * v₂ = (m₁ + m₂) * w) ∧
      (Ohr m₁ m₂ v₁ v₂ w w ↔ w = (m₁ * v₁ + m₂ * v₂) / (m₁ + m₂)) :=
  ⟨by unfold Ohr p; rw [add_mul], skupna (by positivity)⟩

example := sprimeta 1 0.5 30 15 25 (by norm_num) (by norm_num)

/-- Simulacija: m₁ = 3, v₁ = 2, m₂ = 1, v₂ = 0; prožni (u₁, u₂) in neprožni trk (w): vsota ostane 6, posamezni p se spremenita.
trditev: FIZ-SS-1/gibalna-kolicina#simulacija
besedilo: »Opazuj stolpec »skupaj«: pred trkom in po njem je enako visok, čeprav se stolpca $p_1$ in $p_2$ močno spremenita.« -/
theorem simulacija (u₁ u₂ w : ℝ) (h : ProzniTrk 3 1 2 0 u₁ u₂) (hw : Sprimeta 3 1 2 0 w) :
    p 3 2 + p 1 0 = 6 ∧ p 3 u₁ + p 1 u₂ = 6 ∧ p 3 w + p 1 w = 6 ∧ p 3 u₁ = 3 ∧ p 1 u₂ = 3 ∧ p 3 w = 4.5 ∧ p 1 w = 1.5 := by
  obtain ⟨h1, h2⟩ := h
  unfold Sprimeta Ohr p at *
  norm_num at *
  exact ⟨by linarith, by linarith, by linarith, by linarith, by linarith, by linarith⟩

example := simulacija 1 3 1.5 (by norm_num [ProzniTrk, Ohr, p]) (by norm_num [Sprimeta, Ohr, p])

/-- Premisli: enaki masi m > 0, hitrosti 2 in −2; skupna gibalna količina je 0, zato je v' = 0.
trditev: FIZ-SS-1/gibalna-kolicina#obstaneta
besedilo: »Obstaneta na mestu. Gibalni količini sta nasprotno enaki, zato je skupna gibalna količina nič že pred trkom. Nič mora ostati tudi po njem, zato je $v' = 0$.« -/
theorem obstaneta (m w : ℝ) (hm : 0 < m) :
    p m 2 = -p m (-2) ∧ p m 2 + p m (-2) = 0 ∧ (Sprimeta m m 2 (-2) w ↔ w = 0) := by
  refine ⟨by unfold p; ring, by unfold p; ring, ?_⟩
  rw [skupna (by positivity)]
  have : (m * 2 + m * -2) / (m + m) = 0 := by rw [show m * 2 + m * -2 = 0 by ring, zero_div]
  rw [this]

example := obstaneta 1 0 (by norm_num)

/-- Graf trka: kos 1 (2 kg, 4 m/s) in kos 2 (m, u): v' = (8 + m·u)/(2 + m); pri m = 2, u = −1 je 1,5.
trditev: FIZ-SS-1/gibalna-kolicina#graf-skupna
besedilo: »Skupna hitrost je $v' = \dfrac{8 + m\,u}{2 + m}$, tu $1{,}5\,\mathrm{m/s}$.« -/
theorem graf_skupna (m u w : ℝ) (hm : 0 < m) :
    (Sprimeta 2 m 4 u w ↔ w = (8 + m * u) / (2 + m)) ∧ ((8 + 2 * (-1)) / (2 + 2) : ℝ) = 1.5 := by
  rw [skupna (by positivity)]; norm_num

example := graf_skupna 2 (-1) 1.5 (by norm_num)

/-- Aplikacija: skupna hitrost je strogo med različnima hitrostma in bližje hitrosti težjega.
trditev: FIZ-SS-1/gibalna-kolicina#med-hitrostma
besedilo: »Opazi, da je skupna hitrost vedno med hitrostma obeh kosov in bližje hitrosti težjega.« -/
theorem med_hitrostma (m₁ m₂ v₁ v₂ w : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (hv : v₁ ≠ v₂) (h : Sprimeta m₁ m₂ v₁ v₂ w) :
    min v₁ v₂ < w ∧ w < max v₁ v₂ ∧ (|w - v₁| < |w - v₂| ↔ m₂ < m₁) := by
  have hs : 0 < m₁ + m₂ := by positivity
  have e : m₁ * (w - v₁) = m₂ * (v₂ - w) := by unfold Sprimeta Ohr p at h; linarith
  have e1 : (m₁ + m₂) * (w - v₁) = m₂ * (v₂ - v₁) := by linarith
  have e2 : (m₁ + m₂) * (w - v₂) = m₁ * (v₁ - v₂) := by linarith
  have a1 : (m₁ + m₂) * |w - v₁| = m₂ * |v₁ - v₂| := by
    rw [abs_sub_comm v₁, ← abs_of_pos hs, ← abs_mul, e1, abs_mul, abs_of_pos h2]
  have a2 : (m₁ + m₂) * |w - v₂| = m₁ * |v₁ - v₂| := by
    rw [← abs_of_pos hs, ← abs_mul, e2, abs_mul, abs_of_pos h1]
  have hd : 0 < |v₁ - v₂| := abs_pos.2 (sub_ne_zero.2 hv)
  refine ⟨?_, ?_, ?_⟩
  · rcases lt_or_gt_of_ne hv with h | h
    · refine min_lt_of_left_lt (sub_pos.1 (pos_of_mul_pos_right (?_ : 0 < (m₁ + m₂) * (w - v₁)) hs.le))
      rw [e1]; exact mul_pos h2 (sub_pos.2 h)
    · refine min_lt_of_right_lt (sub_pos.1 (pos_of_mul_pos_right (?_ : 0 < (m₁ + m₂) * (w - v₂)) hs.le))
      rw [e2]; exact mul_pos h1 (sub_pos.2 h)
  · rcases lt_or_gt_of_ne hv with h | h
    · refine lt_max_of_lt_right (sub_pos.1 (pos_of_mul_pos_right (?_ : 0 < (m₁ + m₂) * (v₂ - w)) hs.le))
      nlinarith [mul_pos h1 (sub_pos.2 h)]
    · refine lt_max_of_lt_left (sub_pos.1 (pos_of_mul_pos_right (?_ : 0 < (m₁ + m₂) * (v₁ - w)) hs.le))
      nlinarith [mul_pos h2 (sub_pos.2 h)]
  · rw [← mul_lt_mul_iff_right₀ hs, a1, a2, mul_lt_mul_iff_left₀ hd]

example := med_hitrostma 2 0.5 4 (-1) 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num [Sprimeta, Ohr, p])

/-- Aplikacija: m = 2, u = −4 da 8 in −8 in mirovanje po trku.
trditev: FIZ-SS-1/gibalna-kolicina#nasprotni
besedilo: »Nato nastavi $m = 2\,\mathrm{kg}$ in $u = -4\,\mathrm{m/s}$: gibalni količini sta $8$ in $-8\,\mathrm{kg\,m/s}$, zato kosa po trku obstaneta.« -/
theorem nasprotni (w : ℝ) : p 2 4 = 8 ∧ p 2 (-4) = -8 ∧ (Sprimeta 2 2 4 (-4) w ↔ w = 0) := by
  rw [skupna (by norm_num)]; norm_num [p]

/-- Aplikacija: pri u = 4 je razdalja med kosoma (kos 2 je na začetku d > 0 pred kosom 1) ves čas d, ne nič.
trditev: FIZ-SS-1/gibalna-kolicina#nikoli-dotik
besedilo: »pri $u = 4\,\mathrm{m/s}$ bi se kosa gibala enako hitro in se nikoli ne bi dotaknila.« -/
theorem nikoli_dotik (x d t : ℝ) (hd : 0 < d) : (x + d + 4 * t) - (x + 4 * t) = d ∧ x + d + 4 * t ≠ x + 4 * t :=
  ⟨by ring, fun h => by linarith⟩

example := nikoli_dotik 0 1 5 (by norm_num)

/-! ## Primer 1 -/

/-- Primer 1, korak 1.
trditev: FIZ-SS-1/gibalna-kolicina#p1-pretvorba
besedilo: »Maso pretvorimo v kilograme, ker je enota $\mathrm{kg\,m/s}$: $m_\mathrm{k} = 0{,}00005\,\mathrm{kg}$, $m_\mathrm{t} = 0{,}02\,\mathrm{kg}$.« -/
theorem p1_pretvorba : 0.05 * g = 0.00005 ∧ 20 * g = 0.02 := by norm_num [g]

/-- Primer 1, korak 2.
trditev: FIZ-SS-1/gibalna-kolicina#p1-kapljica
besedilo: »Kapljica: $p_\mathrm{k} = 0{,}00005 \cdot 9 = 0{,}00045\,\mathrm{kg\,m/s}$.« -/
theorem p1_kapljica : p (0.05 * g) 9 = 0.00005 * 9 ∧ (0.00005 * 9 : ℝ) = 0.00045 := by norm_num [p, g]

/-- Primer 1, korak 3.
trditev: FIZ-SS-1/gibalna-kolicina#p1-toca
besedilo: »Toča: $p_\mathrm{t} = 0{,}02 \cdot 25 = 0{,}5\,\mathrm{kg\,m/s}$.« -/
theorem p1_toca : p (20 * g) 25 = 0.02 * 25 ∧ (0.02 * 25 : ℝ) = 0.5 := by norm_num [p, g]

/-- Primer 1, korak 4: razmerje je 1111,…; na stotice 1100.
trditev: FIZ-SS-1/gibalna-kolicina#p1-razmerje
besedilo: »Razmerje: $\dfrac{0{,}5}{0{,}00045} \approx 1100$.« -/
theorem p1_razmerje : |(0.5 / 0.00045 : ℝ) - 1100| < 50 := by rw [abs_lt]; norm_num

/-- Primer 1, odgovor: razmerje gibalnih količin; sili Ft, Fk ustavljanja v časih t, s sta v enakem razmerju natanko tedaj, ko sta
časa enaka.
trditev: FIZ-SS-1/gibalna-kolicina#p1-odgovor
besedilo: »gibalna količina zrna toče je približno $1100$-krat večja od gibalne količine kapljice. Vdolbino naredi sila, ta pa je $\dfrac{\Delta p}{\Delta t}$: le če se obe ustavita v enakem času, je tudi sila na pločevino toliko večja.« -/
theorem p1_odgovor (Ft Fk t s : ℝ) (ht : 0 < t) (hs : 0 < s) (h1 : Ft * t = p (20 * g) 25) (h2 : Fk * s = p (0.05 * g) 9) :
    |p (20 * g) 25 / p (0.05 * g) 9 - 1100| < 50 ∧ Ft = p (20 * g) 25 / t ∧
      (Ft / Fk = p (20 * g) 25 / p (0.05 * g) 9 ↔ t = s) := by
  have a : p (20 * g) 25 = 0.5 := by norm_num [p, g]
  have b : p (0.05 * g) 9 = 0.00045 := by norm_num [p, g]
  rw [a] at h1; rw [b] at h2; rw [a, b]
  have e1 := eq_div_of_mul_eq ht.ne' h1
  have e2 := eq_div_of_mul_eq hs.ne' h2
  refine ⟨by rw [abs_lt]; norm_num, e1, ?_⟩
  have e : Ft / Fk = 0.5 / 0.00045 * (s / t) := by rw [e1, e2, div_div_div_comm]; field_simp
  rw [e]
  constructor
  · intro h
    have : s / t = 1 := mul_left_cancel₀ (by norm_num : (0.5 / 0.00045 : ℝ) ≠ 0) (by rw [h, mul_one])
    exact ((div_eq_one_iff_eq ht.ne').1 this).symm
  · rintro rfl; rw [div_self ht.ne', mul_one]

example := p1_odgovor 0.5 0.00045 1 1 (by norm_num) (by norm_num) (by norm_num [p, g]) (by norm_num [p, g])

/-! ## Primer 2 -/

/-- Primer 2, obrazec iz 2. Newtonovega zakona.
trditev: FIZ-SS-1/gibalna-kolicina#p2-obrazec
besedilo: »$F\,\Delta t = \Delta p$, kjer je $\Delta p = m\,(v' - v)$« -/
theorem p2_obrazec (F m a v u dt : ℝ) (hdt : 0 < dt) (hN : F = m * a) (ha : a = (u - v) / dt) :
    F * dt = p m u - p m v ∧ p m u - p m v = m * (u - v) := by
  have h : p m u - p m v = m * (u - v) := by unfold p; ring
  exact ⟨by rw [h]; exact (izpeljava F m a v u dt hdt hN ha).1, h⟩

example := p2_obrazec 300 0.02 15000 (-25) 5 0.002 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 2.
trditev: FIZ-SS-1/gibalna-kolicina#p2-kolicini
besedilo: »Gibalni količini: pred trkom $p = 0{,}02 \cdot (-25) = -0{,}5\,\mathrm{kg\,m/s}$, po trku $p' = 0{,}02 \cdot 5 = 0{,}1\,\mathrm{kg\,m/s}$.« -/
theorem p2_kolicini : p 0.02 (-25) = 0.02 * (-25) ∧ (0.02 * (-25) : ℝ) = -0.5 ∧ p 0.02 5 = 0.02 * 5 ∧ (0.02 * 5 : ℝ) = 0.1 := by
  norm_num [p]

/-- Primer 2, korak 3.
trditev: FIZ-SS-1/gibalna-kolicina#p2-sprememba
besedilo: »Sprememba gibalne količine: $\Delta p = 0{,}02 \cdot (5 - (-25)) = 0{,}02 \cdot 30 = 0{,}6\,\mathrm{N\,s}$.« -/
theorem p2_sprememba : p 0.02 5 - p 0.02 (-25) = 0.02 * (5 - (-25)) ∧ (0.02 * (5 - (-25)) : ℝ) = 0.02 * 30 ∧
    (0.02 * 30 : ℝ) = 0.6 := by norm_num [p]

/-- Primer 2, korak 4: iz izreka F·0,002 = Δp.
trditev: FIZ-SS-1/gibalna-kolicina#p2-sila
besedilo: »Sila iz izreka: $F = \dfrac{0{,}6}{0{,}002} = 300\,\mathrm{N}$.« -/
theorem p2_sila (F : ℝ) : Sunek F 0.002 0.02 (-25) 5 ↔ F = 0.6 / 0.002 ∧ F = 300 := by
  rw [sila (by norm_num)]; norm_num

/-- Primer 2, korak 5: zrno, ki obstane (u = 0), v istem času; splošno je sprememba pri odboju navzgor (u > 0) večja kot pri zaustavitvi.
trditev: FIZ-SS-1/gibalna-kolicina#p2-primerjava
besedilo: »Primerjava: če bi zrno obstalo na strehi, bi bila sprememba le $0{,}5\,\mathrm{N\,s}$ in sila $250\,\mathrm{N}$.« -/
theorem p2_primerjava (F m v u : ℝ) (hm : 0 < m) (hu : 0 < u) (h : Sunek F 0.002 0.02 (-25) 0) :
    p 0.02 0 - p 0.02 (-25) = 0.5 ∧ F = 250 ∧ p m 0 - p m v < p m u - p m v := by
  rw [sila (by norm_num)] at h
  refine ⟨by norm_num [p], by rw [h]; norm_num, ?_⟩
  have := mul_pos hm hu
  unfold p; linarith

example := p2_primerjava 250 1 (-1) 1 (by norm_num) (by norm_num) (by norm_num [Sunek, p])

/-- Primer 2, odgovor: sila 300 N navzgor (pozitivna), okoli 1500-krat teža 0,02·9,81 (na stotice); nasprotna sila je −300 N.
trditev: FIZ-SS-1/gibalna-kolicina#p2-odgovor
besedilo: »streha deluje na zrno s povprečno silo $300\,\mathrm{N}$ navzgor, to je okoli $1500$-krat več od njegove teže. Po 3. Newtonovem zakonu enako velika sila deluje na pločevino navzdol« -/
theorem p2_odgovor (F R : ℝ) (h : Sunek F 0.002 0.02 (-25) 5) (h3 : R = -F) :
    F = 300 ∧ |F / (0.02 * 9.81) - 1500| < 50 ∧ F / 0.2 = 1500 ∧ |R| = |F| ∧ R < 0 := by
  have e := ((p2_sila F).1 h).2
  subst h3 e
  refine ⟨rfl, by rw [abs_lt]; norm_num, by norm_num, abs_neg _, by norm_num⟩

example := p2_odgovor 300 (-300) (by norm_num [Sunek, p]) rfl

/-! ## Primer 3 -/

/-- Primer 3: obe enačbi za sokola in goloba natanko določata hitrost in silo.
trditev: FIZ-SS-1/gibalna-kolicina#p3-obrazec
besedilo: »$m_1 v_1 + m_2 v_2 = (m_1 + m_2)\,v'$, nato $F\,\Delta t = \Delta p_2$« -/
theorem p3_obrazec (w F : ℝ) :
    ((p 1 30 + p 0.5 15 = (1 + 0.5) * w) ∧ Sunek F 0.1 0.5 15 w) ↔ w = 25 ∧ F = 50 := by
  unfold Sunek p
  norm_num
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨by linarith, by linarith⟩
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Primer 3, korak 2.
trditev: FIZ-SS-1/gibalna-kolicina#p3-skupna
besedilo: »Skupna gibalna količina pred prijemom: $1 \cdot 30 + 0{,}5 \cdot 15 = 37{,}5\,\mathrm{kg\,m/s}$.« -/
theorem p3_skupna : p 1 30 + p 0.5 15 = 1 * 30 + 0.5 * 15 ∧ (1 * 30 + 0.5 * 15 : ℝ) = 37.5 := by norm_num [p]

/-- Primer 3, korak 3.
trditev: FIZ-SS-1/gibalna-kolicina#p3-hitrost
besedilo: »Skupna hitrost: $v' = \dfrac{37{,}5}{1{,}5} = 25\,\mathrm{m/s}$.« -/
theorem p3_hitrost (w : ℝ) : Sprimeta 1 0.5 30 15 w ↔ w = 37.5 / 1.5 ∧ w = 25 := by
  rw [skupna (by norm_num)]; norm_num

/-- Primer 3, korak 4.
trditev: FIZ-SS-1/gibalna-kolicina#p3-golob
besedilo: »Golobu se gibalna količina poveča: $\Delta p_2 = 0{,}5 \cdot (25 - 15) = 5\,\mathrm{N\,s}$. Sokolu se za enako zmanjša: $1 \cdot (25 - 30) = -5\,\mathrm{N\,s}$.« -/
theorem p3_golob : p 0.5 25 - p 0.5 15 = 0.5 * (25 - 15) ∧ (0.5 * (25 - 15) : ℝ) = 5 ∧
    p 1 25 - p 1 30 = 1 * (25 - 30) ∧ (1 * (25 - 30) : ℝ) = -5 := by norm_num [p]

/-- Primer 3, korak 5.
trditev: FIZ-SS-1/gibalna-kolicina#p3-sila
besedilo: »Sila na goloba: $F = \dfrac{5}{0{,}1} = 50\,\mathrm{N}$.« -/
theorem p3_sila (F : ℝ) : Sunek F 0.1 0.5 15 25 ↔ F = 5 / 0.1 ∧ F = 50 := by
  rw [sila (by norm_num)]; norm_num

/-- Primer 3, odgovor.
trditev: FIZ-SS-1/gibalna-kolicina#p3-odgovor
besedilo: »tik po prijemu letita s hitrostjo $25\,\mathrm{m/s}$, sokol pa deluje na goloba s povprečno silo $50\,\mathrm{N}$.« -/
theorem p3_odgovor (w F : ℝ) (h : Sprimeta 1 0.5 30 15 w) (hF : Sunek F 0.1 0.5 15 w) : w = 25 ∧ F = 50 := by
  obtain rfl := ((p3_hitrost w).1 h).2
  exact ⟨rfl, ((p3_sila F).1 hF).2⟩

example := p3_odgovor 25 50 (by norm_num [Sprimeta, Ohr, p]) (by norm_num [Sunek, p])

/-! ## Primer 4 -/

/-- Primer 4: iz enačbe se hitrost prvega telesa natanko določi (m₁ ≠ 0).
trditev: FIZ-SS-1/gibalna-kolicina#p4-obrazec
besedilo: »$m_1 v_1 + m_2 v_2 = (m_1 + m_2)\,v'$« -/
theorem p4_obrazec (m₁ m₂ v₁ v₂ w : ℝ) (h1 : m₁ ≠ 0) :
    m₁ * v₁ + m₂ * v₂ = (m₁ + m₂) * w ↔ v₁ = ((m₁ + m₂) * w - m₂ * v₂) / m₁ := by
  rw [eq_div_iff h1]; constructor <;> intro h <;> linarith

example := p4_obrazec 0.15 2.85 12 0 0.6 (by norm_num)

/-- Primer 4, korak 1.
trditev: FIZ-SS-1/gibalna-kolicina#p4-pred
besedilo: »Sani mirujejo, zato je pred trkom gibalna količina samo kepina, $m_1 v_1$.« -/
theorem p4_pred (m₁ m₂ v₁ : ℝ) : p m₁ v₁ + p m₂ 0 = m₁ * v₁ := by unfold p; ring

/-- Primer 4, korak 2.
trditev: FIZ-SS-1/gibalna-kolicina#p4-po
besedilo: »Po trku: $(m_1 + m_2)\,v' = 3 \cdot 0{,}6 = 1{,}8\,\mathrm{kg\,m/s}$.« -/
theorem p4_po : ((0.15 + 2.85) * 0.6 : ℝ) = 3 * 0.6 ∧ (3 * 0.6 : ℝ) = 1.8 := by norm_num

/-- Primer 4, rešitev; splošno je pri mirujočih saneh v₁/v' = (m₁ + m₂)/m₁.
trditev: FIZ-SS-1/gibalna-kolicina#p4-resitev
besedilo: »$0{,}15 \cdot v_1 = 1{,}8$, torej $v_1 = \dfrac{1{,}8}{0{,}15} = 12\,\mathrm{m/s}$. Hitrost kepe je $20$-krat večja od hitrosti sani, ker je masa sani s kepo $20$-krat večja od mase kepe.« -/
theorem p4_resitev (v₁ : ℝ) : (Sprimeta 0.15 2.85 v₁ 0 0.6 ↔ 0.15 * v₁ = 1.8) ∧ (0.15 * v₁ = 1.8 ↔ v₁ = 1.8 / 0.15) ∧
    (1.8 / 0.15 : ℝ) = 12 ∧ (12 : ℝ) = 20 * 0.6 ∧ (0.15 + 2.85 : ℝ) = 20 * 0.15 := by
  unfold Sprimeta Ohr p
  refine ⟨?_, ?_, by norm_num, by norm_num, by norm_num⟩
  · norm_num
  · rw [eq_div_iff (by norm_num)]; constructor <;> intro h <;> linarith

/-! ## Pogoste napake in povzetek -/

/-- Kosa z 8 v desno in 2 v levo: s predznaki 6, brez predznakov (napačno) 10.
trditev: FIZ-SS-1/gibalna-kolicina#napaka-predznak
besedilo: »Kosa ledu z $8\,\mathrm{kg\,m/s}$ v desno in $2\,\mathrm{kg\,m/s}$ v levo nimata skupaj $10\,\mathrm{kg\,m/s}$. Gibalna količina je vektor. Najprej izberi pozitivno smer, potem seštej: $8 - 2 = 6\,\mathrm{kg\,m/s}$.« -/
theorem napaka_predznak : (8 : ℝ) + -2 ≠ 10 ∧ (8 : ℝ) + -2 = 8 - 2 ∧ (8 - 2 : ℝ) = 6 := by norm_num

/-- Odboj zrna toče: sprememba 0,6 namesto 0,5.
trditev: FIZ-SS-1/gibalna-kolicina#napaka-odboj
besedilo: »V resnici je sprememba večja: pri toči $0{,}6$ namesto $0{,}5\,\mathrm{N\,s}$. Pri $\Delta p = m\,(v' - v)$ obe hitrosti vstavi s predznakom.« -/
theorem napaka_odboj : p 0.02 5 - p 0.02 (-25) = 0.6 ∧ p 0.02 0 - p 0.02 (-25) = 0.5 ∧
    p 0.02 5 - p 0.02 (-25) = 0.02 * (5 - (-25)) := by norm_num [p]

/-- Sili F in −F delujeta enako dolgo: sunka sta nasprotno enaka, lažje telo pa hitrost spremeni bolj.
trditev: FIZ-SS-1/gibalna-kolicina#napaka-tezje
besedilo: »Sunka sta vedno nasprotno enaka, ker sta sili enaki po 3. Newtonovem zakonu. Lažje telo samo bolj spremeni hitrost, ker ima manjšo maso.« -/
theorem napaka_tezje (F G dt m₁ m₂ v₁ v₂ u₁ u₂ : ℝ) (h1 : 0 < m₁) (h12 : m₁ < m₂) (hF : F ≠ 0) (hdt : 0 < dt)
    (h3 : G = -F) (hs1 : Sunek F dt m₁ v₁ u₁) (hs2 : Sunek G dt m₂ v₂ u₂) :
    F * dt = -(G * dt) ∧ |u₂ - v₂| < |u₁ - v₁| := by
  have h2 : 0 < m₂ := h1.trans h12
  rw [sila hdt.ne'] at hs1 hs2
  rw [h3] at hs2 ⊢
  refine ⟨by ring, ?_⟩
  have e1 : m₁ * |u₁ - v₁| = |F| * dt := by
    rw [hs1, abs_div, abs_mul, abs_of_pos h1, abs_of_pos hdt]; field_simp
  have e2 : m₂ * |u₂ - v₂| = |F| * dt := by
    rw [← abs_neg F, hs2, abs_div, abs_mul, abs_of_pos h2, abs_of_pos hdt]; field_simp
  have hp : 0 < |F| * dt := mul_pos (abs_pos.2 hF) hdt
  have h5 : 0 < |u₁ - v₁| := pos_of_mul_pos_right (e1 ▸ hp) h1.le
  refine lt_of_mul_lt_mul_left ?_ h2.le
  rw [e2, ← e1]; exact mul_lt_mul_of_pos_right h12 h5

example := napaka_tezje 2 (-2) 1 1 2 0 0 2 (-1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [Sunek, p]) (by norm_num [Sunek, p])

/-- Telo se obakrat ustavi (od v do 0): sprememba je enaka, v daljšem času je sila manjša (velikosti).
trditev: FIZ-SS-1/gibalna-kolicina#napaka-odeja
besedilo: »Sprememba je enaka, saj se telo v vsakem primeru ustavi. Mehka podlaga podaljša čas $\Delta t$, zato je sila manjša.« -/
theorem napaka_odeja (F₁ F₂ t₁ t₂ m v : ℝ) (hm : 0 < m) (hv : v ≠ 0) (h1 : 0 < t₁) (h12 : t₁ < t₂)
    (hs1 : Sunek F₁ t₁ m v 0) (hs2 : Sunek F₂ t₂ m v 0) : F₁ * t₁ = F₂ * t₂ ∧ |F₂| < |F₁| := by
  have h2 := h1.trans h12
  refine ⟨hs1.trans hs2.symm, ?_⟩
  rw [sila h1.ne'] at hs1
  rw [sila h2.ne'] at hs2
  rw [hs1, hs2, abs_div, abs_div, abs_of_pos h1, abs_of_pos h2]
  exact div_lt_div_of_pos_left (abs_pos.2 (mul_ne_zero hm.ne' (by simpa using hv))) h1 h12

example := napaka_odeja (-2) (-1) 1 2 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [Sunek, p])
  (by norm_num [Sunek, p])

/-- Povzetek: smer, velikost in enota.
trditev: FIZ-SS-1/gibalna-kolicina#povzetek-kolicina
besedilo: »Gibalna količina: $\vec p = m\,\vec v$, vektor v smeri hitrosti, enota $\mathrm{kg\,m/s} = \mathrm{N\,s}$.« -/
theorem povzetek_kolicina {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (m : ℝ) (hm : 0 < m) (q v : E) :
    (q = m • v ↔ SameRay ℝ q v ∧ ‖q‖ = m * ‖v‖) ∧
      (![1, 0, 0] + ![0, 1, 0] - ![0, 0, 1] : Fin 3 → ℤ) = ![1, 1, -2] + ![0, 0, 1] :=
  ⟨vektor m hm q v, by decide⟩

example := povzetek_kolicina 2 (by norm_num) (6 : ℝ) 3

/-- Povzetek: izrek za povprečno rezultanto in njen sunek ∫F(t)dt.
trditev: FIZ-SS-1/gibalna-kolicina#povzetek-izrek
besedilo: »Izrek o gibalni količini: $F\,\Delta t = \Delta p$; sunek rezultante sil je enak spremembi gibalne količine.« -/
theorem povzetek_izrek (m dt F : ℝ) (v a f : ℝ → ℝ) (hdt : 0 < dt) (hv : ∀ t, HasDerivAt v (a t) t)
    (hN : ∀ t, f t = m * a t) (hc : Continuous f) (hF : F = (∫ t in (0 : ℝ)..dt, f t) / dt) :
    F * dt = p m (v dt) - p m (v 0) ∧ ∫ t in (0 : ℝ)..dt, f t = p m (v dt) - p m (v 0) :=
  (povprecna_sila m dt F v a f hdt hv hN hc hF).symm

example := povzetek_izrek 2 1 6 (fun t => t * 3) (fun _ => 3) (fun _ => 6) (by norm_num)
  (fun t => by simpa using (hasDerivAt_id t).mul_const (3 : ℝ)) (fun _ => by norm_num) continuous_const (by simp)

/-- Povzetek: pri isti Δp > 0 je sila manjša natanko pri daljšem času.
trditev: FIZ-SS-1/gibalna-kolicina#povzetek-cas
besedilo: »Pri enaki $\Delta p$ daljši čas pomeni manjšo silo« -/
theorem povzetek_cas (dp F₁ F₂ t₁ t₂ : ℝ) (hp : 0 < dp) (h1 : 0 < t₁) (h2 : 0 < t₂) (hF1 : F₁ * t₁ = dp) (hF2 : F₂ * t₂ = dp) :
    F₂ < F₁ ↔ t₁ < t₂ :=
  (kuna dp F₁ F₂ t₁ t₂ 120 30 hp h1 h2 hF1 hF2 (by norm_num [p]) (by norm_num [p])).2.1

example := povzetek_cas 6 6 3 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: pri odboju (v in u nasprotnih predznakov) je sprememba po velikosti večja kot pri zaustavitvi.
trditev: FIZ-SS-1/gibalna-kolicina#povzetek-odboj
besedilo: »Pri odboju je $\Delta p$ večja kot pri zaustavitvi« -/
theorem povzetek_odboj (m v u : ℝ) (hm : 0 < m) (h : v * u < 0) : |p m 0 - p m v| < |p m u - p m v| := by
  unfold p
  rw [← mul_sub, ← mul_sub, abs_mul, abs_mul]
  refine mul_lt_mul_of_pos_left ?_ (abs_pos.2 hm.ne')
  rw [← sq_lt_sq]; nlinarith [sq_nonneg u]

example := povzetek_odboj 0.02 (-25) 5 (by norm_num) (by norm_num)

/-- Povzetek: ohranitev in izmenjava: kar prvo telo pridobi, drugo izgubi.
trditev: FIZ-SS-1/gibalna-kolicina#povzetek-ohranitev
besedilo: »Ohranitev: če je vsota zunanjih sil nič, je $p_1 + p_2 = p_1' + p_2'$; posamezna telesa si gibalno količino izmenjajo.« -/
theorem povzetek_ohranitev (m₁ m₂ : ℝ) (v₁ v₂ a₁ a₂ F z₁ z₂ : ℝ → ℝ) (h1 : ∀ t, HasDerivAt v₁ (a₁ t) t)
    (h2 : ∀ t, HasDerivAt v₂ (a₂ t) t) (hF1 : ∀ t, -F t + z₁ t = m₁ * a₁ t) (hF2 : ∀ t, F t + z₂ t = m₂ * a₂ t)
    (hz : ∀ t, z₁ t + z₂ t = 0) (t t' : ℝ) : p m₁ (v₁ t) + p m₂ (v₂ t) = p m₁ (v₁ t') + p m₂ (v₂ t') ∧
      p m₁ (v₁ t') - p m₁ (v₁ t) = -(p m₂ (v₂ t') - p m₂ (v₂ t)) := by
  have h := ohranitev m₁ m₂ v₁ v₂ a₁ a₂ F z₁ z₂ h1 h2 hF1 hF2 hz t t'
  unfold Ohr at h
  exact ⟨h, by linarith⟩

example := povzetek_ohranitev 1 2 (fun t => t * (-2)) (fun t => t * 1) (fun _ => -2) (fun _ => 1) (fun _ => 2) (fun _ => 0)
  (fun _ => 0) (fun t => by simpa using (hasDerivAt_id t).mul_const (-2 : ℝ))
  (fun t => by simpa using (hasDerivAt_id t).mul_const (1 : ℝ))
  (fun _ => by norm_num) (fun _ => by norm_num) (fun _ => by norm_num) 0 1

/-- Povzetek: sprijem, skupna hitrost po trku (u₁ = u₂).
trditev: FIZ-SS-1/gibalna-kolicina#povzetek-trka
besedilo: »Popolnoma neprožni trk (telesi se sprimeta): $m_1 v_1 + m_2 v_2 = (m_1 + m_2)\,v'$« -/
theorem povzetek_trka (m₁ m₂ v₁ v₂ u₁ u₂ : ℝ) (h : Ohr m₁ m₂ v₁ v₂ u₁ u₂) (hs : u₁ = u₂) :
    m₁ * v₁ + m₂ * v₂ = (m₁ + m₂) * u₁ := by
  subst hs; unfold Ohr p at h; linarith

example := povzetek_trka 1 0.5 30 15 25 25 (by norm_num [Ohr, p]) rfl

/-! ## Drugače -/

/-- Drsalca, korak 3 (pri v₁ = 2, v₂ = −1).
trditev: FIZ-SS-1/gibalna-kolicina#d-kolicini
besedilo: »**Gibalna količina vsakega telesa.** $p_1 = 60 \cdot 2 = 120\,\mathrm{kg\,m/s}$, $p_2 = 40 \cdot (-1) = -40\,\mathrm{kg\,m/s}$.« -/
theorem d_kolicini : p 60 2 = 60 * 2 ∧ (60 * 2 : ℝ) = 120 ∧ p 40 (-1) = 40 * (-1) ∧ (40 * (-1) : ℝ) = -40 := by norm_num [p]

/-- Drsalca, korak 4.
trditev: FIZ-SS-1/gibalna-kolicina#d-vsota
besedilo: »**Vsota pred trkom.** $120 - 40 = 80\,\mathrm{kg\,m/s}$.« -/
theorem d_vsota : p 60 2 + p 40 (-1) = 120 - 40 ∧ (120 - 40 : ℝ) = 80 := by norm_num [p]

/-- Drsalca, korak 6.
trditev: FIZ-SS-1/gibalna-kolicina#d-izenaci
besedilo: »**Izenači.** $100 \cdot v' = 80$, torej $v' = \dfrac{80}{100} = 0{,}8\,\mathrm{m/s}$.« -/
theorem d_izenaci (w : ℝ) : (Sprimeta 60 40 2 (-1) w ↔ 100 * w = 80) ∧ (100 * w = 80 ↔ w = 80 / 100) ∧ (80 / 100 : ℝ) = 0.8 := by
  unfold Sprimeta Ohr p
  refine ⟨by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith, by norm_num⟩

/-- Drsalca, korak 7.
trditev: FIZ-SS-1/gibalna-kolicina#d-preveri
besedilo: »**Preveri.** Predznak je pozitiven, zato skupaj drsita v smer, v katero je drsel drsalec. Hitrost je manjša od $2\,\mathrm{m/s}$« -/
theorem d_preveri (w : ℝ) (h : Sprimeta 60 40 2 (-1) w) : 0 < w ∧ w < 2 := by
  have := (d_izenaci w).1.1 h
  exact ⟨by linarith, by linarith⟩

example := d_preveri 0.8 (by norm_num [Sprimeta, Ohr, p])

/-- Zgodba: Fido 20 kg s 6 m/s, sani s Tino 40 kg mirujejo.
trditev: FIZ-SS-1/gibalna-kolicina#fido
besedilo: »Fido je prinesel gibalno količino $120\,\mathrm{kg\,m/s}$. Ko je pristal na saneh, si jo je razdelil z njimi. Zdaj se je gibalo $60\,\mathrm{kg}$, zato je bila hitrost le $2\,\mathrm{m/s}$. Skupna gibalna količina je ostala enaka« -/
theorem fido (w : ℝ) (h : Sprimeta 20 40 6 0 w) : p 20 6 = 120 ∧ (20 + 40 : ℝ) = 60 ∧ w = 2 ∧ p 60 w = 120 := by
  rw [skupna (by norm_num)] at h
  norm_num at h; subst h; norm_num [p]

example := fido 2 (by norm_num [Sprimeta, Ohr, p])

/-- Zgodba: ista sprememba Δp v 1 s ali v stotinki sekunde: sila je stokrat manjša.
trditev: FIZ-SS-1/gibalna-kolicina#stokrat
besedilo: »Gibalna količina, ki jo je morala izgubiti, je bila v obeh primerih enaka. Ker je sneg ustavljanje raztegnil, je bila sila približno stokrat manjša.« -/
theorem stokrat (dp Fs Fd : ℝ) (h1 : Fs * 1 = dp) (h2 : Fd * (1 / 100) = dp) : Fs = Fd / 100 := by linarith

example := stokrat 120 120 12000 (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Razvrščanje: zmnožki in njihov vrstni red.
trditev: FIZ-SS-1/gibalna-kolicina#k-razvrsti
besedilo: »Zmnožki $m\,v$ v $\mathrm{kg\,m/s}$: $0{,}00045$; $0{,}24$; $0{,}5$; $30$; $50$. Počasna srna ima največjo gibalno količino, ker ima daleč največjo maso. Vrabec je težji od zrna toče, a počasnejši, zato ima manjšo gibalno količino: odloča zmnožek.« -/
theorem k_razvrsti : p (0.05 * g) 9 = 0.00045 ∧ p (30 * g) 8 = 0.24 ∧ p (20 * g) 25 = 0.5 ∧ p 1 30 = 30 ∧ p 25 2 = 50 ∧
    p (0.05 * g) 9 < p (30 * g) 8 ∧ p (30 * g) 8 < p (20 * g) 25 ∧ p (20 * g) 25 < p 1 30 ∧ p 1 30 < p 25 2 := by
  norm_num [p, g]

/-- Mačka: iz izreka pri enaki Δp > 0.
trditev: FIZ-SS-1/gibalna-kolicina#k-macka
besedilo: »Izrek $F\,\Delta t = \Delta p$: pri enaki $\Delta p$ večji $\Delta t$ pomeni manjšo silo $F$.« -/
theorem k_macka (dp F₁ F₂ t₁ t₂ : ℝ) (hp : 0 < dp) (h1 : 0 < t₁) (h12 : t₁ < t₂) (hF1 : F₁ * t₁ = dp) (hF2 : F₂ * t₂ = dp) :
    F₂ < F₁ := (povzetek_cas dp F₁ F₂ t₁ t₂ hp h1 (h1.trans h12) hF1 hF2).2 h12

example := k_macka 6 6 3 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Graf sile: napačen sunek 1,2 je dvakratnik ploščine in da 50 m/s namesto 25.
trditev: FIZ-SS-1/gibalna-kolicina#k-graf-50
besedilo: »Sunek si izračunal kot $300 \cdot 0{,}004 = 1{,}2\,\mathrm{N\,s}$. Ploščina trikotnika je polovica tega.« -/
theorem k_graf_50 : (300 * 0.004 : ℝ) = 1.2 ∧ (1 / 2 * 0.004 * 300 : ℝ) = 1.2 / 2 ∧ (1.2 / 0.024 : ℝ) = 50 ∧ (50 : ℝ) ≠ 25 := by
  norm_num

/-- Graf sile: napačna osnova 2 ms da 12,5 m/s.
trditev: FIZ-SS-1/gibalna-kolicina#k-graf-12
besedilo: »Za osnovo trikotnika si vzel $2\,\mathrm{ms}$. Sila deluje $4\,\mathrm{ms}$.« -/
theorem k_graf_12 : (1 / 2 * (2 * ms) * 300 / 0.024 : ℝ) = 12.5 ∧ (12.5 : ℝ) ≠ 25 ∧ (4 * ms : ℝ) = 2 * ms + 2 * ms := by
  norm_num [ms]

/-- Graf sile: čas v milisekundah da 25 000 m/s.
trditev: FIZ-SS-1/gibalna-kolicina#k-graf-ms
besedilo: »Čas si vstavil v milisekundah. Najprej pretvori: $4\,\mathrm{ms} = 0{,}004\,\mathrm{s}$.« -/
theorem k_graf_ms : (1 / 2 * 4 * 300 / 0.024 : ℝ) = 25000 ∧ (25000 : ℝ) ≠ 25 ∧ 4 * ms = 0.004 := by norm_num [ms]

/-- Integral trikotne sile.
pomozno -/
theorem trikotnik : (∫ t in (0 : ℝ)..0.002, 150000 * t) + (∫ t in (0.002 : ℝ)..0.004, (600 - 150000 * t)) = 0.6 := by
  have h : IntervalIntegrable (fun t : ℝ => 150000 * t) MeasureTheory.volume 0.002 0.004 :=
    (by fun_prop : Continuous fun t : ℝ => 150000 * t).intervalIntegrable _ _
  rw [intervalIntegral.integral_sub intervalIntegrable_const h]
  rw [intervalIntegral.integral_const_mul (150000 : ℝ) (fun t => t), intervalIntegral.integral_const_mul (150000 : ℝ) (fun t => t),
    integral_id, integral_id, intervalIntegral.integral_const, smul_eq_mul]
  norm_num

/-- Graf sile: sila naraste od 0 do 300 N v 2 ms in pade na 0 do 4 ms; sunek je integral, zrno (od v do 0) izgubi toliko.
trditev: FIZ-SS-1/gibalna-kolicina#k-graf
besedilo: »Sunek je ploščina trikotnika: $\tfrac{1}{2} \cdot 0{,}004\,\mathrm{s} \cdot 300\,\mathrm{N} = 0{,}6\,\mathrm{N\,s}$. Toliko gibalne količine je zrno izgubilo, zato $v = \dfrac{0{,}6}{0{,}024} = 25\,\mathrm{m/s}$.« -/
theorem k_graf (v : ℝ) (h : (∫ t in (0 : ℝ)..0.002, 150000 * t) + (∫ t in (0.002 : ℝ)..0.004, (600 - 150000 * t)) = p 0.024 v) :
    (∫ t in (0 : ℝ)..0.002, 150000 * t) + (∫ t in (0.002 : ℝ)..0.004, (600 - 150000 * t)) = 1 / 2 * 0.004 * 300 ∧
      (1 / 2 * 0.004 * 300 : ℝ) = 0.6 ∧ v = 0.6 / 0.024 ∧ (0.6 / 0.024 : ℝ) = 25 := by
  have e : (∫ t in (0 : ℝ)..0.002, 150000 * t) + (∫ t in (0.002 : ℝ)..0.004, (600 - 150000 * t)) = 0.6 := by
    exact trikotnik
  rw [e] at h ⊢
  unfold p at h
  exact ⟨by norm_num, by norm_num, by rw [eq_div_iff (by norm_num)]; linarith, by norm_num⟩

example := k_graf 25 (by rw [trikotnik]; norm_num [p])

/-- Par 3 in 4: vsota 7 = |5| + |−2|, pravilna je 3.
trditev: FIZ-SS-1/gibalna-kolicina#k-par-7
besedilo: »Vsota je $7$: tako dobiš, če sešteješ velikosti brez predznaka. Pravilna vsota pred trkom je $5 - 2 = 3$.« -/
theorem k_par_7 : (3 : ℝ) + 4 = 7 ∧ |(5 : ℝ)| + |(-2 : ℝ)| = 7 ∧ (5 : ℝ) + -2 = 5 - 2 ∧ (5 - 2 : ℝ) = 3 := by
  norm_num [abs_of_neg]

/-- Par −5 in 2.
trditev: FIZ-SS-1/gibalna-kolicina#k-par-minus
besedilo: »Vsota $-3$ ni enaka vsoti pred trkom, $3$.« -/
theorem k_par_minus : (-5 : ℝ) + 2 = -3 ∧ (5 : ℝ) + -2 = 3 ∧ (-3 : ℝ) ≠ 3 := by norm_num

/-- Par 0 in 0: hitrosti obeh kosov nič ne ohranita vsote 3.
trditev: FIZ-SS-1/gibalna-kolicina#k-par-nic
besedilo: »Kosa se ne moreta oba ustaviti, ker je bila skupna gibalna količina pred trkom $3$, ne $0$.« -/
theorem k_par_nic (m₁ m₂ v₁ v₂ : ℝ) (h1 : p m₁ v₁ = 5) (h2 : p m₂ v₂ = -2) :
    ¬ Ohr m₁ m₂ v₁ v₂ 0 0 ∧ p m₁ v₁ + p m₂ v₂ = 3 := by
  refine ⟨fun h => ?_, by rw [h1, h2]; norm_num⟩
  rw [Ohr, h1, h2] at h; norm_num [p] at h

example := k_par_nic 1 1 5 (-2) (by norm_num [p]) (by norm_num [p])

/-- Pravilni par.
trditev: FIZ-SS-1/gibalna-kolicina#k-par
besedilo: »Ohranja se vsota: pred trkom $5 + (-2) = 3$, po trku $-1 + 4 = 3\,\mathrm{kg\,m/s}$.« -/
theorem k_par : (5 : ℝ) + (-2) = 3 ∧ (-1 : ℝ) + 4 = 3 := by norm_num

/-- Sokol in golob: enako veliki spremembi, golob pa bolj spremeni hitrost (10 proti 5).
trditev: FIZ-SS-1/gibalna-kolicina#k-sokol
besedilo: »V Primeru 3 je $\Delta p_2 = 5\,\mathrm{N\,s}$ za goloba in $-5\,\mathrm{N\,s}$ za sokola. Sunka sta nasprotno enaka; lažji golob le bolj spremeni hitrost.« -/
theorem k_sokol (w : ℝ) (h : Sprimeta 1 0.5 30 15 w) :
    p 0.5 w - p 0.5 15 = 5 ∧ p 1 w - p 1 30 = -5 ∧ |w - 30| < |w - 15| := by
  obtain rfl := ((p3_hitrost w).1 h).2
  norm_num [p, abs_of_neg]

example := k_sokol 25 (by norm_num [Sprimeta, Ohr, p])

/-- Čoln: pri hitrosti −2 (enaki hitrosti) ohranitev ne velja; lažji čoln ima večjo hitrost.
trditev: FIZ-SS-1/gibalna-kolicina#k-coln-2
besedilo: »Enaki morata biti gibalni količini, ne hitrosti. Čoln ima manjšo maso, zato večjo hitrost.« -/
theorem k_coln_2 (w : ℝ) (h : Ohr 70 50 0 0 2 w) : ¬ Ohr 70 50 0 0 2 (-2) ∧ p 70 2 = -p 50 w ∧ (50 : ℝ) < 70 ∧ 2 < |w| := by
  unfold Ohr p at *
  have e : w = -2.8 := by linarith
  subst e; norm_num [abs_of_neg]

example := k_coln_2 (-2.8) (by norm_num [Ohr, p])

/-- Čoln: mirujoč čoln (0) ali hitrost +2,8 ne ohranita skupne gibalne količine nič.
trditev: FIZ-SS-1/gibalna-kolicina#k-coln-0
besedilo: »Pred skokom je skupna gibalna količina nič. Ribič dobi gibalno količino proti bregu, zato jo mora čoln dobiti v nasprotno smer.« -/
theorem k_coln_0 (w : ℝ) (h : Ohr 70 50 0 0 2 w) : p 70 0 + p 50 0 = 0 ∧ ¬ Ohr 70 50 0 0 2 0 ∧ 0 < p 70 2 ∧ p 50 w < 0 := by
  unfold Ohr p at *
  exact ⟨by norm_num, by norm_num, by norm_num, by linarith⟩

example := k_coln_0 (-2.8) (by norm_num [Ohr, p])

/-- Čoln: velikost 2,8 je prava, smer nasprotna.
trditev: FIZ-SS-1/gibalna-kolicina#k-coln-predznak
besedilo: »Velikost je prava, smer ne: skupna gibalna količina mora ostati nič, zato se čoln giblje nasprotno od ribiča.« -/
theorem k_coln_predznak (w : ℝ) (h : Ohr 70 50 0 0 2 w) : |w| = 2.8 ∧ w ≠ 2.8 ∧ p 70 2 + p 50 w = 0 ∧ w * 2 < 0 := by
  unfold Ohr p at *
  have e : w = -2.8 := by linarith
  subst e; norm_num [abs_of_neg]

example := k_coln_predznak (-2.8) (by norm_num [Ohr, p])

/-- Čoln: ribič 70 kg skoči z 2 m/s, čoln 50 kg.
trditev: FIZ-SS-1/gibalna-kolicina#k-coln
besedilo: »$0 = 70 \cdot 2 + 50 \cdot v'$, torej $v' = -2{,}8\,\mathrm{m/s}$: čoln odplava stran od brega.« -/
theorem k_coln (w : ℝ) : (Ohr 70 50 0 0 2 w ↔ 0 = 70 * 2 + 50 * w) ∧ (0 = 70 * 2 + 50 * w ↔ w = -2.8) ∧ (-2.8 : ℝ) < 0 := by
  unfold Ohr p
  refine ⟨by norm_num, ?_, by norm_num⟩
  constructor <;> intro h <;> linarith

end Evklid.Lekcije.FIZ_SS_1.GibalnaKolicina
