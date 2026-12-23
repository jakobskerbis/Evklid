/-
vir: content/lessons/FIZ-OS-9/delo.md
sha256: 28153077b14f69f9b086632ad9a6a390aaf360674c165bb7aab224631996f9f4
Model: količine so realna števila v osnovnih enotah SI, enota je faktor (m = N = kg = 1, cm = m/100, km = 1000 m, gram = kg/1000,
J = N·m, kJ = 1000 J, sekunda s₁ = 1), g₀ = 10 N/kg kot v lekciji. Sila in premik sta vektorja v ravnini (`Ravnina`, prva os je
vodoravna, druga navpična), delo stalne sile je njun skalarni produkt (`delo`); obrazec F·s za silo v smeri gibanja, delo 0 pri
pravokotni sili ali ničelnem premiku in delo pri dviganju so iz tega izpeljani. Pri enakomernem dviganju je sila navzgor enaka
teži (1. Newtonov zakon). Pri sili, ki se vzdolž poti spreminja, je delo integral sile po poti.
Ni v Leanu: utrujenost in poraba energije v mišicah, upor zraka in veter kot pojava, energija (napoved prihodnje lekcije),
simulacija, približna teža jabolka, zgodbe, navodila in risbe.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.FIZ_OS_9.Delo

/-- meter -/
noncomputable def m : ℝ := 1
/-- centimeter -/
noncomputable def cm : ℝ := m / 100
/-- kilometer -/
noncomputable def km : ℝ := 1000 * m
/-- sekunda -/
noncomputable def s₁ : ℝ := 1
/-- kilogram -/
noncomputable def kg : ℝ := 1
/-- gram -/
noncomputable def gram : ℝ := kg / 1000
/-- newton: 1 kg·m/s² -/
noncomputable def N : ℝ := kg * m / s₁ ^ 2
/-- joule -/
noncomputable def J : ℝ := N * m
/-- kilojoule -/
noncomputable def kJ : ℝ := 1000 * J
/-- težni pospešek 10 N/kg -/
noncomputable def g₀ : ℝ := 10 * (N / kg)

/-- Vektorji v navpični ravnini: prva komponenta vodoravna, druga navpična. -/
abbrev Ravnina : Type := EuclideanSpace ℝ (Fin 2)

/-- Delo stalne sile F pri premiku d. -/
noncomputable def delo (F d : Ravnina) : ℝ := inner ℝ F d

/-- Delo po komponentah.
pomozno -/
theorem komponente (a b c d : ℝ) : delo !₂[a, b] !₂[c, d] = a * c + b * d := by
  simp [delo, PiLp.inner_apply, Fin.sum_univ_two]; ring

/-- Sila velikosti F in premik dolžine s v isti smeri u.
pomozno -/
theorem v_smeri (F s : ℝ) (u : Ravnina) (hu : ‖u‖ = 1) : delo (F • u) (s • u) = F * s := by
  unfold delo
  rw [real_inner_smul_left, real_inner_smul_right, real_inner_self_eq_norm_sq, hu]; ring

/-- Vodoravna sila in vodoravni premik.
pomozno -/
theorem vodoravno (F s : ℝ) : delo !₂[F, 0] !₂[s, 0] = F * s := by rw [komponente]; ring

/-! ## Razlaga -/

/-- Tabela: delo 50 N na 10 m je osnova; druga in tretja vrstica dvakrat toliko.
trditev: FIZ-OS-9/delo#tabela
besedilo: »| dve debli | 100 | 10 | dvakrat toliko | | eno deblo, dlje | 50 | 20 | dvakrat toliko |« -/
theorem tabela : delo !₂[100 * N, 0] !₂[10 * m, 0] = 2 * delo !₂[50 * N, 0] !₂[10 * m, 0] ∧
    delo !₂[50 * N, 0] !₂[20 * m, 0] = 2 * delo !₂[50 * N, 0] !₂[10 * m, 0] := by
  simp only [vodoravno]; norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

/-- Razlaga 1: dvakratna sila ali dvakratna pot je kot dve vlečenji; delo strogo raste s silo in s potjo (F, s > 0).
trditev: FIZ-OS-9/delo#raste
besedilo: »Dve debli na isti razdalji sta kot dvakrat po eno deblo. Eno deblo na dvakrat daljši poti je kot dve vlečenji drugo za drugim. Delo torej raste s silo in raste s potjo.« -/
theorem raste (F s : ℝ) (hF : 0 < F) (hs : 0 < s) (u : Ravnina) (hu : ‖u‖ = 1) :
    delo ((2 * F) • u) (s • u) = delo (F • u) (s • u) + delo (F • u) (s • u) ∧
    delo (F • u) ((2 * s) • u) = delo (F • u) (s • u) + delo (F • u) (s • u) ∧
    (∀ F', F < F' → delo (F • u) (s • u) < delo (F' • u) (s • u)) ∧
    ∀ s', s < s' → delo (F • u) (s • u) < delo (F • u) (s' • u) := by
  simp only [v_smeri _ _ u hu]
  exact ⟨by ring, by ring, fun F' h => mul_lt_mul_of_pos_right h hs, fun s' h => mul_lt_mul_of_pos_left h hF⟩

example := (raste 50 10 (by norm_num) (by norm_num) (EuclideanSpace.single 0 1) (by simp)).2.2.1 100 (by norm_num)
example := (raste 50 10 (by norm_num) (by norm_num) (EuclideanSpace.single 0 1) (by simp)).2.2.2 20 (by norm_num)

/-- Premisli: dvakratna sila in dvakratna pot; splošno k in l.
trditev: FIZ-OS-9/delo#stirikrat
besedilo: »Štirikrat več. Sila je dvakrat večja in pot dvakrat daljša, $2 \cdot 2 = 4$. Delo raste kot zmnožek sile in poti.« -/
theorem stirikrat (F s k l : ℝ) : delo !₂[2 * F, 0] !₂[2 * s, 0] = 4 * delo !₂[F, 0] !₂[s, 0] ∧ (2 : ℝ) * 2 = 4 ∧
    delo !₂[k * F, 0] !₂[l * s, 0] = k * l * delo !₂[F, 0] !₂[s, 0] := by
  simp only [vodoravno]
  exact ⟨by ring, by norm_num, by ring⟩

/-- Pravilo: stalna sila velikosti F v smeri gibanja u (|u| = 1), pot s; isto je ploščina ∫ F dx pod grafom sile.
besedilo-kratko: obrazec v svoji vrstici je krajši od 15 znakov
trditev: FIZ-OS-9/delo#pravilo
besedilo: »$$A = F \cdot s$$« -/
theorem pravilo (A F s : ℝ) (u : Ravnina) (hu : ‖u‖ = 1) (hA : A = delo (F • u) (s • u)) :
    A = F * s ∧ A = ∫ _ in (0 : ℝ)..s, F := by
  have e : A = F * s := by rw [hA, v_smeri F s u hu]
  refine ⟨e, ?_⟩
  rw [e, intervalIntegral.integral_const, smul_eq_mul]; ring

example := pravilo _ 50 10 (EuclideanSpace.single 0 1) (by simp) rfl

/-- Bober: osnova in zadnja vrstica tabele.
trditev: FIZ-OS-9/delo#bober
besedilo: »Za bobra: $A = 50\,\mathrm{N} \cdot 10\,\mathrm{m} = 500\,\mathrm{N\,m}$, v zadnji vrstici pa $100 \cdot 20 = 2000\,\mathrm{N\,m}$, res štirikrat več.« -/
theorem bober : delo !₂[50 * N, 0] !₂[10 * m, 0] = 50 * N * (10 * m) ∧ 50 * N * (10 * m) = 500 * (N * m) ∧
    delo !₂[100 * N, 0] !₂[20 * m, 0] = 100 * 20 ∧ (100 : ℝ) * 20 = 2000 * (N * m) ∧
    2000 * (N * m) = 4 * (500 * (N * m)) := by
  simp only [vodoravno]; norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

/-- Enota: F newtonov na poti s metrov da F·s joulov.
trditev: FIZ-OS-9/delo#joule
besedilo: »$$1\,\mathrm{J} = 1\,\mathrm{N} \cdot 1\,\mathrm{m}$$« -/
theorem joule (F s : ℝ) : F * N * (s * m) = F * s * J ∧ 1 * J = 1 * N * (1 * m) := by
  constructor <;> unfold J <;> ring

/-- Enota: 1 N na 1 m v smeri sile opravi 1 J; tudi navpično (dvig jabolka z 1 N za meter).
trditev: FIZ-OS-9/delo#en-joule
besedilo: »Delo $1\,\mathrm{J}$ opravi sila $1\,\mathrm{N}$, ko telo premakne za $1\,\mathrm{m}$ v svoji smeri.« -/
theorem en_joule : delo !₂[1 * N, 0] !₂[1 * m, 0] = 1 * J ∧ delo !₂[0, 1 * N] !₂[0, 1 * m] = 1 * J := by
  rw [vodoravno, komponente]; norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

/-- Uganka: A premik 0; C sila navzgor, premik 100 m vodoravno; B sila F > 0 in premik 2 m v isto smer.
trditev: FIZ-OS-9/delo#uganka
besedilo: »V prizoru A, ker je pot balvana $s = 0$, in v prizoru C, ker sila, s katero štorklja drži vejo, kaže navzgor, veja pa se premika vodoravno. Delo opravi le veter v prizoru B: sila in premik lista kažeta v isto smer.« -/
theorem uganka (F : ℝ) (hF : 0 < F) (S : Ravnina) : delo S 0 = 0 ∧ delo !₂[0, F] !₂[100 * m, 0] = 0 ∧
    0 < delo !₂[F, 0] !₂[2 * m, 0] := by
  refine ⟨by simp [delo], by rw [komponente]; ring, ?_⟩
  rw [vodoravno]
  have : 0 < 2 * m := by norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]
  positivity

example := uganka 1 (by norm_num) !₂[5000, 0]

/-- Delo nič pri premiku 0, za vsako silo.
trditev: FIZ-OS-9/delo#ni-premika
besedilo: »Če se telo ne premakne ($s = 0$), je $A = 0$, ne glede na to, kako velika je sila.« -/
theorem ni_premika (F : Ravnina) : delo F 0 = 0 := by simp [delo]

/-- Delo nič pri pravokotni sili: delo je 0 natanko tedaj, ko je kot med silo in premikom 90° (ničelni vektor
ima po dogovoru kot 90° z vsakim).
trditev: FIZ-OS-9/delo#pravokotna
besedilo: »Če je sila **pravokotna** na smer gibanja, ne opravi dela.« -/
theorem pravokotna (F d : Ravnina) :
    delo F d = 0 ↔ InnerProductGeometry.angle F d = Real.pi / 2 := by
  unfold delo
  exact InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two F d

/-- Simulacija: pri kotu θ je delo F·s·cos θ; pri 0° F·s, pri 90° nič, vmes manjše od F·s (F, s > 0).
trditev: FIZ-OS-9/delo#vmesni-koti
besedilo: »Opazi, kako delo pade na nič. Pri vmesnih kotih je delo manjše, ker vleče naprej le del sile.« -/
theorem vmesni_koti (F s θ : ℝ) (hF : 0 < F) (hs : 0 < s) (h₀ : 0 < θ) (h₁ : θ < Real.pi / 2) :
    delo !₂[F * Real.cos θ, F * Real.sin θ] !₂[s, 0] = F * Real.cos θ * s ∧
    delo !₂[F * Real.cos 0, F * Real.sin 0] !₂[s, 0] = F * s ∧
    delo !₂[F * Real.cos (Real.pi / 2), F * Real.sin (Real.pi / 2)] !₂[s, 0] = 0 ∧
    0 < F * Real.cos θ * s ∧ F * Real.cos θ * s < F * s := by
  simp only [komponente]
  have hc : 0 < Real.cos θ := Real.cos_pos_of_mem_Ioo ⟨by linarith, h₁⟩
  have hc' : Real.cos θ < 1 := by
    rw [← Real.cos_zero]
    exact Real.cos_lt_cos_of_nonneg_of_le_pi_div_two le_rfl h₁.le h₀
  refine ⟨by ring, by rw [Real.cos_zero]; ring, by rw [Real.cos_pi_div_two]; ring, by positivity, ?_⟩
  exact mul_lt_mul_of_pos_right (mul_lt_of_lt_one_right hF hc') hs

example := vmesni_koti 10 2 1 (by norm_num) (by norm_num) (by norm_num) (by linarith [Real.pi_gt_three])

/-- Enakomerno dviganje: rezultanta sile navzgor P in teže M·g je 0.
trditev: FIZ-OS-9/delo#uravnotezena
besedilo: »Ko telo dvigamo enakomerno (s stalno hitrostjo), mora sila navzgor uravnotežiti njegovo težo $F_g = m \cdot g$« -/
theorem uravnotezena (P M g : ℝ) : P + (-(M * g)) = 0 ↔ P = M * g := by
  constructor <;> intro h <;> linarith

/-- Dviganje: enakomerno, zato je sila navzgor P enaka teži Fg; premik je h navzgor.
trditev: FIZ-OS-9/delo#dviganje
besedilo: »$$A = F_g \cdot h$$« -/
theorem dviganje (A P Fg h : ℝ) (enakomerno : P + (-Fg) = 0) (hA : A = delo !₂[0, P] !₂[0, h]) : A = Fg * h := by
  have : P = Fg := by linarith
  rw [hA, komponente, this]; ring

example := dviganje 20 4 4 5 (by norm_num) (by rw [komponente]; norm_num)

/-- Delo proti teži Fg po poljubni lomljeni poti (seznam premikov) je Fg krat skupna višina; za isti skupni premik v višino
enako kot naravnost.
trditev: FIZ-OS-9/delo#visina
besedilo: »Delo proti teži je odvisno le od višine: veverica, ki spleza na isto vejo po ovinkih ali naravnost, opravi proti teži enako delo.« -/
theorem visina (Fg : ℝ) (pot : List Ravnina) : (pot.map (delo !₂[0, Fg])).sum = Fg * (pot.map (fun d => d 1)).sum ∧
    (pot.map (delo !₂[0, Fg])).sum = delo !₂[0, Fg] !₂[0, (pot.map (fun d => d 1)).sum] := by
  have e : (pot.map (delo !₂[0, Fg])).sum = Fg * (pot.map (fun d => d 1)).sum := by
    induction pot with
    | nil => simp
    | cons d l ih =>
      simp only [List.map_cons, List.sum_cons, ih, mul_add]
      congr 1
      simp [delo, PiLp.inner_apply, Fin.sum_univ_two]; ring
  exact ⟨e, by rw [e, komponente]; ring⟩

/-- Pretvorbi enot.
trditev: FIZ-OS-9/delo#enote
besedilo: »$250\,\mathrm{cm} = 2{,}5\,\mathrm{m}$ in $400\,\mathrm{g} = 0{,}4\,\mathrm{kg}$. Le tako dobiš delo v joulih.« -/
theorem enote : 250 * cm = 2.5 * m ∧ 400 * gram = 0.4 * kg := by norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

/-! ## Primer 1: jadrnica -/

/-- Primer 1, 1. korak: sila F in pot s v isti smeri u.
trditev: FIZ-OS-9/delo#jadrnica-1
besedilo: »Sila in premik kažeta v isto smer, zato velja $A = F \cdot s$.« -/
theorem jadrnica_1 (F s : ℝ) (u : Ravnina) (hu : ‖u‖ = 1) : delo (F • u) (s • u) = F * s := v_smeri F s u hu

example := jadrnica_1 200 50 (EuclideanSpace.single 0 1) (by simp)

/-- Primer 1, 2. korak.
trditev: FIZ-OS-9/delo#jadrnica-2
besedilo: »Vstavimo: $A = 200\,\mathrm{N} \cdot 50\,\mathrm{m} = 10\,000\,\mathrm{J}$.« -/
theorem jadrnica_2 : delo !₂[200 * N, 0] !₂[50 * m, 0] = 200 * N * (50 * m) ∧ 200 * N * (50 * m) = 10000 * J := by
  rw [vodoravno]; norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

/-- Primer 1, 3. korak.
trditev: FIZ-OS-9/delo#jadrnica-3
besedilo: »Velika števila zapišemo krajše: $10\,000\,\mathrm{J} = 10\,\mathrm{kJ}$, ker je $1\,\mathrm{kJ} = 1000\,\mathrm{J}$.« -/
theorem jadrnica_3 : 10000 * J = 10 * kJ ∧ 1 * kJ = 1000 * J := by norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

/-- Primer 1, odgovor.
trditev: FIZ-OS-9/delo#jadrnica-4
besedilo: »Odgovor: sila vetra opravi $10\,\mathrm{kJ}$ dela.« -/
theorem jadrnica_4 : delo !₂[200 * N, 0] !₂[50 * m, 0] = 10 * kJ := by rw [vodoravno]; norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

/-! ## Primer 2: veverica -/

/-- Primer 2, obrazec.
trditev: FIZ-OS-9/delo#veverica-obrazec
besedilo: »Teža: $F_g = m \cdot g$, nato $A = F_g \cdot h$« -/
theorem veverica_obrazec (A P Fg M g h : ℝ) (hF : Fg = M * g) (enakomerno : P + (-Fg) = 0)
    (hA : A = delo !₂[0, P] !₂[0, h]) : Fg = M * g ∧ A = Fg * h ∧ A = M * g * h := by
  have e := dviganje A P Fg h enakomerno hA
  exact ⟨hF, e, by rw [e, hF]⟩

example := veverica_obrazec 20 4 4 0.4 10 5 (by norm_num) (by norm_num) (by rw [komponente]; norm_num)

/-- Primer 2, 1. korak.
trditev: FIZ-OS-9/delo#veverica-1
besedilo: »Maso pretvorimo v kilograme, ker je $g$ v $\mathrm{\frac{N}{kg}}$: $m = 0{,}4\,\mathrm{kg}$.« -/
theorem veverica_1 : 400 * gram = 0.4 * kg := by norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

/-- Primer 2, 2. korak.
trditev: FIZ-OS-9/delo#veverica-2
besedilo: »Pri enakomernem plezanju je sila navzgor enaka teži: $F_g = 0{,}4 \cdot 10 = 4\,\mathrm{N}$.« -/
theorem veverica_2 (P : ℝ) (enakomerno : P + (-(400 * gram * g₀)) = 0) : P = 0.4 * 10 ∧ (0.4 : ℝ) * 10 = 4 * N := by
  norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀] at *
  linarith

example := veverica_2 4 (by norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀])

/-- Primer 2, 3. korak.
trditev: FIZ-OS-9/delo#veverica-3
besedilo: »Pot v smeri te sile je višina: $A = 4\,\mathrm{N} \cdot 5\,\mathrm{m} = 20\,\mathrm{J}$.« -/
theorem veverica_3 : delo !₂[0, 4 * N] !₂[0, 5 * m] = 4 * N * (5 * m) ∧ 4 * N * (5 * m) = 20 * J := by
  rw [komponente]; norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

/-- Primer 2, odgovor iz podatkov naloge; vodoravni odmiki x na poti ne vplivajo.
trditev: FIZ-OS-9/delo#veverica-4
besedilo: »Odgovor: veverica proti teži opravi $20\,\mathrm{J}$ dela.« -/
theorem veverica_4 (P x : ℝ) (enakomerno : P + (-(400 * gram * g₀)) = 0) : delo !₂[0, P] !₂[x, 5 * m] = 20 * J := by
  have e := veverica_2 P enakomerno
  rw [e.1, komponente]; norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

example := veverica_4 4 3 (by norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀])

/-! ## Primer 3: stol na terasi -/

/-- Primer 3, obrazec (s ≠ 0).
trditev: FIZ-OS-9/delo#stol-obrazec
besedilo: »Iz $A = F \cdot s$ sledi $F = \dfrac{A}{s}$« -/
theorem stol_obrazec (A F s : ℝ) (hs : s ≠ 0) : A = F * s ↔ F = A / s := by rw [eq_div_iff hs, eq_comm]

example := stol_obrazec 90 36 2.5 (by norm_num)

/-- Primer 3, 1. korak.
trditev: FIZ-OS-9/delo#stol-1
besedilo: »Pot pretvorimo v metre, da bo sila v newtonih: $s = 2{,}5\,\mathrm{m}$.« -/
theorem stol_1 : 250 * cm = 2.5 * m := by norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

/-- Primer 3, 2. korak.
trditev: FIZ-OS-9/delo#stol-2
besedilo: »Iščemo silo, zato enačbo delimo s $s$: $F = \dfrac{A}{s}$.« -/
theorem stol_2 (A F s : ℝ) (hs : s ≠ 0) (h : A = F * s) : F = A / s := (stol_obrazec A F s hs).mp h

example := stol_2 90 36 2.5 (by norm_num) (by norm_num)

/-- Primer 3, 3. korak.
trditev: FIZ-OS-9/delo#stol-3
besedilo: »Vstavimo: $F = \dfrac{90}{2{,}5} = 36\,\mathrm{N}$.« -/
theorem stol_3 (F : ℝ) (h : delo !₂[F, 0] !₂[250 * cm, 0] = 90 * J) : F = 90 / 2.5 ∧ (90 : ℝ) / 2.5 = 36 * N := by
  rw [vodoravno] at h
  norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀] at *
  linarith

example := stol_3 36 (by rw [vodoravno]; norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀])

/-- Primer 3, 4. korak.
trditev: FIZ-OS-9/delo#stol-4
besedilo: »Preverimo: $36 \cdot 2{,}5 = 90$, delo je res $90\,\mathrm{J}$. ✓« -/
theorem stol_4 : (36 : ℝ) * 2.5 = 90 ∧ delo !₂[36 * N, 0] !₂[2.5 * m, 0] = 90 * J := by
  rw [vodoravno]; norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

/-- Primer 3, odgovor.
trditev: FIZ-OS-9/delo#stol-5
besedilo: »Odgovor: veter je stol potiskal s silo $36\,\mathrm{N}$.« -/
theorem stol_5 (F : ℝ) : delo !₂[F, 0] !₂[250 * cm, 0] = 90 * J ↔ F = 36 * N := by
  rw [vodoravno]
  norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]
  constructor <;> intro h <;> linarith

/-! ## Primer 4: zrno toče -/

/-- Primer 4, obrazec: teža kaže navzdol (−), premik −h navzdol.
trditev: FIZ-OS-9/delo#toca-obrazec
besedilo: »$F_g = m \cdot g$, nato $A = F_g \cdot h$« -/
theorem toca_obrazec (A Fg M g h : ℝ) (hF : Fg = M * g) (hA : A = delo !₂[0, -Fg] !₂[0, -h]) :
    Fg = M * g ∧ A = Fg * h := by
  refine ⟨hF, ?_⟩
  rw [hA, komponente]; ring

example := toca_obrazec 200 0.1 0.01 10 2000 (by norm_num) (by rw [komponente]; norm_num)

/-- Primer 4, 1. korak.
trditev: FIZ-OS-9/delo#toca-1
besedilo: »Pretvorimo enote: $m = 0{,}01\,\mathrm{kg}$, $h = 2000\,\mathrm{m}$.« -/
theorem toca_1 : 10 * gram = 0.01 * kg ∧ 2 * km = 2000 * m := by norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

/-- Primer 4, 2. korak: teža in premik kažeta navzdol, delo je pozitivno (za vsak h > 0).
trditev: FIZ-OS-9/delo#toca-2
besedilo: »Teža kaže navzdol, zrno se giblje navzdol, zato teža opravlja delo. Teža zrna: $F_g = 0{,}01 \cdot 10 = 0{,}1\,\mathrm{N}$.« -/
theorem toca_2 (h : ℝ) (hh : 0 < h) : 10 * gram * g₀ = 0.01 * 10 ∧ (0.01 : ℝ) * 10 = 0.1 * N ∧
    0 < delo !₂[0, -(10 * gram * g₀)] !₂[0, -h] := by
  rw [komponente]
  norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]
  exact hh

example := toca_2 2000 (by norm_num)

/-- Primer 4, izid iz podatkov naloge.
trditev: FIZ-OS-9/delo#toca-3
besedilo: »$A = 200\,\mathrm{J}$. Majhna sila na zelo dolgi poti opravi kar veliko dela.« -/
theorem toca_3 : delo !₂[0, -(10 * gram * g₀)] !₂[0, -(2 * km)] = 200 * J := by
  rw [komponente]; norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

/-! ## Pogoste napake -/

/-- Napaka 1: 90 : 250 = 0,36 je stokrat premajhen rezultat (prav je 36 N).
trditev: FIZ-OS-9/delo#napaka-cm
besedilo: »Joule je newton krat **meter**, zato pot v centimetrih da stokrat premajhen rezultat. Najprej pretvori: $250\,\mathrm{cm} = 2{,}5\,\mathrm{m}$.« -/
theorem napaka_cm (A s : ℝ) : 1 * J = 1 * N * (1 * m) ∧ A / (100 * s) = A / s / 100 ∧ (90 : ℝ) / 250 = 0.36 ∧
    (0.36 : ℝ) = 36 / 100 ∧ 250 * cm = 2.5 * m := by
  refine ⟨by norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀], by rw [mul_comm, div_div], by norm_num, by norm_num, by norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]⟩

/-- Napaka 2: 2 · 3 = 6 ni delo pri dvigu 2 kg za 3 m; teža je 20 N, delo 60 J.
trditev: FIZ-OS-9/delo#napaka-masa
besedilo: »Najprej $F_g = m \cdot g = 20\,\mathrm{N}$, nato $A = 60\,\mathrm{J}$.« -/
theorem napaka_masa : 2 * kg * g₀ = 20 * N ∧ delo !₂[0, 2 * kg * g₀] !₂[0, 3 * m] = 60 * J ∧
    delo !₂[0, 2 * kg * g₀] !₂[0, 3 * m] ≠ 6 * J := by
  rw [komponente]; norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

/-- Napaka 3: premik je 0, zato je delo vsake sile F nič.
trditev: FIZ-OS-9/delo#napaka-trud
besedilo: »na zidu ali veji sila ne opravi dela, ker je $s = 0$.« -/
theorem napaka_trud (F u : Ravnina) (s : ℝ) (hs : s = 0) : delo F (s • u) = 0 := by rw [hs, zero_smul]; exact ni_premika F

example := napaka_trud (!₂[0, 600]) (!₂[1, 0]) 0 rfl

/-- Napaka 4: vedro s težo G > 0: sila roke navzgor, premik 100 m vodoraven; delo je 0 in ne G · 100 m. Šteje komponenta
premika v smeri sile.
trditev: FIZ-OS-9/delo#napaka-vedro
besedilo: »Sila roke kaže navzgor, premik je vodoraven, zato je to delo nič. Šteje le pot v smeri sile.« -/
theorem napaka_vedro (G x y : ℝ) (hG : 0 < G) : delo !₂[0, G] !₂[100 * m, 0] = 0 ∧
    delo !₂[0, G] !₂[100 * m, 0] ≠ G * (100 * m) ∧ delo !₂[0, G] !₂[x, y] = G * y := by
  simp only [komponente]
  refine ⟨by ring, ?_, by ring⟩
  have : 0 < G * (100 * m) := by norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]; exact hG
  intro h; linarith

example := napaka_vedro 100 3 4 (by norm_num)

/-- Napaka 5: F newtonov krat s metrov je F·s joulov.
trditev: FIZ-OS-9/delo#napaka-enota
besedilo: »Delo je sila krat pot, zato $\mathrm{N} \cdot \mathrm{m} = \mathrm{J}$.« -/
theorem napaka_enota (F s : ℝ) : F * N * (s * m) = F * s * J ∧ N * m = J := ⟨(joule F s).1, rfl⟩

/-! ## Povzetek -/

/-- Povzetek: A = F·s z obema obrnjenima oblikama (F, s ≠ 0).
trditev: FIZ-OS-9/delo#povzetek-oblike
besedilo: »Za stalno silo v smeri gibanja: $A = F \cdot s$; obrnjeno $F = A/s$, $s = A/F$.« -/
theorem povzetek_oblike (A F s : ℝ) (hF : F ≠ 0) (hs : s ≠ 0) (u : Ravnina) (hu : ‖u‖ = 1)
    (hA : A = delo (F • u) (s • u)) : A = F * s ∧ F = A / s ∧ s = A / F := by
  rw [v_smeri F s u hu] at hA
  exact ⟨hA, by rw [hA]; field_simp, by rw [hA]; field_simp⟩

example := povzetek_oblike _ 50 10 (by norm_num) (by norm_num) (EuclideanSpace.single 0 1) (by simp) rfl

/-- Povzetek: pretvorba J in kJ.
trditev: FIZ-OS-9/delo#povzetek-enota
besedilo: »Enota je joule: $1\,\mathrm{J} = 1\,\mathrm{N} \cdot 1\,\mathrm{m}$; $1\,\mathrm{kJ} = 1000\,\mathrm{J}$.« -/
theorem povzetek_enota (x : ℝ) : 1 * J = 1 * N * (1 * m) ∧ 1 * kJ = 1000 * J ∧ x * J = x / 1000 * kJ := by
  refine ⟨by norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀], by norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀], by unfold kJ; ring⟩

/-- Povzetek: obe možnosti za delo nič.
trditev: FIZ-OS-9/delo#povzetek-nic
besedilo: »Delo je nič, če je $s = 0$ ali če je sila pravokotna na gibanje.« -/
theorem povzetek_nic (F d : Ravnina) (h : d = 0 ∨ InnerProductGeometry.angle F d = Real.pi / 2) : delo F d = 0 := by
  rcases h with rfl | h
  · exact ni_premika F
  · exact InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two F d |>.mpr h

example := povzetek_nic (!₂[0, 20]) (!₂[100, 0])
  (Or.inr ((InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two _ _).1 (by simp [PiLp.inner_apply])))

/-- Povzetek: enakomerno dviganje mase M za višino h.
trditev: FIZ-OS-9/delo#povzetek-dviganje
besedilo: »Pri enakomernem dviganju: $F_g = m \cdot g$ in $s = h$, torej $A = m \cdot g \cdot h$.« -/
theorem povzetek_dviganje (A P M g h : ℝ) (enakomerno : P + (-(M * g)) = 0) (hA : A = delo !₂[0, P] !₂[0, h]) :
    P = M * g ∧ A = M * g * h := ⟨by linarith, dviganje A P (M * g) h enakomerno hA⟩

example := povzetek_dviganje 20 4 0.4 10 5 (by norm_num) (by rw [komponente]; norm_num)

/-! ## Drugače -/

/-- Recept, 2. korak: sila navpična in premik vodoraven (pravokotna), ali premik 0.
trditev: FIZ-OS-9/delo#recept-nic
besedilo: »Če je pravokotna ali se telo ne premakne, je $A = 0$.« -/
theorem recept_nic (P s : ℝ) (F : Ravnina) : delo !₂[0, P] !₂[s, 0] = 0 ∧ delo F 0 = 0 :=
  ⟨by rw [komponente]; ring, ni_premika F⟩

/-- Recept, 4. korak: tri enakovredne oblike (F, s ≠ 0).
trditev: FIZ-OS-9/delo#recept
besedilo: »Uporabi $A = F \cdot s$ (ali obrnjeno $F = \dfrac{A}{s}$, $s = \dfrac{A}{F}$).« -/
theorem recept (A F s : ℝ) (hF : F ≠ 0) (hs : s ≠ 0) : (A = F * s ↔ F = A / s) ∧ (A = F * s ↔ s = A / F) :=
  ⟨stol_obrazec A F s hs, by rw [eq_div_iff hF, eq_comm, mul_comm]⟩

example := recept 90 36 2.5 (by norm_num) (by norm_num)

/-- Tabela zgledov.
trditev: FIZ-OS-9/delo#zgledi
besedilo: »| 10 | 2 | 20 | | 10 | 4 | 40 | | 20 | 4 | 80 | | 40 | 0,5 | 20 |« -/
theorem zgledi : ∀ p ∈ ([(10, 2, 20), (10, 4, 40), (20, 4, 80), (40, 0.5, 20)] : List (ℝ × ℝ × ℝ)),
    delo !₂[p.1 * N, 0] !₂[p.2.1 * m, 0] = p.2.2 * J := by
  intro p hp
  rw [vodoravno]
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl <;> norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

example := zgledi (10, 2, 20) (by simp)

/-- Primerjava vrstic tabele; štirikratna sila na četrtini poti da vedno enako delo.
trditev: FIZ-OS-9/delo#primerjava
besedilo: »Iz prve v drugo vrstico se pot podvoji in delo se podvoji. Iz druge v tretjo se podvoji sila in delo spet. V zadnji vrstici je sila štirikrat večja kot v prvi, pot pa štirikrat krajša, zato je delo enako kot v prvi.« -/
theorem primerjava (F s : ℝ) : (4 : ℝ) = 2 * 2 ∧ (40 : ℝ) = 2 * 20 ∧ (20 : ℝ) = 2 * 10 ∧ (80 : ℝ) = 2 * 40 ∧
    (40 : ℝ) = 4 * 10 ∧ (0.5 : ℝ) = 2 / 4 ∧ delo !₂[4 * F, 0] !₂[s / 4, 0] = delo !₂[F, 0] !₂[s, 0] := by
  simp only [vodoravno]
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by ring⟩

/-- Bolj natančno: joule z osnovnimi enotami, iz N = kg·m/s².
trditev: FIZ-OS-9/delo#osnovne-enote
besedilo: »Enoto joule lahko zapišemo z osnovnimi enotami. Ker je $1\,\mathrm{N} = 1\,\mathrm{kg \cdot m/s^2}$, je $1\,\mathrm{J} = 1\,\mathrm{N \cdot m} = 1\,\mathrm{kg \cdot m^2/s^2}$.« -/
theorem osnovne_enote : 1 * N = 1 * (kg * m / s₁ ^ 2) ∧ 1 * J = 1 * (N * m) ∧ 1 * (N * m) = 1 * (kg * m ^ 2 / s₁ ^ 2) := by
  refine ⟨rfl, rfl, ?_⟩
  unfold N; ring

/-- Bolj natančno: delo opravi le komponenta F·cos θ sile v smeri premika; sila nasproti gibanju (F, s > 0) opravi
negativno delo.
trditev: FIZ-OS-9/delo#negativno
besedilo: »Če sila s smerjo gibanja oklepa kot, delo opravi le njen del v smeri premika (to kaže simulacija). Če sila kaže nasprotno gibanju, na primer upor zraka na padajoče zrno toče, opravi **negativno** delo: telo zavira.« -/
theorem negativno (F s : ℝ) (hF : 0 < F) (hs : 0 < s) (u : Ravnina) (hu : ‖u‖ = 1) (S : Ravnina) :
    delo S (s • u) = ‖S‖ * Real.cos (InnerProductGeometry.angle S u) * s ∧ delo (F • (-u)) (s • u) = -(F * s) ∧
    delo (F • (-u)) (s • u) < 0 := by
  have h : delo (F • (-u)) (s • u) = -(F * s) := by
    unfold delo
    rw [real_inner_smul_left, real_inner_smul_right, inner_neg_left, real_inner_self_eq_norm_sq, hu]; ring
  refine ⟨?_, h, by rw [h]; exact neg_neg_of_pos (by positivity)⟩
  have e := InnerProductGeometry.cos_angle_mul_norm_mul_norm S u
  unfold delo
  rw [real_inner_smul_right, ← e, hu]; ring

example := negativno 1 2 (by norm_num) (by norm_num) (EuclideanSpace.single 0 1) (by simp) !₂[3, 4]

/-- Bolj natančno: pri stalni sili F ≥ 0 je lik pod grafom pravokotnik [0, s] × [0, F] s ploščino F·s, enako integralu sile.
trditev: FIZ-OS-9/delo#ploscina
besedilo: »Pri stalni sili je ta lik pravokotnik s stranicama $F$ in $s$.« -/
theorem ploscina (F s : ℝ) (hF : 0 ≤ F) (hs : 0 ≤ s) :
    (MeasureTheory.volume (Set.Icc 0 s ×ˢ Set.Icc 0 F : Set (ℝ × ℝ))).toReal = F * s ∧
    ∫ _ in (0 : ℝ)..s, F = F * s := by
  constructor
  · rw [MeasureTheory.Measure.volume_eq_prod, MeasureTheory.Measure.prod_prod, ENNReal.toReal_mul]
    simp [hF, hs]; ring
  · rw [intervalIntegral.integral_const, smul_eq_mul]; ring

example := ploscina 10 2 (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: kilo pomeni tisoč, zato 1 kJ ni 100 J.
trditev: FIZ-OS-9/delo#kviz-kilo
besedilo: »Predpona kilo pomeni tisoč, kot pri $1\,\mathrm{km} = 1000\,\mathrm{m}$.« -/
theorem kviz_kilo : 1 * km = 1000 * m ∧ 1 * kJ = 1000 * J ∧ 1 * kJ ≠ 100 * J := by norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

/-- Kviz 1, izid.
trditev: FIZ-OS-9/delo#kviz-joule
besedilo: »$A = F \cdot s$, zato $1\,\mathrm{J} = 1\,\mathrm{N} \cdot 1\,\mathrm{m}$: sila $1\,\mathrm{N}$ na poti $1\,\mathrm{m}$ v smeri sile.« -/
theorem kviz_joule (u : Ravnina) (hu : ‖u‖ = 1) : 1 * J = 1 * N * (1 * m) ∧ delo ((1 * N) • u) ((1 * m) • u) = 1 * J := by
  rw [v_smeri _ _ u hu]; norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

example := kviz_joule (EuclideanSpace.single 0 1) (by simp)

/-- Kviz 2: 30 : 4 = 7,5 ni delo.
trditev: FIZ-OS-9/delo#veja-1
besedilo: »Silo si delil s potjo. Delo je zmnožek: $A = F \cdot s$.« -/
theorem veja_1 : (30 : ℝ) / 4 = 7.5 ∧ delo !₂[30 * N, 0] !₂[4 * m, 0] = 30 * N * (4 * m) ∧
    delo !₂[30 * N, 0] !₂[4 * m, 0] ≠ 7.5 * J := by
  rw [vodoravno]; norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

/-- Kviz 2: 30 + 4 = 34 ni delo.
trditev: FIZ-OS-9/delo#veja-2
besedilo: »Silo in pot si seštel. Delo raste s silo in s potjo hkrati, zato ju pomnožimo.« -/
theorem veja_2 : (30 : ℝ) + 4 = 34 ∧ delo !₂[30 * N, 0] !₂[4 * m, 0] ≠ 34 * J := by
  rw [vodoravno]; norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

/-- Kviz 2, izid.
trditev: FIZ-OS-9/delo#veja-3
besedilo: »$A = F \cdot s = 30\,\mathrm{N} \cdot 4\,\mathrm{m} = 120\,\mathrm{J}$.« -/
theorem veja_3 : delo !₂[30 * N, 0] !₂[4 * m, 0] = 30 * N * (4 * m) ∧ 30 * N * (4 * m) = 120 * J := by
  rw [vodoravno]; norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

/-- Kviz 3: z maso namesto teže dobiš 2 · 3 = 6, delo pa je teža ribe krat višina.
trditev: FIZ-OS-9/delo#orel-0
besedilo: »Kilogrami niso newtoni. V $A = F \cdot s$ mora biti sila, pri dviganju teža ribe.« -/
theorem orel_0 : (2 : ℝ) * 3 = 6 ∧ delo !₂[0, 2 * kg * g₀] !₂[0, 3 * m] = 2 * kg * g₀ * (3 * m) ∧
    delo !₂[0, 2 * kg * g₀] !₂[0, 3 * m] ≠ 6 * J := by
  rw [komponente]; norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

/-- Kviz 3: 2 : 3 ni delo; delo je zmnožek.
trditev: FIZ-OS-9/delo#orel-1
besedilo: »Delo je zmnožek sile in poti, ne količnik.« -/
theorem orel_1 : delo !₂[0, 2 * kg * g₀] !₂[0, 3 * m] = 2 * kg * g₀ * (3 * m) ∧
    delo !₂[0, 2 * kg * g₀] !₂[0, 3 * m] ≠ 2 / 3 * J := by
  rw [komponente]; norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

/-- Kviz 3, izid: enakomerni dvig ribe.
trditev: FIZ-OS-9/delo#orel-2
besedilo: »Najprej teža: $F_g = 2 \cdot 10 = 20\,\mathrm{N}$. Nato $A = 20\,\mathrm{N} \cdot 3\,\mathrm{m} = 60\,\mathrm{J}$.« -/
theorem orel_2 (P : ℝ) (enakomerno : P + (-(2 * kg * g₀)) = 0) : P = 2 * 10 ∧ (2 : ℝ) * 10 = 20 * N ∧
    delo !₂[0, P] !₂[0, 3 * m] = 20 * N * (3 * m) ∧ 20 * N * (3 * m) = 60 * J := by
  have e : P = 20 := by
    norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀] at *
    linarith
  rw [e, komponente]; norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

example := orel_2 20 (by norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀])

/-- Kviz 4: trikratna sila na tretjini poti.
trditev: FIZ-OS-9/delo#colna-1
besedilo: »Gledaš le silo. Trikrat večja sila na trikrat krajši poti da enako delo.« -/
theorem colna_1 (F s : ℝ) : delo !₂[3 * F, 0] !₂[s / 3, 0] = delo !₂[F, 0] !₂[s, 0] ∧ (300 : ℝ) = 3 * 100 ∧
    (10 : ℝ) = 30 / 3 := by
  simp only [vodoravno]
  exact ⟨by ring, by norm_num, by norm_num⟩

/-- Kviz 4: večja pot sama ne pomeni več dela, saj 30 m > 10 m, deli pa sta enaki.
trditev: FIZ-OS-9/delo#colna-2
besedilo: »$A_A = 100 \cdot 30 = 3000\,\mathrm{J}$ in $A_B = 300 \cdot 10 = 3000\,\mathrm{J}$. Šteje zmnožek $F \cdot s$.« -/
theorem colna_2 : delo !₂[100 * N, 0] !₂[30 * m, 0] = 100 * 30 ∧ (100 : ℝ) * 30 = 3000 * J ∧
    delo !₂[300 * N, 0] !₂[10 * m, 0] = 300 * 10 ∧ (300 : ℝ) * 10 = 3000 * J := by
  simp only [vodoravno]; norm_num [m, cm, km, s₁, N, kg, gram, J, kJ, g₀]

/-- Kviz 5: sila P navzgor, premik 2 km vodoraven.
trditev: FIZ-OS-9/delo#nahrbtnik
besedilo: »Sila na nahrbtnik je navpična, premik vodoraven, zato je to delo $0\,\mathrm{J}$.« -/
theorem nahrbtnik (P : ℝ) : delo !₂[0, P] !₂[2 * km, 0] = 0 * J := by rw [komponente]; ring

end Evklid.Lekcije.FIZ_OS_9.Delo
