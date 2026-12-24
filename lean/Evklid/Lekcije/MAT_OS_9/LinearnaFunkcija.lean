/-
vir: content/lessons/MAT-OS-9/linearna-funkcija.md
sha256: fd9ceda209212d97151b3e81bcbb0fcc712db642b1c0d50ddf4bec8073eca6d9
Model: linearna funkcija je `f k n x = k·x + n` na ℝ; količine so brez enot (mm, h, °C, km, cm so le v
docstringih); decimalna števila so točni ulomki (2,5 = 5/2). »k in n predpisa« pomeni: če je k·x + n = a·x + b za
vsak x, je k = a in n = b (`koeficienta`). »Narašča/pada« je `StrictMono`/`StrictAnti`, »konstantna« je f x = n za
vsak x. »Bolj strma« je model: sprememba |f x₂ − f x₁| = |k|·|x₂ − x₁| je pri večjem |k| večja. »≈ 7« je
|vrednost − 7| < 1/2. Čas 8.00, 11.00, 10.00, 14.00 je zapisan kot število (ur od 6.00 oz. ura dneva).
`graf k n` je množica vseh parov (x, f k n x) v ℝ × ℝ; premica je `line[ℝ, A, B]` (vse točke A + t(B − A)) skozi različni
točki A in B. Enoti količin x in y sta v trditvi o enotah neničelni števili e_x, e_y.
Ni v Leanu: zgodbe (dežemer, 1 mm = 1 L/m², hrib, sneg) kot fizika; definicija funkcije ter neodvisne in odvisne
spremenljivke (pojma, ne trditvi; »ob istem času ena višina« je dogovor modela); izvor imena »linearna«; risbe in
simulacija (drsnika, stopnica kot slika — dokazano je le f 1 = k + n in pri k = 1/2 dvojna stopnica);
»predpis velja le v nekem obsegu / pravilo velja povprečno« (opis modela); presečišče z osjo x (druga lekcija);
vprašanja in ponujeni odgovori kviza (pravilnost odgovorov je dokazana pri razlagah).
Lean: x/0 = 0; formula za k iz dveh točk ima zato pogoj x₂ ≠ x₁.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_9.LinearnaFunkcija

/-- Linearna funkcija s predpisom y = kx + n. -/
noncomputable def f (k n x : ℝ) : ℝ := k * x + n

/-! ## Razlaga -/

/-- Graf linearne funkcije y = kx + n: vsi pari (x, y) z y = f k n x. -/
def graf (k n : ℝ) : Set (ℝ × ℝ) := {T | T.2 = f k n T.1}

/-- Množica točk ravnine je premica, če jo sestavljajo natanko vse točke premice skozi neki dve različni točki. -/
def JePremica (S : Set (ℝ × ℝ)) : Prop := ∃ A B : ℝ × ℝ, A ≠ B ∧ S = (line[ℝ, A, B] : Set (ℝ × ℝ))

/-- Točka je na grafu natanko tedaj, ko ustreza predpisu.
pomozno -/
theorem na_grafu (k n x y : ℝ) : (x, y) ∈ graf k n ↔ y = k * x + n := Iff.rfl

/-- Graf y = kx + n je premica skozi (0, n) in (1, k + n).
pomozno -/
theorem graf_line (k n : ℝ) : graf k n = (line[ℝ, ((0:ℝ), n), ((1:ℝ), k + n)] : Set (ℝ × ℝ)) := by
  ext ⟨x, y⟩
  rw [na_grafu, SetLike.mem_coe, mem_affineSpan_pair_iff_exists_lineMap_eq]
  simp only [AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add, Prod.mk_sub_mk, Prod.smul_mk, Prod.mk_add_mk,
    Prod.mk.injEq, smul_eq_mul]
  constructor
  · intro h; exact ⟨x, by ring, by rw [h]; ring⟩
  · rintro ⟨t, h1, h2⟩; rw [← h1, ← h2]; ring

/-- Razlaga 1 (tabela meritev): pri y = 4x + 12 so vrednosti pri x = 0, 1, 2, 3 enake 12, 16, 20, 24.
trditev: MAT-OS-9/linearna-funkcija#tabela
besedilo: »| $0$ | $12$ | – | | $1$ | $16$ | $+4$ | | $2$ | $20$ | $+4$ | | $3$ | $24$ | $+4$ |« -/
theorem tabela : f 4 12 0 = 12 ∧ f 4 12 1 = 16 ∧ f 4 12 2 = 20 ∧ f 4 12 3 = 24 := by
  unfold f; norm_num

/-- Razlaga 1: v kozarcu je na začetku 12 mm in vsaka ura prinese 4 mm natanko tedaj, ko je višina po x urah 4x + 12.
trditev: MAT-OS-9/linearna-funkcija#visina-predpis
besedilo: »Vsaka ura prinese $4\,\mathrm{mm}$. Višina je torej $12\,\mathrm{mm}$, ki so bili v kozarcu že prej, in še $4\,\mathrm{mm}$ za vsako uro: $y = 4x + 12$.« -/
theorem visina_predpis (h : ℕ → ℝ) : (h 0 = 12 ∧ ∀ x, h (x + 1) = h x + 4) ↔ ∀ x : ℕ, h x = 4 * x + 12 := by
  constructor
  · rintro ⟨h0, hk⟩ x
    induction x with
    | zero => rw [h0]; norm_num
    | succ x ih => rw [hk, ih]; push_cast; ring
  · intro hx
    refine ⟨by rw [hx]; norm_num, fun x => ?_⟩
    rw [hx, hx]; push_cast; ring

/-- Razlaga 3: predpis y = kx + n imajo natanko funkcije z začetno vrednostjo n, pri katerih je sprememba y vedno
k-kratnik spremembe x.
trditev: MAT-OS-9/linearna-funkcija#predpis
besedilo: »$$y = kx + n,$$«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem predpis (g : ℝ → ℝ) (k n : ℝ) :
    (∀ x, g x = k * x + n) ↔ (g 0 = n ∧ ∀ x₁ x₂, g x₂ - g x₁ = k * (x₂ - x₁)) := by
  constructor
  · intro h; exact ⟨by rw [h]; ring, fun a b => by rw [h, h]; ring⟩
  · rintro ⟨h0, h⟩ x; have := h 0 x; rw [h0] at this; linarith

/-- Razlaga 3: vsi pari (x, y) z y = kx + n sestavljajo natanko premico skozi (0, n) in (1, k + n); pri dežemeru
(4x + 12, torej k = 4 in n = 12) je to premica skozi izmerjeni točki (0, 12) in (1, 16), na njej sta tudi (2, 20), (3, 24).
trditev: MAT-OS-9/linearna-funkcija#pari-na-premici
besedilo: »Pišemo tudi $f(x) = kx + n$. Pri dežemeru je $k = 4$ in $n = 12$. Če vse pare $(x, y)$ narišemo v koordinatni sistem, ležijo na **premici**.« -/
theorem pari_na_premici (k n : ℝ) :
    {T : ℝ × ℝ | T.2 = k * T.1 + n} = (line[ℝ, ((0:ℝ), n), ((1:ℝ), k + n)] : Set (ℝ × ℝ)) ∧
    ((∀ x, f k n x = 4 * x + 12) ↔ k = 4 ∧ n = 12) ∧
    graf 4 12 = (line[ℝ, ((0:ℝ), (12:ℝ)), ((1:ℝ), (16:ℝ))] : Set (ℝ × ℝ)) ∧
    ((2:ℝ), (20:ℝ)) ∈ graf 4 12 ∧ ((3:ℝ), (24:ℝ)) ∈ graf 4 12 := by
  refine ⟨graf_line k n, ⟨fun h => ?_, ?_⟩, ?_, ?_, ?_⟩
  · have h0 := h 0; have h1 := h 1; unfold f at h0 h1; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩ x; rfl
  · have := graf_line 4 12; norm_num at this; exact this
  · rw [na_grafu]; norm_num
  · rw [na_grafu]; norm_num

/-- Razlaga 1, Hitro preveri: po 2 urah je 4 · 2 + 12 = 20.
trditev: MAT-OS-9/linearna-funkcija#po-dveh-urah
besedilo: »(Odgovor: $4 \cdot 2 + 12 = 20$, kot v tabeli.)« -/
theorem po_dveh_urah : f 4 12 2 = 20 := by
  calc f 4 12 2 = 4 * 2 + 12 := rfl
    _ = 20 := by norm_num

/-- Razlaga 3, Premisli 1: po 6 urah je 4 · 6 + 12 = 36.
trditev: MAT-OS-9/linearna-funkcija#po-sestih-urah
besedilo: »$y = 4 \cdot 6 + 12 = 36$« -/
theorem po_sestih_urah : f 4 12 6 = 36 := by
  calc f 4 12 6 = 4 * 6 + 12 := rfl
    _ = 36 := by norm_num

/-- Razlaga 3 in 4, Pogoste napake, Primer 1: k in n sta s predpisom natanko določena — k·x + n = a·x + b za
vsak x natanko tedaj, ko je k = a in n = b (»k je število ob x, n samostojno število«).
trditev: MAT-OS-9/linearna-funkcija#koeficienta
besedilo: »$y = kx + n$: $k$ je število ob $x$, $n$ je samostojno število.« -/
theorem koeficienta (k n a b : ℝ) : (∀ x, f k n x = f a b x) ↔ (k = a ∧ n = b) := by
  constructor
  · intro h
    have h0 := h 0
    have h1 := h 1
    unfold f at h0 h1
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩ x
    rfl

/-- Razlaga 3, Hitro preveri: pri y = 5x − 2 je k = 5 in n = −2.
trditev: MAT-OS-9/linearna-funkcija#kn-5x-minus-2
besedilo: »(Odgovor: $k = 5$, $n = -2$.)« -/
theorem kn_5x_minus_2 : (∀ x, f 5 (-2) x = 5 * x - 2) ∧ (∀ k n, (∀ x, f k n x = 5 * x - 2) → k = 5 ∧ n = -2) := by
  refine ⟨fun x => by unfold f; ring, fun k n h => (koeficienta k n 5 (-2)).1 fun x => ?_⟩
  rw [h x]; unfold f; ring
/-- Predpostavke trditve `kn_5x_minus_2` se dajo izpolniti. -/
example := kn_5x_minus_2.2 5 (-2) kn_5x_minus_2.1

/-- Razlaga 4: f(0) = k · 0 + n = n (začetna vrednost).
trditev: MAT-OS-9/linearna-funkcija#zacetna-vrednost
besedilo: »Vstavimo $x = 0$: $y = k \cdot 0 + n = n$.« -/
theorem zacetna_vrednost (k n : ℝ) : f k n 0 = n := by
  calc f k n 0 = k * 0 + n := rfl
    _ = n := by ring

/-- Razlaga 4, Preveri se 3: graf seka os y natanko v točki (0, n): točka (0, y) je na grafu natanko tedaj,
ko je y = n.
trditev: MAT-OS-9/linearna-funkcija#os-y
besedilo: »Premica seka os $y$ v točki $(0, n)$.« -/
theorem os_y (k n y : ℝ) : y = f k n 0 ↔ y = n := by
  rw [zacetna_vrednost]

/-- Razlaga 4: pri y = 2x − 5 je začetna vrednost −5 (presečišče (0, −5) je pod osjo x); pri y = −3x + 7 je 7.
trditev: MAT-OS-9/linearna-funkcija#zacetne-primeri
besedilo: »Pri $y = 2x - 5$ je $n = -5$, premica seka os $y$ v točki $(0, -5)$, pod osjo $x$.« -/
theorem zacetne_primeri : f 2 (-5) 0 = -5 ∧ (-5 : ℝ) < 0 ∧ f (-3) 7 0 = 7 := by
  unfold f; norm_num

/-- Razlaga 4, Hitro preveri: predpis −3x + 7 ima le n = 7 (in k = −3), vrednost pri x = 0 je 7.
trditev: MAT-OS-9/linearna-funkcija#zacetna-hitro
besedilo: »vrednost funkcije $y = -3x + 7$? (Odgovor: $7$.)« -/
theorem zacetna_hitro (k n : ℝ) :
    ((∀ x, f k n x = -3 * x + 7) ↔ k = -3 ∧ n = 7) ∧ f (-3) 7 0 = 7 := by
  exact ⟨koeficienta k n (-3) 7, by unfold f; norm_num⟩

/-- Razlaga 5, Povzetek: k pove, za koliko se spremeni y, ko se x poveča za 1: f(x + 1) − f(x) = k.
trditev: MAT-OS-9/linearna-funkcija#sprememba-na-enoto
besedilo: »Število $k$ pove, **za koliko se spremeni $y$, ko se $x$ poveča za $1$**.« -/
theorem sprememba_na_enoto (k n x : ℝ) : f k n (x + 1) - f k n x = k := by
  unfold f; ring

/-- Razlaga 5: pri k > 0 funkcija narašča (in obratno: narašča le pri k > 0).
trditev: MAT-OS-9/linearna-funkcija#narasca
besedilo: »Če je $k > 0$, funkcija **narašča**« -/
theorem narasca (k n : ℝ) : StrictMono (f k n) ↔ 0 < k := by
  constructor
  · intro h
    have := h (show (0 : ℝ) < 1 by norm_num)
    unfold f at this
    linarith
  · intro hk a b hab
    unfold f
    nlinarith

/-- Razlaga 5: pri k < 0 funkcija pada (in obratno: pada le pri k < 0).
trditev: MAT-OS-9/linearna-funkcija#pada
besedilo: »Če je $k < 0$, funkcija **pada**.« -/
theorem pada (k n : ℝ) : StrictAnti (f k n) ↔ k < 0 := by
  constructor
  · intro h
    have := h (show (0 : ℝ) < 1 by norm_num)
    unfold f at this
    linarith
  · intro hk a b hab
    unfold f
    nlinarith

/-- Razlaga 5: pri k = 0 je y = n pri vsakem x (konstantna funkcija, vodoravna premica); in obratno.
trditev: MAT-OS-9/linearna-funkcija#konstantna
besedilo: »Če je $k = 0$, je $y = n$ pri vsakem $x$: funkcija je **konstantna**« -/
theorem konstantna (k n : ℝ) : (∀ x, f k n x = n) ↔ k = 0 := by
  constructor
  · intro h
    have := h 1
    unfold f at this
    linarith
  · rintro rfl x
    unfold f; ring

/-- Razlaga 5, Hitro preveri: y = −0,5x + 3 pada, ker je k < 0.
trditev: MAT-OS-9/linearna-funkcija#pada-primer
besedilo: »(Odgovor: pada, ker je $k < 0$.)« -/
theorem pada_primer : StrictAnti (f (-1 / 2) 3) := (pada _ _).2 (by norm_num)

/-- Razlaga 5 (sneg, ki se tali za 2 cm na uro, k = −2): funkcija pada.
trditev: MAT-OS-9/linearna-funkcija#sneg-pada
besedilo: »funkcija **pada**. Sneg, ki se tali za $2\,\mathrm{cm}$ na uro, ima $k = -2$.« -/
theorem sneg_pada (n : ℝ) : StrictAnti (f (-2) n) := (pada _ _).2 (by norm_num)

/-- Razlaga 5, Pogoste napake (model strmine): sprememba y je |f x₂ − f x₁| = |k| · |x₂ − x₁|.
trditev: MAT-OS-9/linearna-funkcija#strmina
besedilo: »ko se $x$ poveča za neko število, se $y$ spremeni za $k$-kratnik tega števila.« -/
theorem strmina (k n x₁ x₂ : ℝ) : |f k n x₂ - f k n x₁| = |k| * |x₂ - x₁| := by
  unfold f
  rw [show k * x₂ + n - (k * x₁ + n) = k * (x₂ - x₁) by ring, abs_mul]

/-- Razlaga 5, Pogoste napake: večji |k| pomeni bolj strmo premico — pri |k₁| < |k₂| in x₁ ≠ x₂ je sprememba
y pri prvi premici manjša.
trditev: MAT-OS-9/linearna-funkcija#bolj-strma
besedilo: »Večja kot je absolutna vrednost $|k|$, bolj strma je premica.« -/
theorem bolj_strma (k₁ n₁ k₂ n₂ x₁ x₂ : ℝ) (hk : |k₁| < |k₂|) (hx : x₁ ≠ x₂) :
    |f k₁ n₁ x₂ - f k₁ n₁ x₁| < |f k₂ n₂ x₂ - f k₂ n₂ x₁| := by
  rw [strmina, strmina]
  have : 0 < |x₂ - x₁| := abs_pos.mpr (sub_ne_zero.mpr hx.symm)
  exact mul_lt_mul_of_pos_right hk this

/-- Predpostavke `bolj_strma` se dajo izpolniti (naliv k = 10 proti pršenju k = 1; Pogoste napake: k = −4
proti k = 2). -/
example := bolj_strma 2 0 (-4) 0 0 1 (by norm_num) (by norm_num)

/-- Pogoste napake: premica s k = −4 je bolj strma od premice s k = 2 (|2| < |−4|), a pada.
trditev: MAT-OS-9/linearna-funkcija#minus4-proti-2
besedilo: »Premica s $k = -4$ je bolj strma od premice s $k = 2$, a pada.« -/
theorem minus4_proti_2 (n : ℝ) : |(2 : ℝ)| < |(-4 : ℝ)| ∧ StrictAnti (f (-4) n) :=
  ⟨by norm_num, (pada _ _).2 (by norm_num)⟩

/-- Razlaga 6: če sta A(x₁, y₁) in B(x₂, y₂) z x₂ ≠ x₁ na premici y = kx + n, je k = (y₂ − y₁)/(x₂ − x₁).
trditev: MAT-OS-9/linearna-funkcija#k-tocki-na-premici
besedilo: »Za točki $A(x_1, y_1)$ in $B(x_2, y_2)$ na premici, kjer je $x_2 \ne x_1$, velja spodnja formula.« -/
theorem k_tocki_na_premici (k n : ℝ) (A B : ℝ × ℝ) (hA : A ∈ graf k n) (hB : B ∈ graf k n) (h : B.1 ≠ A.1) :
    k = (B.2 - A.2) / (B.1 - A.1) := by
  have hA' : A.2 = k * A.1 + n := hA
  have hB' : B.2 = k * B.1 + n := hB
  rw [eq_div_iff (sub_ne_zero.2 h), hA', hB']; ring
/-- Predpostavke trditve `k_tocki_na_premici` se dajo izpolniti (točki (1, 16) in (3, 24) na y = 4x + 12). -/
example := k_tocki_na_premici 4 12 (1, 16) (3, 24) ((na_grafu _ _ _ _).2 (by norm_num))
  ((na_grafu _ _ _ _).2 (by norm_num)) (by norm_num)

/-- Razlaga 6: skozi točki (x₁, y₁) in (x₂, y₂) z x₂ ≠ x₁ gre premica s smernim koeficientom k natanko tedaj, ko je
k = (y₂ − y₁)/(x₂ − x₁).
trditev: MAT-OS-9/linearna-funkcija#k-formula
besedilo: »$$k = \frac{y_2 - y_1}{x_2 - x_1}.$$« -/
theorem k_formula (k x₁ y₁ x₂ y₂ : ℝ) (hx : x₂ ≠ x₁) :
    (∃ n, (x₁, y₁) ∈ graf k n ∧ (x₂, y₂) ∈ graf k n) ↔ k = (y₂ - y₁) / (x₂ - x₁) := by
  rw [eq_div_iff (sub_ne_zero.2 hx)]
  simp only [na_grafu]
  constructor
  · rintro ⟨n, h1, h2⟩; rw [h1, h2]; ring
  · intro h; exact ⟨y₁ - k * x₁, by ring, by linarith⟩
/-- Predpostavka trditve `k_formula` se da izpolniti (točki (0, 12) in (2, 20)). -/
example := k_formula 4 0 12 2 20 (by norm_num)

/-- Bolj natančno: razmerje sprememb je pri vsakem paru točk na isti premici enako.
trditev: MAT-OS-9/linearna-funkcija#razmerje-enako
besedilo: »je razmerje $\dfrac{y_2 - y_1}{x_2 - x_1}$ pri vsakem paru točk na premici enako« -/
theorem razmerje_enako (k n x₁ x₂ x₃ x₄ : ℝ) (h₁ : x₂ ≠ x₁) (h₂ : x₄ ≠ x₃) :
    (f k n x₂ - f k n x₁) / (x₂ - x₁) = (f k n x₄ - f k n x₃) / (x₄ - x₃) := by
  rw [div_eq_div_iff (sub_ne_zero.2 h₁) (sub_ne_zero.2 h₂)]; unfold f; ring
/-- Predpostavki trditve `razmerje_enako` se dasta izpolniti (y = 4x + 12, para 0, 2 in 1, 3). -/
example := razmerje_enako 4 12 0 2 1 3 (by norm_num) (by norm_num)

/-- Bolj natančno: točki (x₁, y₁) in (x₂, y₂) sta na premici skozi (0, n) in (1, k + n) natanko tedaj, ko je
y₁ = kx₁ + n in y₂ = kx₂ + n.
trditev: MAT-OS-9/linearna-funkcija#tocki-na-grafu
besedilo: »$$y_1 = kx_1 + n, \qquad y_2 = kx_2 + n.$$« -/
theorem tocki_na_grafu (k n x₁ y₁ x₂ y₂ : ℝ) :
    ((x₁, y₁) ∈ line[ℝ, ((0:ℝ), n), ((1:ℝ), k + n)] ∧ (x₂, y₂) ∈ line[ℝ, ((0:ℝ), n), ((1:ℝ), k + n)]) ↔
      (y₁ = k * x₁ + n ∧ y₂ = k * x₂ + n) := by
  rw [← SetLike.mem_coe, ← SetLike.mem_coe, ← graf_line, na_grafu, na_grafu]

/-- Bolj natančno: ko enakosti odštejemo, se n izniči: y₂ − y₁ = kx₂ − kx₁ = k(x₂ − x₁).
trditev: MAT-OS-9/linearna-funkcija#razlika-enacb
besedilo: »$$y_2 - y_1 = kx_2 - kx_1 = k(x_2 - x_1).$$« -/
theorem razlika_enacb (k n x₁ y₁ x₂ y₂ : ℝ) (h₁ : y₁ = k * x₁ + n) (h₂ : y₂ = k * x₂ + n) :
    y₂ - y₁ = k * x₂ - k * x₁ ∧ k * x₂ - k * x₁ = k * (x₂ - x₁) := ⟨by rw [h₁, h₂]; ring, by ring⟩
/-- Predpostavki trditve `razlika_enacb` se dasta izpolniti (točki (1, 16) in (3, 24) na y = 4x + 12). -/
example := razlika_enacb 4 12 1 16 3 24 (by norm_num) (by norm_num)

/-- Bolj natančno: ker je x₂ − x₁ ≠ 0, smemo deliti: y₂ − y₁ = k(x₂ − x₁) velja natanko tedaj, ko je
(y₂ − y₁)/(x₂ − x₁) = k.
trditev: MAT-OS-9/linearna-funkcija#deljenje-razlike
besedilo: »Če delimo z $x_2 - x_1 \ne 0$, dobimo  $$\frac{y_2 - y_1}{x_2 - x_1} = k.$$« -/
theorem deljenje_razlike (k x₁ y₁ x₂ y₂ : ℝ) (h : x₂ - x₁ ≠ 0) :
    y₂ - y₁ = k * (x₂ - x₁) ↔ (y₂ - y₁) / (x₂ - x₁) = k := (div_eq_iff h).symm
/-- Predpostavka trditve `deljenje_razlike` se da izpolniti (točki (1, 16) in (3, 24)). -/
example := deljenje_razlike 4 1 16 3 24 (by norm_num)

/-- Bolj natančno, enote: če je x merjen v enoti e_x in y v enoti e_y (neničelni), ima količinski predpis Y = K·X + N
pri številskem y = kx + n natanko K = k·(e_y/e_x) in N = n·e_y: enota k je enota y, deljena z enoto x, enota n pa je enota
y. Pri dežemeru je K = 4 mm/h, pri ohlajanju K = −6 °C/km.
trditev: MAT-OS-9/linearna-funkcija#enota-k
besedilo: »ima $k$ tudi enoto: enoto $y$ deljeno z enoto $x$. Pri dežemeru je $k = 4\,\mathrm{mm/h}$, pri ohlajanju zraka $k = -6\,^\circ\mathrm{C/km}$. Enota $n$ je enaka enoti $y$.« -/
theorem enota_k (ex ey : ℝ) (hx : ex ≠ 0) :
    (∀ K N k n : ℝ, (∀ x, K * (x * ex) + N = f k n x * ey) ↔ (K = k * (ey / ex) ∧ N = n * ey)) ∧
    (∀ K N : ℝ, (∀ x, K * (x * ex) + N = f 4 12 x * ey) → K = 4 * (ey / ex)) ∧
    (∀ K N : ℝ, (∀ x, K * (x * ex) + N = f (-6) 18 x * ey) → K = -6 * (ey / ex)) := by
  have H : ∀ K N k n : ℝ, (∀ x, K * (x * ex) + N = f k n x * ey) ↔ (K = k * (ey / ex) ∧ N = n * ey) := by
    intro K N k n
    unfold f
    constructor
    · intro h
      have h0 := h 0
      have h1 := h 1
      have hN : N = n * ey := by linarith
      refine ⟨?_, hN⟩
      rw [mul_div_assoc', eq_div_iff hx]; linarith
    · rintro ⟨rfl, rfl⟩ x; field_simp
  exact ⟨H, fun K N h => ((H K N 4 12).1 h).1, fun K N h => ((H K N (-6) 18).1 h).1⟩
/-- Predpostavke trditve `enota_k` se dajo izpolniti (ura = 3600 s, mm = 1/1000 m; km = 1000 m, °C = 1). -/
example := And.intro ((enota_k 3600 (1 / 1000) (by norm_num)).2.1 (4 * (1 / 1000 / 3600)) (12 * (1 / 1000))
  (fun x => by unfold f; ring)) ((enota_k 1000 1 (by norm_num)).2.2 (-6 * (1 / 1000)) 18 (fun x => by unfold f; ring))

/-- Razlaga 6 in Bolj natančno: za točki (x₁, y₁), (x₂, y₂) na premici y = kx + n z x₂ ≠ x₁ je
(y₂ − y₁)/(x₂ − x₁) = k, po korakih: y₂ − y₁ = kx₂ − kx₁ = k(x₂ − x₁), nato delimo z x₂ − x₁.
trditev: MAT-OS-9/linearna-funkcija#k-iz-dveh-tock
besedilo: »$$\frac{y_2 - y_1}{x_2 - x_1} = k.$$« -/
theorem k_iz_dveh_tock (k n x₁ y₁ x₂ y₂ : ℝ) (hx : x₂ ≠ x₁) (h₁ : y₁ = f k n x₁) (h₂ : y₂ = f k n x₂) :
    (y₂ - y₁) / (x₂ - x₁) = k := by
  have hd : x₂ - x₁ ≠ 0 := sub_ne_zero.mpr hx
  unfold f at h₁ h₂
  calc (y₂ - y₁) / (x₂ - x₁) = (k * x₂ - k * x₁) / (x₂ - x₁) := by rw [h₁, h₂]; ring_nf
    _ = k * (x₂ - x₁) / (x₂ - x₁) := by ring_nf
    _ = k := by field_simp

/-- Predpostavke `k_iz_dveh_tock` se dajo izpolniti (točki (1, 16) in (3, 24) na y = 4x + 12). -/
example := k_iz_dveh_tock 4 12 1 16 3 24 (by norm_num) (by unfold f; norm_num) (by unfold f; norm_num)

/-- Razlaga 6: iz meritev (1, 16) in (3, 24) je k = (24 − 16)/(3 − 1) = 8/2 = 4.
trditev: MAT-OS-9/linearna-funkcija#k-dezemer
besedilo: »Iz meritev $(1, 16)$ in $(3, 24)$ dobimo $k = \dfrac{24 - 16}{3 - 1} = \dfrac{8}{2} = 4$« -/
theorem k_dezemer : ((24 : ℝ) - 16) / (3 - 1) = 4 := by
  calc ((24 : ℝ) - 16) / (3 - 1) = 8 / 2 := by norm_num
    _ = 4 := by norm_num

/-- Razlaga 6, Hitro preveri: premica skozi (0, 12) in (2, 20) ima k = 8/2 = 4.
trditev: MAT-OS-9/linearna-funkcija#k-hitro
besedilo: »(Odgovor: $\dfrac{8}{2} = 4$.)« -/
theorem k_hitro : ((20 : ℝ) - 12) / (2 - 0) = 4 := by
  calc ((20 : ℝ) - 12) / (2 - 0) = 8 / 2 := by norm_num
    _ = 4 := by norm_num

/-- Razlaga 7, Povzetek: pri n = 0 je y = kx in premica gre skozi izhodišče (0, 0).
trditev: MAT-OS-9/linearna-funkcija#premo-sorazmerje
besedilo: »Takrat je $y = kx$. To je premo sorazmerje, ki ga že poznaš: premica gre skozi izhodišče $(0, 0)$.« -/
theorem premo_sorazmerje (k x : ℝ) : f k 0 x = k * x ∧ f k 0 0 = 0 := by
  unfold f; constructor <;> ring

/-- Razlaga 7, Premisli 2: nova premica y = 4x ima enak k, na vsakem x je za 12 nižje od y = 4x + 12, in gre
skozi izhodišče.
trditev: MAT-OS-9/linearna-funkcija#prazen-kozarec
besedilo: »le za $12$ enot nižje, in gre skozi izhodišče« -/
theorem prazen_kozarec (x : ℝ) : f 4 12 x - f 4 0 x = 12 ∧ f 4 0 0 = 0 := by
  unfold f; constructor <;> ring

/-! ## Rešeni primeri -/

/-- Primer 1: pri y = 2x + 3 je k = 2, n = 3: f 2 3 je ta predpis in vsak k, n z istim predpisom je k = 2, n = 3.
trditev: MAT-OS-9/linearna-funkcija#primer1-kn
besedilo: »Število ob $x$ je $k = 2$, samostojno število je $n = 3$.« -/
theorem primer1_kn : (∀ x, f 2 3 x = 2 * x + 3) ∧ (∀ k n, (∀ x, f k n x = 2 * x + 3) → k = 2 ∧ n = 3) := by
  refine ⟨fun x => by unfold f; ring, fun k n h => (koeficienta k n 2 3).1 fun x => ?_⟩
  rw [h x]; unfold f; ring
/-- Predpostavke trditve `primer1_kn` se dajo izpolniti. -/
example := primer1_kn.2 2 3 primer1_kn.1

/-- Primer 1, korak 2: vrednost pri x = 0 je 2 · 0 + 3 = 3, in to je ravno n (pri vsaki linearni funkciji).
trditev: MAT-OS-9/linearna-funkcija#primer1-korak2
besedilo: »Pri $x = 0$: $y = 2 \cdot 0 + 3 = 3$. To je ravno $n$, kot mora biti.« -/
theorem primer1_korak2 : f 2 3 0 = 2 * 0 + 3 ∧ (2:ℝ) * 0 + 3 = 3 ∧ ∀ k n, f k n 0 = n :=
  ⟨rfl, by norm_num, zacetna_vrednost⟩

/-- Primer 1, korak 3: vrednost pri x = 1 je 2 · 1 + 3 = 5.
trditev: MAT-OS-9/linearna-funkcija#primer1-korak3
besedilo: »Pri $x = 1$: $y = 2 \cdot 1 + 3 = 5$.« -/
theorem primer1_korak3 : f 2 3 1 = 2 * 1 + 3 ∧ f 2 3 1 = 5 := by unfold f; norm_num

/-- Primer 1, korak 4: vrednost pri x = 4 je 2 · 4 + 3 = 8 + 3 = 11.
trditev: MAT-OS-9/linearna-funkcija#primer1-korak4
besedilo: »Pri $x = 4$: $y = 2 \cdot 4 + 3 = 8 + 3 = 11$.« -/
theorem primer1_korak4 : f 2 3 4 = 2 * 4 + 3 ∧ (2:ℝ) * 4 + 3 = 8 + 3 ∧ f 2 3 4 = 11 := by unfold f; norm_num

/-- Primer 1: vrednosti: 2 · 0 + 3 = 3, 2 · 1 + 3 = 5,
2 · 4 + 3 = 8 + 3 = 11.
trditev: MAT-OS-9/linearna-funkcija#primer1
besedilo: »vrednosti so $3$, $5$ in $11$« -/
theorem primer1 : f 2 3 0 = 3 ∧ f 2 3 1 = 5 ∧ f 2 3 4 = 11 := by
  refine ⟨?_, ?_, ?_⟩
  · calc f 2 3 0 = 2 * 0 + 3 := rfl
      _ = 3 := by norm_num
  · calc f 2 3 1 = 2 * 1 + 3 := rfl
      _ = 5 := by norm_num
  · calc f 2 3 4 = 2 * 4 + 3 := rfl
      _ = 8 + 3 := by norm_num
      _ = 11 := by norm_num

/-- Primer 1, preizkus s k: ko se x poveča z 0 na 1, se y poveča s 3 na 5, torej za 2 = k.
trditev: MAT-OS-9/linearna-funkcija#primer1-preizkus
besedilo: »ko se $x$ poveča z $0$ na $1$, se $y$ poveča s $3$ na $5$, torej za $2 = k$.« -/
theorem primer1_preizkus : f 2 3 1 - f 2 3 0 = 2 := by
  unfold f; norm_num

/-- Primer 2, obrazec: pri y = kx + n je n vrednost pri x = 0, k pa sprememba y, ko se x poveča za 1.
trditev: MAT-OS-9/linearna-funkcija#primer2-obrazec
besedilo: »$y = kx + n$, kjer je $n$ vrednost pri $x = 0$, $k$ pa sprememba $y$ na $1\,\mathrm{km}$.« -/
theorem primer2_obrazec (k n x : ℝ) : f k n x = k * x + n ∧ n = f k n 0 ∧ k = f k n (x + 1) - f k n x :=
  ⟨rfl, (zacetna_vrednost k n).symm, (sprememba_na_enoto k n x).symm⟩

/-- Primer 2, korak 1: na dnu doline (x = 0) je 18 °C natanko tedaj, ko je n = 18.
trditev: MAT-OS-9/linearna-funkcija#primer2-n
besedilo: »Pri $x = 0$ smo na dnu doline, zato je $n = 18$.« -/
theorem primer2_n (k n : ℝ) : f k n 0 = 18 ↔ n = 18 := by rw [zacetna_vrednost]

/-- Primer 2, korak 2: na vsak kilometer je 6 °C manj natanko tedaj, ko je k = −6; temperatura pada natanko pri k < 0.
trditev: MAT-OS-9/linearna-funkcija#primer2-k
besedilo: »Na vsak kilometer je $6\,^\circ\mathrm{C}$ manj. Temperatura pada, zato je $k$ negativen: $k = -6$.« -/
theorem primer2_k (k n : ℝ) :
    ((∀ x, f k n (x + 1) = f k n x - 6) ↔ k = -6) ∧ (StrictAnti (f k n) ↔ k < 0) := by
  refine ⟨⟨fun h => ?_, ?_⟩, pada k n⟩
  · have := h 0; have := sprememba_na_enoto k n 0; linarith
  · rintro rfl x; have := sprememba_na_enoto (-6) n x; linarith

/-- Primer 2, korak 3: podatkoma (18 °C na dnu, na vsak kilometer 6 °C manj) ustreza natanko predpis y = −6x + 18.
trditev: MAT-OS-9/linearna-funkcija#primer2-predpis
besedilo: »Predpis: $y = -6x + 18$.« -/
theorem primer2_predpis (k n : ℝ) :
    (f k n 0 = 18 ∧ ∀ x, f k n (x + 1) = f k n x - 6) ↔ ∀ x, f k n x = -6 * x + 18 := by
  rw [primer2_n, (primer2_k k n).1]
  exact ⟨fun h => (koeficienta k n (-6) 18).2 ⟨h.2, h.1⟩, fun h => ((koeficienta k n (-6) 18).1 h).symm⟩

/-- Primer 2 (temperatura): y = −6x + 18; na vrhu 2,5 km: −6 · 2,5 + 18 = −15 + 18 = 3.
trditev: MAT-OS-9/linearna-funkcija#primer2
besedilo: »Vrh: $y = -6 \cdot 2{,}5 + 18 = -15 + 18 = 3$.« -/
theorem primer2 : f (-6) 18 (5 / 2) = 3 := by
  calc f (-6) 18 (5 / 2) = -6 * (5 / 2) + 18 := rfl
    _ = -15 + 18 := by norm_num
    _ = 3 := by norm_num

/-- Primer 3, obrazec: premica y = kx + n gre skozi točki (x₁, y₁), (x₂, y₂) z x₂ ≠ x₁ natanko tedaj, ko je
k = (y₂ − y₁)/(x₂ − x₁) in n dobimo z vstavitvijo prve točke: y₁ = kx₁ + n.
trditev: MAT-OS-9/linearna-funkcija#primer3-obrazec
besedilo: »$k = \dfrac{y_2 - y_1}{x_2 - x_1}$, nato v $y = kx + n$ vstavimo eno izmerjeno točko in izračunamo $n$.« -/
theorem primer3_obrazec (k n x₁ y₁ x₂ y₂ : ℝ) (hx : x₂ ≠ x₁) :
    (y₁ = f k n x₁ ∧ y₂ = f k n x₂) ↔ (k = (y₂ - y₁) / (x₂ - x₁) ∧ n = y₁ - k * x₁) := by
  rw [eq_div_iff (sub_ne_zero.2 hx)]
  unfold f
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨by rw [h1, h2]; ring, by linarith⟩
  · rintro ⟨h1, h2⟩; exact ⟨by linarith, by linarith⟩
/-- Predpostavka trditve `primer3_obrazec` se da izpolniti (točki (2, 9) in (5, 18)). -/
example := primer3_obrazec 3 3 2 9 5 18 (by norm_num)

/-- Primer 3, korak 1: ob uri u je x = u − 6, zato je 8.00 pri x = 2 in 11.00 pri x = 5; »ob 8.00 je 9 cm, ob 11.00 pa
18 cm« pomeni natanko, da sta (2, 9) in (5, 18) na grafu.
trditev: MAT-OS-9/linearna-funkcija#primer3-tocki
besedilo: »Čas štejemo od 6.00, zato je 8.00 pri $x = 2$ in 11.00 pri $x = 5$. Imamo točki $(2, 9)$ in $(5, 18)$.« -/
theorem primer3_tocki (k n : ℝ) : (8:ℝ) - 6 = 2 ∧ (11:ℝ) - 6 = 5 ∧
    ((f k n (8 - 6) = 9 ∧ f k n (11 - 6) = 18) ↔ ((2, 9) ∈ graf k n ∧ (5, 18) ∈ graf k n)) := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [na_grafu, na_grafu, show (8:ℝ) - 6 = 2 by norm_num, show (11:ℝ) - 6 = 5 by norm_num]
  exact and_congr eq_comm eq_comm

/-- Primer 3 (sneg), korak 2: k = (18 − 9)/(5 − 2) = 9/3 = 3.
trditev: MAT-OS-9/linearna-funkcija#primer3-k
besedilo: »$k = \dfrac{18 - 9}{5 - 2} = \dfrac{9}{3} = 3$« -/
theorem primer3_k : ((18 : ℝ) - 9) / (5 - 2) = 3 := by
  calc ((18 : ℝ) - 9) / (5 - 2) = 9 / 3 := by norm_num
    _ = 3 := by norm_num

/-- Primer 3, korak 3: predpis skozi obe točki je oblike y = 3x + n.
trditev: MAT-OS-9/linearna-funkcija#primer3-oblika
besedilo: »Predpis je $y = 3x + n$.« -/
theorem primer3_oblika (k n : ℝ) (h₁ : (2, 9) ∈ graf k n) (h₂ : (5, 18) ∈ graf k n) :
    ∀ x, f k n x = 3 * x + n := by
  rw [na_grafu] at h₁ h₂
  have hk : k = 3 := by linarith
  intro x; rw [hk]; rfl
/-- Predpostavki trditve `primer3_oblika` se dasta izpolniti (y = 3x + 3). -/
example := primer3_oblika 3 3 ((na_grafu _ _ _ _).2 (by norm_num)) ((na_grafu _ _ _ _).2 (by norm_num))

/-- Primer 3, Premisli: 9 = 3 · 2 + n natanko pri n = 9 − 6 = 3.
trditev: MAT-OS-9/linearna-funkcija#primer3-n
besedilo: »Iz enačbe $9 = 3 \cdot 2 + n$ dobimo $n = 9 - 6 = 3$.« -/
theorem primer3_n (n : ℝ) : 9 = 3 * 2 + n ↔ n = 3 := by
  calc 9 = 3 * 2 + n ↔ n = 9 - 6 := by constructor <;> intro h <;> linarith
    _ ↔ n = 3 := by norm_num

/-- Primer 3, Premisli, preizkus: 3 · 5 + 3 = 18.
trditev: MAT-OS-9/linearna-funkcija#primer3-preizkus
besedilo: »Preizkus: $3 \cdot 5 + 3 = 18$, se ujema.« -/
theorem primer3_preizkus : f 3 3 5 = 18 := by
  calc f 3 3 5 = 3 * 5 + 3 := rfl
    _ = 18 := by norm_num

/-- Primer 3: y = 3x + 3 je edina linearna funkcija skozi točki (2, 9) in (5, 18) (ob 6.00 je bilo 3 cm).
trditev: MAT-OS-9/linearna-funkcija#primer3-enolicno
besedilo: »Predpis je $y = 3x + 3$: ob 6.00 so bili na tleh $3\,\mathrm{cm}$ snega.« -/
theorem primer3_enolicno (k n : ℝ) : (f k n 2 = 9 ∧ f k n 5 = 18) ↔ (k = 3 ∧ n = 3) := by
  unfold f
  constructor
  · rintro ⟨h1, h2⟩
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩
    norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake: pri y = 5x + 1 je k = 5 in n = 1 (vstavimo x = 0, ostane 1).
trditev: MAT-OS-9/linearna-funkcija#napaka-zamenjana
besedilo: »Popravek: vstavi $x = 0$; kar ostane, je $n = 1$.« -/
theorem napaka_zamenjana : (∀ k n, (∀ x, f k n x = 5 * x + 1) → k = 5 ∧ n = 1) ∧ f 5 1 0 = 1 := by
  refine ⟨fun k n h => (koeficienta k n 5 1).1 fun x => ?_, by unfold f; norm_num⟩
  rw [h x]; unfold f; ring
/-- Predpostavke trditve `napaka_zamenjana` se dajo izpolniti. -/
example := napaka_zamenjana.1 5 1 (fun _ => rfl)

/-- Pogoste napake: y = 4 − 3x je y = −3x + 4, torej k = −3 in n = 4; pri y = 2x − 5 je n = −5.
trditev: MAT-OS-9/linearna-funkcija#napaka-predznak
besedilo: »Pri $y = 4 - 3x$ je $k = -3$, ne $3$, pri $y = 2x - 5$ pa $n = -5$.« -/
theorem napaka_predznak :
    (∀ k n, (∀ x, f k n x = 4 - 3 * x) → k = -3 ∧ n = 4) ∧
    (∀ k n, (∀ x, f k n x = 2 * x - 5) → k = 2 ∧ n = -5) := by
  refine ⟨fun k n h => (koeficienta k n (-3) 4).1 fun x => ?_,
    fun k n h => (koeficienta k n 2 (-5)).1 fun x => ?_⟩
  · rw [h x]; unfold f; ring
  · rw [h x]; unfold f; ring
/-- Predpostavke trditve `napaka_predznak` se dajo izpolniti. -/
example := And.intro (napaka_predznak.1 (-3) 4 fun x => by unfold f; ring) (napaka_predznak.2 2 (-5) fun x => by unfold f; ring)

/-- Pogoste napake (nepopoln izračun): pri y = −5x + 18 in x = 1,6 je −5 · 1,6 = −8 (le kx), 18 − 5 = 13
(x = 1), pravilno pa −8 + 18 = 10.
trditev: MAT-OS-9/linearna-funkcija#napaka-izracun
besedilo: »Popravek: vedno izračunaj celoten $kx + n$: $-8 + 18 = 10$.« -/
theorem napaka_izracun : (-5 : ℝ) * (16 / 10) = -8 ∧ (18 : ℝ) - 5 = 13 ∧ f (-5) 18 (16 / 10) = 10 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  calc f (-5) 18 (16 / 10) = -5 * (16 / 10) + 18 := rfl
    _ = -8 + 18 := by norm_num
    _ = 10 := by norm_num

/-- Pogoste napake (razlika namesto k): voda v 3 minutah upade s 40 na 34 cm, razlika je −6,
k = −6/3 = −2; obrnjen kvocient bi dal 3/(−6) = −1/2.
trditev: MAT-OS-9/linearna-funkcija#napaka-razlika
besedilo: »Deliti moraš še s spremembo $x$: $k = \dfrac{-6}{3} = -2$.« -/
theorem napaka_razlika : (34 : ℝ) - 40 = -6 ∧ ((34 : ℝ) - 40) / 3 = -2 ∧ (3 : ℝ) / (34 - 40) = -1 / 2 := by
  norm_num

/-! ## Povzetek -/

/-- Povzetek: graf linearne funkcije s predpisom y = kx + n je premica.
trditev: MAT-OS-9/linearna-funkcija#povzetek-graf-premica
besedilo: »Linearna funkcija ima predpis $y = kx + n$, njen graf je premica.« -/
theorem povzetek_graf_premica (k n : ℝ) : (∀ x, f k n x = k * x + n) ∧ JePremica (graf k n) :=
  ⟨fun _ => rfl, (0, n), (1, k + n), fun h => zero_ne_one (congrArg Prod.fst h), graf_line k n⟩

/-- Povzetek o k: sprememba y pri povečanju x za 1 je k; funkcija narašča natanko pri k > 0, pada pri k < 0 in je
konstantna pri k = 0 (graf je vodoravna premica y = n); večji |k| pomeni večjo spremembo y pri isti spremembi x.
trditev: MAT-OS-9/linearna-funkcija#povzetek-k
besedilo: »$k$ je smerni koeficient: pove, za koliko se spremeni $y$, ko se $x$ poveča za $1$. Pri $k > 0$ funkcija narašča, pri $k < 0$ pada, pri $k = 0$ je konstantna (vodoravna premica). Večji $|k|$ pomeni bolj strmo premico.« -/
theorem povzetek_k (k n : ℝ) :
    (∀ x, f k n (x + 1) - f k n x = k) ∧ (StrictMono (f k n) ↔ k > 0) ∧ (StrictAnti (f k n) ↔ k < 0) ∧
    (graf k n = {T | T.2 = n} ↔ k = 0) ∧
    (∀ k₂ n₂ x₁ x₂ : ℝ, |k| < |k₂| → x₁ ≠ x₂ → |f k n x₂ - f k n x₁| < |f k₂ n₂ x₂ - f k₂ n₂ x₁|) := by
  refine ⟨sprememba_na_enoto k n, narasca k n, pada k n, ⟨fun h => ?_, ?_⟩,
    fun k₂ n₂ x₁ x₂ hk hx => bolj_strma k n k₂ n₂ x₁ x₂ hk hx⟩
  · have h1 : ((1:ℝ), k + n) ∈ graf k n := (na_grafu _ _ _ _).2 (by ring)
    rw [h] at h1
    have h2 : k + n = n := h1
    linarith
  · rintro rfl
    ext ⟨x, y⟩
    rw [na_grafu, zero_mul, zero_add]; rfl

/-- Predpostavki v trditvi `povzetek_k` se dasta izpolniti (k = 2 in −4, x od 0 do 1). -/
example := (povzetek_k 2 0).2.2.2.2 (-4) 0 0 1 (by norm_num) (by norm_num)

/-- Povzetek o n: n je vrednost pri x = 0; edina skupna točka grafa in osi y (x = 0) je (0, n).
trditev: MAT-OS-9/linearna-funkcija#povzetek-n
besedilo: »$n$ je začetna vrednost: $y$ pri $x = 0$; premica seka os $y$ v točki $(0, n)$.« -/
theorem povzetek_n (k n : ℝ) : f k n 0 = n ∧ graf k n ∩ {T | T.1 = 0} = {(0, n)} := by
  refine ⟨zacetna_vrednost k n, ?_⟩
  ext ⟨x, y⟩
  rw [Set.mem_inter_iff, na_grafu, Set.mem_singleton_iff, Prod.mk.injEq]
  constructor
  · rintro ⟨h, h0⟩; have h0' : x = 0 := h0; exact ⟨h0', by rw [h, h0']; ring⟩
  · rintro ⟨rfl, rfl⟩; exact ⟨by ring, rfl⟩

/-- Povzetek, iz dveh točk (x₂ ≠ x₁): k = (y₂ − y₁)/(x₂ − x₁), n pa da vstavitev ene točke, in vseeno je, katere:
y₁ − kx₁ = y₂ − kx₂.
trditev: MAT-OS-9/linearna-funkcija#povzetek-dve-tocki
besedilo: »Iz dveh točk: $k = \dfrac{y_2 - y_1}{x_2 - x_1}$, nato $n$ dobiš z vstavitvijo ene točke v predpis.« -/
theorem povzetek_dve_tocki (k n x₁ y₁ x₂ y₂ : ℝ) (hx : x₂ ≠ x₁) (h₁ : y₁ = f k n x₁) (h₂ : y₂ = f k n x₂) :
    k = (y₂ - y₁) / (x₂ - x₁) ∧ n = y₁ - k * x₁ ∧ n = y₂ - k * x₂ :=
  ⟨(k_iz_dveh_tock k n x₁ y₁ x₂ y₂ hx h₁ h₂).symm, by rw [h₁]; unfold f; ring, by rw [h₂]; unfold f; ring⟩
/-- Predpostavke trditve `povzetek_dve_tocki` se dajo izpolniti (točki (2, 9) in (5, 18), y = 3x + 3). -/
example := povzetek_dve_tocki 3 3 2 9 5 18 (by norm_num) (by unfold f; norm_num) (by unfold f; norm_num)

/-- Povzetek, n = 0: y = kx je premo sorazmerje (c-kratnik x da c-kratnik y); graf vsebuje (0, 0) natanko pri n = 0.
trditev: MAT-OS-9/linearna-funkcija#povzetek-n0
besedilo: »Pri $n = 0$ je $y = kx$ premo sorazmerje, premica gre skozi izhodišče.« -/
theorem povzetek_n0 (k : ℝ) : (∀ x, f k 0 x = k * x) ∧ (∀ c x, f k 0 (c * x) = c * f k 0 x) ∧
    ∀ n, (0, 0) ∈ graf k n ↔ n = 0 := by
  refine ⟨fun x => by unfold f; ring, fun c x => by unfold f; ring, fun n => ?_⟩
  rw [na_grafu]; constructor <;> intro h <;> linarith

/-! ## Drugače: Na sliki -/

/-- Na sliki (stopnica): iz (0, n) greš 1 v desno in k navpično do (1, k + n); pri k = 1/2 dvojna stopnica:
2 desno in 1 gor.
trditev: MAT-OS-9/linearna-funkcija#stopnica
besedilo: »iz točke $(0, n)$ greš $1$ v desno in nato za $k$ navpično (pri negativnem $k$ navzdol). Pri $k = 2$ je to $1$ desno in $2$ gor. Pri $k = \dfrac{1}{2}$ je lažje narediti dvojno stopnico: $2$ desno in $1$ gor.« -/
theorem stopnica (k n : ℝ) : f k n 1 = k + n ∧ f (1 / 2) n 2 - f (1 / 2) n 0 = 1 := by
  unfold f; constructor <;> ring

/-- Na sliki: pri istem n se premice z različnima k sekajo natanko v točki (0, n) (premica se vrti okoli nje); pri k = 0
je premica vodoravna, pri k < 0 pada.
trditev: MAT-OS-9/linearna-funkcija#vrtenje
besedilo: »premica se vrti okoli točke $(0, n)$. Pri $k = 0$ je vodoravna, pri negativnem $k$ pada.« -/
theorem vrtenje (n : ℝ) : (∀ k k' : ℝ, k ≠ k' → graf k n ∩ graf k' n = {(0, n)}) ∧
    graf 0 n = {T | T.2 = n} ∧ ∀ k < 0, StrictAnti (f k n) := by
  refine ⟨fun k k' h => ?_, ((povzetek_k 0 n).2.2.2.1).2 rfl, fun k hk => (pada k n).2 hk⟩
  ext ⟨x, y⟩
  rw [Set.mem_inter_iff, na_grafu, na_grafu, Set.mem_singleton_iff, Prod.mk.injEq]
  constructor
  · rintro ⟨h1, h2⟩
    have h3 : (k - k') * x = 0 := by linarith
    have h4 : x = 0 := (mul_eq_zero.1 h3).resolve_left (sub_ne_zero.2 h)
    exact ⟨h4, by rw [h1, h4]; ring⟩
  · rintro ⟨rfl, rfl⟩; constructor <;> ring

/-- Predpostavke v trditvi `vrtenje` se dajo izpolniti (n = 2, k = 1 in −3). -/
example := And.intro ((vrtenje 2).1 1 (-3) (by norm_num)) ((vrtenje 2).2.2 (-3) (by norm_num))

/-- Na sliki (n = 0): za vsak k gre premica skozi izhodišče in je y = kx; dve taki premici se razlikujeta le po k.
trditev: MAT-OS-9/linearna-funkcija#simulacija-n0
besedilo: »gre premica ves čas skozi izhodišče: to je premo sorazmerje $y = kx$.« -/
theorem simulacija_n0 (k : ℝ) : (0, 0) ∈ graf k 0 ∧ graf k 0 = {T | T.2 = k * T.1} := by
  refine ⟨(na_grafu _ _ _ _).2 (by ring), ?_⟩
  ext ⟨x, y⟩
  rw [na_grafu, add_zero]; rfl

/-! ## Preveri se -/

/-- Preveri se 1: edina linearna funkcija s presečiščem (0, −4) in spremembo −3 na enoto je y = −3x − 4.
trditev: MAT-OS-9/linearna-funkcija#kviz1
besedilo: »Začetna vrednost je $n = -4$, smerni koeficient $k = -3$, ker $y$ pada. Predpis je $y = -3x - 4$.« -/
theorem kviz1 (k n : ℝ) : (f k n 0 = -4 ∧ ∀ x, f k n (x + 1) - f k n x = -3) ↔ (k = -3 ∧ n = -4) := by
  rw [zacetna_vrednost]
  simp only [sprememba_na_enoto]
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨h2 0, h1⟩
  · rintro ⟨rfl, rfl⟩
    exact ⟨rfl, fun _ => rfl⟩

/-- Preveri se 1, napačna izbira y = −4x − 3: presečišče (0, −4) pomeni n = −4, zmanjšanje za 3 pa k = −3; zamenjana
funkcija seka os y pri −3 in se na enoto spremeni za −4.
trditev: MAT-OS-9/linearna-funkcija#kviz1-zamenjana
besedilo: »Presečišče z osjo $y$ da $n = -4$, sprememba na eno enoto pa $k = -3$.« -/
theorem kviz1_zamenjana (k n : ℝ) : ((0, -4) ∈ graf k n ↔ n = -4) ∧
    ((∀ x, f k n (x + 1) - f k n x = -3) ↔ k = -3) ∧ f (-4) (-3) 0 = -3 ∧
    f (-4) (-3) 1 - f (-4) (-3) 0 = -4 ∧ (0, -4) ∉ graf (-4) (-3) := by
  simp only [na_grafu, sprememba_na_enoto]
  refine ⟨by constructor <;> intro h <;> linarith, by simp, ?_, ?_, by norm_num⟩ <;> unfold f <;> norm_num

/-- Preveri se 1, napačna izbira y = −3x + 4: točka (0, −4) leži na osi y pod osjo x (−4 < 0), zato je n = −4; graf
y = −3x + 4 je ne vsebuje.
trditev: MAT-OS-9/linearna-funkcija#kviz1-predznak-n
besedilo: »Presečišče $(0, -4)$ leži pod osjo $x$, zato je $n = -4$, ne $4$.« -/
theorem kviz1_predznak_n : (-4:ℝ) < 0 ∧ (∀ k n, (0, -4) ∈ graf k n ↔ n = -4) ∧ (0, -4) ∉ graf (-3) 4 := by
  simp only [na_grafu]
  exact ⟨by norm_num, fun k n => by constructor <;> intro h <;> linarith, by norm_num⟩

/-- Preveri se 2, napačna tabela 2, 1, 0 pripada natanko funkciji y = −x + 2; y = 2x − 1 ima pri x = 0 vrednost n = −1.
trditev: MAT-OS-9/linearna-funkcija#kviz2-zamenjana
besedilo: »To je $y = -x + 2$: zamenjal si $k$ in $n$. Pri $x = 0$ mora biti $y = n = -1$.« -/
theorem kviz2_zamenjana (k n : ℝ) : ((f k n 0 = 2 ∧ f k n 1 = 1 ∧ f k n 2 = 0) ↔ ∀ x, f k n x = -x + 2) ∧
    f 2 (-1) 0 = -1 ∧ f 2 (-1) 0 ≠ 2 := by
  unfold f
  refine ⟨⟨fun ⟨h1, h2, _⟩ x => ?_, fun h => ⟨by rw [h]; ring, by rw [h]; ring, by rw [h]; ring⟩⟩, by norm_num, by norm_num⟩
  rw [show n = 2 by linarith, show k = -1 by linarith]; ring

/-- Preveri se 2, napačna tabela 1, 3, 5 pripada natanko funkciji y = 2x + 1 (n = 1), prava ima n = −1.
trditev: MAT-OS-9/linearna-funkcija#kviz2-predznak
besedilo: »To je $y = 2x + 1$: izgubil si predznak pri $n$.« -/
theorem kviz2_predznak (k n : ℝ) : ((f k n 0 = 1 ∧ f k n 1 = 3 ∧ f k n 2 = 5) ↔ ∀ x, f k n x = 2 * x + 1) ∧
    f 2 (-1) 0 = -1 ∧ f 2 (-1) 0 ≠ 1 := by
  unfold f
  refine ⟨⟨fun ⟨h1, h2, _⟩ x => ?_, fun h => ⟨by rw [h]; ring, by rw [h]; ring, by rw [h]; ring⟩⟩, by norm_num, by norm_num⟩
  rw [show n = 1 by linarith, show k = 2 by linarith]

/-- Preveri se 2, napačna tabela 0, 2, 4 pripada natanko funkciji y = 2x; od prave se povsod razlikuje za začetno
vrednost −1.
trditev: MAT-OS-9/linearna-funkcija#kviz2-brez-n
besedilo: »To je $y = 2x$: pozabil si odšteti začetno vrednost.« -/
theorem kviz2_brez_n (k n : ℝ) : ((f k n 0 = 0 ∧ f k n 1 = 2 ∧ f k n 2 = 4) ↔ ∀ x, f k n x = 2 * x) ∧
    ∀ x, f 2 (-1) x = 2 * x - 1 ∧ f 2 (-1) x ≠ 2 * x := by
  unfold f
  refine ⟨⟨fun ⟨h1, h2, _⟩ x => ?_, fun h => ⟨by rw [h]; ring, by rw [h]; ring, by rw [h]; ring⟩⟩,
    fun x => ⟨by ring, fun h => by linarith⟩⟩
  rw [show n = 0 by linarith, show k = 2 by linarith]; ring

/-- Preveri se 2: y = 2x − 1 ima pri x = 0, 1, 2 vrednosti −1, 1, 3; napačne tabele so od y = −x + 2
(2, 1, 0), y = 2x + 1 (1, 3, 5) in y = 2x (0, 2, 4).
trditev: MAT-OS-9/linearna-funkcija#kviz2
besedilo: »Pri $x = 0$ je $y = -1 = n$, nato se $y$ na vsakem koraku poveča za $2 = k$.« -/
theorem kviz2 : (f 2 (-1) 0 = -1 ∧ f 2 (-1) 1 = 1 ∧ f 2 (-1) 2 = 3) ∧
    (f (-1) 2 0 = 2 ∧ f (-1) 2 1 = 1 ∧ f (-1) 2 2 = 0) ∧
    (f 2 1 0 = 1 ∧ f 2 1 1 = 3 ∧ f 2 1 2 = 5) ∧
    (f 2 0 0 = 0 ∧ f 2 0 1 = 2 ∧ f 2 0 2 = 4) := by
  unfold f; norm_num

/-- Preveri se 3, napačna izbira: ko se x poveča za 1, se y poveča za k (za n le, če je n = k); n je vrednost pri x = 0.
trditev: MAT-OS-9/linearna-funkcija#kviz3-k-ne-n
besedilo: »To opisuje $k$, ne $n$. Število $n$ je vrednost $y$ pri $x = 0$.« -/
theorem kviz3_k_ne_n (k n : ℝ) :
    (∀ x, f k n (x + 1) = f k n x + k) ∧ ((∀ x, f k n (x + 1) = f k n x + n) ↔ n = k) ∧ f k n 0 = n := by
  have H : ∀ x, f k n (x + 1) = f k n x + k := fun x => by unfold f; ring
  refine ⟨H, ⟨fun h => ?_, ?_⟩, zacetna_vrednost k n⟩
  · have := h 0; rw [H] at this; linarith
  · rintro rfl; exact H

/-- Preveri se 3: na osi y je x = 0; vstavitev da y = k · 0 + n = n, zato je edino presečišče grafa z osjo y točka (0, n).
trditev: MAT-OS-9/linearna-funkcija#kviz3
besedilo: »Na osi $y$ je $x = 0$. Vstavimo: $y = k \cdot 0 + n = n$, zato je presečišče $(0, n)$.« -/
theorem kviz3 (k n : ℝ) : (∀ x y, (x, y) ∈ graf k n → x = 0 → y = k * 0 + n) ∧ k * 0 + n = n ∧
    graf k n ∩ {T | T.1 = 0} = {(0, n)} := by
  refine ⟨fun x y h hx => ?_, by ring, (povzetek_n k n).2⟩
  rw [na_grafu, hx] at h; exact h

/-- Predpostavki v trditvi `kviz3` se dasta izpolniti (y = 4x + 12, točka (0, 12)). -/
example := (kviz3 4 12).1 0 12 ((na_grafu _ _ _ _).2 (by norm_num)) rfl

/-- Preveri se 4, napačen predznak: temperatura, ki na vsak kilometer pade za 6 °C, ima k = −6; pri k = 6 bi z višino
naraščala.
trditev: MAT-OS-9/linearna-funkcija#kviz4-predznak
besedilo: »Temperatura z višino pada, zato je $k = -6$, ne $6$.« -/
theorem kviz4_predznak (k : ℝ) : ((∀ x, f k 20 (x + 1) = f k 20 x - 6) ↔ k = -6) ∧ StrictAnti (f (-6) 20) ∧
    StrictMono (f 6 20) ∧ ¬ StrictAnti (f 6 20) := by
  refine ⟨(primer2_k k 20).1, (pada _ _).2 (by norm_num), (narasca _ _).2 (by norm_num), fun h => ?_⟩
  have := (pada _ _).1 h; norm_num at this

/-- Preveri se 4, pozabljen n = 20: sam kx = −6 · 2,2 = −13,2 ≈ −13 je za 20 manjši od prave vrednosti.
trditev: MAT-OS-9/linearna-funkcija#kviz4-brez-n
besedilo: »Pozabil si začetno vrednost $n = 20$. Izračunal si le $kx$.« -/
theorem kviz4_brez_n : (-6:ℝ) * (22 / 10) = -132 / 10 ∧ |(-6:ℝ) * (22 / 10) - (-13)| < 1 / 2 ∧
    f (-6) 20 (22 / 10) = -6 * (22 / 10) + 20 ∧ f (-6) 20 (22 / 10) ≠ -6 * (22 / 10) := by
  unfold f
  refine ⟨by norm_num, by rw [abs_lt]; constructor <;> norm_num, rfl, by norm_num⟩

/-- Preveri se 4: y = −6x + 20 pri x = 2,2 je −13,2 + 20 = 6,8, približno 7 (|6,8 − 7| < 1/2). Napačni
odgovori: 20 − 6 = 14, 6 · 2,2 + 20 = 33,2 ≈ 33, −6 · 2,2 = −13,2 ≈ −13 (|33,2 − 33| < 1/2, |−13,2 + 13| < 1/2).
trditev: MAT-OS-9/linearna-funkcija#kviz4
besedilo: »$y = -6x + 20$, pri $x = 2{,}2$ je $y = -13{,}2 + 20 = 6{,}8$, torej približno $7\,^\circ\mathrm{C}$.« -/
theorem kviz4 : f (-6) 20 (22 / 10) = 68 / 10 ∧ |(68 : ℝ) / 10 - 7| < 1 / 2 ∧
    (20 : ℝ) - 6 = 14 ∧ f 6 20 (22 / 10) = 332 / 10 ∧ (-6 : ℝ) * (22 / 10) = -132 / 10 ∧
    |(332 : ℝ) / 10 - 33| < 1 / 2 ∧ |(-132 : ℝ) / 10 + 13| < 1 / 2 := by
  refine ⟨?_, ?_, by norm_num, by unfold f; norm_num, by norm_num, ?_, ?_⟩
  · calc f (-6) 20 (22 / 10) = -6 * (22 / 10) + 20 := rfl
      _ = -132 / 10 + 20 := by norm_num
      _ = 68 / 10 := by norm_num
  · rw [abs_lt]; constructor <;> norm_num
  · rw [abs_lt]; constructor <;> norm_num
  · rw [abs_lt]; constructor <;> norm_num

/-- Preveri se 5, napačna odgovora: −8 = 22 − 30 je sprememba v 4 urah (ne deljena s 14 − 10), −1/2 je obrnjen
kvocient (14 − 10)/(22 − 30).
pomozno – razlaga kviza 5 napačnih odgovorov −8 in −1/2 ne izračuna (le »sprememba v 4 urah«, »obrnjen kvocient«) -/
theorem kviz5_napake : (22 : ℝ) - 30 = -8 ∧ ((14 : ℝ) - 10) / (22 - 30) = -1 / 2 := by norm_num

/-- Preveri se 5: sneg ob 10.00 30 cm, ob 14.00 22 cm: k = (22 − 30)/(14 − 10) = −8/4 = −2.
trditev: MAT-OS-9/linearna-funkcija#kviz5
besedilo: »$k = \dfrac{22 - 30}{14 - 10} = \dfrac{-8}{4} = -2$.« -/
theorem kviz5 : ((22 : ℝ) - 30) / (14 - 10) = -2 := by
  calc ((22 : ℝ) - 30) / (14 - 10) = -8 / 4 := by norm_num
    _ = -2 := by norm_num

end Evklid.Lekcije.MAT_OS_9.LinearnaFunkcija
