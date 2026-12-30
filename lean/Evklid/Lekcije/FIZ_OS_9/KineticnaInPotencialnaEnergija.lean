/-
vir: content/lessons/FIZ-OS-9/kineticna-in-potencialna-energija.md
sha256: 364e1b9655a38b8e3ea7c438789cf0f7c62f527e7b7ec0d708753968f13aefab
Model: količine so realna števila v osnovnih enotah SI (kg, m, s, N, J), enote so izpuščene, g = 10. `Wp m g h` = m·g·h, `Wk m v` = m·v²/2.
Da je `Wp` delo pri enakomernem dvigu, je izpeljano iz 2. Newtonovega zakona. Ohranitev mehanske energije je izpeljana za navpično gibanje
s pospeškom −g (`ohranitev`); v nalogah je predpostavka: `Spust m g h v` pomeni energija v mirovanju na višini h = energija s hitrostjo v
na višini 0. Trenje: notranja energija Q je razlika mehanskih energij (ohranitev celotne energije). `kmh x` je x km/h v m/s, `cm` = 1/100 m,
kJ = 1000 J. »≈« je dokazan z mejami na zapisana mesta.
Ni v Leanu: da se energija v resnici ohranja in da se pri trenju telesi segrejeta (izkušnja), izgube pri gugalnici, energija kot zmožnost dela, globina
žeblja, hidroelektrarna, kozarca z vodo in luknjo kot prispodoba, simulacija, zgodbe, navodila.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_OS_9.KineticnaInPotencialnaEnergija

/-- Potencialna energija na višini h nad ničelno ravnjo. -/
def Wp (m g h : ℝ) : ℝ := m * g * h
/-- Kinetična energija. -/
noncomputable def Wk (m v : ℝ) : ℝ := m * v ^ 2 / 2
/-- Hitrost x km/h v m/s. -/
noncomputable def kmh (x : ℝ) : ℝ := x * 1000 / 3600
/-- Centimeter v metrih. -/
noncomputable def cm : ℝ := 1 / 100
/-- Kilojoule v joulih. -/
def kJ : ℝ := 1000

/-- Spust iz mirovanja z višine h do ničelne ravni brez trenja: ohranitev mehanske energije. -/
def Spust (m g h v : ℝ) : Prop := Wk m 0 + Wp m g h = Wk m v + Wp m g 0

/-- pomozno -/
theorem spust_iff {m g h v : ℝ} (hm : 0 < m) : Spust m g h v ↔ v ^ 2 = 2 * g * h := by
  unfold Spust Wk Wp
  constructor
  · intro e
    have : m * (v ^ 2 - 2 * g * h) = 0 := by linarith
    linarith [(mul_eq_zero.1 this).resolve_left hm.ne']
  · intro e; rw [e]; ring

/-- pomozno -/
theorem spust_koren {m g h v : ℝ} (hm : 0 < m) (hv : 0 ≤ v) (e : Spust m g h v) : v = √(2 * g * h) := by
  rw [← (spust_iff hm).1 e, Real.sqrt_sq hv]

/-- Mehanska energija pri spustu: vsa potencialna je na koncu kinetična.
pomozno -/
theorem spust_energija {m g h v : ℝ} (e : Spust m g h v) : Wp m g h = Wk m v := by
  unfold Spust at e
  have a : Wk m 0 = 0 := by simp [Wk]
  have b : Wp m g 0 = 0 := by simp [Wp]
  linarith

/-- pomozno -/
theorem meja {v x b d : ℝ} (hv : 0 ≤ v) (h : v ^ 2 = x) (hb : 0 ≤ b - d) (hd : 0 < d) (h1 : (b - d) ^ 2 < x)
    (h2 : x < (b + d) ^ 2) : |v - b| < d := by
  rw [abs_lt]
  have h3 := lt_of_pow_lt_pow_left₀ 2 hv (by rw [h]; exact h1 : (b - d) ^ 2 < v ^ 2)
  have h4 := lt_of_pow_lt_pow_left₀ 2 (by linarith) (by rw [h]; exact h2 : v ^ 2 < (b + d) ^ 2)
  constructor <;> linarith

/-- Navpično gibanje: hitrost je odvod višine y, pospešek je −g (pada brez upora zraka).
pomozno -/
theorem mehanska_stalna (y v : ℝ → ℝ) (m g : ℝ) (hy : ∀ t, HasDerivAt y (v t) t) (hv : ∀ t, HasDerivAt v (-g) t) (t₁ t₂ : ℝ) :
    Wk m (v t₁) + Wp m g (y t₁) = Wk m (v t₂) + Wp m g (y t₂) := by
  have hd : ∀ t, HasDerivAt (fun t => Wk m (v t) + Wp m g (y t)) 0 t := fun t => by
    have a := (((hv t).pow 2).const_mul m).div_const 2
    have b := (hy t).const_mul (m * g)
    refine (a.add b).congr_deriv ?_
    push_cast; ring
  exact is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t₁ t₂

/-- Prosti pad z višine h: y = h − gt²/2, v = −gt.
pomozno -/
theorem prosti_pad (g h : ℝ) : (∀ t, HasDerivAt (fun t : ℝ => h - g * t ^ 2 / 2) (-(g * t)) t) ∧
    ∀ t, HasDerivAt (fun t : ℝ => -(g * t)) (-g) t := by
  refine ⟨fun t => ?_, fun t => ?_⟩
  · exact ((((hasDerivAt_pow 2 t).const_mul g).div_const 2).const_sub h).congr_deriv (by push_cast; ring)
  · simpa using (hasDerivAt_id t).const_mul (-g)

/-- Prosti pad z višine 20 pri g = 10.
pomozno -/
theorem pada_y : ∀ t, HasDerivAt (fun t : ℝ => 20 - 10 * t ^ 2 / 2) (-(10 * t)) t := (prosti_pad 10 20).1

/-- pomozno -/
theorem pada_v : ∀ t, HasDerivAt (fun t : ℝ => -(10 * t)) (-10) t := (prosti_pad 10 20).2

/-! ## Razlaga -/

/-- 1. Enakomerno dviganje (a = 0, 2. Newtonov zakon F − mg = ma): F = mg, delo F·h = mgh; opeka 2 kg na 3 m.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#dviganje
besedilo: »pri enakomernem dviganju premagaš težo $F_g = m g$ po poti $h$. Opravljeno delo je $A = m g h$ (računamo z $g = 10\,\frac{\text{N}}{\text{kg}}$). Zidar dvigne opeko z maso $2\,\text{kg}$ na oder, visok $3\,\text{m}$, in opravi $60\,\text{J}$ dela.« -/
theorem dviganje (F m g a h : ℝ) (ha : a = 0) (hN : F - m * g = m * a) : F = m * g ∧ F * h = m * g * h ∧ (2 : ℝ) * 10 * 3 = 60 := by
  have : F = m * g := by rw [ha] at hN; linarith
  exact ⟨this, by rw [this], by norm_num⟩

example := dviganje 20 2 10 0 3 (by norm_num) (by norm_num)

/-- 2. Obrazec: delo sile F pri enakomernem dvigu (a = 0, 2. Newtonov zakon) je mgh.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#wp
besedilo: »$$W_p = m g h$$«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem wp (F m g a h : ℝ) (ha : a = 0) (hN : F - m * g = m * a) : Wp m g h = F * h ∧ Wp m g h = m * g * h :=
  ⟨by rw [(dviganje F m g a h ha hN).1, Wp], rfl⟩

example := wp 20 2 10 0 3 (by norm_num) (by norm_num)

/-- 2. Potencialna energija je enaka delu pri enakomernem dvigu.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#delo-in-wp
besedilo: »Formula je ista kot za delo pri dviganju.« -/
theorem delo_in_wp (F m g a h : ℝ) (ha : a = 0) (hN : F - m * g = m * a) : F * h = Wp m g h := (dviganje F m g a h ha hN).2.1

example := delo_in_wp 20 2 10 0 3 (by norm_num) (by norm_num)

/-- 2. Opeka na odru 3 m glede na tla in glede na oder (višina 3 − 3).
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#nicelna-raven
besedilo: »Opeka na odru ima glede na tla $60\,\text{J}$, glede na oder pa $0\,\text{J}$.« -/
theorem nicelna_raven : Wp 2 10 3 = 60 ∧ Wp 2 10 (3 - 3) = 0 := by norm_num [Wp]

/-- 3. Obrazec: stalna sila F = ma (2. Newtonov zakon) pospeši telo iz mirovanja; na poti s = at²/2 doseže hitrost v = at in opravi delo mv²/2.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#wk
besedilo: »$$W_k = \frac{m v^2}{2}$$« -/
theorem wk (F m a s v t : ℝ) (hF : F = m * a) (hs : s = a * t ^ 2 / 2) (hv : v = a * t) : F * s = Wk m v ∧ Wk m v = m * v ^ 2 / 2 := by
  refine ⟨?_, rfl⟩
  unfold Wk; rw [hF, hs, hv]; ring

example := wk 6 2 3 6 6 2 (by norm_num) (by norm_num) (by norm_num)

/-- Tabela: dvakratna višina oziroma hitrost, za vse vrednosti.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#tabela-dvakrat
besedilo: »| $h$ ali $v$ $2\times$ | $2\times$ več | $4\times$ več |« -/
theorem tabela_dvakrat (m g h v : ℝ) : Wp m g (2 * h) = 2 * Wp m g h ∧ Wk m (2 * v) = 4 * Wk m v := by
  unfold Wp Wk; constructor <;> ring

/-- Tabela: pri m, g > 0 sta energiji 0 natanko pri h = 0 oziroma v = 0.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#tabela-nic
besedilo: »| nič, ko | $h = 0$ | $v = 0$ |« -/
theorem tabela_nic (m g h v : ℝ) (hm : 0 < m) (hg : 0 < g) : (Wp m g h = 0 ↔ h = 0) ∧ (Wk m v = 0 ↔ v = 0) := by
  unfold Wp Wk
  simp [hm.ne', hg.ne']

example := tabela_nic 2 10 3 5 (by norm_num) (by norm_num)

/-- 3. Višina na prvo potenco, hitrost na drugo: k-kratna višina oziroma hitrost.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#kljucna-razlika
besedilo: »Ključna razlika je v tretji vrstici: višina je v formuli na prvo potenco, hitrost pa **kvadrirana**. Potencialna energija je nič na ničelni ravni, kinetična, ko telo miruje.« -/
theorem kljucna_razlika (m g h v k : ℝ) : Wp m g (k * h) = k * Wp m g h ∧ Wk m (k * v) = k ^ 2 * Wk m v ∧ Wp m g 0 = 0 ∧ Wk m 0 = 0 := by
  unfold Wp Wk; refine ⟨by ring, by ring, by ring, by ring⟩

/-- Premisli: hitrost v ≥ 0 da štirikrat več energije kot 5 m/s natanko pri 10 m/s.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#dvakrat-hitreje
besedilo: »Dvakrat hitreje, z $10\,\frac{\text{m}}{\text{s}}$, ker je $2^2 = 4$. Pri $5\,\frac{\text{m}}{\text{s}}$ ima $6{,}25\,\text{J}$, pri $10\,\frac{\text{m}}{\text{s}}$ pa $\frac{0{,}5 \cdot 100}{2} = 25\,\text{J}$.« -/
theorem dvakrat_hitreje (v : ℝ) (hv : 0 ≤ v) : (Wk 0.5 v = 4 * Wk 0.5 5 ↔ v = 2 * 5) ∧ (2 : ℝ) * 5 = 10 ∧ (2 : ℝ) ^ 2 = 4 ∧
    Wk 0.5 5 = 6.25 ∧ Wk 0.5 10 = 0.5 * 100 / 2 ∧ (0.5 : ℝ) * 100 / 2 = 25 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num [Wk], by norm_num [Wk], by norm_num⟩
  unfold Wk
  constructor
  · intro e; nlinarith
  · rintro rfl; norm_num

example := dvakrat_hitreje 10 (by norm_num)

/-- 4. Spuščeno kladivo in zamah: razmerje energij je 4 na celo število.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#zacetek
besedilo: »Spuščeno kladivo ima na višini $30\,\text{cm} = 0{,}3\,\text{m}$ potencialno energijo $W_p = 0{,}5 \cdot 10 \cdot 0{,}3 = 1{,}5\,\text{J}$. Kladivo z zamahom ima $W_k = \frac{0{,}5 \cdot 25}{2} = 6{,}25\,\text{J}$. Zamah ima približno štirikrat več energije« -/
theorem zacetek : 30 * cm = 0.3 ∧ Wp 0.5 10 (30 * cm) = 0.5 * 10 * 0.3 ∧ (0.5 : ℝ) * 10 * 0.3 = 1.5 ∧ Wk 0.5 5 = 0.5 * 25 / 2 ∧
    (0.5 : ℝ) * 25 / 2 = 6.25 ∧ |Wk 0.5 5 / Wp 0.5 10 (30 * cm) - 4| < 0.5 := by
  refine ⟨by norm_num [cm], by norm_num [cm, Wp], by norm_num, by norm_num [Wk], by norm_num, by rw [abs_lt]; norm_num [Wk, Wp, cm]⟩

/-- 5. Izpeljano iz pospeška −g in hitrosti kot odvoda višine: vsota je v vsakem času enaka; nižje je zato kinetična energija večja (m, g > 0).
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#vsota-enaka
besedilo: »potencialna energija se pretvarja v kinetično. Če upor zraka zanemarimo, njuna vsota ostane enaka.« -/
theorem vsota_enaka (y v : ℝ → ℝ) (m g : ℝ) (hm : 0 < m) (hg : 0 < g) (hy : ∀ t, HasDerivAt y (v t) t)
    (hv : ∀ t, HasDerivAt v (-g) t) (t₁ t₂ : ℝ) : Wk m (v t₁) + Wp m g (y t₁) = Wk m (v t₂) + Wp m g (y t₂) ∧
    (y t₂ < y t₁ → Wp m g (y t₂) < Wp m g (y t₁) ∧ Wk m (v t₁) < Wk m (v t₂)) := by
  have e := mehanska_stalna y v m g hy hv t₁ t₂
  refine ⟨e, fun h => ?_⟩
  have : Wp m g (y t₂) < Wp m g (y t₁) := mul_lt_mul_of_pos_left h (by positivity)
  exact ⟨this, by linarith⟩

example := (vsota_enaka (fun t => 20 - 10 * t ^ 2 / 2) (fun t => -(10 * t)) 0.5 10 (by norm_num) (by norm_num) pada_y pada_v 0 1).2 (by norm_num)

/-- 5. Tabela, začetek: kladivo miruje na 20 m.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#tabela-20
besedilo: »| $20\,\text{m}$ | $100\,\text{J}$ | $0\,\text{J}$ | $100\,\text{J}$ |« -/
theorem tabela_20 : Wp 0.5 10 20 = 100 ∧ Wk 0.5 0 = 0 ∧ Wk 0.5 0 + Wp 0.5 10 20 = 100 := by norm_num [Wp, Wk]

/-- 5. Tabela, na višini 10 m: kinetična energija iz ohranitve.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#tabela-10
besedilo: »| $10\,\text{m}$ | $50\,\text{J}$ | $50\,\text{J}$ | $100\,\text{J}$ |« -/
theorem tabela_10 (v : ℝ) (h : Wk 0.5 0 + Wp 0.5 10 20 = Wk 0.5 v + Wp 0.5 10 10) : Wp 0.5 10 10 = 50 ∧ Wk 0.5 v = 50 ∧
    Wk 0.5 v + Wp 0.5 10 10 = 100 := by
  have a := tabela_20
  have b : Wp 0.5 10 10 = 50 := by norm_num [Wp]
  exact ⟨b, by linarith [a.2.2], by linarith [a.2.2]⟩

example := tabela_10 (√200) (by norm_num [Wk, Wp])

/-- 5. Tabela, pri tleh.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#tabela-0
besedilo: »| $0\,\text{m}$ | $0\,\text{J}$ | $100\,\text{J}$ | $100\,\text{J}$ |« -/
theorem tabela_0 (v : ℝ) (h : Spust 0.5 10 20 v) : Wp 0.5 10 0 = 0 ∧ Wk 0.5 v = 100 ∧ Wk 0.5 v + Wp 0.5 10 0 = 100 := by
  have a := spust_energija h
  have b : Wp 0.5 10 0 = 0 := by norm_num [Wp]
  have c := tabela_20.1
  exact ⟨b, by linarith, by linarith⟩

example := tabela_0 20 (by norm_num [Spust, Wk, Wp])

/-- 6. Iz ohranitve energije pri spustu iz mirovanja.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#mgh-mv2
besedilo: »$$m g h = \frac{m v^2}{2}$$« -/
theorem mgh_mv2 (m g h v : ℝ) (e : Spust m g h v) : m * g * h = m * v ^ 2 / 2 := spust_energija e

example := mgh_mv2 0.5 10 20 20 (by norm_num [Spust, Wk, Wp])

/-- 6. Masa se pokrajša (m > 0), v ≥ 0; kladivo z 20 m; prosti pad v = gt po 2 s pade za 20 m in ima 20 m/s.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#hitrost-na-dnu
besedilo: »Masa je na obeh straneh, zato se pokrajša: $g h = \frac{v^2}{2}$, torej $v^2 = 2 g h$ in $v = \sqrt{2 g h}$. Za kladivo z $20\,\text{m}$ dobimo $v = \sqrt{400} = 20\,\frac{\text{m}}{\text{s}}$, kar je $72\,\frac{\text{km}}{\text{h}}$. Isto hitrost bi dobil iz prostega pada ($v = g t$ po $t = 2\,\text{s}$), le da pri energiji časa ne potrebuješ.« -/
theorem hitrost_na_dnu (m g h v : ℝ) (hm : 0 < m) (hv : 0 ≤ v) (e : m * g * h = m * v ^ 2 / 2) :
    g * h = v ^ 2 / 2 ∧ v ^ 2 = 2 * g * h ∧ v = √(2 * g * h) ∧ √(2 * 10 * 20) = √400 ∧ √400 = 20 ∧ 20 = kmh 72 ∧
      (10 : ℝ) * 2 ^ 2 / 2 = 20 ∧ (10 : ℝ) * 2 = 20 := by
  have h1 : v ^ 2 = 2 * g * h := by
    have : m * (v ^ 2 - 2 * g * h) = 0 := by linarith
    linarith [(mul_eq_zero.1 this).resolve_left hm.ne']
  refine ⟨by linarith, h1, by rw [← h1, Real.sqrt_sq hv], by norm_num, ?_, by norm_num [kmh], by norm_num, by norm_num⟩
  rw [show (400 : ℝ) = 20 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)

example := hitrost_na_dnu 0.5 10 20 20 (by norm_num) (by norm_num) (by norm_num)

/-- Premisli: kladivo 0,5 kg in opeka 2 kg z iste višine; tudi splošno je pri vsakih masah m₁, m₂ > 0 hitrost enaka.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#enaka-hitrost
besedilo: »Ne, obe priletita z enako hitrostjo. Opeka ima štirikrat več potencialne energije, a ima tudi štirikrat večjo maso, ki jo mora spraviti v gibanje. Obe energiji sta sorazmerni z maso, zato se masa pokrajša in $v = \sqrt{2 g h}$ je za obe enaka.« -/
theorem enaka_hitrost (m₁ m₂ g h v₁ v₂ : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) (hv₁ : 0 ≤ v₁) (hv₂ : 0 ≤ v₂) (e₁ : Spust m₁ g h v₁)
    (e₂ : Spust m₂ g h v₂) : v₁ = v₂ ∧ v₁ = √(2 * g * h) ∧ (2 : ℝ) = 4 * 0.5 ∧ Wp 2 g h = 4 * Wp 0.5 g h ∧
    ∀ k m v : ℝ, Wp (k * m) g h = k * Wp m g h ∧ Wk (k * m) v = k * Wk m v := by
  have a := spust_koren h₁ hv₁ e₁
  refine ⟨by rw [a, spust_koren h₂ hv₂ e₂], a, by norm_num, by unfold Wp; ring, fun k m v => ?_⟩
  unfold Wp Wk; constructor <;> ring

example := enaka_hitrost 0.5 2 10 20 20 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [Spust, Wk, Wp])
  (by norm_num [Spust, Wk, Wp])

/-- 7. Mehanska energija E₁ se z notranjo Q > 0 vred ohrani: E₁ = E₂ + Q, zato je E₂ manjša.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#trenje
besedilo: »Vsota $W_k + W_p$ se zato zmanjšuje, celotna energija pa se še vedno ohrani.« -/
theorem trenje (m g h₁ h₂ v₁ v₂ Q : ℝ) (hQ : 0 < Q) (e : Wk m v₁ + Wp m g h₁ = Wk m v₂ + Wp m g h₂ + Q) :
    Wk m v₂ + Wp m g h₂ < Wk m v₁ + Wp m g h₁ := by linarith

example := trenje 20 10 6 0 0 8 560 (by norm_num) (by norm_num [Wk, Wp])

/-! ## Rešeni primeri -/

/-- Primer 1: opeka.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#opeka
besedilo: »Vstavimo: $W_p = 2 \cdot 10 \cdot 3 = 60\,\text{J}$.« -/
theorem opeka : Wp 2 10 3 = 2 * 10 * 3 ∧ (2 : ℝ) * 10 * 3 = 60 := ⟨rfl, by norm_num⟩

/-- Primer 1: enote kot faktorji (kg ≠ 0), joule je N·m.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#opeka-enote
besedilo: »Preverimo enote: $\text{kg} \cdot \frac{\text{N}}{\text{kg}} \cdot \text{m} = \text{N} \cdot \text{m} = \text{J}$.« -/
theorem opeka_enote (kg N m J : ℝ) (hk : kg ≠ 0) (hJ : J = N * m) : kg * (N / kg) * m = N * m ∧ N * m = J :=
  ⟨by field_simp, hJ.symm⟩

example := opeka_enote 1 1 1 1 (by norm_num) (by norm_num)

/-- Primer 1, odgovor: enako delu sile F pri enakomernem dvigu.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#opeka-odgovor
besedilo: »Odgovor: opeka ima glede na tla $60\,\text{J}$ potencialne energije, natanko toliko, kot je bilo delo pri dviganju.« -/
theorem opeka_odgovor (F a : ℝ) (ha : a = 0) (hN : F - 2 * 10 = 2 * a) : Wp 2 10 3 = 60 ∧ F * 3 = Wp 2 10 3 :=
  ⟨by norm_num [Wp], delo_in_wp F 2 10 a 3 ha hN⟩

example := opeka_odgovor 20 0 (by norm_num) (by norm_num)

/-- Primer 2: kvadriramo samo hitrost; m·v² se od (m·v)² razlikuje.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#kolesar-kvadrat
besedilo: »Najprej kvadriramo samo hitrost, ne mase: $v_1^2 = 5^2 = 25$.« -/
theorem kolesar_kvadrat : (5 : ℝ) ^ 2 = 25 ∧ Wk 80 5 = 80 * 5 ^ 2 / 2 ∧ Wk 80 5 ≠ (80 * 5) ^ 2 / 2 := by norm_num [Wk]

/-- Primer 2: kinetična energija pri 5 m/s.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#kolesar-prva
besedilo: »Vstavimo: $W_{k1} = \dfrac{80 \cdot 25}{2} = \dfrac{2000}{2} = 1000\,\text{J}$.« -/
theorem kolesar_prva : Wk 80 5 = 80 * 25 / 2 ∧ (80 : ℝ) * 25 / 2 = 2000 / 2 ∧ (2000 : ℝ) / 2 = 1000 := by norm_num [Wk]

/-- Primer 2: kinetična energija pri 10 m/s.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#kolesar-druga
besedilo: »Pri $v_2$: $v_2^2 = 100$, zato $W_{k2} = \dfrac{80 \cdot 100}{2} = 4000\,\text{J}$.« -/
theorem kolesar_druga : (10 : ℝ) ^ 2 = 100 ∧ Wk 80 10 = 80 * 100 / 2 ∧ (80 : ℝ) * 100 / 2 = 4000 := by norm_num [Wk]

/-- Primer 2, odgovor.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#kolesar-odgovor
besedilo: »Odgovor: kolesar ima $1000\,\text{J}$ ($1\,\text{kJ}$) kinetične energije, pri dvakrat večji hitrosti pa $4000\,\text{J}$, torej štirikrat več.« -/
theorem kolesar_odgovor : Wk 80 5 = 1000 ∧ Wk 80 5 = 1 * kJ ∧ Wk 80 (2 * 5) = 4000 ∧ Wk 80 (2 * 5) = 4 * Wk 80 5 := by
  norm_num [Wk, kJ]

/-- Primer 3: višina iz ohranitve energije (m, g > 0).
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#zabijac-obrazec
besedilo: »Ohranitev energije: $m g h = \dfrac{m v^2}{2}$, torej $h = \dfrac{W_k}{m g}$« -/
theorem zabijac_obrazec (m g h v : ℝ) (hm : 0 < m) (hg : 0 < g) (e : Spust m g h v) : m * g * h = m * v ^ 2 / 2 ∧ h = Wk m v / (m * g) := by
  have a := spust_energija e
  refine ⟨a, ?_⟩
  rw [← a, Wp]; field_simp

example := zabijac_obrazec 400 10 3.2 8 (by norm_num) (by norm_num) (by norm_num [Spust, Wk, Wp])

/-- Primer 3: energija ob udarcu.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#zabijac-udarec
besedilo: »**Energija ob udarcu.** $W_k = \dfrac{400 \cdot 64}{2} = 12\,800\,\text{J}$.« -/
theorem zabijac_udarec : Wk 400 8 = 400 * 64 / 2 ∧ (400 : ℝ) * 64 / 2 = 12800 := by norm_num [Wk]

/-- Primer 3: energija na vrhu iz ohranitve, tam je kinetična 0.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#zabijac-vrh
besedilo: »**Energija na vrhu.** Utež tam miruje, zato ima samo potencialno energijo. Ker se mehanska energija ohrani, je $W_p = 12\,800\,\text{J}$.« -/
theorem zabijac_vrh (h : ℝ) (e : Spust 400 10 h 8) : Wk 400 0 = 0 ∧ Wp 400 10 h = 12800 :=
  ⟨by simp [Wk], by rw [spust_energija e]; norm_num [Wk]⟩

example := zabijac_vrh 3.2 (by norm_num [Spust, Wk, Wp])

/-- Primer 3: višina, natanko ena.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#zabijac-visina
besedilo: »**Višina.** Iz $W_p = m g h$ izrazimo $h$: $h = \dfrac{12\,800}{400 \cdot 10} = 3{,}2\,\text{m}$.« -/
theorem zabijac_visina (h : ℝ) : (Wp 400 10 h = 12800 ↔ h = 12800 / (400 * 10)) ∧ (12800 : ℝ) / (400 * 10) = 3.2 := by
  refine ⟨?_, by norm_num⟩
  unfold Wp; constructor <;> intro e <;> linarith

/-- Primer 3: preverjanje brez mase, za vsako maso m > 0.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#zabijac-preverba
besedilo: »**Preverimo** brez mase: $h = \dfrac{v^2}{2 g} = \dfrac{64}{20} = 3{,}2\,\text{m}$. Masa za višino res ni pomembna.« -/
theorem zabijac_preverba (m h : ℝ) (hm : 0 < m) (e : Spust m 10 h 8) : h = 8 ^ 2 / (2 * 10) ∧ (8 : ℝ) ^ 2 / (2 * 10) = 64 / 20 ∧ (64 : ℝ) / 20 = 3.2 := by
  have := (spust_iff hm).1 e
  exact ⟨by linarith, by norm_num, by norm_num⟩

example := zabijac_preverba 1 3.2 (by norm_num) (by norm_num [Spust, Wk, Wp])

/-- Primer 3, odgovor.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#zabijac-odgovor
besedilo: »Odgovor: žerjav mora utež spustiti z višine $3{,}2\,\text{m}$ nad pilotom; ob udarcu ima $12\,800\,\text{J}$ ($12{,}8\,\text{kJ}$) energije.« -/
theorem zabijac_odgovor (h : ℝ) : (Spust 400 10 h 8 ↔ h = 3.2) ∧ Wk 400 8 = 12800 ∧ Wk 400 8 = 12.8 * kJ := by
  refine ⟨?_, by norm_num [Wk], by norm_num [Wk, kJ]⟩
  rw [spust_iff (by norm_num)]
  constructor <;> intro e <;> linarith

/-- Primer 4: obrazec za hitrost (m > 0, v ≥ 0).
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#tobogan-obrazec
besedilo: »$m g h = \dfrac{m v^2}{2}$, torej $v = \sqrt{2 g h}$« -/
theorem tobogan_obrazec (m g h v : ℝ) (hm : 0 < m) (hv : 0 ≤ v) (e : m * g * h = m * v ^ 2 / 2) : v = √(2 * g * h) :=
  (hitrost_na_dnu m g h v hm hv e).2.2.1

example := tobogan_obrazec 0.5 10 20 20 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4: na vrhu.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#tobogan-vrh
besedilo: »Na vrhu: $W_k = 0$, $W_p = 30 \cdot 10 \cdot 2 = 600\,\text{J}$.« -/
theorem tobogan_vrh : Wk 30 0 = 0 ∧ Wp 30 10 2 = 30 * 10 * 2 ∧ (30 : ℝ) * 10 * 2 = 600 := by norm_num [Wk, Wp]

/-- Primer 4: na dnu.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#tobogan-dno
besedilo: »Na dnu je $W_p = 0$, zato je vsa energija kinetična: $W_k = 600\,\text{J}$.« -/
theorem tobogan_dno (v : ℝ) (e : Spust 30 10 2 v) : Wp 30 10 0 = 0 ∧ Wk 30 v = 600 :=
  ⟨by norm_num [Wp], by rw [← spust_energija e]; norm_num [Wp]⟩

/-- Hitrost √40 ustreza spustu z 2 m.
pomozno -/
theorem spust40 : Spust 30 10 2 √40 := by
  rw [spust_iff (by norm_num), Real.sq_sqrt (by norm_num)]; norm_num

example := tobogan_dno (√40) spust40

/-- Primer 4: hitrost otroka.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#tobogan-hitrost
besedilo: »$v^2 = \dfrac{2 \cdot 600}{30} = 40$, zato $v = \sqrt{40} \approx 6{,}3\,\frac{\text{m}}{\text{s}}$. Enako da $\sqrt{2 \cdot 10 \cdot 2} = \sqrt{40}$.« -/
theorem tobogan_hitrost (v : ℝ) (hv : 0 ≤ v) (e : Spust 30 10 2 v) : v ^ 2 = 2 * 600 / 30 ∧ (2 : ℝ) * 600 / 30 = 40 ∧ v = √40 ∧
    |√40 - 6.3| < 0.05 ∧ √(2 * 10 * 2) = √40 := by
  have a := (spust_iff (by norm_num)).1 e
  refine ⟨by linarith, by norm_num, ?_, ?_, by norm_num⟩
  · rw [spust_koren (by norm_num) hv e]; norm_num
  · exact meja (Real.sqrt_nonneg _) (Real.sq_sqrt (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

example := tobogan_hitrost (√40) (Real.sqrt_nonneg _) spust40

/-! ## Pogoste napake in povzetek -/

/-- Pogosta napaka: brez kvadrata 200 J, in dvakratna hitrost bi dala dvakrat več; pravilno štirikrat več.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#brez-kvadrata
besedilo: »Kdor računa $\frac{m v}{2}$, dobi za kolesarja $200\,\text{J}$ namesto $1000\,\text{J}$ in misli, da dvakrat večja hitrost pomeni dvakrat več energije. Kvadrira se samo $v$, ne $m \cdot v$; pri dvakrat večji hitrosti je energija štirikrat večja.« -/
theorem brez_kvadrata : (80 : ℝ) * 5 / 2 = 200 ∧ Wk 80 5 = 1000 ∧ (∀ m v : ℝ, m * (2 * v) / 2 = 2 * (m * v / 2)) ∧
    (∀ m v : ℝ, Wk m v = m * v ^ 2 / 2) ∧ ∀ m v : ℝ, Wk m (2 * v) = 4 * Wk m v := by
  refine ⟨by norm_num, by norm_num [Wk], fun m v => by ring, fun _ _ => rfl, fun m v => by unfold Wk; ring⟩

/-- Pogosta napaka: brez g = 10 dobimo desetino.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#brez-g
besedilo: »Pri $W_p$ je zraven $g$: kdor vzame samo $m h$, računa z maso namesto s težo in dobi desetkrat premalo.« -/
theorem brez_g (m h : ℝ) : Wp m 10 h = m * 10 * h ∧ m * h = Wp m 10 h / 10 := by unfold Wp; exact ⟨rfl, by ring⟩

/-- Pogosta napaka: iz iste višine h priletita telesi mas m₁, m₂ > 0 enako hitro; težje (m₁ < m₂) ima več energije (g, h > 0).
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#tezje-telo
besedilo: »Ima res več energije, a tudi več mase. Brez upora zraka vsa telesa z iste višine priletijo z enako hitrostjo $\sqrt{2 g h}$.« -/
theorem tezje_telo (m₁ m₂ g h v₁ v₂ : ℝ) (h₁ : 0 < m₁) (h₂ : m₁ < m₂) (hg : 0 < g) (hh : 0 < h) (hv₁ : 0 ≤ v₁) (hv₂ : 0 ≤ v₂)
    (e₁ : Spust m₁ g h v₁) (e₂ : Spust m₂ g h v₂) : Wp m₁ g h < Wp m₂ g h ∧ v₁ = √(2 * g * h) ∧ v₂ = √(2 * g * h) := by
  refine ⟨?_, spust_koren h₁ hv₁ e₁, spust_koren (h₁.trans h₂) hv₂ e₂⟩
  unfold Wp
  have : 0 < g * h := by positivity
  nlinarith

example := tezje_telo 0.5 2 10 20 20 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [Spust, Wk, Wp]) (by norm_num [Spust, Wk, Wp])

/-- Pogosta napaka: mehanska energija E₁ na začetku in E₂ na koncu, notranja se poveča od U₁ na U₂; celotna se ohrani.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#trenje-celotna
besedilo: »Pri trenju se del mehanske energije pretvori v notranjo energijo. Mehanska se zmanjša, celotna ostane enaka.« -/
theorem trenje_celotna (E₁ E₂ U₁ U₂ : ℝ) (hU : U₁ < U₂) (e : E₁ + U₁ = E₂ + U₂) : E₂ < E₁ ∧ E₁ - E₂ = U₂ - U₁ := by
  constructor <;> linarith

example := trenje_celotna 1200 640 0 560 (by norm_num) (by norm_num)

/-- Povzetek: potencialna energija je delo pri enakomernem dvigu; merjena od ravni na višini c je Wp(h − c), razlike se s tem ne spremenijo.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#povzetek-wp
besedilo: »Potencialna (težnostna) energija zaradi višine: $W_p = m g h$; $h$ merimo od izbrane ničelne ravni. Enaka je delu pri dviganju.« -/
theorem povzetek_wp (F m g a h : ℝ) (ha : a = 0) (hN : F - m * g = m * a) : Wp m g h = m * g * h ∧ F * h = Wp m g h ∧
    ∀ c h₂ : ℝ, Wp m g (h₂ - c) - Wp m g (h - c) = Wp m g h₂ - Wp m g h :=
  ⟨rfl, delo_in_wp F m g a h ha hN, fun c h₂ => by unfold Wp; ring⟩

example := povzetek_wp 20 2 10 0 3 (by norm_num) (by norm_num)

/-- Povzetek: kinetična energija.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#povzetek-wk
besedilo: »Kinetična energija zaradi gibanja: $W_k = \dfrac{m v^2}{2}$; pri dvakrat večji hitrosti je štirikrat večja.« -/
theorem povzetek_wk (m v : ℝ) : Wk m v = m * v ^ 2 / 2 ∧ Wk m (2 * v) = 4 * Wk m v := by unfold Wk; exact ⟨rfl, by ring⟩

/-- Povzetek: brez upora (pospešek −g) je vsota stalna, kolikor se ene energije izgubi, toliko se druge pridobi.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#povzetek-ohranitev
besedilo: »Brez trenja in upora se $W_p$ pretvarja v $W_k$ in obratno, vsota $W_k + W_p$ ostane enaka.« -/
theorem povzetek_ohranitev (y v : ℝ → ℝ) (m g : ℝ) (hy : ∀ t, HasDerivAt y (v t) t) (hv : ∀ t, HasDerivAt v (-g) t) (t₁ t₂ : ℝ) :
    Wp m g (y t₁) - Wp m g (y t₂) = Wk m (v t₂) - Wk m (v t₁) ∧
      Wk m (v t₁) + Wp m g (y t₁) = Wk m (v t₂) + Wp m g (y t₂) := by
  have := mehanska_stalna y v m g hy hv t₁ t₂
  exact ⟨by linarith, this⟩

example := povzetek_ohranitev (fun t => 20 - 10 * t ^ 2 / 2) (fun t => -(10 * t)) 0.5 10 pada_y pada_v 0 1

/-- Povzetek: hitrost pri vsaki masi m > 0 (v ≥ 0, g, h ≥ 0).
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#povzetek-hitrost
besedilo: »Hitrost telesa, spuščenega z višine $h$ iz mirovanja: $v = \sqrt{2 g h}$, neodvisna od mase.« -/
theorem povzetek_hitrost (g h v : ℝ) (hg : 0 ≤ g) (hh : 0 ≤ h) (hv : 0 ≤ v) : ∀ m : ℝ, 0 < m → (Spust m g h v ↔ v = √(2 * g * h)) := by
  intro m hm
  refine ⟨spust_koren hm hv, fun e => ?_⟩
  rw [spust_iff hm, e, Real.sq_sqrt (by positivity)]

example := povzetek_hitrost 10 20 20 (by norm_num) (by norm_num) (by norm_num) 0.5 (by norm_num)

/-! ## Drugače -/

/-- Gugalnica: pri isti mehanski energiji E v vsaki legi (m, g > 0) je na najvišji točki (h ≤ H, tam miruje) največ potencialne, na najnižji
točki h₀ največ kinetične energije.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#gugalnica
besedilo: »Na najvišji točki se za hip ustavi: tam ima največ potencialne in nič kinetične energije. Pri dnu je najhitrejša, tam ima največ kinetične energije.« -/
theorem gugalnica (m g E H h₀ : ℝ) (hm : 0 < m) (hg : 0 < g) (hH : Wk m 0 + Wp m g H = E) :
    (∀ h v, Wk m v + Wp m g h = E → Wp m g h ≤ Wp m g H ∧ Wk m 0 ≤ Wk m v) ∧
    ∀ v₀, Wk m v₀ + Wp m g h₀ = E → ∀ h v, h₀ ≤ h → Wk m v + Wp m g h = E → Wk m v ≤ Wk m v₀ := by
  have z : Wk m 0 = 0 := by simp [Wk]
  refine ⟨fun h v e => ?_, fun v₀ e₀ h v hh e => ?_⟩
  · have : 0 ≤ Wk m v := by unfold Wk; positivity
    constructor <;> linarith
  · have : Wp m g h₀ ≤ Wp m g h := mul_le_mul_of_nonneg_left hh (by positivity)
    linarith

example := (gugalnica 1 10 10 1 0 (by norm_num) (by norm_num) (by norm_num [Wk, Wp])).2 √20 (by norm_num [Wk, Wp]) 1 0 (by norm_num)
  (by norm_num [Wk, Wp])

/-- Avto: 60 km/h proti 30 km/h; pri enaki stalni zavorni sili F > 0 (delo F·s porabi vso kinetično energijo) je pot v modelu natanko štirikratna.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#zavorna-pot
besedilo: »**Avto in zavorna pot.** Pri $60\,\frac{\text{km}}{\text{h}}$ ima avto štirikrat več kinetične energije kot pri $30\,\frac{\text{km}}{\text{h}}$. Zavore morajo to energijo spremeniti v notranjo energijo, zato je zavorna pot pri enakem zaviranju približno štirikrat daljša.« -/
theorem zavorna_pot (m F s₁ s₂ : ℝ) (hF : 0 < F) (h₁ : F * s₁ = Wk m (kmh 30)) (h₂ : F * s₂ = Wk m (kmh 60)) :
    Wk m (kmh 60) = 4 * Wk m (kmh 30) ∧ s₂ = 4 * s₁ := by
  have e : Wk m (kmh 60) = 4 * Wk m (kmh 30) := by unfold Wk kmh; ring
  exact ⟨e, mul_left_cancel₀ hF.ne' (by rw [h₂, e, ← h₁]; ring)⟩

example := zavorna_pot 7.2 1 250 1000 (by norm_num) (by norm_num [Wk, kmh]) (by norm_num [Wk, kmh])

/-- Bolj natančno: iz pospeška −g in mirovanja na višini y₀ sledi pot gt²/2 in hitrost gt (navzdol).
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#prosti-pad
besedilo: »telo, spuščeno iz mirovanja, po času $t$ pade za $h = \frac{g t^2}{2}$ in ima hitrost $v = g t$« -/
theorem iz_prostega_pada (y v : ℝ → ℝ) (g : ℝ) (hy : ∀ t, HasDerivAt y (v t) t) (hv : ∀ t, HasDerivAt v (-g) t) (h0 : v 0 = 0) (t : ℝ) :
    y 0 - y t = g * t ^ 2 / 2 ∧ -v t = g * t := by
  have a : ∀ t, v t = -(g * t) := fun t => by
    have hd : ∀ t, HasDerivAt (fun t => v t - -(g * t)) 0 t := fun t => by
      have := (hv t).sub ((prosti_pad g 0).2 t); rw [sub_self] at this; exact this
    have := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t 0
    simp only [h0] at this; linarith
  have hd : ∀ t, HasDerivAt (fun t => y t - (0 - g * t ^ 2 / 2)) 0 t := fun t => by
    have := (hy t).sub ((prosti_pad g 0).1 t); rw [a t, sub_self] at this; exact this
  have := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t 0
  exact ⟨by linarith, by rw [a t]; ring⟩

example := iz_prostega_pada (fun t => 20 - 10 * t ^ 2 / 2) (fun t => -(10 * t)) 10 pada_y pada_v (by norm_num) 2

/-- Bolj natančno: veriga za h = gt²/2 in v = gt.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#veriga
besedilo: »$$m g h = m g \cdot \frac{g t^2}{2} = \frac{m (g t)^2}{2} = \frac{m v^2}{2}.$$« -/
theorem veriga (m g h v t : ℝ) (hh : h = g * t ^ 2 / 2) (hv : v = g * t) : m * g * h = m * g * (g * t ^ 2 / 2) ∧
    m * g * (g * t ^ 2 / 2) = m * (g * t) ^ 2 / 2 ∧ m * (g * t) ^ 2 / 2 = m * v ^ 2 / 2 := by
  refine ⟨by rw [hh], by ring, by rw [hv]⟩

example := veriga 0.5 10 20 20 2 (by norm_num) (by norm_num)

/-- Bolj natančno: izgubljena potencialna energija je mv²/2; enote kot faktorji, N = kg·m/s².
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#enota-joule
besedilo: »Vsa izgubljena potencialna energija se je torej pojavila kot $\frac{m v^2}{2}$. Enota se ujema: $1\,\text{J} = 1\,\text{N} \cdot \text{m} = 1\,\frac{\text{kg} \cdot \text{m}^2}{\text{s}^2}$.« -/
theorem enota_joule (m g h v t kg M s N J : ℝ) (hh : h = g * t ^ 2 / 2) (hv : v = g * t) (hN : N = kg * M / s ^ 2) (hJ : J = N * M) :
    Wp m g h - Wp m g 0 = m * v ^ 2 / 2 ∧ 1 * J = 1 * N * M ∧ 1 * N * M = 1 * (kg * M ^ 2 / s ^ 2) := by
  refine ⟨by rw [hh, hv]; unfold Wp; ring, by rw [hJ]; ring, by rw [hN]; ring⟩

example := enota_joule 0.5 10 20 20 2 1 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: obe energiji sta odvisni od mase: pri večji masi (h, v, g > 0) sta večji.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#kviz-masa
besedilo: »Obe sta odvisni tudi od mase: težje kladivo pri isti hitrosti ali višini opravi več dela.« -/
theorem kviz_masa (m₁ m₂ g h v : ℝ) (hm : m₁ < m₂) (hg : 0 < g) (hh : 0 < h) (hv : 0 < v) : Wk m₁ v < Wk m₂ v ∧ Wp m₁ g h < Wp m₂ g h := by
  have a : 0 < v ^ 2 := by positivity
  have b : 0 < g * h := by positivity
  unfold Wk Wp; constructor <;> nlinarith

example := kviz_masa 0.5 2 10 3 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 2: brez kvadrata bi se energija podvojila.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#kviz-podvoji
besedilo: »To bi veljalo, če hitrost v formuli ne bi bila kvadrirana.« -/
theorem kviz_podvoji (m v : ℝ) (h : m * v ≠ 0) : m * (2 * v) / 2 = 2 * (m * v / 2) ∧ Wk m (2 * v) ≠ 2 * Wk m v := by
  refine ⟨by ring, fun e => ?_⟩
  unfold Wk at e
  have : m * v * v = 0 := by linarith
  rcases mul_eq_zero.1 this with a | a
  · exact h a
  · exact h (by rw [a, mul_zero])

example := kviz_podvoji 0.5 5 (by norm_num)

/-- Kviz 2: podvojena hitrost.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#kviz-stirikrat
besedilo: »$W_k = \dfrac{m v^2}{2}$: če $v$ podvojiš, se $v^2$ početveri, zato se početveri tudi $W_k$.« -/
theorem kviz_stirikrat (m v : ℝ) : Wk m v = m * v ^ 2 / 2 ∧ (2 * v) ^ 2 = 4 * v ^ 2 ∧ Wk m (2 * v) = 4 * Wk m v := by
  unfold Wk; exact ⟨rfl, by ring, by ring⟩

/-- Kviz 3: masa opeke in kvadrat hitrosti kladiva.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#kviz-opeka
besedilo: »Masa je res štirikrat večja, a dvakrat večja hitrost kladiva da štirikrat večji $v^2$.« -/
theorem kviz_opeka : (2 : ℝ) = 4 * 0.5 ∧ (8 : ℝ) = 2 * 4 ∧ (8 : ℝ) ^ 2 = 4 * 4 ^ 2 := by norm_num

/-- Kviz 3: štirikratna masa ali dvakratna hitrost data isto energijo.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#kviz-hitrost
besedilo: »Hitrost je kvadrirana, a dvakrat večja hitrost da le štirikrat več, toliko kot štirikrat večja masa.« -/
theorem kviz_hitrost (m v : ℝ) : Wk m (2 * v) = 4 * Wk m v ∧ Wk (4 * m) v = 4 * Wk m v ∧ Wk m (2 * v) = Wk (4 * m) v := by
  unfold Wk; refine ⟨by ring, by ring, by ring⟩

/-- Kviz 3: obe imata 16 J.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#kviz-enako
besedilo: »Kladivo ima štirikrat manjšo maso, a štirikrat večji $v^2$. Obe imata $16\,\text{J}$: $\dfrac{2 \cdot 16}{2} = \dfrac{0{,}5 \cdot 64}{2}$.« -/
theorem kviz_enako : (0.5 : ℝ) = 2 / 4 ∧ (8 : ℝ) ^ 2 = 4 * 4 ^ 2 ∧ Wk 2 4 = 16 ∧ Wk 0.5 8 = 16 ∧ (2 : ℝ) * 16 / 2 = 0.5 * 64 / 2 := by
  norm_num [Wk]

/-- Kviz 4: brez g dobi 60, kar ni višina.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#kviz-kamen-g
besedilo: »To je $\dfrac{90}{1{,}5}$: pozabil si $g$. Potencialna energija je $m g h$, ne $m h$.« -/
theorem kviz_kamen_g : (90 : ℝ) / 1.5 = 60 ∧ Wp 1.5 10 60 ≠ 90 := by norm_num [Wp]

/-- Kviz 4: z dodatno polovico dobi 3, kar ni višina.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#kviz-kamen-polovica
besedilo: »Delil si še z $2$, kot pri kinetični energiji. V $W_p = m g h$ ni polovice.« -/
theorem kviz_kamen_polovica : (90 : ℝ) / (1.5 * 10) / 2 = 3 ∧ Wp 1.5 10 3 ≠ 90 ∧ ∀ m g h : ℝ, Wp m g h = m * g * h := by
  refine ⟨by norm_num, by norm_num [Wp], fun _ _ _ => rfl⟩

/-- Kviz 4: spust iz mirovanja, kinetična energija pri tleh 90 J.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#kviz-kamen
besedilo: »Vsa potencialna energija se je pretvorila v kinetično: $m g h = 90\,\text{J}$, zato $h = \dfrac{90}{1{,}5 \cdot 10} = 6\,\text{m}$.« -/
theorem kviz_kamen (h v : ℝ) (e : Spust 1.5 10 h v) (hv : Wk 1.5 v = 90) : 1.5 * 10 * h = 90 ∧ h = 90 / (1.5 * 10) ∧ (90 : ℝ) / (1.5 * 10) = 6 := by
  have a := spust_energija e
  rw [hv, Wp] at a
  exact ⟨a, by linarith, by norm_num⟩

example := kviz_kamen 6 (√120) (by rw [spust_iff (by norm_num), Real.sq_sqrt (by norm_num)]; norm_num)
  (by unfold Wk; rw [Real.sq_sqrt (by norm_num)]; norm_num)

/-- Kviz 5: brez trenja bi bila hitrost √120.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#kviz-drca-brez
besedilo: »Mehanska energija se ohrani le brez trenja. Brez trenja bi bila hitrost spodaj približno $11\,\frac{\text{m}}{\text{s}}$.« -/
theorem kviz_drca_brez (v : ℝ) (hv : 0 ≤ v) (e : Spust 20 10 6 v) : v = √120 ∧ |v - 11| < 0.5 := by
  have a := (spust_iff (by norm_num)).1 e
  have b := spust_koren (by norm_num) hv e
  exact ⟨by rw [b]; norm_num, meja hv a (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

example := kviz_drca_brez (√120) (Real.sqrt_nonneg _) (by rw [spust_iff (by norm_num), Real.sq_sqrt (by norm_num)]; norm_num)

/-- Kviz 5: 640 J je kinetična energija spodaj.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#kviz-drca-640
besedilo: »To je kinetična energija spodaj, ne razlika med energijo na vrhu in spodaj.« -/
theorem kviz_drca_640 : Wk 20 8 = 640 ∧ Wk 20 0 + Wp 20 10 6 - (Wk 20 8 + Wp 20 10 0) ≠ 640 := by norm_num [Wk, Wp]

/-- Kviz 5: 1200 J je energija na vrhu.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#kviz-drca-1200
besedilo: »To je vsa energija na vrhu. Del je ostal kot kinetična energija, ker vreča spodaj še drsi.« -/
theorem kviz_drca_1200 : Wk 20 0 + Wp 20 10 6 = 1200 ∧ 0 < Wk 20 8 ∧ Wk 20 0 + Wp 20 10 6 - (Wk 20 8 + Wp 20 10 0) ≠ 1200 := by norm_num [Wk, Wp]

/-- Kviz 5: notranja energija Q iz ohranitve celotne energije.
trditev: FIZ-OS-9/kineticna-in-potencialna-energija#kviz-drca
besedilo: »Na vrhu: $W_p = 20 \cdot 10 \cdot 6 = 1200\,\text{J}$. Spodaj: $W_k = \dfrac{20 \cdot 64}{2} = 640\,\text{J}$. Razlika $560\,\text{J}$ se je zaradi trenja pretvorila v notranjo energijo (drča in vreča se segrejeta).« -/
theorem kviz_drca (Q : ℝ) (e : Wk 20 0 + Wp 20 10 6 = Wk 20 8 + Wp 20 10 0 + Q) : Wp 20 10 6 = 20 * 10 * 6 ∧ (20 : ℝ) * 10 * 6 = 1200 ∧
    Wk 20 8 = 20 * 64 / 2 ∧ (20 : ℝ) * 64 / 2 = 640 ∧ Q = 560 := by
  refine ⟨rfl, by norm_num, by norm_num [Wk], by norm_num, ?_⟩
  norm_num [Wk, Wp] at e; linarith

example := kviz_drca 560 (by norm_num [Wk, Wp])

end Evklid.Lekcije.FIZ_OS_9.KineticnaInPotencialnaEnergija
