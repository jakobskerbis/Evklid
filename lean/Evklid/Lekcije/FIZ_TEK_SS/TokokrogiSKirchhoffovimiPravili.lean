/-
vir: content/lessons/FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili.md
sha256: 27e8104ff9ccf364cdb1d8b61239f9bc4e915b7950d5856cb1cb3dba1c16863a
Model: količine so realna števila v osnovnih enotah SI (V, Ω, A, W). Ohmov zakon in Kirchhoffovi pravili sta predpostavki.
`Krog Ug Ri R I`: realni vir (gonilna napetost Ug, notranji upor Ri) z enim upornikom R: po zanki je Ug − I·Ri − I·R = 0; napetost na sponkah
je napetost na uporniku, I·R. Zančno pravilo je izpeljano iz tega, da ima vsaka točka en sam potencial. `Dve`: dve bateriji in upornik R
vzporedno med vozliščema s potencialoma U in 0; I₁, I₂ tečeta iz baterij v zgornje vozlišče, I iz njega. `moc Ug Ri R` = Ug²R/(R + Ri)² je
moč na porabniku (izpeljana iz `Krog`). Zaokrožene vrednosti so meje na zapisana mesta.
Ni v Leanu: da veljata Ohmov zakon in ohranitev naboja, štetje neodvisnih enačb vozlišč in zank (dokazano le, da je zadnja enačba vozlišč
posledica ostalih), nadomestni vir za poljubno vezje, obnašanje avta in pedala, segrevanje baterije, analogija s pohodniki, risbe in
simulacija, opis postopka.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.FIZ_TEK_SS.TokokrogiSKirchhoffovimiPravili

open Filter Topology

/-! ## Osnove -/

/-- Realni vir z enim upornikom: vsota sprememb potenciala po zanki je nič. -/
def Krog (Ug Ri R I : ℝ) : Prop := Ug - I * Ri - I * R = 0
/-- Moč na porabniku R. -/
noncomputable def moc (Ug Ri R : ℝ) : ℝ := Ug ^ 2 * R / (R + Ri) ^ 2

/-- pomozno -/
theorem krog_I (Ug Ri R I : ℝ) (h : 0 < R + Ri) : Krog Ug Ri R I ↔ I = Ug / (R + Ri) := by
  rw [Krog, eq_div_iff h.ne']; constructor <;> intro k <;> linarith

/-- Moč na porabniku je I²R.
pomozno -/
theorem krog_moc {Ug Ri R I : ℝ} (h : 0 < R + Ri) (k : Krog Ug Ri R I) : I ^ 2 * R = moc Ug Ri R := by
  rw [(krog_I Ug Ri R I h).1 k, moc, div_pow]; ring

/-- Vsota sprememb potenciala po sklenjeni poti p(0), p(1), …, p(n) = p(0).
pomozno -/
theorem zanka {V : Type} (phi : V → ℝ) (p : ℕ → V) (n : ℕ) (h : p n = p 0) : ∑ i ∈ Finset.range n, (phi (p (i + 1)) - phi (p i)) = 0 := by
  rw [Finset.sum_range_sub (fun i => phi (p i)), h, sub_self]

/-! ## Razlaga: stara baterija -/

/-- Razlaga: na sponkah je I·R = Ug − I·Ri; ko ni toka (odprte sponke), je Ug.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#gonilna
besedilo: »Gonilna napetost je napetost na sponkah, ko vir ne daje toka.« -/
theorem gonilna (Ug Ri I U : ℝ) (hU : U = Ug - I * Ri) (hI : I = 0) : U = Ug := by rw [hU, hI]; ring

example := gonilna 9 60 0 9 (by norm_num) rfl

/-- Razlaga: isti tok skozi 300 Ω in 60 Ω, kot skozi en upor 360 Ω.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#skupni-upor
besedilo: »skozi oba upora teče isti tok. Skupni upor je $360\,\Omega$:« -/
theorem skupni_upor (I : ℝ) : (300 + 60 : ℝ) = 360 ∧ (Krog 9.0 60 300 I ↔ I * 360 = 9.0) := by
  refine ⟨by norm_num, ?_⟩
  rw [Krog]; constructor <;> intro h <;> linarith

/-- Razlaga: tok v krogu.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#tok-pedala
besedilo: »$$I = \frac{9{,}0}{300 + 60}\,\mathrm{A} = 0{,}025\,\mathrm{A}$$« -/
theorem tok_pedala (I : ℝ) : (Krog 9.0 60 300 I ↔ I = 9.0 / (300 + 60)) ∧ (9.0 / (300 + 60) : ℝ) = 0.025 :=
  ⟨krog_I _ _ _ _ (by norm_num), by norm_num⟩

/-- Razlaga: napetost na pedalu I·R, enaka napetosti na sponkah.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#napetost-pedala
besedilo: »$$U = 0{,}025 \cdot 300\,\mathrm{V} = 7{,}5\,\mathrm{V}$$« -/
theorem napetost_pedala (I : ℝ) (h : Krog 9.0 60 300 I) : I * 300 = 0.025 * 300 ∧ (0.025 * 300 : ℝ) = 7.5 ∧ 9.0 - I * 60 = I * 300 := by
  have e : I = 0.025 := by rw [((tok_pedala I).1).1 h]; norm_num
  subst e; norm_num

example := napetost_pedala 0.025 (((tok_pedala _).1).2 (by norm_num))

/-- Razlaga: 1,5 V je padec na notranjem uporu; pri I = 0 je na sponkah 9,0 V ne glede na Ri (zato stare baterije ne ločiš od nove).
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#padec
besedilo: »Manjkajočih $1{,}5\,\mathrm{V}$ je ostalo na notranjem uporu. Brez obremenitve ni toka in ni padca, zato voltmeter na neobremenjeni bateriji kaže polnih $9{,}0\,\mathrm{V}$. Stare baterije tako ne prepoznaš.« -/
theorem padec (I : ℝ) (h : Krog 9.0 60 300 I) : I * 60 = 1.5 ∧ 9.0 - I * 300 = 1.5 ∧ ∀ Ri : ℝ, 0 * Ri = 0 ∧ 9.0 - 0 * Ri = 9.0 := by
  have e : I = 0.025 := by rw [((tok_pedala I).1).1 h]; norm_num
  subst e; refine ⟨by norm_num, by norm_num, fun Ri => ⟨by ring, by rw [zero_mul, sub_zero]⟩⟩

example := padec 0.025 (((tok_pedala _).1).2 (by norm_num))

/-- Preglednica: nova baterija (Ri = 2) s pedalom 300 Ω; tok na desetinko mA, napetost na stotinko V.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#nova-baterija
besedilo: »| nova | $2\,\Omega$ | $29{,}8\,\mathrm{mA}$ | $8{,}94\,\mathrm{V}$ |« -/
theorem nova_baterija (I : ℝ) (h : Krog 9.0 2 300 I) : |I - 0.0298| < 0.00005 ∧ |9.0 - I * 2 - 8.94| < 0.005 := by
  rw [(krog_I _ _ _ _ (by norm_num)).1 h, abs_lt, abs_lt]; norm_num

example := nova_baterija (9.0 / (300 + 2)) ((krog_I _ _ _ _ (by norm_num)).2 rfl)

/-- Preglednica: stara baterija (Ri = 60).
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#stara-baterija
besedilo: »| stara | $60\,\Omega$ | $25{,}0\,\mathrm{mA}$ | $7{,}50\,\mathrm{V}$ |« -/
theorem stara_baterija (I : ℝ) (h : Krog 9.0 60 300 I) : I = 0.0250 ∧ 9.0 - I * 60 = 7.50 := by
  have e : I = 0.025 := by rw [((tok_pedala I).1).1 h]; norm_num
  subst e; norm_num

example := stara_baterija 0.025 (((tok_pedala _).1).2 (by norm_num))

/-- Razlaga: napetost na sponkah (na uporniku, U = I·R) iz zančnega pravila.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#sponke
besedilo: »$$U = U_g - I R_i$$« -/
theorem sponke (Ug Ri R I U : ℝ) (h : Krog Ug Ri R I) (hU : U = I * R) : U = Ug - I * Ri := by
  rw [Krog] at h; linarith

example := sponke 9 60 300 0.025 7.5 (by norm_num [Krog]) (by norm_num)

/-- Premisli: kratek stik je upornik R = 0: tok 4,5 A, na sponkah 0 V; vsa moč Ug·I = 40,5 W (okoli 40 W) gre v notranji upor.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#kratek-stik
besedilo: »Steče tok $I = \frac{U_g}{R_i} = \frac{9{,}0\,\mathrm{V}}{2\,\Omega} = 4{,}5\,\mathrm{A}$, napetost na sponkah pade na nič. Vsa moč, okoli $40\,\mathrm{W}$, se sprosti v bateriji« -/
theorem kratek_stik (I : ℝ) (h : Krog 9.0 2 0 I) : I = 9.0 / 2 ∧ I = 4.5 ∧ 9.0 - I * 2 = 0 ∧ 9.0 * I = I ^ 2 * 2 ∧ |9.0 * I - 40| < 1 := by
  have e : I = 4.5 := by rw [Krog] at h; linarith
  subst e; rw [abs_lt]; norm_num

example := kratek_stik 4.5 (by norm_num [Krog])

/-! ## Zančno pravilo in pravilo vozlišča -/

/-- Zančno pravilo: v pedalu 0 + 9,0 − 1,5 − 7,5 = 0; splošno: ima vsaka točka en potencial φ, je vsota sprememb po vsaki sklenjeni poti nič.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#zancno-pravilo
besedilo: »Začni na negativnem polu ($0\,\mathrm{V}$). Skozi idealni vir se potencial dvigne za $9{,}0\,\mathrm{V}$, na notranjem uporu pade za $1{,}5\,\mathrm{V}$, na pedalu za $7{,}5\,\mathrm{V}$. Ko se vrneš na začetek, si spet na $0\,\mathrm{V}$. Iz elektrostatike veš, da ima vsaka točka en sam potencial, zato to velja za vsako sklenjeno pot. **Vsota sprememb potenciala po vsaki sklenjeni zanki je nič.**« -/
theorem zancno_pravilo (I : ℝ) (h : Krog 9.0 60 300 I) {V : Type} (phi : V → ℝ) (p : ℕ → V) (n : ℕ) (hp : p n = p 0) :
    I * 60 = 1.5 ∧ I * 300 = 7.5 ∧ (0 + 9.0 - 1.5 - 7.5 : ℝ) = 0 ∧ ∑ i ∈ Finset.range n, (phi (p (i + 1)) - phi (p i)) = 0 := by
  have e : I = 0.025 := by rw [((tok_pedala I).1).1 h]; norm_num
  subst e; exact ⟨by norm_num, by norm_num, by norm_num, zanka phi p n hp⟩

example := zancno_pravilo 0.025 (((tok_pedala _).1).2 (by norm_num)) (![0, 9, 7.5] : Fin 3 → ℝ) (fun i => (Fin.ofNat 3 i)) 3 rfl

/-- Postopek 2: vozlišča V, veje E z začetkom s in koncem t; če pravilo vozlišča (vsota pritekajočih = vsota odtekajočih tokov) velja v vseh
vozliščih razen v₀, velja samodejno tudi v v₀.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#zadnje-vozlisce
besedilo: »Zapiši pravilo vozlišča za vsa vozlišča razen enega (zadnje ne da nič novega).« -/
theorem zadnje_vozlisce {V E : Type} [Fintype V] [DecidableEq V] [Fintype E] (s t : E → V) (I : E → ℝ) (v₀ : V)
    (h : ∀ v, v ≠ v₀ → ∑ e, (if t e = v then I e else 0) = ∑ e, (if s e = v then I e else 0)) :
    ∑ e, (if t e = v₀ then I e else 0) = ∑ e, (if s e = v₀ then I e else 0) := by
  have k : ∀ f : E → V, ∑ v, ∑ e, (if f e = v then I e else 0) = ∑ e, I e := fun f => by
    rw [Finset.sum_comm]; exact Finset.sum_congr rfl fun e _ => by simp
  have a := k t
  have b := k s
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ v₀)] at a b
  have c := Finset.sum_congr (rfl : Finset.univ.erase v₀ = Finset.univ.erase v₀) fun v hv => h v (Finset.ne_of_mem_erase hv)
  linarith

example := zadnje_vozlisce (V := Fin 2) (E := Fin 2) (fun e => e) (fun e => 1 - e) (fun _ => 3) 0
  (fun v hv => by fin_cases v <;> simp_all [Fin.sum_univ_two])

/-- Dve bateriji in upornik vzporedno med vozliščema s potencialoma U (zgoraj) in 0. -/
structure Dve (Ug₁ R₁ Ug₂ R₂ R I₁ I₂ I U : ℝ) : Prop where
  prva : U = 0 + Ug₁ - I₁ * R₁
  druga : U = 0 + Ug₂ - I₂ * R₂
  upornik : U - I * R = 0
  vozlisce : I₁ + I₂ = I

/-- Simulacija: vezje iz Primera 2 s poljubno drugo gonilno napetostjo E: tok I₂ je negativen pod 54/7 V in pozitiven nad njo; ta meja je med 7 V in 8 V.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#zamenja-smer
besedilo: »Med $7\,\mathrm{V}$ in $8\,\mathrm{V}$ tok skozi drugo baterijo zamenja smer.« -/
theorem zamenja_smer (E I₁ I₂ I U : ℝ) (h : Dve 9 1 E 2 6 I₁ I₂ I U) : (I₂ < 0 ↔ E < 54 / 7) ∧ (0 < I₂ ↔ 54 / 7 < E) ∧
    (7 : ℝ) < 54 / 7 ∧ (54 / 7 : ℝ) < 8 := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  have e : 20 * I₂ = 7 * E - 54 := by linarith
  refine ⟨?_, ?_, by norm_num, by norm_num⟩ <;> constructor <;> intro k <;> linarith

example := zamenja_smer 6 1.8 (-0.6) 1.2 7.2 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-! ## Moč -/

/-- Razlaga: U = IR da P = UI = I²R; moč vira Ug·I se razdeli na I²Ri in I²R; tok je Ug/(R + Ri).
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#moc-vira
besedilo: »Na uporniku se sprošča moč $P = UI = I^2 R$. Vir odda moč $U_g I$, od tega ostane $I^2 R_i$ v njem kot toplota. Če je na vir priključen en sam porabnik, skozi oba upora teče tok $I = \frac{U_g}{R + R_i}$, zato je moč na porabniku $I^2 R$:« -/
theorem moc_vira (Ug Ri R I U : ℝ) (hR : 0 < R + Ri) (h : Krog Ug Ri R I) (hU : U = I * R) :
    U * I = I ^ 2 * R ∧ Ug * I = I ^ 2 * Ri + I ^ 2 * R ∧ I = Ug / (R + Ri) := by
  refine ⟨by rw [hU]; ring, ?_, (krog_I _ _ _ _ hR).1 h⟩
  rw [Krog] at h; linear_combination I * h

example := moc_vira 9 60 300 0.025 7.5 (by norm_num) (by norm_num [Krog]) (by norm_num)

/-- Razlaga: moč na porabniku.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#moc-porabnika
besedilo: »$$P = \frac{U_g^2 R}{(R + R_i)^2}$$« -/
theorem moc_porabnika (Ug Ri R I P : ℝ) (hR : 0 < R + Ri) (h : Krog Ug Ri R I) (hP : P = I ^ 2 * R) : P = Ug ^ 2 * R / (R + Ri) ^ 2 := by
  rw [hP, krog_moc hR h, moc]

example := moc_porabnika 9 60 300 0.025 0.1875 (by norm_num) (by norm_num [Krog]) (by norm_num)

/-- Največja moč natanko pri R = Ri.
pomozno -/
theorem moc_max (Ug Ri R : ℝ) (hU : Ug ≠ 0) (hi : 0 < Ri) (hR : 0 < R) :
    moc Ug Ri R ≤ Ug ^ 2 / (4 * Ri) ∧ (moc Ug Ri R = Ug ^ 2 / (4 * Ri) ↔ R = Ri) := by
  have hu : 0 < Ug ^ 2 := by positivity
  have e : Ug ^ 2 / (4 * Ri) - moc Ug Ri R = Ug ^ 2 * (R - Ri) ^ 2 / (4 * Ri * (R + Ri) ^ 2) := by rw [moc]; field_simp; ring
  constructor
  · have : 0 ≤ Ug ^ 2 * (R - Ri) ^ 2 / (4 * Ri * (R + Ri) ^ 2) := by positivity
    linarith
  · rw [eq_comm, ← sub_eq_zero, e, div_eq_zero_iff, mul_eq_zero, sq_eq_zero_iff, sq_eq_zero_iff, sub_eq_zero]
    have : 4 * Ri * (R + Ri) ^ 2 ≠ 0 := by positivity
    simp [hU, this]

/-- Mejni vrednosti toka Ug/(R + Ri) in napetosti Ug R/(R + Ri) na porabniku.
pomozno -/
theorem meje (Ug Ri : ℝ) (hi : 0 < Ri) : Tendsto (fun R => Ug / (R + Ri)) (𝓝 0) (𝓝 (Ug / Ri)) ∧
    Tendsto (fun R => Ug / (R + Ri) * R) (𝓝 0) (𝓝 0) ∧ Tendsto (fun R => Ug / (R + Ri) * R) atTop (𝓝 Ug) ∧
      Tendsto (fun R => Ug / (R + Ri)) atTop (𝓝 0) := by
  have c : ContinuousAt (fun R => Ug / (R + Ri)) 0 := by
    refine ContinuousAt.div (by fun_prop) (by fun_prop) (by simpa using hi.ne')
  have a : Tendsto (fun R => Ug / (R + Ri)) (𝓝 0) (𝓝 (Ug / Ri)) := by simpa [ContinuousAt] using c
  have b : Tendsto (fun R => Ug / (R + Ri)) atTop (𝓝 0) :=
    Tendsto.const_div_atTop (tendsto_atTop_add_const_right _ Ri tendsto_id) Ug
  refine ⟨a, by simpa using a.mul (tendsto_id (α := ℝ) (x := 𝓝 0)), ?_, b⟩
  have d : Tendsto (fun R => Ug - Ug / (R + Ri) * Ri) atTop (𝓝 Ug) := by simpa using (b.mul_const Ri).const_sub Ug
  refine d.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with R hR
  have : R + Ri ≠ 0 := by positivity
  field_simp; ring

/-- Premisli o moči: največja moč je natanko pri R = Ri in je Ug²/(4Ri); pri R → 0 gre napetost proti 0 in tok proti Ug/Ri, ki je večji od toka pri
vsakem R > 0; pri R → ∞ gre napetost proti Ug in tok proti 0; pri R = Ri gre v porabnik polovica moči vira.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#najvecja-moc
besedilo: »Nekje vmes, natanko pri $R = R_i$. Pri zelo majhnem uporu teče velik tok, napetost na zvočniku pa je skoraj nič. Pri zelo velikem je napetost skoraj $U_g$, tok pa skoraj nič. Moč je zmnožek obeh, zato je največja vmes: $P_{max} = \frac{U_g^2}{4R_i}$. Takrat gre v zvočnik le polovica moči vira.« -/
theorem najvecja_moc (Ug Ri : ℝ) (hU : 0 < Ug) (hi : 0 < Ri) : (∀ R > 0, moc Ug Ri R ≤ moc Ug Ri Ri) ∧
    (∀ R > 0, moc Ug Ri R = moc Ug Ri Ri ↔ R = Ri) ∧ moc Ug Ri Ri = Ug ^ 2 / (4 * Ri) ∧
    (Tendsto (fun R => Ug / (R + Ri)) (𝓝 0) (𝓝 (Ug / Ri)) ∧ Tendsto (fun R => Ug / (R + Ri) * R) (𝓝 0) (𝓝 0) ∧
      Tendsto (fun R => Ug / (R + Ri) * R) atTop (𝓝 Ug) ∧ Tendsto (fun R => Ug / (R + Ri)) atTop (𝓝 0)) ∧
    (∀ R > 0, Ug / (R + Ri) < Ug / Ri) ∧ ∀ I, Krog Ug Ri Ri I → I ^ 2 * Ri = Ug * I / 2 := by
  have m := fun R hR => moc_max Ug Ri R hU.ne' hi hR
  have e := (m Ri hi).2.2 rfl
  refine ⟨fun R hR => by rw [e]; exact (m R hR).1, fun R hR => by rw [e]; exact (m R hR).2, e, meje Ug Ri hi, fun R hR => ?_, fun I h => ?_⟩
  · gcongr; linarith
  · rw [Krog] at h; linear_combination (-I / 2) * h

example := (najvecja_moc 12 4 (by norm_num) (by norm_num)).1 2 (by norm_num)
example := (najvecja_moc 12 4 (by norm_num) (by norm_num)).2.1 2 (by norm_num)
example := (najvecja_moc 12 4 (by norm_num) (by norm_num)).2.2.2.2.1 2 (by norm_num)
example := (najvecja_moc 12 4 (by norm_num) (by norm_num)).2.2.2.2.2 1.5 (by norm_num [Krog])

/-! ## Primer 1 -/

/-- Primer 1, obrazca: napetost na sponkah U = I·R (Ohmov zakon na porabniku) v krogu z realnim virom.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#primer1-obrazca
besedilo: »$U = U_g - I R_i$, $R = \dfrac{U}{I}$« -/
theorem primer1_obrazca (Ug Ri R I U : ℝ) (hI : I ≠ 0) (h : Krog Ug Ri R I) (hU : U = I * R) : U = Ug - I * Ri ∧ R = U / I :=
  ⟨sponke Ug Ri R I U h hU, by rw [hU]; field_simp⟩

example := primer1_obrazca 9 20 280 0.03 8.4 (by norm_num) (by norm_num [Krog]) (by norm_num)

/-- Primer 1, korak 2.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#primer1-notranji
besedilo: »Padec na notranjem uporu je razlika napetosti: $R_i = \dfrac{9{,}0 - 8{,}4}{0{,}030}\,\Omega = 20\,\Omega$.« -/
theorem primer1_notranji (Ri : ℝ) : (8.4 = 9.0 - 0.030 * Ri ↔ Ri = (9.0 - 8.4) / 0.030) ∧ ((9.0 - 8.4) / 0.030 : ℝ) = 20 := by
  refine ⟨?_, by norm_num⟩
  rw [eq_div_iff (by norm_num)]; constructor <;> intro h <;> linarith

/-- Primer 1, korak 3.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#primer1-pedal
besedilo: »Na pedalu je napetost na sponkah: $R = \dfrac{8{,}4}{0{,}030}\,\Omega = 280\,\Omega$.« -/
theorem primer1_pedal (R : ℝ) : (8.4 = 0.030 * R ↔ R = 8.4 / 0.030) ∧ (8.4 / 0.030 : ℝ) = 280 := by
  refine ⟨?_, by norm_num⟩
  rw [eq_div_iff (by norm_num)]; constructor <;> intro h <;> linarith

/-- Primer 1, odgovor: gonilna napetost 9,0 V, na sponkah 8,4 V, tok 30 mA.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#primer1-odgovor
besedilo: »notranji upor baterije je $20\,\Omega$, upor pedala $280\,\Omega$.« -/
theorem primer1_odgovor (Ri R : ℝ) : (Krog 9.0 Ri R 0.030 ∧ 8.4 = 0.030 * R) ↔ Ri = 20 ∧ R = 280 := by
  rw [Krog]
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-! ## Primer 2 -/

/-- Primer 2, enačbe: vozlišče in zanki (skozi baterijo gor, skozi ojačevalnik dol) iz potencialov vozlišč.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#primer2-enacbe
besedilo: »$I_1 + I_2 = I$; zanka z levo baterijo: $U_{g1} - I_1 R_1 - I R = 0$; zanka z desno baterijo: $U_{g2} - I_2 R_2 - I R = 0$« -/
theorem primer2_enacbe (Ug₁ R₁ Ug₂ R₂ R I₁ I₂ I U : ℝ) (h : Dve Ug₁ R₁ Ug₂ R₂ R I₁ I₂ I U) :
    I₁ + I₂ = I ∧ Ug₁ - I₁ * R₁ - I * R = 0 ∧ Ug₂ - I₂ * R₂ - I * R = 0 :=
  ⟨h.vozlisce, by linarith [h.prva, h.upornik], by linarith [h.druga, h.upornik]⟩

/-- Rešitev vezja z viroma 9 V in 6 V obstaja in je ena sama.
pomozno -/
theorem dve_resitev (I₁ I₂ I U : ℝ) : Dve 9 1 6 2 6 I₁ I₂ I U ↔ I₁ = 1.8 ∧ I₂ = -0.6 ∧ I = 1.2 ∧ U = 7.2 := by
  constructor
  · rintro ⟨h1, h2, h3, h4⟩
    refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl, rfl⟩
    constructor <;> norm_num

/-- pomozno -/
theorem dve_zgled : Dve 9 1 6 2 6 1.8 (-0.6) 1.2 7.2 := (dve_resitev _ _ _ _).2 ⟨rfl, rfl, rfl, rfl⟩

example := primer2_enacbe _ _ _ _ _ _ _ _ _ dve_zgled

/-- Primer 2, korak 2: leva zanka.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#primer2-leva
besedilo: »Leva zanka (baterija 1 in ojačevalnik), obhod od spodaj navzgor skozi baterijo: $9 - 1 \cdot I_1 - 6 I = 0$, torej $I_1 = 9 - 6I$ (v amperih).« -/
theorem primer2_leva (I₁ I₂ I U : ℝ) (h : Dve 9 1 6 2 6 I₁ I₂ I U) : 9 - 1 * I₁ - 6 * I = 0 ∧ I₁ = 9 - 6 * I := by
  constructor <;> linarith [h.prva, h.upornik]

example := primer2_leva _ _ _ _ dve_zgled

/-- Primer 2, korak 3: desna zanka.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#primer2-desna
besedilo: »Desna zanka (baterija 2 in ojačevalnik): $6 - 2 I_2 - 6 I = 0$, torej $I_2 = 3 - 3I$.« -/
theorem primer2_desna (I₁ I₂ I U : ℝ) (h : Dve 9 1 6 2 6 I₁ I₂ I U) : 6 - 2 * I₂ - 6 * I = 0 ∧ I₂ = 3 - 3 * I := by
  constructor <;> linarith [h.druga, h.upornik]

example := primer2_desna _ _ _ _ dve_zgled

/-- Primer 2, korak 4: vstavljanje v pravilo vozlišča.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#primer2-vstavi
besedilo: »Vstavimo v pravilo vozlišča: $9 - 6I + 3 - 3I = I$, torej $12 = 10 I$ in $I = 1{,}2\,\mathrm{A}$.« -/
theorem primer2_vstavi (I₁ I₂ I U : ℝ) (h : Dve 9 1 6 2 6 I₁ I₂ I U) :
    9 - 6 * I + 3 - 3 * I = I ∧ (9 - 6 * I + 3 - 3 * I = I ↔ 12 = 10 * I) ∧ (12 = 10 * I ↔ I = 1.2) := by
  refine ⟨?_, ?_, ?_⟩
  · linarith [(primer2_leva I₁ I₂ I U h).2, (primer2_desna I₁ I₂ I U h).2, h.vozlisce]
  all_goals constructor <;> intro k <;> linarith

example := primer2_vstavi _ _ _ _ dve_zgled

/-- Primer 2, korak 5.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#primer2-nazaj
besedilo: »Nazaj: $I_1 = 9 - 6 \cdot 1{,}2 = 1{,}8\,\mathrm{A}$ in $I_2 = 3 - 3 \cdot 1{,}2 = -0{,}6\,\mathrm{A}$.« -/
theorem primer2_nazaj (I₁ I₂ I U : ℝ) (h : Dve 9 1 6 2 6 I₁ I₂ I U) :
    I₁ = 9 - 6 * 1.2 ∧ I₁ = 1.8 ∧ I₂ = 3 - 3 * 1.2 ∧ I₂ = -0.6 := by
  obtain ⟨h1, h2, -, -⟩ := (dve_resitev I₁ I₂ I U).1 h
  rw [h1, h2]; norm_num

example := primer2_nazaj _ _ _ _ dve_zgled

/-- Primer 2, korak 6: I₂ < 0; napetost na ojačevalniku 7,2 V presega 6 V. Splošno teče skozi drugo vejo (R₂ > 0) tok navzdol natanko tedaj, ko je napetost
med vozliščema večja od njene gonilne napetosti.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#primer2-polnjenje
besedilo: »Negativni $I_2$ pomeni, da tok skozi izrabljeno baterijo teče navzdol: nova baterija jo polni. Napetost na ojačevalniku je $6 \cdot 1{,}2 = 7{,}2\,\mathrm{V}$, kar je več od gonilne napetosti izrabljene baterije ($6\,\mathrm{V}$), zato tok teče vanjo.« -/
theorem primer2_polnjenje (I₁ I₂ I U : ℝ) (h : Dve 9 1 6 2 6 I₁ I₂ I U) : I₂ < 0 ∧ I * 6 = 6 * 1.2 ∧ (6 * 1.2 : ℝ) = 7.2 ∧ I * 6 > 6 ∧
    ∀ Ug R₂ V J : ℝ, 0 < R₂ → V = Ug - J * R₂ → (J < 0 ↔ Ug < V) := by
  obtain ⟨h1, h2, h3, -⟩ := (dve_resitev I₁ I₂ I U).1 h
  refine ⟨by rw [h2]; norm_num, by rw [h3]; norm_num, by norm_num, by rw [h3]; norm_num, fun Ug R₂ V J hR hV => ?_⟩
  rw [hV]
  constructor
  · intro hJ; nlinarith
  · intro hh; by_contra hJ
    have : 0 ≤ J * R₂ := mul_nonneg (not_lt.1 hJ) hR.le
    linarith

example := (primer2_polnjenje _ _ _ _ dve_zgled).2.2.2.2 6 2 7.2 (-0.6) (by norm_num) (by norm_num)

/-- Primer 2, korak 7: moč prve baterije je vsota moči na notranjih uporih, ojačevalniku in polnjenja druge baterije.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#primer2-energija
besedilo: »Preizkus z energijo: prva baterija odda $9 \cdot 1{,}8 = 16{,}2\,\mathrm{W}$. Porazdeli se kot $1{,}8^2 \cdot 1 + 1{,}2^2 \cdot 6 + 0{,}6^2 \cdot 2 + 6 \cdot 0{,}6 = 16{,}2\,\mathrm{W}$ (oba notranja upora, ojačevalnik in polnjenje druge baterije).« -/
theorem primer2_energija (I₁ I₂ I U : ℝ) (h : Dve 9 1 6 2 6 I₁ I₂ I U) : 9 * I₁ = 9 * 1.8 ∧ (9 * 1.8 : ℝ) = 16.2 ∧
    I₁ ^ 2 * 1 + I ^ 2 * 6 + I₂ ^ 2 * 2 + 6 * -I₂ = 1.8 ^ 2 * 1 + 1.2 ^ 2 * 6 + 0.6 ^ 2 * 2 + 6 * 0.6 ∧
    (1.8 ^ 2 * 1 + 1.2 ^ 2 * 6 + 0.6 ^ 2 * 2 + 6 * 0.6 : ℝ) = 16.2 := by
  obtain ⟨h1, h2, h3, -⟩ := (dve_resitev I₁ I₂ I U).1 h
  rw [h1, h2, h3]; norm_num

example := primer2_energija _ _ _ _ dve_zgled

/-- Primer 2, odgovor: tokovi in to, da druga baterija energijo prejema (odda 6·I₂ < 0).
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#primer2-odgovor
besedilo: »skozi novo baterijo teče $1{,}8\,\mathrm{A}$, skozi ojačevalnik $1{,}2\,\mathrm{A}$, skozi izrabljeno baterijo $0{,}6\,\mathrm{A}$ v obratni smeri. Izrabljena baterija ojačevalniku ne pomaga, temveč jemlje energijo.« -/
theorem primer2_odgovor (I₁ I₂ I U : ℝ) (h : Dve 9 1 6 2 6 I₁ I₂ I U) : I₁ = 1.8 ∧ I = 1.2 ∧ I₂ = -0.6 ∧ 6 * I₂ < 0 := by
  obtain ⟨h1, h2, h3, -⟩ := (dve_resitev I₁ I₂ I U).1 h
  exact ⟨h1, h3, h2, by rw [h2]; norm_num⟩

example := primer2_odgovor _ _ _ _ dve_zgled

/-! ## Primer 3 -/

/-- Primer 3, obrazec.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#primer3-obrazec
besedilo: »$P = \dfrac{U_g^2 R}{(R + R_i)^2}$« -/
theorem primer3_obrazec (Ug Ri R I P : ℝ) (hR : 0 < R + Ri) (h : Krog Ug Ri R I) (hP : P = I ^ 2 * R) : P = Ug ^ 2 * R / (R + Ri) ^ 2 := by
  rw [hP, krog_moc hR h, moc]

example := primer3_obrazec 12 4 2 2 8 (by norm_num) (by norm_num [Krog]) (by norm_num)

/-- pomozno -/
theorem p3 (R I : ℝ) (hR : 0 < R) (h : Krog 12 4 R I) : I ^ 2 * R = 12 ^ 2 * R / (R + 4) ^ 2 := by
  rw [krog_moc (by linarith) h, moc]

/-- Primer 3, korak 1.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#primer3-dva
besedilo: »Zvočnik $2\,\Omega$: $P = \dfrac{12^2 \cdot 2}{(2 + 4)^2}\,\mathrm{W} = 8\,\mathrm{W}$.« -/
theorem primer3_dva (I : ℝ) (h : Krog 12 4 2 I) : I ^ 2 * 2 = 12 ^ 2 * 2 / (2 + 4) ^ 2 ∧ (12 ^ 2 * 2 / (2 + 4) ^ 2 : ℝ) = 8 :=
  ⟨p3 2 I (by norm_num) h, by norm_num⟩

example := primer3_dva 2 (by norm_num [Krog])

/-- Primer 3, korak 2: 9 W je največja moč pri tem viru za vsak R > 0.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#primer3-stiri
besedilo: »Zvočnik $4\,\Omega$: $P = \dfrac{12^2 \cdot 4}{(4 + 4)^2}\,\mathrm{W} = 9\,\mathrm{W}$. To je največ, ker je $R = R_i$.« -/
theorem primer3_stiri (I : ℝ) (h : Krog 12 4 4 I) : I ^ 2 * 4 = 12 ^ 2 * 4 / (4 + 4) ^ 2 ∧ (12 ^ 2 * 4 / (4 + 4) ^ 2 : ℝ) = 9 ∧
    ∀ R J : ℝ, 0 < R → Krog 12 4 R J → J ^ 2 * R ≤ 9 := by
  refine ⟨p3 4 I (by norm_num) h, by norm_num, fun R J hR hJ => ?_⟩
  rw [krog_moc (by linarith) hJ]
  have := (moc_max 12 4 R (by norm_num) (by norm_num) hR).1
  norm_num at this; exact this

example := (primer3_stiri 1.5 (by norm_num [Krog])).2.2 2 2 (by norm_num) (by norm_num [Krog])

/-- Primer 3, korak 3: moč in delež moči vira (12·I), ki gre v zvočnik, pri 8 Ω in 2 Ω.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#primer3-osem
besedilo: »Zvočnik $8\,\Omega$: $P = \dfrac{12^2 \cdot 8}{(8 + 4)^2}\,\mathrm{W} = 8\,\mathrm{W}$. Enako kot pri $2\,\Omega$, a z boljšim izkoristkom: v zvočnik gre $\frac{8}{12}$ moči vira namesto $\frac{2}{6}$.« -/
theorem primer3_osem (I J : ℝ) (h : Krog 12 4 8 I) (h' : Krog 12 4 2 J) : I ^ 2 * 8 = 12 ^ 2 * 8 / (8 + 4) ^ 2 ∧
    (12 ^ 2 * 8 / (8 + 4) ^ 2 : ℝ) = 8 ∧ I ^ 2 * 8 = J ^ 2 * 2 ∧ I ^ 2 * 8 / (12 * I) = 8 / 12 ∧ J ^ 2 * 2 / (12 * J) = 2 / 6 ∧
    (2 / 6 : ℝ) < 8 / 12 := by
  have e : I = 1 := by rw [Krog] at h; linarith
  have e' : J = 2 := by rw [Krog] at h'; linarith
  subst e e'; norm_num

example := primer3_osem 1 2 (by norm_num [Krog]) (by norm_num [Krog])

/-- Enaka moč pri različnih uporih natanko pri zmnožku Ri².
pomozno -/
theorem enaka_moc (Ug Ri R R' : ℝ) (hU : Ug ≠ 0) (hi : 0 < Ri) (hR : 0 < R) (hR' : 0 < R') :
    moc Ug Ri R = moc Ug Ri R' ↔ R = R' ∨ R * R' = Ri ^ 2 := by
  rw [moc, moc, div_eq_div_iff (by positivity) (by positivity)]
  have e : Ug ^ 2 * R * (R' + Ri) ^ 2 - Ug ^ 2 * R' * (R + Ri) ^ 2 = Ug ^ 2 * ((R - R') * (Ri ^ 2 - R * R')) := by ring
  rw [← sub_eq_zero, e, mul_eq_zero, mul_eq_zero, sub_eq_zero, sub_eq_zero, eq_comm (a := Ri ^ 2)]
  simp [hU]

/-- Primer 3, korak 4: različna upora z isto močjo natanko pri R·R′ = Ri².
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#primer3-zmnozek
besedilo: »Opazi: $2 \cdot 8 = 16 = R_i^2$. Različna upora z enako močjo imata zmnožek $R_i^2$.« -/
theorem primer3_zmnozek (Ug Ri R R' : ℝ) (hU : Ug ≠ 0) (hi : 0 < Ri) (hR : 0 < R) (hR' : 0 < R') (hne : R ≠ R') :
    (2 * 8 : ℝ) = 16 ∧ (16 : ℝ) = 4 ^ 2 ∧ (moc Ug Ri R = moc Ug Ri R' ↔ R * R' = Ri ^ 2) :=
  ⟨by norm_num, by norm_num, by rw [enaka_moc Ug Ri R R' hU hi hR hR']; simp [hne]⟩

example := primer3_zmnozek 12 4 2 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, zadnji korak: moč pri 16 Ω in edini drugi upor z isto močjo.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#primer3-sestnajst
besedilo: »$P = \frac{12^2 \cdot 16}{(16 + 4)^2}\,\mathrm{W} = 5{,}76\,\mathrm{W}$. Drugi upor je $\frac{R_i^2}{16\,\Omega} = \frac{16}{16}\,\Omega = 1\,\Omega$. Preizkus: $\frac{12^2 \cdot 1}{(1 + 4)^2}\,\mathrm{W} = 5{,}76\,\mathrm{W}$.« -/
theorem primer3_sestnajst (I J : ℝ) (h : Krog 12 4 16 I) (h' : Krog 12 4 1 J) : I ^ 2 * 16 = 12 ^ 2 * 16 / (16 + 4) ^ 2 ∧
    (12 ^ 2 * 16 / (16 + 4) ^ 2 : ℝ) = 5.76 ∧ (4 ^ 2 / 16 : ℝ) = 16 / 16 ∧ (16 / 16 : ℝ) = 1 ∧
    J ^ 2 * 1 = 12 ^ 2 * 1 / (1 + 4) ^ 2 ∧ (12 ^ 2 * 1 / (1 + 4) ^ 2 : ℝ) = 5.76 ∧
    ∀ R > 0, R ≠ 16 → (moc 12 4 R = moc 12 4 16 ↔ R = 1) := by
  refine ⟨p3 16 I (by norm_num) h, by norm_num, by norm_num, by norm_num, p3 1 J (by norm_num) h', by norm_num, fun R hR hne => ?_⟩
  rw [enaka_moc 12 4 R 16 (by norm_num) (by norm_num) hR (by norm_num)]
  simp only [hne, false_or]
  constructor <;> intro k <;> linarith

example := (primer3_sestnajst 0.6 2.4 (by norm_num [Krog]) (by norm_num [Krog])).2.2.2.2.2.2 1 (by norm_num) (by norm_num)

/-! ## Pogoste napake -/

/-- Pogosta napaka 1: na sponkah je Ug natanko pri I = 0 (Ri > 0), sicer Ug − I·Ri.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#napaka-sponke
besedilo: »Na sponkah je $U_g$ le, ko vir ne daje toka. Pri toku $I$ je napetost $U_g - IR_i$.« -/
theorem napaka_sponke (Ug Ri R I U : ℝ) (hi : 0 < Ri) (h : Krog Ug Ri R I) (hU : U = I * R) : U = Ug - I * Ri ∧ (U = Ug ↔ I = 0) := by
  have e := sponke Ug Ri R I U h hU
  refine ⟨e, ?_⟩
  rw [e, sub_eq_self, mul_eq_zero]; simp [hi.ne']

example := napaka_sponke 9 60 300 0.025 7.5 (by norm_num) (by norm_num [Krog]) (by norm_num)

/-- Pogosta napaka 2: zanka z viroma, ki sta obrnjena drug proti drugemu: potencial se na prvem dvigne za U₁, na drugem (od + do −) spremeni za −U₂; skupaj
poganjata tok z U₁ − U₂, v isti smeri pa z U₁ + U₂.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#napaka-vira
besedilo: »vir, ki ga prehodiš od $+$ do $-$, prispeva $-U_g$. Vira, ki sta obrnjena drug proti drugemu, se odštejeta.« -/
theorem napaka_vira (a b U₁ U₂ R I : ℝ) (hab : a - b = U₂) (hR : R ≠ 0) : b - a = -U₂ ∧
    (U₁ + (b - a) - I * R = 0 ↔ I = (U₁ - U₂) / R) ∧ (U₁ + (a - b) - I * R = 0 ↔ I = (U₁ + U₂) / R) := by
  refine ⟨by linarith, ?_, ?_⟩ <;> rw [eq_div_iff hR] <;> constructor <;> intro h <;> linarith

example := napaka_vira 3 0 12 3 4.5 2 (by norm_num) (by norm_num)

/-- Pogosta napaka 4: tok je tem večji, čim manjši je R, napetost na porabniku gre pri R → 0 proti nič; moč je največja natanko pri R = Ri, izkoristek
R/(R + Ri) je tedaj 1/2.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#napaka-najmanjsi
besedilo: »Tok je res največji, napetost na porabniku pa skoraj nič. Moč je največja pri $R = R_i$, izkoristek takrat le $50\,\%$.« -/
theorem napaka_najmanjsi (Ug Ri : ℝ) (hU : 0 < Ug) (hi : 0 < Ri) : (∀ R R' : ℝ, 0 < R → R < R' → Ug / (R' + Ri) < Ug / (R + Ri)) ∧
    Tendsto (fun R => Ug / (R + Ri) * R) (𝓝 0) (𝓝 0) ∧ (∀ R > 0, moc Ug Ri R ≤ moc Ug Ri Ri ∧ (moc Ug Ri R = moc Ug Ri Ri ↔ R = Ri)) ∧
    ∀ I, Krog Ug Ri Ri I → I ^ 2 * Ri / (Ug * I) = 50 / 100 := by
  have n := najvecja_moc Ug Ri hU hi
  refine ⟨fun R R' h0 h1 => by gcongr, (meje Ug Ri hi).2.1, fun R hR => ⟨n.1 R hR, n.2.1 R hR⟩, fun I h => ?_⟩
  have e : I = Ug / (Ri + Ri) := (krog_I _ _ _ _ (by linarith)).1 h
  have : 0 < I := by rw [e]; positivity
  rw [n.2.2.2.2.2 I h]; field_simp; norm_num

example := (napaka_najmanjsi 12 4 (by norm_num) (by norm_num)).1 1 2 (by norm_num) (by norm_num)
example := (napaka_najmanjsi 12 4 (by norm_num) (by norm_num)).2.2.1 2 (by norm_num)
example := (napaka_najmanjsi 12 4 (by norm_num) (by norm_num)).2.2.2 1.5 (by norm_num [Krog])

/-! ## Povzetek -/

/-- Povzetek 1: napetost na sponkah in kratkostični tok (R = 0).
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#povzetek-vir
besedilo: »napetost na sponkah $U = U_g - IR_i$. Kratkostični tok je $\frac{U_g}{R_i}$.« -/
theorem povzetek_vir (Ug Ri R I U J : ℝ) (hi : 0 < Ri) (h : Krog Ug Ri R I) (hU : U = I * R) (h0 : Krog Ug Ri 0 J) :
    U = Ug - I * Ri ∧ J = Ug / Ri := by
  refine ⟨sponke Ug Ri R I U h hU, ?_⟩
  have := (krog_I Ug Ri 0 J (by linarith)).1 h0
  rwa [zero_add] at this

example := povzetek_vir 9 2 7 1 7 4.5 (by norm_num) (by norm_num [Krog]) (by norm_num) (by norm_num [Krog])

/-- Povzetek 3: zanka; upornik od a do b v smeri toka (Ohmov zakon a − b = IR) da spremembo −IR.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#povzetek-zanka
besedilo: »vsota sprememb potenciala po sklenjeni zanki je nič. Upornik v smeri toka $-IR$« -/
theorem povzetek_zanka {V : Type} (phi : V → ℝ) (p : ℕ → V) (n : ℕ) (hp : p n = p 0) (a b I R : ℝ) (hR : a - b = I * R) :
    ∑ i ∈ Finset.range n, (phi (p (i + 1)) - phi (p i)) = 0 ∧ b - a = -(I * R) :=
  ⟨zanka phi p n hp, by linarith⟩

example := povzetek_zanka (![0, 9, 7.5] : Fin 3 → ℝ) (fun i => (Fin.ofNat 3 i)) 3 rfl 7.5 0 0.025 300 (by norm_num)

/-- Povzetek 5: moč na uporniku, na porabniku, največja moč in izkoristek.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#povzetek-moc
besedilo: »Moč: $P = UI = I^2 R$; na porabniku $P = \frac{U_g^2 R}{(R + R_i)^2}$, največja pri $R = R_i$, $P_{max} = \frac{U_g^2}{4R_i}$, izkoristek takrat $50\,\%$.« -/
theorem povzetek_moc (Ug Ri R I U J : ℝ) (hU : 0 < Ug) (hi : 0 < Ri) (hR : 0 < R) (h : Krog Ug Ri R I) (hu : U = I * R) (h' : Krog Ug Ri Ri J) :
    U * I = I ^ 2 * R ∧ I ^ 2 * R = Ug ^ 2 * R / (R + Ri) ^ 2 ∧ I ^ 2 * R ≤ Ug ^ 2 / (4 * Ri) ∧ (I ^ 2 * R = Ug ^ 2 / (4 * Ri) ↔ R = Ri) ∧
      J ^ 2 * Ri / (Ug * J) = 50 / 100 := by
  have k := krog_moc (by linarith) h
  have m := moc_max Ug Ri R hU.ne' hi hR
  exact ⟨by rw [hu]; ring, k, by rw [k]; exact m.1, by rw [k]; exact m.2, (napaka_najmanjsi Ug Ri hU hi).2.2.2 J h'⟩

example := povzetek_moc 12 4 2 2 4 1.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num [Krog]) (by norm_num) (by norm_num [Krog])

/-- Povzetek 6.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#povzetek-zmnozek
besedilo: »Upora z zmnožkom $R_i^2$ dobita enako moč.« -/
theorem povzetek_zmnozek (Ug Ri R R' : ℝ) (hU : Ug ≠ 0) (hi : 0 < Ri) (hR : 0 < R) (hR' : 0 < R') (h : R * R' = Ri ^ 2) :
    moc Ug Ri R = moc Ug Ri R' := (enaka_moc Ug Ri R R' hU hi hR hR').2 (Or.inr h)

example := povzetek_zmnozek 12 4 2 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Drugače: Bolj natančno -/

/-- Napetost vozlišča U v Primeru 2: iz enačbe za U sledi 7,2 V in obratno; tokovi so potem (9 − U)/1, (6 − U)/2 in U/6.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#napetost-vozlisca
besedilo: »V Primeru 2 iz enačbe $\frac{9 - U}{1} + \frac{6 - U}{2} = \frac{U}{6}$ dobiš $U = 7{,}2\,\mathrm{V}$, tokove pa nato vsakega posebej.« -/
theorem napetost_vozlisca (U : ℝ) : ((9 - U) / 1 + (6 - U) / 2 = U / 6 ↔ U = 7.2) ∧
    ∀ I₁ I₂ I : ℝ, Dve 9 1 6 2 6 I₁ I₂ I U → (9 - U) / 1 + (6 - U) / 2 = U / 6 ∧ I₁ = (9 - U) / 1 ∧ I₂ = (6 - U) / 2 ∧ I = U / 6 := by
  refine ⟨by constructor <;> intro h <;> linarith, fun I₁ I₂ I h => ?_⟩
  obtain ⟨h1, h2, h3, h4⟩ := h
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

example := (napetost_vozlisca 7.2).2 _ _ _ dve_zgled

/-- Zakaj enaka moč: R = Ri²/R′ vstavljen v izraz za moč in ulomek, razširjen z R′², da izraz za R′; oba upora sta enaka natanko pri R = Ri.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#zakaj-enaka
besedilo: »**Zakaj enaka moč pri $R \cdot R' = R_i^2$.** Če postaviš $R = \frac{R_i^2}{R'}$ v izraz za moč in ulomek razširiš z $R'^2$, dobiš enak izraz kot za $R'$. Največja moč je tam, kjer se par zlije v en sam upor: $R = R_i$.« -/
theorem zakaj_enaka (Ug Ri R R' : ℝ) (hi : 0 < Ri) (hR : 0 < R) (hR' : 0 < R') (h : R = Ri ^ 2 / R') : R * R' = Ri ^ 2 ∧
    Ug ^ 2 * (Ri ^ 2 / R') / (Ri ^ 2 / R' + Ri) ^ 2 = Ug ^ 2 * (Ri ^ 2 / R') * R' ^ 2 / ((Ri ^ 2 / R' + Ri) ^ 2 * R' ^ 2) ∧
    Ug ^ 2 * (Ri ^ 2 / R') * R' ^ 2 / ((Ri ^ 2 / R' + Ri) ^ 2 * R' ^ 2) = Ug ^ 2 * R' / (R' + Ri) ^ 2 ∧ (R = R' ↔ R = Ri) ∧
    moc Ug Ri R ≤ moc Ug Ri Ri := by
  have e : R * R' = Ri ^ 2 := by rw [h]; field_simp
  refine ⟨e, by field_simp, by field_simp; ring, ?_, ?_⟩
  · constructor
    · intro k; rw [← k, ← sq] at e; exact (sq_eq_sq₀ hR.le hi.le).1 e
    · intro k; rw [k, sq] at e; rw [k]; exact (mul_left_cancel₀ hi.ne' e).symm
  · rcases eq_or_ne Ug 0 with rfl | hU
    · simp [moc]
    · rw [(moc_max Ug Ri Ri hU hi hi).2.2 rfl]; exact (moc_max Ug Ri R hU hi hR).1

example := zakaj_enaka 12 4 2 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz o mikrofonu: pri toku I > 0 je na sponkah manj kot Ug, razlika I·Ri ostane na notranjem uporu.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#kviz-pri-toku
besedilo: »Pri toku je na sponkah manj, $U = U_g - IR_i$, ker del napetosti ostane na notranjem uporu.« -/
theorem kviz_pri_toku (Ug Ri R I U : ℝ) (hi : 0 < Ri) (hI : 0 < I) (h : Krog Ug Ri R I) (hU : U = I * R) :
    U = Ug - I * Ri ∧ U < Ug ∧ Ug - U = I * Ri := by
  have e := sponke Ug Ri R I U h hU
  have : 0 < I * Ri := by positivity
  exact ⟨e, by linarith, by linarith⟩

example := kviz_pri_toku 9 60 300 0.025 7.5 (by norm_num) (by norm_num) (by norm_num [Krog]) (by norm_num)

/-- Kviz o mikrofonu: moč je največja natanko pri R = Ri; tedaj sta napetosti na sponkah in na notranjem uporu Ug/2.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#kviz-polovica
besedilo: »Največja moč je pri $R = R_i$. Takrat je na sponkah le polovica gonilne napetosti, druga polovica ostane na notranjem uporu.« -/
theorem kviz_polovica (Ug Ri I : ℝ) (hU : 0 < Ug) (hi : 0 < Ri) (h : Krog Ug Ri Ri I) :
    (∀ R > 0, moc Ug Ri R ≤ moc Ug Ri Ri ∧ (moc Ug Ri R = moc Ug Ri Ri ↔ R = Ri)) ∧ Ug - I * Ri = Ug / 2 ∧ I * Ri = Ug / 2 := by
  rw [Krog] at h
  exact ⟨(napaka_najmanjsi Ug Ri hU hi).2.2.1, by linarith, by linarith⟩

example := (kviz_polovica 12 4 1.5 (by norm_num) (by norm_num) (by norm_num [Krog])).1 2 (by norm_num)

/-- pomozno -/
theorem manjsi_upor {Ug Ri R R' I I' : ℝ} (hU : 0 < Ug) (hi : 0 < Ri) (hR : 0 < R') (hh : R' < R) (h : Krog Ug Ri R I) (h' : Krog Ug Ri R' I') :
    I < I' ∧ I * Ri < I' * Ri ∧ Ug - I' * Ri < Ug - I * Ri := by
  have a : I < I' := by
    rw [(krog_I _ _ _ _ (by linarith)).1 h, (krog_I _ _ _ _ (by linarith)).1 h']; gcongr
  have b : I * Ri < I' * Ri := by gcongr
  exact ⟨a, b, by linarith⟩

/-- Kviz o dodatnem porabniku: manjši skupni upor R′ < R da večji tok, večji padec in manjšo napetost na sponkah.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#kviz-manjsi-upor
besedilo: »Manjši skupni upor pomeni večji tok, ta pa večji padec $IR_i$ v bateriji, torej manjšo napetost na sponkah.« -/
theorem kviz_manjsi_upor (Ug Ri R R' I I' : ℝ) (hU : 0 < Ug) (hi : 0 < Ri) (hR : 0 < R') (hh : R' < R) (h : Krog Ug Ri R I)
    (h' : Krog Ug Ri R' I') : I < I' ∧ I * Ri < I' * Ri ∧ Ug - I' * Ri < Ug - I * Ri := manjsi_upor hU hi hR hh h h'

example := kviz_manjsi_upor 12 4 8 2 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [Krog]) (by norm_num [Krog])

/-- Kviz o dodatnem porabniku, razlaga: porabnikoma R₁ in R₂ z isto napetostjo U ustreza skupni upor Rs (U/R₁ + U/R₂ = U/Rs za vsak U), ki je manjši od R₁.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#kviz-vzporedno
besedilo: »Skupni upor se zmanjša, tok iz baterije se poveča, zato $U = U_g - IR_i$ pade.« -/
theorem kviz_vzporedno (Ug Ri R₁ R₂ Rs I I' : ℝ) (hU : 0 < Ug) (hi : 0 < Ri) (h1 : 0 < R₁) (h2 : 0 < R₂) (hs : 0 < Rs)
    (hR : ∀ U : ℝ, U / R₁ + U / R₂ = U / Rs) (h : Krog Ug Ri R₁ I) (h' : Krog Ug Ri Rs I') : Rs < R₁ ∧ I < I' ∧ Ug - I' * Ri < Ug - I * Ri := by
  have a : Rs < R₁ := by
    have := hR 1
    have k : 1 / R₁ < 1 / Rs := by rw [← this]; have : 0 < 1 / R₂ := by positivity
                                   linarith
    exact (one_div_lt_one_div h1 hs).1 k
  have m := manjsi_upor hU hi hs a h h'
  exact ⟨a, m.1, m.2.2⟩

example := kviz_vzporedno 12 1 4 4 2 2.4 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (fun U => by ring)
  (by norm_num [Krog]) (by norm_num [Krog])

/-- Kviz o zvočnikih (12 V, 3 Ω): moči na stotinko, njihov vrstni red; največja moč je pri R = 3 Ω, najmanjši upor da najmanj.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#kviz-zvocniki
besedilo: »$P = \frac{U_g^2 R}{(R + R_i)^2}$ da $11{,}76\,\mathrm{W}$ ($4\,\Omega$), $11{,}52\,\mathrm{W}$ ($2\,\Omega$), $9{,}52\,\mathrm{W}$ ($8\,\Omega$) in $9\,\mathrm{W}$ ($1\,\Omega$). Moč je največja blizu $R = R_i = 3\,\Omega$; najmanjši upor ne da največ.« -/
theorem kviz_zvocniki : |moc 12 3 4 - 11.76| < 0.005 ∧ moc 12 3 2 = 11.52 ∧ |moc 12 3 8 - 9.52| < 0.005 ∧ moc 12 3 1 = 9 ∧
    moc 12 3 1 < moc 12 3 8 ∧ moc 12 3 8 < moc 12 3 2 ∧ moc 12 3 2 < moc 12 3 4 ∧ ∀ R > 0, moc 12 3 R ≤ moc 12 3 3 ∧ (moc 12 3 R = moc 12 3 3 ↔ R = 3) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, (napaka_najmanjsi 12 3 (by norm_num) (by norm_num)).2.2.1⟩ <;> simp only [moc, abs_lt] <;> norm_num

example := kviz_zvocniki.2.2.2.2.2.2.2 2 (by norm_num)

/-- Vprašanje o zanki: s seštetima napetostma dobiš 15/4,5 ≈ 3,33; vira sta obrnjena drug proti drugemu, zato je pravi tok (12 − 3)/4,5.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#kviz-zanka-vsota
besedilo: »Napetosti si seštel, kot da vira delujeta v isto smer. Vira sta obrnjena drug proti drugemu, zato $12 - 3$.« -/
theorem kviz_zanka_vsota (I : ℝ) (h : 12 - 3 - I * (1 + 0.5 + 3) = 0) : |((12 + 3) / (1 + 0.5 + 3) : ℝ) - 3.33| < 0.005 ∧
    I = (12 - 3) / (1 + 0.5 + 3) ∧ I ≠ (12 + 3) / (1 + 0.5 + 3) := by
  have e : I = 2 := by linarith
  subst e; rw [abs_lt]; norm_num

example := kviz_zanka_vsota 2 (by norm_num)

/-- Vprašanje o zanki: brez notranjih uporov dobiš 9/3 = 3.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#kviz-zanka-upora
besedilo: »Pozabil si notranja upora: tok omejujejo vsi trije upori.« -/
theorem kviz_zanka_upora (I : ℝ) (h : 12 - 3 - I * (1 + 0.5 + 3) = 0) : ((12 - 3) / 3 : ℝ) = 3 ∧ I ≠ 3 ∧ I = (12 - 3) / (1 + 0.5 + 3) := by
  have e : I = 2 := by linarith
  subst e; norm_num

example := kviz_zanka_upora 2 (by norm_num)

/-- Vprašanje o zanki, odgovor: potenciali okoli zanke (izhodišče 0, za levo baterijo, za upornikom 3 Ω, za desno baterijo); tok teče v desno baterijo (3·I > 0 prejema).
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#kviz-zanka
besedilo: »Obhod v smeri urinega kazalca: $12 - 3 - I(1 + 0{,}5 + 3) = 0$, torej $I = \frac{9}{4{,}5}\,\mathrm{A} = 2\,\mathrm{A}$.« -/
theorem kviz_zanka (I a b : ℝ) (h1 : a = 0 + 12 - I * 1) (h2 : b = a - I * 3) (h3 : 0 = b - 3 - I * 0.5) :
    12 - 3 - I * (1 + 0.5 + 3) = 0 ∧ I = 9 / 4.5 ∧ I = 2 := by
  have e : 12 - 3 - I * (1 + 0.5 + 3) = 0 := by linarith
  have e2 : I = 2 := by linarith
  exact ⟨e, by rw [e2]; norm_num, e2⟩

example := kviz_zanka 2 10 4 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem dva_upora (Ug Ri : ℝ) : (Krog Ug Ri 4 0.5 ∧ Krog Ug Ri 9 0.25) ↔ Ri = 1 ∧ Ug = 2.5 := by
  rw [Krog, Krog]
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Vprašanje o dveh upornikih: 0,5·4 = 2 V je napetost na uporniku, ne gonilna napetost.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#kviz-gonilna-dva
besedilo: »To je le napetost na uporniku $4\,\Omega$ ($0{,}5 \cdot 4$). Pozabil si padec na notranjem uporu.« -/
theorem kviz_gonilna_dva (Ug Ri : ℝ) (h : Krog Ug Ri 4 0.5 ∧ Krog Ug Ri 9 0.25) : (0.5 * 4 : ℝ) = 2 ∧ Ug - 0.5 * Ri = 2 ∧ 0.5 * Ri = Ug - 2 ∧ Ug ≠ 2 := by
  obtain ⟨rfl, rfl⟩ := (dva_upora Ug Ri).1 h; norm_num

example := kviz_gonilna_dva 2.5 1 ((dva_upora _ _).2 ⟨rfl, rfl⟩)

/-- Vprašanje o dveh upornikih: 0,25·9 = 2,25 V; ker se od 2,0 V razlikuje, Ri = 0 ni mogoč.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#kviz-gonilna-devet
besedilo: »To je napetost na uporniku $9\,\Omega$. Ker se z $2{,}0\,\mathrm{V}$ ne ujema, je jasno, da notranjega upora ne smeš zanemariti.« -/
theorem kviz_gonilna_devet (Ug Ri : ℝ) (h : Krog Ug Ri 4 0.5 ∧ Krog Ug Ri 9 0.25) : (0.25 * 9 : ℝ) = 2.25 ∧ Ug - 0.25 * Ri = 2.25 ∧ (2.25 : ℝ) ≠ 2.0 ∧ Ri ≠ 0 := by
  obtain ⟨rfl, rfl⟩ := (dva_upora Ug Ri).1 h; norm_num

example := kviz_gonilna_devet 2.5 1 ((dva_upora _ _).2 ⟨rfl, rfl⟩)

/-- Vprašanje o dveh upornikih, odgovor.
trditev: FIZ-TEK-SS/tokokrogi-s-kirchhoffovimi-pravili#kviz-gonilna
besedilo: »Iz $U_g = I(R + R_i)$ dobiš enačbo $0{,}5(4 + R_i) = 0{,}25(9 + R_i)$, torej $R_i = 1\,\Omega$ in $U_g = 0{,}5 \cdot 5\,\mathrm{V} = 2{,}5\,\mathrm{V}$.« -/
theorem kviz_gonilna (Ug Ri : ℝ) (h : Krog Ug Ri 4 0.5 ∧ Krog Ug Ri 9 0.25) : Ug = 0.5 * (4 + Ri) ∧ Ug = 0.25 * (9 + Ri) ∧
    0.5 * (4 + Ri) = 0.25 * (9 + Ri) ∧ (0.5 * (4 + Ri) = 0.25 * (9 + Ri) ↔ Ri = 1) ∧ Ug = 0.5 * 5 ∧ (0.5 * 5 : ℝ) = 2.5 := by
  obtain ⟨rfl, rfl⟩ := (dva_upora Ug Ri).1 h; norm_num

example := kviz_gonilna 2.5 1 ((dva_upora _ _).2 ⟨rfl, rfl⟩)

end Evklid.Lekcije.FIZ_TEK_SS.TokokrogiSKirchhoffovimiPravili
