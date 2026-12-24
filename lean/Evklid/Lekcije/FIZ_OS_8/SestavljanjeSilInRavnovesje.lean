/-
vir: content/lessons/FIZ-OS-8/sestavljanje-sil-in-ravnovesje.md
sha256: 52e97eb2e1ce962ec403fca2153a8a9c4f548f502ec28003d8ca34dad1f75d3c
Model: količine so realna števila v osnovnih enotah SI, enota je faktor (N = kg = 1, gram = kg/1000), g₀ = 9,81 N/kg.
Sili na isti premici sta realni števili s predznakom (izbrana smer je +), rezultanta je njuna vsota;
pri silah, zapisanih kot števila s predznakom, je skupna premica predpostavka. Sili v ravnini sta
vektorja v ℝ² (`Sila`), velikost je evklidska norma, rezultanta je vsota vektorjev (zakon o paralelogramu sil, privzet);
`sila F θ` ima velikost |F| in smer θ. Risba v merilu: puščica je sila, pomnožena z merilom. Telo miruje ali se giblje
enakomerno, kadar je rezultanta 0 (1. Newtonov zakon); pri togem telesu mora biti 0 tudi vsota navorov (`navor`, prijemališče
r, sila F). »≈« in »približno« so meje napake polovice zadnjega mesta ali zapisane v izreku.
Ni v Leanu: poskusi s silomeri (tabela je preverjena kot račun), risanje in merjenje na papirju, simulacija, uporaba pri
kaplji dežja, zlom peclja, premikanje jadrnice in splava kot dogodek, zgodbe in navodila.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.FIZ_OS_8.SestavljanjeSilInRavnovesje

/-- newton -/
noncomputable def N : ℝ := 1
/-- kilogram -/
noncomputable def kg : ℝ := 1
/-- gram -/
noncomputable def gram : ℝ := kg / 1000
/-- težni pospešek 9,81 N/kg -/
noncomputable def g₀ : ℝ := 9.81 * (N / kg)

/-- Sila v ravnini. -/
abbrev Sila : Type := EuclideanSpace ℝ (Fin 2)

/-- Sila velikosti F v smeri θ (od prve osi). -/
noncomputable def sila (F θ : ℝ) : Sila := !₂[F * Real.cos θ, F * Real.sin θ]

/-- Navor sile F s prijemališčem r okoli izhodišča. -/
noncomputable def navor (r F : Sila) : ℝ := r 0 * F 1 - r 1 * F 0

/-- Velikost vektorja s komponentama x, y.
pomozno -/
theorem velikost (x y : ℝ) : ‖(!₂[x, y] : Sila)‖ = √(x ^ 2 + y ^ 2) := by
  simp [EuclideanSpace.norm_eq, Fin.sum_univ_two]

/-- Vsota po komponentah.
pomozno -/
theorem vsota (x y z w : ℝ) : (!₂[x, y] : Sila) + !₂[z, w] = !₂[x + z, y + w] := by
  ext i; fin_cases i <;> simp

/-- Velikost rezultante pravokotnih sil, kadar je vsota kvadratov kvadrat števila c ≥ 0.
pomozno -/
theorem pravokotni (x y c : ℝ) (hc : 0 ≤ c) (h : x ^ 2 + y ^ 2 = c ^ 2) :
    ‖(!₂[x, 0] : Sila) + !₂[0, y]‖ = c := by
  rw [vsota, velikost]
  simp only [add_zero, zero_add]
  rw [h, Real.sqrt_sq hc]

/-- Velikost rezultante sil F₁ v smeri 0 in F₂ v smeri θ.
pomozno -/
theorem kosinusni (F₁ F₂ θ : ℝ) : ‖sila F₁ 0 + sila F₂ θ‖ = √(F₁ ^ 2 + F₂ ^ 2 + 2 * F₁ * F₂ * Real.cos θ) := by
  unfold sila
  rw [vsota, velikost]
  congr 1
  have := Real.sin_sq_add_cos_sq θ
  simp only [Real.cos_zero, Real.sin_zero]
  linear_combination F₂ ^ 2 * this

/-- Pri pozitivnih silah se rezultanta z večanjem kota od 0 do π strogo manjša.
pomozno -/
theorem pada (F₁ F₂ : ℝ) (h₁ : 0 < F₁) (h₂ : 0 < F₂) :
    StrictAntiOn (fun θ => ‖sila F₁ 0 + sila F₂ θ‖) (Set.Icc 0 Real.pi) := by
  intro a ha b hb hab
  simp only [kosinusni]
  have hc := Real.strictAntiOn_cos ha hb hab
  have h0 := Real.neg_one_le_cos b
  have hp : 0 < F₁ * F₂ := by positivity
  apply Real.sqrt_lt_sqrt
  · nlinarith [sq_nonneg (F₁ - F₂)]
  · nlinarith

/-! ## Razlaga -/

/-- Tabela poskusov: vse štiri vrstice kot vsota sil (desno +; »naprej« je druga os).
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#poskusi
besedilo: »| $30\,\mathrm{N}$ in $20\,\mathrm{N}$ | obe v desno | $50\,\mathrm{N}$ v desno | | $30\,\mathrm{N}$ in $20\,\mathrm{N}$ | desno in levo | $10\,\mathrm{N}$ v desno | | $25\,\mathrm{N}$ in $25\,\mathrm{N}$ | desno in levo | $0\,\mathrm{N}$, voziček miruje | | $3\,\mathrm{N}$ in $4\,\mathrm{N}$ | desno in naprej, pod pravim kotom | $5\,\mathrm{N}$, poševno vmes |« -/
theorem poskusi : 30 * N + 20 * N = 50 * N ∧ 30 * N + (-(20 * N)) = 10 * N ∧ 25 * N + (-(25 * N)) = 0 * N ∧
    ‖(!₂[3 * N, 0] : Sila) + !₂[0, 4 * N]‖ = 5 * N ∧ 0 < ((!₂[3 * N, 0] : Sila) + !₂[0, 4 * N]) 0 ∧
    0 < ((!₂[3 * N, 0] : Sila) + !₂[0, 4 * N]) 1 := by
  refine ⟨by norm_num [N, kg, gram, g₀], by norm_num [N, kg, gram, g₀], by norm_num [N, kg, gram, g₀], ?_, by norm_num [N, kg, gram, g₀], by norm_num [N, kg, gram, g₀]⟩
  exact pravokotni _ _ _ (by norm_num [N, kg, gram, g₀]) (by norm_num [N, kg, gram, g₀])

/-- Razlaga 2: isti smeri, izbrani za +; velikosti F₁, F₂ > 0. Enako velja za vektorja v isti smeri u (|u| = 1).
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#ista-smer
besedilo: »kažeta v **isto smer**: velikosti seštejemo, $R = F_1 + F_2$; rezultanta kaže v isto smer;« -/
theorem ista_smer (F₁ F₂ : ℝ) (h₁ : 0 < F₁) (h₂ : 0 < F₂) (u : Sila) (hu : ‖u‖ = 1) :
    F₁ • u + F₂ • u = (F₁ + F₂) • u ∧ ‖F₁ • u + F₂ • u‖ = F₁ + F₂ ∧ 0 < F₁ + F₂ := by
  have h : 0 < F₁ + F₂ := by linarith
  refine ⟨(add_smul _ _ _).symm, ?_, h⟩
  rw [← add_smul, norm_smul, hu, mul_one, Real.norm_of_nonneg h.le]

example := ista_smer 30 20 (by norm_num) (by norm_num) (!₂[1, 0]) (by simp [velikost])

/-- Razlaga 2: F₁ > F₂ v nasprotnih smereh u in −u; rezultanta je velika F₁ − F₂ in kaže v smer u večje sile.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#nasprotni-smeri
besedilo: »kažeta v **nasprotni smeri**: od večje odštejemo manjšo, $R = F_1 - F_2$ (za $F_1 > F_2$); rezultanta kaže v smer večje sile.« -/
theorem nasprotni_smeri (F₁ F₂ : ℝ) (h : F₂ < F₁) (u : Sila) (hu : ‖u‖ = 1) :
    F₁ • u + F₂ • (-u) = (F₁ - F₂) • u ∧ ‖F₁ • u + F₂ • (-u)‖ = F₁ - F₂ ∧ 0 < F₁ - F₂ := by
  have h' : 0 < F₁ - F₂ := by linarith
  have e : F₁ • u + F₂ • (-u) = (F₁ - F₂) • u := by rw [smul_neg, sub_smul, sub_eq_add_neg]
  refine ⟨e, ?_, h'⟩
  rw [e, norm_smul, hu, mul_one, Real.norm_of_nonneg h'.le]

example := nasprotni_smeri 30 20 (by norm_num) (!₂[1, 0]) (by simp [velikost])

/-- Razlaga 3: vsota velikosti 7 N in razlika 1 N nista rezultanta pravokotnih sil 3 N in 4 N.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#cetrta-vrstica
besedilo: »Četrta vrstica ne ustreza ne seštevanju ($7\,\mathrm{N}$) ne odštevanju ($1\,\mathrm{N}$)« -/
theorem cetrta_vrstica : 3 * N + 4 * N = 7 * N ∧ 4 * N - 3 * N = 1 * N ∧
    ‖(!₂[3 * N, 0] : Sila) + !₂[0, 4 * N]‖ ≠ 7 * N ∧ ‖(!₂[3 * N, 0] : Sila) + !₂[0, 4 * N]‖ ≠ 1 * N := by
  rw [poskusi.2.2.2.1]; norm_num [N, kg, gram, g₀]

/-- Razlaga 3: vzporednici skozi konca nevzporednih sil a, b se sekata natanko v koncu vektorja a + b; pri pravem kotu
(a·b = 0) je lik pravokotnik (sosednji stranici sta pravokotni).
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#paralelogram
besedilo: »Skozi konec vsake puščice narišemo črto, vzporedno z drugo puščico. Dobimo **paralelogram sil** (pri pravem kotu je to pravokotnik).« -/
theorem paralelogram (a b : Sila) (h : LinearIndependent ℝ ![a, b]) :
    (∀ s t : ℝ, a + s • b = b + t • a ↔ s = 1 ∧ t = 1) ∧ a + (1 : ℝ) • b = a + b ∧
    (inner ℝ a b = 0 → inner ℝ a ((a + b) - a) = 0) := by
  refine ⟨fun s t => ⟨fun e => ?_, ?_⟩, by rw [one_smul], fun e => by rwa [add_sub_cancel_left]⟩
  · have h' := LinearIndependent.pair_iff.mp h (1 - t) (s - 1) (by
      have : a + s • b - (b + t • a) = 0 := sub_eq_zero.mpr e
      rw [← this]; module)
    constructor <;> linarith [h'.1, h'.2]
  · rintro ⟨rfl, rfl⟩
    rw [one_smul, one_smul, add_comm]

/-- Vektorja (1,0) in (0,1) sta linearno neodvisna.
pomozno -/
theorem neodvisna : LinearIndependent ℝ ![(!₂[1, 0] : Sila), !₂[0, 1]] := by
  rw [LinearIndependent.pair_iff]
  intro s t h
  have h0 := congrArg (fun v : Sila => v 0) h
  have h1 := congrArg (fun v : Sila => v 1) h
  simp at h0 h1
  exact ⟨h0, h1⟩

example := paralelogram (!₂[1, 0]) (!₂[0, 1]) neodvisna
example := (paralelogram (!₂[1, 0]) (!₂[0, 1]) neodvisna).2.2 (by simp [Fin.sum_univ_two, PiLp.inner_apply])

/-- Razlaga 3: puščici 3 (cm) in 4 (cm) pod pravim kotom, merilo 1 N na 1 cm.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#diagonala
besedilo: »Diagonala iz začetne točke je rezultanta. Izmerimo jo: $5\,\mathrm{cm}$, torej $R = 5\,\mathrm{N}$.« -/
theorem diagonala : ‖(!₂[3, 0] : Sila) + !₂[0, 4]‖ = 5 ∧ ‖(!₂[3, 0] : Sila) + !₂[0, 4]‖ * (1 * N) = 5 * N := by
  rw [pravokotni 3 4 5 (by norm_num) (by norm_num)]; norm_num

/-- Premisli: kot θ med silama 3 N in 4 N od 0 do π.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#kot
besedilo: »Ves čas se manjša: od $7\,\mathrm{N}$ pri isti smeri, prek $5\,\mathrm{N}$ pri pravem kotu, do $1\,\mathrm{N}$ pri nasprotnih smereh« -/
theorem kot : StrictAntiOn (fun θ => ‖sila 3 0 + sila 4 θ‖) (Set.Icc 0 Real.pi) ∧ ‖sila 3 0 + sila 4 0‖ = 7 * N ∧
    ‖sila 3 0 + sila 4 (Real.pi / 2)‖ = 5 * N ∧ ‖sila 3 0 + sila 4 Real.pi‖ = 1 * N := by
  refine ⟨pada 3 4 (by norm_num) (by norm_num), ?_, ?_, ?_⟩ <;> rw [kosinusni]
  · rw [Real.cos_zero, show (3 : ℝ) ^ 2 + 4 ^ 2 + 2 * 3 * 4 * 1 = 7 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
    norm_num [N, kg, gram, g₀]
  · rw [Real.cos_pi_div_two, show (3 : ℝ) ^ 2 + 4 ^ 2 + 2 * 3 * 4 * 0 = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
    norm_num [N, kg, gram, g₀]
  · rw [Real.cos_pi, show (3 : ℝ) ^ 2 + 4 ^ 2 + 2 * 3 * 4 * (-1) = 1 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
    norm_num [N, kg, gram, g₀]

/-- Razlaga 3: za poljubni sili v ravnini; pri velikostih 3 N in 4 N med 1 N in 7 N.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#med-razliko-in-vsoto
besedilo: »Rezultanta dveh sil je zato vedno nekje med razliko in vsoto njunih velikosti. Pri silah $3\,\mathrm{N}$ in $4\,\mathrm{N}$ je to med $1\,\mathrm{N}$ in $7\,\mathrm{N}$.« -/
theorem med_razliko_in_vsoto (a b : Sila) : |‖a‖ - ‖b‖| ≤ ‖a + b‖ ∧ ‖a + b‖ ≤ ‖a‖ + ‖b‖ ∧
    (‖a‖ = 3 * N → ‖b‖ = 4 * N → 1 * N ≤ ‖a + b‖ ∧ ‖a + b‖ ≤ 7 * N) := by
  have h₁ : |‖a‖ - ‖b‖| ≤ ‖a + b‖ := by simpa using abs_norm_sub_norm_le a (-b)
  have h₂ := norm_add_le a b
  refine ⟨h₁, h₂, fun ha hb => ?_⟩
  rw [ha, hb] at h₁ h₂
  norm_num [N, kg, gram, g₀] at h₁ h₂ ⊢
  exact ⟨h₁, h₂⟩

example := (med_razliko_in_vsoto (!₂[3, 0]) (!₂[0, 4])).2.2
  (by rw [velikost, show (3 : ℝ) ^ 2 + 0 ^ 2 = 3 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; norm_num [N, kg, gram, g₀])
  (by rw [velikost, show (0 : ℝ) ^ 2 + 4 ^ 2 = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; norm_num [N, kg, gram, g₀])

/-- Premisli o ravnilu: sili F ≠ 0 naprej na levem koncu (−d, 0) in nazaj na desnem (d, 0), d ≠ 0: rezultanta je 0,
skupni navor pa ni, zato ravnilo ne ostane v ravnovesju.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#ravnilo
besedilo: »Ne, zavrtelo se bo. Sili sta enako veliki in nasprotni, a ne ležita na isti premici, zato se njuna učinka ne izničita v celoti: skupaj ravnilo zasukata.« -/
theorem ravnilo (F d : ℝ) (hF : F ≠ 0) (hd : d ≠ 0) : (!₂[0, F] : Sila) + !₂[0, -F] = 0 ∧
    ‖(!₂[0, F] : Sila)‖ = ‖(!₂[0, -F] : Sila)‖ ∧ navor !₂[-d, 0] !₂[0, F] + navor !₂[d, 0] !₂[0, -F] ≠ 0 := by
  refine ⟨?_, by simp [velikost], ?_⟩
  · ext i; fin_cases i <;> simp
  · have : navor !₂[-d, 0] !₂[0, F] + navor !₂[d, 0] !₂[0, -F] = -2 * (d * F) := by simp [navor]; ring
    rw [this]
    exact mul_ne_zero (by norm_num) (mul_ne_zero hd hF)

example := ravnilo 2 0.15 (by norm_num) (by norm_num)

/-- Razlaga 4: sili F₁ ≠ 0 v r₁ in F₂ v r₂ sta v ravnovesju (vsota sil in navorov 0) natanko tedaj, ko sta enako veliki in
nasprotni (F₂ = −F₁) in prijemališči ležita na isti premici s smerjo F₁.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#ravnovesje-dveh
besedilo: »Pravilo za **ravnovesje dveh sil**: sili sta  - enako veliki, - nasprotno usmerjeni, - na isti premici.« -/
theorem ravnovesje_dveh (r₁ r₂ F₁ F₂ : Sila) (hF : F₁ ≠ 0) :
    (F₁ + F₂ = 0 ∧ navor r₁ F₁ + navor r₂ F₂ = 0) ↔ (F₂ = -F₁ ∧ ∃ t : ℝ, r₂ = r₁ + t • F₁) := by
  constructor
  · rintro ⟨h, hn⟩
    have e : F₂ = -F₁ := (neg_eq_of_add_eq_zero_right h).symm
    refine ⟨e, ?_⟩
    subst e
    simp only [navor, PiLp.neg_apply] at hn
    have hn' : (r₂ 0 - r₁ 0) * F₁ 1 = (r₂ 1 - r₁ 1) * F₁ 0 := by linarith
    by_cases h0 : F₁ 0 = 0
    · have h1 : F₁ 1 ≠ 0 := by
        intro h1; apply hF; ext i; fin_cases i <;> simp [h0, h1]
      refine ⟨(r₂ 1 - r₁ 1) / F₁ 1, ?_⟩
      have hx : r₂ 0 - r₁ 0 = 0 := by
        rw [h0, mul_zero] at hn'
        exact (mul_eq_zero.mp hn').resolve_right h1
      ext i; fin_cases i
      · simp [h0]; linarith
      · simp; field_simp; ring
    · refine ⟨(r₂ 0 - r₁ 0) / F₁ 0, ?_⟩
      ext i; fin_cases i
      · simp; field_simp; ring
      · simp; field_simp; linarith
  · rintro ⟨rfl, t, rfl⟩
    refine ⟨add_neg_cancel _, ?_⟩
    simp [navor]; ring

example := ravnovesje_dveh (!₂[0, 0]) (!₂[1, 0]) (!₂[2, 0]) (!₂[-2, 0]) (by
  intro h; have := congrArg (fun v : Sila => v 0) h; simp at this)

/-- Razlaga 4: jabolko miruje, sila peclja F_p navzgor je velika kot teža.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#jabolko-miruje
besedilo: »Jabolko na veji miruje, ker ga pecelj vleče navzgor z enako veliko silo, kot ga teža vleče navzdol« -/
theorem jabolko_miruje (Fp Fg : ℝ) (mir : Fp + (-Fg) = 0) : Fp = Fg := by linarith

example := jabolko_miruje 1 1 (by norm_num)

/-- Nazaj h kolesu: veter v obraz in v hrbet; 110 N je več kot dvakrat 50 N.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#kolo
besedilo: »**Nazaj h kolesu.** Veter v obraz kaže nasprotno kot sila pedal, zato $R = 80\,\mathrm{N} - 30\,\mathrm{N} = 50\,\mathrm{N}$ naprej. Veter v hrbet kaže v isto smer, zato $R = 80\,\mathrm{N} + 30\,\mathrm{N} = 110\,\mathrm{N}$ naprej, več kot dvakrat toliko.« -/
theorem kolo : 80 * N + (-(30 * N)) = 80 * N - 30 * N ∧ 80 * N - 30 * N = 50 * N ∧ 80 * N + 30 * N = 110 * N ∧
    2 * (50 * N) < 110 * N ∧ 0 < 50 * N := by norm_num [N, kg, gram, g₀]

/-! ## Primer 1: jadrnica -/

/-- Primer 1, obrazec.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#jadrnica-obrazec
besedilo: »Sili v nasprotnih smereh: $R = F_1 - F_2$ (za $F_1 > F_2$)« -/
theorem jadrnica_obrazec (F₁ F₂ R : ℝ) (h : F₂ < F₁) (hR : R = F₁ + (-F₂)) : R = F₁ - F₂ ∧ 0 < R := by
  constructor <;> linarith

example := jadrnica_obrazec 600 450 150 (by norm_num) (by norm_num)

/-- Primer 1, 1. korak: velikost vsote nasprotnih sil je večja minus manjša.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#jadrnica-1
besedilo: »Sili kažeta v nasprotni smeri, zato od večje odštejemo manjšo.« -/
theorem jadrnica_1 (F₁ F₂ : ℝ) : |F₁ + (-F₂)| = max F₁ F₂ - min F₁ F₂ := by
  rw [max_sub_min_eq_abs, ← sub_eq_add_neg, abs_sub_comm]

/-- Primer 1, 2. korak.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#jadrnica-2
besedilo: »$R = 600\,\mathrm{N} - 450\,\mathrm{N} = 150\,\mathrm{N}$.« -/
theorem jadrnica_2 (R : ℝ) (h : R = 600 * N + (-(450 * N))) : R = 600 * N - 450 * N ∧ 600 * N - 450 * N = 150 * N := by
  exact ⟨by rw [h]; ring, by norm_num [N, kg, gram, g₀]⟩

example := jadrnica_2 150 (by norm_num [N, kg, gram, g₀])

/-- Primer 1, 3. korak: predznak rezultante je predznak večje sile (naprej je +).
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#jadrnica-3
besedilo: »Rezultanta kaže v smer večje sile, torej naprej.« -/
theorem jadrnica_3 : 450 * N < 600 * N ∧ 0 < 600 * N + (-(450 * N)) := by norm_num [N, kg, gram, g₀]

/-- Primer 1, odgovor: pospešek a jadrnice z maso M > 0 (2. Newtonov zakon) kaže naprej.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#jadrnica-4
besedilo: »Odgovor: rezultanta je $150\,\mathrm{N}$ in kaže naprej, zato jadrnici hitrost narašča.« -/
theorem jadrnica_4 (M a : ℝ) (hM : 0 < M) (newton : 600 * N + (-(450 * N)) = M * a) :
    600 * N + (-(450 * N)) = 150 * N ∧ 0 < a := by
  have e : 600 * N + (-(450 * N)) = 150 * N := by norm_num [N, kg, gram, g₀]
  refine ⟨e, ?_⟩
  rw [e, show 150 * N = 150 by norm_num [N, kg, gram, g₀]] at newton
  by_contra h
  nlinarith

example := jadrnica_4 300 0.5 (by norm_num) (by norm_num [N, kg, gram, g₀])

/-! ## Primer 2: jabolko -/

/-- Primer 2, obrazec: ravnovesje sile peclja (+ navzgor) in teže M·g.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#pecelj-obrazec
besedilo: »Pogoj ravnovesja: $F_\mathrm{p}$ je enako velika kot teža, $F_g = m \cdot g$, in kaže nasprotno.« -/
theorem pecelj_obrazec (Fp M g : ℝ) : Fp + (-(M * g)) = 0 ↔ Fp = M * g := by
  constructor <;> intro h <;> linarith

/-- Primer 2, 2. korak.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#pecelj-2
besedilo: »Teža: $F_g = 0{,}2\,\mathrm{kg} \cdot 9{,}81\,\dfrac{\mathrm{N}}{\mathrm{kg}} = 1{,}962\,\mathrm{N}$.« -/
theorem pecelj_2 : 0.2 * kg * g₀ = 0.2 * kg * (9.81 * (N / kg)) ∧ 0.2 * kg * (9.81 * (N / kg)) = 1.962 * N := by
  norm_num [N, kg, gram, g₀]

/-- Primer 2, 3. korak: pri ravnovesju ima sila peclja nasproten predznak od teže (navzgor je +).
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#pecelj-3
besedilo: »Teža kaže navpično navzdol, zato sila peclja kaže navpično navzgor.« -/
theorem pecelj_3 (Fp G : ℝ) (hG : G < 0) (mir : Fp + G = 0) : 0 < Fp := by linarith

example := pecelj_3 2 (-2) (by norm_num) (by norm_num)

/-- Primer 2, odgovor.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#pecelj-4
besedilo: »Odgovor: pecelj drži jabolko s silo približno $2{,}0\,\mathrm{N}$, navpično navzgor« -/
theorem pecelj_4 (Fp : ℝ) (mir : Fp + (-(0.2 * kg * g₀)) = 0) : 0 < Fp ∧ |Fp - 2.0 * N| < 0.05 * N := by
  have e : Fp = 1.962 := by
    norm_num [N, kg, gram, g₀] at *
    linarith
  rw [e]; norm_num [N, kg, gram, g₀, abs_lt]

example := pecelj_4 1.962 (by norm_num [N, kg, gram, g₀])

/-! ## Primer 3: čoln -/

/-- Primer 3, obrazec: v merilu k ≠ 0 je diagonala narisanih puščic narisana rezultanta; sila v ravnovesju z R je −R.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#coln-obrazec
besedilo: »rezultanta je diagonala. Sila v ravnovesju z $R$ je enako velika in nasprotna.« -/
theorem coln_obrazec (F₁ F₂ V : Sila) (k : ℝ) : k • F₁ + k • F₂ = k • (F₁ + F₂) ∧
    ((F₁ + F₂) + V = 0 ↔ V = -(F₁ + F₂)) ∧ ‖-(F₁ + F₂)‖ = ‖F₁ + F₂‖ := by
  refine ⟨(smul_add _ _ _).symm, ⟨fun h => (neg_eq_of_add_eq_zero_right h).symm, fun h => by rw [h, add_neg_cancel]⟩,
    norm_neg _⟩

/-- Primer 3, 1. korak: merilo 1 (cm) na 10 N.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#coln-1
besedilo: »Merilo $1\,\mathrm{cm}$ za $10\,\mathrm{N}$: $F_1$ nariši kot $4\,\mathrm{cm}$ dolgo puščico, $F_2$ kot $3\,\mathrm{cm}$ dolgo, pravokotno nanjo.« -/
theorem coln_1 : 40 * N / (10 * N) = 4 ∧ 30 * N / (10 * N) = 3 := by norm_num [N, kg, gram, g₀]

/-- Primer 3, 2. korak: diagonala pravokotnika 4 × 3.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#coln-2
besedilo: »Dopolni do pravokotnika in nariši diagonalo iz začetne točke. Izmeriš $5\,\mathrm{cm}$.« -/
theorem coln_2 : ‖(!₂[4, 0] : Sila) + !₂[0, 3]‖ = 5 := pravokotni 4 3 5 (by norm_num) (by norm_num)

/-- Primer 3, 3. korak: prva os čez reko, druga dolvodno; obe komponenti rezultante sta pozitivni.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#coln-3
besedilo: »Z merilom: $R = 5 \cdot 10\,\mathrm{N} = 50\,\mathrm{N}$. Kaže poševno čez reko in hkrati dolvodno. (Kdor pozna Pitagorov izrek, lahko preveri: $\sqrt{40^2 + 30^2} = 50$.)« -/
theorem coln_3 : ‖(!₂[40 * N, 0] : Sila) + !₂[0, 30 * N]‖ = 5 * (10 * N) ∧ 5 * (10 * N) = 50 * N ∧
    0 < ((!₂[40 * N, 0] : Sila) + !₂[0, 30 * N]) 0 ∧ 0 < ((!₂[40 * N, 0] : Sila) + !₂[0, 30 * N]) 1 ∧
    √((40 : ℝ) ^ 2 + 30 ^ 2) = 50 := by
  refine ⟨pravokotni _ _ _ (by norm_num [N, kg, gram, g₀]) (by norm_num [N, kg, gram, g₀]), by norm_num [N, kg, gram, g₀], by norm_num [N, kg, gram, g₀],
    by norm_num [N, kg, gram, g₀], ?_⟩
  rw [show (40 : ℝ) ^ 2 + 30 ^ 2 = 50 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Primer 3, 4. korak: rezultanta R ≠ 0 v r₁ in sila vrvi V v r₂ sta v ravnovesju (vsota sil in navorov 0) natanko, ko je V = −R in
prijemališči ležita na isti premici s smerjo R; sili sta tedaj enako veliki.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#coln-4
besedilo: »Da bi čoln miroval, mora vrv z rezultanto tvoriti ravnovesje dveh sil: enako velika, nasprotna, na isti premici.« -/
theorem coln_4 (R V r₁ r₂ : Sila) (hR : R ≠ 0) :
    ((R + V = 0 ∧ navor r₁ R + navor r₂ V = 0) ↔ (V = -R ∧ ∃ t : ℝ, r₂ = r₁ + t • R)) ∧
      (R + V = 0 ↔ V = -R) ∧ (R + V = 0 → ‖V‖ = ‖R‖) := by
  have e : R + V = 0 → V = -R := fun h => (neg_eq_of_add_eq_zero_right h).symm
  exact ⟨ravnovesje_dveh r₁ r₂ R V hR, ⟨e, fun h => by rw [h, add_neg_cancel]⟩, fun h => by rw [e h, norm_neg]⟩

example := (coln_4 (!₂[40, 30]) (-!₂[40, 30]) 0 (!₂[40, 30]) (fun h => by
  have := congrArg (fun v : Sila => v 0) h; norm_num at this)).1.mpr ⟨rfl, 1, by simp⟩

/-- Primer 3, odgovor: sila vrvi ima velikost 50 N in obe komponenti negativni (nazaj in gorvodno).
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#coln-5
besedilo: »Odgovor: rezultanta je $50\,\mathrm{N}$, poševno čez reko in dolvodno. Vrv bi morala vleči s silo $50\,\mathrm{N}$ ravno v nasprotno smer, poševno nazaj in gorvodno.« -/
theorem coln_5 (V : Sila) (mir : (!₂[40 * N, 0] : Sila) + !₂[0, 30 * N] + V = 0) :
    ‖(!₂[40 * N, 0] : Sila) + !₂[0, 30 * N]‖ = 50 * N ∧ ‖V‖ = 50 * N ∧
    V = -((!₂[40 * N, 0] : Sila) + !₂[0, 30 * N]) ∧ V 0 < 0 ∧ V 1 < 0 := by
  have h : V = -((!₂[40 * N, 0] : Sila) + !₂[0, 30 * N]) := (neg_eq_of_add_eq_zero_right mir).symm
  have e := coln_3.1.trans coln_3.2.1
  refine ⟨e, by rw [h, norm_neg, e], h, ?_, ?_⟩ <;> rw [h] <;> norm_num [N, kg, gram, g₀]

example := coln_5 _ (add_neg_cancel _)

/-! ## Primer 4: veja -/

/-- Primer 4, obrazec: na vejo delujeta teži M₁·g in M₂·g navzdol, veja drži s silo Fv navzgor.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#veja-obrazec
besedilo: »Pogoj ravnovesja: sila veje je enaka skupni teži, $F_\mathrm{v} = (m_1 + m_2) \cdot g$.« -/
theorem veja_obrazec (Fv M₁ M₂ g : ℝ) : Fv + (-(M₁ * g)) + (-(M₂ * g)) = 0 ↔ Fv = (M₁ + M₂) * g := by
  constructor <;> intro h <;> linarith

/-- Primer 4, 1. korak: teži v isto smer se seštejeta, kar je teža skupne mase.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#veja-1
besedilo: »Obe teži kažeta navzdol, v isto smer, zato se seštejeta. Seštejemo kar masi: $m_1 + m_2 = 0{,}8\,\mathrm{kg}$.« -/
theorem veja_1 (M₁ M₂ g : ℝ) : -(M₁ * g) + (-(M₂ * g)) = -((M₁ + M₂) * g) ∧ 0.3 * kg + 0.5 * kg = 0.8 * kg := by
  exact ⟨by ring, by norm_num [N, kg, gram, g₀]⟩

/-- Primer 4, izid (navzgor je +).
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#veja-2
besedilo: »$F_\mathrm{v} = 7{,}848\,\mathrm{N} \approx 7{,}8\,\mathrm{N}$, navpično navzgor.« -/
theorem veja_2 (Fv : ℝ) (mir : Fv + (-(0.3 * kg * g₀)) + (-(0.5 * kg * g₀)) = 0) :
    Fv = 7.848 * N ∧ |7.848 * N - 7.8 * N| < 0.05 * N ∧ 0 < Fv := by
  have e : Fv = 7.848 := by
    norm_num [N, kg, gram, g₀] at *
    linarith
  rw [e]; norm_num [N, kg, gram, g₀, abs_lt]

example := veja_2 7.848 (by norm_num [N, kg, gram, g₀])

/-! ## Pogoste napake -/

/-- Napaka 1: 80 + 30 = 110 ni rezultanta pri vetru v obraz (50 N).
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#napaka-sestevanje
besedilo: »**Sile vedno seštevaš.** Kdor pri vetru v obraz izračuna $80\,\mathrm{N} + 30\,\mathrm{N}$, pozabi, da ima sila smer. Najprej poglej smeri: isti smeri seštej, nasprotni odštej.« -/
theorem napaka_sestevanje (F₁ F₂ : ℝ) (h₂ : F₂ ≠ 0) : 80 * N + 30 * N ≠ 80 * N + (-(30 * N)) ∧
    F₁ + F₂ ≠ F₁ + (-F₂) := by
  refine ⟨by norm_num [N, kg, gram, g₀], fun h => h₂ (by linarith)⟩

example := napaka_sestevanje 80 30 (by norm_num)

/-- Napaka 2.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#napaka-kot
besedilo: »**Pri silah pod kotom sešteješ velikosti.** Sili $3\,\mathrm{N}$ in $4\,\mathrm{N}$ pod pravim kotom ne dasta $7\,\mathrm{N}$, ker delno vlečeta vsaka na svojo stran. Nariši paralelogram, rezultanta je $5\,\mathrm{N}$.« -/
theorem napaka_kot : ‖(!₂[3 * N, 0] : Sila) + !₂[0, 4 * N]‖ ≠ 7 * N ∧ ‖(!₂[3 * N, 0] : Sila) + !₂[0, 4 * N]‖ = 5 * N :=
  ⟨cetrta_vrstica.2.2.1, poskusi.2.2.2.1⟩

/-- Napaka 3: jabolko z maso M > 0 miruje: obe sili sta različni od 0, rezultanta je 0; brez peclja rezultanta ni 0.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#napaka-ni-sile
besedilo: »Na jabolko, ki miruje, delujeta dve sili: teža in sila peclja. Nič je le njuna rezultanta. Brez peclja bi jabolko padlo.« -/
theorem napaka_ni_sile (Fp M g : ℝ) (hM : 0 < M) (hg : 0 < g) (mir : Fp + (-(M * g)) = 0) :
    Fp ≠ 0 ∧ -(M * g) ≠ 0 ∧ Fp + (-(M * g)) = 0 ∧ 0 + (-(M * g)) < 0 := by
  have : 0 < M * g := by positivity
  refine ⟨?_, ?_, mir, by linarith⟩
  · intro h; linarith
  · intro h; linarith

example := napaka_ni_sile 1.962 0.2 9.81 (by norm_num) (by norm_num) (by norm_num)

/-- Napaka 4: enako veliki sili nista nujno nasprotni; nasprotni sili na dveh koncih ravnila (d ≠ 0) imata navor.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#napaka-velikost
besedilo: »**Enaka velikost je dovolj.** Za ravnovesje morata biti sili tudi nasprotni in na isti premici. Enako veliki sili na dveh koncih ravnila ga zavrtita.« -/
theorem napaka_velikost (F d : ℝ) (hF : F ≠ 0) (hd : d ≠ 0) :
    (‖(!₂[F, 0] : Sila)‖ = ‖(!₂[0, F] : Sila)‖ ∧ (!₂[F, 0] : Sila) + !₂[0, F] ≠ 0) ∧
    (!₂[0, F] : Sila) + !₂[0, -F] = 0 ∧ navor !₂[-d, 0] !₂[0, F] + navor !₂[d, 0] !₂[0, -F] ≠ 0 := by
  refine ⟨⟨by simp [velikost], fun h => hF ?_⟩, (ravnilo F d hF hd).1, (ravnilo F d hF hd).2.2⟩
  simpa using congrArg (fun v : Sila => v 0) h

example := napaka_velikost 2 0.15 (by norm_num) (by norm_num)

/-- Napaka 5: sili velikosti 150 N naprej in nazaj sta različni; smer rezultante je smer večje sile.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#napaka-smer
besedilo: »Rezultanta je sila, zato vedno povej tudi smer: pri nasprotnih silah je to smer večje.« -/
theorem napaka_smer (F₁ F₂ : ℝ) : |150 * N| = |(-(150 * N))| ∧ 150 * N ≠ -(150 * N) ∧
    (0 < F₁ + (-F₂) ↔ F₂ < F₁) ∧ (F₁ + (-F₂) < 0 ↔ F₁ < F₂) := by
  refine ⟨(abs_neg _).symm, by norm_num [N, kg, gram, g₀], ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-! ## Povzetek -/

/-- Povzetek: obe pravili za velikosti F₁ > F₂ > 0; + je smer večje sile.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#povzetek-pravili
besedilo: »Sili v isti smeri: $R = F_1 + F_2$. Sili v nasprotnih smereh: $R = F_1 - F_2$ (za $F_1 > F_2$), v smeri večje.« -/
theorem povzetek_pravili (F₁ F₂ : ℝ) (h₂ : 0 < F₂) (h : F₂ < F₁) : |F₁ + F₂| = F₁ + F₂ ∧ |F₁ + (-F₂)| = F₁ - F₂ ∧
    0 < F₁ + (-F₂) := by
  refine ⟨abs_of_pos (by linarith), ?_, by linarith⟩
  rw [← sub_eq_add_neg, abs_of_pos (by linarith)]

example := povzetek_pravili 80 30 (by norm_num) (by norm_num)

/-- Povzetek: v merilu k > 0 narisana diagonala ima velikost k·|R|; velikost R je med razliko in vsoto.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#povzetek-kot
besedilo: »Sili pod kotom sestavimo s paralelogramom v merilu: rezultanta je diagonala. Velikost je med razliko in vsoto obeh sil.« -/
theorem povzetek_kot (a b : Sila) (k : ℝ) (hk : 0 < k) : ‖k • a + k • b‖ = k * ‖a + b‖ ∧ |‖a‖ - ‖b‖| ≤ ‖a + b‖ ∧
    ‖a + b‖ ≤ ‖a‖ + ‖b‖ := by
  refine ⟨?_, (med_razliko_in_vsoto a b).1, norm_add_le a b⟩
  rw [← smul_add, norm_smul, Real.norm_of_nonneg hk.le]

example := povzetek_kot (!₂[40, 0]) (!₂[0, 30]) 0.1 (by norm_num)

/-- Povzetek: enako veliki in nasprotni sili F ≠ 0 s prijemališčema na premici s smerjo F imata rezultanto in navor 0.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#povzetek-ravnovesje
besedilo: »Ravnovesje dveh sil: enako veliki, nasprotni, na isti premici. Rezultanta je nič« -/
theorem povzetek_ravnovesje (r F : Sila) (t : ℝ) (hF : F ≠ 0) : ‖-F‖ = ‖F‖ ∧ F + (-F) = 0 ∧
    navor r F + navor (r + t • F) (-F) = 0 := by
  have h := (ravnovesje_dveh r (r + t • F) F (-F) hF).mpr ⟨rfl, t, rfl⟩
  exact ⟨norm_neg F, h.1, h.2⟩

example := povzetek_ravnovesje (!₂[0, 0]) (!₂[2, 0]) 1 (by
  intro h; have := congrArg (fun v : Sila => v 0) h; simp at this)

/-- Povzetek: sila peclja je enaka teži in ni 0 (M, g > 0).
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#povzetek-jabolko
besedilo: »Telo v ravnovesju ni brez sil: jabolko na veji drži pecelj s silo, enako njegovi teži.« -/
theorem povzetek_jabolko (Fp M g : ℝ) (hM : 0 < M) (hg : 0 < g) (mir : Fp + (-(M * g)) = 0) : Fp = M * g ∧ 0 < Fp := by
  have : 0 < M * g := by positivity
  constructor <;> linarith

example := povzetek_jabolko 1.962 0.2 9.81 (by norm_num) (by norm_num) (by norm_num)

/-! ## Drugače -/

/-- Predznak vsote pove smer, absolutna vrednost velikost: s > 0 natanko, ko je s = +|s|, s < 0 natanko, ko je s = −|s| ≠ 0.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#predznak
besedilo: »Predznak rezultata pove smer, številka velikost.« -/
theorem predznak (s : ℝ) : (0 < s ↔ s ≠ 0 ∧ s = |s|) ∧ (s < 0 ↔ s ≠ 0 ∧ s = -|s|) := by
  constructor <;> constructor
  · intro h; exact ⟨h.ne', (abs_of_pos h).symm⟩
  · rintro ⟨h, e⟩; rw [e]; exact abs_pos.mpr h
  · intro h; exact ⟨h.ne, by rw [abs_of_neg h, neg_neg]⟩
  · rintro ⟨h, e⟩; rw [e]; exact neg_neg_of_pos (abs_pos.mpr h)

/-- Kolesar, veter v obraz.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#kolesar-1
besedilo: »Kolesar, veter v obraz: $(+80\,\mathrm{N}) + (-30\,\mathrm{N}) = +50\,\mathrm{N}$, torej $50\,\mathrm{N}$ naprej.« -/
theorem kolesar_1 : 80 * N + -30 * N = 50 * N ∧ 0 < 80 * N + -30 * N := by norm_num [N, kg, gram, g₀]

/-- Kolesar v nevihti: negativna rezultanta velikosti 10 N.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#kolesar-2
besedilo: »Kolesar v nevihti, veter v obraz z $90\,\mathrm{N}$: $(+80\,\mathrm{N}) + (-90\,\mathrm{N}) = -10\,\mathrm{N}$. Minus pomeni: rezultanta $10\,\mathrm{N}$ kaže nazaj, veter kolesarja ustavlja.« -/
theorem kolesar_2 : 80 * N + -90 * N = -10 * N ∧ 80 * N + -90 * N < 0 ∧ |80 * N + -90 * N| = 10 * N := by
  norm_num [N, kg, gram, g₀]

/-- Pretvorba v merilu 1 (cm) na 10 N.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#merilo-1
besedilo: »Pretvori sili v dolžini: $40\,\mathrm{N}$ je $4\,\mathrm{cm}$, $30\,\mathrm{N}$ je $3\,\mathrm{cm}$.« -/
theorem merilo_1 : 40 * N = 4 * (10 * N) ∧ 30 * N = 3 * (10 * N) := by norm_num [N, kg, gram, g₀]

/-- Diagonala pravokotnika 4 × 3 v merilu 10 N na 1 (cm).
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#merilo-2
besedilo: »Izmeri diagonalo in jo z merilom pretvori nazaj v newtone: $5\,\mathrm{cm}$ je $50\,\mathrm{N}$.« -/
theorem merilo_2 : ‖(!₂[4, 0] : Sila) + !₂[0, 3]‖ * (10 * N) = 50 * N := by rw [coln_2]; norm_num [N, kg, gram, g₀]

/-- Preizkus: 50 N je med razliko in vsoto.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#merilo-3
besedilo: »Preveri: je rezultat med razliko ($10\,\mathrm{N}$) in vsoto ($70\,\mathrm{N}$)? Da.« -/
theorem merilo_3 : 40 * N - 30 * N = 10 * N ∧ 40 * N + 30 * N = 70 * N ∧ 10 * N < 50 * N ∧ 50 * N < 70 * N := by
  norm_num [N, kg, gram, g₀]

/-- Zgodba: Bor gorvodno 120 N, tok dolvodno 120 N.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#splav-1
besedilo: »sili sta enako veliki, nasprotni in na isti premici, v ravnovesju.« -/
theorem splav_1 : |120 * N| = |(-(120 * N))| ∧ 120 * N + (-(120 * N)) = 0 := ⟨(abs_neg _).symm, add_neg_cancel _⟩

/-- Zgodba: Bor in Ana gorvodno (+), tok dolvodno.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#splav-2
besedilo: »Skupaj zdaj potiskata gorvodno s $180\,\mathrm{N}$, tok pa dolvodno s $120\,\mathrm{N}$. Rezultanta je $60\,\mathrm{N}$ gorvodno,« -/
theorem splav_2 : 120 * N + 60 * N = 180 * N ∧ 180 * N + (-(120 * N)) = 60 * N ∧ 0 < 60 * N := by norm_num [N, kg, gram, g₀]

/-- Zgodba: Bor pravokotno na tok 40 N (prva os, k bregu), tok 120 N dolvodno (druga os): obe komponenti sta pozitivni.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#splav-3
besedilo: »Splav ne gre naravnost k bregu, ampak poševno, malo k bregu in malo dolvodno: tako, kot kaže diagonala paralelograma sil.« -/
theorem splav_3 : 0 < ((!₂[40 * N, 0] : Sila) + !₂[0, 120 * N]) 0 ∧ 0 < ((!₂[40 * N, 0] : Sila) + !₂[0, 120 * N]) 1 := by
  norm_num [N, kg, gram, g₀]

/-! ## Preveri se -/

/-- Kviz 1: obe sili 20 N v desno (+).
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#tocka-1
besedilo: »Sili kažeta v isto smer, zato se seštejeta: rezultanta je $40\,\mathrm{N}$ v desno.« -/
theorem tocka_1 : 20 * N + 20 * N = 40 * N ∧ 0 < 20 * N + 20 * N := by norm_num [N, kg, gram, g₀]

/-- Kviz 1: 10 N levo, 20 N desno.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#tocka-2
besedilo: »Sili sta nasprotni, a nista enako veliki: rezultanta je $10\,\mathrm{N}$ v desno.« -/
theorem tocka_2 : |(-(10 * N))| ≠ |20 * N| ∧ -(10 * N) + 20 * N = 10 * N ∧ 0 < -(10 * N) + 20 * N := by norm_num [N, kg, gram, g₀]

/-- Kviz 1: 20 N desno in 20 N navzgor; rezultanta ni 0, obe komponenti sta pozitivni.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#tocka-3
besedilo: »Sili pod pravim kotom se ne izničita, rezultanta kaže poševno navzgor desno.« -/
theorem tocka_3 : (!₂[20 * N, 0] : Sila) + !₂[0, 20 * N] ≠ 0 ∧ 0 < ((!₂[20 * N, 0] : Sila) + !₂[0, 20 * N]) 0 ∧
    0 < ((!₂[20 * N, 0] : Sila) + !₂[0, 20 * N]) 1 := by
  refine ⟨fun h => ?_, by norm_num [N, kg, gram, g₀], by norm_num [N, kg, gram, g₀]⟩
  have := congrArg (fun v : Sila => v 0) h
  norm_num [N, kg, gram, g₀] at this

/-- Kviz 1, izid: na točkasto telo delujeta sili v isti točki, zato zadošča vsota 0: ta je 0 natanko pri nasprotnih silah.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#tocka-4
besedilo: »Sili sta enako veliki, nasprotno usmerjeni in na isti premici, zato je rezultanta nič.« -/
theorem tocka_4 (F₁ F₂ : Sila) : F₁ + F₂ = 0 ↔ (‖F₁‖ = ‖F₂‖ ∧ F₁ = -F₂) := by
  rw [add_eq_zero_iff_eq_neg]
  exact ⟨fun h => ⟨by rw [h, norm_neg], h⟩, fun h => h.2⟩

/-- Kviz 2: 100 g = 0,1 kg; pri g = 10 N/kg teža ni 100 N.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#jabolko-g
besedilo: »Gram si zamenjal z newtonom. Najprej pretvori v kilograme: $100\,\mathrm{g} = 0{,}1\,\mathrm{kg}$.« -/
theorem jabolko_g : 100 * gram = 0.1 * kg ∧ 100 * gram * (10 * (N / kg)) ≠ 100 * N := by norm_num [N, kg, gram, g₀]

/-- Kviz 2: 10 N je teža 1 kg, jabolko ima desetino te mase.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#jabolko-10
besedilo: »To je teža telesa z maso $1\,\mathrm{kg}$. Jabolko ima desetkrat manjšo maso.« -/
theorem jabolko_10 : 1 * kg * (10 * (N / kg)) = 10 * N ∧ 100 * gram = 1 * kg / 10 := by norm_num [N, kg, gram, g₀]

/-- Kviz 2, izid.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#jabolko-1
besedilo: »Teža je $0{,}1\,\mathrm{kg} \cdot 10\,\frac{\mathrm{N}}{\mathrm{kg}} = 1\,\mathrm{N}$. Pecelj jo uravnovesi z enako veliko silo navzgor.« -/
theorem jabolko_1 (Fp : ℝ) (mir : Fp + (-(100 * gram * (10 * (N / kg)))) = 0) :
    0.1 * kg * (10 * (N / kg)) = 1 * N ∧ Fp = 0.1 * kg * (10 * (N / kg)) := by
  norm_num [N, kg, gram, g₀] at *
  linarith

example := jabolko_1 1 (by norm_num [N, kg, gram, g₀])

/-- Kviz 3: ptica z maso 50 g ima težo 0,4905 N ≈ 0,5 N; vsako telo z maso M > 0 ima težo.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#ptica-1
besedilo: »Vsako telo z maso ima težo. Ptica z maso $50\,\mathrm{g}$ ima težo približno $0{,}5\,\mathrm{N}$.« -/
theorem ptica_1 (M : ℝ) (hM : 0 < M) : 0 < M * g₀ ∧ |50 * gram * g₀ - 0.5 * N| < 0.05 * N := by
  refine ⟨?_, by norm_num [N, kg, gram, g₀, abs_lt]⟩
  have : 0 < g₀ := by norm_num [N, kg, gram, g₀]
  positivity

example := ptica_1 0.05 (by norm_num)

/-- Kviz 3: večja sila žice Fž > Fg da rezultanto navzgor (pospešek a > 0 po 2. Newtonovem zakonu, masa M > 0).
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#ptica-2
besedilo: »Če bi bila sila žice večja, rezultanta ne bi bila nič in ptica bi se začela dvigovati.« -/
theorem ptica_2 (Fz Fg M a : ℝ) (hM : 0 < M) (h : Fg < Fz) (newton : Fz + (-Fg) = M * a) : Fz + (-Fg) ≠ 0 ∧ 0 < a := by
  have h' : 0 < Fz + (-Fg) := by linarith
  refine ⟨h'.ne', ?_⟩
  rw [newton] at h'
  exact (pos_iff_pos_of_mul_pos h').mp hM

example := ptica_2 0.6 0.5 0.05 2 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 3: ptica miruje, zato je sila žice enaka teži.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#ptica-3
besedilo: »Teža in sila žice sta enako veliki, nasprotni in na isti premici, torej v ravnovesju.« -/
theorem ptica_3 (Fz Fg : ℝ) : Fz + (-Fg) = 0 ↔ Fz = Fg := by rw [← sub_eq_add_neg, sub_eq_zero]

/-- Kviz 4: 90 + 35 = 125 ni druga sila.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#splav-kviz-1
besedilo: »To je $90 + 35$. Rezultanta je že vsota obeh sil, zato drugo silo dobiš z odštevanjem.« -/
theorem splav_kviz_1 (F₂ : ℝ) (h : 90 * N = 35 * N + F₂) : (90 : ℝ) + 35 = 125 ∧ F₂ = 90 * N - 35 * N ∧ F₂ ≠ 125 * N := by
  have e : F₂ = 55 := by
    norm_num [N, kg, gram, g₀] at *
    linarith
  rw [e]; norm_num [N, kg, gram, g₀]

example := splav_kviz_1 55 (by norm_num [N, kg, gram, g₀])

/-- Kviz 4: polovica rezultante je 45 N; sili 35 N in 45 N ne dasta 90 N.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#splav-kviz-2
besedilo: »To je polovica rezultante, kot da bi bili sili enaki. Ena sila je že znana: $35\,\mathrm{N}$.« -/
theorem splav_kviz_2 : 90 * N / 2 = 45 * N ∧ 45 * N + 45 * N = 90 * N ∧ 35 * N + 45 * N ≠ 90 * N := by norm_num [N, kg, gram, g₀]

/-- Kviz 4, izid.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#splav-kviz-3
besedilo: »Pri silah v isti smeri je $R = F_1 + F_2$, zato $F_2 = 90\,\mathrm{N} - 35\,\mathrm{N} = 55\,\mathrm{N}$.« -/
theorem splav_kviz_3 (F₂ : ℝ) : 90 * N = 35 * N + F₂ ↔ F₂ = 90 * N - 35 * N ∧ 90 * N - 35 * N = 55 * N := by
  norm_num [N, kg, gram, g₀]
  constructor <;> intro h <;> linarith

/-- Kviz 5: veter 40 N proti toku 30 N.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#ladjica-1
besedilo: »Mogoča je: ko veter piha ravno proti toku, je rezultanta $40\,\mathrm{N} - 30\,\mathrm{N} = 10\,\mathrm{N}$.« -/
theorem ladjica_1 : ‖sila 40 0 + sila 30 Real.pi‖ = 40 * N - 30 * N ∧ 40 * N - 30 * N = 10 * N := by
  refine ⟨?_, by norm_num [N, kg, gram, g₀]⟩
  rw [kosinusni, Real.cos_pi, show (40 : ℝ) ^ 2 + 30 ^ 2 + 2 * 40 * 30 * (-1) = 10 ^ 2 by norm_num,
    Real.sqrt_sq (by norm_num)]
  norm_num [N, kg, gram, g₀]

/-- Kviz 5: pravi kot.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#ladjica-2
besedilo: »Mogoča je: ko sta sili pod pravim kotom, je rezultanta $50\,\mathrm{N}$.« -/
theorem ladjica_2 : ‖sila 40 0 + sila 30 (Real.pi / 2)‖ = 50 * N := by
  rw [kosinusni, Real.cos_pi_div_two, show (40 : ℝ) ^ 2 + 30 ^ 2 + 2 * 40 * 30 * 0 = 50 ^ 2 by norm_num,
    Real.sqrt_sq (by norm_num)]
  norm_num [N, kg, gram, g₀]

/-- Kviz 5: isti smeri.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#ladjica-3
besedilo: »Mogoča je: ko veter piha v smer toka, se sili seštejeta v $70\,\mathrm{N}$.« -/
theorem ladjica_3 : ‖sila 40 0 + sila 30 0‖ = 70 * N := by
  rw [kosinusni, Real.cos_zero, show (40 : ℝ) ^ 2 + 30 ^ 2 + 2 * 40 * 30 * 1 = 70 ^ 2 by norm_num,
    Real.sqrt_sq (by norm_num)]
  norm_num [N, kg, gram, g₀]

/-- Kviz 5, izid: za vsaki sili velikosti 40 N in 30 N; 80 N ni mogoče.
trditev: FIZ-OS-8/sestavljanje-sil-in-ravnovesje#ladjica-4
besedilo: »Rezultanta je vedno med razliko ($10\,\mathrm{N}$) in vsoto ($70\,\mathrm{N}$) obeh sil. Več kot $70\,\mathrm{N}$ ne more biti.« -/
theorem ladjica_4 (a b : Sila) (ha : ‖a‖ = 40 * N) (hb : ‖b‖ = 30 * N) :
    10 * N ≤ ‖a + b‖ ∧ ‖a + b‖ ≤ 70 * N ∧ ‖a + b‖ ≠ 80 * N := by
  have h := med_razliko_in_vsoto a b
  have h₁ := h.1
  have h₂ := h.2.1
  rw [ha, hb] at h₁ h₂
  norm_num [N, kg, gram, g₀] at h₁ h₂ ⊢
  exact ⟨h₁, h₂, fun e => by linarith⟩

example := ladjica_4 (!₂[40, 0]) (!₂[0, 30])
  (by rw [velikost, show (40 : ℝ) ^ 2 + 0 ^ 2 = 40 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; norm_num [N, kg, gram, g₀])
  (by rw [velikost, show (0 : ℝ) ^ 2 + 30 ^ 2 = 30 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; norm_num [N, kg, gram, g₀])

end Evklid.Lekcije.FIZ_OS_8.SestavljanjeSilInRavnovesje
