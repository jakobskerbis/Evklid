/-
vir: content/lessons/MAT-OS-7/obratno-sorazmerje.md
sha256: e8c4711d5da8481865e10205f8cf5254727b7263b2d89f1c87ab64235a7bfca4
Ni v Leanu: zgodbe (zidarji, mizarji, tesarji, delavci, deske, črpalke, kulise) so dokazane samo kot
račun s števili; predpostavka »vsi delajo enako hitro in se ne ovirajo« in Pogoj (240 zidarjev ne more
hkrati do stene) sta fizikalni, ne matematični trditvi (dokazano je le 24 : 240 = 1/10); simulacija in
risbe (pravokotniki, krivulja) kot slike: dokazano je, da imajo vsi pravokotniki ploščino 24, da so pari
naravnih števil z zmnožkom 24 natanko našteti, da točke (1, 24), (2, 12), (3, 8) ne ležijo na premici, da
y = k/x za k > 0 na x > 0 strogo pada in da pri k ≠ 0 nobena točka ne leži na osi; »krivulja najprej
strmo, nato vse bolj položno pada« in »se osi približuje« nista dokazani (zahtevno, še ni dokazano kot
lastnost grafa); »tudi k ni 0« (Bolj natančno) je dogovor (izreki, ki to potrebujejo, imajo k ≠ 0 kot predpostavko); vrstica
tabele »premo: graf je premica skozi (0, 0)« je opis slike (zahtevno, še ni dokazano kot lastnost grafa);
navodila (»preveri smer«, »vprašaj se«) kot besedilo.
Model: količini x, y sta obratno sorazmerni s koeficientom k, ko je x·y = k; računa se v ℚ. Kot zveza je y = f(x) za
x > 0: `Obratno f` pove »n-krat več, n-krat manj« (f(n·x) = f(x) : n), `Zmnozek f k` pa x·f(x) = k; dokazano je, da je to
isto (`obratno_iff`). V nalogah je `Obratno f` predpostavka »vsi delajo enako hitro«. Za primerjavo je `Premo g`
»n-krat več, n-krat več« in `Kolicnik g k` stalni količnik. Delavec-dan je par (delavec, dan), delo je število parov. Kjer se deli z
x, je x ≠ 0 predpostavka (Leanov dogovor x/0 = 0 se nikjer ne uporabi). Napačni odgovori kvizov: dokazano
je, da napačne vrednosti niso rešitve.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_7.ObratnoSorazmerje

/-! ## Splošna pravila (Razlaga, Povzetek, Bolj natančno) -/

/-- Obratno sorazmerje: če x povečamo n-krat, se y = f(x) zmanjša n-krat (x, n > 0). -/
def Obratno (f : ℚ → ℚ) : Prop := ∀ x > 0, ∀ n > 0, f (n * x) = f x / n

/-- Zmnožek x · f(x) je za vse x > 0 enak k. -/
def Zmnozek (f : ℚ → ℚ) (k : ℚ) : Prop := ∀ x > 0, x * f x = k

/-- Premo sorazmerje: če x povečamo n-krat, se tudi y = g(x) poveča n-krat (x, n > 0). -/
def Premo (g : ℚ → ℚ) : Prop := ∀ x > 0, ∀ n > 0, g (n * x) = n * g x

/-- Količnik g(x) : x je za vse x > 0 enak k. -/
def Kolicnik (g : ℚ → ℚ) (k : ℚ) : Prop := ∀ x > 0, g x / x = k

/-- Pri obratnem sorazmerju je zmnožek stalen, in sicer f(1).
pomozno -/
theorem obratno_zmnozek (f : ℚ → ℚ) (hf : Obratno f) : Zmnozek f (f 1) := fun x hx => by
  have h := hf 1 one_pos x hx
  rw [mul_one] at h
  rw [h]; field_simp

/-- Stalen zmnožek da obratno sorazmerje.
pomozno -/
theorem zmnozek_obratno (f : ℚ → ℚ) (k : ℚ) (hf : Zmnozek f k) : Obratno f := fun x hx n hn => by
  have h1 := hf x hx
  have h2 := hf (n * x) (mul_pos hn hx)
  rw [eq_div_iff hn.ne']
  refine mul_left_cancel₀ hx.ne' ?_
  linarith [show x * (f (n * x) * n) = n * x * f (n * x) by ring]

/-- Zveza y = k : x je obratno sorazmerna.
pomozno -/
theorem obratno_k (k : ℚ) : Obratno fun x => k / x :=
  zmnozek_obratno _ k fun x hx => by have := hx.ne'; field_simp

/-- Dva para iste obratno sorazmerne zveze imata enaka zmnožka.
pomozno -/
theorem para (f : ℚ → ℚ) (hf : Obratno f) (x₁ x₂ : ℚ) (h1 : 0 < x₁) (h2 : 0 < x₂) : x₁ * f x₁ = x₂ * f x₂ :=
  (obratno_zmnozek f hf x₁ h1).trans (obratno_zmnozek f hf x₂ h2).symm

/-- Iz znanega para f(x₁) = y₁ sledi stalni zmnožek x₁ · y₁.
pomozno -/
theorem iz_para (f : ℚ → ℚ) (hf : Obratno f) {x₁ y₁ : ℚ} (h1 : 0 < x₁) (h : f x₁ = y₁) : Zmnozek f (x₁ * y₁) :=
  fun x hx => by rw [← h]; exact para f hf x x₁ hx h1

/-- Korak 3: zveza je obratno sorazmerna (n-krat več x, n-krat manj y) natanko tedaj, ko je zmnožek x · y stalen;
stalni zmnožek k je en sam.
trditev: MAT-OS-7/obratno-sorazmerje#obratno-iff
besedilo: »$$x \cdot y = k$$«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem obratno_iff (f : ℚ → ℚ) : Obratno f ↔ ∃! k, Zmnozek f k := by
  constructor
  · intro h
    exact ⟨f 1, obratno_zmnozek f h, fun k hk => by have := hk 1 one_pos; linarith⟩
  · rintro ⟨k, hk, -⟩; exact zmnozek_obratno f k hk

/-- Bolj natančno: iz x·y = k izrazimo y = k/x (x ≠ 0), in obratno.
trditev: MAT-OS-7/obratno-sorazmerje#y-k-x
besedilo: »Iz $x \cdot y = k$ izrazimo $y$: $$y = \frac{k}{x}$$« -/
theorem y_k_x (x y k : ℚ) (hx : x ≠ 0) : x * y = k ↔ y = k / x := by
  rw [eq_div_iff hx]
  constructor <;> intro h <;> linarith
/-- Predpostavka trditve `y_k_x` se da izpolniti (x = 3). -/
example := y_k_x 3 8 24 (by norm_num)

/-- Bolj natančno: pri k ≠ 0 je x · y = k natanko tedaj, ko je x ≠ 0 in y = k : x.
trditev: MAT-OS-7/obratno-sorazmerje#izrazimo-y
besedilo: »Iz $x \cdot y = k$ izrazimo $y$:« -/
theorem izrazimo_y (x y k : ℚ) (hk : k ≠ 0) : x * y = k ↔ x ≠ 0 ∧ y = k / x := by
  constructor
  · intro h
    have hx : x ≠ 0 := by rintro rfl; exact hk (by rw [← h, zero_mul])
    exact ⟨hx, (y_k_x x y k hx).1 h⟩
  · rintro ⟨hx, h⟩; exact (y_k_x x y k hx).2 h
/-- Predpostavka trditve `izrazimo_y` se da izpolniti (3 · 8 = 24). -/
example := izrazimo_y 3 8 24 (by norm_num)

/-- Bolj natančno: zveza s stalnim zmnožkom k je za x > 0 natanko y = k : x (enak zapis za vse x).
trditev: MAT-OS-7/obratno-sorazmerje#zapis-y
besedilo: »$$y = \frac{k}{x}$$« -/
theorem zapis_y (f : ℚ → ℚ) (k : ℚ) : Zmnozek f k ↔ ∀ x > 0, f x = k / x := by
  constructor <;> intro h x hx
  · exact (y_k_x x (f x) k hx.ne').1 (h x hx)
  · exact (y_k_x x (f x) k hx.ne').2 (h x hx)

/-- Predpostavka v trditvi `zapis_y` se da izpolniti (24 : x pri x = 3). -/
example := (zapis_y (fun x => 24 / x) 24).1 (fun x hx => by have : x ≠ 0 := ne_of_gt hx; field_simp) 3 (by norm_num)

/-- Korak 2, Povzetek in Bolj natančno: če je x₁·y₁ = k, x₂·y₂ = k in x₂ = n·x₁ (n, x₁ ≠ 0), je
y₂ = y₁ : n (n-krat več, n-krat manj).
trditev: MAT-OS-7/obratno-sorazmerje#n-krat
besedilo: »$$y_2 = \frac{k}{n \cdot x_1} = \frac{1}{n} \cdot \frac{k}{x_1} = \frac{y_1}{n}$$« -/
theorem n_krat (x₁ y₁ x₂ y₂ k n : ℚ) (hx : x₁ ≠ 0) (hn : n ≠ 0) (h₁ : x₁ * y₁ = k)
    (h₂ : x₂ * y₂ = k) (hx₂ : x₂ = n * x₁) : y₂ = y₁ / n := by
  subst hx₂
  rw [eq_div_iff hn]
  have : x₁ * (y₂ * n) = x₁ * y₁ := by rw [h₁, ← h₂]; ring
  exact mul_left_cancel₀ hx this
/-- Predpostavke trditve `n_krat` se dajo izpolniti (3 zidarji 8 dni, 6 zidarjev 4 dni, n = 2). -/
example := n_krat 3 8 6 4 24 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Korak 4 in Povzetek: za dva para obratno sorazmernih količin velja x₁·y₁ = x₂·y₂; pri x₂ ≠ 0 je to
natanko y₂ = x₁·y₁ : x₂.
trditev: MAT-OS-7/obratno-sorazmerje#dva-para
besedilo: »Za dva para velja $x_1 \cdot y_1 = x_2 \cdot y_2$.« -/
theorem dva_para (x₁ y₁ x₂ y₂ : ℚ) (hx : x₂ ≠ 0) : x₁ * y₁ = x₂ * y₂ ↔ y₂ = x₁ * y₁ / x₂ := by
  rw [eq_div_iff hx]
  constructor <;> intro h <;> linarith
/-- Predpostavka trditve `dva_para` se da izpolniti (x₂ = 6). -/
example := dva_para 3 8 6 4 (by norm_num)

/-- Primer 2 (obrazec): za dva para (x₁, y₁), (x₂, y₂) iste obratno sorazmerne zveze sta zmnožka enaka; iz enega para in
x₂ je y₂ določen, y₂ = x₁ · y₁ : x₂.
trditev: MAT-OS-7/obratno-sorazmerje#dva-para-zveza
besedilo: »$x_1 \cdot y_1 = x_2 \cdot y_2$« -/
theorem dva_para_zveza (f : ℚ → ℚ) (hf : Obratno f) (x₁ x₂ : ℚ) (h1 : 0 < x₁) (h2 : 0 < x₂) :
    x₁ * f x₁ = x₂ * f x₂ ∧ f x₂ = x₁ * f x₁ / x₂ :=
  ⟨para f hf x₁ x₂ h1 h2, (dva_para _ _ _ _ h2.ne').1 (para f hf x₁ x₂ h1 h2)⟩
/-- Predpostavke trditve `dva_para_zveza` se dajo izpolniti (24 zidar-dni, 3 in 6 zidarjev). -/
example := dva_para_zveza (fun x => 24 / x) (obratno_k 24) 3 6 (by norm_num) (by norm_num)

/-- Primer 1 (obrazec): zveza je obratno sorazmerna natanko tedaj, ko imata vsaka dva para enak zmnožek.
trditev: MAT-OS-7/obratno-sorazmerje#obrazec-zmnozki
besedilo: »Obratno sorazmerje: zmnožek $x \cdot y = k$ je v vseh parih enak.« -/
theorem obrazec_zmnozki (f : ℚ → ℚ) :
    Obratno f ↔ ∀ x₁ > 0, ∀ x₂ > 0, x₁ * f x₁ = x₂ * f x₂ :=
  ⟨fun hf x₁ h1 x₂ h2 => para f hf x₁ x₂ h1 h2,
    fun h => zmnozek_obratno f (1 * f 1) fun x hx => h x hx 1 one_pos⟩

/-- Predpostavke v trditvi `obrazec_zmnozki` se dajo izpolniti (letev 240 cm, kosa 20 cm in 60 cm). -/
example := (obrazec_zmnozki (fun x => 240 / x)).1 (obratno_k 240) 20 (by norm_num) 60 (by norm_num)

/-- Povzetek: pri obratnem sorazmerju je x · y za vsak x > 0 isto število k = f(1) (vrednost pri x = 1).
trditev: MAT-OS-7/obratno-sorazmerje#povzetek-zmnozek
besedilo: »Stalen je **zmnožek**: $x \cdot y = k$; $k$ je koeficient obratnega sorazmerja.« -/
theorem povzetek_zmnozek (f : ℚ → ℚ) (hf : Obratno f) : Zmnozek f (f 1) ∧ ∀ k, Zmnozek f k ↔ k = f 1 := by
  refine ⟨obratno_zmnozek f hf, fun k => ⟨fun h => ?_, ?_⟩⟩
  · rw [← h 1 one_pos, one_mul]
  · rintro rfl; exact obratno_zmnozek f hf
/-- Predpostavka trditve `povzetek_zmnozek` se da izpolniti (24 zidar-dni). -/
example := povzetek_zmnozek (fun x => 24 / x) (obratno_k 24)

/-- Bolj natančno: ko x > 0 pomnožimo s 3/2, se y pomnoži z 2/3, ker je 3/2 · 2/3 = 1; zmnožek ostane isti.
trditev: MAT-OS-7/obratno-sorazmerje#tri-polovice
besedilo: »Velja tudi za ulomke. Če $x$ pomnožimo s $\dfrac{3}{2}$, se $y$ pomnoži z $\dfrac{2}{3}$, saj je $\dfrac{3}{2} \cdot \dfrac{2}{3} = 1$ in zmnožek ostane $k$.« -/
theorem tri_polovice (f : ℚ → ℚ) (hf : Obratno f) (x : ℚ) (hx : 0 < x) :
    f (3 / 2 * x) = 2 / 3 * f x ∧ (3 : ℚ) / 2 * (2 / 3) = 1 ∧ 3 / 2 * x * f (3 / 2 * x) = x * f x := by
  have h := hf x hx (3 / 2) (by norm_num)
  refine ⟨by rw [h]; ring, by norm_num, by rw [h]; ring⟩
/-- Predpostavki trditve `tri_polovice` se dasta izpolniti (36 tesar-dni, 4 tesarji). -/
example := tri_polovice (fun x => 36 / x) (obratno_k 36) 4 (by norm_num)

/-- Korak 5, Povzetek in Bolj natančno: če eno količino pomnožimo s p/q (p, q, x₁ ≠ 0), se druga pomnoži
s q/p; (p/q)·(q/p) = 1.
trditev: MAT-OS-7/obratno-sorazmerje#ulomek-faktor
besedilo: »Če eno količino pomnožimo z ulomkom $\dfrac{p}{q}$, se druga pomnoži s $\dfrac{q}{p}$.« -/
theorem ulomek_faktor (x₁ y₁ y₂ p q : ℚ) (hx : x₁ ≠ 0) (hp : p ≠ 0) (hq : q ≠ 0)
    (h : x₁ * y₁ = (p / q * x₁) * y₂) : y₂ = q / p * y₁ ∧ p / q * (q / p) = 1 := by
  refine ⟨?_, by field_simp⟩
  have h' : x₁ * (p / q * y₂) = x₁ * y₁ := by rw [h]; ring
  have h2 : p / q * y₂ = y₁ := mul_left_cancel₀ hx h'
  rw [← h2]
  field_simp
/-- Predpostavke trditve `ulomek_faktor` se dajo izpolniti (4 tesarji 9 dni, faktor 3/2, 6 dni). -/
example := ulomek_faktor 4 9 6 3 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Korak 3 in Bolj natančno (enoličnost): če je x·f(x) = k za vse x ≠ 0 in je f(3) = 8 (3 zidarji, 8 dni),
je k = 24 in f(x) = 24/x za vsak x ≠ 0.
trditev: MAT-OS-7/obratno-sorazmerje#stalen-zmnozek
besedilo: »To ni naključje: $24$ je količina dela, izražena v »zidar-dnevih«.« -/
theorem enolicnost (f : ℚ → ℚ) (k : ℚ) (hf : ∀ x, x ≠ 0 → x * f x = k) (h3 : f 3 = 8) :
    k = 24 ∧ ∀ x, x ≠ 0 → f x = 24 / x := by
  have hk : k = 24 := by rw [← hf 3 (by norm_num), h3]; norm_num
  refine ⟨hk, fun x hx => ?_⟩
  rw [← (y_k_x x (f x) 24 hx), ← hk]
  exact hf x hx
/-- Predpostavke trditve `enolicnost` se dajo izpolniti (f(x) = 24/x, k = 24). -/
example := enolicnost (fun x => 24 / x) 24 (fun x hx => by field_simp) (by norm_num)

/-- Bolj natančno in Na sliki: pri k ≠ 0 iz x·y = k sledi x ≠ 0 in y ≠ 0 (noben zmnožek z ničlo ni k,
zato točka ne leži na osi).
trditev: MAT-OS-7/obratno-sorazmerje#ni-nic
besedilo: »Osi se nikoli ne dotakne, ker noben zmnožek z ničlo ni $24$.« -/
theorem ni_nic (x y k : ℚ) (hk : k ≠ 0) (h : x * y = k) : x ≠ 0 ∧ y ≠ 0 := by
  constructor <;> rintro rfl <;> simp at h <;> exact hk h.symm
/-- Predpostavke trditve `ni_nic` se dajo izpolniti (1·24 = 24). -/
example := ni_nic 1 24 24 (by norm_num) (by norm_num)

/-- Korak 7 in Bolj natančno (graf): pri k > 0 je y = k/x na x > 0 strogo padajoča (večji x, manjši y).
trditev: MAT-OS-7/obratno-sorazmerje#pada
besedilo: »krivulja, ki pada« -/
theorem pada (k x₁ x₂ : ℚ) (hk : 0 < k) (h1 : 0 < x₁) (h12 : x₁ < x₂) : k / x₂ < k / x₁ :=
  div_lt_div_of_pos_left hk h1 h12
/-- Predpostavke trditve `pada` se dajo izpolniti (k = 24, x₁ = 2, x₂ = 6). -/
example := pada 24 2 6 (by norm_num) (by norm_num) (by norm_num)

/-- Korak 7 in Na sliki: točke (1, 24), (2, 12), (3, 8) ne ležijo na isti premici (naklona se razlikujeta).
trditev: MAT-OS-7/obratno-sorazmerje#ni-premica
besedilo: »Ne ležijo na premici, kot pri premem sorazmerju, ampak na krivulji« -/
theorem ni_premica : ((12 : ℚ) - 24) / (2 - 1) ≠ (8 - 12) / (3 - 2) := by norm_num

/-- Bolj natančno (primerjava): pri premem sorazmerju y = k·x se ob podvojitvi x podvoji y, pri obratnem
y = k/x se razpolovi.
trditev: MAT-OS-7/obratno-sorazmerje#premo-obratno
besedilo: »| $x$ se podvoji, $y$ se | podvoji | razpolovi |« -/
theorem premo_obratno (k x : ℚ) : k * (2 * x) = 2 * (k * x) ∧ k / (2 * x) = (k / x) / 2 := by
  refine ⟨by ring, ?_⟩
  rw [div_div, mul_comm]

/-! ## Razlaga, koraki 1–5 -/

/-- Bolj natančno (primerjava): premo sorazmerje je natanko stalen količnik y : x, obratno natanko stalen zmnožek x · y.
trditev: MAT-OS-7/obratno-sorazmerje#primerjava-stalno
besedilo: »| stalno je | $\dfrac{y}{x} = k$ | $x \cdot y = k$ |« -/
theorem primerjava_stalno (f g : ℚ → ℚ) : (Premo g ↔ ∃ k, Kolicnik g k) ∧ (Obratno f ↔ ∃ k, Zmnozek f k) := by
  refine ⟨⟨fun h => ⟨g 1, fun x hx => ?_⟩, ?_⟩, ⟨fun h => ⟨f 1, obratno_zmnozek f h⟩, ?_⟩⟩
  · have := h 1 one_pos x hx
    rw [mul_one] at this
    rw [this]; have := hx.ne'; field_simp
  · rintro ⟨k, hk⟩ x hx n hn
    have h1 := (div_eq_iff hx.ne').1 (hk x hx)
    have h2 := (div_eq_iff (mul_pos hn hx).ne').1 (hk (n * x) (mul_pos hn hx))
    rw [h1, h2]; ring
  · rintro ⟨k, hk⟩; exact zmnozek_obratno f k hk

/-- Bolj natančno (primerjava): stalni količnik k je zapis y = k · x, stalni zmnožek k pa zapis y = k : x (x > 0).
trditev: MAT-OS-7/obratno-sorazmerje#primerjava-zapis
besedilo: »| zapis | $y = k \cdot x$ | $y = \dfrac{k}{x}$ |« -/
theorem primerjava_zapis (f g : ℚ → ℚ) (k : ℚ) :
    (Kolicnik g k ↔ ∀ x > 0, g x = k * x) ∧ (Zmnozek f k ↔ ∀ x > 0, f x = k / x) := by
  refine ⟨⟨fun h x hx => (div_eq_iff hx.ne').1 (h x hx), fun h x hx => (div_eq_iff hx.ne').2 (h x hx)⟩, zapis_y f k⟩

/-- Zveza y = k · x ima stalni količnik k.
pomozno -/
theorem kolicnik_k (k : ℚ) : Kolicnik (fun x => k * x) k := fun x hx => by have := hx.ne'; field_simp

/-- Predpostavke v trditvi `primerjava_zapis` se dajo izpolniti (y = 24 · x pri x = 3). -/
example := (primerjava_zapis (fun x => 24 / x) (fun x => 24 * x) 24).1.1 (kolicnik_k 24) 3 (by norm_num)

example := (primerjava_zapis (fun x => 24 / x) (fun x => 24 * x) 24).2.1
  (obratno_zmnozek (fun x => 24 / x) (obratno_k 24) |> fun h => by norm_num at h; exact h) 3 (by norm_num)

/-- Korak 1: 3 zidarje zamenja 6, zid je gotov v 8 : 2 = 4 dneh; hitri preizkus: 2 mizarja 6 dni →
4 mizarji 3 dni.
trditev: MAT-OS-7/obratno-sorazmerje#korak1
besedilo: »Zid je zato gotov v pol manj dneh: $8 : 2 = 4$ dni.« -/
theorem korak1 : (8 : ℚ) / 2 = 4 ∧ (3 : ℚ) * 8 = 6 * 4 ∧ (2 : ℚ) * 6 = 4 * 3 := by norm_num

/-- Korak 1 (hitri preizkus): 2 mizarja izdelata omaro v 6 dneh; štirje natanko v 3 dneh.
trditev: MAT-OS-7/obratno-sorazmerje#mizarji
besedilo: »(Odgovor: v $3$ dneh.)« -/
theorem mizarji (y : ℚ) : (2 : ℚ) * 6 = 4 * y ↔ y = 3 := by
  constructor <;> intro h <;> linarith

/-- Korak 2 (premisli): en sam zidar bi zidal natanko 8·3 = 24 dni.
trditev: MAT-OS-7/obratno-sorazmerje#en-zidar
besedilo: »Zidarjev je trikrat manj, zato traja trikrat dlje: $8 \cdot 3 = 24$.« -/
theorem en_zidar (y : ℚ) : ((3 : ℚ) * 8 = 1 * y ↔ y = 24) ∧ (8 : ℚ) * 3 = 24 := by
  refine ⟨by constructor <;> intro h <;> linarith, by norm_num⟩

/-- Korak 2: če se ena količina potroji, je druga trikrat manjša; če se zmanjša na četrtino, je druga
štirikrat večja: pri vsakem obratnem sorazmerju f in x > 0 je f(3x) = f(x) : 3 in f(x/4) = 4 · f(x).
trditev: MAT-OS-7/obratno-sorazmerje#korak2
besedilo: »Če se ena potroji, je druga trikrat manjša. Če se ena zmanjša na četrtino, je druga štirikrat večja.« -/
theorem korak2 (f : ℚ → ℚ) (hf : Obratno f) (x : ℚ) (hx : 0 < x) :
    f (3 * x) = f x / 3 ∧ f (1 / 4 * x) = 4 * f x :=
  ⟨hf x hx 3 (by norm_num), by rw [hf x hx (1 / 4) (by norm_num)]; ring⟩
/-- Predpostavki trditve `korak2` se dasta izpolniti (24 : x, x = 2). -/
example := korak2 (fun x => 24 / x) (obratno_k 24) 2 (by norm_num)

/-- Korak 3 (tabela): zmnožki 1·24, 2·12, 3·8, 4·6, 6·4 so vsi 24.
trditev: MAT-OS-7/obratno-sorazmerje#tabela
besedilo: »Zmnožek je v vsaki vrstici enak.« -/
theorem tabela : (1 : ℚ) * 24 = 24 ∧ (2 : ℚ) * 12 = 24 ∧ (3 : ℚ) * 8 = 24 ∧ (4 : ℚ) * 6 = 24 ∧
    (6 : ℚ) * 4 = 24 := by norm_num

/-- Korak 3 (hitri preizkus): par 5 zidarjev, 5 dni ne sodi v tabelo, ker je 5·5 = 25 ≠ 24.
trditev: MAT-OS-7/obratno-sorazmerje#pet-pet
besedilo: »(Ne, ker je $5 \cdot 5 = 25$, ne $24$.)« -/
theorem pet_pet : (5 : ℚ) * 5 = 25 ∧ (25 : ℚ) ≠ 24 := by norm_num

/-- Korak 4 (Žan): 3·8 = 6·y, torej 24 = 6·y in y = 24 : 6 = 4 dni; to je edina rešitev, 16 ni.
trditev: MAT-OS-7/obratno-sorazmerje#zan
besedilo: »šest zidarjev potrebuje $4$ dni, ne $16$.« -/
theorem zan (y : ℚ) : (3 : ℚ) * 8 = 6 * y ↔ y = 4 := by
  rw [dva_para 3 8 6 y (by norm_num)]
  norm_num

/-- Korak 4 (Žan): korak za korakom 3·8 = 24 in 24 : 6 = 4; Žanov odgovor 16 ni rešitev.
trditev: MAT-OS-7/obratno-sorazmerje#zan-koraki
besedilo: »$3 \cdot 8 = 6 \cdot y$, torej $24 = 6 \cdot y$ in $y = 24 : 6 = 4$ dni.« -/
theorem zan_koraki : (3 : ℚ) * 8 = 24 ∧ (24 : ℚ) / 6 = 4 ∧ (3 : ℚ) * 8 ≠ 6 * 16 := by norm_num

/-- Korak 4 (hitri preizkus): 12 zidarjev potrebuje natanko 24 : 12 = 2 dni.
trditev: MAT-OS-7/obratno-sorazmerje#dvanajst
besedilo: »(Odgovor: $24 : 12 = 2$ dni.)« -/
theorem dvanajst (y : ℚ) : (24 : ℚ) = 12 * y ↔ y = 2 := by
  constructor <;> intro h <;> linarith

/-- Korak 5: 4 tesarji 9 dni, pride 6: faktor 6/4 = 3/2, dni 9·(2/3) = 6; preizkus 4·9 = 36 = 6·6;
6 dni je edina rešitev.
trditev: MAT-OS-7/obratno-sorazmerje#korak5
besedilo: »Število dni se zato pomnoži z obratno vrednostjo $\dfrac{2}{3}$: $9 \cdot \dfrac{2}{3} = 6$ dni.« -/
theorem korak5 (y : ℚ) : ((6 : ℚ) / 4 = 3 / 2 ∧ (9 : ℚ) * (2 / 3) = 6 ∧ (4 : ℚ) * 9 = 36 ∧
    (6 : ℚ) * 6 = 36) ∧ ((4 : ℚ) * 9 = 6 * y ↔ y = 6) := by
  refine ⟨by norm_num, by constructor <;> intro h <;> linarith⟩

/-- Korak 5 (hitri preizkus): delavce pomnožimo s 4/3, dni se pomnožijo s 3/4 (4/3·3/4 = 1).
trditev: MAT-OS-7/obratno-sorazmerje#stiri-tretjine
besedilo: »(S $\dfrac{3}{4}$.)« -/
theorem stiri_tretjine : (4 : ℚ) / 3 * (3 / 4) = 1 := by norm_num

/-! ## Korak 6 in Pogoste napake: deska 100 cm -/

/-- Korak 6 (premisli): pri x + y = 100 je pri x = 20 y = 80, pri x = 40 y = 60; zmnožka 1600 in 2400
nista enaka, zato x in y nista obratno sorazmerni; stalna je vsota.
trditev: MAT-OS-7/obratno-sorazmerje#deska
besedilo: »Zmnožka $20 \cdot 80 = 1600$ in $40 \cdot 60 = 2400$ nista enaka.« -/
theorem deska : (20 : ℚ) + 80 = 100 ∧ (40 : ℚ) + 60 = 100 ∧ (20 : ℚ) * 80 = 1600 ∧ (40 : ℚ) * 60 = 2400 ∧
    (1600 : ℚ) ≠ 2400 ∧ (40 : ℚ) = 2 * 20 ∧ (60 : ℚ) ≠ 80 / 2 := by norm_num

/-- Korak 6 in Bolj natančno: pri x + y = 100 ni nobenega k, da bi bilo x·y = k za vse x (protiprimer
x = 20 in x = 40); ko x zraste za d, y pade za d (vsota ostane 100).
trditev: MAT-OS-7/obratno-sorazmerje#deska-vsota
besedilo: »Stalna je vsota $x + y = 100$, ne zmnožek.« -/
theorem deska_ni_obratno :
    (¬ ∃ k : ℚ, ∀ x : ℚ, x * (100 - x) = k) ∧ ∀ x d : ℚ, (x + d) + ((100 - x) - d) = 100 := by
  refine ⟨?_, fun x d => by ring⟩
  rintro ⟨k, hk⟩
  have h1 := hk 20
  have h2 := hk 40
  norm_num at h1 h2
  linarith

/-! ## Primer 1 -/

/-- Bolj natančno: za poljubna para (x₁, y₁), (x₂, y₂) z vsoto 100 je y₁ − y₂ = x₂ − x₁, torej y pade natanko za toliko,
za kolikor x zraste; zveza y = 100 − x pa ni obratno sorazmerna (podvojitev kosa 20 cm ostanka ne razpolovi).
trditev: MAT-OS-7/obratno-sorazmerje#deska-tretja
besedilo: »Zveza $x + y = 100$ pri deski je tretja vrsta: stalna je vsota. Ko $x$ raste, $y$ pada vedno za enako število centimetrov, ne pa enakokrat.« -/
theorem deska_tretja : (∀ x₁ y₁ x₂ y₂ : ℚ, x₁ + y₁ = 100 → x₂ + y₂ = 100 → y₁ - y₂ = x₂ - x₁) ∧
    ¬ Obratno (fun x => 100 - x) := by
  refine ⟨fun x₁ y₁ x₂ y₂ h₁ h₂ => by linarith, fun h => ?_⟩
  have := h 20 (by norm_num) 2 (by norm_num)
  norm_num at this
/-- Predpostavki v `deska_tretja` se dasta izpolniti (20 + 80 = 40 + 60 = 100). -/
example := deska_tretja.1 20 80 40 60 (by norm_num) (by norm_num)

/-- Primer 1: 20·12 = 30·8 = 40·6 = 60·4 = 240, zato sta količini obratno sorazmerni in k = 240 je edini
koeficient, ki ustreza vsem parom.
trditev: MAT-OS-7/obratno-sorazmerje#primer1
besedilo: »Odgovor: dolžina kosa in število kosov sta obratno sorazmerni, koeficient je $k = 240$.« -/
theorem primer1 (k : ℚ) :
    ((20 : ℚ) * 12 = 240 ∧ (30 : ℚ) * 8 = 240 ∧ (40 : ℚ) * 6 = 240 ∧ (60 : ℚ) * 4 = 240) ∧
      ((20 * 12 = k ∧ 30 * 8 = k ∧ 40 * 6 = k ∧ 60 * 4 = k) ↔ k = 240) := by
  refine ⟨by norm_num, ?_⟩
  constructor
  · rintro ⟨h, -⟩; linarith
  · rintro rfl; norm_num

/-! ## Primer 2 -/

/-- Primer 1, tabela: pari (dolžina kosa v cm, število kosov). -/
def kosi : List (ℕ × ℕ) := [(20, 12), (30, 8), (40, 6), (60, 4)]

/-- Primer 1, korak 1: zmnožki v vseh štirih parih tabele so 240.
trditev: MAT-OS-7/obratno-sorazmerje#primer1-zmnozki
besedilo: »$20 \cdot 12 = 240$, $30 \cdot 8 = 240$, $40 \cdot 6 = 240$, $60 \cdot 4 = 240$.« -/
theorem primer1_zmnozki : kosi.map (fun p => p.1 * p.2) = [240, 240, 240, 240] ∧ 20 * 12 = 240 ∧ 30 * 8 = 240 ∧
    40 * 6 = 240 ∧ 60 * 4 = 240 := by decide

/-- Primer 1, korak 2: edini skupni zmnožek je k = 240; to je dolžina letve, ki jo v vsaki vrstici sestavijo vsi kosi.
trditev: MAT-OS-7/obratno-sorazmerje#primer1-koeficient
besedilo: »Vsi zmnožki so enaki $240$, zato je $k = 240$. To je kar dolžina letve v centimetrih.« -/
theorem primer1_koeficient (k : ℕ) : (kosi.map (fun p => p.1 * p.2) = List.replicate 4 k ↔ k = 240) ∧
    kosi.map (fun p => ∑ _i : Fin p.2, p.1) = List.replicate 4 240 := by
  constructor
  · simp [kosi, List.replicate]; omega
  · simp [kosi, List.replicate]

/-- Primer 2: 6·10 = 60 tesar-dni; 4·y₂ = 60 natanko za y₂ = 60 : 4 = 15; 15 > 10 (manj tesarjev, več dni).
trditev: MAT-OS-7/obratno-sorazmerje#primer2
besedilo: »Odgovor: štirje tesarji postavijo ostrešje v $15$ dneh.« -/
theorem primer2 (y₂ : ℚ) : ((6 : ℚ) * 10 = 60 ∧ (60 : ℚ) / 4 = 15 ∧ (15 : ℚ) > 10) ∧
    ((6 : ℚ) * 10 = 4 * y₂ ↔ y₂ = 15) := by
  refine ⟨by norm_num, ?_⟩
  rw [dva_para 6 10 4 y₂ (by norm_num)]
  norm_num

/-! ## Primer 3 -/

/-- Primer 2, korak 2: če 6 tesarjev potrebuje 10 dni, je stalni zmnožek (količina dela) 6 · 10 = 60 tesar-dni.
trditev: MAT-OS-7/obratno-sorazmerje#primer2-delo
besedilo: »Količina dela: $6 \cdot 10 = 60$ tesar-dni.« -/
theorem primer2_delo (f : ℚ → ℚ) (hf : Obratno f) (h : f 6 = 10) : Zmnozek f 60 ∧ (6 : ℚ) * 10 = 60 := by
  have := iz_para f hf (by norm_num) h
  norm_num at this; exact ⟨this, by norm_num⟩
/-- Predpostavki trditve `primer2_delo` se dasta izpolniti (60 : x). -/
example := primer2_delo (fun x => 60 / x) (obratno_k 60) (by norm_num)

/-- Primer 2, korak 3: število dni y₂ = f(4) štirih tesarjev ustreza enačbi 4 · y₂ = 60.
trditev: MAT-OS-7/obratno-sorazmerje#primer2-enacba
besedilo: »Enačba za štiri tesarje: $4 \cdot y_2 = 60$.« -/
theorem primer2_enacba (f : ℚ → ℚ) (hf : Obratno f) (h : f 6 = 10) : 4 * f 4 = 60 :=
  (primer2_delo f hf h).1 4 (by norm_num)
/-- Predpostavki trditve `primer2_enacba` se dasta izpolniti (60 : x). -/
example := primer2_enacba (fun x => 60 / x) (obratno_k 60) (by norm_num)

/-- Primer 2, korak 4: enačba 4 · y₂ = 60 ima natanko rešitev y₂ = 60 : 4 = 15.
trditev: MAT-OS-7/obratno-sorazmerje#primer2-resitev
besedilo: »Delimo s $4$: $y_2 = 60 : 4 = 15$.« -/
theorem primer2_resitev (y₂ : ℚ) : (4 * y₂ = 60 ↔ y₂ = 60 / 4) ∧ (60 : ℚ) / 4 = 15 :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Primer 3, koraki 1–5: 8·15 = 120, 8·5 = 40, 120 − 40 = 80, 8 + 2 = 10, 80 : 10 = 8, 5 + 8 = 13;
napačno 120 : 10 = 12; 13 je 2 dni manj kot 15.
trditev: MAT-OS-7/obratno-sorazmerje#primer3-koraki
besedilo: »Zdaj dela $8 + 2 = 10$ delavcev, zato potrebujejo še $80 : 10 = 8$ dni.« -/
theorem primer3_koraki : (8 : ℚ) * 15 = 120 ∧ (8 : ℚ) * 5 = 40 ∧ (120 : ℚ) - 40 = 80 ∧ (8 : ℚ) + 2 = 10 ∧
    (80 : ℚ) / 10 = 8 ∧ (5 : ℚ) + 8 = 13 ∧ (15 : ℚ) - 13 = 2 ∧ (120 : ℚ) / 10 = 12 ∧ (12 : ℚ) ≠ 13 := by
  norm_num

/-- Primer 3 (obrazec): x delavcev bi delo k = x · y opravilo v y dneh; ko po d dneh ostane x₂ delavcev za še t dni, je
delo opravljeno natanko tedaj, ko je preostanek k − x · d enak x₂ · t.
trditev: MAT-OS-7/obratno-sorazmerje#obrazec-preostanek
besedilo: »Delo v delavec-dnevih: $k = x \cdot y$; preostanek dela $=$ število delavcev $\cdot$ dnevi« -/
theorem obrazec_preostanek (x y d x₂ t k : ℚ) (hk : k = x * y) :
    (x * d + x₂ * t = k ↔ k - x * d = x₂ * t) ∧ k - x * d = x * (y - d) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by rw [hk]; ring⟩
/-- Predpostavka trditve `obrazec_preostanek` se da izpolniti (8 delavcev, 15 dni, po 5 dneh 10 delavcev, 8 dni). -/
example := obrazec_preostanek 8 15 5 10 8 120 (by norm_num)

/-- Primer 3, korak 1: parov (delavec, dan) pri 8 delavcih in 15 dneh je 8 · 15 = 120.
trditev: MAT-OS-7/obratno-sorazmerje#primer3-celo
besedilo: »Celo delo je $8 \cdot 15 = 120$ delavec-dni.« -/
theorem primer3_celo : Fintype.card (Fin 8 × Fin 15) = 8 * 15 ∧ 8 * 15 = 120 := by simp

/-- Primer 3, korak 2: v prvih petih od 15 dni je parov (delavec, dan) 8 · 5 = 40.
trditev: MAT-OS-7/obratno-sorazmerje#primer3-prvih-pet
besedilo: »V prvih petih dneh opravijo $8 \cdot 5 = 40$ delavec-dni.« -/
theorem primer3_prvih_pet : (Finset.univ.filter fun p : Fin 8 × Fin 15 => p.2.val < 5).card = 8 * 5 ∧ 8 * 5 = 40 := by
  decide

/-- Primer 3, korak 3: od 120 delavec-dni jih po petih dneh ostane 120 − 40 = 80.
trditev: MAT-OS-7/obratno-sorazmerje#primer3-ostane
besedilo: »Ostane $120 - 40 = 80$ delavec-dni.« -/
theorem primer3_ostane : (Finset.univ.filter fun p : Fin 8 × Fin 15 => ¬ p.2.val < 5).card = 80 ∧ 120 - 40 = 80 := by
  decide

/-- Primer 3 (odgovor): če 8 delavcev dela 5 dni in nato 10 delavcev še t dni, je celo delo (8·15)
opravljeno natanko pri t = 8, skupaj torej 5 + t = 13 dni.
trditev: MAT-OS-7/obratno-sorazmerje#primer3
besedilo: »Odgovor: tlakovanje traja $13$ dni, dva dneva manj kot brez pomoči.« -/
theorem primer3 (t : ℚ) : (8 * 5 + 10 * t = (8 : ℚ) * 15 ↔ t = 8) := by
  constructor <;> intro h <;> linarith

/-- Primer 3, korak 5: če prvih 5 dni dela 8 delavcev, nato do dneva T 10 delavcev, je delo 8 · 15 končano natanko pri
T = 5 + 8 = 13.
trditev: MAT-OS-7/obratno-sorazmerje#primer3-skupaj
besedilo: »Skupaj: $5 + 8 = 13$ dni.« -/
theorem primer3_skupaj (T : ℚ) : (8 * 5 + 10 * (T - 5) = 8 * 15 ↔ T = 13) ∧ (5 : ℚ) + 8 = 13 :=
  ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num⟩

/-- Primer 3 (opozorilo): 120 : 10 = 12 dni bi veljalo, če bi vseh 10 delavcev delalo od začetka; ker jih prvih 5 dni
dela 8, je v 12 dneh opravljenih le 110 od 120 delavec-dni.
trditev: MAT-OS-7/obratno-sorazmerje#primer3-pazi
besedilo: »Pazi: z deljenjem $120 : 10 = 12$ bi dobil napačen odgovor, ker bi spregledal, da je prvih pet dni delalo le osem delavcev.« -/
theorem primer3_pazi : (∀ T : ℚ, 10 * T = 120 ↔ T = 12) ∧ (120 : ℚ) / 10 = 12 ∧
    (8 : ℚ) * 5 + 10 * (12 - 5) = 110 ∧ (8 : ℚ) * 5 + 10 * (12 - 5) ≠ 120 := by
  refine ⟨fun T => ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num, by norm_num⟩

/-! ## Primer 4 -/

/-- Primer 4 (obrazec): y desk širine x pokrije širino x · y; isti pod pokrije y₁ desk širine x₁ in y₂ desk širine x₂
natanko tedaj, ko je x₁ · y₁ = x₂ · y₂.
trditev: MAT-OS-7/obratno-sorazmerje#obrazec-deske
besedilo: »$x_1 \cdot y_1 = x_2 \cdot y_2$ (širina deske $\cdot$ število desk je širina poda)« -/
theorem obrazec_deske (x₁ x₂ : ℚ) (y₁ y₂ : ℕ) : ∑ _i : Fin y₁, x₁ = x₁ * y₁ ∧
    (∑ _i : Fin y₁, x₁ = ∑ _i : Fin y₂, x₂ ↔ x₁ * y₁ = x₂ * y₂) := by
  simp [mul_comm]

/-- Primer 4, korak 2: 48 desk, vsaka široka 15 cm, pokrije širino 48 · 15 = 720 cm.
trditev: MAT-OS-7/obratno-sorazmerje#primer4-sirina
besedilo: »Širina poda: $48 \cdot 15 = 720\,\text{cm}$.« -/
theorem primer4_sirina : ∑ _i : Fin 48, (15 : ℚ) = 48 * 15 ∧ (48 : ℚ) * 15 = 720 := by norm_num

/-- Primer 4 in premisli: 48·15 = 720 cm; 12·y = 720 natanko za y = 720 : 12 = 60 desk; 60 > 48.
trditev: MAT-OS-7/obratno-sorazmerje#primer4
besedilo: »$12 \cdot y = 720$, torej $y = 720 : 12 = 60$ desk.« -/
theorem primer4 (y : ℚ) : ((48 : ℚ) * 15 = 720 ∧ (720 : ℚ) / 12 = 60 ∧ (60 : ℚ) > 48) ∧
    ((48 : ℚ) * 15 = 12 * y ↔ y = 60) := by
  refine ⟨by norm_num, ?_⟩
  rw [dva_para 48 15 12 y (by norm_num)]
  norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake (Žan): pravilo premega sorazmerja iz para (3, 8) da 6 → 16; če delajo enako hitro, je zveza obratno
sorazmerna in 6 zidarjev potrebuje 4 dni, ne 16.
trditev: MAT-OS-7/obratno-sorazmerje#napaka-zan-premo
besedilo: »Pri $3$ zidarjih in $8$ dneh računa $6$ zidarjev $\Rightarrow$ $16$ dni. To je pravilo premega sorazmerja.« -/
theorem napaka_zan_premo (f g : ℚ → ℚ) (hg : Premo g) (hf : Obratno f) (h1 : g 3 = 8) (h2 : f 3 = 8) :
    g 6 = 16 ∧ f 6 = 4 ∧ f 6 ≠ 16 := by
  have a := hg 3 (by norm_num) 2 (by norm_num)
  have b := hf 3 (by norm_num) 2 (by norm_num)
  norm_num [h1, h2] at a b
  rw [a, b]; norm_num
/-- Predpostavke trditve `napaka_zan_premo` se dajo izpolniti (8/3 · x in 24 : x). -/
example := napaka_zan_premo (fun x => 24 / x) (fun x => 8 / 3 * x) (fun x _ n _ => by ring) (obratno_k 24)
    (by norm_num) (by norm_num)

/-- Pogoste napake (Žan): 6 zidarjev 16 dni ni rešitev (3·8 = 24 ≠ 6·16 = 96).
trditev: MAT-OS-7/obratno-sorazmerje#napaka-zan
besedilo: »Žan se je zmotil« -/
theorem napaka_zan : (3 : ℚ) * 8 ≠ 6 * 16 := by norm_num

/-- Pogoste napake in Preveri se 4: 5 črpalk 12 minut; 10 črpalk natanko 6 minut (5·12 = 60, 60 : 10 = 6);
7 minut (razlika) in 24 minut (premo) nista rešitvi, 60 je koeficient.
trditev: MAT-OS-7/obratno-sorazmerje#crpalke
besedilo: »$5 \cdot 12 = 60$, nato $10 \cdot t = 60$ in $t = 6$ minut.« -/
theorem crpalke (t : ℚ) : ((5 : ℚ) * 12 = 10 * t ↔ t = 6) ∧ (5 : ℚ) * 12 = 60 ∧ (60 : ℚ) / 10 = 6 ∧
    (5 : ℚ) * 12 ≠ 10 * 7 ∧ (5 : ℚ) * 12 ≠ 10 * 24 ∧ (5 : ℚ) * 12 ≠ 10 * 60 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Pogoste napake in Preveri se 2 (Tina): enačba premega sorazmerja 4/6 = 8/y vodi v y = 12; pravilna
enakost zmnožkov 4·6 = 8·y da y = 3.
trditev: MAT-OS-7/obratno-sorazmerje#tina
besedilo: »Pri obratnem sorazmerju zapiši enakost zmnožkov: $4 \cdot 6 = 8 \cdot y$, torej $y = 3$.« -/
theorem tina (y : ℚ) : ((4 : ℚ) / 6 = 8 / y ↔ y = 12) ∧ ((4 : ℚ) * 6 = 8 * y ↔ y = 3) := by
  constructor
  · constructor
    · intro h
      have hy : y ≠ 0 := by rintro rfl; norm_num at h
      rw [div_eq_div_iff (by norm_num) hy] at h
      linarith
    · rintro rfl; norm_num
  · constructor <;> intro h <;> linarith

/-- Preveri se 2: Tinina enačba je izračunana pravilno (y = 12, ne 16), a 12 ni rešitev naloge
(4·6 ≠ 8·12); 24 = 8·y da y = 3.
trditev: MAT-OS-7/obratno-sorazmerje#tina-ni-16
besedilo: »Račun iz njene enačbe je pravilen. Napačna je že enačba.« -/
theorem tina_ni_16 : (4 : ℚ) / 6 ≠ 8 / 16 ∧ (4 : ℚ) * 6 ≠ 8 * 12 ∧ (24 : ℚ) = 8 * 3 := by norm_num

/-! ## Na sliki -/

/-- Na sliki: pravokotniki iz 24 kvadratkov (naravni stranici) so natanko 1×24, 2×12, 3×8, 4×6, 6×4, 8×3,
12×2 in 24×1.
trditev: MAT-OS-7/obratno-sorazmerje#pravokotniki-24
besedilo: »Vsi pravokotniki imajo enako ploščino, $24$ kvadratkov« -/
theorem pravokotniki_24 :
    Nat.divisorsAntidiagonal 24 =
      {(1, 24), (2, 12), (3, 8), (4, 6), (6, 4), (8, 3), (12, 2), (24, 1)} := by decide

/-! ## Preveri se -/

/-- Preveri se 1: pri vsakem obratnem sorazmerju y = f(x) obstaja k, da je x · f(x) = k za vse x > 0 (stalen zmnožek). Na
paru 1·24 = 2·12 količnik ni stalen (24/1 ≠ 12/2), ob podvojitvi x pa se y razpolovi, ne zmanjša za 2 (12 ≠ 24 − 2).
trditev: MAT-OS-7/obratno-sorazmerje#kviz1
besedilo: »Pri obratnem sorazmerju velja $x \cdot y = k$ za vse pare.« -/
theorem kviz1 (f : ℚ → ℚ) (hf : Obratno f) : (∃ k, ∀ x > 0, x * f x = k) ∧
    (1 : ℚ) * 24 = 2 * 12 ∧ (24 : ℚ) / 1 ≠ 12 / 2 ∧ (24 : ℚ) / 2 = 12 ∧ (12 : ℚ) ≠ 24 - 2 :=
  ⟨⟨f 1, obratno_zmnozek f hf⟩, by norm_num⟩
/-- Predpostavka trditve `kviz1` se da izpolniti (24 : x). -/
example := kviz1 (fun x => 24 / x) (obratno_k 24)

/-- Preveri se 2 (razlaga): 4 zidarji potrebujejo 6 dni, zato za 8 zidarjev velja 24 = 8 · y in y = 3 dni, manj kot 6.
trditev: MAT-OS-7/obratno-sorazmerje#kviz2
besedilo: »Več zidarjev pomeni manj dni, zato gre za obratno sorazmerje: $24 = 8 \cdot y$, $y = 3$ dni.« -/
theorem kviz2 (f : ℚ → ℚ) (hf : Obratno f) (h : f 4 = 6) : 24 = 8 * f 8 ∧ f 8 = 3 ∧ f 8 < f 4 := by
  have a := iz_para f hf (by norm_num) h 8 (by norm_num)
  have b : f 8 = 3 := by linarith
  rw [h, b]; norm_num
/-- Predpostavki trditve `kviz2` se dasta izpolniti (24 : x). -/
example := kviz2 (fun x => 24 / x) (obratno_k 24) (by norm_num)

/-- Preveri se 3: kuhinja A 3·12 = 36 mizar-dni, B 4·10 = 40, zato je bilo več dela za B.
trditev: MAT-OS-7/obratno-sorazmerje#kviz3
besedilo: »Velikost dela je zmnožek števila mizarjev in dni: A $36$, B $40$ mizar-dni.« -/
theorem kviz3 : (3 : ℚ) * 12 = 36 ∧ (4 : ℚ) * 10 = 40 ∧ (36 : ℚ) < 40 := by norm_num

/-- Preveri se 5: 6·10 = 60; v 4 urah 6·4 = 24, ostane 36, 9 učencev 36 : 9 = 4 ure, skupaj 8; preostanek
t ustreza natanko t = 4. Napačni odgovori: 15 = 10·9 : 6 (premo), 4 (le preostanek) in 60 : 9 ≈ 6,7
(devet učencev od začetka) niso 8.
trditev: MAT-OS-7/obratno-sorazmerje#kviz5
besedilo: »Devet učencev potrebuje $36 : 9 = 4$ ure. Skupaj $4 + 4 = 8$ ur.« -/
theorem kviz5 (t : ℚ) : ((6 : ℚ) * 10 = 60 ∧ (6 : ℚ) * 4 = 24 ∧ (60 : ℚ) - 24 = 36 ∧ (6 : ℚ) + 3 = 9 ∧
    (36 : ℚ) / 9 = 4 ∧ (4 : ℚ) + 4 = 8) ∧ (6 * 4 + 9 * t = (6 : ℚ) * 10 ↔ t = 4) ∧
    ((10 : ℚ) * 9 / 6 = 15 ∧ |(60 : ℚ) / 9 - 6.7| < 0.05 ∧ (4 : ℚ) ≠ 8 ∧ (15 : ℚ) ≠ 8 ∧
    (60 : ℚ) / 9 ≠ 8) := by
  refine ⟨by norm_num, by constructor <;> intro h <;> linarith,
    ⟨by norm_num, ?_, by norm_num, by norm_num, by norm_num⟩⟩
  rw [abs_lt]; constructor <;> norm_num

/-! ## Pogoj -/

/-- Pogoj: po računu bi 240 zidarjev zid pozidalo v 24 : 240 = 1/10 dneva (desetinka).
pomozno – lekcija pravi, da model tu odpove; računa 1/10 ne navaja -/
theorem pogoj : (24 : ℚ) / 240 = 1 / 10 := by norm_num

end Evklid.Lekcije.MAT_OS_7.ObratnoSorazmerje
