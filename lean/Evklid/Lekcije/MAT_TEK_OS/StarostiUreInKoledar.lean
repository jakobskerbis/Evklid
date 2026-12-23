/-
vir: content/lessons/MAT-TEK-OS/starosti-ure-in-koledar.md
sha256: a6c3ed534c0635bd1cd823634a7f85707a8960508951c877d00d70bd8488c69a
Model: starosti so realna števila (leta), čez t let je oseba stara a + t. Položaj kazalca je kot v stopinjah od dvanajstice
v smeri vrtenja: minutni naredi 360° v 60 minutah, urni 360° v 12 · 60 minutah; manjši kot je min(r, 360 − r) pri razliki
položajev r (za 0 ≤ h ≤ 12, 0 ≤ m ≤ 60; izrek `kot_pravi`).
Kazalca sta t minut po 12.00 prekrita, ko se zasuka razlikujeta za večkratnik 360°. Dan v tednu je
element `ZMod 7` (0 = ponedeljek, …, 6 = nedelja). Datumi od 1. avgusta naprej so zaporedna števila dni: avgust d ↦ d,
september d ↦ 31 + d, oktober d ↦ 61 + d, november d ↦ 92 + d. Enote (leta, stopinje, minute) so izpuščene.
Ni v Leanu: zgodbe in opazovanje prave ure, meritve z geotrikotnikom (dokazane so izračunane vrednosti), simulaciji,
nasveti; »naloge skoraj vedno sprašujejo po manjšem kotu«; koledarsko pravilo o prestopnih letih je definicija.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_OS.StarostiUreInKoledar

open Finset

/-! ## Starosti -/

/-- Razlaga (tabela): 32 in 8, čez 4 leta 36 in 12, čez 16 let 48 in 24; razmerja 4, 3 in 2, razlika vsakič 24.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#petra-in-lina
besedilo: »Danes je mama 4-krat starejša od Line, čez 4 leta 3-krat, čez 16 let le še 2-krat. **Razmerje** starosti se torej spreminja. **Razlika** pa ostaja $24$ let« -/
theorem petra_in_lina : (32 : ℝ) = 4 * 8 ∧ (32 + 4 : ℝ) = 3 * (8 + 4) ∧ (32 + 16 : ℝ) = 2 * (8 + 16) ∧
    ∀ t : ℝ, (32 + t) - (8 + t) = 24 := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun t => by ring⟩

/-- Razlaga: razlika starosti dveh oseb je stalna.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#razlika-stalna
besedilo: »To je ključ nalog o starostih: razlika starosti dveh oseb je **stalna**.« -/
theorem razlika_stalna (a b t : ℝ) : (a + t) - (b + t) = a - b := by ring

/-- Razlaga: starejša oseba je k-krat starejša (k ≠ 1) natanko tedaj, ko je mlajša stara razlika/(k − 1).
trditev: MAT-TEK-OS/starosti-ure-in-koledar#k-krat-starejsa
besedilo: »Mama ima takrat $k$ delov, razlika je $k - 1$ delov. Hči je takrat stara $\dfrac{\text{razlika}}{k - 1}$ let.« -/
theorem k_krat_starejsa (a b k t : ℝ) (hk : k ≠ 1) :
    (a + t = k * (b + t) ↔ a - b = (k - 1) * (b + t)) ∧ (a + t = k * (b + t) ↔ b + t = (a - b) / (k - 1)) := by
  have h : k - 1 ≠ 0 := sub_ne_zero.mpr hk
  refine ⟨⟨fun e => by linarith, fun e => by linarith⟩, ?_⟩
  rw [eq_div_iff h]
  exact ⟨fun e => by linarith, fun e => by linarith⟩

example := k_krat_starejsa 67 11 5 3 (by norm_num)

/-- Razlaga: vsota starosti m že rojenih oseb se v n letih poveča za m · n.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#vsota-starosti
besedilo: »Če je vseh $m$ oseb že rojenih, se v $n$ letih **vsota** njihovih starosti poveča za $m \cdot n$ let, saj vsak dobi $n$ let.« -/
theorem vsota_starosti (m : ℕ) (x : Fin m → ℝ) (n : ℝ) : ∑ i, (x i + n) = ∑ i, x i + m * n := by
  simp [sum_add_distrib]

/-- Razlaga (premisli): mama je 1,5-krat starejša natanko čez 40 let; Lina je takrat stara 24 : 0,5 = 48 (> 30), mama 72.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#poldrugokrat
besedilo: »Bo, in Lina bo takrat že starejša od 30 let. Razlika $24$ let je $1{,}5 - 1 = 0{,}5$ Linine starosti, zato je Lina stara $24 : 0{,}5 = 48$ let, mama pa $72$.« -/
theorem poldrugokrat : (∀ t : ℝ, 32 + t = 1.5 * (8 + t) ↔ t = 40) ∧ (1.5 - 1 : ℝ) = 0.5 ∧ (24 / 0.5 : ℝ) = 48 ∧
    (8 + 40 : ℝ) = 48 ∧ (32 + 40 : ℝ) = 72 ∧ (48 : ℝ) > 30 := by
  refine ⟨fun t => ?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Razlaga (premisli) in Povzetek: razmerje starosti a > b ≥ 0 se manjša, se s časom približuje 1 in 1 nikoli ne doseže.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#razmerje-proti-1
besedilo: »Razmerje se s časom vedno bolj približuje 1, a ga nikoli ne doseže.« -/
theorem razmerje_proti_1 (a b : ℝ) (hb : 0 ≤ b) (hab : b < a) :
    Filter.Tendsto (fun t : ℝ => (a + t) / (b + t)) Filter.atTop (nhds 1) ∧
    (∀ t > 0, (a + t) / (b + t) ≠ 1) ∧
    ∀ s t : ℝ, 0 < s → s < t → (a + t) / (b + t) < (a + s) / (b + s) := by
  refine ⟨?_, fun t ht h => ?_, fun s t hs hst => ?_⟩
  · have h1 : Filter.Tendsto (fun t : ℝ => 1 + (a - b) / (b + t)) Filter.atTop (nhds (1 + 0)) :=
      tendsto_const_nhds.add ((Filter.tendsto_atTop_add_const_left _ b Filter.tendsto_id).const_div_atTop (a - b))
    rw [add_zero] at h1
    refine h1.congr' ?_
    filter_upwards [Filter.eventually_gt_atTop 0] with t ht
    have : b + t ≠ 0 := by positivity
    field_simp; ring
  · have : b + t ≠ 0 := by positivity
    rw [div_eq_one_iff_eq this] at h; linarith
  · rw [div_lt_div_iff₀ (by linarith) (by linarith)]; nlinarith

example := (razmerje_proti_1 32 8 (by norm_num) (by norm_num)).2.1 40 (by norm_num)
example := (razmerje_proti_1 32 8 (by norm_num) (by norm_num)).2.2 4 16 (by norm_num) (by norm_num)

/-! ## Ura -/

/-- Položaj minutnega kazalca m minut po polni uri: 360° v 60 minutah. -/
noncomputable def minutni (m : ℝ) : ℝ := 360 / 60 * m

/-- Položaj urnega kazalca ob h urah in m minutah: 360° v 12 · 60 minutah, minilo je 60h + m minut. -/
noncomputable def urni (h m : ℝ) : ℝ := 360 / (12 * 60) * (60 * h + m)

/-- Razlika položajev kazalcev. -/
noncomputable def razlika (h m : ℝ) : ℝ := |urni h m - minutni m|

/-- Manjši kot med kazalcema. -/
noncomputable def kot (h m : ℝ) : ℝ := min (razlika h m) (360 - razlika h m)

/-- Razlaga: med sosednjima številkama je 360° : 12 = 30° (urni kazalec ob polnih urah).
trditev: MAT-TEK-OS/starosti-ure-in-koledar#stevilki-30
besedilo: »Številčnica ima $360^\circ$ in 12 številk. Med sosednjima številkama je zato $360^\circ : 12 = 30^\circ$.« -/
theorem stevilki_30 : (360 / 12 : ℝ) = 30 ∧ ∀ h : ℝ, urni (h + 1) 0 - urni h 0 = 30 :=
  ⟨by norm_num, fun h => by unfold urni; ring⟩

/-- Razlaga: minutni kazalec se premakne za 360° : 60 = 6° na minuto.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#minutni-6
besedilo: »Minutni kazalec naredi cel krog v 60 minutah, torej $360^\circ : 60 = 6^\circ$ na minuto.« -/
theorem minutni_6 : minutni 60 = 360 ∧ (360 / 60 : ℝ) = 6 ∧ ∀ m : ℝ, minutni (m + 1) - minutni m = 6 :=
  ⟨by norm_num [minutni], by norm_num, fun m => by unfold minutni; ring⟩

/-- Pravilo: urni kazalec je pri 30h + 0,5m.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#pravilo-urni
besedilo: »urni kazalec pri $30^\circ \cdot h + 0{,}5^\circ \cdot m$,« -/
theorem pravilo_urni (h m : ℝ) : urni h m = 30 * h + 0.5 * m := by unfold urni; ring

/-- Pravilo: minutni kazalec je pri 6m.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#pravilo-minutni
besedilo: »minutni kazalec pri $6^\circ \cdot m$.« -/
theorem pravilo_minutni (m : ℝ) : minutni m = 6 * m := by unfold minutni; ring

/-- Pomožno: razlika položajev je |30h − 5,5m|.
pomozno -/
theorem razlika_formula (h m : ℝ) : razlika h m = |30 * h - 5.5 * m| := by
  rw [razlika, pravilo_urni, pravilo_minutni]; congr 1; ring

/-- Razlaga (tabela): 3.00: 0°, 90°, kot 90°; 3.15: 90°, 97,5°, 7,5°; 3.30: 180°, 105°, 75°; 3.45: 270°, 112,5°, 157,5°; urni
kazalec se v 15 minutah premakne za 7,5°, to je 0,5° na minuto in 30° na uro.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#tabela-kotov
besedilo: »V vsakih 15 minutah se urni kazalec premakne za $7{,}5^\circ$. To je $0{,}5^\circ$ na minuto oziroma $30^\circ$ na uro.« -/
theorem tabela_kotov : (∀ h m : ℝ, urni h (m + 15) - urni h m = 7.5 ∧ urni h (m + 1) - urni h m = 0.5 ∧
      urni h (m + 60) - urni h m = 30) ∧
    (minutni 0 = 0 ∧ urni 3 0 = 90 ∧ kot 3 0 = 90) ∧ (minutni 15 = 90 ∧ urni 3 15 = 97.5 ∧ kot 3 15 = 7.5) ∧
    (minutni 30 = 180 ∧ urni 3 30 = 105 ∧ kot 3 30 = 75) ∧
    (minutni 45 = 270 ∧ urni 3 45 = 112.5 ∧ kot 3 45 = 157.5) := by
  refine ⟨fun h m => ⟨by unfold urni; ring, by unfold urni; ring, by unfold urni; ring⟩, ?_, ?_, ?_, ?_⟩ <;>
  norm_num [kot, razlika_formula, pravilo_urni, pravilo_minutni, abs_eq_max_neg, max_def, min_def]

/-- Razlaga: ob 3.15 kazalca nista prekrita.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#ob-3-15
besedilo: »Ob 3.15 kazalca zato **nista** prekrita, čeprav na prvi pogled oba kažeta na trojko.« -/
theorem ob_3_15 : urni 3 15 ≠ minutni 15 ∧ kot 3 15 ≠ 0 ∧ minutni 15 = urni 3 0 := by
  rw [tabela_kotov.2.2.1.2.2, pravilo_urni, pravilo_minutni, pravilo_urni]; norm_num

/-- Razlaga in Povzetek: manjši kot je razlika r = |30h − 5,5m|, če je r ≤ 180, sicer 360 − r; vedno je največ 180. Pri 0 ≤ h ≤ 12 in
0 ≤ m ≤ 60 (vsi časi na številčnici) je to res manjši kot med kazalcema, od 0 do 180 (`kot_pravi`).
trditev: MAT-TEK-OS/starosti-ure-in-koledar#kot-formula
besedilo: »Kot med kazalcema je razlika teh dveh položajev. Če je večja od $180^\circ$, vzemi $360^\circ$ minus razliko, saj naloge skoraj vedno sprašujejo po manjšem kotu. Ker je $6^\circ - 0{,}5^\circ = 5{,}5^\circ$, razliko na kratko zapišemo kot $|30 \cdot h - 5{,}5 \cdot m|$ stopinj.« -/
theorem kot_formula (h m : ℝ) : |urni h m - minutni m| = |30 * h - 5.5 * m| ∧ (6 - 0.5 : ℝ) = 5.5 ∧
    kot h m = (if |30 * h - 5.5 * m| > 180 then 360 - |30 * h - 5.5 * m| else |30 * h - 5.5 * m|) ∧ kot h m ≤ 180 := by
  refine ⟨razlika_formula h m, by norm_num, ?_, ?_⟩
  · rw [kot, razlika_formula]
    split_ifs with h1
    · exact min_eq_right (by linarith)
    · exact min_eq_left (by linarith)
  · rw [kot]
    rcases le_total (razlika h m) 180 with h1 | h1
    · exact (min_le_left _ _).trans h1
    · exact (min_le_right _ _).trans (by linarith)

/-- Na številčnici (0 ≤ h ≤ 12, 0 ≤ m ≤ 60) je kot res med 0 in 180 in se od razlike položajev loči le za predznak in cel
krog.
pomozno -/
theorem kot_pravi (h m : ℝ) (h0 : 0 ≤ h) (h1 : h ≤ 12) (m0 : 0 ≤ m) (m1 : m ≤ 60) :
    0 ≤ kot h m ∧ kot h m ≤ 180 ∧
      ∃ j : ℤ, urni h m - minutni m = kot h m + 360 * j ∨ urni h m - minutni m = -kot h m + 360 * j := by
  have hr : |urni h m - minutni m| ≤ 360 := by
    rw [pravilo_urni, pravilo_minutni, abs_le]; constructor <;> linarith
  refine ⟨?_, (kot_formula h m).2.2.2, ?_⟩
  · rw [kot, razlika]; exact le_min (abs_nonneg _) (by linarith)
  · rw [kot, razlika]
    rcases min_choice |urni h m - minutni m| (360 - |urni h m - minutni m|) with e | e <;> rw [e] <;>
      rcases abs_choice (urni h m - minutni m) with e' | e' <;> rw [e']
    · exact ⟨0, Or.inl (by push_cast; ring)⟩
    · exact ⟨0, Or.inr (by push_cast; ring)⟩
    · exact ⟨1, Or.inr (by push_cast; ring)⟩
    · exact ⟨-1, Or.inl (by push_cast; ring)⟩

example := kot_pravi 2 48 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kazalca sta t minut po 12.00 prekrita: zasuka 6t in 0,5t se razlikujeta za cel večkratnik 360°. -/
def Prekrita (t : ℝ) : Prop := ∃ j : ℤ, minutni t - urni 0 t = 360 * j

/-- Pomožno: prekrita sta natanko ob časih t = 720/11 · j.
pomozno -/
theorem prekrita_iff (t : ℝ) : Prekrita t ↔ ∃ j : ℤ, t = 720 / 11 * j := by
  unfold Prekrita
  refine exists_congr fun j => ?_
  rw [pravilo_minutni, pravilo_urni]
  constructor <;> intro h <;> linarith

/-- Razlaga (premisli, vprašanje): minutni je hitrejši za 6° − 0,5° = 5,5° na minuto.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#hitrejsi
besedilo: »Minutni kazalec je hitrejši od urnega za $6^\circ - 0{,}5^\circ = 5{,}5^\circ$ na minuto.« -/
theorem hitrejsi : (6 - 0.5 : ℝ) = 5.5 ∧
    ∀ h m : ℝ, (minutni (m + 1) - minutni m) - (urni h (m + 1) - urni h m) = 5.5 :=
  ⟨by norm_num, fun h m => by unfold minutni urni; ring⟩

/-- Razlaga (premisli): cel krog razlike traja 360 : 5,5 = 720/11 ≈ 65,5 minute (> 60); v 12 urah (0 ≤ t < 720) je natanko 11
prekrivanj, med 11.00 in 1.00 le eno, ob 12.00 (t = 720).
trditev: MAT-TEK-OS/starosti-ure-in-koledar#enajstkrat
besedilo: »To traja $360 : 5{,}5 = \dfrac{720}{11} \approx 65{,}5$ minute, torej več kot eno uro. V 12 urah ($720$ minut) to uspe le $11$-krat. Med 11.00 in 1.00 se kazalca prekrijeta samo enkrat, ob 12.00.« -/
theorem enajstkrat : (360 / 5.5 : ℝ) = 720 / 11 ∧ |(720 / 11 : ℝ) - 65.5| < 0.05 ∧ (720 / 11 : ℝ) > 60 ∧
    {t : ℝ | 0 ≤ t ∧ t < 720 ∧ Prekrita t}.ncard = 11 ∧
    ∀ t : ℝ, 660 ≤ t → t ≤ 780 → (Prekrita t ↔ t = 720) := by
  refine ⟨by norm_num, by rw [abs_lt]; constructor <;> norm_num, by norm_num, ?_, fun t h1 h2 => ?_⟩
  · have h : {t : ℝ | 0 ≤ t ∧ t < 720 ∧ Prekrita t} =
        ((range 11).image fun j : ℕ => (720 / 11 * (j : ℝ)) : Finset ℝ) := by
      ext t
      simp only [Set.mem_ofPred_eq, prekrita_iff, coe_image, Set.mem_image, mem_coe, mem_range]
      constructor
      · rintro ⟨h0, h1, j, rfl⟩
        have j0 : (0 : ℝ) ≤ j := by linarith
        have j1 : (j : ℝ) < 11 := by linarith
        have j0' : 0 ≤ j := by exact_mod_cast j0
        have j1' : j < 11 := by exact_mod_cast j1
        obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le j0'
        exact ⟨n, by omega, by simp⟩
      · rintro ⟨n, hn, rfl⟩
        have hn' : (n : ℝ) < 11 := by exact_mod_cast hn
        exact ⟨by positivity, by linarith, n, by simp⟩
    rw [h, Set.ncard_coe_finset, card_image_of_injective, card_range]
    intro i j hij
    have : (i : ℝ) = j := by simp only at hij; linarith
    exact_mod_cast this
  · rw [prekrita_iff]
    constructor
    · rintro ⟨j, rfl⟩
      have j0 : (10 : ℝ) < j := by linarith
      have j1 : (j : ℝ) < 12 := by linarith
      have j0' : 10 < j := by exact_mod_cast j0
      have j1' : j < 12 := by exact_mod_cast j1
      obtain rfl : j = 11 := by omega
      norm_num
    · rintro rfl; exact ⟨11, by norm_num⟩

example := enajstkrat.2.2.2.2 720 (by norm_num) (by norm_num)

/-! ## Koledar -/

/-- Dan v tednu, 0 = ponedeljek, …, 6 = nedelja. -/
abbrev Dan := ZMod 7

/-- Prestopno leto: deljivo s 4, stoletja pa le, če so deljiva s 400. -/
def Prestopno (n : ℕ) : Prop := 4 ∣ n ∧ (100 ∣ n → 400 ∣ n)

/-- Razlaga: če je 3. v mesecu ponedeljek, so ponedeljki (d ≡ 3 po modulu 7) natanko 3., 10., 17., 24. in 31.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#ponedeljki
besedilo: »Če je 3. v mesecu ponedeljek, so ponedeljki tudi 10., 17., 24. in 31. Ti datumi se razlikujejo za $7$ ali za večkratnik števila $7$.« -/
theorem ponedeljki : (Icc 1 31).filter (fun d : ℕ => (d : Dan) = (3 : ℕ)) = {3, 10, 17, 24, 31} ∧
    ∀ d e : ℕ, (d : Dan) = e ↔ (7 : ℤ) ∣ (e : ℤ) - d := by
  refine ⟨by decide, fun d e => ?_⟩
  have := ZMod.intCast_eq_intCast_iff_dvd_sub (d : ℤ) (e : ℤ) 7
  simpa using this

/-- Razlaga: čez n dni (pred n dnevi) je dan v tednu isti kot čez (pred) n mod 7 dni.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#cez-n-dni
besedilo: »Čez $n$ dni: poišči ostanek $n$ pri deljenju s $7$ in se za toliko dni pomakni naprej. Pri »pred $n$ dnevi« se za toliko dni pomakni nazaj.« -/
theorem cez_n_dni (d : Dan) (n : ℕ) : d + n = d + (n % 7 : ℕ) ∧ d - n = d - (n % 7 : ℕ) := by
  rw [ZMod.natCast_mod]; exact ⟨rfl, rfl⟩

/-- Razlaga: 365 = 52 · 7 + 1, pomik za 1 dan.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#navadno-leto
besedilo: »Navadno leto ima $365 = 52 \cdot 7 + 1$ dni. Isti datum se naslednje leto pomakne za **1** dan v tednu.« -/
theorem navadno_leto : 365 = 52 * 7 + 1 ∧ ∀ d : Dan, d + (365 : ℕ) = d + 1 := ⟨rfl, by decide⟩

/-- Razlaga: 366 = 52 · 7 + 2, pomik za 2 dni.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#prestopno-leto
besedilo: »Prestopno leto ima $366 = 52 \cdot 7 + 2$ dni. Pomik je **2** dni, če med obema datumoma leži 29. februar.« -/
theorem prestopno_leto : 366 = 52 * 7 + 2 ∧ ∀ d : Dan, d + (366 : ℕ) = d + 2 := ⟨rfl, by decide⟩

/-- Razlaga: 1900 ni bilo prestopno, 2000 je bilo (deljivo s 400).
trditev: MAT-TEK-OS/starosti-ure-in-koledar#stoletja
besedilo: »Izjema so stoletja: leto 1900 ni bilo prestopno, 2000 pa je bilo, ker je deljivo s $400$.« -/
theorem stoletja : ¬ Prestopno 1900 ∧ Prestopno 2000 ∧ 400 ∣ 2000 ∧ ¬ 400 ∣ 1900 ∧ 4 ∣ 1900 := by
  unfold Prestopno; decide

/-- Razlaga (simulacija): 7, 14 ali 70 dni dneva v tednu ne spremeni.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#polni-tedni
besedilo: »Opazi, da $7$, $14$ ali $70$ dni dan v tednu pustijo enak.« -/
theorem polni_tedni : ∀ d : Dan, d + (7 : ℕ) = d ∧ d + (14 : ℕ) = d ∧ d + (70 : ℕ) = d := by decide

/-! ## Primer 1: babica in vnukinja -/

/-- Primer 1 (formula): ko je starejša k-krat starejša (k > 1), je mlajša stara razlika/(k − 1).
trditev: MAT-TEK-OS/starosti-ure-in-koledar#primer-1-formula
besedilo: »Razlika starosti je stalna. Ko je starejša oseba $k$-krat starejša, je mlajša stara $\dfrac{\text{razlika}}{k - 1}$.« -/
theorem primer1_formula (a b k t : ℝ) (hk : 1 < k) (h : a + t = k * (b + t)) :
    (a + t) - (b + t) = a - b ∧ b + t = (a - b) / (k - 1) :=
  ⟨razlika_stalna a b t, (k_krat_starejsa a b k t hk.ne').2.mp h⟩

example := primer1_formula 67 11 5 3 (by norm_num) (by norm_num)

/-- Primer 1, korak 1: razlika je 56 in ostane enaka.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#primer-1-razlika
besedilo: »Razlika: $67 - 11 = 56$ let. Ta ostane enaka za vedno.« -/
theorem primer1_razlika : (67 - 11 : ℝ) = 56 ∧ ∀ t : ℝ, (67 + t) - (11 + t) = 56 :=
  ⟨by norm_num, fun t => by ring⟩

/-- Primer 1, korak 2: razlika je 5 − 1 = 4 Anine starosti, 56 : 4 = 14.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#primer-1-ana
besedilo: »Ko je babica 5-krat starejša, je razlika enaka $5 - 1 = 4$ Aninim starostim. Ana je takrat stara $56 : 4 = 14$ let.« -/
theorem primer1_ana : (5 - 1 : ℝ) = 4 ∧ (∀ b : ℝ, 5 * b - b = 4 * b) ∧ (∀ b : ℝ, 5 * b - b = 56 ↔ b = 56 / 4) ∧
    (56 / 4 : ℝ) = 14 := by
  refine ⟨by norm_num, fun b => by ring, fun b => ?_, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Primer 1, korak 3: mine 14 − 11 = 3 leta.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#primer-1-leta
besedilo: »Do takrat mine $14 - 11 = 3$ leta.« -/
theorem primer1_leta : (∀ x : ℝ, 11 + x = 14 ↔ x = 14 - 11) ∧ (14 - 11 : ℝ) = 3 := by
  refine ⟨fun x => ?_, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Primer 1, korak 4: preizkus.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#primer-1-preizkus
besedilo: »Preizkus: babica bo stara $67 + 3 = 70$ let in res je $5 \cdot 14 = 70$.« -/
theorem primer1_preizkus : 67 + 3 = 70 ∧ 5 * 14 = 70 := by decide

/-- Primer 1, odgovor: babica je 5-krat starejša natanko čez 3 leta.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#primer-1
besedilo: »Odgovor: babica bo 5-krat starejša od Ane čez 3 leta.« -/
theorem primer1 (x : ℝ) : 67 + x = 5 * (11 + x) ↔ x = 3 := by
  constructor <;> intro h <;> linarith

/-! ## Primer 2: 2.48 -/

/-- Primer 2, korak 1: urni kazalec pri 84° (skoraj na trojki, to je 90°).
trditev: MAT-TEK-OS/starosti-ure-in-koledar#primer-2-urni
besedilo: »Urni kazalec: $30^\circ \cdot 2 + 0{,}5^\circ \cdot 48 = 84^\circ$. Je skoraj na trojki, ker je ura skoraj tri.« -/
theorem primer2_urni : urni 2 48 = 30 * 2 + 0.5 * 48 ∧ (30 * 2 + 0.5 * 48 : ℝ) = 84 ∧ urni 3 0 - urni 2 48 = 6 := by
  rw [pravilo_urni, pravilo_urni]; norm_num

/-- Primer 2, korak 2: minutni kazalec pri 288°.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#primer-2-minutni
besedilo: »Minutni kazalec: $6^\circ \cdot 48 = 288^\circ$.« -/
theorem primer2_minutni : minutni 48 = 6 * 48 ∧ (6 * 48 : ℝ) = 288 := ⟨pravilo_minutni 48, by norm_num⟩

/-- Primer 2, korak 3: razlika 288° − 84° = 204° > 180°.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#primer-2-razlika
besedilo: »Razlika: $288^\circ - 84^\circ = 204^\circ$. To je več kot $180^\circ$, zato smo dobili večji kot.« -/
theorem primer2_razlika : minutni 48 - urni 2 48 = 288 - 84 ∧ (288 - 84 : ℝ) = 204 ∧ (204 : ℝ) > 180 := by
  rw [pravilo_urni, pravilo_minutni]; norm_num

/-- Primer 2, korak 4: manjši kot je 360° − 204° = 156°.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#primer-2-manjsi
besedilo: »Manjši kot: $360^\circ - 204^\circ = 156^\circ$.« -/
theorem primer2_manjsi : kot 2 48 = 360 - 204 ∧ (360 - 204 : ℝ) = 156 := by
  norm_num [kot, razlika_formula, abs_eq_max_neg, max_def, min_def]

/-- Primer 2, odgovor.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#primer-2
besedilo: »Odgovor: kazalca oklepata kot $156^\circ$.« -/
theorem primer2 : kot 2 48 = 156 := by rw [primer2_manjsi.1, primer2_manjsi.2]

/-! ## Primer 3: rok marmelade -/

/-- Primer 3, korak 1: 100 = 14 · 7 + 2.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#primer-3-ostanek
besedilo: »$100 = 14 \cdot 7 + 2$. Ostanek je $2$, ker 14 celih tednov dneva v tednu ne spremeni.« -/
theorem primer3_ostanek : 100 = 14 * 7 + 2 ∧ 100 % 7 = 2 ∧ ∀ d : Dan, d + (14 * 7 : ℕ) = d ∧ d + (100 : ℕ) = d + 2 := by
  decide

/-- Primer 3, korak 2: sobota (5) in še 2 dni: nedelja (6), ponedeljek (0).
trditev: MAT-TEK-OS/starosti-ure-in-koledar#primer-3-dan
besedilo: »Sobota in še 2 dni: nedelja, ponedeljek. Torej ponedeljek.« -/
theorem primer3_dan : (5 : Dan) + 1 = 6 ∧ (6 : Dan) + 1 = 0 ∧ (5 : Dan) + (100 : ℕ) = 0 := by decide

/-- Primer 3, korak 3: do konca avgusta 17 dni, ostane 83.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#primer-3-avgust
besedilo: »Datum: do konca avgusta je še $31 - 14 = 17$ dni. Ostane $100 - 17 = 83$ dni.« -/
theorem primer3_avgust : 31 - 14 = 17 ∧ 14 + 17 = 31 ∧ 100 - 17 = 83 := by decide

/-- Primer 3, korak 4: 83 − 30 = 53, 53 − 31 = 22; 22. dan novembra (november ima 30 dni).
trditev: MAT-TEK-OS/starosti-ure-in-koledar#primer-3-meseci
besedilo: »September porabi 30 dni: $83 - 30 = 53$. Oktober porabi 31 dni: $53 - 31 = 22$. Ostalih 22 dni pade v november.« -/
theorem primer3_meseci : 83 - 30 = 53 ∧ 53 - 31 = 22 ∧ 1 ≤ 22 ∧ 22 ≤ 30 := by decide

/-- Primer 3, odgovor: 14. avgust + 100 dni je 22. november (92 + 22; 31 + 30 + 31 = 92 dni od avgusta do oktobra), ponedeljek.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#primer-3
besedilo: »Odgovor: rok se izteče v ponedeljek, 22. novembra.« -/
theorem primer3 : 31 + 30 + 31 = 92 ∧ (∀ d, 14 + 100 = 31 + 30 + 31 + d ↔ d = 22) ∧ (5 : Dan) + (100 : ℕ) = 0 :=
  ⟨rfl, fun d => by omega, by decide⟩

/-! ## Primer 4: piškoti -/

/-- Primer 4 (formula): dohitevanje 5,5° na minuto.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#primer-4-hitrost
besedilo: »Minutni kazalec dohiteva urnega za $6^\circ - 0{,}5^\circ = 5{,}5^\circ$ na minuto.« -/
theorem primer4_hitrost : (6 - 0.5 : ℝ) = 5.5 ∧
    ∀ m : ℝ, (urni 3 m - minutni m) - (urni 3 (m + 1) - minutni (m + 1)) = 5.5 :=
  ⟨by norm_num, fun m => by unfold urni minutni; ring⟩

/-- Primer 4 (formula): v uri po 3.00 (0 ≤ m < 60) sta kazalca prekrita (enaka položaja) natanko tedaj, ko je 5,5m = 90.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#primer-4-enacba
besedilo: »Kazalca sta prekrita, ko velja $5{,}5 \cdot m = 90$.« -/
theorem primer4_enacba (m : ℝ) : (urni 3 m = minutni m ↔ 5.5 * m = 90) ∧
    (0 ≤ m → m < 60 → (Prekrita (180 + m) ↔ 5.5 * m = 90)) := by
  refine ⟨?_, fun m0 m1 => ?_⟩
  · rw [pravilo_urni, pravilo_minutni]
    constructor <;> intro h <;> linarith
  rw [prekrita_iff]
  constructor
  · rintro ⟨j, hj⟩
    have j0 : (2 : ℝ) < j := by linarith
    have j1 : (j : ℝ) < 4 := by linarith
    have j0' : 2 < j := by exact_mod_cast j0
    have j1' : j < 4 := by exact_mod_cast j1
    obtain rfl : j = 3 := by omega
    push_cast at hj; linarith
  · intro h; exact ⟨3, by push_cast; linarith⟩

example := (primer4_enacba (180 / 11)).2 (by norm_num) (by norm_num)

/-- Primer 4, korak 1: ob 3.00 je minutni 90° za urnim.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#primer-4-zacetek
besedilo: »Ob 3.00 je minutni kazalec $90^\circ$ za urnim.« -/
theorem primer4_zacetek : urni 3 0 - minutni 0 = 90 := by rw [pravilo_urni, pravilo_minutni]; norm_num

/-- Primer 4, korak 2: razmik po m minutah je 90 − 5,5m; nič je, ko je 5,5m = 90.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#primer-4-razmik
besedilo: »Vsako minuto se razmik zmanjša za $5{,}5^\circ$, zato iščemo $m$, pri katerem je $5{,}5 \cdot m = 90$.« -/
theorem primer4_razmik (m : ℝ) : urni 3 m - minutni m = 90 - 5.5 * m ∧ (urni 3 m - minutni m = 0 ↔ 5.5 * m = 90) := by
  have h : urni 3 m - minutni m = 90 - 5.5 * m := by rw [pravilo_urni, pravilo_minutni]; ring
  rw [h]
  exact ⟨rfl, ⟨fun e => by linarith, fun e => by linarith⟩⟩

/-- Primer 4 (premisli): m = 90 : 5,5 = 180/11 = 16 4/11 minute, na sekundo zaokroženo 16 min 22 s; to je prvo prekrivanje po
3.00 (180 minut po 12.00); ob 3.15 je urni še 7,5° pred minutnim.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#primer-4
besedilo: »$m = 90 : 5{,}5 = \dfrac{180}{11} = 16\tfrac{4}{11}$ minute, to je približno 16 minut in 22 sekund. Piškoti gredo ven malo po 3.16. Ne ob 3.15: takrat je urni kazalec še $7{,}5^\circ$ pred minutnim.« -/
theorem primer4 : (∀ m : ℝ, 5.5 * m = 90 ↔ m = 90 / 5.5) ∧ (90 / 5.5 : ℝ) = 180 / 11 ∧ (180 / 11 : ℝ) = 16 + 4 / 11 ∧
    |(180 / 11 : ℝ) * 60 - (16 * 60 + 22)| < 0.5 ∧ (16 : ℝ) < 180 / 11 ∧ (180 / 11 : ℝ) < 17 ∧
    Prekrita (180 + 180 / 11) ∧ (∀ m : ℝ, 0 ≤ m → m < 180 / 11 → ¬ Prekrita (180 + m)) ∧
    urni 3 15 - minutni 15 = 7.5 := by
  refine ⟨fun m => ?_, by norm_num, by norm_num, ?_, by norm_num, by norm_num, ?_, fun m h0 h1 => ?_, ?_⟩
  · constructor <;> intro h <;> linarith
  · rw [abs_lt]; constructor <;> norm_num
  · rw [prekrita_iff]; exact ⟨3, by norm_num⟩
  · rw [prekrita_iff]
    rintro ⟨j, hj⟩
    have j0 : (2 : ℝ) < j := by linarith
    have j1 : (j : ℝ) < 3 := by linarith
    have j0' : 2 < j := by exact_mod_cast j0
    have j1' : j < 3 := by exact_mod_cast j1
    omega
  · rw [pravilo_urni, pravilo_minutni]; norm_num

example := primer4.2.2.2.2.2.2.2.1 15 (by norm_num) (by norm_num)

/-! ## Pogoste napake -/

/-- Pogoste napake 1: 4-krat starejša mama čez 10 let ni več 4-krat starejša (a = 4b, b > 0); razlika ostane.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#napaka-razmerje
besedilo: »Če je mama danes 4-krat starejša, čez 10 let ni več 4-krat starejša.« -/
theorem napaka_razmerje (b : ℝ) : 4 * b + 10 ≠ 4 * (b + 10) ∧ (4 * b + 10) - (b + 10) = 4 * b - b := by
  refine ⟨fun h => ?_, by ring⟩
  linarith

/-- Pogoste napake 2: ob 3.15 kot ni 0°, urni kazalec se je v 15 minutah premaknil za 7,5° (0,5° na minuto).
trditev: MAT-TEK-OS/starosti-ure-in-koledar#napaka-urni-stoji
besedilo: »Urni kazalec pa se je v 15 minutah premaknil za $7{,}5^\circ$. Za vsako minuto mu prištej $0{,}5^\circ$.« -/
theorem napaka_urni_stoji : urni 3 15 - urni 3 0 = 7.5 ∧ (∀ h m : ℝ, urni h m = urni h 0 + 0.5 * m) ∧ kot 3 15 ≠ 0 := by
  refine ⟨?_, fun h m => ?_, ob_3_15.2.1⟩ <;> rw [pravilo_urni, pravilo_urni]
  · norm_num
  · ring

/-- Pogoste napake 3: ob 2.48 je razlika položajev 204° > 180°.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#napaka-vecji-kot
besedilo: »Razlika položajev je lahko več kot $180^\circ$; ob 2.48 je $204^\circ$.« -/
theorem napaka_vecji_kot : razlika 2 48 = 204 ∧ (204 : ℝ) > 180 := by
  norm_num [razlika_formula, abs_eq_max_neg, max_def]

/-- Pogoste napake 5: štiri osebe so danes stare xᵢ ≥ 0; pred 5 leti je bila njihova starost xᵢ − 5, če so že živele, sicer 0. Če
se vsota poveča za manj kot 4 · 5 = 20, je bil nekdo rojen pred manj kot 5 leti.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#napaka-nerojen
besedilo: »Če se vsota starosti štirih oseb v 5 letih poveča za manj kot $4 \cdot 5 = 20$, eden od njih takrat še ni bil rojen.« -/
theorem napaka_nerojen (x : Fin 4 → ℝ) (h : ∑ i, x i - ∑ i, max (x i - 5) 0 < 4 * 5) :
    (4 * 5 : ℝ) = 20 ∧ ∃ i, x i < 5 := by
  refine ⟨by norm_num, ?_⟩
  by_contra hc
  push Not at hc
  have e : ∑ i, max (x i - 5) 0 = ∑ i, (x i - 5) := sum_congr rfl fun i _ => max_eq_left (by linarith [hc i])
  rw [e] at h
  simp only [sum_sub_distrib, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul] at h
  push_cast at h
  linarith

example := napaka_nerojen (fun i => if i = 0 then 2 else 26) (by norm_num [Fin.sum_univ_four, max_def])

/-! ## Povzetek -/

/-- Povzetek: razlika je stalna, razmerje gre proti 1, mlajša je stara razlika/(k − 1).
trditev: MAT-TEK-OS/starosti-ure-in-koledar#povzetek-starosti
besedilo: »Razlika starosti dveh oseb je stalna, razmerje se s časom približuje 1. Ko je ena $k$-krat starejša, je mlajša stara $\dfrac{\text{razlika}}{k-1}$.« -/
theorem povzetek_starosti (a b k : ℝ) (hb : 0 ≤ b) (hab : b < a) (hk : 1 < k) :
    (∀ t : ℝ, (a + t) - (b + t) = a - b) ∧
    Filter.Tendsto (fun t : ℝ => (a + t) / (b + t)) Filter.atTop (nhds 1) ∧
    ∀ t : ℝ, a + t = k * (b + t) ↔ b + t = (a - b) / (k - 1) :=
  ⟨razlika_stalna a b, (razmerje_proti_1 a b hb hab).1, fun t => (k_krat_starejsa a b k t hk.ne').2⟩

example := povzetek_starosti 67 11 5 (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: vsota starosti m oseb se v n letih poveča za m · n.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#povzetek-vsota
besedilo: »V $n$ letih se vsota starosti $m$ oseb poveča za $m \cdot n$, če so vse že rojene.« -/
theorem povzetek_vsota (m : ℕ) (x : Fin m → ℝ) (n : ℝ) : ∑ i, (x i + n) - ∑ i, x i = m * n := by
  rw [vsota_starosti]; ring

/-- Povzetek: hitrosti kazalcev.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#povzetek-hitrosti
besedilo: »Minutni kazalec: $6^\circ$ na minuto. Urni kazalec: $30^\circ$ na uro in $0{,}5^\circ$ na minuto.« -/
theorem povzetek_hitrosti (h m : ℝ) : minutni (m + 1) - minutni m = 6 ∧ urni (h + 1) m - urni h m = 30 ∧
    urni h (m + 1) - urni h m = 0.5 := by
  unfold minutni urni; exact ⟨by ring, by ring, by ring⟩

/-- Povzetek: kot ob h urah in m minutah.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#povzetek-kot
besedilo: »Kot ob $h$ urah in $m$ minutah: $|30 \cdot h - 5{,}5 \cdot m|$ stopinj; če je več kot $180^\circ$, vzemi $360^\circ$ minus to.« -/
theorem povzetek_kot (h m : ℝ) :
    kot h m = if |30 * h - 5.5 * m| > 180 then 360 - |30 * h - 5.5 * m| else |30 * h - 5.5 * m| := (kot_formula h m).2.2.1

/-- Povzetek: prekrivanja so vsakih 720/11 minute, 11 v 12 urah.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#povzetek-prekrivanja
besedilo: »Kazalca se prekrijeta vsakih $\dfrac{720}{11}$ minute, 11-krat v 12 urah.« -/
theorem povzetek_prekrivanja : (∀ t : ℝ, Prekrita t ↔ ∃ j : ℤ, t = 720 / 11 * j) ∧
    {t : ℝ | 0 ≤ t ∧ t < 720 ∧ Prekrita t}.ncard = 11 := ⟨prekrita_iff, enajstkrat.2.2.2.1⟩

/-- Povzetek: dan čez n dni določa ostanek n pri deljenju s 7; navadno leto pomik 1, prestopno 2.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#povzetek-koledar
besedilo: »Dan v tednu čez $n$ dni določa ostanek $n$ pri deljenju s $7$. Navadno leto premakne datum za 1 dan, prestopno za 2.« -/
theorem povzetek_koledar : (∀ (d : Dan) (n : ℕ), d + n = d + (n % 7 : ℕ)) ∧
    (∀ d : Dan, d + (365 : ℕ) = d + 1) ∧ ∀ d : Dan, d + (366 : ℕ) = d + 2 :=
  ⟨fun d n => (cez_n_dni d n).1, navadno_leto.2, prestopno_leto.2⟩

/-! ## Drugače: korak za korakom -/

/-- 8.20, korak 1: 30° · 8 = 240°.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#ob-8-20-ure
besedilo: »Urni kazalec, cele ure: $30^\circ \cdot 8 = 240^\circ$.« -/
theorem ob_8_20_ure : urni 8 0 = 30 * 8 ∧ (30 * 8 : ℝ) = 240 := by rw [pravilo_urni]; norm_num

/-- 8.20, korak 2: dodatek 10°, skupaj 250°.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#ob-8-20-minute
besedilo: »Urni kazalec, dodatek za minute: $0{,}5^\circ \cdot 20 = 10^\circ$. Skupaj $240^\circ + 10^\circ = 250^\circ$.« -/
theorem ob_8_20_minute : (0.5 * 20 : ℝ) = 10 ∧ (240 + 10 : ℝ) = 250 ∧ urni 8 20 = 250 := by
  rw [pravilo_urni]; norm_num

/-- 8.20, korak 3: minutni 120°.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#ob-8-20-minutni
besedilo: »Minutni kazalec: $6^\circ \cdot 20 = 120^\circ$.« -/
theorem ob_8_20_minutni : minutni 20 = 6 * 20 ∧ (6 * 20 : ℝ) = 120 := ⟨pravilo_minutni 20, by norm_num⟩

/-- 8.20, korak 4: razlika 130°.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#ob-8-20-razlika
besedilo: »Razlika: $250^\circ - 120^\circ = 130^\circ$.« -/
theorem ob_8_20_razlika : urni 8 20 - minutni 20 = 250 - 120 ∧ (250 - 120 : ℝ) = 130 := by
  rw [pravilo_urni, pravilo_minutni]; norm_num

/-- 8.20, korak 5: 130° ≤ 180°, zato je kot 130°.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#ob-8-20-kot
besedilo: »Ali je več kot $180^\circ$? Ni, zato je kot $130^\circ$.« -/
theorem ob_8_20_kot : ¬ (130 : ℝ) > 180 ∧ kot 8 20 = 130 := by
  norm_num [kot, razlika_formula, abs_eq_max_neg, max_def, min_def]

/-- Oče in sin, korak 1.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#oce-razlika
besedilo: »Razlika: $41 - 9 = 32$.« -/
theorem oce_razlika : (41 - 9 : ℝ) = 32 ∧ ∀ t : ℝ, (41 + t) - (9 + t) = 32 := ⟨by norm_num, fun t => by ring⟩

/-- Oče in sin, korak 2: razlika je 3 − 1 = 2 sinovi starosti.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#oce-deli
besedilo: »Razlika je $3 - 1 = 2$ sinovi starosti.« -/
theorem oce_deli : (3 - 1 : ℝ) = 2 ∧ ∀ s : ℝ, 3 * s - s = 2 * s := ⟨by norm_num, fun s => by ring⟩

/-- Oče in sin, korak 3: sin bo star 32 : 2 = 16.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#oce-sin-16
besedilo: »Sin bo takrat star $32 : 2 = 16$ let.« -/
theorem oce_sin_16 : (∀ s : ℝ, 2 * s = 32 ↔ s = 32 / 2) ∧ (32 / 2 : ℝ) = 16 := by
  refine ⟨fun s => ?_, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Oče in sin, korak 4: čez 16 − 9 = 7 let; 41 + 7 = 48 = 3 · 16; to je edini tak čas.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#oce-in-sin
besedilo: »To bo čez $16 - 9 = 7$ let. Preizkus: oče bo star $41 + 7 = 48$ let, in $3 \cdot 16 = 48$.« -/
theorem oce_in_sin : (∀ t : ℝ, 41 + t = 3 * (9 + t) ↔ t = 7) ∧ (16 - 9 : ℝ) = 7 ∧ (41 + 7 : ℝ) = 48 ∧ (3 * 16 : ℝ) = 48 := by
  refine ⟨fun t => ?_, by norm_num, by norm_num, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- 45 dni, korak 1: 45 = 6 · 7 + 3.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#petinstirideset-dni
besedilo: »$45 = 6 \cdot 7 + 3$.«
besedilo-kratko: cela vrstica (korak 1) je krajša od 15 znakov -/
theorem petinstirideset_dni : 45 = 6 * 7 + 3 ∧ 45 % 7 = 3 := by decide

/-- 45 dni, korak 2: sreda (2) in še 3 dni: četrtek (3), petek (4), sobota (5).
trditev: MAT-TEK-OS/starosti-ure-in-koledar#sreda-in-tri
besedilo: »Sreda in še 3 dni: četrtek, petek, sobota.« -/
theorem sreda_in_tri : (2 : Dan) + 1 = 3 ∧ (3 : Dan) + 1 = 4 ∧ (4 : Dan) + 1 = 5 ∧ (2 : Dan) + (45 : ℕ) = 5 := by decide

/-! ## Drugače: kot zgodba -/

/-- Zgodba: babica ima vedno 56 svečk več; pri eni svečki vnukinje 57 (57-krat), pri 14 pa 70 (5-krat).
trditev: MAT-TEK-OS/starosti-ure-in-koledar#svecke
besedilo: »Babica ima zato vedno 56 svečk več kot vnukinja. Ko je vnukinja upihnila eno samo svečko, je imela babica $57$ svečk, torej je bila 57-krat starejša. Ko bo vnukinja upihnila 14 svečk, jih bo babica 70, in bo le še 5-krat starejša.« -/
theorem svecke : (∀ t : ℤ, (67 + t) - (11 + t) = 56) ∧ 1 + 56 = 57 ∧ 57 = 57 * 1 ∧ 14 + 56 = 70 ∧ 70 = 5 * 14 :=
  ⟨fun t => by ring, rfl, rfl, rfl, rfl⟩

/-! ## Preveri se -/

/-- Kviz 1: ob 6.15 je kot 97,5°, urni kazalec je 7,5° od šestice (180°).
trditev: MAT-TEK-OS/starosti-ure-in-koledar#kviz-6-15
besedilo: »Urni kazalec se je v 15 minutah premaknil za $7{,}5^\circ$ od šestice. Pravi kot je $97{,}5^\circ$.« -/
theorem kviz_6_15 : urni 6 15 - urni 6 0 = 7.5 ∧ kot 6 15 = 97.5 := by
  norm_num [kot, razlika_formula, pravilo_urni, abs_eq_max_neg, max_def, min_def]

/-- Kviz 1: ob 12.30 je kot 165°, urni kazalec je 15° naprej od dvanajstice.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#kviz-12-30
besedilo: »Ob 12.30 urni kazalec ni več na dvanajstici, ampak $15^\circ$ naprej. Kot je $165^\circ$.« -/
theorem kviz_12_30 : urni 12 30 - urni 12 0 = 15 ∧ kot 12 30 = 165 := by
  norm_num [kot, razlika_formula, pravilo_urni, abs_eq_max_neg, max_def, min_def]

/-- Kviz 1: ob 3.15 je kot 7,5°.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#kviz-3-15
besedilo: »Urni je $7{,}5^\circ$ naprej od trojke, zato je kot $7{,}5^\circ$.« -/
theorem kviz_3_15 : urni 3 15 - urni 3 0 = 7.5 ∧ kot 3 15 = 7.5 := ⟨napaka_urni_stoji.1, tabela_kotov.2.2.1.2.2⟩

/-- Kviz 1: ob 9.00: 270° in 0°, razlika 270° > 180°, manjši kot 360° − 270° = 90°.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#kviz-9-00
besedilo: »Ob 9.00 je urni kazalec pri $270^\circ$, minutni pri $0^\circ$. Razlika $270^\circ$ je več kot $180^\circ$, zato je manjši kot $360^\circ - 270^\circ = 90^\circ$.« -/
theorem kviz_9_00 : urni 9 0 = 270 ∧ minutni 0 = 0 ∧ (270 : ℝ) > 180 ∧ kot 9 0 = 360 - 270 ∧ (360 - 270 : ℝ) = 90 := by
  norm_num [kot, razlika_formula, pravilo_urni, pravilo_minutni, abs_eq_max_neg, max_def, min_def]

/-- Kviz 2: ob 1.05 je minutni točno na enki (30°), urni pa 2,5° naprej.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#kviz-1-05-napacno
besedilo: »Minutni kazalec je točno na enki, urni pa se je v 5 minutah premaknil za $2{,}5^\circ$ naprej.« -/
theorem kviz_1_05_napacno : minutni 5 = urni 1 0 ∧ urni 1 5 - urni 1 0 = 2.5 := by
  rw [pravilo_urni, pravilo_urni, pravilo_minutni]; norm_num

/-- Kviz 2: 30° in 32,5°, kot 2,5°.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#kviz-1-05
besedilo: »Minutni kazalec je pri $30^\circ$, urni pri $30^\circ + 2{,}5^\circ = 32{,}5^\circ$. Kot je le $2{,}5^\circ$.« -/
theorem kviz_1_05 : minutni 5 = 30 ∧ urni 1 5 = 30 + 2.5 ∧ (30 + 2.5 : ℝ) = 32.5 ∧ kot 1 5 = 2.5 := by
  norm_num [kot, razlika_formula, pravilo_urni, pravilo_minutni, abs_eq_max_neg, max_def, min_def]

/-- Kviz 3: obema prištejemo 1, razlika se ohrani; razmerje (a > b > 0) se zmanjša, a ostane večje od 1.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#kviz-razlika
besedilo: »Vsako leto obema prišteješ $1$, zato se razlika ohrani. Razmerje pa se manjša proti $1$.« -/
theorem kviz_razlika (a b : ℝ) (hb : 0 < b) (hab : b < a) : (a + 1) - (b + 1) = a - b ∧
    (a + 1) / (b + 1) < a / b ∧ 1 < (a + 1) / (b + 1) ∧
    Filter.Tendsto (fun t : ℝ => (a + t) / (b + t)) Filter.atTop (nhds 1) := by
  refine ⟨by ring, ?_, ?_, (razmerje_proti_1 a b hb.le hab).1⟩
  · rw [div_lt_div_iff₀ (by linarith) hb]; nlinarith
  · rw [one_lt_div (by linarith)]; linarith

example := kviz_razlika 32 8 (by norm_num) (by norm_num)

/-- Kviz 4: 2026 ni deljivo s 4, zato ni prestopno.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#kviz-2026
besedilo: »Leto 2026 ni prestopno, ker 2026 ni deljivo s 4.« -/
theorem kviz_2026 : ¬ 4 ∣ 2026 ∧ ¬ Prestopno 2026 := by unfold Prestopno; decide

/-- Kviz 4: leto 2026 ima 365 = 52 · 7 + 1 dni; 365 dni pred petkom (4) je natanko četrtek (3).
trditev: MAT-TEK-OS/starosti-ure-in-koledar#kviz-novo-leto
besedilo: »Leto 2026 ima $365 = 52 \cdot 7 + 1$ dni, zato je pomik le 1 dan. Za nazaj: dan pred petkom je četrtek.« -/
theorem kviz_novo_leto : 365 = 52 * 7 + 1 ∧ (4 : Dan) - 1 = 3 ∧ ∀ d : Dan, d + (365 : ℕ) = 4 ↔ d = 3 := by decide

/-- Kviz 5: s štirimi živečimi bi bila vsota 80 − 20 = 60; 63 − 60 = 3 ni starost mlajšega otroka.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#kviz-80-20
besedilo: »Vzel si, da so pred 5 leti živeli vsi štirje: $80 - 20 = 60$, in razliko $63 - 60$ prebral kot starost.« -/
theorem kviz_80_20 : 80 - 20 = 60 ∧ 63 - 60 = 3 ∧
    ∀ x : Fin 4 → ℝ, ∑ i, x i = 80 → ∑ i, (x i - 5) = 60 := by
  refine ⟨rfl, rfl, fun x h => ?_⟩
  simp only [sum_sub_distrib, h, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]; norm_num

example := kviz_80_20.2.2 (fun _ => 20) (by norm_num)

/-- Kviz 5: vsota štirih starosti je 80, trije (m, o, s) so starejši od 5 let, vsota starosti pred 5 leti (nerojen šteje 0) je 63.
Potem mlajši takrat še ni bil rojen, trije so danes skupaj stari 63 + 15 = 78 in mlajši ima 80 − 78 = 2 leti.
trditev: MAT-TEK-OS/starosti-ure-in-koledar#kviz-mlajsi-otrok
besedilo: »Torej so takrat živeli le trije (starejši otrok je bil že rojen); danes so skupaj stari $63 + 15 = 78$ let. Mlajši otrok je star $80 - 78 = 2$ leti, kar je manj kot 5 in se ujema.« -/
theorem kviz_mlajsi_otrok (m o s x : ℝ) (hm : 5 < m) (ho : 5 < o) (hs : 5 < s) (h : m + o + s + x = 80)
    (h5 : max (m - 5) 0 + max (o - 5) 0 + max (s - 5) 0 + max (x - 5) 0 = 63) :
    x < 5 ∧ m + o + s = 63 + 15 ∧ (63 + 15 : ℝ) = 78 ∧ x = 80 - 78 ∧ (80 - 78 : ℝ) = 2 := by
  rw [max_eq_left (by linarith), max_eq_left (by linarith), max_eq_left (by linarith)] at h5
  rcases le_total (x - 5) 0 with hx | hx
  · rw [max_eq_right hx] at h5
    refine ⟨by linarith, by linarith, by norm_num, by linarith, by norm_num⟩
  · rw [max_eq_left hx] at h5; linarith

example := kviz_mlajsi_otrok 35 35 8 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [max_def])

end Evklid.Lekcije.MAT_TEK_OS.StarostiUreInKoledar
