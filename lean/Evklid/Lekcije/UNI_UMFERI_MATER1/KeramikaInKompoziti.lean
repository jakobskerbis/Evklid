/-
vir: content/lessons/UNI-UMFERI-MATER1/keramika-in-kompoziti.md
sha256: ddbd407152c38c6134b259af842a82af6de4602cf676003cfe6cd23d30c09344
Model: lomna žilavost K = Yσ√(πa) (naravni zakon, predpostavka) in koncentracija napetosti 2σ√(a/ρ). Enosmerni kompozit: linearno elastični fazi (Hookov zakon), vzdolž enaka deformacija in
seštevanje sil po prerezih, prečno enaka napetost in seštevanje raztezkov plasti; mase in prostornine faz se seštejejo (brez por). Kratko vlakno: strižna napetost meje je po vsej dolžini vlakna
enaka trdnosti meje, sila na meji je v ravnovesju s silo v prerezu na sredini vlakna. Koordinacijsko število je razbrano iz razpredelnice razmerij polmerov, meje so izračunane iz dotika
krogel. Lekcija pri zaokroženih vrednostih piše »=«; tu so to meje na pol enote zadnjega zapisanega mesta.
Ni v Leanu: razdelitev in lastnosti keramike in kompozitov, zgradba silikatov, vrednosti žilavosti in poroznosti, razlaga krhkosti z dislokacijami, tlačna trdnost, sintranje, ujemanje napovedi z
izmerjenimi strukturami, primerjava z mejo tečenja jekla, izkoristek pri 15 kritičnih dolžinah, transformacijsko ojačanje, natančnejše ocene modula, uporaba, besedila nalog.
-/
module

public import Mathlib

@[expose] public section

open Real

noncomputable section

namespace Evklid.Lekcije.UNI_UMFERI_MATER1.KeramikaInKompoziti

/-! ## Razpoka -/

/-- Kritična napetost razpoke z dolžino a. -/
def sc (K Y a : ℝ) : ℝ := K / (Y * √(π * a))

/-- Kritična dolžina razpoke pri napetosti σ. -/
def ac (K Y σ : ℝ) : ℝ := 1 / π * (K / (Y * σ)) ^ 2

/-- Napetost na konici je 2√(a/ρ)-krat večja od povprečne; pri dovolj ostri razpoki preseže vsak večkratnik k.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#konica
besedilo: »je napetost približno $\sigma_\mathrm{max} = 2\sigma\sqrt{a/\rho}$, pri ostri razpoki večkrat večja od povprečne« -/
theorem konica (σ a : ℝ) (hσ : 0 < σ) : (∀ ρ : ℝ, 2 * σ * √(a / ρ) = 2 * √(a / ρ) * σ) ∧ ∀ k : ℝ, 0 < k → ∀ ρ : ℝ, 0 < ρ → ρ < 4 * a / k ^ 2 → k * σ < 2 * σ * √(a / ρ) := by
  refine ⟨fun ρ => by ring, fun k hk ρ hρ h => ?_⟩
  have : k / 2 < √(a / ρ) := by
    rw [Real.lt_sqrt (by positivity), lt_div_iff₀ hρ]
    rw [lt_div_iff₀ (by positivity)] at h
    linarith
  nlinarith

example := (konica 100 5e-5 (by norm_num)).2 10 (by norm_num) 1e-6 (by norm_num) (by norm_num)

/-- Definicijska enačba žilavosti določa kritično napetost.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#zilavost
besedilo: »$$K_\mathrm{Ic} = Y\sigma_\mathrm{c}\sqrt{\pi a}.$$« -/
theorem zilavost (K Y a σ : ℝ) (hY : 0 < Y) (ha : 0 < a) : K = Y * σ * √(π * a) ↔ σ = sc K Y a := by
  have : 0 < √(π * a) := by positivity
  rw [sc, eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith

example := zilavost 4 1 5e-5 319 (by norm_num) (by norm_num)

/-- pomozno -/
theorem sc_stiri (K Y a : ℝ) : sc K Y (4 * a) = sc K Y a / 2 := by
  have : √(π * (4 * a)) = 2 * √(π * a) := by
    rw [show π * (4 * a) = 2 ^ 2 * (π * a) by ring, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  rw [sc, sc, this, div_div]; ring_nf

/-- Štirikrat daljša razpoka (0,4 mm proti 0,1 mm) razpolovi trdnost.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#stirikrat-daljsa
besedilo: »Polovica. Iz $\sigma_\mathrm{c} = \frac{K_\mathrm{Ic}}{Y\sqrt{\pi a}}$ sledi, da štirikrat daljša razpoka zmanjša trdnost za $\sqrt{4} = 2$« -/
theorem stirikrat_daljsa (K Y : ℝ) : sc K Y 0.4e-3 = sc K Y 0.1e-3 / 2 ∧ (∀ a, sc K Y (4 * a) = sc K Y a / √4) ∧ √4 = 2 := by
  have h : √4 = 2 := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)
  refine ⟨?_, fun a => by rw [h]; exact sc_stiri K Y a, h⟩
  rw [show (0.4e-3 : ℝ) = 4 * 0.1e-3 by norm_num]; exact sc_stiri K Y _

/-! ## Pravilo mešanic -/

/-- Modul vzdolž vlaken pri prostorninskem deležu vlaken V. -/
def Epar (Ev Em V : ℝ) : ℝ := Ev * V + Em * (1 - V)

/-- Modul prečno na vlakna pri prostorninskem deležu vlaken V. -/
def Eper (Ev Em V : ℝ) : ℝ := 1 / (V / Ev + (1 - V) / Em)

/-- Vzdolž: iz enake deformacije in vsote sil po presekih Av, Am dobimo aritmetično pravilo.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#vzdolz
besedilo: »$$E_\parallel = E_\mathrm{v}V_\mathrm{v} + E_\mathrm{m}V_\mathrm{m}.$$« -/
theorem vzdolz (Ev Em ε Av Am E : ℝ) (hv : 0 < Av) (hm : 0 < Am) (hε : ε ≠ 0) (h : (Ev * ε * Av + Em * ε * Am) / (Av + Am) = E * ε) :
    E = Ev * (Av / (Av + Am)) + Em * (Am / (Av + Am)) ∧ E = Epar Ev Em (Av / (Av + Am)) := by
  have s : 0 < Av + Am := by positivity
  have e : E = Ev * (Av / (Av + Am)) + Em * (Am / (Av + Am)) := by
    apply mul_right_cancel₀ hε
    rw [← h]; field_simp
  refine ⟨e, ?_⟩
  rw [e, Epar]; field_simp; ring

example := vzdolz 230 3.5 0.005 0.6 0.4 139.4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Prečno: iz enake napetosti σ in vsote raztezkov plasti z debelinama hv, hm dobimo harmonično pravilo.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#precno
besedilo: »$$\frac{1}{E_\perp} = \frac{V_\mathrm{v}}{E_\mathrm{v}} + \frac{V_\mathrm{m}}{E_\mathrm{m}}.$$« -/
theorem precno (Ev Em σ hv hm E : ℝ) (h1 : 0 < hv) (h2 : 0 < hm) (hσ : σ ≠ 0) (h : hv * (σ / Ev) + hm * (σ / Em) = (hv + hm) * (σ / E)) :
    1 / E = hv / (hv + hm) / Ev + hm / (hv + hm) / Em ∧ E = Eper Ev Em (hv / (hv + hm)) := by
  have s : 0 < hv + hm := by positivity
  have e : 1 / E = hv / (hv + hm) / Ev + hm / (hv + hm) / Em := by
    have k : (hv + hm) * σ * (1 / E) = (hv + hm) * σ * (hv / (hv + hm) / Ev + hm / (hv + hm) / Em) := by
      calc _ = (hv + hm) * (σ / E) := by ring
        _ = hv * (σ / Ev) + hm * (σ / Em) := h.symm
        _ = _ := by field_simp
    exact mul_left_cancel₀ (mul_ne_zero s.ne' hσ) k
  refine ⟨e, ?_⟩
  have f : 1 - hv / (hv + hm) = hm / (hv + hm) := by field_simp; ring
  rw [Eper, f, ← e, one_div_one_div]

example := precno 2 6 12 1 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Prostornini faz sta Vv, Vm: deleža sta v vsoti 1, gostota (masa skozi prostornina) sledi linearnemu pravilu, delež sile vlaken pri deformaciji ε pa je EᵥVᵥ/E∥.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#gostota-in-delez-sile
besedilo: »Tu sta $V_\mathrm{v}$ in $V_\mathrm{m} = 1 - V_\mathrm{v}$ prostorninska deleža vlaken in matrice. Gostota je vedno $\rho = \rho_\mathrm{v}V_\mathrm{v} + \rho_\mathrm{m}V_\mathrm{m}$. Delež sile, ki ga vzdolž vlaken nosijo vlakna, je $\frac{E_\mathrm{v}V_\mathrm{v}}{E_\parallel}$.« -/
theorem gostota_in_delez_sile (Vv Vm ρv ρm Ev Em ε : ℝ) (h1 : 0 < Vv) (h2 : 0 < Vm) (hε : ε ≠ 0) : Vm / (Vv + Vm) = 1 - Vv / (Vv + Vm) ∧
    (ρv * Vv + ρm * Vm) / (Vv + Vm) = ρv * (Vv / (Vv + Vm)) + ρm * (Vm / (Vv + Vm)) ∧
    ∀ A V : ℝ, A ≠ 0 → Ev * ε * (V * A) / (Ev * ε * (V * A) + Em * ε * ((1 - V) * A)) = Ev * V / Epar Ev Em V := by
  have s : 0 < Vv + Vm := by positivity
  refine ⟨by field_simp; ring, by field_simp, fun A V hA => ?_⟩
  rw [Epar, show Ev * ε * (V * A) = ε * A * (Ev * V) by ring, show Em * ε * ((1 - V) * A) = ε * A * (Em * (1 - V)) by ring, ← mul_add, mul_div_mul_left _ _ (mul_ne_zero hε hA)]

example := (gostota_in_delez_sile 0.6 0.4 1.8 1.2 230 3.5 0.005 (by norm_num) (by norm_num) (by norm_num)).2.2 2 0.6 (by norm_num)

/-- Vlakno dolžine l doseže napetost σ na sredini, če strig na polovici plašča prenese vsaj silo σ·πd²/4. -/
def doseze (σ d τ l : ℝ) : Prop := σ * (π * d ^ 2 / 4) ≤ τ * (π * d * (l / 2))

/-- pomozno -/
theorem doseze_iff {σ d τ : ℝ} (hd : 0 < d) (hτ : 0 < τ) (l : ℝ) : doseze σ d τ l ↔ σ * d / (2 * τ) ≤ l := by
  have p := Real.pi_pos
  rw [doseze, div_le_iff₀ (by positivity), show σ * (π * d ^ 2 / 4) = π * d / 4 * (σ * d) by ring, show τ * (π * d * (l / 2)) = π * d / 4 * (l * (2 * τ)) by ring]
  exact mul_le_mul_iff_right₀ (by positivity)

/-- Kritična dolžina je najmanjša dolžina, pri kateri vlakno doseže trdnost.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#kriticna-dolzina
besedilo: »Kratka vlakna prevzamejo silo prek strižne napetosti na meji z matrico. Da se vlakno obremeni do svoje trdnosti $\sigma_\mathrm{v}$, mora biti dolgo vsaj **kritično dolžino** $l_\mathrm{c} = \frac{\sigma_\mathrm{v}d}{2\tau_\mathrm{c}}$, kjer je $d$ premer vlakna in $\tau_\mathrm{c}$ strižna trdnost meje.« -/
theorem kriticna_dolzina (σ d τ : ℝ) (hd : 0 < d) (hτ : 0 < τ) : IsLeast {l | doseze σ d τ l} (σ * d / (2 * τ)) :=
  ⟨(doseze_iff hd hτ _).2 le_rfl, fun _ h => (doseze_iff hd hτ _).1 h⟩

example := kriticna_dolzina 3500 7e-6 40 (by norm_num) (by norm_num)

/-! ## Primer 1: razmerje polmerov -/

/-- Razdalja točk v prostoru. -/
def razd (p q : ℝ × ℝ × ℝ) : ℝ := √((p.1 - q.1) ^ 2 + (p.2.1 - q.2.1) ^ 2 + (p.2.2 - q.2.2) ^ 2)

/-- pomozno -/
theorem koren_k (k t : ℝ) (ht : 0 < t) : √(k * t ^ 2) = √k * t := by rw [Real.sqrt_mul' _ (by positivity), Real.sqrt_sq ht.le]

/-- Spodnje meje območij: kation v središču se dotika anionov v ogliščih tetraedra, oktaedra oziroma kocke, sosednja aniona pa se dotikata; razmerja so √(3/2) − 1, √2 − 1 in √3 − 1.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#meje-razmerij
besedilo: »razmerje $\frac{r_\mathrm{K}}{r_\mathrm{A}}$ (meje $0{,}225$; $0{,}414$; $0{,}732$ za koordinacijska števila $4$, $6$, $8$)« -/
theorem meje_razmerij (K A t : ℝ) (hA : 0 < A) (ht : 0 < t) :
    (razd (t, t, t) (t, -t, -t) = 2 * A → razd (0, 0, 0) (t, t, t) = K + A → K / A = √(3 / 2) - 1) ∧
    (razd (t, 0, 0) (0, t, 0) = 2 * A → razd (0, 0, 0) (t, 0, 0) = K + A → K / A = √2 - 1) ∧
    (razd (t, t, t) (t, t, -t) = 2 * A → razd (0, 0, 0) (t, t, t) = K + A → K / A = √3 - 1) ∧
    |√(3 / 2) - 1 - 0.225| < 0.0005 ∧ |√2 - 1 - 0.414| < 0.0005 ∧ |√3 - 1 - 0.732| < 0.0005 := by
  have s2 : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have p2 : 0 < √2 := by positivity
  have d3 : razd (0, 0, 0) (t, t, t) = √3 * t := by rw [razd, ← koren_k _ _ ht]; congr 1; ring
  have h32 : √(3 / 2) * √2 = √3 := by rw [← Real.sqrt_mul (by norm_num)]; norm_num
  refine ⟨fun a b => ?_, fun a b => ?_, fun a b => ?_, ?_, ?_, ?_⟩
  · have e : razd (t, t, t) (t, -t, -t) = √2 * (2 * t) := by
      rw [razd, ← koren_k _ _ (by positivity)]; congr 1; ring
    rw [e] at a; rw [d3, ← h32] at b
    have : A = √2 * t := by linarith
    have : K = (√(3 / 2) - 1) * A := by rw [sub_mul, this]; linarith
    rw [this]; field_simp
  · have e : razd (t, 0, 0) (0, t, 0) = √2 * t := by rw [razd, ← koren_k _ _ ht]; congr 1; ring
    have f : razd (0, 0, 0) (t, 0, 0) = t := by rw [razd, show (0 - t) ^ 2 + ((0 : ℝ) - 0) ^ 2 + ((0 : ℝ) - 0) ^ 2 = t ^ 2 by ring, Real.sqrt_sq ht.le]
    rw [e] at a; rw [f] at b
    have : t = √2 * A := by nlinarith
    have : K = (√2 - 1) * A := by linarith
    rw [this]; field_simp
  · have e : razd (t, t, t) (t, t, -t) = 2 * t := by
      rw [razd, show (t - t) ^ 2 + (t - t) ^ 2 + (t - -t) ^ 2 = (2 * t) ^ 2 by ring, Real.sqrt_sq (by positivity)]
    rw [e] at a; rw [d3] at b
    have : t = A := by linarith
    have : K = (√3 - 1) * A := by rw [this] at b; linarith
    rw [this]; field_simp
  · have a : 1.2246 < √(3 / 2) := by rw [Real.lt_sqrt (by norm_num)]; norm_num
    have b : √(3 / 2) < 1.2249 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
    rw [abs_lt]; constructor <;> linarith
  · have a : 1.4142 < √2 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
    have b : √2 < 1.4143 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
    rw [abs_lt]; constructor <;> linarith
  · have a : 1.7320 < √3 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
    have b : √3 < 1.7321 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
    rw [abs_lt]; constructor <;> linarith

example := (meje_razmerij (√3 - 1) 1 1 (by norm_num) (by norm_num)).2.2.1 (by rw [razd, show ((1 : ℝ) - 1) ^ 2 + (1 - 1) ^ 2 + (1 - -1) ^ 2 = 2 ^ 2 by norm_num]; norm_num)
  (by rw [razd]; norm_num)

/-- Koordinacijsko število k iz razpredelnice razmerij r. -/
def Kst (r : ℝ) (k : ℕ) : Prop := k = 4 ∧ 0.225 ≤ r ∧ r < 0.414 ∨ k = 6 ∧ 0.414 ≤ r ∧ r < 0.732 ∨ k = 8 ∧ 0.732 ≤ r ∧ r < 1

/-- pomozno -/
theorem kst4 {r : ℝ} (a : 0.225 ≤ r) (b : r < 0.414) (k : ℕ) : Kst r k ↔ k = 4 :=
  ⟨by rintro (h | h | h); exacts [h.1, by linarith [h.2.1], by linarith [h.2.1]], fun h => .inl ⟨h, a, b⟩⟩

/-- pomozno -/
theorem kst6 {r : ℝ} (a : 0.414 ≤ r) (b : r < 0.732) (k : ℕ) : Kst r k ↔ k = 6 :=
  ⟨by rintro (h | h | h); exacts [by linarith [h.2.2], h.1, by linarith [h.2.1]], fun h => .inr (.inl ⟨h, a, b⟩)⟩

/-- pomozno -/
theorem kst8 {r : ℝ} (a : 0.732 ≤ r) (b : r < 1) (k : ℕ) : Kst r k ↔ k = 8 :=
  ⟨by rintro (h | h | h); exacts [by linarith [h.2.2], by linarith [h.2.2], h.1], fun h => .inr (.inr ⟨h, a, b⟩)⟩

/-- MgO: razmerje in edino koordinacijsko število iz razpredelnice.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#primer-1-mgo
besedilo: »MgO: $\frac{0{,}072}{0{,}140} \approx 0{,}514$, v območju za $6$« -/
theorem primer_1_mgo : |(0.072 : ℝ) / 0.140 - 0.514| < 0.0005 ∧ ∀ k, Kst (0.072 / 0.140) k ↔ k = 6 := ⟨by norm_num [abs_lt], kst6 (by norm_num) (by norm_num)⟩

/-- SiO₂.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#primer-1-sio2
besedilo: »$\mathrm{SiO_2}$: $\frac{0{,}040}{0{,}140} \approx 0{,}286$, v območju za $4$« -/
theorem primer_1_sio2 : |(0.040 : ℝ) / 0.140 - 0.286| < 0.0005 ∧ ∀ k, Kst (0.040 / 0.140) k ↔ k = 4 := ⟨by norm_num [abs_lt], kst4 (by norm_num) (by norm_num)⟩

/-- CsCl.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#primer-1-cscl
besedilo: »CsCl: $\frac{0{,}170}{0{,}181} \approx 0{,}939$, v območju za $8$« -/
theorem primer_1_cscl : |(0.170 : ℝ) / 0.181 - 0.939| < 0.0005 ∧ ∀ k, Kst (0.170 / 0.181) k ↔ k = 8 := ⟨by norm_num [abs_lt], kst8 (by norm_num) (by norm_num)⟩

/-- Odgovor za tri spojine po razpredelnici.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#primer-1-odgovor
besedilo: »koordinacijska števila so $6$, $4$ in $8$« -/
theorem primer_1_odgovor (k₁ k₂ k₃ : ℕ) : (Kst (0.072 / 0.140) k₁ ∧ Kst (0.040 / 0.140) k₂ ∧ Kst (0.170 / 0.181) k₃) ↔ (k₁ = 6 ∧ k₂ = 4 ∧ k₃ = 8) := by
  rw [primer_1_mgo.2, primer_1_sio2.2, primer_1_cscl.2]

/-! ## Primer 2: lom keramike -/

/-- Kritična napetost in kritična dolžina iz iste enačbe K = Yσ√(πa).
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#primer-2-obrazca
besedilo: »$\sigma_\mathrm{c} = \frac{K_\mathrm{Ic}}{Y\sqrt{\pi a}}$, $a_\mathrm{c} = \frac{1}{\pi}\left(\frac{K_\mathrm{Ic}}{Y\sigma}\right)^2$« -/
theorem primer_2_obrazca (K Y a σ : ℝ) (hK : 0 < K) (hY : 0 < Y) (ha : 0 < a) (hσ : 0 < σ) :
    (K = Y * σ * √(π * a) ↔ σ = K / (Y * √(π * a))) ∧ (K = Y * σ * √(π * a) ↔ a = 1 / π * (K / (Y * σ)) ^ 2) := by
  refine ⟨zilavost K Y a σ hY ha, ?_⟩
  have p := Real.pi_pos
  have e : K = Y * σ * √(π * a) ↔ √(π * a) = K / (Y * σ) := by
    rw [eq_div_iff (by positivity)]; constructor <;> intro h <;> linarith
  rw [e, Real.sqrt_eq_iff_eq_sq (by positivity) (by positivity)]
  constructor
  · intro h; rw [← h]; field_simp
  · intro h; rw [h]; field_simp

example := primer_2_obrazca 4 1 5e-5 319 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem koren_meji : 0.012532 < √(π * 5e-5) ∧ √(π * 5e-5) < 0.0125335 := by
  have a := Real.pi_gt_d4
  have b := Real.pi_lt_d4
  exact ⟨by rw [Real.lt_sqrt (by norm_num)]; norm_num at a ⊢; linarith, by rw [Real.sqrt_lt' (by norm_num)]; norm_num at b ⊢; linarith⟩

/-- Koren za razpoko 50 µm.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#primer-2-koren
besedilo: »a = 5 \cdot 10^{-5}\,\mathrm{m}$; $\sqrt{\pi a} \approx 0{,}01253\,\mathrm{\sqrt{m}}$.« -/
theorem primer_2_koren : (50e-6 : ℝ) = 5e-5 ∧ |√(π * 5e-5) - 0.01253| < 0.000005 := by
  have h := koren_meji
  refine ⟨by norm_num, ?_⟩
  rw [abs_lt]; constructor <;> linarith [h.1, h.2]

/-- pomozno -/
theorem sc_meji (K : ℝ) (hK : 0 < K) : K / 0.0125335 < sc K 1 5e-5 ∧ sc K 1 5e-5 < K / 0.012532 := by
  have h := koren_meji
  rw [sc, one_mul]
  exact ⟨div_lt_div_of_pos_left hK (by linarith [h.1]) h.2, div_lt_div_of_pos_left hK (by norm_num) h.1⟩

/-- Kritična napetost keramike, natančno in z zaokroženim korenom.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#primer-2-keramika
besedilo: »Keramika: $\sigma_\mathrm{c} = \frac{4}{0{,}01253} \approx 319\,\mathrm{MPa}$.« -/
theorem primer_2_keramika : |sc 4 1 5e-5 - 319| < 0.5 ∧ |(4 : ℝ) / 0.01253 - 319| < 0.5 := by
  have h := sc_meji 4 (by norm_num)
  norm_num at h
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [abs_lt]; constructor <;> linarith [h.1, h.2]

/-- pomozno -/
theorem ac_meji : 2.035e-5 < ac 4 1 500 ∧ ac 4 1 500 < 2.0375e-5 := by
  have a := Real.pi_gt_d4
  have b := Real.pi_lt_d4
  have p := Real.pi_pos
  have e : ac 4 1 500 = 0.008 ^ 2 / π := by rw [ac]; field_simp; norm_num
  rw [e]
  exact ⟨by rw [lt_div_iff₀ p]; norm_num at b ⊢; linarith, by rw [div_lt_iff₀ p]; norm_num at a ⊢; linarith⟩

/-- Dopustna dolžina razpoke pri 500 MPa.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#primer-2-dolzina
besedilo: »Za $500\,\mathrm{MPa}$: $\frac{K_\mathrm{Ic}}{\sigma} = \frac{4}{500} = 0{,}008\,\mathrm{\sqrt{m}}$; $a_\mathrm{c} = \frac{0{,}008^2}{\pi} \approx 2{,}04 \cdot 10^{-5}\,\mathrm{m} \approx 20\,\mu\mathrm{m}$.« -/
theorem primer_2_dolzina : (4 : ℝ) / 500 = 0.008 ∧ ac 4 1 500 = 0.008 ^ 2 / π ∧ |ac 4 1 500 - 2.04e-5| < 0.005e-5 ∧ |ac 4 1 500 - 20e-6| < 0.5e-6 := by
  have h := ac_meji
  refine ⟨by norm_num, by rw [ac]; field_simp; norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [h.1, h.2]

/-- Kritična napetost jekla z enako razpoko.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#primer-2-jeklo
besedilo: »Jeklo: $\sigma_\mathrm{c} = \frac{50}{0{,}01253} \approx 3990\,\mathrm{MPa}$« -/
theorem primer_2_jeklo : |sc 50 1 5e-5 - 3990| < 1 ∧ |(50 : ℝ) / 0.01253 - 3990| < 1 := by
  have h := sc_meji 50 (by norm_num)
  norm_num at h
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [abs_lt]; constructor <;> linarith [h.1, h.2]

/-- pomozno -/
theorem zdrzi {K Y σ a : ℝ} (hK : 0 < K) (hY : 0 < Y) (hσ : 0 < σ) (ha : 0 < a) : σ ≤ sc K Y a ↔ a ≤ ac K Y σ := by
  have p := Real.pi_pos
  have s : 0 < √(π * a) := by positivity
  rw [sc, le_div_iff₀ (by positivity), ac, show σ * (Y * √(π * a)) = √(π * a) * (Y * σ) by ring, ← le_div_iff₀ (by positivity), Real.sqrt_le_left (by positivity),
    show 1 / π * (K / (Y * σ)) ^ 2 = (K / (Y * σ)) ^ 2 / π by ring, le_div_iff₀ p, mul_comm]

/-- Odgovor: razpoka dolžine a zdrži 500 MPa natanko tedaj, ko ni daljša od kritične dolžine, ki je približno 20 µm.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#primer-2-odgovor
besedilo: »ploščica se zlomi pri okoli $320\,\mathrm{MPa}$; za $500\,\mathrm{MPa}$ morajo biti vse razpoke krajše od približno $20\,\mu\mathrm{m}$« -/
theorem primer_2_odgovor : |sc 4 1 5e-5 - 320| < 5 ∧ (∀ a : ℝ, 0 < a → (500 ≤ sc 4 1 a ↔ a ≤ ac 4 1 500)) ∧ |ac 4 1 500 - 20e-6| < 0.5e-6 := by
  have h := primer_2_keramika.1
  refine ⟨?_, fun a ha => zdrzi (by norm_num) (by norm_num) (by norm_num) ha, primer_2_dolzina.2.2.2⟩
  rw [abs_lt] at h ⊢; constructor <;> linarith [h.1, h.2]

example := (primer_2_odgovor.2.1 1e-5 (by norm_num)).2 (le_trans (by norm_num) ac_meji.1.le)

/-! ## Primer 3: ogljik in epoksid -/

/-- Trije obrazci: modula iz enake deformacije oziroma enake napetosti (deleža V in 1 − V) in gostota iz seštevka mas obeh faz v kompozitu s prostornino U.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#primer-3-obrazci
besedilo: »$E_\parallel = E_\mathrm{v}V_\mathrm{v} + E_\mathrm{m}V_\mathrm{m}$; $\frac{1}{E_\perp} = \frac{V_\mathrm{v}}{E_\mathrm{v}} + \frac{V_\mathrm{m}}{E_\mathrm{m}}$; $\rho = \rho_\mathrm{v}V_\mathrm{v} + \rho_\mathrm{m}V_\mathrm{m}$« -/
theorem primer_3_obrazci (Ev Em ρv ρm V E₁ E₂ ρ ε σ U : ℝ) (hε : ε ≠ 0) (hσ : σ ≠ 0) (hU : 0 < U) (h1 : E₁ * ε = Ev * ε * V + Em * ε * (1 - V)) (h2 : σ / E₂ = V * (σ / Ev) + (1 - V) * (σ / Em))
    (h3 : ρ * U = ρv * (V * U) + ρm * ((1 - V) * U)) : E₁ = Ev * V + Em * (1 - V) ∧ 1 / E₂ = V / Ev + (1 - V) / Em ∧ ρ = ρv * V + ρm * (1 - V) := by
  refine ⟨mul_right_cancel₀ hε (by linarith), mul_left_cancel₀ hσ ?_, mul_right_cancel₀ hU.ne' (by linarith)⟩
  calc _ = σ / E₂ := by ring
    _ = _ := by rw [h2]; ring

example := primer_3_obrazci 2 6 1.8 1.2 0.5 4 3 1.5 1 12 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Delež matrice.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#primer-3-matrica
besedilo: »Delež matrice: $V_\mathrm{m} = 1 - 0{,}6 = 0{,}4$.« -/
theorem primer_3_matrica (Vm : ℝ) (h : 0.6 + Vm = 1) : Vm = 1 - 0.6 ∧ Vm = 0.4 := by constructor <;> linarith

example := primer_3_matrica 0.4 (by norm_num)

/-- Modul vzdolž.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#primer-3-vzdolz
besedilo: »Vzdolž: $E_\parallel = 230 \cdot 0{,}6 + 3{,}5 \cdot 0{,}4 = 139{,}4\,\mathrm{GPa}$.« -/
theorem primer_3_vzdolz : Epar 230 3.5 0.6 = 230 * 0.6 + 3.5 * 0.4 ∧ Epar 230 3.5 0.6 = 139.4 := by constructor <;> norm_num [Epar]

/-- Modul prečno. Vsota 0,11690 je vsota zaokroženih členov; nezaokrožena vsota je 0,116894, zato je tu meja ena enota zadnjega mesta.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#primer-3-precno
besedilo: »Prečno: $\frac{0{,}6}{230} + \frac{0{,}4}{3{,}5} \approx 0{,}00261 + 0{,}11429 \approx 0{,}11690\,\mathrm{GPa^{-1}}$, torej $E_\perp \approx 8{,}55\,\mathrm{GPa}$.« -/
theorem primer_3_precno : |(0.6 : ℝ) / 230 - 0.00261| < 0.000005 ∧ |(0.4 : ℝ) / 3.5 - 0.11429| < 0.000005 ∧ (0.00261 : ℝ) + 0.11429 = 0.11690 ∧ |(0.6 : ℝ) / 230 + 0.4 / 3.5 - 0.11690| < 0.00001 ∧
    1 / Eper 230 3.5 0.6 = 0.6 / 230 + 0.4 / 3.5 ∧ |Eper 230 3.5 0.6 - 8.55| < 0.005 ∧ |(1 : ℝ) / 0.11690 - 8.55| < 0.005 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [Eper, abs_lt]

/-- Gostota.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#primer-3-gostota
besedilo: »Gostota: $\rho = 1{,}8 \cdot 0{,}6 + 1{,}2 \cdot 0{,}4 = 1{,}56\,\mathrm{g/cm^3}$.« -/
theorem primer_3_gostota (ρ : ℝ) (h : ρ * (0.6 + 0.4) = 1.8 * 0.6 + 1.2 * 0.4) : ρ = 1.56 := by linarith

example := primer_3_gostota 1.56 (by norm_num)

/-- Delež sile v vlaknih.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#primer-3-delez
besedilo: »Delež sile v vlaknih: $\frac{230 \cdot 0{,}6}{139{,}4} \approx 0{,}990$.« -/
theorem primer_3_delez : |230 * 0.6 / Epar 230 3.5 0.6 - 0.990| < 0.0005 := by norm_num [Epar, abs_lt]

/-- Specifične togosti.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#primer-3-specificna
besedilo: »Specifična togost (v $\mathrm{GPa\,cm^3/g}$): kompozit vzdolž $\frac{139{,}4}{1{,}56} \approx 89{,}4$, prečno $\frac{8{,}55}{1{,}56} \approx 5{,}5$; jeklo $\frac{210}{7{,}85} \approx 26{,}8$; aluminij $\frac{70}{2{,}7} \approx 25{,}9$.« -/
theorem primer_3_specificna : |Epar 230 3.5 0.6 / 1.56 - 89.4| < 0.05 ∧ |Eper 230 3.5 0.6 / 1.56 - 5.5| < 0.05 ∧ |(210 : ℝ) / 7.85 - 26.8| < 0.05 ∧ |(70 : ℝ) / 2.7 - 25.9| < 0.05 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [Epar, Eper, abs_lt]

/-- Odgovor; prečno je specifična togost manj kot četrtina tiste pri jeklu in aluminiju.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#primer-3-odgovor
besedilo: »$E_\parallel = 139\,\mathrm{GPa}$, $E_\perp = 8{,}6\,\mathrm{GPa}$, $\rho = 1{,}56\,\mathrm{g/cm^3}$; vlakna nosijo $99\,\%$ sile. Vzdolž vlaken je kompozit pri enaki masi več kot trikrat bolj tog od jekla in aluminija, prečno pa precej slabši od obeh« -/
theorem primer_3_odgovor : |Epar 230 3.5 0.6 - 139| < 0.5 ∧ |Eper 230 3.5 0.6 - 8.6| < 0.05 ∧ (1.8 : ℝ) * 0.6 + 1.2 * 0.4 = 1.56 ∧ |230 * 0.6 / Epar 230 3.5 0.6 * 100 - 99| < 0.5 ∧
    3 * (210 / 7.85) < Epar 230 3.5 0.6 / 1.56 ∧ 3 * (70 / 2.7) < Epar 230 3.5 0.6 / 1.56 ∧ Eper 230 3.5 0.6 / 1.56 < 210 / 7.85 / 4 ∧ Eper 230 3.5 0.6 / 1.56 < 70 / 2.7 / 4 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [Epar, Eper, abs_lt]

/-! ## Primer 4: steklo in poliester -/

/-- Obrazca za enotski prerez oziroma enotsko debelino.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#primer-4-obrazca
besedilo: »$E_\parallel = E_\mathrm{v}V_\mathrm{v} + E_\mathrm{m}V_\mathrm{m}$; $\frac{1}{E_\perp} = \frac{V_\mathrm{v}}{E_\mathrm{v}} + \frac{V_\mathrm{m}}{E_\mathrm{m}}$« -/
theorem primer_4_obrazca (Ev Em V E₁ E₂ ε σ : ℝ) (hε : ε ≠ 0) (hσ : σ ≠ 0) :
    (E₁ * ε = Ev * ε * V + Em * ε * (1 - V) ↔ E₁ = Ev * V + Em * (1 - V)) ∧ (σ / E₂ = V * (σ / Ev) + (1 - V) * (σ / Em) ↔ 1 / E₂ = V / Ev + (1 - V) / Em) := by
  constructor
  · rw [show Ev * ε * V + Em * ε * (1 - V) = (Ev * V + Em * (1 - V)) * ε by ring]; exact mul_left_inj' hε
  · rw [show V * (σ / Ev) + (1 - V) * (σ / Em) = σ * (V / Ev + (1 - V) / Em) by ring, show σ / E₂ = σ * (1 / E₂) by ring]; exact mul_right_inj' hσ

example := primer_4_obrazca 72 3 0.4 30.6 4.86 0.001 10 (by norm_num) (by norm_num)

/-- Modul vzdolž.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#primer-4-vzdolz
besedilo: »$V_\mathrm{m} = 0{,}6$; $E_\parallel = 72 \cdot 0{,}4 + 3 \cdot 0{,}6 = 30{,}6\,\mathrm{GPa}$.« -/
theorem primer_4_vzdolz (Vm : ℝ) (h : 0.4 + Vm = 1) : Vm = 0.6 ∧ 72 * 0.4 + 3 * Vm = 30.6 ∧ Epar 72 3 0.4 = 30.6 := by
  refine ⟨by linarith, by linarith, by norm_num [Epar]⟩

example := primer_4_vzdolz 0.6 (by norm_num)

/-- Modul prečno; člen matrice je več kot tridesetkrat večji od člena vlaken.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#primer-4-precno
besedilo: »$\frac{0{,}4}{72} + \frac{0{,}6}{3} \approx 0{,}0056 + 0{,}2 = 0{,}2056\,\mathrm{GPa^{-1}}$, $E_\perp \approx 4{,}86\,\mathrm{GPa}$. Prevlada člen matrice« -/
theorem primer_4_precno : |(0.4 : ℝ) / 72 - 0.0056| < 0.00005 ∧ (0.6 : ℝ) / 3 = 0.2 ∧ |(0.4 : ℝ) / 72 + 0.6 / 3 - 0.2056| < 0.00005 ∧ |Eper 72 3 0.4 - 4.86| < 0.005 ∧
    |(1 : ℝ) / 0.2056 - 4.86| < 0.005 ∧ 30 * ((0.4 : ℝ) / 72) < 0.6 / 3 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [Eper, abs_lt]

/-! ## Pogoste napake in povzetek -/

/-- Iz masnega deleža w vlaken in gostot dobimo prostorninski delež.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#masni-delez
besedilo: »Masni delež pretvoriš z gostotama faz.« -/
theorem masni_delez (Vv Vm ρv ρm : ℝ) (h1 : 0 < Vv) (h2 : 0 < Vm) (r1 : 0 < ρv) (r2 : 0 < ρm) :
    let w := ρv * Vv / (ρv * Vv + ρm * Vm)
    Vv / (Vv + Vm) = w / ρv / (w / ρv + (1 - w) / ρm) := by
  intro w
  have s : 0 < ρv * Vv + ρm * Vm := by positivity
  have a : w / ρv = Vv / (ρv * Vv + ρm * Vm) := by simp only [w]; field_simp
  have b : (1 - w) / ρm = Vm / (ρv * Vv + ρm * Vm) := by simp only [w]; field_simp; ring
  rw [a, b]; field_simp

example := masni_delez 0.6 0.4 1.8 1.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Prekratko vlakno trdnosti ne doseže.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#prekratko-vlakno
besedilo: »Vlakno, krajše od kritične dolžine, se ne obremeni do svoje trdnosti« -/
theorem prekratko_vlakno (σ d τ l : ℝ) (hd : 0 < d) (hτ : 0 < τ) (h : l < σ * d / (2 * τ)) : ¬ doseze σ d τ l := by
  rw [doseze_iff hd hτ]; exact not_le.2 h

example := prekratko_vlakno 3500 7e-6 40 0.2e-3 (by norm_num) (by norm_num) (by norm_num)

/-- Med končno mnogo razpokami da najnižjo kritično napetost najdaljša.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#najdaljsa-razpoka
besedilo: »lom določa najdaljša razpoka, $\sigma_\mathrm{c} = \frac{K_\mathrm{Ic}}{Y\sqrt{\pi a}}$« -/
theorem najdaljsa_razpoka {ι : Type} (K Y : ℝ) (a : ι → ℝ) (j : ι) (hK : 0 < K) (hY : 0 < Y) (ha : ∀ i, 0 < a i) (hj : ∀ i, a i ≤ a j) :
    IsLeast (Set.range fun i => sc K Y (a i)) (K / (Y * √(π * a j))) := by
  refine ⟨⟨j, rfl⟩, ?_⟩
  rintro _ ⟨i, rfl⟩
  have p := Real.pi_pos
  have q := ha i
  have : √(π * a i) ≤ √(π * a j) := Real.sqrt_le_sqrt (mul_le_mul_of_nonneg_left (hj i) p.le)
  exact div_le_div_of_nonneg_left hK.le (by positivity) (mul_le_mul_of_nonneg_left this hY.le)

example := najdaljsa_razpoka (ι := Unit) 4 1 (fun _ => 5e-5) () (by norm_num) (by norm_num) (fun _ => by norm_num) (fun _ => le_rfl)

/-- Pravilo mešanic v obeh smereh in kritična dolžina.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#povzetek-pravilo
besedilo: »Pravilo mešanic: $E_\parallel = E_\mathrm{v}V_\mathrm{v} + E_\mathrm{m}V_\mathrm{m}$, $\frac{1}{E_\perp} = \frac{V_\mathrm{v}}{E_\mathrm{v}} + \frac{V_\mathrm{m}}{E_\mathrm{m}}$; kritična dolžina vlakna $l_\mathrm{c} = \frac{\sigma_\mathrm{v}d}{2\tau_\mathrm{c}}$.« -/
theorem povzetek_pravilo (Ev Em V E₁ E₂ ε σ σv d τ l : ℝ) (hε : ε ≠ 0) (hσ : σ ≠ 0) (hd : 0 < d) (hτ : 0 < τ) (h1 : E₁ * ε = Ev * ε * V + Em * ε * (1 - V))
    (h2 : σ / E₂ = V * (σ / Ev) + (1 - V) * (σ / Em)) (h3 : σv * (π * d ^ 2 / 4) = τ * (π * d * (l / 2))) : E₁ = Ev * V + Em * (1 - V) ∧ 1 / E₂ = V / Ev + (1 - V) / Em ∧ l = σv * d / (2 * τ) := by
  have k := primer_4_obrazca Ev Em V E₁ E₂ ε σ hε hσ
  refine ⟨k.1.1 h1, k.2.1 h2, ?_⟩
  have p := Real.pi_pos
  rw [eq_div_iff (by positivity)]
  apply mul_left_cancel₀ (show π * d / 4 ≠ 0 by positivity)
  linarith

example := povzetek_pravilo 2 6 0.5 4 3 1 12 4 1 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by ring)

/-! ## Naloga 1 -/

/-- Prostorninski delež vlaken za modul 100 GPa.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#naloga-1-delez
besedilo: »(a) Iz $100 = 230V_\mathrm{v} + 3{,}5(1 - V_\mathrm{v})$ sledi $V_\mathrm{v} = \frac{100 - 3{,}5}{230 - 3{,}5} \approx 0{,}426$.« -/
theorem naloga_1_delez (V : ℝ) : (100 = 230 * V + 3.5 * (1 - V) ↔ V = (100 - 3.5) / (230 - 3.5)) ∧ |((100 : ℝ) - 3.5) / (230 - 3.5) - 0.426| < 0.0005 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [eq_div_iff (by norm_num)]
  constructor <;> intro h <;> linarith

/-- Gostota, z zaokroženim in z natančnim deležem.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#naloga-1-gostota
besedilo: »Gostota: $\rho = 1{,}8 \cdot 0{,}426 + 1{,}2 \cdot 0{,}574 \approx 1{,}456\,\mathrm{g/cm^3}$.« -/
theorem naloga_1_gostota (V : ℝ) (h : Epar 230 3.5 V = 100) : (1 : ℝ) - 0.426 = 0.574 ∧ |(1.8 : ℝ) * 0.426 + 1.2 * 0.574 - 1.456| < 0.0005 ∧ |1.8 * V + 1.2 * (1 - V) - 1.456| < 0.0005 := by
  have e : V = (100 - 3.5) / (230 - 3.5) := (naloga_1_delez V).1.1 h.symm
  refine ⟨by norm_num, by norm_num [abs_lt], by rw [e]; norm_num [abs_lt]⟩

example := naloga_1_gostota ((100 - 3.5) / (230 - 3.5)) (by norm_num [Epar])

/-- Deformacija, enaka za obe fazi.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#naloga-1-deformacija
besedilo: »(b) Vzdolž je deformacija za obe fazi enaka: $\varepsilon = \frac{500\,\mathrm{MPa}}{100\,000\,\mathrm{MPa}} = 0{,}005$.« -/
theorem naloga_1_deformacija (ε V : ℝ) (hE : Epar 230000 3500 V = 100000) (h : 230000 * ε * V + 3500 * ε * (1 - V) = 500) : ε = 500 / 100000 ∧ ε = 0.005 := by
  have : ε * Epar 230000 3500 V = 500 := by rw [Epar]; linarith
  rw [hE] at this
  constructor <;> linarith

example := naloga_1_deformacija 0.005 (96500 / 226500) (by norm_num [Epar]) (by norm_num)

/-- Napetosti faz po Hookovem zakonu.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#naloga-1-napetosti
besedilo: »Napetost v vlaknih: $230\,000 \cdot 0{,}005 = 1150\,\mathrm{MPa}$; v matrici: $3500 \cdot 0{,}005 = 17{,}5\,\mathrm{MPa}$.« -/
theorem naloga_1_napetosti (ε : ℝ) (h : 100000 * ε = 500) : 230000 * ε = 1150 ∧ 3500 * ε = 17.5 := by constructor <;> linarith

example := naloga_1_napetosti 0.005 (by norm_num)

/-- Preizkus: z zaokroženima deležema približno, z natančnim deležem natanko 500 MPa.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#naloga-1-ravnotezje
besedilo: »Preizkus ravnotežja: $0{,}426 \cdot 1150 + 0{,}574 \cdot 17{,}5 \approx 500\,\mathrm{MPa}$.« -/
theorem naloga_1_ravnotezje (V : ℝ) (h : Epar 230 3.5 V = 100) : |(0.426 : ℝ) * 1150 + 0.574 * 17.5 - 500| < 0.5 ∧ V * 1150 + (1 - V) * 17.5 = 500 := by
  refine ⟨by norm_num [abs_lt], ?_⟩
  rw [Epar] at h; linarith

example := naloga_1_ravnotezje ((100 - 3.5) / (230 - 3.5)) (by norm_num [Epar])

/-- Kritična dolžina.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#naloga-1-kriticna
besedilo: »(c) Kritična dolžina: $l_\mathrm{c} = \frac{3500 \cdot 7 \cdot 10^{-6}}{2 \cdot 40} \approx 3{,}06 \cdot 10^{-4}\,\mathrm{m} \approx 0{,}31\,\mathrm{mm}$.« -/
theorem naloga_1_kriticna : IsLeast {l | doseze 3500 7e-6 40 l} (3500 * 7e-6 / (2 * 40)) ∧ |(3500 : ℝ) * 7e-6 / (2 * 40) - 3.06e-4| < 0.005e-4 ∧ |(3500 : ℝ) * 7e-6 / (2 * 40) * 1000 - 0.31| < 0.005 :=
  ⟨kriticna_dolzina _ _ _ (by norm_num) (by norm_num), by norm_num [abs_lt], by norm_num [abs_lt]⟩

/-- Vlakna 0,2 mm trdnosti ne dosežejo.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#naloga-1-kratka
besedilo: »Vlakna z $0{,}2\,\mathrm{mm}$ so krajša od $l_\mathrm{c}$, zato se nobeno vlakno ne obremeni do trdnosti« -/
theorem naloga_1_kratka : (0.2e-3 : ℝ) < 3500 * 7e-6 / (2 * 40) ∧ ¬ doseze 3500 7e-6 40 0.2e-3 :=
  ⟨by norm_num, prekratko_vlakno _ _ _ _ (by norm_num) (by norm_num) (by norm_num)⟩

/-- Odgovor.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#naloga-1-odgovor
besedilo: »potrebno je $42{,}6\,\%$ vlaken, gostota $1{,}46\,\mathrm{g/cm^3}$; pri $500\,\mathrm{MPa}$ je $\varepsilon = 0{,}5\,\%$, vlakna nosijo $1150\,\mathrm{MPa}$, matrica le $17{,}5\,\mathrm{MPa}$. Kratka vlakna niso primerna, potrebna bi bila vsaj okoli $0{,}3\,\mathrm{mm}$ dolga« -/
theorem naloga_1_odgovor (V ε : ℝ) (h : Epar 230 3.5 V = 100) (he : 100000 * ε = 500) : |V * 100 - 42.6| < 0.05 ∧ |1.8 * V + 1.2 * (1 - V) - 1.46| < 0.005 ∧ ε * 100 = 0.5 ∧ 230000 * ε = 1150 ∧
    3500 * ε = 17.5 ∧ ¬ doseze 3500 7e-6 40 0.2e-3 ∧ ∃ l, IsLeast {l | doseze 3500 7e-6 40 l} l ∧ |l * 1000 - 0.3| < 0.05 := by
  have e : V = (100 - 3.5) / (230 - 3.5) := (naloga_1_delez V).1.1 h.symm
  exact ⟨by rw [e]; norm_num [abs_lt], by rw [e]; norm_num [abs_lt], by linarith, by linarith, by linarith, naloga_1_kratka.2, _, naloga_1_kriticna.1, by norm_num [abs_lt]⟩

example := naloga_1_odgovor ((100 - 3.5) / (230 - 3.5)) 0.005 (by norm_num [Epar]) (by norm_num)

/-! ## Naloga 2 -/

/-- Izpeljava za vlečno smer vlaken: vlakna in matrica dolžine L; prostorninski delež je enak deležu preseka.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#naloga-2-vzdolz
besedilo: »(b) Vzdolž: sila $F = F_\mathrm{v} + F_\mathrm{m}$, deformacija enaka $\varepsilon$. Z $F_i = E_i\varepsilon A_i$ in deljenjem s presekom $A$: $\sigma = \varepsilon(E_\mathrm{v}V_\mathrm{v} + E_\mathrm{m}V_\mathrm{m})$, torej $E_\parallel = E_\mathrm{v}V_\mathrm{v} + E_\mathrm{m}V_\mathrm{m}$ (prostorninski delež je pri dolgih vlaknih enak deležu preseka).« -/
theorem naloga_2_vzdolz (Ev Em ε Av Am L F Fv Fm : ℝ) (hv : 0 < Av) (hm : 0 < Am) (hL : 0 < L) (h1 : Fv = Ev * ε * Av) (h2 : Fm = Em * ε * Am) (h : F = Fv + Fm) :
    Av * L / (Av * L + Am * L) = Av / (Av + Am) ∧ F / (Av + Am) = ε * (Ev * (Av / (Av + Am)) + Em * (Am / (Av + Am))) ∧
    (ε ≠ 0 → F / (Av + Am) / ε = Ev * (Av / (Av + Am)) + Em * (Am / (Av + Am))) := by
  have s : 0 < Av + Am := by positivity
  have k : F / (Av + Am) = ε * (Ev * (Av / (Av + Am)) + Em * (Am / (Av + Am))) := by rw [h, h1, h2]; field_simp
  exact ⟨by field_simp, k, fun hε => by rw [k, mul_div_cancel_left₀ _ hε]⟩

example := naloga_2_vzdolz 230 3.5 0.005 0.6 0.4 2 0.697 0.69 0.007 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Izpeljava za prečno smer: raztezka plasti z debelinama hv, hm se seštejeta.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#naloga-2-precno
besedilo: »Prečno: napetost $\sigma$ je v obeh fazah enaka, raztezka se seštejeta sorazmerno z debelinama: $\varepsilon = V_\mathrm{v}\frac{\sigma}{E_\mathrm{v}} + V_\mathrm{m}\frac{\sigma}{E_\mathrm{m}}$, torej $\frac{1}{E_\perp} = \frac{V_\mathrm{v}}{E_\mathrm{v}} + \frac{V_\mathrm{m}}{E_\mathrm{m}}$.« -/
theorem naloga_2_precno (Ev Em σ hv hm ΔL : ℝ) (h1 : 0 < hv) (h2 : 0 < hm) (hσ : σ ≠ 0) (h : ΔL = hv * (σ / Ev) + hm * (σ / Em)) :
    ΔL / (hv + hm) = hv / (hv + hm) * (σ / Ev) + hm / (hv + hm) * (σ / Em) ∧ ∀ E, σ / E = ΔL / (hv + hm) → 1 / E = hv / (hv + hm) / Ev + hm / (hv + hm) / Em := by
  have s : 0 < hv + hm := by positivity
  refine ⟨by rw [h]; ring, fun E e => (precno Ev Em σ hv hm E h1 h2 hσ ?_).1⟩
  rw [e, h]; field_simp

example := (naloga_2_precno 2 6 12 1 1 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 3 (by norm_num)

/-- pomozno -/
theorem produkt {Ev Em : ℝ} (hv : 0 < Ev) (hm : 0 < Em) (V W : ℝ) : (Ev * V + Em * W) * (V / Ev + W / Em) = V ^ 2 + W ^ 2 + V * W * (Ev / Em + Em / Ev) := by
  field_simp; ring

/-- Zmnožek modula vzdolž in obratne vrednosti modula prečno.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#naloga-2-produkt
besedilo: »(c) Velja $E_\parallel \cdot \frac{1}{E_\perp} = (E_\mathrm{v}V_\mathrm{v} + E_\mathrm{m}V_\mathrm{m})\left(\frac{V_\mathrm{v}}{E_\mathrm{v}} + \frac{V_\mathrm{m}}{E_\mathrm{m}}\right) = V_\mathrm{v}^2 + V_\mathrm{m}^2 + V_\mathrm{v}V_\mathrm{m}\left(\frac{E_\mathrm{v}}{E_\mathrm{m}} + \frac{E_\mathrm{m}}{E_\mathrm{v}}\right)$.« -/
theorem naloga_2_produkt (Ev Em V : ℝ) (hv : 0 < Ev) (hm : 0 < Em) : Epar Ev Em V * (1 / Eper Ev Em V) = (Ev * V + Em * (1 - V)) * (V / Ev + (1 - V) / Em) ∧
    Epar Ev Em V * (1 / Eper Ev Em V) = V ^ 2 + (1 - V) ^ 2 + V * (1 - V) * (Ev / Em + Em / Ev) := by
  have a : Epar Ev Em V * (1 / Eper Ev Em V) = (Ev * V + Em * (1 - V)) * (V / Ev + (1 - V) / Em) := by rw [Epar, Eper, one_div_one_div]
  exact ⟨a, a.trans (produkt hv hm _ _)⟩

example := naloga_2_produkt 230 3.5 0.6 (by norm_num) (by norm_num)

/-- Vsota števila in obratne vrednosti.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#naloga-2-vsota
besedilo: »Za $x = \frac{E_\mathrm{v}}{E_\mathrm{m}} > 0$, $x \ne 1$, je $x + \frac1x > 2$, ker je $\left(\sqrt x - \frac{1}{\sqrt x}\right)^2 > 0$.« -/
theorem naloga_2_vsota (x : ℝ) (hx : 0 < x) (h1 : x ≠ 1) : (√x - 1 / √x) ^ 2 = x + 1 / x - 2 ∧ 0 < (√x - 1 / √x) ^ 2 ∧ 2 < x + 1 / x := by
  have s : 0 < √x := by positivity
  have q : √x ^ 2 = x := Real.sq_sqrt hx.le
  have e : (√x - 1 / √x) ^ 2 = x + 1 / x - 2 := by
    rw [sub_sq, one_div, inv_pow, q, mul_assoc, mul_inv_cancel₀ s.ne']; ring
  have p : 0 < (√x - 1 / √x) ^ 2 := by
    have k : √x - 1 / √x ≠ 0 := fun h => by
      rw [h] at e
      have : (x - 1) ^ 2 = 0 := by field_simp at e; nlinarith
      exact h1 (by nlinarith [pow_eq_zero_iff two_ne_zero |>.1 this])
    positivity
  exact ⟨e, p, by linarith⟩

example := naloga_2_vsota 4 (by norm_num) (by norm_num)

/-- pomozno -/
theorem strogo {Ev Em V : ℝ} (hv : 0 < Ev) (hm : 0 < Em) (h0 : 0 < V) (h1 : V < 1) (hne : Ev ≠ Em) : 1 < Epar Ev Em V * (1 / Eper Ev Em V) ∧ Eper Ev Em V < Epar Ev Em V := by
  have w : 0 < 1 - V := by linarith
  have a := (naloga_2_vsota (Ev / Em) (by positivity) (by rw [ne_eq, div_eq_one_iff_eq hm.ne']; exact hne)).2.2
  rw [one_div_div] at a
  have b : 1 < Epar Ev Em V * (1 / Eper Ev Em V) := by
    rw [(naloga_2_produkt Ev Em V hv hm).2]; nlinarith [mul_pos (mul_pos h0 w) (sub_pos.2 a)]
  have c : 0 < Eper Ev Em V := by rw [Eper]; positivity
  refine ⟨b, ?_⟩
  rwa [mul_one_div, one_lt_div c] at b

/-- Sklep: modul vzdolž je strogo večji.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#naloga-2-sklep
besedilo: »Zato je izraz večji od $V_\mathrm{v}^2 + V_\mathrm{m}^2 + 2V_\mathrm{v}V_\mathrm{m} = (V_\mathrm{v} + V_\mathrm{m})^2 = 1$, torej $E_\parallel > E_\perp$.« -/
theorem naloga_2_sklep (Ev Em V : ℝ) (hv : 0 < Ev) (hm : 0 < Em) (h0 : 0 < V) (h1 : V < 1) (hne : Ev ≠ Em) : V ^ 2 + (1 - V) ^ 2 + 2 * V * (1 - V) = (V + (1 - V)) ^ 2 ∧ (V + (1 - V)) ^ 2 = 1 ∧
    1 < Epar Ev Em V * (1 / Eper Ev Em V) ∧ Epar Ev Em V > Eper Ev Em V := ⟨by ring, by ring, strogo hv hm h0 h1 hne⟩

example := naloga_2_sklep 230 3.5 0.6 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Prečni modul ne preseže vzdolžnega, enaka sta natanko pri enakih fazah (za 0 < V < 1).
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#naloga-2-odgovor
besedilo: »prečni modul je vedno manjši (harmonična sredina je manjša od aritmetične), enaka sta le pri enakih fazah« -/
theorem naloga_2_odgovor (Ev Em V : ℝ) (hv : 0 < Ev) (hm : 0 < Em) (h0 : 0 < V) (h1 : V < 1) : (Ev ≠ Em → Eper Ev Em V < Epar Ev Em V) ∧ (Eper Ev Em V = Epar Ev Em V ↔ Ev = Em) := by
  refine ⟨fun h => (strogo hv hm h0 h1 h).2, fun h => ?_, ?_⟩
  · by_contra k; exact (strogo hv hm h0 h1 k).2.ne h
  · rintro rfl
    rw [Eper, Epar, ← add_div, ← mul_add, add_sub_cancel, one_div_one_div, mul_one]

example := naloga_2_odgovor 230 3.5 0.6 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Statistika loma in kviz -/

/-- Verjetnost preživetja pri napetosti σ (Weibullova porazdelitev). -/
def prezivetje (σ₀ m σ : ℝ) : ℝ := exp (-(σ / σ₀) ^ m)

/-- Vzorec iz n > 1 enakih neodvisnih delov preživi, če preživijo vsi deli: njegovo preživetje je spet Weibullovo z merilom σ₀/n^(1/m) < σ₀ in je pri vsaki napetosti manjše.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#vecji-vzorec
besedilo: »Večji vzorec ima več napak in je v povprečju šibkejši.« -/
theorem vecji_vzorec (σ₀ m σ : ℝ) (n : ℕ) (h0 : 0 < σ₀) (hm : 0 < m) (hσ : 0 < σ) (hn : 1 < n) : ∏ _ : Fin n, prezivetje σ₀ m σ = prezivetje (σ₀ / (n : ℝ) ^ (1 / m)) m σ ∧ σ₀ / (n : ℝ) ^ (1 / m) < σ₀ ∧
    ∏ _ : Fin n, prezivetje σ₀ m σ < prezivetje σ₀ m σ := by
  have n1 : (1 : ℝ) < n := by exact_mod_cast hn
  have np : (0 : ℝ) < n := by linarith
  have r : 0 < (σ / σ₀) ^ m := by positivity
  have e : ∏ _ : Fin n, prezivetje σ₀ m σ = exp (-(n * (σ / σ₀) ^ m)) := by
    rw [Finset.prod_const, Finset.card_univ, Fintype.card_fin, prezivetje, ← Real.exp_nat_mul]; ring_nf
  refine ⟨?_, ?_, ?_⟩
  · rw [e, prezivetje, div_div_eq_mul_div, mul_div_right_comm, Real.mul_rpow (by positivity) (by positivity), ← Real.rpow_mul np.le, one_div_mul_cancel hm.ne', Real.rpow_one, mul_comm]
  · exact div_lt_self h0 (Real.one_lt_rpow n1 (by positivity))
  · rw [e, prezivetje, Real.exp_lt_exp]; nlinarith

example := vecji_vzorec 300 10 200 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Specifične togosti treh materialov in njihov vrstni red.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#kviz-togost
besedilo: »$\frac{E}{\rho}$: kompozit $89$, jeklo $26{,}8$, aluminij $25{,}9$ (v $\mathrm{GPa\,cm^3/g}$).« -/
theorem kviz_togost : |(139 : ℝ) / 1.56 - 89| < 0.5 ∧ |(210 : ℝ) / 7.85 - 26.8| < 0.05 ∧ |(70 : ℝ) / 2.7 - 25.9| < 0.05 ∧ (70 : ℝ) / 2.7 < 210 / 7.85 ∧ (210 : ℝ) / 7.85 < 139 / 1.56 := by norm_num [abs_lt]

/-- Štirikratna dolžina podvoji imenovalec, zato trdnost pade na polovico (ne na četrtino ali šestnajstino).
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#kviz-razpoka
besedilo: »$\sigma_\mathrm{c} = \frac{K_\mathrm{Ic}}{Y\sqrt{\pi a}}$; pri $4a$ je imenovalec dvakrat večji.« -/
theorem kviz_razpoka (K Y a : ℝ) (hK : 0 < K) (hY : 0 < Y) (ha : 0 < a) : Y * √(π * (4 * a)) = 2 * (Y * √(π * a)) ∧ sc K Y (4 * a) = sc K Y a / 2 ∧ sc K Y (4 * a) ≠ sc K Y a / 4 ∧ sc K Y (4 * a) ≠ sc K Y a / 16 := by
  have p : 0 < sc K Y a := by rw [sc]; positivity
  refine ⟨?_, sc_stiri K Y a, by rw [sc_stiri]; intro h; linarith, by rw [sc_stiri]; intro h; linarith⟩
  rw [show π * (4 * a) = 2 ^ 2 * (π * a) by ring, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]; ring

example := kviz_razpoka 4 1 5e-5 (by norm_num) (by norm_num) (by norm_num)

/-- Razmerje 0,556 da edino koordinacijsko število 6.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#kviz-razmerje
besedilo: »$\frac{0{,}100}{0{,}180} \approx 0{,}556$, kar je med $0{,}414$ in $0{,}732$« -/
theorem kviz_razmerje : |(0.100 : ℝ) / 0.180 - 0.556| < 0.0005 ∧ (0.414 : ℝ) < 0.100 / 0.180 ∧ (0.100 : ℝ) / 0.180 < 0.732 ∧ ∀ k, Kst (0.100 / 0.180) k ↔ k = 6 :=
  ⟨by norm_num [abs_lt], by norm_num, by norm_num, kst6 (by norm_num) (by norm_num)⟩

/-- Modul vzdolž; harmonično pravilo (93), navadno povprečje (235) in zamenjana deleža (301) dajo druge vrednosti.
trditev: UNI-UMFERI-MATER1/keramika-in-kompoziti#kviz-modul
besedilo: »$E_\parallel = 400 \cdot 0{,}3 + 70 \cdot 0{,}7 = 120 + 49 = 169\,\mathrm{GPa}$.« -/
theorem kviz_modul : Epar 400 70 0.3 = 400 * 0.3 + 70 * 0.7 ∧ (400 : ℝ) * 0.3 = 120 ∧ (70 : ℝ) * 0.7 = 49 ∧ Epar 400 70 0.3 = 169 ∧ |Eper 400 70 0.3 - 93| < 0.5 ∧ ((400 : ℝ) + 70) / 2 = 235 ∧ Epar 400 70 0.7 = 301 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [Epar, Eper, abs_lt]

end Evklid.Lekcije.UNI_UMFERI_MATER1.KeramikaInKompoziti
