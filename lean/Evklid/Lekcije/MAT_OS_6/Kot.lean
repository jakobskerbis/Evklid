/-
vir: content/lessons/MAT-OS-6/kot.md
sha256: 029162b81b5c0c33dd10f0b800f2d6213e36e3b164215dac99660966af2dab60
Model: ravnina je ℂ, `kot A V B` je velikost kota ∠AVB v stopinjah (Mathlibov neusmerjeni kot v radianih, krat 180/π),
torej kot, ki ni večji od iztegnjenega, kot v lekciji. `poln = 2π` radianov je polni kot. Dva kota, ki
ju določata kraka VA in VB, sta zasuka v isti smeri (nasprotni smeri urinega kazalca): od VA do VB (`zasuk A V B`, v
[0°, 360°)) in od VB naprej do VA (`zasukP B V A`, v (0°, 360°]); da skupaj merita 360° in da je eden od njiju ∠AVB, je
izrek. Večji od njiju je `vecjiKot` (udrti kot pri istih krakih). Vrste kotov so pogoji na velikost (`jeVrste`). `smer x` je
točka na enotski krožnici v smeri x stopinj. Kota ∠AVB in ∠BVC sta sosednja (`Sosednja`), če od VA do VB in od
VB naprej do VC zasukamo v isti smeri (obakrat v nasprotni smeri urinega kazalca ali obakrat v smeri), vsakič za velikost
kota: imata skupni krak VB in se ne prekrivata. Enačba ∠AVC = ∠AVB + ∠BVC je dokazana natanko pri vsoti do 180° (pri večji
vsoti kota skupaj zajemata udrti kot, ∠AVC pa je drugi, manjši kot). Upogib kolena `upogib S K G` je
kot med podaljškom stegna čez koleno in golenjo (S stegno, K koleno, G golen); da je enak 180° − ∠SKG, je izrek.
Ni v Leanu: zgodbe in vaje iz fizioterapije kot besedilo; risbe; navodila za merjenje s kotomerom in branje lestvice;
simulacija; primeri iz telesa v tabeli vrst; »približno«, »videti«; dejstvo, da ∠AVB in ∠VAB nista isti kot (zapis).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_6.Kot

open Real

/-- Radiani v stopinje. -/
noncomputable def st (x : ℝ) : ℝ := x * 180 / π

/-- Velikost kota ∠AVB v stopinjah (vrh je V). -/
noncomputable def kot (A V B : ℂ) : ℝ := st (EuclideanGeometry.angle A V B)

/-- Polni kot v radianih. -/
noncomputable def poln : ℝ := 2 * π

/-- Točka na enotski krožnici v smeri x stopinj. -/
noncomputable def smer (x : ℝ) : ℂ := Real.cos (x * π / 180) + Real.sin (x * π / 180) * Complex.I

/-- Zasuk (v nasprotni smeri urinega kazalca) od kraka VA do kraka VB, v stopinjah, v [0, 360). -/
noncomputable def zasuk (A V B : ℂ) : ℝ := st (toIcoMod Real.two_pi_pos 0 ((B - V) / (A - V)).arg)

/-- Isti zasuk v (0, 360]: razlikuje se le pri sovpadajočih krakih, kjer je poln obrat (360°) namesto 0°. -/
noncomputable def zasukP (A V B : ℂ) : ℝ := st (toIocMod Real.two_pi_pos 0 ((B - V) / (A - V)).arg)

/-- Večji od obeh kotov, ki ju določata kraka VA in VB. -/
noncomputable def vecjiKot (A V B : ℂ) : ℝ := max (zasuk A V B) (zasukP B V A)

/-- Upogib: za koliko je golen KG odklonjena od iztegnjene lege, to je od podaljška stegna SK čez koleno K. -/
noncomputable def upogib (S K G : ℂ) : ℝ := kot (K + (K - S)) K G

/-- Vrste kotov. -/
inductive Vrsta | nicelni | ostri | pravi | topi | iztegnjeni | udrti | polni

/-- Kdaj je kot velikosti x (v stopinjah) dane vrste. -/
def jeVrste (x : ℝ) : Vrsta → Prop
  | .nicelni => x = 0
  | .ostri => 0 < x ∧ x < 90
  | .pravi => x = 90
  | .topi => 90 < x ∧ x < 180
  | .iztegnjeni => x = 180
  | .udrti => 180 < x ∧ x < 360
  | .polni => x = 360

/-- B − V je nenegativna kombinacija A − V in C − V: poltrak VB je med krakoma VA in VC.
pomozno -/
def Med (A V B C : ℂ) : Prop := ∃ s t : ℝ, 0 ≤ s ∧ 0 ≤ t ∧ B - V = s • (A - V) + t • (C - V)

/-- Kot v smeri od 0 do x stopinj meri x (za 0 ≤ x ≤ 180); tako kot vsake velikosti do 180° res obstaja.
pomozno -/
theorem kot_smer {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 180) : kot 1 0 (smer x) = x := by
  have hp := Real.pi_pos
  have ht0 : 0 ≤ x * π / 180 := by positivity
  have ht1 : x * π / 180 ≤ π := by rw [div_le_iff₀ (by norm_num)]; nlinarith
  have harg : (smer x).arg = x * π / 180 := by
    have := Complex.arg_cos_add_sin_mul_I (θ := x * π / 180) ⟨by linarith, ht1⟩
    simpa [smer] using this
  have hne : smer x ≠ 0 := by
    intro h
    have h1 := congrArg Complex.re h
    have h2 := congrArg Complex.im h
    have hre : (smer x).re = Real.cos (x * π / 180) := by
      simp only [smer, Complex.add_re, Complex.ofReal_re, Complex.re_ofReal_mul, Complex.I_re, mul_zero, add_zero]
    have him : (smer x).im = Real.sin (x * π / 180) := by
      simp only [smer, Complex.add_im, Complex.ofReal_im, Complex.im_ofReal_mul, Complex.I_im, mul_one, zero_add]
    rw [hre, Complex.zero_re] at h1
    rw [him, Complex.zero_im] at h2
    have := Real.sin_sq_add_cos_sq (x * π / 180)
    rw [h1, h2] at this
    norm_num at this
  have ha : EuclideanGeometry.angle (1 : ℂ) 0 (smer x) = x * π / 180 := by
    simp only [EuclideanGeometry.angle, vsub_eq_sub, sub_zero]
    rw [Complex.angle_one_left hne, harg, abs_of_nonneg ht0]
  rw [kot, ha, st]
  field_simp

/-- Kot je med 0° in 180°.
pomozno -/
theorem kot_meje (A V B : ℂ) : 0 ≤ kot A V B ∧ kot A V B ≤ 180 := by
  have hp := Real.pi_pos
  have h0 := EuclideanGeometry.angle_nonneg A V B
  have h1 := EuclideanGeometry.angle_le_pi A V B
  rw [kot, st]
  refine ⟨by positivity, ?_⟩
  rw [div_le_iff₀ hp]
  nlinarith

/-- kot 180° je natanko kot π radianov.
pomozno -/
theorem kot_180 (A V B : ℂ) : kot A V B = 180 ↔ EuclideanGeometry.angle A V B = π := by
  have hp := Real.pi_pos
  rw [kot, st, div_eq_iff hp.ne']
  constructor <;> intro h <;> linarith

/-- Zveza upogiba s kotom v kolenu.
pomozno -/
theorem upogib_eq (S K G : ℂ) : upogib S K G = 180 - kot S K G := by
  have hp := Real.pi_pos.ne'
  have : EuclideanGeometry.angle (K + (K - S)) K G = π - EuclideanGeometry.angle S K G := by
    simp only [EuclideanGeometry.angle, vsub_eq_sub, add_sub_cancel_left]
    rw [← neg_sub S K, InnerProductGeometry.angle_neg_left]
  rw [upogib, kot, kot, this, st, st]
  field_simp

/-- Zasuka med krakoma: eden je ∠AVB, drugi 360° − ∠AVB.
pomozno -/
theorem zasuka {A V B : ℂ} (hA : A ≠ V) (hB : B ≠ V) :
    (zasuk A V B = kot A V B ∧ zasukP B V A = 360 - kot A V B) ∨
      (zasuk A V B = 360 - kot A V B ∧ zasukP B V A = kot A V B) := by
  have hp := Real.pi_pos
  have hA' : A - V ≠ 0 := sub_ne_zero.mpr hA
  have hB' : B - V ≠ 0 := sub_ne_zero.mpr hB
  set z := (B - V) / (A - V) with hz
  have hinv : (A - V) / (B - V) = z⁻¹ := by rw [hz, inv_div]
  have hk : kot A V B = st |z.arg| := by
    rw [kot, EuclideanGeometry.angle_comm]
    simp only [EuclideanGeometry.angle, vsub_eq_sub]
    rw [Complex.angle_eq_abs_arg hB' hA']
  have hl := Complex.neg_pi_lt_arg z
  have hu := Complex.arg_le_pi z
  have h360 : ∀ u w : ℝ, u + w = 2 * π → st u = 360 - st w := fun u w e => by
    have hu : u = 2 * π - w := by linarith
    rw [st, st, hu]; field_simp; ring
  have c1 : ∀ y : ℝ, 0 ≤ y → y ≤ π → toIcoMod Real.two_pi_pos 0 y = y := fun y a b =>
    (toIcoMod_eq_self Real.two_pi_pos).mpr ⟨a, by linarith⟩
  have o1 : ∀ y : ℝ, 0 < y → y ≤ π → toIocMod Real.two_pi_pos 0 y = y := fun y a b =>
    (toIocMod_eq_self Real.two_pi_pos).mpr ⟨a, by linarith⟩
  have c2 : ∀ y : ℝ, y < 0 → -π < y → toIcoMod Real.two_pi_pos 0 y = y + 2 * π := fun y a b => by
    rw [← toIcoMod_add_right Real.two_pi_pos]
    exact (toIcoMod_eq_self Real.two_pi_pos).mpr ⟨by linarith, by linarith⟩
  have o2 : ∀ y : ℝ, y ≤ 0 → -π < y → toIocMod Real.two_pi_pos 0 y = y + 2 * π := fun y a b => by
    rw [← toIocMod_add_right Real.two_pi_pos]
    exact (toIocMod_eq_self Real.two_pi_pos).mpr ⟨by linarith, by linarith⟩
  rw [hk, zasuk, zasukP, hinv, ← hz]
  by_cases hpi : z.arg = π
  · have hi : z⁻¹.arg = π := by rw [Complex.arg_inv, ite_eq_left hpi]
    rw [hi, hpi, c1 π hp.le le_rfl, o1 π hp le_rfl, abs_of_pos hp]
    exact Or.inl ⟨rfl, h360 _ _ (by ring)⟩
  · have hi : z⁻¹.arg = -z.arg := by rw [Complex.arg_inv, ite_eq_right hpi]
    rw [hi]
    rcases lt_or_ge z.arg 0 with hn | hn
    · rw [c2 _ hn hl, o1 (-z.arg) (by linarith) (by linarith), abs_of_neg hn]
      exact Or.inr ⟨h360 _ _ (by ring), rfl⟩
    · have : -π < -z.arg := by have := lt_of_le_of_ne hu hpi; linarith
      rw [c1 _ hn hu, o2 (-z.arg) (by linarith) this, abs_of_nonneg hn]
      exact Or.inl ⟨rfl, h360 _ _ (by ring)⟩

/-- Večji od kotov pri istih krakih meri 360° − ∠AVB.
pomozno -/
theorem vecji_kot {A V B : ℂ} (hA : A ≠ V) (hB : B ≠ V) : vecjiKot A V B = 360 - kot A V B := by
  have h := (kot_meje A V B).2
  rcases zasuka hA hB with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · rw [vecjiKot, h1, h2, max_eq_right (by linarith)]
  · rw [vecjiKot, h1, h2, max_eq_left (by linarith)]

/-- Če je točka na kraku enaka vrhu, je »kot« po dogovoru 90°; kot, ki ni 90°, ima zato prava kraka.
pomozno -/
theorem kraka_ne_vrh {A V B : ℂ} (h : kot A V B ≠ 90) : A ≠ V ∧ B ≠ V := by
  have hp := Real.pi_pos.ne'
  constructor <;> rintro rfl <;> apply h <;>
    simp only [kot, st, EuclideanGeometry.angle, vsub_eq_sub, sub_self, InnerProductGeometry.angle_zero_left,
      InnerProductGeometry.angle_zero_right] <;> field_simp <;> norm_num

/-! ## Razlaga 1–3 -/

/-- Dolžina krakov ne šteje: če točki na krakih premaknemo (r-krat, s-krat dlje od vrha, r, s > 0), kot ostane enak.
trditev: MAT-OS-6/kot#dolzina-krakov
besedilo: »Dolžina krakov pri velikosti kota ne šteje.« -/
theorem dolzina_krakov (A V B : ℂ) {r s : ℝ} (hr : 0 < r) (hs : 0 < s) :
    kot (V + r • (A - V)) V (V + s • (B - V)) = kot A V B := by
  have h : EuclideanGeometry.angle (V + r • (A - V)) V (V + s • (B - V)) = EuclideanGeometry.angle A V B := by
    simp only [EuclideanGeometry.angle, vsub_eq_sub, add_sub_cancel_left]
    rw [InnerProductGeometry.angle_smul_left_of_pos _ _ hr, InnerProductGeometry.angle_smul_right_of_pos _ _ hs]
  rw [kot, kot, h]

example := dolzina_krakov 1 0 Complex.I (r := 3) (s := 2) (by norm_num) (by norm_num)

/-- Povečava slike k-krat (k > 0) pomnoži dolžine krakov s k, kota pa ne spremeni.
pomozno -/
theorem povecava (A V B : ℂ) {k : ℝ} (hk : 0 < k) :
    kot (k • A) (k • V) (k • B) = kot A V B ∧ dist (k • A) (k • V) = k * dist A V := by
  constructor
  · have h : EuclideanGeometry.angle (k • A) (k • V) (k • B) = EuclideanGeometry.angle A V B := by
      simp only [EuclideanGeometry.angle, vsub_eq_sub, ← smul_sub]
      rw [InnerProductGeometry.angle_smul_left_of_pos _ _ hk, InnerProductGeometry.angle_smul_right_of_pos _ _ hk]
    rw [kot, kot, h]
  · rw [dist_smul₀, Real.norm_of_nonneg hk.le]

/-- Lupa s trikratno povečavo: kot ostane enak, narisani del kraka je trikrat daljši.
trditev: MAT-OS-6/kot#lupa
besedilo: »Kraka ostaneta enako razprta, zato kot ostane enak. Trikrat daljša sta le narisana dela krakov.« -/
theorem lupa (A V B : ℂ) :
    kot ((3 : ℝ) • A) ((3 : ℝ) • V) ((3 : ℝ) • B) = kot A V B ∧
      dist ((3 : ℝ) • A) ((3 : ℝ) • V) = 3 * dist A V ∧ dist ((3 : ℝ) • B) ((3 : ℝ) • V) = 3 * dist B V :=
  ⟨(povecava A V B (by norm_num)).1, (povecava A V B (by norm_num)).2, (povecava B V A (by norm_num)).2⟩

/-- Stopinja je tristošestdesetinka polnega kota: 1/360 od 2π radianov je 1°; polni kot meri 360°.
trditev: MAT-OS-6/kot#stopinja
besedilo: »$$1^\circ = \frac{1}{360} \text{ polnega kota}$$« -/
theorem stopinja : st (1 / 360 * poln) = 1 ∧ st poln = 360 := by
  have hp := Real.pi_pos.ne'
  constructor
  · rw [st, poln]; field_simp; norm_num
  · rw [st, poln]; field_simp; norm_num

/-! ## Razlaga 4: vrste kotov -/

/-- Vsak kot od 0° do 360° je natanko ene vrste; meje vrst so kot v povzetku.
trditev: MAT-OS-6/kot#vrste
besedilo: »Ničelni $0^\circ$; ostri med $0^\circ$ in $90^\circ$; pravi $90^\circ$; topi med $90^\circ$ in $180^\circ$; iztegnjeni $180^\circ$; udrti med $180^\circ$ in $360^\circ$; polni $360^\circ$.« -/
theorem vrste (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 360) : ∃! v, jeVrste x v := by
  rcases h0.eq_or_lt with h | h
  · refine ⟨.nicelni, h.symm, ?_⟩
    rintro (_ | _ | _ | _ | _ | _ | _) hw <;> simp only [jeVrste] at hw <;> first | rfl | (exfalso; linarith)
  rcases lt_trichotomy x 90 with h2 | h2 | h2
  · refine ⟨.ostri, ⟨h, h2⟩, ?_⟩
    rintro (_ | _ | _ | _ | _ | _ | _) hw <;> simp only [jeVrste] at hw <;> first | rfl | (exfalso; linarith)
  · refine ⟨.pravi, h2, ?_⟩
    rintro (_ | _ | _ | _ | _ | _ | _) hw <;> simp only [jeVrste] at hw <;> first | rfl | (exfalso; linarith)
  rcases lt_trichotomy x 180 with h3 | h3 | h3
  · refine ⟨.topi, ⟨h2, h3⟩, ?_⟩
    rintro (_ | _ | _ | _ | _ | _ | _) hw <;> simp only [jeVrste] at hw <;> first | rfl | (exfalso; linarith)
  · refine ⟨.iztegnjeni, h3, ?_⟩
    rintro (_ | _ | _ | _ | _ | _ | _) hw <;> simp only [jeVrste] at hw <;> first | rfl | (exfalso; linarith)
  rcases h1.eq_or_lt with h4 | h4
  · refine ⟨.polni, h4, ?_⟩
    rintro (_ | _ | _ | _ | _ | _ | _) hw <;> simp only [jeVrste] at hw <;> first | rfl | (exfalso; linarith)
  · refine ⟨.udrti, ⟨h3, h4⟩, ?_⟩
    rintro (_ | _ | _ | _ | _ | _ | _) hw <;> simp only [jeVrste] at hw <;> first | rfl | (exfalso; linarith)

example := vrste 128 (by norm_num) (by norm_num)

/-- Kot 90° je pravi, ne ostri ne topi.
trditev: MAT-OS-6/kot#pravi-je-meja
besedilo: »Pravi kot je meja med ostrimi in topimi koti, zato ni ne ostri ne topi.« -/
theorem pravi_je_meja (x : ℝ) (h : jeVrste x .pravi) : ¬ jeVrste x .ostri ∧ ¬ jeVrste x .topi := by
  simp only [jeVrste] at *
  subst h
  norm_num

example := pravi_je_meja 90 rfl

/-- Če dva kota skupaj merita 360° in je eden ostri, pravi ali topi, je drugi udrti.
pomozno -/
theorem drugi_udrti (x y : ℝ) (h : x + y = 360) (hx : jeVrste x .ostri ∨ jeVrste x .pravi ∨ jeVrste x .topi) :
    jeVrste y .udrti := by
  simp only [jeVrste] at *
  rcases hx with hx | hx | hx <;> constructor <;> linarith

/-- Kraka VA in VB določata dva kota: zasuk od VA do VB in zasuk od VB naprej do VA. Skupaj merita 360° (tudi pri
sovpadajočih krakih: 0° in 360°), eden od njiju je ∠AVB; če je eden (katerikoli) ostri, pravi ali topi, je drugi udrti.
trditev: MAT-OS-6/kot#dva-kota-360
besedilo: »Kraka vedno določata dva kota, ki skupaj merita $360^\circ$; če je eden ostri, pravi ali topi, je drugi udrti.« -/
theorem dva_kota_360 {A V B : ℂ} (hA : A ≠ V) (hB : B ≠ V) :
    zasuk A V B + zasukP B V A = 360 ∧ (zasuk A V B = kot A V B ∨ zasukP B V A = kot A V B) ∧
      (jeVrste (zasuk A V B) .ostri ∨ jeVrste (zasuk A V B) .pravi ∨ jeVrste (zasuk A V B) .topi →
        jeVrste (zasukP B V A) .udrti) ∧
      (jeVrste (zasukP B V A) .ostri ∨ jeVrste (zasukP B V A) .pravi ∨ jeVrste (zasukP B V A) .topi →
        jeVrste (zasuk A V B) .udrti) := by
  have h := zasuka hA hB
  have hs : zasuk A V B + zasukP B V A = 360 := by rcases h with h | h <;> rw [h.1, h.2] <;> ring
  exact ⟨hs, h.imp And.left And.right, drugi_udrti _ _ hs, drugi_udrti _ _ ((add_comm _ _).trans hs)⟩

/-- Zasuk od smeri 0° do smeri 90° je 90°.
pomozno -/
theorem zasuk_I : zasuk 1 0 Complex.I = 90 := by
  have hp := Real.pi_pos
  rw [zasuk, sub_zero, sub_zero, div_one, Complex.arg_I,
    (toIcoMod_eq_self Real.two_pi_pos).mpr ⟨by linarith, by linarith⟩, st]
  field_simp
  norm_num

example := (dva_kota_360 (A := 1) (V := 0) (B := Complex.I) (by norm_num) (by norm_num)).2.2.1
  (by rw [zasuk_I]; exact Or.inr (Or.inl rfl))

example : jeVrste (zasuk Complex.I 0 1) .udrti :=
  (dva_kota_360 (A := Complex.I) (V := 0) (B := 1) (by norm_num) (by norm_num)).2.2.2
    (by
      have hp := Real.pi_pos
      have : zasukP 1 0 Complex.I = 90 := by
        rw [zasukP, sub_zero, sub_zero, div_one, Complex.arg_I,
          (toIocMod_eq_self Real.two_pi_pos).mpr ⟨by linarith, by linarith⟩, st]
        field_simp
        norm_num
      rw [this]
      exact Or.inr (Or.inl rfl))

/-! ## Razlaga 6 in 7 -/

/-- Kot 70° z vrhom V na poljubnem poltraku VA res lahko narišemo: pika je na poltraku iz V, ki je od VA zasukan za 70°, in kot
meri 70°, kjerkoli na poltraku skozi piko je točka B (r > 0); enako za vsako velikost od 0° do 180°.
trditev: MAT-OS-6/kot#narisi-70
besedilo: »Kot $\alpha = 70^\circ$ narišeš takole: nariši poltrak z vrhom $V$ in nanj položi kotomer kot pri merjenju. Na lestvici, ki se na poltraku začne z $0$, poišči $70$ in tam nariši piko. Nato nariši drugi poltrak od $V$ skozi piko.« -/
theorem narisi_70 {A V : ℂ} (hA : A ≠ V) :
    kot A V (V + (A - V) * smer 70) = 70 ∧ (∀ x ∈ Set.Icc (0 : ℝ) 180, kot A V (V + (A - V) * smer x) = x) ∧
      ∀ x ∈ Set.Icc (0 : ℝ) 180, ∀ r : ℝ, 0 < r → kot A V (V + r • ((A - V) * smer x)) = x := by
  have h1 : ∀ x ∈ Set.Icc (0 : ℝ) 180, kot A V (V + (A - V) * smer x) = x := by
    intro x hx
    have hn : A - V ≠ 0 := sub_ne_zero.mpr hA
    have h2 := kot_smer hx.1 hx.2
    rw [kot] at h2 ⊢
    have : EuclideanGeometry.angle A V (V + (A - V) * smer x) = EuclideanGeometry.angle 1 0 (smer x) := by
      simp only [EuclideanGeometry.angle, vsub_eq_sub, add_sub_cancel_left, sub_zero]
      simpa using Complex.angle_mul_left hn 1 (smer x)
    rw [this, h2]
  refine ⟨h1 70 ⟨by norm_num, by norm_num⟩, h1, fun x hx r hr => ?_⟩
  have h2 := dolzina_krakov A V (V + (A - V) * smer x) one_pos hr
  rw [one_smul, add_sub_cancel, add_sub_cancel_left, h1 x hx] at h2
  exact h2

example := (narisi_70 (A := 3 + Complex.I) (V := Complex.I) (by norm_num)).2.1 125 ⟨by norm_num, by norm_num⟩

example := (narisi_70 (A := 3 + Complex.I) (V := Complex.I) (by norm_num)).2.2 125 ⟨by norm_num, by norm_num⟩ 2 (by norm_num)

/-- Kota ∠AVB in ∠BVC sta sosednja: imata skupni krak VB, od VA do VB in od VB naprej do VC pa zasukamo v isti smeri za velikost
prvega oziroma drugega kota (prva možnost: v nasprotni smeri urinega kazalca, druga: v smeri), zato se ne prekrivata. -/
def Sosednja (A V B C : ℂ) : Prop :=
  (zasuk A V B = kot A V B ∧ zasuk B V C = kot B V C) ∨ (zasuk C V B = kot C V B ∧ zasuk B V A = kot B V A)

/-- Velikost kota ni odvisna od vrstnega reda krakov.
pomozno -/
theorem kot_comm (A V B : ℂ) : kot A V B = kot B V A := by rw [kot, kot, EuclideanGeometry.angle_comm]

/-- Velikost kota je absolutna vrednost argumenta količnika krakov.
pomozno -/
theorem kot_arg {A V B : ℂ} (hA : A ≠ V) (hB : B ≠ V) : kot A V B = st |((B - V) / (A - V)).arg| := by
  rw [kot, EuclideanGeometry.angle_comm]
  simp only [EuclideanGeometry.angle, vsub_eq_sub]
  rw [Complex.angle_eq_abs_arg (sub_ne_zero.mpr hB) (sub_ne_zero.mpr hA)]

/-- `st` je injektivna: enaki velikosti v stopinjah pomenita enaki velikosti v radianih.
pomozno -/
theorem st_inj {x y : ℝ} (h : st x = st y) : x = y := by
  have hp := Real.pi_pos.ne'
  rw [st, st] at h
  field_simp at h
  linarith

/-- Če je zasuk od VA do VB enak kotu ∠AVB, sta kraka prava, argument količnika krakov pa je nenegativen in enak kotu.
pomozno -/
theorem zasuk_je_kot {A V B : ℂ} (h : zasuk A V B = kot A V B) :
    A ≠ V ∧ B ≠ V ∧ 0 ≤ ((B - V) / (A - V)).arg ∧ kot A V B = st ((B - V) / (A - V)).arg := by
  have hp := Real.pi_pos
  have h0 : st (toIcoMod Real.two_pi_pos 0 0) = 0 := by
    rw [(toIcoMod_eq_self Real.two_pi_pos).mpr ⟨le_rfl, by linarith⟩, st]; simp
  have h9 : ∀ X Y : ℂ, X = V ∨ Y = V → kot X V Y = 90 := by
    intro X Y hXY
    by_contra hn
    have := kraka_ne_vrh hn
    exact hXY.elim this.1 this.2
  have hA : A ≠ V := by
    intro e
    rw [h9 A B (Or.inl e), zasuk, e, sub_self, div_zero, Complex.arg_zero, h0] at h
    norm_num at h
  have hB : B ≠ V := by
    intro e
    rw [h9 A B (Or.inr e), zasuk, e, sub_self, zero_div, Complex.arg_zero, h0] at h
    norm_num at h
  have hl := Complex.neg_pi_lt_arg ((B - V) / (A - V))
  have hk := kot_arg hA hB
  have h1 : 0 ≤ ((B - V) / (A - V)).arg := by
    by_contra hn
    push Not at hn
    rw [hk, zasuk, ← toIcoMod_add_right Real.two_pi_pos,
      (toIcoMod_eq_self Real.two_pi_pos).mpr ⟨by linarith, by linarith⟩, abs_of_neg hn] at h
    linarith [st_inj h]
  exact ⟨hA, hB, h1, by rw [hk, abs_of_nonneg h1]⟩

/-- Zasuka v isti smeri do skupaj največ 180° se seštejeta.
pomozno -/
theorem zasuka_vsota {A V B C : ℂ} (h1 : zasuk A V B = kot A V B) (h2 : zasuk B V C = kot B V C)
    (hv : kot A V B + kot B V C ≤ 180) : kot A V C = kot A V B + kot B V C := by
  have hp := Real.pi_pos
  obtain ⟨hA, hB, p1, k1⟩ := zasuk_je_kot h1
  obtain ⟨-, hC, p2, k2⟩ := zasuk_je_kot h2
  have hA' : A - V ≠ 0 := sub_ne_zero.mpr hA
  have hB' : B - V ≠ 0 := sub_ne_zero.mpr hB
  have hC' : C - V ≠ 0 := sub_ne_zero.mpr hC
  rw [k1, k2, st, st, ← add_div, ← add_mul, div_le_iff₀ hp] at hv
  have h3 : ((B - V) / (A - V)).arg + ((C - V) / (B - V)).arg ≤ π := by linarith
  have h4 : (C - V) / (A - V) = (B - V) / (A - V) * ((C - V) / (B - V)) := by field_simp
  rw [k1, k2, kot_arg hA hC, h4,
    Complex.arg_mul (div_ne_zero hB' hA') (div_ne_zero hC' hB') ⟨by linarith, h3⟩, abs_of_nonneg (by linarith), st, st, st]
  ring

/-- Smer x je zasuk števila 1 za x stopinj.
pomozno -/
theorem smer_exp (x : ℝ) : smer x = Complex.exp ((x * π / 180 : ℝ) * Complex.I) := by
  rw [Complex.exp_mul_I, smer, Complex.ofReal_cos, Complex.ofReal_sin]

/-- Od smeri x do smeri y (x ≤ y ≤ x + 180) zasukamo za y − x in toliko meri tudi kot.
pomozno -/
theorem zasuk_smer {x y : ℝ} (h0 : x ≤ y) (h1 : y - x ≤ 180) :
    zasuk (smer x) 0 (smer y) = y - x ∧ kot (smer x) 0 (smer y) = y - x := by
  have hp := Real.pi_pos
  have hn : ∀ z, smer z ≠ 0 := fun z => by rw [smer_exp]; exact Complex.exp_ne_zero _
  have ht0 : 0 ≤ (y - x) * π / 180 := div_nonneg (mul_nonneg (by linarith) hp.le) (by norm_num)
  have ht1 : (y - x) * π / 180 ≤ π := by rw [div_le_iff₀ (by norm_num)]; nlinarith
  have hq : (smer y - 0) / (smer x - 0) = smer (y - x) := by
    rw [sub_zero, sub_zero, smer_exp, smer_exp, smer_exp, ← Complex.exp_sub]
    congr 1; push_cast; ring
  have ha : (smer (y - x)).arg = (y - x) * π / 180 := by
    have := Complex.arg_cos_add_sin_mul_I (θ := (y - x) * π / 180) ⟨by linarith, ht1⟩
    simpa [smer] using this
  rw [kot_arg (hn x) (hn y), zasuk, hq, ha, abs_of_nonneg ht0,
    (toIcoMod_eq_self Real.two_pi_pos).mpr ⟨ht0, by linarith⟩, st]
  constructor <;> field_simp

/-- Smeri 0°, 90° in 180° so točke 1, i in −1.
pomozno -/
theorem smer_tocke : smer 0 = 1 ∧ smer 90 = Complex.I ∧ smer 180 = -1 := by
  have h6 : (90 : ℝ) * π / 180 = π / 2 := by ring
  have h7 : (180 : ℝ) * π / 180 = π := by ring
  refine ⟨by simp [smer], ?_, ?_⟩
  · simp only [smer, h6, Real.cos_pi_div_two, Real.sin_pi_div_two]; simp
  · simp only [smer, h7, Real.cos_pi, Real.sin_pi]; simp

/-- Kota med smermi x ≤ y ≤ z (vsak do 180°) sta sosednja, tudi če skupaj presežeta 180°.
pomozno -/
theorem sosednja_smer {x y z : ℝ} (h1 : x ≤ y) (h2 : y - x ≤ 180) (h3 : y ≤ z) (h4 : z - y ≤ 180) :
    Sosednja (smer x) 0 (smer y) (smer z) :=
  Or.inl ⟨(zasuk_smer h1 h2).1.trans (zasuk_smer h1 h2).2.symm, (zasuk_smer h3 h4).1.trans (zasuk_smer h3 h4).2.symm⟩

/-- Poltrak v smeri 38° deli pravi kot med smerema 0° in 90° na sosednja kota.
pomozno -/
theorem sosednja_38 : Sosednja 1 0 (smer 38) Complex.I := by
  have h := sosednja_smer (x := 0) (y := 38) (z := 90) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rwa [smer_tocke.1, smer_tocke.2.1] at h

/-- Dopolnitev do iztegnjenega kota: ∠AVB + ∠BVC = 180°, če je ∠AVC iztegnjeni.
pomozno -/
theorem do_iztegnjenega (A V B C : ℂ) (h : kot A V C = 180) : kot A V B + kot B V C = 180 := by
  have ha := EuclideanGeometry.angle_add_angle_eq_pi_of_angle_eq_pi B ((kot_180 A V C).mp h)
  rw [EuclideanGeometry.angle_comm B V A] at ha
  rw [kot, kot, st, st, ← add_div, ← add_mul, ha]
  field_simp

/-- Seštevanje brez pogoja na vsoto: če je poltrak VB med krakoma VA in VC ali če je ∠AVC iztegnjeni, je ∠AVC = ∠AVB + ∠BVC.
pomozno -/
theorem med_vsota (A V B C : ℂ) (hB : B ≠ V) (h : Med A V B C ∨ kot A V C = 180) : kot A V C = kot A V B + kot B V C := by
  rcases h with ⟨s, t, hs, ht, hst⟩ | h
  · have hy : B - V ≠ 0 := sub_ne_zero.mpr hB
    have hm : B - V ∈ Submodule.span NNReal {A - V, C - V} := by
      rw [Submodule.mem_span_pair]
      exact ⟨⟨s, hs⟩, ⟨t, ht⟩, hst.symm⟩
    have ha := InnerProductGeometry.angle_eq_angle_add_add_angle_add_of_mem_span hy hm
    have hk : EuclideanGeometry.angle A V C = EuclideanGeometry.angle A V B + EuclideanGeometry.angle B V C := by
      simpa only [EuclideanGeometry.angle, vsub_eq_sub] using ha
    rw [kot, kot, kot, hk, st, st, st]
    ring
  · rw [h, do_iztegnjenega A V B C h]

/-- Sosednja kota: vsota je kot ∠AVC, ki ga skupaj zajemata, natanko tedaj, ko ne presega 180°. Pogoj je potreben: pri kotih
100° in 100° je vsota 200°, ∠AVC pa je le 160°.
trditev: MAT-OS-6/kot#sosednja-kota
besedilo: »Njuna vsota je kot, ki ga skupaj zajemata: $\angle AVC = \angle AVB + \angle BVC$ (če vsota ne presega $180^\circ$).« -/
theorem sosednja_kota (A V B C : ℂ) (h : Sosednja A V B C) :
    kot A V C = kot A V B + kot B V C ↔ kot A V B + kot B V C ≤ 180 := by
  refine ⟨fun he => he ▸ (kot_meje A V C).2, fun hv => ?_⟩
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact zasuka_vsota h1 h2 hv
  · rw [kot_comm A V B, kot_comm B V C] at hv ⊢
    rw [kot_comm A V C, zasuka_vsota h1 h2 (by linarith)]
    ring

example : kot (smer 0) 0 (smer 200) ≠ kot (smer 0) 0 (smer 100) + kot (smer 100) 0 (smer 200) := by
  rw [Ne, sosednja_kota _ _ _ _ (sosednja_smer (by norm_num) (by norm_num) (by norm_num) (by norm_num)),
    (zasuk_smer (by norm_num) (by norm_num)).2, (zasuk_smer (by norm_num) (by norm_num)).2]
  norm_num

/-- Poltrak v smeri x (0 ≤ x ≤ 90) je med smerema 0° in 90°.
pomozno -/
theorem med_smer {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 90) : Med 1 0 (smer x) Complex.I := by
  have hp := Real.pi_pos
  refine ⟨Real.cos (x * π / 180), Real.sin (x * π / 180), ?_, ?_, ?_⟩
  · refine Real.cos_nonneg_of_mem_Icc ⟨?_, ?_⟩
    · have : 0 ≤ x * π / 180 := by positivity
      linarith
    · rw [div_le_iff₀ (by norm_num)]; nlinarith
  · refine Real.sin_nonneg_of_nonneg_of_le_pi (by positivity) ?_
    rw [div_le_iff₀ (by norm_num)]; nlinarith
  · simp [smer]

/-- Točka v smeri x ni vrh.
pomozno -/
theorem smer_ne {x : ℝ} (h0 : 0 < x) (h1 : x ≤ 180) : smer x ≠ 0 := by
  intro h
  have h2 := kot_smer h0.le h1
  have h3 : kot 1 0 (smer 90) = 90 := kot_smer (by norm_num) (by norm_num)
  rw [h] at h2
  have h4 : kot 1 0 0 = 90 := by
    rw [kot, st, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, sub_self, InnerProductGeometry.angle_zero_right]
    field_simp
    norm_num
  rw [h4] at h2
  subst h2
  have h5 := congrArg Complex.im h
  have h6 : (90 : ℝ) * π / 180 = π / 2 := by ring
  simp only [smer, h6, Real.cos_pi_div_two, Real.sin_pi_div_two] at h5
  simp at h5

/-- Pravi kot med smerema 0° in 90°.
pomozno -/
theorem kot_I : kot 1 0 Complex.I = 90 := by
  have h := kot_smer (x := 90) (by norm_num) (by norm_num)
  have h6 : (90 : ℝ) * π / 180 = π / 2 := by ring
  have h7 : smer 90 = Complex.I := by simp only [smer, h6, Real.cos_pi_div_two, Real.sin_pi_div_two]; simp
  rwa [h7] at h

/-- Kot od smeri x do 90° meri 90 − x.
pomozno -/
theorem kot_smer_I {x : ℝ} (h0 : 0 < x) (h1 : x ≤ 90) : kot (smer x) 0 Complex.I = 90 - x := by
  have h := med_vsota 1 0 (smer x) Complex.I (smer_ne h0 (by linarith)) (Or.inl (med_smer h0.le h1))
  rw [kot_I, kot_smer h0.le (by linarith)] at h
  linarith

example : kot 1 0 Complex.I = kot 1 0 (smer 38) + kot (smer 38) 0 Complex.I :=
  (sosednja_kota 1 0 (smer 38) Complex.I sosednja_38).2
    (by rw [kot_smer (by norm_num) (by norm_num), kot_smer_I (by norm_num) (by norm_num)]; norm_num)

/-- Do iztegnjenega kota manjka 180 − α (kot med drugim krakom in podaljškom prvega: V je med A in A'). Kraka kota α =
∠AVB, 0 < α < 180, določata še drugi, večji kot (zasuk po drugi strani, `vecjiKot`), ki meri 360 − α in je udrti.
trditev: MAT-OS-6/kot#manjka-do-180
besedilo: »Kar kotu $\alpha$ manjka do iztegnjenega kota, meri $180^\circ - \alpha$. Kraka kota $\alpha$ (kjer je $0^\circ < \alpha < 180^\circ$) določata še udrti kot, ki meri $360^\circ - \alpha$.« -/
theorem manjka_do_180 (A V B A' : ℂ) (hB : B ≠ V) (h : kot A V A' = 180) (h0 : 0 < kot A V B) (h1 : kot A V B < 180) :
    kot B V A' = 180 - kot A V B ∧ kot A V B + kot B V A' = 180 ∧ vecjiKot A V B = 360 - kot A V B ∧
      jeVrste (vecjiKot A V B) .udrti := by
  have h2 := do_iztegnjenega A V B A' h
  have hA : A ≠ V := (kraka_ne_vrh (by rw [h]; norm_num)).1
  have h3 := vecji_kot hA hB
  exact ⟨by linarith, h2, h3, by rw [h3]; constructor <;> linarith⟩

/-- V smeri 180° je točka −1.
pomozno -/
theorem kot_neg_one : kot 1 0 (-1) = 180 := by
  have h := kot_smer (x := 180) (by norm_num) (by norm_num)
  have h6 : (180 : ℝ) * π / 180 = π := by ring
  have h7 : smer 180 = -1 := by simp only [smer, h6, Real.cos_pi, Real.sin_pi]; simp
  rwa [h7] at h

example := manjka_do_180 1 0 Complex.I (-1) (by norm_num) kot_neg_one (by rw [kot_I]; norm_num) (by rw [kot_I]; norm_num)

example := med_vsota 1 0 (smer 125) (-1) (smer_ne (by norm_num) (by norm_num)) (Or.inr kot_neg_one)

/-- Upogib in kot v kolenu: α = 180 − u.
trditev: MAT-OS-6/kot#upogib-kot
besedilo: »$\alpha = 180^\circ - u$« -/
theorem upogib_kot (S K G : ℂ) (α u : ℝ) (hα : α = kot S K G) (hu : u = upogib S K G) :
    α = 180 - u ∧ 0 ≤ u ∧ u ≤ 180 := by
  have h := kot_meje S K G
  subst hα hu
  rw [upogib_eq]
  exact ⟨by ring, by linarith [h.2], by linarith [h.1]⟩

example := upogib_kot 1 0 Complex.I _ _ rfl rfl

/-- Večji upogib je natanko manjši kot.
trditev: MAT-OS-6/kot#vecji-upogib
besedilo: »Večji upogib pomeni manjši kot.« -/
theorem vecji_upogib (S K G S' K' G' : ℂ) : upogib S K G < upogib S' K' G' ↔ kot S' K' G' < kot S K G := by
  rw [upogib_eq, upogib_eq]
  constructor <;> intro h <;> linarith

/-! ## Primer 1 -/

/-- Primer 1, formula: pogoji za vrste; vsak kot med 0° in 360° je natanko ene od teh petih vrst.
trditev: MAT-OS-6/kot#primer-1-formula
besedilo: »ostri: $0^\circ < \alpha < 90^\circ$; pravi: $\alpha = 90^\circ$; topi: $90^\circ < \alpha < 180^\circ$; iztegnjeni: $\alpha = 180^\circ$; udrti: $180^\circ < \alpha < 360^\circ$« -/
theorem primer1_formula (α : ℝ) (h0 : 0 < α) (h1 : α < 360) :
    ((jeVrste α .ostri ↔ 0 < α ∧ α < 90) ∧ (jeVrste α .pravi ↔ α = 90) ∧ (jeVrste α .topi ↔ 90 < α ∧ α < 180) ∧
      (jeVrste α .iztegnjeni ↔ α = 180) ∧ (jeVrste α .udrti ↔ 180 < α ∧ α < 360)) ∧
      (∃! v, jeVrste α v) ∧ ¬ jeVrste α .nicelni ∧ ¬ jeVrste α .polni :=
  ⟨⟨Iff.rfl, Iff.rfl, Iff.rfl, Iff.rfl, Iff.rfl⟩, vrste α h0.le h1.le, h0.ne', h1.ne⟩

example := primer1_formula 35 (by norm_num) (by norm_num)

/-- Primer 1, 35° je ostri.
trditev: MAT-OS-6/kot#primer-1-35
besedilo: »$35^\circ$: velja $0^\circ < 35^\circ < 90^\circ$, kot je ostri.« -/
theorem primer1_35 : ((0 : ℝ) < 35 ∧ (35 : ℝ) < 90) ∧ jeVrste 35 .ostri := by norm_num [jeVrste]

/-- Primer 1, 128° je topi.
trditev: MAT-OS-6/kot#primer-1-128
besedilo: »$128^\circ$: velja $90^\circ < 128^\circ < 180^\circ$, kot je topi.« -/
theorem primer1_128 : ((90 : ℝ) < 128 ∧ (128 : ℝ) < 180) ∧ jeVrste 128 .topi := by norm_num [jeVrste]

/-- Primer 1, 180°: kraka sestavljata premico (vrh je med točkama na krakih) natanko pri iztegnjenem kotu.
trditev: MAT-OS-6/kot#primer-1-180
besedilo: »$180^\circ$: kraka sestavljata premico, kot je iztegnjeni.« -/
theorem primer1_180 (A V B : ℂ) : jeVrste 180 .iztegnjeni ∧ (jeVrste (kot A V B) .iztegnjeni ↔ Sbtw ℝ A V B) :=
  ⟨rfl, (kot_180 A V B).trans EuclideanGeometry.angle_eq_pi_iff_sbtw⟩

/-- Primer 1, 250° je udrti.
trditev: MAT-OS-6/kot#primer-1-250
besedilo: »$250^\circ$: velja $180^\circ < 250^\circ < 360^\circ$, kot je udrti.« -/
theorem primer1_250 : ((180 : ℝ) < 250 ∧ (250 : ℝ) < 360) ∧ jeVrste 250 .udrti := by norm_num [jeVrste]

/-- Primer 1, odgovor.
trditev: MAT-OS-6/kot#primer-1-odgovor
besedilo: »Odgovor: po vrsti so koti ostri, pravi, topi, iztegnjeni in udrti.« -/
theorem primer1_odgovor :
    jeVrste 35 .ostri ∧ jeVrste 90 .pravi ∧ jeVrste 128 .topi ∧ jeVrste 180 .iztegnjeni ∧ jeVrste 250 .udrti := by
  norm_num [jeVrste]

/-! ## Primer 2 -/

/-- Primer 2, formula: vsota sosednjih kotov (če ne presega 180°) in kot, ki manjka do iztegnjenega.
trditev: MAT-OS-6/kot#primer-2-formula
besedilo: »vsota sosednjih kotov: $\angle AVC = \angle AVB + \angle BVC$; do iztegnjenega manjka $180^\circ - \angle AVC$« -/
theorem primer2_formula (A V B C : ℂ) (h : Sosednja A V B C) (hv : kot A V B + kot B V C ≤ 180) :
    kot A V C = kot A V B + kot B V C ∧ ∀ x : ℝ, kot A V C + x = 180 ↔ x = 180 - kot A V C :=
  ⟨(sosednja_kota A V B C h).2 hv, fun x => by constructor <;> intro h <;> linarith⟩

example := primer2_formula 1 0 (smer 38) Complex.I sosednja_38
  (by rw [kot_smer (by norm_num) (by norm_num), kot_smer_I (by norm_num) (by norm_num)]; norm_num)

/-- Primer 2, korak 1 (in 2): ∠AVC = 38 + 52 = 90, kot je pravi.
trditev: MAT-OS-6/kot#primer-2-vsota
besedilo: »Sosednja kota seštejemo: $\angle AVC = 38^\circ + 52^\circ = 90^\circ$.« -/
theorem primer2_vsota (A V B C : ℂ) (h : Sosednja A V B C) (h1 : kot A V B = 38) (h2 : kot B V C = 52) :
    kot A V C = 38 + 52 ∧ (38 : ℝ) + 52 = 90 ∧ jeVrste (kot A V C) .pravi := by
  have h3 := (sosednja_kota A V B C h).2 (by rw [h1, h2]; norm_num)
  rw [h1, h2] at h3
  refine ⟨h3, by norm_num, ?_⟩
  rw [h3]
  norm_num [jeVrste]

example := primer2_vsota 1 0 (smer 38) Complex.I sosednja_38 (kot_smer (by norm_num) (by norm_num))
  (by rw [kot_smer_I (by norm_num) (by norm_num)]; norm_num)

/-- Primer 2, korak 3.
trditev: MAT-OS-6/kot#primer-2-manjka
besedilo: »Do iztegnjenega kota manjka $180^\circ - 90^\circ = 90^\circ$.« -/
theorem primer2_manjka : (∀ x : ℝ, 90 + x = 180 ↔ x = 180 - 90) ∧ (180 : ℝ) - 90 = 90 :=
  ⟨fun x => by constructor <;> intro h <;> linarith, by norm_num⟩

/-- Primer 2, korak 4.
trditev: MAT-OS-6/kot#primer-2-preizkus
besedilo: »Preizkus: $90^\circ + 90^\circ = 180^\circ$.« -/
theorem primer2_preizkus : (90 : ℝ) + 90 = 180 := by norm_num

/-! ## Primer 3 -/

/-- Primer 3, korak 2: upogib 65° da kot 115°, topi.
trditev: MAT-OS-6/kot#primer-3-prvi-kot
besedilo: »$\alpha_1 = 180^\circ - 65^\circ = 115^\circ$. Ker je $90^\circ < 115^\circ < 180^\circ$, je kot topi.« -/
theorem primer3_prvi_kot (S K G : ℂ) (h : upogib S K G = 65) :
    kot S K G = 180 - 65 ∧ (180 : ℝ) - 65 = 115 ∧ jeVrste (kot S K G) .topi := by
  have h1 : kot S K G = 180 - 65 := by rw [upogib_eq] at h; linarith
  refine ⟨h1, by norm_num, ?_⟩
  rw [h1]
  norm_num [jeVrste]

example := primer3_prvi_kot 1 0 (smer 115) (by rw [upogib_eq, kot_smer (by norm_num) (by norm_num)]; norm_num)

/-- Primer 3, korak 3.
trditev: MAT-OS-6/kot#primer-3-nov-upogib
besedilo: »Nov upogib: $u_2 = 65^\circ + 30^\circ = 95^\circ$.« -/
theorem primer3_nov_upogib (u₁ u₂ : ℝ) (h1 : u₁ = 65) (h2 : u₂ = u₁ + 30) : u₂ = 65 + 30 ∧ (65 : ℝ) + 30 = 95 := by
  subst h1 h2
  norm_num

example := primer3_nov_upogib 65 95 rfl (by norm_num)

/-- Primer 3, odgovor: upogib 95° da kot 85°, ostri; upogib se je povečal za 30°, kot se je zmanjšal za 30°.
trditev: MAT-OS-6/kot#primer-3-odgovor
besedilo: »$\alpha_2 = 180^\circ - 95^\circ = 85^\circ$. Ker je $85^\circ < 90^\circ$, je kot ostri. Upogib se je povečal, kot se je zmanjšal za $30^\circ$: $115^\circ - 30^\circ = 85^\circ$.« -/
theorem primer3_odgovor (S K G : ℂ) (h : upogib S K G = 95) :
    kot S K G = 180 - 95 ∧ (180 : ℝ) - 95 = 85 ∧ (85 : ℝ) < 90 ∧ jeVrste (kot S K G) .ostri ∧ (115 : ℝ) - 30 = 85 := by
  have h1 : kot S K G = 180 - 95 := by rw [upogib_eq] at h; linarith
  refine ⟨h1, by norm_num, by norm_num, ?_, by norm_num⟩
  rw [h1]
  norm_num [jeVrste]

example := primer3_odgovor 1 0 (smer 85) (by rw [upogib_eq, kot_smer (by norm_num) (by norm_num)]; norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Napaka 1: velikost kota ni odvisna od dolžine krakov.
trditev: MAT-OS-6/kot#napaka-kraka
besedilo: »Daljša roka, povečana slika ali podaljšan krak kota ne spremenijo.« -/
theorem napaka_kraka (A V B : ℂ) {k : ℝ} (hk : 0 < k) :
    kot (V + k • (A - V)) V B = kot A V B ∧ kot (k • A) (k • V) (k • B) = kot A V B := by
  refine ⟨?_, (povecava A V B hk).1⟩
  have h := dolzina_krakov A V B hk one_pos
  rwa [one_smul, add_sub_cancel] at h

example := napaka_kraka 1 0 Complex.I (k := 3) (by norm_num)

/-- Napaka 3: 90° ni ostri, 180° ni topi.
trditev: MAT-OS-6/kot#napaka-meje
besedilo: »ostri je strogo manjši od $90^\circ$, topi strogo med $90^\circ$ in $180^\circ$. Kot $90^\circ$ je pravi, $180^\circ$ iztegnjeni.« -/
theorem napaka_meje :
    ¬ jeVrste 90 .ostri ∧ ¬ jeVrste 90 .topi ∧ ¬ jeVrste 180 .topi ∧ jeVrste 90 .pravi ∧ jeVrste 180 .iztegnjeni ∧
      ∀ x : ℝ, (jeVrste x .ostri → x < 90) ∧ (jeVrste x .topi → 90 < x ∧ x < 180) :=
  ⟨by norm_num [jeVrste], by norm_num [jeVrste], by norm_num [jeVrste], rfl, rfl, fun _ => ⟨fun h => h.2, fun h => h⟩⟩

example := (napaka_meje.2.2.2.2.2 35).1 ⟨by norm_num, by norm_num⟩

/-- Napaka 4: upogib 40° pomeni kot 140°, topi (ne ostri 40°).
trditev: MAT-OS-6/kot#napaka-upogib
besedilo: »Pravilno: kot je $180^\circ - 40^\circ = 140^\circ$, torej topi.« -/
theorem napaka_upogib (S K G : ℂ) (h : upogib S K G = 40) :
    kot S K G = 180 - 40 ∧ (180 : ℝ) - 40 = 140 ∧ jeVrste (kot S K G) .topi ∧ kot S K G ≠ 40 := by
  have h1 : kot S K G = 140 := by rw [upogib_eq] at h; linarith
  rw [h1]
  norm_num [jeVrste]

example := napaka_upogib 1 0 (smer 140) (by rw [upogib_eq, kot_smer (by norm_num) (by norm_num)]; norm_num)

/-- Povzetek: 1° = 1/360 polnega kota; velikost ni odvisna od dolžine krakov.
trditev: MAT-OS-6/kot#povzetek-stopinja
besedilo: »$1^\circ = \dfrac{1}{360}$ polnega kota. Ni odvisna od dolžine krakov.« -/
theorem povzetek_stopinja :
    st (1 / 360 * poln) = 1 ∧
      ∀ (A V B : ℂ) (r s : ℝ), 0 < r → 0 < s → kot (V + r • (A - V)) V (V + s • (B - V)) = kot A V B :=
  ⟨stopinja.1, fun A V B _ _ hr hs => dolzina_krakov A V B hr hs⟩

example := povzetek_stopinja.2 1 0 Complex.I 3 2 (by norm_num) (by norm_num)

/-- Povzetek: vsota sosednjih kotov, če ne presega 180°; kotu α = ∠AVB do iztegnjenega ∠AVA' manjka ∠BVA' = 180 − α; drugi kot pri istih krakih
meri 360 − α in je udrti, če je 0 < α < 180.
trditev: MAT-OS-6/kot#povzetek-racunanje
besedilo: »Sosednja kota seštejemo: $\angle AVC = \angle AVB + \angle BVC$ (če vsota ne presega $180^\circ$). Do iztegnjenega manjka $180^\circ - \alpha$, udrti kot pri istih krakih meri $360^\circ - \alpha$.« -/
theorem povzetek_racunanje (A V B C A' : ℂ) (hB : B ≠ V) (h : Sosednja A V B C) (hA' : kot A V A' = 180) :
    (kot A V C = kot A V B + kot B V C ↔ kot A V B + kot B V C ≤ 180) ∧ kot B V A' = 180 - kot A V B ∧ vecjiKot A V B = 360 - kot A V B ∧
      (0 < kot A V B ∧ kot A V B < 180 ↔ jeVrste (vecjiKot A V B) .udrti) := by
  have hA : A ≠ V := (kraka_ne_vrh (by rw [hA']; norm_num)).1
  have h3 := vecji_kot hA hB
  refine ⟨sosednja_kota A V B C h, by linarith [do_iztegnjenega A V B A' hA'], h3, ?_⟩
  rw [h3]
  simp only [jeVrste]
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

example := povzetek_racunanje 1 0 (smer 38) Complex.I (-1) (smer_ne (by norm_num) (by norm_num))
  sosednja_38 kot_neg_one

/-! ## Drugače -/

/-- Zgodba, prvi dan: kot 160° pomeni upogib 20°.
trditev: MAT-OS-6/kot#zgodba-160
besedilo: »Kot je meril $160^\circ$, upogib je bil torej $180^\circ - 160^\circ = 20^\circ$.« -/
theorem zgodba_160 (S K G : ℂ) (h : kot S K G = 160) : upogib S K G = 180 - 160 ∧ (180 : ℝ) - 160 = 20 := by
  rw [upogib_eq, h]
  norm_num

example := zgodba_160 1 0 (smer 160) (kot_smer (by norm_num) (by norm_num))

/-- Zgodba, po dveh tednih: kot 110° (topi) pomeni upogib 70°.
trditev: MAT-OS-6/kot#zgodba-110
besedilo: »Na drugi lestvici je pisalo $110^\circ$; upogib je bil $180^\circ - 110^\circ = 70^\circ$.« -/
theorem zgodba_110 (S K G : ℂ) (h : kot S K G = 110) :
    upogib S K G = 180 - 110 ∧ (180 : ℝ) - 110 = 70 ∧ jeVrste (kot S K G) .topi := by
  rw [upogib_eq, h]
  norm_num [jeVrste]

example := zgodba_110 1 0 (smer 110) (kot_smer (by norm_num) (by norm_num))

/-- Zgodba, cilj: kot 90° pomeni upogib 90°.
trditev: MAT-OS-6/kot#zgodba-90
besedilo: »Ko je kotomer pokazal $90^\circ$, je bil upogib tudi $180^\circ - 90^\circ = 90^\circ$« -/
theorem zgodba_90 (S K G : ℂ) (h : kot S K G = 90) : upogib S K G = 180 - 90 ∧ (180 : ℝ) - 90 = 90 := by
  rw [upogib_eq, h]
  norm_num

example := zgodba_90 1 0 Complex.I kot_I

/-- Korak za korakom: 63° je ostri kot.
trditev: MAT-OS-6/kot#korak-63
besedilo: »Rezultat: $\angle AVB = 63^\circ$. Ocena se ujema ($63^\circ < 90^\circ$).« -/
theorem korak_63 (A V B : ℂ) (h : kot A V B = 63) : (63 : ℝ) < 90 ∧ jeVrste (kot A V B) .ostri := by
  rw [h]
  norm_num [jeVrste]

example := korak_63 1 0 (smer 63) (kot_smer (by norm_num) (by norm_num))

/-- Korak za korakom: 125° je topi kot.
trditev: MAT-OS-6/kot#korak-125
besedilo: »Oceni: $125^\circ > 90^\circ$, kot bo topi.« -/
theorem korak_125 : (125 : ℝ) > 90 ∧ jeVrste 125 .topi ∧ kot 1 0 (smer 125) = 125 :=
  ⟨by norm_num, by norm_num [jeVrste], kot_smer (by norm_num) (by norm_num)⟩

/-- Korak za korakom: do iztegnjenega manjka 55°.
trditev: MAT-OS-6/kot#korak-55
besedilo: »Do iztegnjenega kota manjka $180^\circ - 125^\circ = 55^\circ$. Preizkus: $125^\circ + 55^\circ = 180^\circ$.« -/
theorem korak_55 : (∀ x : ℝ, 125 + x = 180 ↔ x = 180 - 125) ∧ (180 : ℝ) - 125 = 55 ∧ (125 : ℝ) + 55 = 180 :=
  ⟨fun x => by constructor <;> intro h <;> linarith, by norm_num, by norm_num⟩

/-- Udrti kot: če drugi kot pri istih krakih meri 110°, meri večji 360 − 110 = 250 in je udrti.
trditev: MAT-OS-6/kot#udrti-250
besedilo: »Udrti kot meri $360^\circ - 110^\circ = 250^\circ$.« -/
theorem udrti_250 (A V B : ℂ) (h : kot A V B = 110) :
    vecjiKot A V B = 360 - 110 ∧ (360 : ℝ) - 110 = 250 ∧ jeVrste (vecjiKot A V B) .udrti := by
  have hn := kraka_ne_vrh (A := A) (V := V) (B := B) (by rw [h]; norm_num)
  rw [vecji_kot hn.1 hn.2, h]
  norm_num [jeVrste]

example := udrti_250 1 0 (smer 110) (kot_smer (by norm_num) (by norm_num))

/-! ## Preveri se -/

/-- Kviz 1: pri 180° je vrh med točkama na krakih, kraka sta nasprotna poltraka iste premice.
trditev: MAT-OS-6/kot#kviz-1
besedilo: »Kot $180^\circ$ je iztegnjeni kot: kraka sta nasprotna poltraka na isti premici« -/
theorem kviz1 (A V B : ℂ) : kot A V B = 180 ↔ Sbtw ℝ A V B :=
  (kot_180 A V B).trans EuclideanGeometry.angle_eq_pi_iff_sbtw

/-- Kviz 2: ostri < pravi < topi < iztegnjeni < udrti.
trditev: MAT-OS-6/kot#kviz-2
besedilo: »Ostri je pod $90^\circ$, pravi $90^\circ$, topi med $90^\circ$ in $180^\circ$, iztegnjeni $180^\circ$, udrti nad $180^\circ$.« -/
theorem kviz2 (o p t i u : ℝ) (ho : jeVrste o .ostri) (hp : jeVrste p .pravi) (ht : jeVrste t .topi)
    (hi : jeVrste i .iztegnjeni) (hu : jeVrste u .udrti) :
    (o < 90 ∧ p = 90 ∧ 90 < t ∧ t < 180 ∧ i = 180 ∧ 180 < u) ∧ o < p ∧ p < t ∧ t < i ∧ i < u := by
  simp only [jeVrste] at *
  refine ⟨⟨ho.2, hp, ht.1, ht.2, hi, hu.1⟩, ?_, ?_, ?_, ?_⟩ <;> linarith [ho.2, ht.1, ht.2, hu.1]

example := kviz2 35 90 128 180 250 ⟨by norm_num, by norm_num⟩ rfl ⟨by norm_num, by norm_num⟩ rfl
  ⟨by norm_num, by norm_num⟩

/-- Kviz 3: povečava (dvakratna) kota 40° ne spremeni, dolžini obeh krakov pa podvoji.
trditev: MAT-OS-6/kot#kviz-3
besedilo: »Povečava podaljša kraka, ne spremeni pa njune razprtosti, zato kot ostane $40^\circ$.« -/
theorem kviz3 (A V B : ℂ) (h : kot A V B = 40) :
    kot ((2 : ℝ) • A) ((2 : ℝ) • V) ((2 : ℝ) • B) = 40 ∧ dist ((2 : ℝ) • A) ((2 : ℝ) • V) = 2 * dist A V ∧
      dist ((2 : ℝ) • B) ((2 : ℝ) • V) = 2 * dist B V := by
  rw [← h]
  exact ⟨(povecava A V B (by norm_num)).1, (povecava A V B (by norm_num)).2, (povecava B V A (by norm_num)).2⟩

example := kviz3 1 0 (smer 40) (kot_smer (by norm_num) (by norm_num))

/-- Kviz 4: poltrak VB razdeli iztegnjeni kot ∠AVC; α = ∠AVB = 125, zato β = ∠BVC = 55.
trditev: MAT-OS-6/kot#kviz-4
besedilo: »$\alpha + \beta = 180^\circ$, zato je $\beta = 180^\circ - 125^\circ = 55^\circ$.« -/
theorem kviz4 (A V B C : ℂ) (h : kot A V C = 180) (hα : kot A V B = 125) :
    kot A V B + kot B V C = 180 ∧ kot B V C = 180 - 125 ∧ (180 : ℝ) - 125 = 55 := by
  have h1 := do_iztegnjenega A V B C h
  exact ⟨h1, by linarith, by norm_num⟩

example := kviz4 1 0 (smer 125) (-1) kot_neg_one (kot_smer (by norm_num) (by norm_num))

/-- Kviz 5: upogib 40° pomeni kot 140°, topi.
trditev: MAT-OS-6/kot#kviz-5
besedilo: »$\alpha = 180^\circ - u = 180^\circ - 40^\circ = 140^\circ$; kot je topi.« -/
theorem kviz5 (S K G : ℂ) (u : ℝ) (hu : u = upogib S K G) (h : u = 40) :
    kot S K G = 180 - u ∧ 180 - u = 180 - 40 ∧ (180 : ℝ) - 40 = 140 ∧ jeVrste (kot S K G) .topi := by
  have h1 := napaka_upogib S K G (hu.symm.trans h)
  exact ⟨by rw [h1.1, h], by rw [h], by norm_num, h1.2.2.1⟩

example := kviz5 1 0 (smer 140) 40 (by rw [upogib_eq, kot_smer (by norm_num) (by norm_num)]; norm_num) rfl

end Evklid.Lekcije.MAT_OS_6.Kot
