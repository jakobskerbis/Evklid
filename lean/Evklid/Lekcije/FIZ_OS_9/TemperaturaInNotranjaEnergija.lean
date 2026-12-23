/-
vir: content/lessons/FIZ-OS-9/temperatura-in-notranja-energija.md
sha256: 0c6f9ccb82116c3531c3bf064586e2eb5dc80e41d44eb04f5d6dd92aedd89ea9
Model: lestvice so preslikave Celzijeve temperature t: `K t` = t + 273, `F t` = 1,8·t + 32. Obrazec za °F je izpeljan iz dogovorjenih
točk (32 in 212) in enakomerne razdelitve. Notranja energija telesa iz n delcev je vsota njihovih energij, »temperatura« v izrekih o
delcih je povprečna energija na delec (poenostavitev lekcije, pravo sorazmerje s kelvini ni uporabljeno). Ničla Kelvinove lestvice je
zaokrožena na −273 °C kot v lekciji. »≈« je dokazan z mejami na zapisana mesta.
Ni v Leanu: gibanje delcev, delovanje in odčitavanje termometrov, toplotno ravnovesje, izmerjene temperature (telo, Vostok, dušik), da
je absolutna ničla najnižja možna, sneg in obleka, analogije z avtocesto in višino, simulacija, zemljevidi, navodila.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_OS_9.TemperaturaInNotranjaEnergija

/-- Temperatura t °C v kelvinih. -/
def K (t : ℝ) : ℝ := t + 273
/-- Temperatura t °C v stopinjah Fahrenheita. -/
noncomputable def F (t : ℝ) : ℝ := 1.8 * t + 32
/-- Celzijeva temperatura iz Fahrenheitove. -/
noncomputable def C (f : ℝ) : ℝ := (f - 32) / 1.8

/-- pomozno -/
theorem C_F (t : ℝ) : C (F t) = t := by unfold C F; rw [add_sub_cancel_right, mul_div_cancel_left₀ _ (by norm_num)]

/-- pomozno -/
theorem F_C (f : ℝ) : F (C f) = f := by unfold C F; rw [mul_div_cancel₀ _ (by norm_num : (1.8 : ℝ) ≠ 0)]; ring

/-! ## Razlaga -/

/-- Notranja energija je vsota energij, temperatura pove povprečje na delec: vsota je število delcev krat povprečje. Telo z več kot
stokrat več delci (kad) ima večjo vsoto, tudi če je povprečje q v drugem telesu večje, do stokratnega povprečja p > 0.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#kad
besedilo: »Notranja energija je vsota energij **vseh** delcev, temperatura pa pove le povprečje na en delec.« -/
theorem kad (n m : ℕ) (e : Fin n → ℝ) (f : Fin m → ℝ) (p q : ℝ) (hm : 0 < m) (hn : 0 < n) (hp : p = (∑ i, e i) / n)
    (hq : q = (∑ i, f i) / m) (h : 100 * m < n) (h0 : 0 < p) (h1 : q ≤ 100 * p) :
    ∑ i, e i = n * p ∧ ∑ i, f i = m * q ∧ ∑ i, f i < ∑ i, e i := by
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have h' : (100 : ℝ) * m < n := by exact_mod_cast h
  have a : ∑ i, e i = n * p := by rw [hp]; field_simp
  have b : ∑ i, f i = m * q := by rw [hq]; field_simp
  refine ⟨a, b, ?_⟩
  rw [a, b]
  calc m * q ≤ m * (100 * p) := mul_le_mul_of_nonneg_left h1 hm'.le
    _ = 100 * m * p := by ring
    _ < n * p := mul_lt_mul_of_pos_right h' h0

example := kad 101 1 (fun _ => 1) (fun _ => 2) 1 2 (by norm_num) (by norm_num) (by simp) (by simp) (by norm_num) (by norm_num)
  (by norm_num)

/-- Tabela lestvic: vrstice so usklajene s pretvorbama (absolutna ničla je natančneje −273,15 °C = −459,67 °F, zaokroženo na celo število −273 in −460).
trditev: FIZ-OS-9/temperatura-in-notranja-energija#tabela
besedilo: »| absolutna ničla | $-273$ | $0$ | $-460$ | | voda zmrzne | $0$ | $273$ | $32$ | | zdravo telo | $37$ | $310$ | $98{,}6$ | | voda vre | $100$ | $373$ | $212$ |« -/
theorem tabela : (K (-273) = 0 ∧ |(-273.15 : ℝ) - -273| < 0.5 ∧ F (-273.15) = -459.67 ∧ |F (-273.15) - -460| < 0.5) ∧ (K 0 = 273 ∧ F 0 = 32) ∧ (K 37 = 310 ∧ F 37 = 98.6) ∧
    (K 100 = 373 ∧ F 100 = 212) := by
  unfold K F
  refine ⟨⟨by norm_num, by rw [abs_lt]; norm_num, by norm_num, by rw [abs_lt]; norm_num⟩, by norm_num, by norm_num, by norm_num⟩

/-- Kelvinova lestvica: enako veliki koraki kot Celzijeva; ker pod −273 °C ne gre, kelvini niso negativni.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#kelvin
besedilo: »ima enako velike korake kot Celzijeva, le ničla je drugje. Postavljena je v **absolutno ničlo**, približno $-273\,^\circ\mathrm{C}$. To je najnižja možna temperatura, pri kateri bi bilo gibanje delcev najmanjše. Nižje ne gre, zato kelvini nikoli niso negativni. Enota je kelvin, $\mathrm{K}$ (brez« -/
theorem kelvin : (∀ t d, K (t + d) - K t = d) ∧ K (-273) = 0 ∧ ∀ t, -273 ≤ t → 0 ≤ K t := by
  unfold K
  exact ⟨fun t d => by ring, by norm_num, fun t h => by linarith⟩

example := kelvin.2.2 (-200) (by norm_num)

/-- Med zmrziščem in vreliščem je 180 Fahrenheitovih delov, 1,8-krat toliko kot 100 Celzijevih; 1 °C je korak 1,8 °F.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#fahrenheit-deli
besedilo: »ima med zmrziščem in vreliščem vode $212 - 32 = 180$ delov, kar je $1{,}8$-krat več kot Celzijeva. Ena stopinja Celzija je torej $1{,}8$ stopinje Fahrenheita.« -/
theorem fahrenheit_deli : F 100 - F 0 = 212 - 32 ∧ (212 - 32 : ℝ) = 180 ∧ (180 : ℝ) = 1.8 * (100 - 0) ∧ ∀ t, F (t + 1) - F t = 1.8 := by
  unfold F
  exact ⟨by norm_num, by norm_num, by norm_num, fun t => by ring⟩

/-- Celzij in kelvin: obrazca sta drug drugemu obratna.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#celzij-kelvin
besedilo: »$$T = t + 273 \qquad t = T - 273$$« -/
theorem celzij_kelvin (t T : ℝ) : (T = K t ↔ T = t + 273) ∧ (T = t + 273 ↔ t = T - 273) :=
  ⟨Iff.rfl, ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Lestvica s stalnim korakom (f(t) = a·t + b) z vrednostma 32 pri 0 °C in 212 pri 100 °C je 1,8·t + 32; obrat je deljenje z 1,8 po
odštevanju 32.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#celzij-fahrenheit
besedilo: »$$t_\mathrm{F} = 1{,}8 \cdot t + 32 \qquad t = \frac{t_\mathrm{F} - 32}{1{,}8}$$« -/
theorem celzij_fahrenheit (a b : ℝ) (h0 : a * 0 + b = 32) (h1 : a * 100 + b = 212) (t f : ℝ) :
    a * t + b = 1.8 * t + 32 ∧ (f = 1.8 * t + 32 ↔ t = (f - 32) / 1.8) := by
  have hb : b = 32 := by linarith
  have ha : a = 1.8 := by linarith
  refine ⟨by rw [ha, hb], ?_⟩
  rw [eq_div_iff (by norm_num)]
  constructor <;> intro h <;> linarith

example := celzij_fahrenheit 1.8 32 (by norm_num) (by norm_num) 30 86

/-- Temperaturna razlika je v °C in K enaka: segrevanje za 5 °C je segrevanje za 5 K.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#razlika
besedilo: »Ker sta kelvin in stopinja Celzija enako velika koraka, je **temperaturna razlika** v obeh enotah enaka: segrevanje za $5\,^\circ\mathrm{C}$ je segrevanje za $5\,\mathrm{K}$.« -/
theorem razlika : (∀ t₁ t₂, K t₁ - K t₂ = t₁ - t₂) ∧ ∀ t, K (t + 5) = K t + 5 := by
  unfold K; exact ⟨fun _ _ => by ring, fun _ => by ring⟩

/-! ## Primeri -/

/-- Obrazec primera 1: pretvorba, ki ohrani korak in ima ničlo 273 korakov pod ničlo Celzija.
besedilo-kratko: osamljena enačba lekcije
trditev: FIZ-OS-9/temperatura-in-notranja-energija#p1-obrazec
besedilo: »$T = t + 273$« -/
theorem p1_obrazec (g : ℝ → ℝ) (hk : ∀ t d, g (t + d) = g t + d) (h0 : g (-273) = 0) (t : ℝ) : g t = t + 273 := by
  have := hk (-273) (t + 273)
  rw [h0] at this
  rw [show t = -273 + (t + 273) by ring, this]; ring

example := p1_obrazec K (fun t d => by unfold K; ring) (by unfold K; norm_num) (-89)

/-- Primer 1: Vostok.
besedilo-kratko: osamljen račun lekcije
trditev: FIZ-OS-9/temperatura-in-notranja-energija#p1-racun
besedilo: »$-89 + 273 = 184$« -/
theorem p1_racun : K (-89) = -89 + 273 ∧ (-89 + 273 : ℝ) = 184 := by unfold K; norm_num

/-- Primer 1: rezultat 184 K je pozitiven.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#p1-odgovor
besedilo: »na postaji Vostok so izmerili $184\,\mathrm{K}$. Rezultat je pozitiven, kot mora biti v kelvinih.« -/
theorem p1_odgovor (T : ℝ) (h : T - 273 = -89) : T = 184 ∧ 0 < T := ⟨by linarith, by linarith⟩

example := p1_odgovor 184 (by norm_num)

/-- Obrazec primera 2: iz °F v °C.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#p2-obrazec
besedilo: »$t = \dfrac{t_\mathrm{F} - 32}{1{,}8}$« -/
theorem p2_obrazec (t f : ℝ) (h : f = F t) : t = (f - 32) / 1.8 := by rw [h]; exact (C_F t).symm

example := p2_obrazec 30 86 (by unfold F; norm_num)

/-- Primer 2, korak 1: na Fahrenheitovi lestvici je zmrzišče pri 32; 86 je 54 stopinj nad njim.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#p2-odstevanje
besedilo: »Najprej odštejemo $32$, ker je zmrzišče vode na Fahrenheitovi lestvici pri $32$, ne pri $0$: $86 - 32 = 54$.« -/
theorem p2_odstevanje : F 0 = 32 ∧ F 0 ≠ 0 ∧ 86 - F 0 = 86 - 32 ∧ (86 - 32 : ℝ) = 54 := by unfold F; norm_num

/-- Primer 2, korak 2: stopinja Fahrenheita je manjša od stopinje Celzija (1 °C je 1,8 °F); 54/1,8 = 30.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#p2-deljenje
besedilo: »Nato delimo z $1{,}8$, ker je stopinja Fahrenheita manjša od stopinje Celzija: $\dfrac{54}{1{,}8} = 30$.« -/
theorem p2_deljenje : (∀ f, C (f + 1) - C f = 1 / 1.8 ∧ C (f + 1) - C f < 1) ∧ C 86 = 54 / 1.8 ∧ (54 / 1.8 : ℝ) = 30 := by
  unfold C
  refine ⟨fun f => ?_, by norm_num, by norm_num⟩
  have : (f + 1 - 32) / 1.8 - (f - 32) / 1.8 = 1 / 1.8 := by rw [← sub_div]; congr 1; ring
  rw [this]; norm_num

example := (p2_deljenje.1 86).2

/-- Primer 2, odgovor: 86 °F je natanko 30 °C.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#p2-odgovor
besedilo: »v New Yorku bo $30\,^\circ\mathrm{C}$« -/
theorem p2_odgovor (t : ℝ) : F t = 86 ↔ t = 30 := by
  unfold F; constructor <;> intro h <;> linarith

/-- Obrazec primera 3.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#p3-obrazec
besedilo: »$t_2 = \dfrac{t_\mathrm{F} - 32}{1{,}8}$, nato $\Delta t = t_1 - t_2$« -/
theorem p3_obrazec (t₁ t₂ f d : ℝ) (h : F t₂ = f) (hd : t₂ + d = t₁) : t₂ = (f - 32) / 1.8 ∧ d = t₁ - t₂ :=
  ⟨p2_obrazec t₂ f h.symm, by linarith⟩

example := p3_obrazec 12 (-5) 23 17 (by unfold F; norm_num) (by norm_num)

/-- Primer 3, korak 1: 23 °F je 9 stopinj pod zmrziščem.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#p3-odstevanje
besedilo: »Obe temperaturi morata biti na isti lestvici, zato Chicago pretvorimo v Celzij: $23 - 32 = -9$.« -/
theorem p3_odstevanje : 23 - F 0 = 23 - 32 ∧ (23 - 32 : ℝ) = -9 := by unfold F; norm_num

/-- Primer 3, korak 2: Chicago v °C.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#p3-chicago
besedilo: »$\dfrac{-9}{1{,}8} = -5$, torej je v Chicagu $t_2 = -5\,^\circ\mathrm{C}$.« -/
theorem p3_chicago (t : ℝ) (h : F t = 23) : t = -9 / 1.8 ∧ (-9 / 1.8 : ℝ) = -5 := by
  have e : t = -5 := by unfold F at h; linarith
  rw [e]; norm_num

example := p3_chicago (-5) (by unfold F; norm_num)

/-- Primer 3, korak 3: razlika je 17; odštevanje negativne temperature razliko poveča (12 − (−5) > 12).
trditev: FIZ-OS-9/temperatura-in-notranja-energija#p3-razlika
besedilo: »Razlika: $12 - (-5) = 17$, torej $\Delta t = 17\,^\circ\mathrm{C}$. Pazi na dvojni minus: od pozitivne temperature odštevamo negativno, zato se razlika poveča.« -/
theorem p3_razlika : 12 - C 23 = 12 - -5 ∧ (12 - -5 : ℝ) = 17 ∧ ∀ a b : ℝ, b < 0 → a < a - b := by
  unfold C
  exact ⟨by norm_num, by norm_num, fun a b h => by linarith⟩

example := p3_razlika.2.2 12 (-5) (by norm_num)

/-- Primer 3, korak 4: razlika v kelvinih.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#p3-kelvin
besedilo: »Kelvin in stopinja Celzija sta enako velika koraka, zato je razlika tudi $17\,\mathrm{K}$.« -/
theorem p3_kelvin : (∀ t d, K (t + d) - K t = d) ∧ K 12 - K (C 23) = 17 := by
  unfold K C; exact ⟨fun _ _ => by ring, by norm_num⟩

/-- Primer 3, odgovor: 17 °C oziroma 17 K hladneje; v °F je razlika 30,6, večja.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#p3-odgovor
besedilo: »Odgovor: v Chicagu je za $17\,^\circ\mathrm{C}$ oziroma $17\,\mathrm{K}$ hladneje. (V stopinjah Fahrenheita bi bila razlika večja, $1{,}8 \cdot 17 = 30{,}6$, ker so tam koraki manjši.)« -/
theorem p3_odgovor : C 23 = 12 - 17 ∧ K (C 23) = K 12 - 17 ∧ F 12 - 23 = 1.8 * 17 ∧ (1.8 * 17 : ℝ) = 30.6 ∧ (17 : ℝ) < 30.6 := by
  unfold K C F; norm_num

/-- Obrazec primera 4: iz K v °C.
besedilo-kratko: osamljena enačba lekcije
trditev: FIZ-OS-9/temperatura-in-notranja-energija#p4-obrazec
besedilo: »$t = T - 273$« -/
theorem p4_obrazec (t T : ℝ) (h : T = K t) : t = T - 273 := by rw [h, K]; ring

example := p4_obrazec (-5) 268 (by unfold K; norm_num)

/-- Primer 4: 268 K je −5 °C, pod zmrziščem (0 °C, 273 K).
trditev: FIZ-OS-9/temperatura-in-notranja-energija#p4
besedilo: »$t = -5\,^\circ\mathrm{C}$. To je pod zmrziščem vode« -/
theorem p4 (t : ℝ) (h : K t = 268) : t = -5 ∧ t < 0 ∧ (268 : ℝ) < K 0 := by
  unfold K at h ⊢
  exact ⟨by linarith, by linarith, by norm_num⟩

example := p4 (-5) (by unfold K; norm_num)

/-! ## Pogoste napake -/

/-- Napaka s smerjo pretvorbe: kelvini so vedno za 273 večje število; odštevanje da pri vsaki temperaturi pod 273 °C negativen
rezultat, pravi rezultat (t ≥ −273) pa ni nikoli negativen.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#n-smer
besedilo: »**Pri pretvorbi v kelvine odštejemo $273$.** Učenec si zapomni le število $273$, ne pa smeri. Ker je absolutna ničla *pod* ničlo Celzija, so kelvini vedno večje število: $T = t + 273$. Preizkus: negativen rezultat v kelvinih je vedno napačen.« -/
theorem n_smer (t : ℝ) (h : -273 ≤ t) : t < K t ∧ K t = t + 273 ∧ 0 ≤ K t ∧ (t < 273 → t - 273 < 0) := by
  unfold K; exact ⟨by linarith, rfl, by linarith, fun h => by linarith⟩

example := (n_smer 37 (by norm_num)).2.2.2 (by norm_num)

/-- Napaka z vrstnim redom: 50/1,8 − 32 ≈ −4,2, pravilno (50 − 32)/1,8 = 10; napačni vrstni red nikoli ne da pravega izida.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#n-vrstni-red
besedilo: »Tako iz $50\,^\circ\mathrm{F}$ nastane $\dfrac{50}{1{,}8} - 32 \approx -4{,}2\,^\circ\mathrm{C}$, kar je mraz namesto svežega jutra. Pravilno: najprej odštej $32$ (premik ničle), nato deli z $1{,}8$ (velikost koraka): $\dfrac{50 - 32}{1{,}8} = 10\,^\circ\mathrm{C}$.« -/
theorem n_vrstni_red : |(50 / 1.8 - 32 : ℝ) - -4.2| < 0.05 ∧ C 50 = (50 - 32) / 1.8 ∧ ((50 - 32) / 1.8 : ℝ) = 10 ∧
    ∀ f : ℝ, f / 1.8 - 32 ≠ C f := by
  unfold C
  refine ⟨by rw [abs_lt]; norm_num, rfl, by norm_num, fun f h => ?_⟩
  rw [sub_div] at h
  norm_num at h

example := n_vrstni_red.2.2.2 50

/-- Ničla Celzijeve lestvice ni najnižja: −200 °C je 73 K, še vedno nad 0 K.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#n-nicla
besedilo: »Delci se gibljejo tudi pri $-200\,^\circ\mathrm{C}$; najmanjše gibanje imajo šele pri $0\,\mathrm{K}$.« -/
theorem n_nicla : 0 < K 0 ∧ 0 < K (-200) ∧ K (-200) = 73 ∧ ∀ t, K t = 0 ↔ t = -273 := by
  unfold K
  exact ⟨by norm_num, by norm_num, by norm_num, fun t => ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-! ## Povzetek in druge razlage -/

/-- Povzetek: 0 °C in 100 °C, ničla kelvinov pri −273 °C, kelvini za t ≥ −273 niso negativni.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#povzetek-kelvin
besedilo: »Celzij: $0\,^\circ\mathrm{C}$ zmrzišče, $100\,^\circ\mathrm{C}$ vrelišče vode. Kelvin: ničla v absolutni ničli, $T = t + 273$, nikoli negativen.« -/
theorem povzetek_kelvin (t : ℝ) (h : -273 ≤ t) : K 0 = 273 ∧ K 100 = 373 ∧ K (-273) = 0 ∧ K t = t + 273 ∧ 0 ≤ K t := by
  unfold K; exact ⟨by norm_num, by norm_num, by norm_num, rfl, by linarith⟩

example := povzetek_kelvin 37 (by norm_num)

/-- Povzetek: pretvorbi med °C in °F sta obratni.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#povzetek-fahrenheit
besedilo: »Fahrenheit: $t_\mathrm{F} = 1{,}8 \cdot t + 32$; nazaj najprej odštej $32$, nato deli z $1{,}8$.« -/
theorem povzetek_fahrenheit (t f : ℝ) : F t = 1.8 * t + 32 ∧ C f = (f - 32) / 1.8 ∧ C (F t) = t ∧ F (C f) = f :=
  ⟨rfl, rfl, C_F t, F_C f⟩

/-- Povzetek: razlika temperatur v K je enaka razliki v °C.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#povzetek-razlika
besedilo: »Temperaturna razlika je v $^\circ\mathrm{C}$ in v $\mathrm{K}$ enaka.« -/
theorem povzetek_razlika (t₁ t₂ : ℝ) : K t₂ - K t₁ = t₂ - t₁ := by unfold K; ring

/-- Analogija: pri enakem povprečju p > 0 ima telo z več delci (m > n avtomobilov) večjo vsoto, in sicer m/n-krat.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#avtocesta
besedilo: »Dolga, polna avtocesta z enako hitrimi avtomobili ima enako povprečje, vendar veliko več skupne energije.« -/
theorem avtocesta (n m : ℕ) (e : Fin n → ℝ) (f : Fin m → ℝ) (p : ℝ) (hn : 0 < n) (hp : 0 < p) (h : n < m)
    (he : (∑ i, e i) / n = p) (hf : (∑ i, f i) / m = p) : ∑ i, e i < ∑ i, f i ∧ ∑ i, f i = (m / n : ℝ) * ∑ i, e i := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have h' : (n : ℝ) < m := by exact_mod_cast h
  rw [div_eq_iff hn'.ne'] at he
  rw [div_eq_iff (hn'.trans h').ne'] at hf
  rw [he, hf]
  exact ⟨mul_lt_mul_of_pos_left h' hp, by field_simp⟩

example := avtocesta 10 1000 (fun _ => 1) (fun _ => 1) 1 (by norm_num) (by norm_num) (by norm_num) (by simp) (by simp)

/-- Hitro preverjanje: 32, 50, 68, 86 °F so 0, 10, 20, 30 °C; vsakih 10 °C je 18 °F.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#hitro
besedilo: »v ZDA je $32\,^\circ\mathrm{F}$ mraz (zmrzišče), $50\,^\circ\mathrm{F}$ sveže ($10\,^\circ\mathrm{C}$), $68\,^\circ\mathrm{F}$ prijetno ($20\,^\circ\mathrm{C}$), $86\,^\circ\mathrm{F}$ vroče ($30\,^\circ\mathrm{C}$). Vsakih $10\,^\circ\mathrm{C}$ je $18\,^\circ\mathrm{F}$.« -/
theorem hitro : C 32 = 0 ∧ C 50 = 10 ∧ C 68 = 20 ∧ C 86 = 30 ∧ ∀ t, F (t + 10) - F t = 18 := by
  unfold C F
  exact ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun t => by ring⟩

/-! ## Preveri se -/

/-- Kviz 2: 273 − 37 = 236 ni pravi rezultat; ničla kelvinov je pod ničlo Celzija, zato se prišteva.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#k2-odstevanje
besedilo: »To je $273 - 37$. Kelvine dobiš s prištevanjem, ker je absolutna ničla pod ničlo Celzija.« -/
theorem k2_odstevanje : (273 - 37 : ℝ) = 236 ∧ K 37 ≠ 236 ∧ K 37 = 37 + 273 ∧ ∀ t, K t = 0 → t < 0 := by
  unfold K
  exact ⟨by norm_num, by norm_num, rfl, fun t h => by linarith⟩

example := k2_odstevanje.2.2.2 (-273) (by unfold K; norm_num)

/-- Kviz 2: 98,6 je 37 °C v °F, v kelvinih pa ne.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#k2-fahrenheit
besedilo: »$98{,}6$ je telesna temperatura v stopinjah Fahrenheita, ne v kelvinih.« -/
theorem k2_fahrenheit : F 37 = 98.6 ∧ K 37 ≠ 98.6 := by unfold F K; norm_num

/-- Kviz 2: 37 °C v kelvinih.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#k2
besedilo: »$T = t + 273 = 37 + 273 = 310\,\mathrm{K}$.« -/
theorem k2 : K 37 = 37 + 273 ∧ (37 + 273 : ℝ) = 310 := by unfold K; norm_num

/-- Kviz 4: prištevanje 32 (po množenju z 1,8) je korak pretvorbe iz °C v °F; pri 50 °F prištevanje 32 ne da pravega izida.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#k4-pristevanje
besedilo: »Prištevanje $32$ je korak pri pretvorbi iz Celzija v Fahrenheit, ne obratno.« -/
theorem k4_pristevanje : (∀ t, F t = 1.8 * t + 32) ∧ C 50 ≠ 50 / 1.8 + 32 := by
  unfold F C; exact ⟨fun _ => rfl, by norm_num⟩

/-- Kviz 4: ledišče je 32 °F; vsaka temperatura nad 32 °F je v °C pozitivna, tudi 50 °F.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#k4-ledisce
besedilo: »Ledišče je pri $32\,^\circ\mathrm{F}$, $50$ je nad njim, zato rezultat ne sme biti negativen.« -/
theorem k4_ledisce : F 0 = 32 ∧ (32 : ℝ) < 50 ∧ (∀ f, 32 < f → 0 < C f) ∧ ¬ C 50 < 0 := by
  unfold F C
  exact ⟨by norm_num, by norm_num, fun f h => div_pos (by linarith) (by norm_num), by norm_num⟩

example := k4_ledisce.2.2.1 50 (by norm_num)

/-- Kviz 4: 50 °F je 10 °C; najprej odštej 32, nato deli z 1,8.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#k4
besedilo: »$t = \dfrac{50 - 32}{1{,}8} = \dfrac{18}{1{,}8} = 10\,^\circ\mathrm{C}$. Najprej premakneš ničlo (odšteješ $32$), nato upoštevaš velikost koraka (deliš z $1{,}8$).« -/
theorem k4 : C 50 = (50 - 32) / 1.8 ∧ ((50 - 32) / 1.8 : ℝ) = 18 / 1.8 ∧ (18 / 1.8 : ℝ) = 10 ∧ ∀ f, C f = (f - 32) / 1.8 := by
  unfold C; exact ⟨rfl, by norm_num, by norm_num, fun _ => rfl⟩

/-- Kviz 5: telo z N delci in povprečjem p ima energijo N·p; več kot stokrat več delcev odtehta do stokrat manjše povprečje.
trditev: FIZ-OS-9/temperatura-in-notranja-energija#k5
besedilo: »Temperatura pove povprečno energijo enega delca, notranja energija pa skupno energijo vseh delcev. V kadi je več stokrat več delcev, zato je vsota večja.« -/
theorem k5 (n m : ℕ) (e : Fin n → ℝ) (f : Fin m → ℝ) (p q : ℝ) (hm : 0 < m) (hn : 0 < n) (hp : p = (∑ i, e i) / n)
    (hq : q = (∑ i, f i) / m) (h : 100 * m < n) (h0 : 0 < p) (h1 : q ≤ 100 * p) : ∑ i, f i < ∑ i, e i :=
  (kad n m e f p q hm hn hp hq h h0 h1).2.2

example := k5 101 1 (fun _ => 1) (fun _ => 2) 1 2 (by norm_num) (by norm_num) (by simp) (by simp) (by norm_num) (by norm_num)
  (by norm_num)

end Evklid.Lekcije.FIZ_OS_9.TemperaturaInNotranjaEnergija
