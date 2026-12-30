/-
vir: content/lessons/KEM-OS-8/ph-lestvica.md
sha256: 1ec16c5d93b2b5a6a6affd5a208cd5e47f2e8c1ecb6898a0f5a3497eb4e05517
Model: raztopino opisuje množinska koncentracija oksonijevih ionov `c > 0` v mol/L (realno število; to je tudi mera za število ionov v
enaki prostornini). `pH c = -log₁₀ c` (definicija iz razdelka »Bolj natančno«). Raztopina je nevtralna, če ima toliko oksonijevih ionov kot
čista voda pri 25 °C (`c = 10⁻⁷`), kisla, če jih ima več, bazična, če jih ima manj; »bolj kisla« pomeni večji `c`. Pravila s pH < 7,
= 7, > 7 in z desetkratniki so iz tega izpeljana. Redčenje: prostornina `V` raztopine in `W` čiste vode dasta povprečje koncentracij
(dodatna disociacija vode je zanemarjena).
Ni v Leanu: pH vsakdanjih snovi, krvi, tal in rib, barve indikatorjev, natančnost merilnikov, jedkost, izrazi »rahlo«, »močno«, »zelo«
(opisne stopnje), zgodovina, simulacija, navodila za varnost.
-/
module

public import Mathlib

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_8.PhLestvica

/-- pH raztopine s koncentracijo oksonijevih ionov `c` (v mol/L). -/
noncomputable def pH (c : ℝ) : ℝ := -Real.logb 10 c

/-- Koncentracija oksonijevih ionov v čisti vodi pri 25 °C. -/
noncomputable def voda : ℝ := 10 ^ (-7 : ℤ)

/-- Kisla: več oksonijevih ionov kot v čisti vodi. -/
def Kisla (c : ℝ) : Prop := voda < c
/-- Nevtralna: toliko oksonijevih ionov kot v čisti vodi. -/
def Nevtralna (c : ℝ) : Prop := c = voda
/-- Bazična: manj oksonijevih ionov kot v čisti vodi. -/
def Bazicna (c : ℝ) : Prop := c < voda

/-- Koncentracija po dodatku prostornine `W` čiste vode k prostornini `V` raztopine. -/
noncomputable def razredcena (c V W : ℝ) : ℝ := (c * V + voda * W) / (V + W)

/-- Koncentracija čiste vode je pozitivna.
pomozno -/
theorem voda_poz : 0 < voda := by unfold voda; positivity

/-- pH desetiške potence.
pomozno -/
theorem pH_pot (n : ℤ) : pH ((10 : ℝ) ^ n) = -n := by
  unfold pH
  rw [← Real.rpow_intCast, Real.logb_rpow (by norm_num) (by norm_num)]

/-- pH potence z realnim eksponentom.
pomozno -/
theorem pH_rpot (x : ℝ) : pH ((10 : ℝ) ^ (-x)) = x := by
  unfold pH
  rw [Real.logb_rpow (by norm_num) (by norm_num), neg_neg]

/-- pH čiste vode.
pomozno -/
theorem pH_voda : pH voda = 7 := by unfold voda; rw [pH_pot]; norm_num

/-- Manjši pH pomeni večjo koncentracijo.
pomozno -/
theorem manjsi (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : pH a < pH b ↔ b < a := by
  unfold pH
  rw [neg_lt_neg_iff, Real.logb_lt_logb_iff (by norm_num) hb ha]

/-- Enak pH pomeni enako koncentracijo.
pomozno -/
theorem enak (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : pH a = pH b ↔ a = b := by
  have h1 := manjsi a b ha hb
  have h2 := manjsi b a hb ha
  constructor
  · intro h
    exact le_antisymm (not_lt.1 fun h' => absurd (h1.2 h') (by rw [h]; exact lt_irrefl _))
      (not_lt.1 fun h' => absurd (h2.2 h') (by rw [h]; exact lt_irrefl _))
  · rintro rfl; rfl

/-- pH je za `n` manjši natanko tedaj, ko je oksonijevih ionov `10ⁿ`-krat več.
pomozno -/
theorem koraki (a b : ℝ) (ha : 0 < a) (hb : 0 < b) (n : ℕ) : pH a = pH b - n ↔ a = 10 ^ n * b := by
  have h : pH (10 ^ n * b) = pH b - n := by
    unfold pH
    rw [Real.logb_mul (by positivity) hb.ne', Real.logb_pow, Real.logb_self_eq_one (by norm_num)]
    ring
  rw [← h, enak a _ ha (by positivity)]

/-- Vrsta raztopine iz pH.
pomozno -/
theorem vrsta (c : ℝ) (hc : 0 < c) : (pH c < 7 ↔ Kisla c) ∧ (pH c = 7 ↔ Nevtralna c) ∧ (7 < pH c ↔ Bazicna c) := by
  rw [← pH_voda]
  exact ⟨manjsi c voda hc voda_poz, enak c voda hc voda_poz, manjsi voda c voda_poz hc⟩

/-- Število 0,0000001 je 10⁻⁷ (enica na sedmem mestu za vejico), zato je njegov pH 7.
trditev: KEM-OS-8/ph-lestvica#sorensen
besedilo: »Namesto dolgega decimalnega števila je zapisal kar $7$, ker enica v $0{,}0000001$ stoji na sedmem mestu za vejico.« -/
theorem sorensen : (0.0000001 : ℝ) = 1 / 10 ^ 7 ∧ pH 0.0000001 = 7 := by
  refine ⟨by norm_num, ?_⟩
  rw [← pH_voda]; congr 1; norm_num [voda]

/-- pH < 7 natanko pri kislih raztopinah.
trditev: KEM-OS-8/ph-lestvica#kisla
besedilo: »$\mathrm{pH} < 7$: raztopina je **kisla**,« -/
theorem kisla (c : ℝ) (hc : 0 < c) : pH c < 7 ↔ Kisla c := (vrsta c hc).1

example := kisla 1 one_pos

/-- pH = 7 natanko pri nevtralnih raztopinah, npr. pri čisti vodi.
trditev: KEM-OS-8/ph-lestvica#nevtralna
besedilo: »$\mathrm{pH} = 7$: raztopina je **nevtralna** (npr. čista voda),« -/
theorem nevtralna (c : ℝ) (hc : 0 < c) : (pH c = 7 ↔ Nevtralna c) ∧ pH voda = 7 := ⟨(vrsta c hc).2.1, pH_voda⟩

example := nevtralna 1 one_pos

/-- pH > 7 natanko pri bazičnih raztopinah.
trditev: KEM-OS-8/ph-lestvica#bazicna
besedilo: »$\mathrm{pH} > 7$: raztopina je **bazična** (alkalna).« -/
theorem bazicna (c : ℝ) (hc : 0 < c) : 7 < pH c ↔ Bazicna c := (vrsta c hc).2.2

example := bazicna 1 one_pos

/-- Manjši pH pomeni več oksonijevih ionov (bolj kislo), večji manj (bolj bazično).
trditev: KEM-OS-8/ph-lestvica#smer
besedilo: »Manjši ko je pH, bolj je raztopina kisla. Večji ko je pH, bolj je bazična.« -/
theorem smer (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : (pH a < pH b ↔ b < a) ∧ (pH b < pH a ↔ a < b) :=
  ⟨manjsi a b ha hb, manjsi b a hb ha⟩

example := smer 1 2 one_pos two_pos

/-- Raztopina s pH 0 je kisla in ima več oksonijevih ionov kot vsaka raztopina z večjim pH na lestvici; ionov v njej ni nič.
trditev: KEM-OS-8/ph-lestvica#nicla
besedilo: »Ravno nasprotno: $\mathrm{pH} = 0$ je zelo kisla raztopina. Število $0$ ne pomeni »nič«, ampak skrajni levi konec lestvice, kjer je kislost največja.« -/
theorem nicla (c : ℝ) (hc : 0 < c) (h : pH c = 0) : Kisla c ∧ c ≠ 0 ∧ c = 1 ∧ ∀ d, 0 < d → 0 < pH d → d < c := by
  have h1 : pH 1 = 0 := by simp [pH]
  refine ⟨(vrsta c hc).1.1 (by rw [h]; norm_num), hc.ne', (enak c 1 hc one_pos).1 (by rw [h, h1]), fun d hd hp => ?_⟩
  exact (manjsi c d hc hd).1 (by rw [h]; exact hp)

example := nicla 1 one_pos (by simp [pH])

/-- pH se zmanjša za 1 natanko tedaj, ko je oksonijevih ionov desetkrat več.
trditev: KEM-OS-8/ph-lestvica#logaritemska
besedilo: »Lestvica je **logaritemska**: ko se pH zmanjša za $1$, je oksonijevih ionov desetkrat več.« -/
theorem logaritemska (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : pH a = pH b - 1 ↔ a = 10 * b := by
  simpa using koraki a b ha hb 1

example := logaritemska 10 1 (by norm_num) one_pos

/-- Tabela: pri pH 6, 5, 4 in 3 je oksonijevih ionov 10-, 100-, 1000- in 10 000-krat toliko kot pri pH 7.
trditev: KEM-OS-8/ph-lestvica#tabela-krat
besedilo: »| $3$ | močno kislo | $10\,000$-krat več |« -/
theorem tabela_krat (c : ℝ) (hc : 0 < c) : (pH c = 6 ↔ c = 10 * voda) ∧ (pH c = 5 ↔ c = 100 * voda) ∧
    (pH c = 4 ↔ c = 1000 * voda) ∧ (pH c = 3 ↔ c = 10000 * voda) := by
  have h := fun n => koraki c voda hc voda_poz n
  rw [pH_voda] at h
  have h1 := h 1; have h2 := h 2; have h3 := h 3; have h4 := h 4
  norm_num at h1 h2 h3 h4
  exact ⟨h1, h2, h3, h4⟩

example := tabela_krat 1 one_pos

/-- pH 3 proti pH 4 in pH 5: desetkrat in stokrat več ionov; korak navzgor pomeni desetkrat manj ionov.
trditev: KEM-OS-8/ph-lestvica#tri-stiri-pet
besedilo: »Raztopina s $\mathrm{pH} = 3$ je torej desetkrat bolj kisla kot raztopina s $\mathrm{pH} = 4$ in stokrat bolj kisla kot raztopina s $\mathrm{pH} = 5$. Na bazični strani velja enako v nasprotno smer: vsak korak navzgor pomeni desetkrat manj oksonijevih ionov.« -/
theorem tri_stiri_pet (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (h3 : pH a = 3) (h4 : pH b = 4) (h5 : pH c = 5) :
    a = 10 * b ∧ a = 100 * c ∧ ∀ x y : ℝ, 0 < x → 0 < y → (pH y = pH x + 1 ↔ y = x / 10) := by
  refine ⟨by simpa using (koraki a b ha hb 1).1 (by rw [h3, h4]; norm_num), ?_, fun x y hx hy => ?_⟩
  · have := (koraki a c ha hc 2).1 (by rw [h3, h5]; norm_num)
    rw [this]; norm_num
  · have := logaritemska x y hx hy
    constructor
    · intro h; have := this.1 (by linarith); linarith
    · intro h; have := this.2 (by linarith); linarith

example := (tri_stiri_pet (10 ^ (-3 : ℤ)) (10 ^ (-4 : ℤ)) (10 ^ (-5 : ℤ)) (by positivity) (by positivity) (by positivity)
  (by rw [pH_pot]; norm_num) (by rw [pH_pot]; norm_num) (by rw [pH_pot]; norm_num)).2.2 10 1 (by norm_num) (by norm_num)

/-- Od pH 3 do pH 5: eksponent −3 se spremeni v −5, ionov je stokrat manj.
trditev: KEM-OS-8/ph-lestvica#eksponent
besedilo: »Ker je $10^{-3} = 0{,}001$ in $10^{-5} = 0{,}00001$, to pomeni stokrat manj ionov.« -/
theorem eksponent : pH ((10 : ℝ) ^ (-3 : ℤ)) = 3 ∧ pH ((10 : ℝ) ^ (-5 : ℤ)) = 5 ∧ (10 : ℝ) ^ (-3 : ℤ) = 0.001 ∧
    (10 : ℝ) ^ (-5 : ℤ) = 0.00001 ∧ (10 : ℝ) ^ (-5 : ℤ) = (10 : ℝ) ^ (-3 : ℤ) / 100 := by
  rw [pH_pot, pH_pot]; norm_num

/-- Redčenje kisle raztopine s čisto vodo: ionov je manj kot prej, a več kot v čisti vodi, zato pH naraste in ostane pod 7.
pomozno -/
theorem redcenje (c V W : ℝ) (hV : 0 < V) (hW : 0 < W) (hk : Kisla c) :
    voda < razredcena c V W ∧ razredcena c V W < c ∧ pH c < pH (razredcena c V W) ∧ pH (razredcena c V W) < 7 := by
  have hv := voda_poz
  unfold Kisla at hk
  have h1 : voda < razredcena c V W := by
    unfold razredcena; rw [lt_div_iff₀ (by positivity)]; nlinarith
  have h2 : razredcena c V W < c := by
    unfold razredcena; rw [div_lt_iff₀ (by positivity)]; nlinarith
  exact ⟨h1, h2, (manjsi _ _ (hv.trans hk) (hv.trans h1)).2 h2, (vrsta _ (hv.trans h1)).1.2 h1⟩

/-- pH kisline in razredčene raztopine po dodatku poljubno veliko vode: pri dovolj vode je pH poljubno blizu 7.
pomozno -/
theorem redcenje_meja (c V : ℝ) (hV : 0 < V) :
    Filter.Tendsto (fun W => pH (razredcena c V W)) Filter.atTop (nhds 7) := by
  have h : Filter.Tendsto (fun W => razredcena c V W) Filter.atTop (nhds voda) := by
    have h1 : Filter.Tendsto (fun W : ℝ => (c - voda) * V / (V + W)) Filter.atTop (nhds 0) :=
      Filter.Tendsto.const_div_atTop (Filter.tendsto_atTop_add_const_left _ _ Filter.tendsto_id) _
    have h2 : Filter.Tendsto (fun W : ℝ => voda + (c - voda) * V / (V + W)) Filter.atTop (nhds voda) := by
      simpa using h1.const_add voda
    refine h2.congr' ?_
    filter_upwards [Filter.eventually_gt_atTop 0] with W hW
    have : V + W ≠ 0 := by positivity
    unfold razredcena; field_simp; ring
  have h3 : ContinuousAt pH voda := by
    unfold pH Real.logb
    exact ((Real.continuousAt_log voda_poz.ne').div_const _).neg
  have := h3.tendsto.comp h
  rwa [pH_voda] at this

/-- Razredčeni limonin sok (pH 2): pH naraste, se pri veliko vode približuje 7, a 7 ne preseže; raztopina ne postane bazična.
trditev: KEM-OS-8/ph-lestvica#limona-redcenje
besedilo: »pH se zviša, ker je oksonijevih ionov v enaki prostornini manj. Približuje se $7$, a $7$ ne preseže: z dodajanjem vode iz kisle raztopine ne nastane bazična.« -/
theorem limona_redcenje (c V : ℝ) (hc : 0 < c) (hV : 0 < V) (h : pH c = 2) :
    (∀ W, 0 < W → razredcena c V W < c ∧ 2 < pH (razredcena c V W) ∧ pH (razredcena c V W) < 7 ∧ ¬ Bazicna (razredcena c V W)) ∧
      Filter.Tendsto (fun W => pH (razredcena c V W)) Filter.atTop (nhds 7) := by
  refine ⟨fun W hW => ?_, redcenje_meja c V hV⟩
  obtain ⟨h1, h2, h3, h4⟩ := redcenje c V W hV hW ((vrsta c hc).1.1 (by rw [h]; norm_num))
  exact ⟨h2, by rw [← h]; exact h3, h4, not_lt.2 h1.le⟩

example := (limona_redcenje (10 ^ (-2 : ℤ)) 1 (by positivity) one_pos (by rw [pH_pot]; norm_num)).1 5 (by norm_num)

/-- Pravilo iz primera 1: vrsta iz primerjave s 7, manjši pH pomeni bolj kislo.
trditev: KEM-OS-8/ph-lestvica#pravilo
besedilo: »$\mathrm{pH} < 7$: kislo; $\mathrm{pH} = 7$: nevtralno; $\mathrm{pH} > 7$: bazično. Manjši pH pomeni bolj kislo.« -/
theorem pravilo (c d : ℝ) (hc : 0 < c) (hd : 0 < d) : (pH c < 7 ↔ Kisla c) ∧ (pH c = 7 ↔ Nevtralna c) ∧
    (7 < pH c ↔ Bazicna c) ∧ (pH c < pH d ↔ d < c) :=
  ⟨(vrsta c hc).1, (vrsta c hc).2.1, (vrsta c hc).2.2, manjsi c d hc hd⟩

example := pravilo 1 2 one_pos two_pos

/-- Primer 1: vrstni red pH je obraten vrstnemu redu koncentracij.
trditev: KEM-OS-8/ph-lestvica#primer1-red
besedilo: »Vrednosti uredimo od najmanjše do največje, ker manjši pH pomeni bolj kislo: $3{,}5 < 5{,}5 < 7{,}8$.« -/
theorem primer1_red (s m i : ℝ) (hs : 0 < s) (hm : 0 < m) (hi : 0 < i) (h1 : pH s = 3.5) (h2 : pH m = 5.5) (h3 : pH i = 7.8) :
    (3.5 : ℝ) < 5.5 ∧ (5.5 : ℝ) < 7.8 ∧ m < s ∧ i < m := by
  refine ⟨by norm_num, by norm_num, (manjsi s m hs hm).1 ?_, (manjsi m i hm hi).1 ?_⟩
  · rw [h1, h2]; norm_num
  · rw [h2, h3]; norm_num

example := primer1_red (10 ^ (-(3.5 : ℝ))) (10 ^ (-(5.5 : ℝ))) (10 ^ (-(7.8 : ℝ))) (by positivity) (by positivity)
  (by positivity) (pH_rpot _) (pH_rpot _) (pH_rpot _)

/-- Primer 1: sok s pH 3,5 je kisel.
trditev: KEM-OS-8/ph-lestvica#primer1-sok
besedilo: »Pomarančni sok: $3{,}5 < 7$, zato je **kisel**.« -/
theorem primer1_sok (c : ℝ) (hc : 0 < c) (h : pH c = 3.5) : (3.5 : ℝ) < 7 ∧ Kisla c :=
  ⟨by norm_num, (vrsta c hc).1.1 (by rw [h]; norm_num)⟩

example := primer1_sok (10 ^ (-(3.5 : ℝ))) (by positivity) (pH_rpot _)

/-- Primer 1: mineralna voda s pH 5,5 je kisla (manj kot sok).
trditev: KEM-OS-8/ph-lestvica#primer1-mineralna
besedilo: »Mineralna voda: $5{,}5 < 7$, zato je **rahlo kisla**.« -/
theorem primer1_mineralna (c : ℝ) (hc : 0 < c) (h : pH c = 5.5) : (5.5 : ℝ) < 7 ∧ Kisla c :=
  ⟨by norm_num, (vrsta c hc).1.1 (by rw [h]; norm_num)⟩

example := primer1_mineralna (10 ^ (-(5.5 : ℝ))) (by positivity) (pH_rpot _)

/-- Primer 1: voda iz izvira s pH 7,8 je bazična.
trditev: KEM-OS-8/ph-lestvica#primer1-izvir
besedilo: »Voda iz izvira: $7{,}8 > 7$, zato je **rahlo bazična**.« -/
theorem primer1_izvir (c : ℝ) (hc : 0 < c) (h : pH c = 7.8) : (7 : ℝ) < 7.8 ∧ Bazicna c :=
  ⟨by norm_num, (vrsta c hc).2.2.1 (by rw [h]; norm_num)⟩

example := primer1_izvir (10 ^ (-(7.8 : ℝ))) (by positivity) (pH_rpot _)

/-- Pravilo iz primera 2: nižji pH je bolj kislo, enota pH pomeni faktor 10.
trditev: KEM-OS-8/ph-lestvica#enota
besedilo: »Nižji pH pomeni bolj kislo. Vsaka enota pH pomeni $10$-krat več oksonijevih ionov.« -/
theorem enota (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : (pH a < pH b ↔ b < a) ∧ (pH a = pH b - 1 ↔ a = 10 * b) :=
  ⟨manjsi a b ha hb, logaritemska a b ha hb⟩

example := enota 1 2 one_pos two_pos

/-- Primer 2: razlika pH obeh njiv sta dve enoti.
trditev: KEM-OS-8/ph-lestvica#primer2-razlika
besedilo: »Razlika pH je $7 - 5 = 2$ enoti.« -/
theorem primer2_razlika (a b : ℝ) (h1 : pH a = 5) (h2 : pH b = 7) : pH b - pH a = 7 - 5 ∧ pH b - pH a = 2 := by
  rw [h1, h2]; norm_num

example := primer2_razlika (10 ^ (-5 : ℤ)) (10 ^ (-7 : ℤ)) (by rw [pH_pot]; norm_num) (by rw [pH_pot]; norm_num)

/-- Primer 2: dve enoti dasta faktor 10 · 10 = 100.
trditev: KEM-OS-8/ph-lestvica#primer2-faktor
besedilo: »Vsaka enota pomeni faktor $10$, zato je razlika $10 \cdot 10 = 100$.« -/
theorem primer2_faktor (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : (pH a = pH b - 2 ↔ a / b = 10 * 10) ∧ (10 * 10 : ℝ) = 100 := by
  refine ⟨?_, by norm_num⟩
  have := koraki a b ha hb 2
  rw [div_eq_iff hb.ne']
  norm_num at this ⊢; exact this

example := primer2_faktor 1 2 one_pos two_pos

/-- Primer 2, odgovor: tla s pH 5 so bolj kisla in imajo stokrat več ionov kot tla s pH 7.
trditev: KEM-OS-8/ph-lestvica#primer2-odgovor
besedilo: »Odgovor: tla na prvi njivi so bolj kisla; oksonijevih ionov je v njih stokrat več kot na drugi.« -/
theorem primer2_odgovor (a b : ℝ) (ha : 0 < a) (hb : 0 < b) (h1 : pH a = 5) (h2 : pH b = 7) : b < a ∧ a = 100 * b := by
  refine ⟨(manjsi a b ha hb).1 (by rw [h1, h2]; norm_num), ?_⟩
  rw [(koraki a b ha hb 2).1 (by rw [h1, h2]; norm_num)]; norm_num

example := primer2_odgovor (10 ^ (-5 : ℤ)) (10 ^ (-7 : ℤ)) (by positivity) (by positivity) (by rw [pH_pot]; norm_num)
  (by rw [pH_pot]; norm_num)

/-- Pravilo iz primera 3: 10-krat več ionov zniža pH za 1, 100-krat več za 2.
trditev: KEM-OS-8/ph-lestvica#primer3-pravilo
besedilo: »$10$-krat več oksonijevih ionov $\rightarrow$ pH se zniža za $1$. $100$-krat več $\rightarrow$ pH se zniža za $2$.« -/
theorem primer3_pravilo (c : ℝ) (hc : 0 < c) : pH (10 * c) = pH c - 1 ∧ pH (100 * c) = pH c - 2 := by
  constructor
  · exact (logaritemska _ c (by positivity) hc).2 rfl
  · have := (koraki (100 * c) c (by positivity) hc 2).2 (by norm_num)
    simpa using this

example := primer3_pravilo 1 one_pos

/-- Primer 3: več ionov pomeni nižji pH.
trditev: KEM-OS-8/ph-lestvica#primer3-smer
besedilo: »Več oksonijevih ionov pomeni bolj kislo, zato se pH zniža.« -/
theorem primer3_smer (a b : ℝ) (ha : 0 < a) (h : a < b) : pH b < pH a := (manjsi b a (ha.trans h) ha).2 h

example := primer3_smer 1 2 one_pos (by norm_num)

/-- Primer 3: jezero s pH 6 ima pri desetkrat več ionih pH 5.
trditev: KEM-OS-8/ph-lestvica#primer3-deset
besedilo: »Desetkrat več ionov je en korak lestvice: $6 - 1 = 5$. Jezero ima zdaj $\mathrm{pH} = 5$« -/
theorem primer3_deset (c : ℝ) (hc : 0 < c) (h : pH c = 6) : pH (10 * c) = 6 - 1 ∧ pH (10 * c) = 5 := by
  rw [(primer3_pravilo c hc).1, h]; norm_num

example := primer3_deset (10 ^ (-6 : ℤ)) (by positivity) (by rw [pH_pot]; norm_num)

/-- Primer 3: stokrat več ionov sta dva koraka, nov pH je 4.
trditev: KEM-OS-8/ph-lestvica#primer3-sto
besedilo: »$100 = 10 \cdot 10$, to sta dva koraka. Nov pH je $6 - 2 = 4$.« -/
theorem primer3_sto (c : ℝ) (hc : 0 < c) (h : pH c = 6) : (100 : ℝ) = 10 * 10 ∧ pH (10 * (10 * c)) = 6 - 2 ∧ pH (100 * c) = 4 := by
  have h1 : 10 * (10 * c) = 100 * c := by ring
  rw [h1, (primer3_pravilo c hc).2, h]; norm_num

example := primer3_sto (10 ^ (-6 : ℤ)) (by positivity) (by rw [pH_pot]; norm_num)

/-- Napaka »večje število, več kisline«: raztopina s pH 10 je manj kisla od tiste s pH 3; pravilo je obratno.
trditev: KEM-OS-8/ph-lestvica#napaka-smer
besedilo: »Popravek: manjši pH pomeni bolj kislo, večji pH bolj bazično.« -/
theorem napaka_smer (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : (pH a < pH b ↔ b < a) ∧ (pH a = 10 → pH b = 3 → a < b) :=
  ⟨manjsi a b ha hb, fun h1 h2 => (manjsi b a hb ha).1 (by rw [h1, h2]; norm_num)⟩

example := (napaka_smer (10 ^ (-10 : ℤ)) (10 ^ (-3 : ℤ)) (by positivity) (by positivity)).2 (by rw [pH_pot]; norm_num)
  (by rw [pH_pot]; norm_num)

/-- Napaka »linearno razmišljanje«: med pH 2 in pH 4 je razmerje ionov 10 · 10 = 100 in ne 2.
trditev: KEM-OS-8/ph-lestvica#napaka-linearno
besedilo: »Vsaka enota pomeni faktor $10$. Popravek: dve enoti sta $10 \cdot 10 = 100$-krat.« -/
theorem napaka_linearno (a b : ℝ) (ha : 0 < a) (hb : 0 < b) (h1 : pH a = 2) (h2 : pH b = 4) :
    a / b = 10 * 10 ∧ (10 * 10 : ℝ) = 100 ∧ a ≠ 2 * b := by
  have h := (primer2_faktor a b ha hb).1.1 (by rw [h1, h2]; norm_num)
  refine ⟨h, by norm_num, fun h3 => ?_⟩
  rw [h3, mul_div_assoc, div_self hb.ne'] at h
  norm_num at h

example := napaka_linearno (10 ^ (-2 : ℤ)) (10 ^ (-4 : ℤ)) (by positivity) (by positivity) (by rw [pH_pot]; norm_num)
  (by rw [pH_pot]; norm_num)

/-- Napaka »z dovolj vode kislina postane bazična«: pri nobeni količini vode se to ne zgodi.
trditev: KEM-OS-8/ph-lestvica#napaka-redcenje
besedilo: »Razredčenje pH le približa $7$. Popravek: iz kisle raztopine bazično dobiš šele z dodatkom baze.« -/
theorem napaka_redcenje (c V W : ℝ) (hV : 0 < V) (hW : 0 < W) (hk : Kisla c) :
    pH c < pH (razredcena c V W) ∧ pH (razredcena c V W) < 7 ∧ ¬ Bazicna (razredcena c V W) := by
  obtain ⟨h1, h2, h3, h4⟩ := redcenje c V W hV hW hk
  exact ⟨h3, h4, not_lt.2 h1.le⟩

example := napaka_redcenje 1 1 1 one_pos one_pos (by norm_num [Kisla, voda])

/-- Povzetek: vrsta raztopine in smer lestvice.
trditev: KEM-OS-8/ph-lestvica#povzetek-vrsta
besedilo: »$\mathrm{pH} < 7$ kislo, $\mathrm{pH} = 7$ nevtralno, $\mathrm{pH} > 7$ bazično. Nižji pH pomeni bolj kislo.« -/
theorem povzetek_vrsta (c d : ℝ) (hc : 0 < c) (hd : 0 < d) : (pH c < 7 ↔ Kisla c) ∧ (pH c = 7 ↔ Nevtralna c) ∧
    (7 < pH c ↔ Bazicna c) ∧ (pH c < pH d ↔ d < c) := pravilo c d hc hd

example := povzetek_vrsta 1 2 one_pos two_pos

/-- Povzetek: sprememba pH za 1 je desetkratna, za 2 stokratna sprememba števila ionov.
trditev: KEM-OS-8/ph-lestvica#povzetek-sprememba
besedilo: »Sprememba pH za $1$ pomeni desetkratno spremembo števila oksonijevih ionov $\mathrm{H_3O^+}$ v enaki prostornini; za $2$ stokratno.« -/
theorem povzetek_sprememba (a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    (pH a = pH b - 1 ↔ a = 10 * b) ∧ (pH a = pH b - 2 ↔ a = 100 * b) := by
  refine ⟨logaritemska a b ha hb, ?_⟩
  have := koraki a b ha hb 2
  norm_num at this; exact this

example := povzetek_sprememba 1 2 one_pos two_pos

/-- Raztopina X s pH 1 je kisla.
trditev: KEM-OS-8/ph-lestvica#tabela-x
besedilo: »| X | $1$ | $1 < 7$ | zelo kisla |« -/
theorem tabela_x (c : ℝ) (hc : 0 < c) (h : pH c = 1) : (1 : ℝ) < 7 ∧ Kisla c :=
  ⟨by norm_num, (vrsta c hc).1.1 (by rw [h]; norm_num)⟩

example := tabela_x (10 ^ (-1 : ℤ)) (by positivity) (by rw [pH_pot]; norm_num)

/-- Raztopina Y s pH 6 je kisla.
trditev: KEM-OS-8/ph-lestvica#tabela-y
besedilo: »| Y | $6$ | $6 < 7$ | rahlo kisla |« -/
theorem tabela_y (c : ℝ) (hc : 0 < c) (h : pH c = 6) : (6 : ℝ) < 7 ∧ Kisla c :=
  ⟨by norm_num, (vrsta c hc).1.1 (by rw [h]; norm_num)⟩

example := tabela_y (10 ^ (-6 : ℤ)) (by positivity) (by rw [pH_pot]; norm_num)

/-- Raztopina Z s pH 7 je nevtralna.
trditev: KEM-OS-8/ph-lestvica#tabela-z
besedilo: »| Z | $7$ | $7 = 7$ | nevtralna |« -/
theorem tabela_z (c : ℝ) (hc : 0 < c) (h : pH c = 7) : Nevtralna c := (vrsta c hc).2.1.1 h

example := tabela_z voda voda_poz pH_voda

/-- Raztopina W s pH 13 je bazična.
trditev: KEM-OS-8/ph-lestvica#tabela-w
besedilo: »| W | $13$ | $13 > 7$ | zelo bazična |« -/
theorem tabela_w (c : ℝ) (hc : 0 < c) (h : pH c = 13) : (7 : ℝ) < 13 ∧ Bazicna c :=
  ⟨by norm_num, (vrsta c hc).2.2.1 (by rw [h]; norm_num)⟩

example := tabela_w (10 ^ (-13 : ℤ)) (by positivity) (by rw [pH_pot]; norm_num)

/-- Razlika pH med X in Y je 5 enot.
trditev: KEM-OS-8/ph-lestvica#xy-razlika
besedilo: »Razlika: $6 - 1 = 5$ enot pH.« -/
theorem xy_razlika (x y : ℝ) (h1 : pH x = 1) (h2 : pH y = 6) : pH y - pH x = 6 - 1 ∧ pH y - pH x = 5 := by
  rw [h1, h2]; norm_num

example := xy_razlika (10 ^ (-1 : ℤ)) (10 ^ (-6 : ℤ)) (by rw [pH_pot]; norm_num) (by rw [pH_pot]; norm_num)

/-- Pet enot pH je pet faktorjev 10, skupaj 100 000.
trditev: KEM-OS-8/ph-lestvica#xy-faktor
besedilo: »Vsaka enota pomeni faktor $10$, torej $10 \cdot 10 \cdot 10 \cdot 10 \cdot 10 = 100\,000$.« -/
theorem xy_faktor (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : (pH a = pH b - 5 ↔ a = 10 * 10 * 10 * 10 * 10 * b) ∧
    (10 * 10 * 10 * 10 * 10 : ℝ) = 100000 := by
  refine ⟨?_, by norm_num⟩
  have := koraki a b ha hb 5
  norm_num at this ⊢; exact this

example := xy_faktor 1 2 one_pos two_pos

/-- Raztopina X (pH 1) ima 100 000-krat več oksonijevih ionov kot Y (pH 6).
trditev: KEM-OS-8/ph-lestvica#xy-razmerje
besedilo: »Raztopina X ima $100\,000$-krat več oksonijevih ionov kot Y.« -/
theorem xy_razmerje (x y : ℝ) (hx : 0 < x) (hy : 0 < y) (h1 : pH x = 1) (h2 : pH y = 6) : x = 100000 * y := by
  rw [(xy_faktor x y hx hy).1.1 (by rw [h1, h2]; norm_num)]; norm_num

example := xy_razmerje (10 ^ (-1 : ℤ)) (10 ^ (-6 : ℤ)) (by positivity) (by positivity) (by rw [pH_pot]; norm_num)
  (by rw [pH_pot]; norm_num)

/-- Čista voda: c = 10⁻⁷ mol/L natanko tedaj, ko je pH = 7.
trditev: KEM-OS-8/ph-lestvica#cista-voda
besedilo: »Za čisto vodo pri $25\,^\circ\mathrm{C}$ je $c(\mathrm{H_3O^+}) = 10^{-7}\,\mathrm{mol/L}$, zato je $\mathrm{pH} = 7$.« -/
theorem cista_voda (c : ℝ) (hc : 0 < c) : c = 10 ^ (-7 : ℤ) ↔ pH c = 7 := (vrsta c hc).2.1.symm

example := cista_voda 1 one_pos

/-- Iz koncentracij 10⁻³ in 10⁻⁵ dobimo pH 3 in 5; razmerje koncentracij je 100.
trditev: KEM-OS-8/ph-lestvica#bolj-natancno
besedilo: »Če je $c(\mathrm{H_3O^+}) = 10^{-3}\,\mathrm{mol/L}$, je $\mathrm{pH} = 3$. Če pa je $c(\mathrm{H_3O^+}) = 10^{-5}\,\mathrm{mol/L}$, je $\mathrm{pH} = 5$. Razmerje koncentracij je $\dfrac{10^{-3}}{10^{-5}} = 100$, kar potrdi stokratno razliko.« -/
theorem bolj_natancno (a b : ℝ) (h1 : a = 10 ^ (-3 : ℤ)) (h2 : b = 10 ^ (-5 : ℤ)) :
    pH a = 3 ∧ pH b = 5 ∧ (10 : ℝ) ^ (-3 : ℤ) / 10 ^ (-5 : ℤ) = 100 ∧ a = 100 * b := by
  rw [h1, h2, pH_pot, pH_pot]; norm_num

example := bolj_natancno _ _ rfl rfl

/-- En korak na lestvici pomeni desetkratno spremembo koncentracije (v obe smeri).
trditev: KEM-OS-8/ph-lestvica#opomba-korak
besedilo: »en korak na lestvici pomeni desetkratno spremembo koncentracije.« -/
theorem opomba_korak (a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    (pH a = pH b - 1 ↔ a = 10 * b) ∧ (pH a = pH b + 1 ↔ a = b / 10) := by
  refine ⟨logaritemska a b ha hb, ?_⟩
  have := logaritemska b a hb ha
  constructor
  · intro h; have := this.1 (by linarith); linarith
  · intro h; have := this.2 (by linarith); linarith

example := opomba_korak 1 2 one_pos two_pos

/-- Kviz 1: raztopina s pH 2 je med štirimi najbolj kisla, raztopine s pH 4,5 in 6 pa so tudi kisle.
trditev: KEM-OS-8/ph-lestvica#kviz1-dva
besedilo: »$2$ je res najbolj kisla vrednost, a je še vedno kisla, tako kot $4{,}5$ in $6$.« -/
theorem kviz1_dva (a b c d : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) (h1 : pH a = 2) (h2 : pH b = 6)
    (h3 : pH c = 8) (h4 : pH d = 4.5) : b < a ∧ c < a ∧ d < a ∧ Kisla a ∧ Kisla b ∧ Kisla d := by
  refine ⟨(manjsi a b ha hb).1 ?_, (manjsi a c ha hc).1 ?_, (manjsi a d ha hd).1 ?_, (vrsta a ha).1.1 ?_, (vrsta b hb).1.1 ?_,
    (vrsta d hd).1.1 ?_⟩ <;> simp only [h1, h2, h3, h4] <;> norm_num

example := kviz1_dva (10 ^ (-(2 : ℝ))) (10 ^ (-(6 : ℝ))) (10 ^ (-(8 : ℝ))) (10 ^ (-(4.5 : ℝ))) (by positivity) (by positivity)
  (by positivity) (by positivity) (pH_rpot _) (pH_rpot _) (pH_rpot _) (pH_rpot _)

/-- Kviz 1: pH 6 je pod 7, zato je raztopina kisla.
trditev: KEM-OS-8/ph-lestvica#kviz1-sest
besedilo: »$6$ je blizu $7$, a je še pod $7$, torej kisla« -/
theorem kviz1_sest (c : ℝ) (hc : 0 < c) (h : pH c = 6) : (6 : ℝ) < 7 ∧ Kisla c := tabela_y c hc h

example := kviz1_sest (10 ^ (-6 : ℤ)) (by positivity) (by rw [pH_pot]; norm_num)

/-- Kviz 1: pH 4,5 je pod 7, zato je raztopina kisla.
trditev: KEM-OS-8/ph-lestvica#kviz1-necela
besedilo: »$4{,}5 < 7$, torej je kisla.« -/
theorem kviz1_necela (c : ℝ) (hc : 0 < c) (h : pH c = 4.5) : (4.5 : ℝ) < 7 ∧ Kisla c :=
  ⟨by norm_num, (vrsta c hc).1.1 (by rw [h]; norm_num)⟩

example := kviz1_necela (10 ^ (-(4.5 : ℝ))) (by positivity) (pH_rpot _)

/-- Kviz 1: med vrednostmi 2; 4,5; 6; 8 je bazična natanko 8, ostale so kisle.
trditev: KEM-OS-8/ph-lestvica#kviz1
besedilo: »Vrednosti $2$; $4{,}5$ in $6$ so pod $7$, torej kisle. Le $8$ je nad $7$, zato je bazična.« -/
theorem kviz1 (c : ℝ) (hc : 0 < c) : (pH c = 2 ∨ pH c = 4.5 ∨ pH c = 6 → Kisla c) ∧ (pH c = 8 → Bazicna c) := by
  refine ⟨?_, fun h => (vrsta c hc).2.2.1 (by rw [h]; norm_num)⟩
  rintro (h | h | h) <;> exact (vrsta c hc).1.1 (by rw [h]; norm_num)

example := (kviz1 (10 ^ (-(8 : ℝ))) (by positivity)).2 (pH_rpot _)

/-- Kviz 2, napačni odgovor 30: trije koraki so 10 · 10 · 10, ne 10 · 3.
trditev: KEM-OS-8/ph-lestvica#kviz2-trideset
besedilo: »Tu je faktor $10$ pomnožen s $3$. Trije koraki so $10 \cdot 10 \cdot 10$.« -/
theorem kviz2_trideset (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : (pH a = pH b - 3 ↔ a = 10 * 10 * 10 * b) ∧ (10 * 3 : ℝ) = 30 ∧
    (10 * 10 * 10 : ℝ) ≠ 30 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  have := koraki a b ha hb 3
  norm_num at this ⊢; exact this

example := kviz2_trideset 1 2 one_pos two_pos

/-- Kviz 2: pH 2 in pH 5 se razlikujeta za 3 enote, v A je 1000-krat več ionov.
trditev: KEM-OS-8/ph-lestvica#kviz2
besedilo: »Razlika je $5 - 2 = 3$ enote, zato $10 \cdot 10 \cdot 10 = 1000$-krat več oksonijevih ionov v A.« -/
theorem kviz2 (a b : ℝ) (ha : 0 < a) (hb : 0 < b) (h1 : pH a = 2) (h2 : pH b = 5) :
    pH b - pH a = 5 - 2 ∧ (5 - 2 : ℝ) = 3 ∧ (10 * 10 * 10 : ℝ) = 1000 ∧ a = 1000 * b := by
  have h := (kviz2_trideset a b ha hb).1.1 (by rw [h1, h2]; norm_num)
  refine ⟨by rw [h1, h2], by norm_num, by norm_num, by rw [h]; norm_num⟩

example := kviz2 (10 ^ (-2 : ℤ)) (10 ^ (-5 : ℤ)) (by positivity) (by positivity) (by rw [pH_pot]; norm_num) (by rw [pH_pot]; norm_num)

/-- Kviz 3: po dodatku vode je v enaki prostornini manj ionov, zato je pH višji.
trditev: KEM-OS-8/ph-lestvica#kviz3-manj
besedilo: »Z vodo je oksonijevih ionov v enaki prostornini manj, zato je raztopina manj kisla in pH višji.« -/
theorem kviz3_manj (c V W : ℝ) (hV : 0 < V) (hW : 0 < W) (hk : Kisla c) :
    razredcena c V W < c ∧ pH c < pH (razredcena c V W) :=
  ⟨(redcenje c V W hV hW hk).2.1, (redcenje c V W hV hW hk).2.2.1⟩

example := kviz3_manj 1 1 1 one_pos one_pos (by norm_num [Kisla, voda])

/-- Kviz 3: voda je nevtralna in razredčena kislina ne preseže pH 7.
trditev: KEM-OS-8/ph-lestvica#kviz3-meja
besedilo: »Voda je nevtralna. Brez dodane baze pH ne preseže $7$.« -/
theorem kviz3_meja (c V W : ℝ) (hV : 0 < V) (hW : 0 < W) (hk : Kisla c) : Nevtralna voda ∧ pH (razredcena c V W) < 7 :=
  ⟨rfl, (redcenje c V W hV hW hk).2.2.2⟩

example := kviz3_meja 1 1 1 one_pos one_pos (by norm_num [Kisla, voda])

/-- Kviz 3: kis s pH 3 po redčenju: pH naraste, približuje se 7 in ostane pod 7.
trditev: KEM-OS-8/ph-lestvica#kviz3
besedilo: »Razredčena kislina je manj kisla, zato pH raste. Približuje se pH vode, $7$, a ga ne preseže.« -/
theorem kviz3 (c V : ℝ) (hc : 0 < c) (hV : 0 < V) (h : pH c = 3) :
    (∀ W, 0 < W → razredcena c V W < c ∧ 3 < pH (razredcena c V W) ∧ pH (razredcena c V W) < 7) ∧
      Filter.Tendsto (fun W => pH (razredcena c V W)) Filter.atTop (nhds 7) := by
  refine ⟨fun W hW => ?_, redcenje_meja c V hV⟩
  obtain ⟨h1, h2, h3, h4⟩ := redcenje c V W hV hW ((vrsta c hc).1.1 (by rw [h]; norm_num))
  exact ⟨h2, by rw [← h]; exact h3, h4⟩

example := (kviz3 (10 ^ (-3 : ℤ)) 1 (by positivity) one_pos (by rw [pH_pot]; norm_num)).1 5 (by norm_num)

/-- Kviz 4: razlika pH je 2.
trditev: KEM-OS-8/ph-lestvica#kviz4-razlika
besedilo: »Razlika je pravilno izračunana: $6 - 4 = 2$.« -/
theorem kviz4_razlika (a b : ℝ) (h1 : pH a = 4) (h2 : pH b = 6) : pH b - pH a = 6 - 4 ∧ (6 - 4 : ℝ) = 2 := by
  rw [h1, h2]; norm_num

example := kviz4_razlika (10 ^ (-4 : ℤ)) (10 ^ (-6 : ℤ)) (by rw [pH_pot]; norm_num) (by rw [pH_pot]; norm_num)

/-- Kviz 4: dve enoti sta faktor 100, bolj kisla pa je raztopina s pH 4 in ne s pH 6.
trditev: KEM-OS-8/ph-lestvica#kviz4-faktor
besedilo: »Dve enoti sta res faktor $100$. Napaka je v smeri lestvice.« -/
theorem kviz4_faktor (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : (pH a = pH b - 2 ↔ a = 100 * b) ∧
    (pH a = 4 → pH b = 6 → b < a) :=
  ⟨(povzetek_sprememba a b ha hb).2, fun h1 h2 => (manjsi a b ha hb).1 (by rw [h1, h2]; norm_num)⟩

example := (kviz4_faktor (10 ^ (-4 : ℤ)) (10 ^ (-6 : ℤ)) (by positivity) (by positivity)).2 (by rw [pH_pot]; norm_num)
  (by rw [pH_pot]; norm_num)

/-- Kviz 4: raztopina s pH 4 ima stokrat več ionov kot raztopina s pH 6.
trditev: KEM-OS-8/ph-lestvica#kviz4
besedilo: »Manjši pH pomeni bolj kislo, zato je stokrat bolj kisla raztopina s $\mathrm{pH} = 4$.« -/
theorem kviz4 (a b : ℝ) (ha : 0 < a) (hb : 0 < b) (h1 : pH a = 4) (h2 : pH b = 6) : b < a ∧ a = 100 * b :=
  ⟨(manjsi a b ha hb).1 (by rw [h1, h2]; norm_num), (povzetek_sprememba a b ha hb).2.1 (by rw [h1, h2]; norm_num)⟩

example := kviz4 (10 ^ (-4 : ℤ)) (10 ^ (-6 : ℤ)) (by positivity) (by positivity) (by rw [pH_pot]; norm_num)
  (by rw [pH_pot]; norm_num)

/-- Kviz 5: voda s pH 7,8 je bazična.
trditev: KEM-OS-8/ph-lestvica#kviz5
besedilo: »$7{,}8 > 7$, zato je voda rahlo bazična.« -/
theorem kviz5 (c : ℝ) (hc : 0 < c) (h : pH c = 7.8) : (7 : ℝ) < 7.8 ∧ Bazicna c := primer1_izvir c hc h

example := kviz5 (10 ^ (-(7.8 : ℝ))) (by positivity) (pH_rpot _)

end Evklid.Lekcije.KEM_OS_8.PhLestvica
