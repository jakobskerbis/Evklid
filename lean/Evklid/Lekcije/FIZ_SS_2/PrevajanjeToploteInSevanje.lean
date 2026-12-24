/-
vir: content/lessons/FIZ-SS-2/prevajanje-toplote-in-sevanje.md
sha256: 18d896d2b4fd0379213e24b650d4bf82a99aae463822ea96a106d206fa870d54
Model: količine so realna števila v osnovnih enotah SI (W, m, m², K), enote so izpuščene. `Pr lam S d x` je toplotni tok skozi
plast (λ, ploščina, debelina, razlika temperatur); obrazec je izpeljan iz sorazmernosti v tabeli lekcije. Stefanov zakon je
privzet kot naravni zakon: `Sev S T` = σST⁴ je izsevani tok črnega telesa, σ = 5,67·10⁻⁸ (`sig`), `Neto S T To` razlika med
izsevanim in prejetim tokom. `K t` = t + 273; absolutne temperature so ≥ 0. Toplotni upor plasti je `Upor` = d/(λS).
»≈« je dokazan z mejami na zapisana mesta.
Ni v Leanu: Stefanov zakon in prevodnosti snovi (izkustvo, meritve), da je koža črno telo, prenos s trki delcev, konvekcija,
Tyndallov poskus kot zgodovina, delovanje reševalne folije, občutek mraza, meja vročine, simulacija, risbe.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.FIZ_SS_2.PrevajanjeToploteInSevanje

/-- Toplotni tok skozi plast s prevodnostjo lam, ploščino S, debelino d in razliko temperatur x. -/
noncomputable def Pr (lam S d x : ℝ) : ℝ := lam * S * x / d
/-- Stefanova konstanta. -/
noncomputable def sig : ℝ := 5.67 / 10 ^ 8
/-- Tok, ki ga izseva črno telo s površino S in absolutno temperaturo T. -/
noncomputable def Sev (S T : ℝ) : ℝ := sig * S * T ^ 4
/-- Izsevani tok minus tok, prejet od okolice s temperaturo To. -/
noncomputable def Neto (S T To : ℝ) : ℝ := Sev S T - Sev S To
/-- Absolutna temperatura za t stopinj Celzija. -/
def K (t : ℝ) : ℝ := t + 273
/-- Toplotni upor plasti. -/
noncomputable def Upor (lam S d : ℝ) : ℝ := d / (lam * S)

/-- pomozno -/
theorem sig_pos : 0 < sig := by norm_num [sig]

/-- pomozno -/
theorem cetrta {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) : x ^ 4 < y ^ 4 ↔ x < y := pow_lt_pow_iff_left₀ hx hy (by norm_num)

/-! ## Uvod in prevajanje -/

/-- Uvod: temperaturi v kelvinih; v °C se temperatura poveča manj kot trikrat, četrta potenca razmerja v K je blizu 12.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#stefanovo-razmerje
besedilo: »Stefan je temperaturi zapisal v kelvinih: $798\,\mathrm{K}$ in $1473\,\mathrm{K}$. Razmerje je približno $1{,}85$, njegova četrta potenca pa okoli $11{,}6$.« -/
theorem stefan_razmerje : K 525 = 798 ∧ K 1200 = 1473 ∧ |(1473 / 798 : ℝ) - 1.85| < 0.005 ∧
    |(1473 / 798 : ℝ) ^ 4 - 11.6| < 0.05 ∧ (1200 / 525 : ℝ) < 3 := by norm_num [K, abs_lt]

/-- Uvod: tok, sorazmeren s četrto potenco absolutne temperature, se pri Tyndallovih temperaturah poveča skoraj 12-krat.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#stefanov-zakon-uvod
besedilo: »izsevani tok je sorazmeren s četrto potenco absolutne temperature.« -/
theorem stefan_uvod (f : ℝ → ℝ) (c : ℝ) (hc : c ≠ 0) (h : ∀ T, f T = c * T ^ 4) : (∀ a T, f (a * T) = a ^ 4 * f T) ∧
    11.5 < f (K 1200) / f (K 525) ∧ f (K 1200) / f (K 525) < 12 := by
  refine ⟨fun a T => by rw [h, h]; ring, ?_⟩
  rw [h, h, mul_div_mul_left _ _ hc]; norm_num [K]

example := stefan_uvod (fun T => 2 * T ^ 4) 2 (by norm_num) (fun _ => rfl)

/-- Toplotni tok je toplota na sekundo: pri stalnem toku P preide v času t > 0 toplota Q = Pt.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#toplotni-tok
besedilo: »$$P = \frac{Q}{t}$$« -/
theorem toplotni_tok (P Q t : ℝ) (ht : 0 < t) : Q = P * t ↔ P = Q / t := by rw [eq_div_iff ht.ne']; exact eq_comm

example := toplotni_tok 2 6 3 (by norm_num)

/-- Tabela: dvojna ploščina, dvojna razlika temperatur, dvojna debelina.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#tabela-toka
besedilo: »| ploščina $\times 2$ | $\times 2$ | | temperaturna razlika $\times 2$ | $\times 2$ | | debelina $\times 2$ | $\div 2$ |« -/
theorem tabela (lam S d x : ℝ) : Pr lam (2 * S) d x = 2 * Pr lam S d x ∧ Pr lam S d (2 * x) = 2 * Pr lam S d x ∧
    Pr lam S (2 * d) x = Pr lam S d x / 2 := by
  unfold Pr
  refine ⟨by ring, by ring, ?_⟩
  rw [mul_comm 2 d, ← div_div]

/-- Premisli: manjša ploščina kože, manjša izguba (λ, d, ΔT > 0).
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#klopcic
besedilo: »Pri enaki temperaturni razliki in debelini je toplotni tok sorazmeren s ploščino, zato je izguba manjša.« -/
theorem klopcic (lam S S' d x : ℝ) (hl : 0 < lam) (hd : 0 < d) (hx : 0 < x) (h : S' < S) : (∀ a, Pr lam (a * S) d x =
    a * Pr lam S d x) ∧ Pr lam S' d x < Pr lam S d x := by
  unfold Pr
  refine ⟨fun a => by ring, div_lt_div_of_pos_right ?_ hd⟩
  nlinarith [mul_pos (mul_pos hl hx) (sub_pos.2 h)]

example := klopcic 1 2 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Tok P(S, ΔT, d), sorazmeren s S in ΔT ter obratno sorazmeren z d (kot v tabeli); λ = P(1, 1, 1).
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#prevajanje
besedilo: »$$P = \frac{\lambda S \Delta T}{d}$$« -/
theorem prevajanje (P : ℝ → ℝ → ℝ → ℝ) (lam : ℝ) (hS : ∀ a S x d, P (a * S) x d = a * P S x d)
    (hx : ∀ a S x d, P S (a * x) d = a * P S x d) (hd : ∀ a S x d, 0 < a → P S x (a * d) = P S x d / a) (hl : P 1 1 1 = lam)
    (S x d : ℝ) (h0 : 0 < d) : P S x d = lam * S * x / d := by
  have e₁ := hS S 1 x d
  have e₂ := hx x 1 1 d
  have e₃ := hd d 1 1 1 h0
  rw [mul_one] at e₁ e₂ e₃
  rw [e₁, e₂, e₃, hl]; ring

example := prevajanje (fun S x d => 3 * S * x / d) 3 (fun _ _ _ _ => by ring) (fun _ _ _ _ => by ring)
  (fun a S x d _ => by rw [mul_comm a d, div_div]) (by norm_num) 1 2 4 (by norm_num)

/-- Razlika temperatur je v obeh lestvicah enaka, zato je enak tudi tok.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#razlika-lestvici
besedilo: »Razliko temperatur lahko vstaviš v kelvinih ali stopinjah Celzija, saj je razlika v obeh enaka.« -/
theorem razlika (lam S d s t : ℝ) : K t - K s = t - s ∧ Pr lam S d (K t - K s) = Pr lam S d (t - s) := by
  have e : K t - K s = t - s := by unfold K; ring
  exact ⟨e, by rw [e]⟩

/-! ## Sevanje -/

/-- Gostota toka je izsevani tok na enoto površine (S > 0); iz P = σST⁴ je j = σT⁴.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#gostota-toka
besedilo: »$$j = \sigma T^4$$« -/
theorem gostota (P j S T : ℝ) (hS : 0 < S) (hP : P = Sev S T) (hj : j = P / S) : j = sig * T ^ 4 := by
  rw [hj, hP, Sev]; field_simp

example := gostota (Sev 2 3) (sig * 3 ^ 4) 2 3 (by norm_num) rfl (by unfold Sev; ring)

/-- Celotni tok telesa s površino S in enakomerno gostoto toka j = σT⁴.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#izsevani-tok
besedilo: »$$P = \sigma S T^4$$« -/
theorem izsevani (P j S T : ℝ) (hj : j = sig * T ^ 4) (hP : P = j * S) : P = sig * S * T ^ 4 := by rw [hP, hj]; ring

example := izsevani (sig * 3 ^ 4 * 2) (sig * 3 ^ 4) 2 3 rfl rfl

/-- Dvakratna in trikratna absolutna temperatura.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#cetrta-potenca
besedilo: »Četrta potenca je močna. Pri dvakrat višji absolutni temperaturi telo izseva $2^4 = 16$-krat več, pri trikrat višji $81$-krat več.« -/
theorem cetrta_potenca (S T : ℝ) : Sev S (2 * T) = 2 ^ 4 * Sev S T ∧ (2 : ℝ) ^ 4 = 16 ∧ Sev S (2 * T) = 16 * Sev S T ∧
    Sev S (3 * T) = 81 * Sev S T := by
  unfold Sev; exact ⟨by ring, by norm_num, by ring, by ring⟩

/-- Telo s površino S izseva σST⁴ in od okolice prejme σST_o⁴; izgubi razliko.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#neto-tok
besedilo: »$$P = \sigma S\,(T^4 - T_o^4)$$« -/
theorem neto (P Pi Pp S T To : ℝ) (hi : Pi = Sev S T) (hp : Pp = Sev S To) (h : P = Pi - Pp) :
    P = sig * S * (T ^ 4 - To ^ 4) := by rw [h, hi, hp]; unfold Sev; ring

example := neto (Sev 1 2 - Sev 1 1) (Sev 1 2) (Sev 1 1) 1 2 1 rfl rfl rfl

/-- Premisli: enaki temperaturi, T > 0, S > 0; izsevani tok ni nič in je enak prejetemu.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#enaki-temperaturi
besedilo: »Toplotni tok je nič, ker je $T^4 - T_o^4 = 0$. Koža pa seva naprej: v vsaki sekundi izseva prav toliko, kolikor prejme od sten.« -/
theorem enaki (S T To : ℝ) (hS : 0 < S) (hT : 0 < T) (h : To = T) : T ^ 4 - To ^ 4 = 0 ∧ Neto S T To = 0 ∧ 0 < Sev S T ∧
    Sev S T = Sev S To := by
  subst h
  exact ⟨sub_self _, sub_self _, mul_pos (mul_pos sig_pos hS) (pow_pos hT 4), rfl⟩

example := enaki 1.8 306 306 (by norm_num) (by norm_num) rfl

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1: 1 mm = 10⁻³ m, 1 cm² = (10⁻²)² m².
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#obkladek-enote
besedilo: »$d = 0{,}003\,\mathrm{m}$, $S = 0{,}015\,\mathrm{m^2}$.« -/
theorem obkladek_enote : (3 * (1 / 1000) : ℝ) = 0.003 ∧ (150 * (1 / 100) ^ 2 : ℝ) = 0.015 := by norm_num

/-- Primer 1, korak 2.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#obkladek-razlika
besedilo: »Razlika temperatur: $\Delta T = 32 - 0 = 32\,\mathrm{K}$ (razlika je v °C in K enaka).« -/
theorem obkladek_razlika : (32 - 0 : ℝ) = 32 ∧ K 32 - K 0 = 32 := by norm_num [K]

/-- Primer 1, korak 3.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#obkladek
besedilo: »$P = \dfrac{0{,}06 \cdot 0{,}015 \cdot 32}{0{,}003} = 9{,}6\,\mathrm{W}$.« -/
theorem obkladek : Pr 0.06 (150 * (1 / 100) ^ 2) (3 * (1 / 1000)) (32 - 0) = 0.06 * 0.015 * 32 / 0.003 ∧
    Pr 0.06 (150 * (1 / 100) ^ 2) (3 * (1 / 1000)) (32 - 0) = 9.6 := by norm_num [Pr]

/-- Primer 1, odgovor: ko se koža ohladi s t₁ na t₂ (led ima 0 °C), se tok zmanjša.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#obkladek-odgovor
besedilo: »iz kolena na začetku odteka približno $9{,}6\,\mathrm{W}$. Ko se koža ohladi, se tok zmanjša.« -/
theorem obkladek_odgovor (t₁ t₂ : ℝ) (h : t₂ < t₁) : Pr 0.06 0.015 0.003 (32 - 0) = 9.6 ∧
    Pr 0.06 0.015 0.003 (t₂ - 0) < Pr 0.06 0.015 0.003 (t₁ - 0) := by
  norm_num [Pr]; linarith

example := obkladek_odgovor 32 20 (by norm_num)

/-- Primer 2, korak 1.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#koza-kelvini
besedilo: »$T = 33 + 273 = 306\,\mathrm{K}$.« -/
theorem koza_k : K 33 = 33 + 273 ∧ K 33 = 306 := by norm_num [K]

/-- Primer 2, korak 2.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#koza-gostota
besedilo: »Gostota toka: $j = 5{,}67 \cdot 10^{-8} \cdot 306^4 \approx 497\,\mathrm{W/m^2}$.« -/
theorem koza_gostota : Sev 1 (K 33) = 5.67 / 10 ^ 8 * 306 ^ 4 ∧ |Sev 1 (K 33) - 497| < 0.5 := by
  norm_num [Sev, sig, K, abs_lt]

/-- Primer 2, korak 3: račun z zaokroženo in s točno gostoto.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#koza-tok
besedilo: »Celotni tok: $P = 497 \cdot 1{,}8 \approx 895\,\mathrm{W}$.« -/
theorem koza_tok : |(497 * 1.8 : ℝ) - 895| < 0.5 ∧ |Sev 1.8 (K 33) - 895| < 0.5 := by norm_num [Sev, sig, K, abs_lt]

/-- Primer 2, odgovor: več kot osemkratnik 100 W.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#koza-odgovor
besedilo: »koža izseva približno $895\,\mathrm{W}$. To je veliko več, kot telo proizvede v mirovanju (približno $100\,\mathrm{W}$)« -/
theorem koza_odgovor : |Sev 1.8 (K 33) - 895| < 0.5 ∧ 8 * 100 < Sev 1.8 (K 33) := by norm_num [Sev, sig, K, abs_lt]

/-- Primer 3, obrnjeni Stefanov zakon za T, j ≥ 0; četrti koren je dvakratni kvadratni.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#toplomer-obrazec
besedilo: »Iz $j = \sigma T^4$ izrazimo $T = \sqrt[4]{\dfrac{j}{\sigma}}$« -/
theorem toplomer_obrazec (j T : ℝ) (hj : 0 ≤ j) (hT : 0 ≤ T) : (j = sig * T ^ 4 ↔ T = (j / sig) ^ (1 / 4 : ℝ)) ∧
    (j / sig) ^ (1 / 4 : ℝ) = √(√(j / sig)) := by
  have h0 : 0 ≤ j / sig := div_nonneg hj sig_pos.le
  have hk : (j / sig) ^ (1 / 4 : ℝ) = √(√(j / sig)) := by
    rw [Real.sqrt_eq_rpow, Real.sqrt_eq_rpow, ← Real.rpow_mul h0]; norm_num
  refine ⟨?_, hk⟩
  have h4 : (√(√(j / sig))) ^ 4 = j / sig := by
    rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, Real.sq_sqrt (Real.sqrt_nonneg _), Real.sq_sqrt h0]
  rw [hk]
  constructor
  · intro h
    refine (pow_left_inj₀ hT (Real.sqrt_nonneg _) (by norm_num : (4 : ℕ) ≠ 0)).1 ?_
    rw [h4, h]; field_simp [sig_pos.ne']
  · intro h; rw [h, h4]; field_simp [sig_pos.ne']

example := toplomer_obrazec (sig * 300 ^ 4) 300 (by have := sig_pos; positivity) (by norm_num)

/-- Primer 3, korak 2 (na 10⁷ K⁴).
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#toplomer-potenca
besedilo: »$T^4 = \dfrac{537}{5{,}67 \cdot 10^{-8}} \approx 9{,}47 \cdot 10^{9}\,\mathrm{K^4}$.« -/
theorem toplomer_potenca (T : ℝ) (h : 537 = Sev 1 T) : T ^ 4 = 537 / (5.67 / 10 ^ 8) ∧ |T ^ 4 - 9.47 * 10 ^ 9| < 0.005 * 10 ^ 9 := by
  have e : T ^ 4 = 537 / (5.67 / 10 ^ 8) := by norm_num [Sev, sig] at h ⊢; linarith
  exact ⟨e, by rw [e]; norm_num [abs_lt]⟩

/-- Priča: temperatura, pri kateri črno telo izseva 537 W/m².
pomozno -/
theorem prica : ∃ T : ℝ, 0 ≤ T ∧ 537 = Sev 1 T := by
  refine ⟨(537 / sig) ^ (1 / 4 : ℝ), Real.rpow_nonneg (div_nonneg (by norm_num) sig_pos.le) _, ?_⟩
  have := ((toplomer_obrazec 537 _ (by norm_num) (Real.rpow_nonneg (div_nonneg (by norm_num) sig_pos.le) _)).1).2 rfl
  rw [Sev, mul_one]; exact this

example := toplomer_potenca prica.choose prica.choose_spec.2

/-- Primer 3, korak 3: absolutna temperatura T ≥ 0 z izmerjeno gostoto toka 537 W/m² (dvakratni kvadratni koren).
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#toplomer-koren
besedilo: »Četrti koren: $T \approx 312\,\mathrm{K}$ (na kalkulatorju dvakrat zaporedoma koreniš).« -/
theorem toplomer_koren (T : ℝ) (hT : 0 ≤ T) (h : 537 = Sev 1 T) : T = √(√(537 / sig)) ∧ |T - 312| < 0.5 := by
  have e := (toplomer_potenca T h).1
  have o := toplomer_obrazec 537 T (by norm_num) hT
  refine ⟨by rw [← o.2]; exact o.1.1 (by rw [h, Sev, mul_one]), ?_⟩
  have h1 := (cetrta (x := 311.5) (by norm_num) hT).1 (by rw [e]; norm_num)
  have h2 := (cetrta (y := 312.5) hT (by norm_num)).1 (by rw [e]; norm_num)
  rw [abs_lt]; constructor <;> linarith

example := toplomer_koren prica.choose prica.choose_spec.1 prica.choose_spec.2

/-- Primer 3, korak 4.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#toplomer-celzij
besedilo: »V stopinjah Celzija: $312 - 273 = 39\,^\circ\mathrm{C}$.« -/
theorem toplomer_celzij : (312 - 273 : ℝ) = 39 ∧ ∀ t, K t = 312 ↔ t = 39 := by
  refine ⟨by norm_num, fun t => ?_⟩
  unfold K; constructor <;> intro h <;> linarith

/-- Primer 3, odgovor: temperatura je blizu 39 in nad 38 °C; pri 37 °C bi bila gostota toka 524 W/m², 2 do 3 % manjša.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#toplomer-odgovor
besedilo: »bobnič ima približno $39\,^\circ\mathrm{C}$, otrok ima vročino. Za primerjavo: pri $37\,^\circ\mathrm{C}$ bi toplomer izmeril okoli $524\,\mathrm{W/m^2}$, torej le dobra $2\,\%$ manj.« -/
theorem toplomer_odgovor (t : ℝ) (ht : 0 ≤ K t) (h : 537 = Sev 1 (K t)) : |t - 39| < 0.5 ∧ 38 < t ∧ |Sev 1 (K 37) - 524| < 0.5 ∧
    0.02 < 1 - Sev 1 (K 37) / 537 ∧ 1 - Sev 1 (K 37) / 537 < 0.03 := by
  have e := abs_lt.1 (toplomer_koren _ ht h).2
  have k : K t = t + 273 := rfl
  refine ⟨abs_lt.2 ⟨by linarith [e.1], by linarith [e.2]⟩, by linarith [e.1], ?_⟩
  norm_num [Sev, sig, K, abs_lt]

example := toplomer_odgovor (prica.choose - 273) (by simpa [K] using prica.choose_spec.1)
  (by simpa [K] using prica.choose_spec.2)

/-- Primer 4, korak 1.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#novorojencek-kelvini
besedilo: »V kelvinih: $T = 308\,\mathrm{K}$, $T_o = 296\,\mathrm{K}$.« -/
theorem novo_k : K 35 = 308 ∧ K 23 = 296 := by norm_num [K]

/-- Primer 4, korak 2.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#novorojencek-gostoti
besedilo: »Koža izseva $\sigma T^4 \approx 510{,}3\,\mathrm{W/m^2}$, od sten prejme $\sigma T_o^4 \approx 435{,}3\,\mathrm{W/m^2}$.« -/
theorem novo_gostoti : |Sev 1 (K 35) - 510.3| < 0.05 ∧ |Sev 1 (K 23) - 435.3| < 0.05 := by norm_num [Sev, sig, K, abs_lt]

/-- Primer 4, izid: na desetinko vata, z zaokroženo in s točno razliko.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#novorojencek
besedilo: »Razlika je $75{,}0\,\mathrm{W/m^2}$, toplotni tok pa $P = 75{,}0 \cdot 0{,}20 = 15{,}0\,\mathrm{W}$« -/
theorem novo : (510.3 - 435.3 : ℝ) = 75.0 ∧ |Neto 1 (K 35) (K 23) - 75.0| < 0.05 ∧ (75.0 * 0.20 : ℝ) = 15.0 ∧
    |Neto 0.20 (K 35) (K 23) - 15.0| < 0.05 := by norm_num [Neto, Sev, sig, K, abs_lt]

/-! ## Pogoste napake in povzetek -/

/-- Napaka: 33⁴ namesto 306⁴ da več kot 7000-krat premajhen tok; pri 0 °C telo seva.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#napaka-celzij
besedilo: »Kdor vstavi $33^4$ namesto $306^4$, dobi tok, ki je več tisočkrat premajhen. Stefanov zakon velja za absolutno temperaturo, saj pri $0\,^\circ\mathrm{C}$ telo še vedno seva.« -/
theorem napaka_celzij (S : ℝ) (hS : 0 < S) : 7000 * Sev S 33 < Sev S 306 ∧ Sev S 306 < 8000 * Sev S 33 ∧ 0 < Sev S (K 0) := by
  norm_num [Sev, sig, K]
  exact ⟨by linarith, by linarith, by linarith⟩

example := napaka_celzij 1 (by norm_num)

/-- Napaka »dvakrat toplejše«: tok ni premo sorazmeren s T, ampak s T⁴.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#napaka-dvakrat
besedilo: »Sevanje ni premo sorazmerno s temperaturo, ampak s $T^4$. Pri dvakrat višji absolutni temperaturi je tok $16$-krat večji.« -/
theorem napaka_dvakrat (S : ℝ) (hS : 0 < S) : (¬ ∃ k, ∀ T, Sev S T = k * T) ∧ (∃ k, ∀ T, Sev S T = k * T ^ 4) ∧
    ∀ T, Sev S (2 * T) = 16 * Sev S T := by
  refine ⟨fun ⟨k, h⟩ => ?_, ⟨sig * S, fun _ => rfl⟩, fun T => (cetrta_potenca S T).2.2.1⟩
  have h1 := h 1
  have h2 := h 2
  have := mul_pos sig_pos hS
  unfold Sev at h1 h2; norm_num at h1 h2; linarith

example := napaka_dvakrat 1 (by norm_num)

/-- Napaka »kovina je hladnejša«: pri enakih S, d in razliki temperatur da večja prevodnost večji tok.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#napaka-kovina
besedilo: »Kovina ima veliko večjo prevodnost, zato iz roke odvaja večji toplotni tok« -/
theorem napaka_kovina (l₁ l₂ S d x : ℝ) (hS : 0 < S) (hd : 0 < d) (hx : 0 < x) (h : l₁ < l₂) : Pr l₁ S d x < Pr l₂ S d x := by
  unfold Pr
  exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_right h hS) hx) hd

example := napaka_kovina 0.2 400 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Napaka »sevajo le vroča telesa«: vsako telo s T > 0 seva; izgublja natanko tedaj, ko je T⁴ − T_o⁴ > 0, torej T > T_o.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#napaka-samo-vroca
besedilo: »Seva vsako telo, tudi led in ti. Pomembna je razlika med izsevanim in prejetim sevanjem, $T^4 - T_o^4$.« -/
theorem napaka_vroca (S T To : ℝ) (hS : 0 < S) (hT : 0 < T) (hTo : 0 ≤ To) : 0 < Sev S T ∧
    Neto S T To = sig * S * (T ^ 4 - To ^ 4) ∧ (0 < Neto S T To ↔ To < T) := by
  have hc := mul_pos sig_pos hS
  have e : Neto S T To = sig * S * (T ^ 4 - To ^ 4) := by unfold Neto Sev; ring
  refine ⟨mul_pos hc (pow_pos hT 4), e, ?_⟩
  rw [e, mul_pos_iff_of_pos_left hc, sub_pos, cetrta hTo hT.le]

example := napaka_vroca 1 273 200 (by norm_num) (by norm_num) (by norm_num)

/-- Napaka: 1 namesto 0,01 m.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#napaka-centimetri
besedilo: »**Centimetri v formuli za prevajanje.** Če $d = 1\,\mathrm{cm}$ vstaviš kot $1$, dobiš stokrat premajhen tok. Debelino in ploščino najprej pretvori v $\mathrm{m}$ in $\mathrm{m^2}$.« -/
theorem napaka_cm (lam S x : ℝ) : (1 / 100 : ℝ) = 0.01 ∧ Pr lam S 1 x = Pr lam S 0.01 x / 100 := by
  refine ⟨by norm_num, ?_⟩
  norm_num [Pr]; ring

/-- Povzetek: toplota v času t ≠ 0 pri stalnem toku.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#povzetek-tok
besedilo: »Toplotni tok je toplota v časovni enoti: $P = \dfrac{Q}{t}$, enota $\mathrm{W}$.« -/
theorem povzetek_tok (P t : ℝ) (ht : t ≠ 0) (Q : ℝ → ℝ) (h : ∀ s, HasDerivAt Q P s) (h0 : Q 0 = 0) : P = Q t / t := by
  have hd : ∀ s, HasDerivAt (fun s => Q s - P * s) 0 s := fun s => by
    exact ((h s).sub ((hasDerivAt_id s).const_mul P)).congr_deriv (by ring)
  have := is_const_of_deriv_eq_zero (fun s => (hd s).differentiableAt) (fun s => (hd s).deriv) t 0
  rw [eq_div_iff ht]; simp only [h0, mul_zero, sub_zero] at this; linarith

example := povzetek_tok 3 2 (by norm_num) (fun s => 3 * s) (fun s => by simpa using (hasDerivAt_id s).const_mul (3 : ℝ))
  (by norm_num)

/-- Povzetek: prevajanje skozi plast; obrnjeno za λ (S, d, ΔT ≠ 0).
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#povzetek-prevajanje
besedilo: »Prevajanje skozi plast: $P = \dfrac{\lambda S \Delta T}{d}$« -/
theorem povzetek_prevajanje (P lam S d x : ℝ) (hS : S ≠ 0) (hd : d ≠ 0) (hx : x ≠ 0) :
    P = lam * S * x / d ↔ lam = P * d / (S * x) := by
  rw [eq_div_iff hd, eq_div_iff (mul_ne_zero hS hx), mul_assoc]; exact eq_comm

example := povzetek_prevajanje 6 1 2 1 3 (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: vsako telo s T > 0 seva; j je tok na enoto površine.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#povzetek-sevanje
besedilo: »Seva vsako telo. Stefanov zakon za črno telo: $j = \sigma T^4$, $P = \sigma S T^4$, $\sigma = 5{,}67 \cdot 10^{-8}\,\mathrm{W/(m^2\,K^4)}$, $T$ v kelvinih.« -/
theorem povzetek_sevanje (S T : ℝ) (hS : 0 < S) (hT : 0 < T) : 0 < Sev S T ∧ Sev S T / S = sig * T ^ 4 ∧
    Sev S T = sig * S * T ^ 4 ∧ sig = 5.67 / 10 ^ 8 :=
  ⟨mul_pos (mul_pos sig_pos hS) (pow_pos hT 4), by unfold Sev; field_simp, rfl, rfl⟩

example := povzetek_sevanje 1 300 (by norm_num) (by norm_num)

/-- Povzetek: dvakratna absolutna temperatura.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#povzetek-sestnajst
besedilo: »Dvakrat višja absolutna temperatura pomeni $16$-krat več sevanja.« -/
theorem povzetek_sestnajst (S T : ℝ) (hS : 0 < S) (hT : 0 < T) : Sev S (2 * T) / Sev S T = 16 := by
  rw [(cetrta_potenca S T).2.2.1, mul_div_assoc, div_self (povzetek_sevanje S T hS hT).1.ne', mul_one]

example := povzetek_sestnajst 1 300 (by norm_num) (by norm_num)

/-- Povzetek: razlika med izsevanim in prejetim tokom.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#povzetek-razlika
besedilo: »Telo izgublja razliko med izsevanim in prejetim: $P = \sigma S\,(T^4 - T_o^4)$.« -/
theorem povzetek_razlika (S T To : ℝ) : Sev S T - Sev S To = sig * S * (T ^ 4 - To ^ 4) := by unfold Sev; ring

/-! ## Analogija z električnim tokom -/

/-- Tok je razlika temperatur, deljena s toplotnim uporom d/(λS) (λ, S, d ≠ 0); isto obliko ima I = U/R.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#toplotni-upor
besedilo: »Tok je v obeh primerih »gonilo« deljeno z uporom.« -/
theorem toplotni_upor (lam S d x U R I : ℝ) (hl : lam ≠ 0) (hS : S ≠ 0) (hd : d ≠ 0) (hR : R ≠ 0) (h : U = R * I) :
    Pr lam S d x = x / Upor lam S d ∧ I = U / R := by
  refine ⟨by unfold Pr Upor; field_simp, by rw [h]; field_simp⟩

example := toplotni_upor 1 2 3 4 6 2 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Debelejša plast z manjšo ploščino ima večji toplotni upor.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#upor-plasti
besedilo: »debelejša in ožja plast ima večji »toplotni upor«.« -/
theorem upor_plasti (lam S S' d d' : ℝ) (hl : 0 < lam) (hS : 0 < S') (h : S' < S) (hd : 0 < d) (h' : d < d') :
    Upor lam S d < Upor lam S' d' := by
  unfold Upor
  exact div_lt_div₀ h' (mul_le_mul_of_nonneg_left h.le hl.le) (hd.trans h').le (mul_pos hl hS)

example := upor_plasti 1 2 1 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Dve plasti ena na drugi: skozi obe teče isti tok P, T₁, T, T₂ so temperature na mejah; upora se seštejeta.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#zaporedne-plasti
besedilo: »Plasti, ki ležijo ena na drugi (koža, maščoba, majica, bunda), so kot zaporedno vezani uporniki: upori se seštejejo« -/
theorem plasti (l₁ l₂ S d₁ d₂ T₁ T T₂ P : ℝ) (h₁ : 0 < l₁) (h₂ : 0 < l₂) (hS : 0 < S) (hd₁ : 0 < d₁) (hd₂ : 0 < d₂)
    (hP : P = Pr l₁ S d₁ (T₁ - T)) (hP' : P = Pr l₂ S d₂ (T - T₂)) :
    P = (T₁ - T₂) / (Upor l₁ S d₁ + Upor l₂ S d₂) := by
  have r₁ : 0 < Upor l₁ S d₁ := div_pos hd₁ (mul_pos h₁ hS)
  have r₂ : 0 < Upor l₂ S d₂ := div_pos hd₂ (mul_pos h₂ hS)
  rw [(toplotni_upor l₁ S d₁ (T₁ - T) 0 1 0 h₁.ne' hS.ne' hd₁.ne' one_ne_zero (by norm_num)).1, eq_div_iff r₁.ne'] at hP
  rw [(toplotni_upor l₂ S d₂ (T - T₂) 0 1 0 h₂.ne' hS.ne' hd₂.ne' one_ne_zero (by norm_num)).1, eq_div_iff r₂.ne'] at hP'
  rw [eq_div_iff (by linarith)]; linarith

example := plasti 1 1 1 1 1 4 2 0 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [Pr])
  (by norm_num [Pr])

/-- Tok sevanja je sorazmeren z razliko četrtih potenc, z razliko temperatur pa ne (S > 0).
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#sevanje-brez-analogije
besedilo: »njegov tok ni sorazmeren z razliko temperatur, ampak z razliko četrtih potenc.« -/
theorem brez_analogije (S : ℝ) (hS : 0 < S) : (∃ k, ∀ T To, Neto S T To = k * (T ^ 4 - To ^ 4)) ∧
    ¬ ∃ k, ∀ T To, Neto S T To = k * (T - To) := by
  refine ⟨⟨sig * S, povzetek_razlika S⟩, fun ⟨k, h⟩ => ?_⟩
  have h1 := h 1 0
  have h2 := h 2 0
  have := mul_pos sig_pos hS
  unfold Neto Sev at h1 h2; norm_num at h1 h2; linarith

example := brez_analogije 1 (by norm_num)

/-- Hladno okno: pri nižji temperaturi okolice telo izgubi več.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#hladno-okno
besedilo: »Okno ima nizko $T_o$, zato telo proti njemu izgubi več s sevanjem.« -/
theorem hladno_okno (S T To To' : ℝ) (hS : 0 < S) (h0 : 0 ≤ To') (h : To' < To) : Neto S T To < Neto S T To' := by
  have := mul_lt_mul_of_pos_left ((cetrta h0 (h0.trans h.le)).2 h) (mul_pos sig_pos hS)
  unfold Neto Sev; linarith

example := hladno_okno 1 306 293 280 (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 2, napaka z 1 namesto 0,01: dobiš 0,2 W.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#kviz-debelina-ena
besedilo: »Debelino si vstavil kot $1$ namesto $0{,}01\,\mathrm{m}$.« -/
theorem kviz_ena : Pr 0.2 0.5 1 2 = 0.2 ∧ (1 * (1 / 100) : ℝ) = 0.01 ∧ Pr 0.2 0.5 0.01 2 ≠ 0.2 := by norm_num [Pr]

/-- Kviz 2, napaka z množenjem: 0,002 W; debelejša plast da manjši tok (λ, S, ΔT > 0).
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#kviz-mnozil
besedilo: »Z debelino si množil. Debelejša plast tok zmanjša, zato debelina stoji v imenovalcu.« -/
theorem kviz_mnozil : (0.2 * 0.5 * 2 * 0.01 : ℝ) = 0.002 ∧ ∀ lam S x d d' : ℝ, 0 < lam → 0 < S → 0 < x → 0 < d → d < d' →
    Pr lam S d' x < Pr lam S d x :=
  ⟨by norm_num, fun _ _ _ _ _ hl hS hx hd h => div_lt_div_of_pos_left (mul_pos (mul_pos hl hS) hx) hd h⟩

example := kviz_mnozil.2 1 1 1 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 2.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#kviz-mascoba
besedilo: »$P = \dfrac{0{,}2 \cdot 0{,}5 \cdot 2}{0{,}01} = 20\,\mathrm{W}$.« -/
theorem kviz_mascoba : Pr 0.2 0.5 (1 * (1 / 100)) 2 = 0.2 * 0.5 * 2 / 0.01 ∧ Pr 0.2 0.5 (1 * (1 / 100)) 2 = 20 := by
  norm_num [Pr]

/-- Kviz 3: kljuka (večja λ) proti lesu pri enaki razliki temperatur.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#kviz-kljuka
besedilo: »Pri večji $\lambda$ je toplotni tok večji« -/
theorem kviz_kljuka (S d x : ℝ) (hS : 0 < S) (hd : 0 < d) (hx : 0 < x) : StrictMono fun lam => Pr lam S d x :=
  fun a b h => napaka_kovina a b S d x hS hd hx h

example := kviz_kljuka 1 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 4: tok raste s T⁴ in ne premo sorazmerno.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#kviz-ni-premo
besedilo: »Tok ni premo sorazmeren s temperaturo. Stefan je pokazal, da raste s $T^4$.« -/
theorem kviz_ni_premo : (¬ ∃ k, ∀ T, Sev 1 T = k * T) ∧ ∀ a T, Sev 1 (a * T) = a ^ 4 * Sev 1 T :=
  ⟨(napaka_dvakrat 1 (by norm_num)).1, fun a T => by unfold Sev; ring⟩

/-- Kviz 4: račun 3. koraka je pravilen, temperatura pa ne.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#kviz-racun-pravilen
besedilo: »Ta račun je pravilen. Napaka je že prej: vstavljena je napačna temperatura.« -/
theorem kviz_racun : |(5.67 / 10 ^ 8 * 33 ^ 4 : ℝ) - 0.067| < 0.0005 ∧ K 33 ≠ 33 := by norm_num [K, abs_lt]

/-- Kviz 4.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#kviz-koza
besedilo: »Stefanov zakon velja za absolutno temperaturo. S $306\,\mathrm{K}$ dobimo $j \approx 497\,\mathrm{W/m^2}$.« -/
theorem kviz_koza : K 33 = 306 ∧ |Sev 1 306 - 497| < 0.5 := by norm_num [K, Sev, sig, abs_lt]

/-- Kviz 5, napaka z oknom: nižja temperatura okolice, večja razlika četrtih potenc.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#kviz-okno
besedilo: »Hladno okno ima nizko $T_o$, zato bi bila razlika $T^4 - T_o^4$ še večja.« -/
theorem kviz_okno (T To To' : ℝ) (h0 : 0 ≤ To') (h : To' < To) : T ^ 4 - To ^ 4 < T ^ 4 - To' ^ 4 := by
  linarith [(cetrta h0 (h0.trans h.le)).2 h]

example := kviz_okno 306 293 280 (by norm_num) (by norm_num)

/-- Kviz 5: seva vsako telo s T > 0, tudi pod 37 °C.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#kviz-podhlajeno
besedilo: »Seva vsako telo nad absolutno ničlo, tudi podhlajeno.« -/
theorem kviz_podhlajeno (S t : ℝ) (hS : 0 < S) (h : 0 < K t) : 0 < Sev S (K t) := (povzetek_sevanje S _ hS h).1

example := kviz_podhlajeno 1.8 30 (by norm_num) (by norm_num [K])

/-- Kviz 5: toplejše stene zmanjšajo razliko.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#kviz-tople-stene
besedilo: »tople stene (višja $T_o$) pa zmanjšajo razliko $T^4 - T_o^4$.« -/
theorem kviz_stene (T To To' : ℝ) (h0 : 0 ≤ To) (h : To < To') : T ^ 4 - To' ^ 4 < T ^ 4 - To ^ 4 := kviz_okno T To' To h0 h

example := kviz_stene 306 280 300 (by norm_num) (by norm_num)

/-- Kviz 6, napaka z debelino 4 namesto 0,004.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#kviz-sipa-milimetri
besedilo: »Debelino moraš pretvoriti v metre: $4\,\mathrm{mm} = 0{,}004\,\mathrm{m}$.« -/
theorem kviz_sipa_mm : Pr 0.8 1.2 4 (15 - 5) = 2.4 ∧ (4 * (1 / 1000) : ℝ) = 0.004 := by norm_num [Pr]

/-- Kviz 6, napaka brez deljenja.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#kviz-sipa-brez-debeline
besedilo: »Pozabil si deliti z debelino: $P = \dfrac{\lambda S \Delta T}{d}$.« -/
theorem kviz_sipa_brez : (0.8 * 1.2 * (15 - 5) : ℝ) = 9.6 ∧ ∀ lam S d x, Pr lam S d x = lam * S * x / d :=
  ⟨by norm_num, fun _ _ _ _ => rfl⟩

/-- Kviz 6.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#kviz-sipa
besedilo: »$P = \dfrac{\lambda S \Delta T}{d} = \dfrac{0{,}8\,\mathrm{W/(m\,K)} \cdot 1{,}2\,\mathrm{m^2} \cdot 10\,\mathrm{K}}{0{,}004\,\mathrm{m}} = 2400\,\mathrm{W}$« -/
theorem kviz_sipa : Pr 0.8 1.2 (4 * (1 / 1000)) (15 - 5) = 0.8 * 1.2 * 10 / 0.004 ∧
    Pr 0.8 1.2 (4 * (1 / 1000)) (15 - 5) = 2400 := by norm_num [Pr]

/-- Kviz 7, napaka s Celzijem: 1,5 W.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#kviz-ploscica-celzij
besedilo: »Temperatura mora biti v kelvinih: $T = 227 + 273 = 500\,\mathrm{K}$.« -/
theorem kviz_ploscica_c : |Sev 0.010 227 - 1.5| < 0.05 ∧ K 227 = 227 + 273 ∧ K 227 = 500 := by
  norm_num [Sev, sig, K, abs_lt]

/-- Kviz 7, napaka brez površine: 3544 W/m² je gostota toka.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#kviz-ploscica-gostota
besedilo: »Pozabil si pomnožiti s površino $S = 0{,}010\,\mathrm{m^2}$: to je gostota toka $j$ v $\mathrm{W/m^2}$.« -/
theorem kviz_ploscica_j : |Sev 1 (K 227) - 3544| < 0.5 ∧ Sev 0.010 (K 227) = Sev 1 (K 227) * 0.010 := by
  norm_num [Sev, sig, K, abs_lt]

/-- Kviz 7.
trditev: FIZ-SS-2/prevajanje-toplote-in-sevanje#kviz-ploscica
besedilo: »$T = 500\,\mathrm{K}$, $P = \sigma S T^4 = 5{,}67 \cdot 10^{-8}\,\mathrm{W/(m^2\,K^4)} \cdot 0{,}010\,\mathrm{m^2} \cdot (500\,\mathrm{K})^4 \approx 35{,}4\,\mathrm{W}$.« -/
theorem kviz_ploscica : K 227 = 500 ∧ Sev 0.010 (K 227) = 5.67 / 10 ^ 8 * 0.010 * 500 ^ 4 ∧
    |Sev 0.010 (K 227) - 35.4| < 0.05 := by norm_num [Sev, sig, K, abs_lt]

end Evklid.Lekcije.FIZ_SS_2.PrevajanjeToploteInSevanje
