/-
vir: content/lessons/FIZ-SS-2/elektricni-tok.md
sha256: 2a8b1d9176feb22c554b8a1e77a41fdaf59130366344d5f545af5ed2df48f52a
Model: tok (A), napetost (V), upor (Ω), naboj (As), čas (s), dolžina (m), presek (m²) in specifični upor (Ω m) so realna števila,
enote so izpuščene; mm², kΩ, mA, min so faktorji. Naravni zakon je predpostavka: Ohmov zakon U = I·R; `Ohmski I R` pomeni,
da pri istem uporu R velja za vsako napetost U (I(U) je tok pri napetosti U). Tok je odvod pretečenega naboja q(t).
»≈« je dokazan z mejo pol enote zadnjega zapisanega mesta. x/0 = 0 v Leanu, zato so predpostavke R ≠ 0, I ≠ 0, t ≠ 0 zapisane.
Ni v Leanu: da Ohmov zakon velja za kovine pri stalni temperaturi in ne velja za diodo ali žarnico (izkustvo; dokazano je le, da
spremenljiv količnik U/I izključi stalen upor); gibanje elektronov, smer toka, trki z ioni, kroglica v medu; definicija napetosti
U = A_e/e; vrstice Majine tabele (njihovi količniki so dokazani skupaj); merjenje z ampermetrom in voltmetrom, varovalke kot naprave;
besedila nalog in vprašanja (podatki so v izrekih); vodni krog; vrstni red korakov meritve; risbe, simulacija; tabela oznak na koncu.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_2.ElektricniTok

/-- Ohmski upornik: pri vsaki napetosti U teče tok I U, za katerega velja Ohmov zakon U = I·R z istim R. -/
def Ohmski (I : ℝ → ℝ) (R : ℝ) : Prop := ∀ U, U = I U * R

/-- Upor žice iz snovi s specifičnim uporom ζ, dolžine l in preseka S. -/
noncomputable def uporZice (ζ l S : ℝ) : ℝ := ζ * l / S

/-- Ohmov zakon, rešen za tok.
pomozno -/
theorem ohm_tok {U I R : ℝ} (hR : R ≠ 0) : U = I * R ↔ I = U / R := by
  rw [eq_div_iff hR, eq_comm]

/-- Tok ohmskega upornika kot funkcija napetosti.
pomozno -/
theorem ohmski_tok {I : ℝ → ℝ} {R : ℝ} (hR : R ≠ 0) (h : Ohmski I R) (U : ℝ) : I U = U / R :=
  (ohm_tok hR).mp (h U)

/-- Upornik R ≠ 0 s tokom U/R je ohmski.
pomozno -/
theorem ohmski_zgled {R : ℝ} (hR : R ≠ 0) : Ohmski (fun U => U / R) R := fun U => by field_simp

/-- Količina s stalnim odvodom (tokom) raste linearno.
pomozno -/
theorem stalen_tok {q : ℝ → ℝ} {I : ℝ} (h : ∀ t, HasDerivAt q I t) (t : ℝ) : q t = q 0 + I * t := by
  have hd : ∀ t, HasDerivAt (fun x => q x - I * x) 0 t := fun t => by
    have := (h t).sub ((hasDerivAt_id t).const_mul I)
    rw [mul_one, sub_self] at this
    exact this
  have := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t 0
  simp only [mul_zero, sub_zero] at this
  linarith

/-- Naboj pri stalnem toku I.
pomozno -/
theorem naboj_zgled (I : ℝ) : ∀ t, HasDerivAt (fun x => I * x) I t := fun t => by
  simpa using (hasDerivAt_id t).const_mul I

/-! ## Majin primer -/

/-- Majin primer: v vseh vrsticah tabele je U/I = 20; pri tem uporu podvojena napetost podvoji tok in pri 12 V teče 0,60 A.
trditev: FIZ-SS-2/elektricni-tok#maja-tabela
besedilo: »Ko se napetost podvoji, se podvoji tudi tok. Količnik $U/I$ je v vsaki vrstici enak, $20$. Pri $12\,\text{V}$ v avtu torej teče $0{,}60\,\text{A}$.« -/
theorem maja_tabela : ((3 / 0.15 : ℝ) = 20 ∧ (6 / 0.30 : ℝ) = 20 ∧ (9 / 0.45 : ℝ) = 20 ∧ (12 / 0.60 : ℝ) = 20) ∧
    ∀ I : ℝ → ℝ, Ohmski I 20 → (∀ U, I (2 * U) = 2 * I U) ∧ I 12 = 0.60 := by
  refine ⟨by norm_num, fun I h => ?_⟩
  have := ohmski_tok (by norm_num) h
  exact ⟨fun U => by rw [this, this]; ring, by rw [this]; norm_num⟩

example := maja_tabela.2 _ (ohmski_zgled (by norm_num))

/-- Majin primer: 0,60 A je več kot dvakrat 0,25 A.
trditev: FIZ-SS-2/elektricni-tok#maja-varovalka
besedilo: »tok $0{,}60\,\text{A}$ je več kot dvakrat večji od njenega nazivnega toka« -/
theorem maja_varovalka : (0.60 : ℝ) > 2 * 0.25 := by norm_num

/-- Majin primer: pri 14 V in 20 Ω je tok 0,7 A, pod 1 A.
trditev: FIZ-SS-2/elektricni-tok#maja-voznja
besedilo: »Tok je tedaj okoli $0{,}7\,\text{A}$, še vedno pod $1\,\text{A}$.« -/
theorem maja_voznja (I : ℝ) (h : 14 = I * 20) : I = 0.7 ∧ I < 1 := by constructor <;> linarith

example := maja_voznja 0.7 (by norm_num)

/-- Premisli: 15 V = 5·3 V; pri uporu, ki da 0,15 A pri 3 V, je tok 5·0,15 = 0,75 A.
trditev: FIZ-SS-2/elektricni-tok#petnajst-voltov
besedilo: »$0{,}75\,\text{A}$. Vsakih $3\,\text{V}$ prinese $0{,}15\,\text{A}$. Napetost $15\,\text{V}$ je petkrat $3\,\text{V}$, torej je tok $5 \cdot 0{,}15\,\text{A}$.« -/
theorem petnajst_voltov (I : ℝ → ℝ) (R : ℝ) (hR : R ≠ 0) (h : Ohmski I R) (h3 : I 3 = 0.15) :
    (∀ U, I (U + 3) = I U + 0.15) ∧ (15 : ℝ) = 5 * 3 ∧ I 15 = 5 * 0.15 ∧ (5 * 0.15 : ℝ) = 0.75 := by
  have e := ohmski_tok hR h
  rw [e] at h3
  refine ⟨fun U => by rw [e, e, add_div, h3], by norm_num, ?_, by norm_num⟩
  rw [e, ← h3]; ring

example := petnajst_voltov (fun U => U / 20) 20 (by norm_num) (ohmski_zgled (by norm_num)) (by norm_num)

/-! ## Razlaga 1: tok -/

/-- Razlaga 1: pri stalnem toku I (odvod naboja) v času t ≠ 0 steče naboj e = q(t) − q(0) in je I = e/t.
trditev: FIZ-SS-2/elektricni-tok#tok-definicija
besedilo: »$$I = \frac{e}{t}$$« -/
theorem tok_definicija (q : ℝ → ℝ) (I t : ℝ) (h : ∀ s, HasDerivAt q I s) (ht : t ≠ 0) : I = (q t - q 0) / t := by
  rw [eq_div_iff ht, stalen_tok h t]; ring

example := tok_definicija (fun x => 3 * x) 3 20 (naboj_zgled 3) (by norm_num)

/-- Razlaga 1: tok je 1 A natanko tedaj, ko v vsaki sekundi steče 1 As.
trditev: FIZ-SS-2/elektricni-tok#en-amper
besedilo: »$1\,\text{A}$ pomeni, da v vsaki sekundi steče $1\,\text{As}$ naboja.« -/
theorem en_amper (q : ℝ → ℝ) (I : ℝ) (h : ∀ s, HasDerivAt q I s) : I = 1 ↔ ∀ t, q (t + 1) - q t = 1 := by
  have : ∀ t, q (t + 1) - q t = I := fun t => by rw [stalen_tok h (t + 1), stalen_tok h t]; ring
  simp [this]

example := en_amper (fun x => 1 * x) 1 (naboj_zgled 1)

/-! ## Razlaga 5: Ohmov zakon -/

/-- Razlaga 5: polje E = U/l, hitrost lezenja v = μ·E, tok I = n·v (n, μ sorazmernostna faktorja): dvakratna napetost da dvakrat
močnejše polje, dvakratno hitrost in dvakraten tok.
trditev: FIZ-SS-2/elektricni-tok#dvakratna-napetost
besedilo: »Dvakrat večja napetost da dvakrat močnejše polje, dvakrat hitrejše lezenje in dvakrat večji tok.« -/
theorem dvakratna_napetost (E v I : ℝ → ℝ) (l μ n : ℝ) (hE : ∀ U, E U = U / l) (hv : ∀ U, v U = μ * E U)
    (hI : ∀ U, I U = n * v U) (U : ℝ) : E (2 * U) = 2 * E U ∧ v (2 * U) = 2 * v U ∧ I (2 * U) = 2 * I U := by
  have h1 : E (2 * U) = 2 * E U := by rw [hE, hE]; ring
  have h2 : v (2 * U) = 2 * v U := by rw [hv, hv, h1]; ring
  exact ⟨h1, h2, by rw [hI, hI, h2]; ring⟩

example := dvakratna_napetost (fun U => U / 2) (fun U => 3 * (U / 2)) (fun U => 4 * (3 * (U / 2))) 2 3 4
  (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) 12

/-- Razlaga 5: preoblikovanje Ohmovega zakona (R ≠ 0, I ≠ 0) v obe smeri.
trditev: FIZ-SS-2/elektricni-tok#ohmov-zakon
besedilo: »$$U = I \cdot R \qquad \Rightarrow \qquad I = \frac{U}{R}, \quad R = \frac{U}{I}$$« -/
theorem ohmov_zakon (U I R : ℝ) (hR : R ≠ 0) (hI : I ≠ 0) : (U = I * R ↔ I = U / R) ∧ (U = I * R ↔ R = U / I) := by
  refine ⟨ohm_tok hR, ?_⟩
  rw [eq_div_iff hI, eq_comm, mul_comm]

example := ohmov_zakon 12 0.6 20 (by norm_num) (by norm_num)

/-- Razlaga 5: dvakratna napetost pri istem uporu da dvakraten tok; dvakraten upor pri isti napetosti polovičen tok.
trditev: FIZ-SS-2/elektricni-tok#podvojitvi
besedilo: »Če napetost podvojimo, se pri enakem uporu podvoji tudi tok. Če pri enaki napetosti podvojimo upor, se tok razpolovi.« -/
theorem podvojitvi (U I I₂ I₃ R : ℝ) (hR : R ≠ 0) (h : U = I * R) (h₂ : 2 * U = I₂ * R) (h₃ : U = I₃ * (2 * R)) :
    I₂ = 2 * I ∧ I₃ = I / 2 := by
  refine ⟨mul_right_cancel₀ hR (by linarith), mul_right_cancel₀ hR (by linarith)⟩

example := podvojitvi 12 0.6 1.2 0.3 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 5, graf pri 12 V: 0,60 A pri 20 Ω, 0,30 A pri 40 Ω.
trditev: FIZ-SS-2/elektricni-tok#graf-12-voltov
besedilo: »Pri $20\,\Omega$ teče $0{,}60\,\text{A}$, pri $40\,\Omega$ le $0{,}30\,\text{A}$.« -/
theorem graf_12_voltov (I J : ℝ) (h : 12 = I * 20) (h' : 12 = J * 40) : I = 0.60 ∧ J = 0.30 := by
  constructor <;> linarith

example := graf_12_voltov 0.6 0.3 (by norm_num) (by norm_num)

/-! ## Razlaga 6: graf I(U) -/

/-- Razlaga 6: graf ohmskega upornika je premica I = k·U skozi izhodišče (k = 1/R > 0); strmejša je pri manjšem uporu.
trditev: FIZ-SS-2/elektricni-tok#premica
besedilo: »dobimo premico skozi koordinatno izhodišče. Strmejša ko je premica, manjši je upor.« -/
theorem premica (I J : ℝ → ℝ) (R R' : ℝ) (hR : 0 < R) (hR' : 0 < R') (h : Ohmski I R) (h' : Ohmski J R') :
    I 0 = 0 ∧ (∀ U, I U = 1 / R * U) ∧ (∀ U, J U = 1 / R' * U) ∧ (1 / R' < 1 / R ↔ R < R') := by
  have e := ohmski_tok hR.ne' h
  refine ⟨by rw [e, zero_div], fun U => by rw [e]; ring, fun U => by rw [ohmski_tok hR'.ne' h']; ring, ?_⟩
  exact one_div_lt_one_div hR' hR

example := premica _ _ 20 40 (by norm_num) (by norm_num) (ohmski_zgled (by norm_num)) (ohmski_zgled (by norm_num))

/-- Razlaga 6: pri 80 Ω in 12 V je tok 0,15 A; z rastočim uporom je premica vse bolj položna (1/R pada).
trditev: FIZ-SS-2/elektricni-tok#osemdeset-ohmov
besedilo: »premakni do $80\,\Omega$: črtkana premica postaja vse bolj položna, pri $12\,\text{V}$ pade na $0{,}15\,\text{A}$« -/
theorem osemdeset_ohmov : (∀ I : ℝ, 12 = I * 80 ↔ I = 0.15) ∧ ∀ R R' : ℝ, 0 < R → R < R' → 1 / R' < 1 / R := by
  refine ⟨fun I => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, fun R R' h h' => one_div_lt_one_div_of_lt h h'⟩

example := osemdeset_ohmov.2 40 80 (by norm_num) (by norm_num)

/-- Premisli: skozi dvakrat večji upor teče pri vsaki napetosti pol manjši tok; pri 12 V 0,3 A namesto 0,6 A.
trditev: FIZ-SS-2/elektricni-tok#pol-tako-strma
besedilo: »Pri vsaki napetosti teče skozi dvakrat večji upor pol manjši tok, $I = \dfrac{U}{R}$. Vsaka točka črtkane premice je zato na polovični višini, na primer $0{,}3\,\text{A}$ namesto $0{,}6\,\text{A}$ pri $12\,\text{V}$.« -/
theorem pol_tako_strma (I J : ℝ → ℝ) (R : ℝ) (hR : R ≠ 0) (h : Ohmski I R) (h' : Ohmski J (2 * R)) :
    (∀ U, I U = U / R ∧ J U = I U / 2) ∧ (R = 20 → J 12 = 0.3 ∧ I 12 = 0.6) := by
  have e := ohmski_tok hR h
  have e' := ohmski_tok (mul_ne_zero two_ne_zero hR) h'
  refine ⟨fun U => ⟨e U, by rw [e, e']; field_simp⟩, ?_⟩
  rintro rfl
  rw [e, e']; norm_num

example := (pol_tako_strma _ _ 20 (by norm_num) (ohmski_zgled (by norm_num)) (ohmski_zgled (by norm_num))).2 rfl

/-! ## Razlaga 7: upor žice -/

/-- Razlaga 7: dvakrat daljša žica sta dve enaki zaporedno (R + R), z dvakratnim presekom dve enaki vzporedno (1/R' = 1/R + 1/R).
trditev: FIZ-SS-2/elektricni-tok#dolzina-in-presek
besedilo: »Dvakrat daljša žica je kot dve enaki žici, vezani druga za drugo: elektroni morajo prečkati dvakrat več kristalne mreže, zato je upor dvakrat večji. Žica z dvakrat večjim presekom $S$ je kot dve enaki žici druga ob drugi: tok ima na voljo dvakrat več poti, zato je upor pol manjši.« -/
theorem dolzina_in_presek (ζ l S : ℝ) (hζ : 0 < ζ) (hl : 0 < l) (hS : 0 < S) :
    uporZice ζ (2 * l) S = uporZice ζ l S + uporZice ζ l S ∧ uporZice ζ (2 * l) S = 2 * uporZice ζ l S ∧
    1 / uporZice ζ l (2 * S) = 1 / uporZice ζ l S + 1 / uporZice ζ l S ∧ uporZice ζ l (2 * S) = uporZice ζ l S / 2 := by
  simp only [uporZice]
  refine ⟨by ring, by ring, by field_simp; norm_num, by field_simp⟩

example := dolzina_in_presek 1 1 1 one_pos one_pos one_pos

/-- Razlaga 7: če je upor homogene žice premo sorazmeren z dolžino in obratno s presekom, je R = ζ·l/S, kjer je ζ upor kosa z
dolžino 1 m in presekom 1 m².
trditev: FIZ-SS-2/elektricni-tok#upor-zice
besedilo: »$$R = \frac{\zeta\,l}{S}$$« -/
theorem upor_zice (R : ℝ → ℝ → ℝ) (h₁ : ∀ c l S, 0 < c → R (c * l) S = c * R l S)
    (h₂ : ∀ c l S, 0 < c → R l (c * S) = R l S / c) (l S : ℝ) (hl : 0 < l) (hS : 0 < S) : R l S = R 1 1 * l / S := by
  have a := h₁ l 1 S hl
  have b := h₂ S 1 1 hS
  rw [mul_one] at a b
  rw [a, b]; ring

example := upor_zice (fun l S => 5 * l / S) (fun _ _ _ _ => by ring)
  (fun c l S _ => by simp only [div_eq_mul_inv, mul_inv]; ring) 2 3 (by norm_num) (by norm_num)

/-- Razlaga 7: upor kosa snovi z dolžino 1 m in presekom 1 m² je številsko enak ζ.
trditev: FIZ-SS-2/elektricni-tok#enotski-kos
besedilo: »Pove, kolikšen upor ima kos snovi z dolžino $1\,\text{m}$ in presekom $1\,\text{m}^2$.« -/
theorem enotski_kos (ζ : ℝ) : uporZice ζ 1 1 = ζ := by simp [uporZice]

/-- Razlaga 7: pretvorba preseka: kvadrat s stranico 1 mm = 10⁻³ m ima 10⁻⁶ m².
trditev: FIZ-SS-2/elektricni-tok#pretvorba-preseka
besedilo: »$1\,\text{mm}^2 = 10^{-6}\,\text{m}^2$.« -/
theorem pretvorba_preseka (mm : ℝ) (h : mm = 10 ^ (-3 : ℤ)) : mm ^ 2 = 10 ^ (-6 : ℤ) := by subst h; norm_num

example := pretvorba_preseka _ rfl

/-- Razlaga 7: iz tabele 1,1·10⁻⁶ (kromnikelj) in 1,7·10⁻⁸ (baker).
trditev: FIZ-SS-2/elektricni-tok#kromnikelj-baker
besedilo: »Grelne žice pa so iz zlitin, kot je kromnikelj, ki imajo več kot petdesetkrat večji specifični upor.« -/
theorem kromnikelj_baker : (1.1 * 10 ^ (-6 : ℤ) : ℝ) > 50 * (1.7 * 10 ^ (-8 : ℤ)) := by norm_num

/-! ## Primer 1 -/

/-- Primer 1, zakon: stalni tok je I = e/t, kjer je e naboj, ki steče v času t ≠ 0 (q(0) = 0).
trditev: FIZ-SS-2/elektricni-tok#primer1-tok
besedilo: »$I = \dfrac{e}{t}$« -/
theorem primer1_tok (q : ℝ → ℝ) (I e t : ℝ) (h : ∀ s, HasDerivAt q I s) (h0 : q 0 = 0) (he : q t = e) (ht : t ≠ 0) :
    I = e / t := by rw [tok_definicija q I t h ht, h0, sub_zero, he]

example := primer1_tok (fun x => 3 * x) 3 60 20 (naboj_zgled 3) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, korak 2: v 20 s steče 60 As.
trditev: FIZ-SS-2/elektricni-tok#primer1-vstavi
besedilo: »Vstavimo: $I = \dfrac{60\,\text{As}}{20\,\text{s}} = 3\,\text{A}$.« -/
theorem primer1_vstavi (q : ℝ → ℝ) (I : ℝ) (h : ∀ s, HasDerivAt q I s) (h0 : q 0 = 0) (he : q 20 = 60) :
    I = 60 / 20 ∧ (60 / 20 : ℝ) = 3 :=
  ⟨primer1_tok q I 60 20 h h0 he (by norm_num), by norm_num⟩

example := primer1_vstavi (fun x => 3 * x) 3 (naboj_zgled 3) (by norm_num) (by norm_num)

/-- Primer 1, korak 3: enote; As je produkt enot A in s, zato As/s = A (s ≠ 0).
trditev: FIZ-SS-2/elektricni-tok#primer1-enote
besedilo: »Preverimo enote: $\dfrac{\text{As}}{\text{s}} = \text{A}$. ✓« -/
theorem primer1_enote (A s As : ℝ) (hs : s ≠ 0) (h : As = A * s) : As / s = A := by rw [h, mul_div_cancel_right₀ _ hs]

example := primer1_enote 2 3 6 (by norm_num) (by norm_num)

/-! ## Primer 2 -/

/-- Primer 2, obrazec: Ohmov zakon, rešen za tok (R ≠ 0); rešitev je ena sama.
trditev: FIZ-SS-2/elektricni-tok#primer2-obrazec
besedilo: »Ohmov zakon v obliki z $I$ na levi: $I = \dfrac{U}{R}$« -/
theorem primer2_obrazec (U R : ℝ) (hR : R ≠ 0) : (∃! I : ℝ, U = I * R) ∧ U = U / R * R :=
  ⟨⟨U / R, (ohm_tok hR).mpr rfl, fun _ h => (ohm_tok hR).mp h⟩, (ohm_tok hR).mpr rfl⟩

example := primer2_obrazec 230 46 (by norm_num)

/-- Primer 2, korak 1: preoblikovanje U = I·R v I = U/R (R ≠ 0).
trditev: FIZ-SS-2/elektricni-tok#primer2-preoblikujemo
besedilo: »Ohmov zakon povezuje vse tri količine, zato ga preoblikujemo za tok: $I = \dfrac{U}{R}$.« -/
theorem primer2_preoblikujemo (U I R : ℝ) (hR : R ≠ 0) (h : U = I * R) : I = U / R := (ohm_tok hR).mp h

example := primer2_preoblikujemo 230 5 46 (by norm_num) (by norm_num)

/-- Primer 2, korak 2: tok skozi sušilnik.
trditev: FIZ-SS-2/elektricni-tok#primer2-vstavi
besedilo: »Vstavimo: $I = \dfrac{230\,\text{V}}{46\,\Omega} = 5\,\text{A}$.« -/
theorem primer2_vstavi (I : ℝ) : (230 = I * 46 ↔ I = 230 / 46) ∧ (230 / 46 : ℝ) = 5 :=
  ⟨ohm_tok (by norm_num), by norm_num⟩

/-- Primer 2, korak 3: upor pri 230 V in 5 A.
trditev: FIZ-SS-2/elektricni-tok#primer2-preizkus
besedilo: »Preverimo smiselnost: pri $230\,\text{V}$ in $5\,\text{A}$ bi bil upor res $\dfrac{230}{5} = 46\,\Omega$. ✓« -/
theorem primer2_preizkus (R : ℝ) (h : 230 = 5 * R) : R = 230 / 5 ∧ (230 / 5 : ℝ) = 46 :=
  ⟨by linarith, by norm_num⟩

example := primer2_preizkus 46 (by norm_num)

/-- Primer 2, odgovor: 5 A; to je največ polovica od 10 A (in od 16 A).
trditev: FIZ-SS-2/elektricni-tok#primer2-odgovor
besedilo: »Odgovor: skozi sušilnik teče tok $5\,\text{A}$. To je precej manj od toka, pri katerem izklopi hišna varovalka (navadno $10\,\text{A}$ ali $16\,\text{A}$)« -/
theorem primer2_odgovor (I : ℝ) (h : 230 = I * 46) : I = 5 ∧ I ≤ 10 / 2 ∧ I ≤ 16 / 2 := by
  have : I = 5 := by linarith
  subst this; norm_num

example := primer2_odgovor 5 (by norm_num)

/-! ## Primer 3 -/

/-- Primer 3, obrazca: R_min = U/I_max je najmanjši upor, pri katerem tok U/R ne preseže I_max; I₂ = U/R₂.
trditev: FIZ-SS-2/elektricni-tok#primer3-obrazca
besedilo: »$R_{\min} = \dfrac{U}{I_{\max}}$, nato $I_2 = \dfrac{U}{R_2}$« -/
theorem primer3_obrazca (U Imax I₂ R₂ : ℝ) (hU : 0 < U) (hI : 0 < Imax) (hR : R₂ ≠ 0) (h : U = I₂ * R₂) :
    IsLeast {R : ℝ | 0 < R ∧ U / R ≤ Imax} (U / Imax) ∧ I₂ = U / R₂ := by
  refine ⟨⟨⟨by positivity, by rw [div_div_cancel₀ hU.ne']⟩, ?_⟩, (ohm_tok hR).mp h⟩
  rintro R ⟨hR, hle⟩
  rw [div_le_iff₀ hR] at hle
  rw [div_le_iff₀ hI]; linarith

example := primer3_obrazca 12 1 1.5 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3 a), korak 1: pri stalni napetosti manjši upor da večji tok; tok ne preseže I_max natanko pri R ≥ U/I_max.
trditev: FIZ-SS-2/elektricni-tok#primer3-najmanjsi
besedilo: »Pri stalni napetosti manjši upor pomeni večji tok. Največji dovoljeni tok zato določa najmanjši upor: $R_{\min} = \dfrac{U}{I_{\max}}$.« -/
theorem primer3_najmanjsi (U Imax : ℝ) (hU : 0 < U) (hI : 0 < Imax) :
    (∀ R R' : ℝ, 0 < R → R < R' → U / R' < U / R) ∧ ∀ R : ℝ, 0 < R → (U / R ≤ Imax ↔ U / Imax ≤ R) := by
  refine ⟨fun R R' h h' => div_lt_div_of_pos_left hU h h', fun R h => ?_⟩
  rw [div_le_iff₀ h, div_le_iff₀ hI, mul_comm]

example := (primer3_najmanjsi 12 1 (by norm_num) (by norm_num)).1 8 12 (by norm_num) (by norm_num)
example := (primer3_najmanjsi 12 1 (by norm_num) (by norm_num)).2 12 (by norm_num)

/-- Primer 3 a), korak 2: najmanjši upor pri 12 V in varovalki za 1 A.
trditev: FIZ-SS-2/elektricni-tok#primer3-rmin
besedilo: »$R_{\min} = \dfrac{12\,\text{V}}{1\,\text{A}} = 12\,\Omega$.« -/
theorem primer3_rmin : IsLeast {R : ℝ | 0 < R ∧ 12 / R ≤ 1} (12 / 1) ∧ (12 / 1 : ℝ) = 12 :=
  ⟨(primer3_obrazca 12 1 1.5 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1, by norm_num⟩

/-- Primer 3 b), korak 1: tok skozi drugi grelec.
trditev: FIZ-SS-2/elektricni-tok#primer3-tok2
besedilo: »Tok skozi drugi grelec: $I_2 = \dfrac{U}{R_2} = \dfrac{12\,\text{V}}{8\,\Omega} = 1{,}5\,\text{A}$.« -/
theorem primer3_tok2 (I₂ : ℝ) : (12 = I₂ * 8 ↔ I₂ = 12 / 8) ∧ (12 / 8 : ℝ) = 1.5 := ⟨ohm_tok (by norm_num), by norm_num⟩

/-- Primer 3 b), korak 2: tok je nad 1 A natanko zato, ker je upor pod 12 Ω.
trditev: FIZ-SS-2/elektricni-tok#primer3-primerjava
besedilo: »Primerjamo: $1{,}5\,\text{A} > 1\,\text{A}$, ker je $8\,\Omega < 12\,\Omega$. Oba pogleda se ujemata. ✓« -/
theorem primer3_primerjava : (1.5 : ℝ) > 1 ∧ (8 : ℝ) < 12 ∧ ∀ R : ℝ, 0 < R → (12 / R > 1 ↔ R < 12) := by
  refine ⟨by norm_num, by norm_num, fun R h => ?_⟩
  rw [gt_iff_lt, lt_div_iff₀ h, one_mul]

example := primer3_primerjava.2.2 8 (by norm_num)

/-- Primer 3, odgovor: tok do 1 A ↔ upor vsaj 12 Ω; 8 Ω pogoja ne izpolni.
trditev: FIZ-SS-2/elektricni-tok#primer3-odgovor
besedilo: »upor mora biti vsaj $12\,\Omega$. Grelca z $8\,\Omega$ Maja ne sme priključiti« -/
theorem primer3_odgovor : (∀ R : ℝ, 0 < R → (12 / R ≤ 1 ↔ 12 ≤ R)) ∧ ¬ (12 / 8 : ℝ) ≤ 1 := by
  refine ⟨fun R h => ?_, by norm_num⟩
  rw [div_le_iff₀ h, one_mul]

example := primer3_odgovor.1 12 (by norm_num)

/-! ## Primer 4 -/

/-- Primer 4, obrazca: tok iz Ohmovega zakona, naboj pri stalnem toku.
trditev: FIZ-SS-2/elektricni-tok#primer4-obrazca
besedilo: »$I = \dfrac{U}{R}$, nato $e = I \cdot t$« -/
theorem primer4_obrazca (q : ℝ → ℝ) (U R I t : ℝ) (hR : R ≠ 0) (h : U = I * R) (hq : ∀ s, HasDerivAt q I s) (h0 : q 0 = 0) :
    I = U / R ∧ q t = I * t := ⟨(ohm_tok hR).mp h, by rw [stalen_tok hq t, h0, zero_add]⟩

example := primer4_obrazca (fun x => 0.25 * x) 12 48 0.25 600 (by norm_num) (by norm_num) (naboj_zgled 0.25) (by norm_num)

/-- Primer 4, korak 1.
trditev: FIZ-SS-2/elektricni-tok#primer4-tok
besedilo: »Tok skozi lučko: $I = \dfrac{U}{R} = \dfrac{12\,\text{V}}{48\,\Omega} = 0{,}25\,\text{A}$.« -/
theorem primer4_tok (I : ℝ) : (12 = I * 48 ↔ I = 12 / 48) ∧ (12 / 48 : ℝ) = 0.25 := ⟨ohm_tok (by norm_num), by norm_num⟩

/-- Primer 4, korak 2: 1 min = 60 s.
trditev: FIZ-SS-2/elektricni-tok#primer4-cas
besedilo: »Čas v sekundah: $t = 10 \cdot 60\,\text{s} = 600\,\text{s}$.« -/
theorem primer4_cas (min : ℝ) (h : min = 60) : 10 * min = 10 * 60 ∧ (10 * 60 : ℝ) = 600 := by subst h; norm_num

example := primer4_cas 60 rfl

/-- Primer 4, rešitev: iz 12 V, 48 Ω in 10 min sledi naboj 150 As.
trditev: FIZ-SS-2/elektricni-tok#primer4-naboj
besedilo: »$e = I \cdot t = 0{,}25\,\text{A} \cdot 600\,\text{s} = 150\,\text{As}$. Skozi lučko steče $150\,\text{As}$ naboja.« -/
theorem primer4_naboj (q : ℝ → ℝ) (I : ℝ) (h : 12 = I * 48) (hq : ∀ s, HasDerivAt q I s) (h0 : q 0 = 0) :
    q (10 * 60) = I * (10 * 60) ∧ I * (10 * 60) = 0.25 * 600 ∧ (0.25 * 600 : ℝ) = 150 := by
  have hI : I = 0.25 := by linarith
  exact ⟨(primer4_obrazca q 12 48 I _ (by norm_num) h hq h0).2, by rw [hI]; norm_num, by norm_num⟩

example := primer4_naboj (fun x => 0.25 * x) 0.25 (by norm_num) (naboj_zgled 0.25) (by norm_num)

/-! ## Primer 5 -/

/-- Primer 5, obrazec za dolžino (S ≠ 0, ζ ≠ 0), v obe smeri.
trditev: FIZ-SS-2/elektricni-tok#primer5-obrazec
besedilo: »$R = \dfrac{\zeta\,l}{S}$, torej $l = \dfrac{R\,S}{\zeta}$« -/
theorem primer5_obrazec (R ζ l S : ℝ) (hS : S ≠ 0) (hζ : ζ ≠ 0) : R = uporZice ζ l S ↔ l = R * S / ζ := by
  rw [uporZice, eq_div_iff hS, eq_div_iff hζ, mul_comm l ζ, eq_comm]

example := primer5_obrazec 5 1 5 1 one_ne_zero one_ne_zero

/-- Primer 5, korak 1: 0,10 mm² v m².
trditev: FIZ-SS-2/elektricni-tok#primer5-presek
besedilo: »$S = 0{,}10 \cdot 10^{-6}\,\text{m}^2 = 1{,}0 \cdot 10^{-7}\,\text{m}^2$.« -/
theorem primer5_presek (mm : ℝ) (h : mm = 10 ^ (-3 : ℤ)) : 0.10 * mm ^ 2 = 0.10 * 10 ^ (-6 : ℤ) ∧
    (0.10 * 10 ^ (-6 : ℤ) : ℝ) = 1.0 * 10 ^ (-7 : ℤ) := by subst h; norm_num

example := primer5_presek _ rfl

/-- Primer 5, korak 2: množenje s S in deljenje z ζ.
trditev: FIZ-SS-2/elektricni-tok#primer5-izrazi
besedilo: »Iz $R = \dfrac{\zeta\,l}{S}$ izrazi dolžino: pomnoži s $S$ in deli z $\zeta$, $l = \dfrac{R\,S}{\zeta}$.« -/
theorem primer5_izrazi (R ζ l S : ℝ) (hS : S ≠ 0) (hζ : ζ ≠ 0) (h : R = ζ * l / S) : R * S = ζ * l ∧ l = R * S / ζ :=
  ⟨by rw [h, div_mul_cancel₀ _ hS], (primer5_obrazec R ζ l S hS hζ).mp h⟩

example := primer5_izrazi 5 1 5 1 one_ne_zero one_ne_zero (by norm_num)

/-- Primer 5, korak 3: dolžina grelne žice.
trditev: FIZ-SS-2/elektricni-tok#primer5-dolzina
besedilo: »Vstavi: $l = \dfrac{20\,\Omega \cdot 1{,}0 \cdot 10^{-7}\,\text{m}^2}{1{,}1 \cdot 10^{-6}\,\Omega\,\text{m}} \approx 1{,}8\,\text{m}$.« -/
theorem primer5_dolzina (l : ℝ) (h : 20 = uporZice (1.1 * 10 ^ (-6 : ℤ)) l (1.0 * 10 ^ (-7 : ℤ))) :
    l = 20 * (1.0 * 10 ^ (-7 : ℤ)) / (1.1 * 10 ^ (-6 : ℤ)) ∧
    |(20 * (1.0 * 10 ^ (-7 : ℤ)) / (1.1 * 10 ^ (-6 : ℤ)) : ℝ) - 1.8| < 0.05 :=
  ⟨(primer5_obrazec _ _ _ _ (by norm_num) (by norm_num)).mp h, by rw [abs_lt]; norm_num⟩

example := primer5_dolzina (20 / 11) (by norm_num [uporZice])

/-- Primer 5, korak 4: enote (Ω ≠ 0, m ≠ 0 kot faktorja).
trditev: FIZ-SS-2/elektricni-tok#primer5-enote
besedilo: »Enote: $\dfrac{\Omega \cdot \text{m}^2}{\Omega\,\text{m}} = \text{m}$. ✓« -/
theorem primer5_enote (ohm m : ℝ) (ho : ohm ≠ 0) (hm : m ≠ 0) : ohm * m ^ 2 / (ohm * m) = m := by field_simp

example := primer5_enote 2 3 (by norm_num) (by norm_num)

/-- Primer 5, odgovor: bakrena žica istega preseka in upora (20 Ω, 0,10 mm², 1,7·10⁻⁸ Ω m) je daljša od 100 m.
trditev: FIZ-SS-2/elektricni-tok#primer5-baker
besedilo: »Bakrena žica enakega preseka bi za isti upor morala biti dolga več kot $100\,\text{m}$.« -/
theorem primer5_baker (l : ℝ) (h : 20 = uporZice (1.7 * 10 ^ (-8 : ℤ)) l (1.0 * 10 ^ (-7 : ℤ))) : 100 < l := by
  rw [(primer5_obrazec _ _ _ _ (by norm_num) (by norm_num)).mp h]; norm_num

example := primer5_baker (2000 / 17) (by norm_num [uporZice])

/-! ## Pogoste napake -/

/-- Pogosta napaka: I = R/U bi z večjim uporom rasel (U > 0) in bi pri 20 Ω in 10 V dal 2, pravi tok je 10/20 = 0,5.
trditev: FIZ-SS-2/elektricni-tok#zamenjava-formul
besedilo: »»$I = \dfrac{R}{U} = \dfrac{20}{10} = 2\,\text{A}$.« Večji upor bi tako dal večji tok, kar je v nasprotju« -/
theorem zamenjava_formul : (20 / 10 : ℝ) = 2 ∧ (∀ U R R' : ℝ, 0 < U → R < R' → R / U < R' / U) ∧ (10 / 20 : ℝ) ≠ 2 :=
  ⟨by norm_num, fun _ _ _ hU h => div_lt_div_of_pos_right h hU, by norm_num⟩

example := zamenjava_formul.2.1 10 20 30 (by norm_num) (by norm_num)

/-- Pogosta napaka: 12·3 = 36, pravi tok iz 12 = I·3 je 4.
trditev: FIZ-SS-2/elektricni-tok#mnozenje
besedilo: »Tako dobiš pri $12\,\text{V}$ in $3\,\Omega$ kar $36\,\text{A}$« -/
theorem mnozenje : (12 * 3 : ℝ) = 36 ∧ ∀ I : ℝ, 12 = I * 3 → I = 4 ∧ I ≠ 36 := by
  refine ⟨by norm_num, fun I h => ?_⟩
  have : I = 4 := by linarith
  subst this; norm_num

example := mnozenje.2 4 (by norm_num)

/-- Pogosta napaka: ob podvojeni napetosti se podvoji tok, U/I ostane enak (U ≠ 0).
trditev: FIZ-SS-2/elektricni-tok#vecji-upor
besedilo: »Pri kovinskem uporniku se ob podvojeni napetosti podvoji tok, $U/I$ pa ostane enak.« -/
theorem vecji_upor (I : ℝ → ℝ) (R U : ℝ) (hR : R ≠ 0) (hU : U ≠ 0) (h : Ohmski I R) :
    I (2 * U) = 2 * I U ∧ 2 * U / I (2 * U) = U / I U ∧ U / I U = R := by
  have e := ohmski_tok hR h
  refine ⟨by rw [e, e]; ring, ?_, ?_⟩ <;> simp only [e] <;> field_simp

example := vecji_upor (fun U => U / 20) 20 12 (by norm_num) (by norm_num) (ohmski_zgled (by norm_num))

/-- Pogosta napaka: 2 kΩ = 2000 Ω, 6/2000 = 0,003 A = 3 mA; brez pretvorbe bi dobili 6/2 = 3.
trditev: FIZ-SS-2/elektricni-tok#pozabljena-pretvorba
besedilo: »Kilo pomeni tisoč, zato je $2\,\text{k}\Omega = 2000\,\Omega$ in $I = 0{,}003\,\text{A} = 3\,\text{mA}$.« -/
theorem pozabljena_pretvorba (k m I : ℝ) (hk : k = 1000) (hm : m = 0.001) (h : 6 = I * (2 * k)) :
    2 * k = 2000 ∧ I = 0.003 ∧ I = 3 * m ∧ I ≠ 6 / 2 := by
  subst hk hm
  have : I = 0.003 := by linarith
  subst this; norm_num

example := pozabljena_pretvorba 1000 0.001 0.003 rfl rfl (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: tri oblike Ohmovega zakona (R ≠ 0, I ≠ 0).
trditev: FIZ-SS-2/elektricni-tok#povzetek-ohm
besedilo: »Ohmov zakon: $U = I \cdot R$, torej $I = \dfrac{U}{R}$ in $R = \dfrac{U}{I}$.« -/
theorem povzetek_ohm (U I R : ℝ) (hR : R ≠ 0) (hI : I ≠ 0) (h : U = I * R) : I = U / R ∧ R = U / I :=
  ⟨(ohmov_zakon U I R hR hI).1.mp h, (ohmov_zakon U I R hR hI).2.mp h⟩

example := povzetek_ohm 12 0.6 20 (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: tok je sorazmeren z napetostjo (I(c·U) = c·I(U)), graf je premica I = U/R skozi izhodišče.
trditev: FIZ-SS-2/elektricni-tok#povzetek-premica
besedilo: »je tok sorazmeren z napetostjo, graf $I(U)$ je premica skozi izhodišče.« -/
theorem povzetek_premica (I : ℝ → ℝ) (R : ℝ) (hR : R ≠ 0) (h : Ohmski I R) :
    (∀ c U, I (c * U) = c * I U) ∧ (∀ U, I U = 1 / R * U) ∧ I 0 = 0 := by
  have e := ohmski_tok hR h
  exact ⟨fun c U => by rw [e, e]; ring, fun U => by rw [e]; ring, by rw [e, zero_div]⟩

example := povzetek_premica _ 20 (by norm_num) (ohmski_zgled (by norm_num))

/-- Povzetek: upor žice R = ζ·l/S; enakovredno je specifični upor ζ = R·S/l (l, S ≠ 0), torej lastnost snovi, izražena z merjenimi količinami.
trditev: FIZ-SS-2/elektricni-tok#povzetek-zica
besedilo: »Upor žice: $R = \dfrac{\zeta\,l}{S}$; $\zeta$ je specifični upor snovi v $\Omega\,\text{m}$.« -/
theorem povzetek_zica (R ζ l S : ℝ) (hl : l ≠ 0) (hS : S ≠ 0) : R = ζ * l / S ↔ ζ = R * S / l := by
  rw [eq_div_iff hS, eq_div_iff hl, eq_comm]

example := povzetek_zica 5 1 5 1 (by norm_num) one_ne_zero

/-! ## Z analogijo, Bolj natančno -/

/-- Z analogijo: pri stalnem R > 0 tok raste sorazmerno z napetostjo.
trditev: FIZ-SS-2/elektricni-tok#sorazmeren-u
besedilo: »To je $I \sim U$ pri stalnem $R$.« -/
theorem sorazmeren_u (R : ℝ) (hR : R ≠ 0) : ∃ k : ℝ, k ≠ 0 ∧ ∀ U I : ℝ, U = I * R → I = k * U :=
  ⟨1 / R, one_div_ne_zero hR, fun U I h => by rw [(ohm_tok hR).mp h]; ring⟩

example := sorazmeren_u 20 (by norm_num)

/-- Z analogijo: pri stalni U je tok sorazmeren z 1/R; dvakraten upor da polovičen tok.
trditev: FIZ-SS-2/elektricni-tok#sorazmeren-r
besedilo: »To je $I \sim \dfrac{1}{R}$ pri stalnem $U$.« -/
theorem sorazmeren_r (U R I J : ℝ) (hR : R ≠ 0) (h : U = I * R) (h' : U = J * (2 * R)) : I = U * (1 / R) ∧ J = I / 2 := by
  refine ⟨by rw [(ohm_tok hR).mp h]; ring, mul_right_cancel₀ hR (by linarith)⟩

example := sorazmeren_r 12 20 0.6 0.3 (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: ζ·(l/S) je isti upor kot ζ·l/S.
trditev: FIZ-SS-2/elektricni-tok#natancno-zica
besedilo: »$$R = \zeta \cdot \frac{l}{S},$$« -/
theorem natancno_zica (R ζ l S : ℝ) (h : R = uporZice ζ l S) : R = ζ * (l / S) := by rw [h, uporZice, mul_div_assoc]

example := natancno_zica 5 1 5 1 (by norm_num [uporZice])

/-- Bolj natančno: dvakratna dolžina in dvakraten presek.
trditev: FIZ-SS-2/elektricni-tok#natancno-dvakrat
besedilo: »Dvakrat daljša žica ima dvakrat večji upor, dvakrat večji presek pa polovični upor.« -/
theorem natancno_dvakrat (ζ l S : ℝ) : uporZice ζ (2 * l) S = 2 * uporZice ζ l S ∧
    uporZice ζ l (2 * S) = uporZice ζ l S / 2 := by
  constructor <;> simp only [uporZice, div_eq_mul_inv, mul_inv] <;> ring

/-- Bolj natančno: če se količnik U/I pri dveh napetostih (I ≠ 0) razlikuje, noben stalen upor R ne ustreza, graf torej ni premica
skozi izhodišče. (Da je tako pri diodi, je izkustvo.)
trditev: FIZ-SS-2/elektricni-tok#ni-premica
besedilo: »graf $I(U)$ ni premica: količnik $U/I$ se spreminja z napetostjo.« -/
theorem ni_premica (I : ℝ → ℝ) (U₁ U₂ : ℝ) (h₁ : I U₁ ≠ 0) (h₂ : I U₂ ≠ 0) (h : U₁ / I U₁ ≠ U₂ / I U₂) :
    (¬ ∃ R, Ohmski I R) ∧ ¬ ∃ k : ℝ, ∀ U, I U = k * U := by
  constructor
  · rintro ⟨R, hR⟩
    refine h ?_
    rw [div_eq_div_iff h₁ h₂]
    linear_combination I U₂ * hR U₁ - I U₁ * hR U₂
  · rintro ⟨k, hk⟩
    have hk0 : k ≠ 0 := by rintro rfl; exact h₁ (by rw [hk, zero_mul])
    have a : U₁ ≠ 0 := by rintro rfl; exact h₁ (by rw [hk, mul_zero])
    have b : U₂ ≠ 0 := by rintro rfl; exact h₂ (by rw [hk, mul_zero])
    refine h ?_
    rw [hk, hk]; field_simp

example := ni_premica (fun U => U ^ 2) 1 2 (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz (kovinski upornik), prva trditev drži.
trditev: FIZ-SS-2/elektricni-tok#kviz-premica
besedilo: »tok je premo sorazmeren z napetostjo, zato je graf premica skozi izhodišče.« -/
theorem kviz_premica (I : ℝ → ℝ) (R : ℝ) (hR : R ≠ 0) (h : Ohmski I R) : ∃ k : ℝ, ∀ U, I U = k * U :=
  ⟨1 / R, (povzetek_premica I R hR h).2.1⟩

example := kviz_premica _ 20 (by norm_num) (ohmski_zgled (by norm_num))

/-- Kviz (kovinski upornik), druga trditev drži: U/I = R pri vsaki napetosti U ≠ 0, pri Maji 20.
trditev: FIZ-SS-2/elektricni-tok#kviz-kolicnik
besedilo: »Ta trditev drži: ravno ta stalni količnik je upor, pri Maji je bil vedno $20\,\Omega$.« -/
theorem kviz_kolicnik (I : ℝ → ℝ) (h : Ohmski I 20) (U : ℝ) (hU : U ≠ 0) : U / I U = 20 :=
  (vecji_upor I 20 U (by norm_num) hU h).2.2

example := kviz_kolicnik _ (ohmski_zgled (by norm_num)) 3 (by norm_num)

/-- Kviz (kovinski upornik), rešitev: podvojena napetost podvoji tok, upor U/I ostane enak in se ne podvoji.
trditev: FIZ-SS-2/elektricni-tok#kviz-upor-stalen
besedilo: »Ko podvojimo napetost, se podvoji tok, upor $\dfrac{U}{I}$ pa ostane enak.« -/
theorem kviz_upor_stalen (I : ℝ → ℝ) (R U : ℝ) (hR : R ≠ 0) (hU : U ≠ 0) (h : Ohmski I R) :
    I (2 * U) = 2 * I U ∧ 2 * U / I (2 * U) = U / I U ∧ 2 * U / I (2 * U) ≠ 2 * (U / I U) := by
  obtain ⟨a, b, c⟩ := vecji_upor I R U hR hU h
  refine ⟨a, b, fun hc => hR ?_⟩
  rw [b, c] at hc; linarith

example := kviz_upor_stalen (fun U => U / 20) 20 12 (by norm_num) (by norm_num) (ohmski_zgled (by norm_num))

/-- Kviz (podaljšek), rešitev: 25 m bakra s presekom 1,5 mm².
trditev: FIZ-SS-2/elektricni-tok#kviz-podaljsek
besedilo: »$R = \dfrac{\zeta\,l}{S} = \dfrac{1{,}7 \cdot 10^{-8}\,\Omega\,\text{m} \cdot 25\,\text{m}}{1{,}5 \cdot 10^{-6}\,\text{m}^2} \approx 0{,}28\,\Omega$.« -/
theorem kviz_podaljsek : uporZice (1.7 * 10 ^ (-8 : ℤ)) 25 (1.5 * (10 ^ (-3 : ℤ)) ^ 2) =
      1.7 * 10 ^ (-8 : ℤ) * 25 / (1.5 * 10 ^ (-6 : ℤ)) ∧
    |(1.7 * 10 ^ (-8 : ℤ) * 25 / (1.5 * 10 ^ (-6 : ℤ)) : ℝ) - 0.28| < 0.005 := by
  refine ⟨by norm_num [uporZice], by rw [abs_lt]; norm_num⟩

/-- Kviz (podaljšek), napačni odgovor 2,8·10⁻⁷: S = 1,5 namesto 1,5·10⁻⁶.
trditev: FIZ-SS-2/elektricni-tok#kviz-podaljsek-mm
besedilo: »Preseka nisi pretvoril v $\text{m}^2$: $1{,}5\,\text{mm}^2 = 1{,}5 \cdot 10^{-6}\,\text{m}^2$.« -/
theorem kviz_podaljsek_mm : (1.5 * (10 ^ (-3 : ℤ)) ^ 2 : ℝ) = 1.5 * 10 ^ (-6 : ℤ) ∧
    |uporZice (1.7 * 10 ^ (-8 : ℤ)) 25 1.5 - 2.8 * 10 ^ (-7 : ℤ)| < 0.05 * 10 ^ (-7 : ℤ) ∧
    uporZice (1.7 * 10 ^ (-8 : ℤ)) 25 1.5 ≠ uporZice (1.7 * 10 ^ (-8 : ℤ)) 25 (1.5 * 10 ^ (-6 : ℤ)) := by
  refine ⟨by norm_num, by rw [abs_lt]; norm_num [uporZice], by norm_num [uporZice]⟩

/-- Kviz (podaljšek), napačni odgovor 6,4·10⁻¹³: množenje s presekom; upor z večjim presekom pada.
trditev: FIZ-SS-2/elektricni-tok#kviz-podaljsek-mnozenje
besedilo: »Presek si pomnožil. Večji presek pomeni manjši upor, zato s presekom delimo.« -/
theorem kviz_podaljsek_mnozenje :
    |(1.7 * 10 ^ (-8 : ℤ) * 25 * (1.5 * 10 ^ (-6 : ℤ)) : ℝ) - 6.4 * 10 ^ (-13 : ℤ)| < 0.05 * 10 ^ (-13 : ℤ) ∧
    ∀ ζ l S S' : ℝ, 0 < ζ → 0 < l → 0 < S → S < S' → uporZice ζ l S' < uporZice ζ l S := by
  refine ⟨by rw [abs_lt]; norm_num, fun ζ l S S' h1 h2 h3 h4 => ?_⟩
  exact div_lt_div_of_pos_left (mul_pos h1 h2) h3 h4

example := kviz_podaljsek_mnozenje.2 1 1 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz (žarnica), rešitev: v 5 s steče 10 As.
trditev: FIZ-SS-2/elektricni-tok#kviz-zarnica
besedilo: »Tok je naboj na enoto časa: $I = \dfrac{10\,\text{As}}{5\,\text{s}} = 2\,\text{A}$.« -/
theorem kviz_zarnica (q : ℝ → ℝ) (I : ℝ) (h : ∀ s, HasDerivAt q I s) (h0 : q 0 = 0) (he : q 5 = 10) :
    I = 10 / 5 ∧ (10 / 5 : ℝ) = 2 := ⟨primer1_tok q I 10 5 h h0 he (by norm_num), by norm_num⟩

example := kviz_zarnica (fun x => 2 * x) 2 (naboj_zgled 2) (by norm_num) (by norm_num)

/-- Kviz (žarnica), napačni odgovor 50 = 10·5.
trditev: FIZ-SS-2/elektricni-tok#kviz-zarnica-mnozenje
besedilo: »Naboj in čas si pomnožil. Tok je naboj *na* sekundo, zato naboj delimo s časom.« -/
theorem kviz_zarnica_mnozenje : (10 * 5 : ℝ) = 50 ∧ (50 : ℝ) ≠ 10 / 5 := by norm_num

/-- Kviz (žarnica), napačni odgovor 0,5 = 5/10.
trditev: FIZ-SS-2/elektricni-tok#kviz-zarnica-obratno
besedilo: »Delil si čas z nabojem.« -/
theorem kviz_zarnica_obratno : (5 / 10 : ℝ) = 0.5 ∧ (0.5 : ℝ) ≠ 10 / 5 := by norm_num

/-- Kviz (grelec 60 Ω), napačna misel: pri isti napetosti U ≠ 0 različna upora dasta različna tokova; tok je odvisen od obeh.
trditev: FIZ-SS-2/elektricni-tok#kviz-odvisen-od-obeh
besedilo: »Tok je odvisen od obeh, $I = \dfrac{U}{R}$.« -/
theorem kviz_odvisen_od_obeh : (∀ U I R : ℝ, R ≠ 0 → (U = I * R ↔ I = U / R)) ∧
    (∀ U R R' : ℝ, U ≠ 0 → R ≠ 0 → R' ≠ 0 → R ≠ R' → U / R ≠ U / R') ∧
    ∀ U U' R : ℝ, R ≠ 0 → U ≠ U' → U / R ≠ U' / R := by
  refine ⟨fun U I R h => ohm_tok h, fun U R R' hU hR hR' h he => h ?_, fun U U' R hR h he => h ?_⟩
  · rw [div_eq_div_iff hR hR'] at he
    exact (mul_left_cancel₀ hU he).symm
  · exact (div_left_inj₀ hR).mp he

example := kviz_odvisen_od_obeh.1 12 0.6 20 (by norm_num)
example := kviz_odvisen_od_obeh.2.1 12 20 60 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := kviz_odvisen_od_obeh.2.2 12 24 20 (by norm_num) (by norm_num)

/-- Kviz (grelec 60 Ω), napačni odgovor »polovica«: 60 = 3·20, tok je trikrat manjši.
trditev: FIZ-SS-2/elektricni-tok#kviz-potrojil
besedilo: »Upor se ni podvojil, ampak potrojil: $60\,\Omega$ je trikrat $20\,\Omega$, zato je tok trikrat manjši.« -/
theorem kviz_potrojil (I J : ℝ) (h : 12 = I * 20) (h' : 12 = J * 60) : (60 : ℝ) = 3 * 20 ∧ J = I / 3 ∧ J ≠ I / 2 := by
  have a : I = 0.6 := by linarith
  have b : J = 0.2 := by linarith
  subst a b; norm_num

example := kviz_potrojil 0.6 0.2 (by norm_num) (by norm_num)

/-- Kviz (grelec 60 Ω), rešitev: pri stalni U trikratni upor da tretjino toka; 0,60 A → 0,20 A.
trditev: FIZ-SS-2/elektricni-tok#kviz-tretjina
besedilo: »Pri stalni napetosti je tok obratno sorazmeren z uporom. Trikrat večji upor da trikrat manjši tok: $0{,}60\,\text{A}$ pade na $\dfrac{12\,\text{V}}{60\,\Omega} = 0{,}20\,\text{A}$.« -/
theorem kviz_tretjina : (∀ U R : ℝ, U / (3 * R) = U / R / 3) ∧ (12 / 20 : ℝ) = 0.60 ∧ (12 / 60 : ℝ) = 0.20 := by
  refine ⟨fun U R => ?_, by norm_num, by norm_num⟩
  rw [div_div, mul_comm]

/-- Kviz (Nik), rešitev: 4 kΩ = 4000 Ω, tok 0,003 A = 3 mA.
trditev: FIZ-SS-2/elektricni-tok#kviz-nik
besedilo: »Nik je v koraku 2 pozabil pretvoriti kiloohme: $4\,\text{k}\Omega = 4000\,\Omega$. Pravilno je $I = \dfrac{12\,\text{V}}{4000\,\Omega} = 0{,}003\,\text{A} = 3\,\text{mA}$.« -/
theorem kviz_nik (k m I : ℝ) (hk : k = 1000) (hm : m = 0.001) (h : 12 = I * (4 * k)) :
    4 * k = 4000 ∧ I = 12 / 4000 ∧ (12 / 4000 : ℝ) = 0.003 ∧ I = 3 * m := by
  subst hk hm
  have : I = 0.003 := by linarith
  subst this; norm_num

example := kviz_nik 1000 0.001 0.003 rfl rfl (by norm_num)

/-- Kviz (Nik), napaka: 12/4 = 3 je tisočkrat toliko kot 12/4000; pri uporu nad 1000 Ω je tok pri 12 V precej pod 1 A.
trditev: FIZ-SS-2/elektricni-tok#kviz-nik-tisockrat
besedilo: »Upor je več tisoč ohmov, napetost le $12\,\text{V}$, zato mora teči veliko manj kot $1\,\text{A}$. Rezultat $3\,\text{A}$ je tisočkrat prevelik.« -/
theorem kviz_nik_tisockrat : (12 / 4 : ℝ) = 3 ∧ (12 / 4 : ℝ) = 1000 * (12 / 4000) ∧
    ∀ R : ℝ, 1000 < R → 12 / R < 0.012 := by
  refine ⟨by norm_num, by norm_num, fun R h => ?_⟩
  rw [div_lt_iff₀ (by linarith)]; linarith

example := kviz_nik_tisockrat.2.2 4000 (by norm_num)

/-- Kviz (graf), rešitev: točka (8 V; 0,2 A) da 40 Ω; ker je graf premica skozi izhodišče, da vsaka točka (U ≠ 0) isti upor.
trditev: FIZ-SS-2/elektricni-tok#kviz-graf
besedilo: »Točka leži pri $8\,\text{V}$ in $0{,}2\,\text{A}$, zato je $R = \dfrac{8\,\text{V}}{0{,}2\,\text{A}} = 40\,\Omega$. Ker je graf premica skozi izhodišče, da vsaka točka enak upor.« -/
theorem kviz_graf (I : ℝ → ℝ) (k : ℝ) (hk : ∀ U, I U = k * U) (h8 : I 8 = 0.2) :
    8 / I 8 = 8 / 0.2 ∧ (8 / 0.2 : ℝ) = 40 ∧ ∀ U, U ≠ 0 → U / I U = 40 := by
  have : k = 0.025 := by rw [hk] at h8; linarith
  subst this
  refine ⟨by rw [h8], by norm_num, fun U hU => ?_⟩
  rw [hk]; field_simp; norm_num

example := kviz_graf (fun U => 0.025 * U) 0.025 (fun _ => rfl) (by norm_num)

/-- Kviz (graf), napačni odgovor 0,025 = 0,2/8.
trditev: FIZ-SS-2/elektricni-tok#kviz-graf-obratno
besedilo: »Delil si tok z napetostjo. Upor je $\dfrac{U}{I}$, ne $\dfrac{I}{U}$.« -/
theorem kviz_graf_obratno : (0.2 / 8 : ℝ) = 0.025 ∧ (0.2 / 8 : ℝ) ≠ 8 / 0.2 := by norm_num

/-- Kviz (graf), napačni odgovor 4 = 8/2.
trditev: FIZ-SS-2/elektricni-tok#kviz-graf-decimalka
besedilo: »Tok si vzel kot $2$ namesto $0{,}2\,\text{A}$.« -/
theorem kviz_graf_decimalka : (8 / 2 : ℝ) = 4 ∧ (8 / 2 : ℝ) ≠ 8 / 0.2 := by norm_num

/-- Kviz (graf), napačni odgovor 1,6 = 8·0,2.
trditev: FIZ-SS-2/elektricni-tok#kviz-graf-mnozenje
besedilo: »Napetost in tok si pomnožil.« -/
theorem kviz_graf_mnozenje : (8 * 0.2 : ℝ) = 1.6 ∧ (8 * 0.2 : ℝ) ≠ 8 / 0.2 := by norm_num

end Evklid.Lekcije.FIZ_SS_2.ElektricniTok
