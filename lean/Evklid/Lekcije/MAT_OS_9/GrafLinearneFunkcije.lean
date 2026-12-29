/-
vir: content/lessons/MAT-OS-9/graf-linearne-funkcije.md
sha256: 6c5b221cddda4659ebbc2611b11e557b078b966b83b65426ace7c3156e7c3710
Model: linearna funkcija je `f k n x = k·x + n` na ℝ, njen graf je množica `graf k n` vseh točk (x, f k n x) v ℝ × ℝ, osi sta
množici `osX` (y = 0) in `osY` (x = 0); premica skozi A in B je `line[ℝ, A, B]` (vse točke A + t(B − A)).
Ni v Leanu: risbe, drsniki in simulacija kot slike (dokazano je, kar slike trdijo računsko: presečišči z osema,
premik ničle pri k = 1, ničla se pri strmejši premici približa osi y (|n/k₂| < |n/k₁| pri |k₁| < |k₂|, n ≠ 0),
pri k = 0 premica doseže os x natanko pri n = 0); »podobni trikotniki pod stopnicami« kot geometrijska trditev
(dokazano: količnik sprememb je za vsak par točk enak k, graf je premica skozi poljubni svoji različni točki);
navodila za risanje (ravnilo, podaljšaj, »vedno reši korak za korakom«) in Pogoste napake »zamenjani koordinati«
(poimenovanje: prva koordinata je x); vprašanja in ponujeni odgovori kviza; pomen količin v
besedilnih nalogah (baterija, modul, gorivo) kot modeli: dokazana je algebra in ura (20 + 4 = 24 > 23,5),
izbira daljice je dokazana kot −15x + 60 ≥ 0 ⇔ x ≤ 4; besedilo napačnih odgovorov v Preveri se (dokazano je,
da napačne vrednosti niso pravilne). »Približno 100 s« je dokazano kot 100 < 250/2,4 < 105 in
|250/2,4 − 104| < 1/2. Decimalna števila so točna racionalna števila v ℝ. Lean deli z 0 kot x/0 = 0, zato
imajo trditve z −n/k pogoj k ≠ 0, kot v lekciji.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_9.GrafLinearneFunkcije

/-! ## Zakaj se tega učimo -/

/-- Linearna funkcija s predpisom y = kx + n. -/
noncomputable def f (k n x : ℝ) : ℝ := k * x + n

/-- Graf linearne funkcije y = kx + n: vse točke (x, y) z y = f k n x. -/
def graf (k n : ℝ) : Set (ℝ × ℝ) := {T | T.2 = f k n T.1}

/-- Os x: točke z drugo koordinato 0. -/
def osX : Set (ℝ × ℝ) := {T | T.2 = 0}

/-- Os y: točke s prvo koordinato 0. -/
def osY : Set (ℝ × ℝ) := {T | T.1 = 0}

/-- Točka je na grafu natanko tedaj, ko ustreza predpisu.
pomozno -/
theorem na_grafu (k n x y : ℝ) : (x, y) ∈ graf k n ↔ y = k * x + n := Iff.rfl

/-- Graf seka os y natanko v točki (0, n).
pomozno -/
theorem graf_osY (k n : ℝ) : graf k n ∩ osY = {(0, n)} := by
  ext ⟨x, y⟩
  rw [Set.mem_inter_iff, na_grafu, Set.mem_singleton_iff, Prod.mk.injEq]
  constructor
  · rintro ⟨h, h0⟩; have h0' : x = 0 := h0; exact ⟨h0', by rw [h, h0']; ring⟩
  · rintro ⟨rfl, rfl⟩; exact ⟨by ring, rfl⟩

/-- Pri k ≠ 0 seka graf os x natanko v točki (−n/k, 0).
pomozno -/
theorem graf_osX (k n : ℝ) (hk : k ≠ 0) : graf k n ∩ osX = {(-(n / k), 0)} := by
  ext ⟨x, y⟩
  rw [Set.mem_inter_iff, na_grafu, Set.mem_singleton_iff, Prod.mk.injEq, ← neg_div, eq_div_iff hk]
  constructor
  · rintro ⟨h, h0⟩; have h0' : y = 0 := h0; exact ⟨by linarith, h0'⟩
  · rintro ⟨h, rfl⟩; exact ⟨by linarith, rfl⟩

/-- Graf je premica skozi poljubni svoji točki z različnima abscisama.
pomozno -/
theorem graf_line (k n a b : ℝ) (h : a ≠ b) :
    graf k n = (line[ℝ, (a, f k n a), (b, f k n b)] : Set (ℝ × ℝ)) := by
  have hd : b - a ≠ 0 := sub_ne_zero.2 h.symm
  ext ⟨x, y⟩
  rw [na_grafu, SetLike.mem_coe, mem_affineSpan_pair_iff_exists_lineMap_eq]
  simp only [f, AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add, Prod.mk_sub_mk, Prod.smul_mk, Prod.mk_add_mk,
    Prod.mk.injEq, smul_eq_mul]
  constructor
  · intro hy
    have hx : (x - a) / (b - a) * (b - a) = x - a := div_mul_cancel₀ _ hd
    exact ⟨(x - a) / (b - a), by linarith, by rw [hy]; linear_combination k * hx⟩
  · rintro ⟨t, h1, h2⟩; rw [← h1, ← h2]; ring

/-- Zakaj se tega učimo: baterija, ki ima na začetku 60 % in vsako uro izgubi 15 %, ima predpis y = −15x + 60 (n = 60,
k = −15), in ta funkcija pada.
trditev: MAT-OS-9/graf-linearne-funkcije#baterija-predpis
besedilo: »Odstotek baterije po $x$ urah opiše linearna funkcija $y = -15x + 60$: začetna vrednost je $n = 60$, smerni koeficient pa $k = -15$, ker baterija pada.« -/
theorem baterija_predpis (k n : ℝ) :
    ((f k n 0 = 60 ∧ ∀ x, f k n (x + 1) = f k n x - 15) ↔ ∀ x, f k n x = -15 * x + 60) ∧
    ((∀ x, f k n x = -15 * x + 60) ↔ n = 60 ∧ k = -15) ∧ StrictAnti (f (-15) 60) := by
  unfold f
  refine ⟨⟨fun ⟨h0, h⟩ x => ?_, fun h => ⟨by rw [h]; ring, fun x => by rw [h, h]; ring⟩⟩, ⟨fun h => ?_, ?_⟩,
    fun a b hab => ?_⟩
  · have := h 0; rw [show n = 60 by linarith, show k = -15 by linarith]
  · have h0 := h 0; have h1 := h 1; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩ x; rfl
  · show -15 * b + 60 < -15 * a + 60; linarith

/-- Uvod v razlago: graf funkcije y = kx + n je premica (skozi (0, n) in (1, k + n)), k je sprememba y na enoto x (smerni
koeficient), n je vrednost pri x = 0 (začetna vrednost).
trditev: MAT-OS-9/graf-linearne-funkcije#graf-je-premica
besedilo: »je graf funkcije $y = kx + n$ premica, da je $k$ smerni koeficient in $n$ začetna vrednost« -/
theorem graf_je_premica (k n : ℝ) :
    graf k n = (line[ℝ, ((0:ℝ), n), ((1:ℝ), k + n)] : Set (ℝ × ℝ)) ∧
    (∀ x, f k n (x + 1) - f k n x = k) ∧ f k n 0 = n := by
  refine ⟨?_, fun x => by unfold f; ring, by unfold f; ring⟩
  have h := graf_line k n 0 1 zero_ne_one
  rwa [show f k n 0 = n by unfold f; ring, show f k n 1 = k + n by unfold f; ring] at h

/-- Zakaj se tega učimo: −15x + 60 = 0 natanko pri x = 4 (baterija se izprazni po 4 urah; po korakih
Razlage 4: −15x = −60, x = 4).
trditev: MAT-OS-9/graf-linearne-funkcije#baterija-nicla
besedilo: »iz $-15x + 60 = 0$ sledi $-15x = -60$ in $x = 4$« -/
theorem baterija_nicla (x : ℝ) : -15 * x + 60 = 0 ↔ x = 4 := by
  calc -15 * x + 60 = 0 ↔ -15 * x = -60 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 4 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Zakaj se tega učimo in Razlaga 4: začetek ob 20.00, 4 ure ⇒ polnoč (24.00), pristanek ob 23.30 je
prej (23,5 < 24), ob pristanku (po 3,5 h) ima baterija še −15·3,5 + 60 = 7,5 % > 0.
trditev: MAT-OS-9/graf-linearne-funkcije#baterija-pristanek
besedilo: »Baterija se izprazni po $4$ urah, ob polnoči, torej pristanek ob 23.30 še vidiš.« -/
theorem baterija_pristanek :
    (20:ℝ) + 4 = 24 ∧ (23.5:ℝ) < 24 ∧ (-15:ℝ) * (23.5 - 20) + 60 = 7.5 ∧ (0:ℝ) < 7.5 := by norm_num

/-! ## Razlaga 1: graf iz tabele -/

/-- Razlaga 1: tabela za y = −2x + 4 (x = −1, 0, 1, 2, 3 ⇒ y = 6, 4, 2, 0, −2).
trditev: MAT-OS-9/graf-linearne-funkcije#tabela
besedilo: »| $-1$ | $6$ | | $0$ | $4$ | | $1$ | $2$ | | $2$ | $0$ | | $3$ | $-2$ |« -/
theorem tabela :
    (-2:ℝ) * (-1) + 4 = 6 ∧ (-2:ℝ) * 0 + 4 = 4 ∧ (-2:ℝ) * 1 + 4 = 2 ∧ (-2:ℝ) * 2 + 4 = 0 ∧
      (-2:ℝ) * 3 + 4 = -2 := by norm_num

/-- Razlaga 1 (in Bolj natančno): dve točki z različnima abscisama natanko določata linearno funkcijo
(natanko en par (k, n)), zato zadoščata dve točki in je vseeno, kateri dve izberemo.
trditev: MAT-OS-9/graf-linearne-funkcije#dve-tocki
besedilo: »Ker je graf premica, zadoščata dve točki.« -/
theorem dve_tocki (x₁ y₁ x₂ y₂ : ℝ) (h : x₁ ≠ x₂) :
    ∃! p : ℝ × ℝ, p.1 * x₁ + p.2 = y₁ ∧ p.1 * x₂ + p.2 = y₂ := by
  have hx : x₂ - x₁ ≠ 0 := sub_ne_zero.mpr (Ne.symm h)
  have hc : (y₂ - y₁) / (x₂ - x₁) * (x₂ - x₁) = y₂ - y₁ := div_mul_cancel₀ _ hx
  refine ⟨((y₂ - y₁) / (x₂ - x₁), y₁ - (y₂ - y₁) / (x₂ - x₁) * x₁), ⟨by ring, by linear_combination hc⟩, ?_⟩
  rintro ⟨k, n⟩ ⟨h1, h2⟩
  have hk : k = (y₂ - y₁) / (x₂ - x₁) := by
    rw [eq_div_iff hx]
    linear_combination h2 - h1
  refine Prod.ext hk ?_
  simp only at h1 ⊢
  rw [← hk]
  linarith

/-- Predpostavka `dve_tocki` se da izpolniti (x₁ = 0, x₂ = 2). -/
example := dve_tocki 0 4 2 0 (by norm_num)

/-- Razlaga 1, hitro preveri: točka (3, −2) leži na grafu y = −2x + 4.
trditev: MAT-OS-9/graf-linearne-funkcije#tocka-3
besedilo: »Da: $-2 \cdot 3 + 4 = -2$.« -/
theorem tocka_3 : (-2:ℝ) * 3 + 4 = -2 := by norm_num

/-! ## Razlaga 2: stopnica -/

/-- Razlaga 2 in Povzetek: od točke grafa za 1 v desno se y = kx + n spremeni za k (stopnica).
trditev: MAT-OS-9/graf-linearne-funkcije#stopnica
besedilo: »Od tam naredimo **stopnico**: $1$ v desno in za $k$ navzgor, pri negativnem $k$ navzdol.« -/
theorem stopnica (k n x : ℝ) : k * (x + 1) + n = (k * x + n) + k := by ring

/-- Razlaga 2: (0, 4) je na grafu y = −2x + 4; edina točka grafa 1 v desno je (0 + 1, 4 − 2) = (1, 2), od nje 1 v desno pa
(1 + 1, 2 − 2) = (2, 0): vsakič 1 desno in 2 dol.
trditev: MAT-OS-9/graf-linearne-funkcije#stopnici
besedilo: »Pri $y = -2x + 4$ gremo iz $(0, 4)$ za $1$ desno in $2$ dol, v točko $(1, 2)$, in še enkrat, v $(2, 0)$.« -/
theorem stopnici : (0, 4) ∈ graf (-2) 4 ∧
    (∀ y, (0 + 1, y) ∈ graf (-2) 4 ↔ y = 4 - 2) ∧ ((0:ℝ) + 1, (4:ℝ) - 2) = (1, 2) ∧
    (∀ y, (1 + 1, y) ∈ graf (-2) 4 ↔ y = 2 - 2) ∧ ((1:ℝ) + 1, (2:ℝ) - 2) = (2, 0) := by
  simp only [na_grafu]; norm_num

/-- Razlaga 2, hitro preveri: če je (0, 1) na grafu s k = 3, je edina točka grafa 1 v desno točka (0 + 1, 1 + 3) = (1, 4).
trditev: MAT-OS-9/graf-linearne-funkcije#stopnica-k3
besedilo: »kam prideš iz $(0, 1)$, če je $k = 3$? (V točko $(1, 4)$.)« -/
theorem stopnica_k3 (n : ℝ) (h : (0, 1) ∈ graf 3 n) :
    (∀ y, (0 + 1, y) ∈ graf 3 n ↔ y = 1 + 3) ∧ ((0:ℝ) + 1, (1:ℝ) + 3) = (1, 4) := by
  have hn : 1 = 3 * 0 + n := (na_grafu _ _ _ _).1 h
  exact ⟨fun y => (na_grafu _ _ _ _).trans ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Predpostavka trditve `stopnica_k3` se da izpolniti (y = 3x + 1). -/
example := stopnica_k3 1 ((na_grafu _ _ _ _).2 (by norm_num))

/-- Razlaga 2, Premisli: pri y = ½x − 1 gre stopnica 1 v desno od vsake točke grafa le za pol enote navzgor.
trditev: MAT-OS-9/graf-linearne-funkcije#stopnica-pol
besedilo: »Pri $y = \dfrac{1}{2}x - 1$ bi morala stopnica iti le pol enote navzgor« -/
theorem stopnica_pol (x : ℝ) : f (1 / 2) (-1) x = 1 / 2 * x - 1 ∧ f (1 / 2) (-1) (x + 1) - f (1 / 2) (-1) x = 1 / 2 := by
  unfold f; constructor <;> ring

/-- Razlaga 2, Premisli: pri y = ½x − 1 je dvojna stopnica 2 v desno in 1 navzgor (½·2 = 1); iz (0, −1)
prideš v (2, 0), ki leži na grafu.
trditev: MAT-OS-9/graf-linearne-funkcije#dvojna-stopnica
besedilo: »Narediš dvojno stopnico: $2$ v desno in $1$ navzgor. Iz $(0, -1)$ prideš v točko $(2, 0)$.« -/
theorem dvojna_stopnica (x : ℝ) :
    (1 / 2 * (x + 2) - 1) - (1 / 2 * x - 1) = 1 ∧ (1:ℝ) / 2 * 0 - 1 = -1 ∧ (1:ℝ) / 2 * 2 - 1 = 0 := by
  refine ⟨by ring, by norm_num, by norm_num⟩

/-- Pogoste napake (napačna smer stopnice): pri k = −2 se po koraku 1 v desno premakneš za 2 navzdol.
trditev: MAT-OS-9/graf-linearne-funkcije#stopnica-navzdol
besedilo: »Pri $k = -2$ se po koraku $1$ v desno premakneš za $2$ *navzdol*, ne navzgor.« -/
theorem stopnica_navzdol (n x : ℝ) : -2 * (x + 1) + n = (-2 * x + n) - 2 := by ring

/-! ## Razlaga 3: presečišče z osjo y -/

/-- Razlaga 3 in Povzetek: pri x = 0 je y = k·0 + n = n, presečišče z osjo y je (0, n).
trditev: MAT-OS-9/graf-linearne-funkcije#presecisce-y
besedilo: »Vstavimo: $y = k \cdot 0 + n = n$. Presečišče z osjo $y$ je točka $(0, n)$.« -/
theorem presecisce_y (k n : ℝ) : k * 0 + n = n := by ring

/-- Razlaga 3: pri y = −2x + 4 je presečišče z osjo y (0, 4); hitro preveri: y = 2x − 8 seka os y v (0, −8).
trditev: MAT-OS-9/graf-linearne-funkcije#presecisce-y-primeri
besedilo: »Pri $y = -2x + 4$ je to $(0, 4)$.« -/
theorem presecisce_y_primeri : (-2:ℝ) * 0 + 4 = 4 ∧ (2:ℝ) * 0 - 8 = -8 := by norm_num

/-- Razlaga 3, hitro preveri: graf funkcije y = 2x − 8 seka os y natanko v točki (0, −8).
trditev: MAT-OS-9/graf-linearne-funkcije#presecisce-y-hitro
besedilo: »kje graf funkcije $y = 2x - 8$ seka os $y$? (V točki $(0, -8)$.)« -/
theorem presecisce_y_hitro : (∀ x, f 2 (-8) x = 2 * x - 8) ∧ graf 2 (-8) ∩ osY = {(0, -8)} :=
  ⟨fun x => by unfold f; ring, graf_osY 2 (-8)⟩

/-- Pogoste napake (zamenjana k in n): y = 3x + 5 seka os y v (0, 5), ne v (0, 3).
trditev: MAT-OS-9/graf-linearne-funkcije#zamenjana-k-n
besedilo: »Pri $y = 3x + 5$ graf ne seka osi $y$ v $(0, 3)$, ampak v $(0, 5)$.« -/
theorem zamenjana_k_n : (3:ℝ) * 0 + 5 = 5 ∧ (3:ℝ) * 0 + 5 ≠ 3 := by norm_num

/-! ## Razlaga 4: ničla -/

/-- Razlaga 4: x je ničla (točka (x, 0) osi x je na grafu) natanko tedaj, ko je kx + n = 0, torej kx = −n.
trditev: MAT-OS-9/graf-linearne-funkcije#nicla-enacba
besedilo: »Dobimo jo kot rešitev enačbe $kx + n = 0$. Od tod je $kx = -n$.« -/
theorem nicla_enacba (k n x : ℝ) : ((x, 0) ∈ graf k n ↔ k * x + n = 0) ∧ (k * x + n = 0 ↔ k * x = -n) := by
  rw [na_grafu]
  exact ⟨eq_comm, by constructor <;> intro h <;> linarith⟩

/-- Razlaga 4: pri k ≠ 0 je množica ničel funkcije y = kx + n natanko {−n/k}.
trditev: MAT-OS-9/graf-linearne-funkcije#nicla-formula
besedilo: »$$x = -\frac{n}{k}.$$« -/
theorem nicla_formula (k n : ℝ) (hk : k ≠ 0) : {x : ℝ | f k n x = 0} = {-(n / k)} := by
  ext x
  rw [Set.mem_ofPred_eq, Set.mem_singleton_iff, ← neg_div, eq_div_iff hk]
  unfold f; constructor <;> intro h <;> linarith
/-- Predpostavka trditve `nicla_formula` se da izpolniti (y = −2x + 4). -/
example := nicla_formula (-2) 4 (by norm_num)

/-- Razlaga 4, Povzetek in Bolj natančno: pri k ≠ 0 je kx + n = 0 ⇔ kx = −n ⇔ x = −n/k.
trditev: MAT-OS-9/graf-linearne-funkcije#nicla
besedilo: »reši $kx + n = 0$, pri $k \ne 0$ je $x = -\dfrac{n}{k}$« -/
theorem nicla (k n x : ℝ) (hk : k ≠ 0) : k * x + n = 0 ↔ x = -n / k := by
  calc k * x + n = 0 ↔ k * x = -n := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = -n / k := by rw [eq_div_iff hk, mul_comm]

/-- Predpostavka `nicla` se da izpolniti (k = −2). -/
example := nicla (-2) 4 2 (by norm_num)

/-- Razlaga 5, Premisli in Bolj natančno: pri k ≠ 0 ima funkcija natanko eno ničlo.
trditev: MAT-OS-9/graf-linearne-funkcije#nicla-enolicna
besedilo: »Če je $k \ne 0$, delimo s $k$ in dobimo natanko eno ničlo $x = -\dfrac{n}{k}$.« -/
theorem nicla_enolicna (k n : ℝ) (hk : k ≠ 0) : ∃! x : ℝ, k * x + n = 0 :=
  ⟨-n / k, (nicla k n _ hk).mpr rfl, fun y hy => (nicla k n y hk).mp hy⟩

/-- Predpostavka `nicla_enolicna` se da izpolniti (k = 1/100, »skoraj vodoravna« premica iz Premisli). -/
example := nicla_enolicna (1 / 100) 3 (by norm_num)

/-- Razlaga 4: −2x + 4 = 0 ⇔ −2x = −4 ⇔ x = 2; presečišče z osjo x je (2, 0).
trditev: MAT-OS-9/graf-linearne-funkcije#nicla-primer
besedilo: »Pri $y = -2x + 4$ rešimo $-2x + 4 = 0$, torej $-2x = -4$ in $x = 2$.« -/
theorem nicla_primer (x : ℝ) : -2 * x + 4 = 0 ↔ x = 2 := by
  calc -2 * x + 4 = 0 ↔ -2 * x = -4 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 2 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Razlaga 4, hitro preveri: ničla funkcije y = 2x − 8 je x = 4 (edina).
trditev: MAT-OS-9/graf-linearne-funkcije#nicla-2x-8
besedilo: »(Odgovor: $x = 4$.)« -/
theorem nicla_2x_8 (x : ℝ) : 2 * x - 8 = 0 ↔ x = 4 := ⟨fun h => by linarith, fun h => by linarith⟩

/-! ## Razlaga 5: posebni primeri -/

/-- Razlaga 5, Povzetek, Bolj natančno: pri k = 0 in n ≠ 0 ničle ni.
trditev: MAT-OS-9/graf-linearne-funkcije#brez-nicle
besedilo: »Če je $k = 0$ in $n \ne 0$, je $y = n$ pri vsakem $x$. Graf je vodoravna premica, ki osi $x$ nikoli ne doseže: funkcija **nima ničle**.« -/
theorem brez_nicle (n : ℝ) (hn : n ≠ 0) : ∀ x : ℝ, 0 * x + n ≠ 0 := by
  intro x
  simpa using hn

/-- Predpostavka `brez_nicle` se da izpolniti (n = 3). -/
example := brez_nicle 3 (by norm_num)

/-- Razlaga 5, Pogoste napake, Preveri se 2: y = 3 nima ničle (tudi x = 3 in x = 0 nista ničli).
trditev: MAT-OS-9/graf-linearne-funkcije#y3-brez-nicle
besedilo: »Število $3$ je vrednost $y$, ne $x$: $y$ je vedno $3$ in nikoli $0$, zato ničle ni.« -/
theorem y3_brez_nicle : (∀ x : ℝ, 0 * x + 3 ≠ 0) ∧ (0:ℝ) * 3 + 3 = 3 ∧ (0:ℝ) * 0 + 3 = 3 := by
  refine ⟨brez_nicle 3 (by norm_num), by norm_num, by norm_num⟩

/-- Razlaga 5, Povzetek, Bolj natančno: pri k = 0 in n = 0 je vsak x ničla.
trditev: MAT-OS-9/graf-linearne-funkcije#vse-nicle
besedilo: »Če je $k = 0$ in $n = 0$, je $y = 0$: graf je kar os $x$ in vsak $x$ je ničla.« -/
theorem vse_nicle (x : ℝ) : 0 * x + 0 = (0:ℝ) := by ring

/-- Razlaga 5, Povzetek: pri n = 0 in k ≠ 0 gre graf skozi izhodišče in edina ničla je 0.
trditev: MAT-OS-9/graf-linearne-funkcije#nicla-izhodisce
besedilo: »Če je $n = 0$ in $k \ne 0$, gre graf skozi izhodišče in ničla je $x = 0$.« -/
theorem nicla_izhodisce (k x : ℝ) (hk : k ≠ 0) : k * 0 + 0 = 0 ∧ (k * x + 0 = 0 ↔ x = 0) := by
  refine ⟨by ring, ?_⟩
  rw [add_zero, mul_eq_zero]
  exact ⟨fun h => h.resolve_left hk, fun h => Or.inr h⟩

/-- Predpostavka `nicla_izhodisce` se da izpolniti (k = 2). -/
example := nicla_izhodisce 2 0 (by norm_num)

/-- Razlaga 5, Premisli: pri k ≠ 0 funkcija povsod narašča ali povsod pada, levo in desno od −n/k imata vrednosti nasprotna
predznaka, os x seka graf natanko enkrat, v (−n/k, 0); linearna funkcija s k ≠ 0 brez ničle zato ne obstaja.
trditev: MAT-OS-9/graf-linearne-funkcije#vedno-seka-os
besedilo: »Ne obstaja. Pri $k \ne 0$ premica ni vodoravna: v eno smer se dviga, v drugo spušča, zato os $x$ prečka natanko enkrat. Tudi računsko vedno dobimo eno ničlo $x = -\dfrac{n}{k}$, ker s $k \ne 0$ smemo deliti.« -/
theorem vedno_seka_os (k n : ℝ) (hk : k ≠ 0) :
    (StrictMono (f k n) ∨ StrictAnti (f k n)) ∧ (∀ x y, x < -(n / k) → -(n / k) < y → f k n x * f k n y < 0) ∧
    graf k n ∩ osX = {(-(n / k), 0)} ∧ ¬ ∃ a b : ℝ, a ≠ 0 ∧ graf a b ∩ osX = ∅ := by
  refine ⟨?_, fun x y hx hy => ?_, graf_osX k n hk, ?_⟩
  · rcases lt_or_gt_of_ne hk with h | h
    · exact Or.inr fun a b hab => by unfold f; nlinarith
    · exact Or.inl fun a b hab => by unfold f; nlinarith
  · have e : ∀ z, f k n z = k * (z - -(n / k)) := fun z => by unfold f; field_simp; ring
    rw [e, e]
    have h1 := mul_pos (sq_pos_of_ne_zero hk) (mul_pos (sub_pos.2 hx) (sub_pos.2 hy))
    nlinarith
  · rintro ⟨a, b, ha, h⟩
    rw [graf_osX a b ha] at h
    exact Set.singleton_ne_empty _ h
/-- Predpostavka trditve `vedno_seka_os` se da izpolniti (k = 0,01, n = 3). -/
example := vedno_seka_os (1 / 100) 3 (by norm_num)

/-- Na sliki (simulacija pri k = 0): vodoravna premica y = n doseže os x natanko pri n = 0.
trditev: MAT-OS-9/graf-linearne-funkcije#vodoravna-os-x
besedilo: »os $x$ pa doseže le pri $n = 0$, ko z njo sovpade« -/
theorem vodoravna_os_x (n : ℝ) : (∃ x : ℝ, 0 * x + n = 0) ↔ n = 0 := by
  constructor
  · rintro ⟨x, hx⟩
    simpa using hx
  · intro h
    exact ⟨0, by simp [h]⟩

/-! ## Razlaga 6: graf v besedilni nalogi -/

/-- Razlaga 6: baterija ni negativna natanko za x ≤ 4, zato pri x ≥ 0 rišemo daljico od (0, 60) do (4, 0).
trditev: MAT-OS-9/graf-linearne-funkcije#baterija-daljica
besedilo: »Pri telefonu imajo smisel le časi od $0$ do $4$ ur: prej prenosa še ni, pozneje bi bila baterija negativna.« -/
theorem baterija_daljica (x : ℝ) : 0 ≤ -15 * x + 60 ↔ x ≤ 4 :=
  ⟨fun h => by linarith, fun h => by linarith⟩

/-- Razlaga 6, hitro preveri: pri x = 5 bi bil y = −15 (< 0).
trditev: MAT-OS-9/graf-linearne-funkcije#baterija-x5
besedilo: »Ker bi bil $y = -15$, baterija pa ne more imeti $-15\,\%$.« -/
theorem baterija_x5 : (-15:ℝ) * 5 + 60 = -15 ∧ (-15:ℝ) < 0 := by norm_num

/-! ## Primer 1 -/

/-- Primer 1, obrazec: graf y = kx + n vsebuje (0, n) in z vsako točko tudi točko 1 v desno in k navzgor.
trditev: MAT-OS-9/graf-linearne-funkcije#primer1-obrazec
besedilo: »$y = kx + n$: graf začnemo v $(0, n)$, stopnica je $1$ v desno in $k$ navzgor.« -/
theorem primer1_obrazec (k n : ℝ) :
    (0, n) ∈ graf k n ∧ ∀ x y : ℝ, (x, y) ∈ graf k n ↔ (x + 1, y + k) ∈ graf k n := by
  simp only [na_grafu]
  exact ⟨by ring, fun x y => by constructor <;> intro h <;> linarith⟩

/-- Primer 1: pri y = 2x + 1 je k = 2 > 0, zato funkcija narašča.
trditev: MAT-OS-9/graf-linearne-funkcije#primer1-narasca
besedilo: »Ker je $k > 0$, funkcija narašča.« -/
theorem primer1_narasca : StrictMono (fun x : ℝ => 2 * x + 1) := by
  intro a b hab
  show 2 * a + 1 < 2 * b + 1
  linarith

/-- Primer 1: tabela x = 0, 1, 2 ⇒ y = 1, 3, 5; stopnica iz (0, 1): 1 desno, 2 gor ⇒ (1, 1 + 2) = (1, 3).
trditev: MAT-OS-9/graf-linearne-funkcije#primer1-tabela
besedilo: »| $y = 2x + 1$ | $1$ | $3$ | $5$ |« -/
theorem primer1_tabela :
    (2:ℝ) * 0 + 1 = 1 ∧ (2:ℝ) * 1 + 1 = 3 ∧ (2:ℝ) * 2 + 1 = 5 ∧ (1:ℝ) + 2 = 3 := by norm_num

/-! ## Primer 2 -/

/-- Primer 2, obrazec: presečišče grafa z osjo y je natanko (0, n); točka (x, 0) osi x je na grafu natanko tedaj, ko je x
ničla, torej rešitev enačbe kx + n = 0.
trditev: MAT-OS-9/graf-linearne-funkcije#primer2-obrazec
besedilo: »Presečišče z osjo $y$: $(0, n)$. Ničla: rešitev enačbe $kx + n = 0$, presečišče z osjo $x$ je $(\text{ničla}, 0)$.« -/
theorem primer2_obrazec (k n : ℝ) :
    graf k n ∩ osY = {(0, n)} ∧ graf k n ∩ osX = {T | ∃ x, k * x + n = 0 ∧ T = (x, 0)} := by
  refine ⟨graf_osY k n, ?_⟩
  ext ⟨x, y⟩
  rw [Set.mem_inter_iff, na_grafu]
  constructor
  · rintro ⟨h, h0⟩; have h0' : y = 0 := h0; exact ⟨x, by linarith, by rw [h0']⟩
  · rintro ⟨t, h, h1⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj h1
    exact ⟨h.symm, rfl⟩

/-- Primer 2, korak 1: pri x = 0 je y = 3, presečišče (0, 3).
trditev: MAT-OS-9/graf-linearne-funkcije#primer2-y
besedilo: »pri $x = 0$ je $y = 3$, točka $(0, 3)$« -/
theorem primer2_y : -(1 / 2 : ℝ) * 0 + 3 = 3 := by norm_num

/-- Primer 2, koraka 2 in 3: −½x + 3 = 0 ⇔ −½x = −3 ⇔ x = 6 (pomnožimo z −2); presečišče (6, 0).
trditev: MAT-OS-9/graf-linearne-funkcije#primer2-nicla
besedilo: »Odštejemo $3$: $-\dfrac{1}{2}x = -3$. Pomnožimo z $-2$, da ostane sam $x$: $x = 6$.« -/
theorem primer2_nicla (x : ℝ) : -(1 / 2) * x + 3 = 0 ↔ x = 6 := by
  calc -(1 / 2) * x + 3 = 0 ↔ -(1 / 2) * x = -3 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 6 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 2, korak 4 (preizkus): −½·6 + 3 = −3 + 3 = 0.
trditev: MAT-OS-9/graf-linearne-funkcije#primer2-preizkus
besedilo: »$-\dfrac{1}{2} \cdot 6 + 3 = -3 + 3 = 0$« -/
theorem primer2_preizkus : -(1 / 2 : ℝ) * 6 + 3 = 0 := by
  calc -(1 / 2 : ℝ) * 6 + 3 = -3 + 3 := by norm_num
    _ = 0 := by norm_num

/-- Primer 2, korak 5: k = −½ < 0, zato funkcija pada.
trditev: MAT-OS-9/graf-linearne-funkcije#primer2-pada
besedilo: »Ker je $k = -\dfrac{1}{2} < 0$, funkcija pada.« -/
theorem primer2_pada : StrictAnti (fun x : ℝ => -(1 / 2) * x + 3) := by
  intro a b hab
  show -(1 / 2) * b + 3 < -(1 / 2) * a + 3
  linarith

/-- Primer 2, odgovor: edina ničla funkcije y = −½x + 3 je 6, presečišči grafa z osema sta (0, 3) in (6, 0).
trditev: MAT-OS-9/graf-linearne-funkcije#primer2-odgovor
besedilo: »ničla je $x = 6$, presečišči sta $(0, 3)$ in $(6, 0)$.« -/
theorem primer2_odgovor : {x : ℝ | f (-(1 / 2)) 3 x = 0} = {6} ∧ graf (-(1 / 2)) 3 ∩ osY = {(0, 3)} ∧
    graf (-(1 / 2)) 3 ∩ osX = {(6, 0)} := by
  have h : -((3:ℝ) / -(1 / 2)) = 6 := by norm_num
  have h1 := nicla_formula (-(1 / 2)) 3 (by norm_num)
  have h2 := graf_osX (-(1 / 2)) 3 (by norm_num)
  rw [h] at h1 h2
  exact ⟨h1, graf_osY _ _, h2⟩

/-- Povzetek, Pogoste napake: splošno pravilo – pri k > 0 funkcija y = kx + n narašča, pri k < 0 pada.
trditev: MAT-OS-9/graf-linearne-funkcije#negativen-k-pada
besedilo: »Negativen $k$ pomeni padajočo premico.« -/
theorem narasca_pada (k n : ℝ) :
    (0 < k → StrictMono (fun x : ℝ => k * x + n)) ∧ (k < 0 → StrictAnti (fun x : ℝ => k * x + n)) := by
  refine ⟨fun hk a b hab => ?_, fun hk a b hab => ?_⟩
  · show k * a + n < k * b + n
    nlinarith
  · show k * b + n < k * a + n
    nlinarith
/-- Predpostavke trditve `narasca_pada` se dajo izpolniti. -/
example := And.intro ((narasca_pada 2 1).1 (by norm_num)) ((narasca_pada (-2) 4).2 (by norm_num))

/-! ## Primer 3 -/

/-- Primer 3, obrazec: x je ničla (graf ima nad x višino 0) natanko tedaj, ko reši kx + n = 0; pri k ≠ 0 je natanko ena.
trditev: MAT-OS-9/graf-linearne-funkcije#primer3-obrazec
besedilo: »$y = kx + n$; ničla je rešitev enačbe $kx + n = 0$.« -/
theorem primer3_obrazec (k n : ℝ) :
    (∀ x, (∃ y, (x, y) ∈ graf k n ∧ y = 0) ↔ k * x + n = 0) ∧ (k ≠ 0 → ∃! x, k * x + n = 0) := by
  refine ⟨fun x => ⟨?_, fun h => ⟨0, h.symm, rfl⟩⟩, nicla_enolicna k n⟩
  rintro ⟨y, h, rfl⟩; exact ((na_grafu k n x 0).1 h).symm

/-- Predpostavka v trditvi `primer3_obrazec` se da izpolniti (k = −1,5, n = 60). -/
example := (primer3_obrazec (-1.5) 60).2 (by norm_num)

/-- Primer 3, korak 1: linearna funkcija y = kx + n z višino 60 pri x = 0 in padcem 1,5 m vsako sekundo je
natanko y = −1,5x + 60 (k in n sta s temi podatki enolično določena).
trditev: MAT-OS-9/graf-linearne-funkcije#primer3-predpis
besedilo: »Pri $x = 0$ je višina $60\,\mathrm{m}$, zato $n = 60$. Višina vsako sekundo pade za $1{,}5\,\mathrm{m}$, zato $k = -1{,}5$. Predpis: $y = -1{,}5x + 60$.« -/
theorem primer3_predpis (k n : ℝ) :
    (k * 0 + n = 60 ∧ ∀ x : ℝ, (k * (x + 1) + n) - (k * x + n) = -1.5) ↔ (k = -1.5 ∧ n = 60) := by
  constructor
  · rintro ⟨h0, h1⟩
    have := h1 0
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩
    exact ⟨by norm_num, fun x => by ring⟩

/-- Primer 3, korak 2: −1,5x + 60 = 0 ⇔ −1,5x = −60 ⇔ x = 40 (pristanek po 40 s).
trditev: MAT-OS-9/graf-linearne-funkcije#primer3-nicla
besedilo: »Dobimo $-1{,}5x = -60$ in $x = 40$.« -/
theorem primer3_nicla (x : ℝ) : -1.5 * x + 60 = 0 ↔ x = 40 := by
  calc -1.5 * x + 60 = 0 ↔ -1.5 * x = -60 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 40 := ⟨fun h => by norm_num at h ⊢; linarith, fun h => by norm_num [h]⟩

/-- Primer 3, korak 3: višina ni negativna natanko za x ≤ 40 (daljica od (0, 60) do (40, 0)).
trditev: MAT-OS-9/graf-linearne-funkcije#primer3-daljica
besedilo: »smisel imajo le časi od $0$ do $40\,\mathrm{s}$, zato narišemo daljico od $(0, 60)$ do $(40, 0)$« -/
theorem primer3_daljica (x : ℝ) : 0 ≤ -1.5 * x + 60 ↔ x ≤ 40 :=
  ⟨fun h => by norm_num at h; linarith, fun h => by norm_num; linarith⟩

/-- Primer 3, Premisli: −1,5x + 60 = 15 ⇔ −1,5x = 15 − 60 = −45 ⇔ x = 30 (10 s pred pristankom).
trditev: MAT-OS-9/graf-linearne-funkcije#primer3-15
besedilo: »$-1{,}5x = 15 - 60 = -45$, zato $x = 30$.« -/
theorem primer3_15 (x : ℝ) : -1.5 * x + 60 = 15 ↔ x = 30 := by
  calc -1.5 * x + 60 = 15 ↔ -1.5 * x = 15 - 60 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ -1.5 * x = -45 := by norm_num
    _ ↔ x = 30 := ⟨fun h => by norm_num at h ⊢; linarith, fun h => by norm_num [h]⟩

/-- Primer 3, Premisli (preizkus): −1,5·30 + 60 = −45 + 60 = 15; 40 − 30 = 10.
trditev: MAT-OS-9/graf-linearne-funkcije#primer3-preizkus
besedilo: »po $30\,\mathrm{s}$, $10\,\mathrm{s}$ pred pristankom. Preizkus: $-1{,}5 \cdot 30 + 60 = -45 + 60 = 15$.« -/
theorem primer3_preizkus : (-1.5 : ℝ) * 30 + 60 = 15 ∧ (40:ℝ) - 30 = 10 := by
  refine ⟨?_, by norm_num⟩
  calc (-1.5 : ℝ) * 30 + 60 = -45 + 60 := by norm_num
    _ = 15 := by norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake (predznak ničle): 2x − 6 = 0 ⇔ 2x = 6 ⇔ x = 3; −6 in −3 nista ničli; preizkus 2·3 − 6 = 0.
trditev: MAT-OS-9/graf-linearne-funkcije#napaka-predznak
besedilo: »Iz enačbe $2x - 6 = 0$ sledi $2x = 6$ in $x = 3$. Popravek: enačbo vedno reši korak za korakom in naredi preizkus: $2 \cdot 3 - 6 = 0$.« -/
theorem napaka_predznak (x : ℝ) :
    (2 * x - 6 = 0 ↔ x = 3) ∧ (2:ℝ) * (-6) - 6 ≠ 0 ∧ (2:ℝ) * (-3) - 6 ≠ 0 ∧ (2:ℝ) * 3 - 6 = 0 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  calc 2 * x - 6 = 0 ↔ 2 * x = 6 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 3 := ⟨fun h => by linarith, fun h => by linarith⟩

/-! ## Povzetek -/

/-- Povzetek: graf y = kx + n je premica skozi poljubni dve svoji različni točki A in B (dovolj sta dve točki); tretja točka je
na narisani premici natanko tedaj, ko ustreza predpisu (preizkus).
trditev: MAT-OS-9/graf-linearne-funkcije#povzetek-dve-tocki
besedilo: »Graf $y = kx + n$ je premica: dovolj sta dve točki, tretja je preizkus.« -/
theorem povzetek_dve_tocki (k n : ℝ) (A B : ℝ × ℝ) (hA : A ∈ graf k n) (hB : B ∈ graf k n) (h : A ≠ B) :
    graf k n = (line[ℝ, A, B] : Set (ℝ × ℝ)) ∧ ∀ x y : ℝ, (x, y) ∈ line[ℝ, A, B] ↔ y = k * x + n := by
  obtain ⟨a, a'⟩ := A
  obtain ⟨b, b'⟩ := B
  have hA' : a' = f k n a := hA
  have hB' : b' = f k n b := hB
  subst hA' hB'
  have hab : a ≠ b := fun e => h (by rw [e])
  have H := graf_line k n a b hab
  exact ⟨H, fun x y => by rw [← SetLike.mem_coe, ← H, na_grafu]⟩
/-- Predpostavke trditve `povzetek_dve_tocki` se dajo izpolniti (y = −2x + 4, točki (0, 4) in (2, 0)). -/
example := povzetek_dve_tocki (-2) 4 (0, 4) (2, 0) ((na_grafu _ _ _ _).2 (by norm_num))
  ((na_grafu _ _ _ _).2 (by norm_num)) (fun h => by have := congrArg Prod.fst h; norm_num at this)

/-- Povzetek: stopnica iz (0, n) za 1 v desno in k navzgor pripelje na graf; pri k > 0 je druga točka višje, pri k < 0 nižje.
trditev: MAT-OS-9/graf-linearne-funkcije#povzetek-stopnica
besedilo: »Hitro risanje: iz $(0, n)$ naredi stopnico $1$ v desno in $k$ navzgor (pri $k < 0$ navzdol).« -/
theorem povzetek_stopnica (k n : ℝ) : (0, n) ∈ graf k n ∧ (0 + 1, n + k) ∈ graf k n ∧ (k > 0 → n + k > n) ∧
    (k < 0 → n + k < n) := by
  simp only [na_grafu]
  exact ⟨by ring, by ring, fun h => by linarith, fun h => by linarith⟩

/-- Predpostavki v trditvi `povzetek_stopnica` se dasta izpolniti (k = 2 in k = −2). -/
example := And.intro ((povzetek_stopnica 2 1).2.2.1 (by norm_num)) ((povzetek_stopnica (-2) 4).2.2.2 (by norm_num))

/-- Povzetek, posebni primeri: pri k = 0, n ≠ 0 je množica ničel prazna, pri k = n = 0 je to vsa ℝ, pri n = 0, k ≠ 0 pa {0}.
trditev: MAT-OS-9/graf-linearne-funkcije#povzetek-posebni
besedilo: »Pri $k = 0$, $n \ne 0$ ničle ni; pri $k = 0$, $n = 0$ je vsak $x$ ničla; pri $n = 0$, $k \ne 0$ je ničla $0$.« -/
theorem povzetek_posebni : (∀ n : ℝ, n ≠ 0 → {x : ℝ | f 0 n x = 0} = ∅) ∧ {x : ℝ | f 0 0 x = 0} = Set.univ ∧
    (∀ k : ℝ, k ≠ 0 → {x : ℝ | f k 0 x = 0} = {0}) := by
  refine ⟨fun n hn => ?_, ?_, fun k hk => ?_⟩
  · exact Set.eq_empty_iff_forall_notMem.2 fun x => brez_nicle n hn x
  · exact Set.eq_univ_iff_forall.2 vse_nicle
  · have := nicla_formula k 0 hk
    rwa [zero_div, neg_zero] at this

/-- Predpostavki v trditvi `povzetek_posebni` se dasta izpolniti (n = 3, k = 2). -/
example := And.intro (povzetek_posebni.1 3 (by norm_num)) (povzetek_posebni.2.2 2 (by norm_num))

/-! ## Na sliki -/

/-- Na sliki: pri k = 1 je ničla −n; če n povečaš za 1, se ničla premakne za 1 v levo.
trditev: MAT-OS-9/graf-linearne-funkcije#slika-premik
besedilo: »Za $1$ v levo, ker je ničla $-n$.« -/
theorem slika_premik (n : ℝ) : -(n + 1) / 1 = -n / 1 - 1 := by ring

/-- Na sliki: pri k ≠ 0 je ničla vedno edina točka (−n/k, 0) na osi x; pri k = 0 je graf vodoraven (y = n) in funkcija nima ene
same ničle, ki bi jo lahko označili.
trditev: MAT-OS-9/graf-linearne-funkcije#slika-nicla
besedilo: »Ničla na sliki se vedno ujema z $-\dfrac{n}{k}$. Pri $k = 0$ točka ničle izgine, ker je premica vodoravna.« -/
theorem slika_nicla (n : ℝ) : (∀ k : ℝ, k ≠ 0 → graf k n ∩ osX = {(-(n / k), 0)}) ∧ graf 0 n = {T | T.2 = n} ∧
    ¬ ∃! x, f 0 n x = 0 := by
  refine ⟨fun k hk => graf_osX k n hk, ?_, ?_⟩
  · ext ⟨x, y⟩; rw [na_grafu, zero_mul, zero_add]; rfl
  · rintro ⟨x, hx, h⟩
    have h1 : f 0 n x = 0 := hx
    have h2 := h (x + 1) (by show f 0 n (x + 1) = 0; unfold f at h1 ⊢; linarith)
    linarith

/-- Predpostavka v trditvi `slika_nicla` se da izpolniti (k = 1, n = 2). -/
example := (slika_nicla 2).1 1 (by norm_num)

/-- Na sliki: pri stalnem n ≠ 0 je ničla bolj strme premice bližje osi y (|k₁| < |k₂|, k₁ ≠ 0 ⇒
|−n/k₂| < |−n/k₁|).
trditev: MAT-OS-9/graf-linearne-funkcije#slika-strmejsa
besedilo: »Če je $n \ne 0$, se ničla pri bolj strmi premici približa osi $y$.« -/
theorem slika_strmejsa (n k₁ k₂ : ℝ) (hn : n ≠ 0) (hk₁ : k₁ ≠ 0) (hk : |k₁| < |k₂|) :
    |-n / k₂| < |-n / k₁| := by
  have h1 : 0 < |k₁| := abs_pos.mpr hk₁
  have hn' : 0 < |n| := abs_pos.mpr hn
  rw [abs_div, abs_div, abs_neg]
  exact div_lt_div_of_pos_left hn' h1 hk

/-- Predpostavke `slika_strmejsa` se dajo izpolniti (n = 2, k₁ = 1, k₂ = 2). -/
example := slika_strmejsa 2 1 2 (by norm_num) (by norm_num) (by norm_num)

/-! ## Bolj natančno -/

/-- Bolj natančno: za vsak par točk grafa z x₁ ≠ x₂ je (y₂ − y₁)/(x₂ − x₁) = k.
trditev: MAT-OS-9/graf-linearne-funkcije#kolicnik
besedilo: »za vsak par točk $(x_1, y_1)$ in $(x_2, y_2)$ na grafu, kjer je $x_2 \ne x_1$, razmerje $\dfrac{y_2 - y_1}{x_2 - x_1}$ enako $k$« -/
theorem kolicnik (k n x₁ x₂ : ℝ) (h : x₁ ≠ x₂) :
    ((k * x₂ + n) - (k * x₁ + n)) / (x₂ - x₁) = k := by
  have hx : x₂ - x₁ ≠ 0 := sub_ne_zero.mpr (Ne.symm h)
  calc ((k * x₂ + n) - (k * x₁ + n)) / (x₂ - x₁) = k * (x₂ - x₁) / (x₂ - x₁) := by ring
    _ = k := mul_div_cancel_right₀ k hx

/-- Predpostavka `kolicnik` se da izpolniti (x₁ = 0, x₂ = 1). -/
example := kolicnik (-2) 4 0 1 (by norm_num)

/-- Bolj natančno: vsaka nenavpična premica ax + by = c (b ≠ 0) je graf linearne funkcije y = kx + n.
trditev: MAT-OS-9/graf-linearne-funkcije#nenavpicna
besedilo: »Vsaka nenavpična premica je graf neke linearne funkcije.« -/
theorem nenavpicna (a b c : ℝ) (hb : b ≠ 0) :
    ∃ k n : ℝ, ∀ x y : ℝ, a * x + b * y = c ↔ y = k * x + n := by
  refine ⟨-a / b, c / b, fun x y => ?_⟩
  constructor
  · intro h
    field_simp
    linarith
  · intro h
    rw [h]
    field_simp
    ring

/-- Predpostavka `nenavpicna` se da izpolniti (b = 1). -/
example := nenavpicna 2 1 4 (by norm_num)

/-- Bolj natančno: navpična premica x = 2 ni graf nobene funkcije (ni f, da bi bilo x = 2 ⇔ y = f(x)).
trditev: MAT-OS-9/graf-linearne-funkcije#navpicna-ni-graf
besedilo: »Navpična premica, na primer skozi vse točke z $x = 2$, pa ni graf funkcije« -/
theorem navpicna_ni_graf : ¬ ∃ f : ℝ → ℝ, ∀ x y : ℝ, x = 2 ↔ y = f x := by
  rintro ⟨f, hf⟩
  have h1 := (hf 2 (f 2 + 1)).mp rfl
  linarith

/-! ## Preveri se -/

/-- Preveri se 1: y = 3x − 6 narašča (k = 3 > 0), seka os y v (0, −6), edina ničla je 2 (os x v (2, 0));
−2 ni ničla.
trditev: MAT-OS-9/graf-linearne-funkcije#preveri1
besedilo: »$k = 3 > 0$, zato narašča. Pri $x = 0$ je $y = -6$, ničla pa je rešitev $3x - 6 = 0$, torej $x = 2$.« -/
theorem preveri1 :
    StrictMono (fun x : ℝ => 3 * x - 6) ∧ (3:ℝ) * 0 - 6 = -6 ∧ (∀ x : ℝ, 3 * x - 6 = 0 ↔ x = 2) ∧
      (3:ℝ) * (-2) - 6 ≠ 0 := by
  refine ⟨fun a b hab => ?_, by norm_num, fun x => ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩
  show 3 * a - 6 < 3 * b - 6
  linarith

/-- Preveri se 1, napačna izbira (0, 3): na osi y je x = 0 in y = n = −6, zato graf y = 3x − 6 seka os y v (0, −6), točka
(0, 3) pa ni na njem.
trditev: MAT-OS-9/graf-linearne-funkcije#preveri1-kn
besedilo: »Točka $(0, 3)$ nastane z zamenjavo $k$ in $n$. Na osi $y$ je $x = 0$, takrat je $y = n = -6$.« -/
theorem preveri1_kn : (∀ x, f 3 (-6) x = 3 * x - 6) ∧ (∀ x y, (x, y) ∈ graf 3 (-6) ∩ osY ↔ x = 0 ∧ y = -6) ∧
    (0, 3) ∉ graf 3 (-6) := by
  refine ⟨fun x => by unfold f; ring, fun x y => ?_, ?_⟩
  · rw [graf_osY, Set.mem_singleton_iff, Prod.mk.injEq]
  · rw [na_grafu]; norm_num

/-- Preveri se 1, napačen predznak ničle: 3x − 6 = 0 ↔ 3x = 6 ↔ x = 2; (−2, 0) ni na grafu.
trditev: MAT-OS-9/graf-linearne-funkcije#preveri1-nicla
besedilo: »Napačen predznak ničle: iz $3x - 6 = 0$ sledi $3x = 6$ in $x = 2$.« -/
theorem preveri1_nicla (x : ℝ) : (3 * x - 6 = 0 ↔ 3 * x = 6) ∧ (3 * x = 6 ↔ x = 2) ∧ (-2, 0) ∉ graf 3 (-6) := by
  refine ⟨by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith, ?_⟩
  rw [na_grafu]; norm_num

/-- Preveri se 2, napačna ničla 3: vsaka vrednost funkcije y = 3 je 3, tudi pri x = 3, zato 3 ni ničla.
trditev: MAT-OS-9/graf-linearne-funkcije#preveri2-tri
besedilo: »Število $3$ je vrednost $y$, ne $x$. Pri $x = 3$ je $y = 3$, ne $0$.« -/
theorem preveri2_tri : (∀ x, f 0 3 x = 3) ∧ f 0 3 3 = 3 ∧ f 0 3 3 ≠ 0 := by
  have h : ∀ x, f 0 3 x = 3 := fun x => by unfold f; ring
  exact ⟨h, h 3, by rw [h]; norm_num⟩

/-- Preveri se 2, napačna ničla 0: pri x = 0 je y = 3 ≠ 0; k = 0 pove natanko to, da je funkcija konstantna (premica je
vodoravna).
trditev: MAT-OS-9/graf-linearne-funkcije#preveri2-nic
besedilo: »Pri $x = 0$ je $y = 3$, ne $0$. $k = 0$ pove le, da je premica vodoravna.« -/
theorem preveri2_nic : f 0 3 0 = 3 ∧ f 0 3 0 ≠ 0 ∧ ∀ k n, (∀ x, f k n x = f k n 0) ↔ k = 0 := by
  unfold f
  refine ⟨by norm_num, by norm_num, fun k n => ⟨fun h => ?_, ?_⟩⟩
  · have := h 1; linarith
  · rintro rfl x; ring

/-- Preveri se 2: neskončno ničel ima linearna funkcija natanko pri k = 0 in n = 0; tedaj je njen graf os x.
trditev: MAT-OS-9/graf-linearne-funkcije#preveri2-neskoncno
besedilo: »Neskončno ničel ima le $y = 0$ ($k = 0$ in $n = 0$), ko graf leži na osi $x$.« -/
theorem preveri2_neskoncno (k n : ℝ) :
    ({x : ℝ | f k n x = 0}.Infinite ↔ k = 0 ∧ n = 0) ∧ (graf k n = osX ↔ k = 0 ∧ n = 0) := by
  have hg : k = 0 ∧ n = 0 → graf k n = osX := by
    rintro ⟨rfl, rfl⟩
    ext ⟨x, y⟩; rw [na_grafu, zero_mul, zero_add]; rfl
  refine ⟨⟨fun h => ?_, ?_⟩, fun h => ?_, hg⟩
  · by_cases hk : k = 0
    · refine ⟨hk, ?_⟩
      by_contra hn
      rw [hk, povzetek_posebni.1 n hn] at h
      exact Set.not_infinite.2 Set.finite_empty h
    · rw [nicla_formula k n hk] at h
      exact absurd (Set.finite_singleton _) h
  · rintro ⟨rfl, rfl⟩
    rw [povzetek_posebni.2.1]; exact Set.infinite_univ
  · have h0 : ((0:ℝ), (0:ℝ)) ∈ graf k n := h ▸ rfl
    have h1 : ((1:ℝ), (0:ℝ)) ∈ graf k n := h ▸ rfl
    rw [na_grafu] at h0 h1
    constructor <;> linarith

/-- Preveri se 2: pri k = 0 in n = 3 je graf vodoravna premica y = 3, 3 enote nad osjo x (3 > 0); vrednost 0 ni nikoli
dosežena in osi x ne seka.
trditev: MAT-OS-9/graf-linearne-funkcije#preveri2
besedilo: »Pri $k = 0$ in $n = 3 \ne 0$ je graf vodoravna premica $3$ enote nad osjo $x$. Vrednost $y = 0$ ni nikoli dosežena.« -/
theorem preveri2 : graf 0 3 = {T | T.2 = 3} ∧ (3:ℝ) - 0 = 3 ∧ (3:ℝ) > 0 ∧ (∀ x, f 0 3 x ≠ 0) ∧ graf 0 3 ∩ osX = ∅ := by
  have h : ∀ x, f 0 3 x ≠ 0 := fun x => by rw [preveri2_tri.1]; norm_num
  refine ⟨(slika_nicla 3).2.1, by norm_num, by norm_num, h, Set.eq_empty_iff_forall_notMem.2 ?_⟩
  rintro ⟨x, y⟩ ⟨h1, h2⟩
  exact h x ((show y = f 0 3 x from h1).symm.trans h2)

/-- Preveri se 3: ničla y = 2x + n je 3 natanko pri n = −6; pri n = −3 bi bila ničla 1,5.
trditev: MAT-OS-9/graf-linearne-funkcije#preveri3
besedilo: »Pri $x = 3$ je $y = 0$: iz enačbe $2 \cdot 3 + n = 0$ sledi $n = -6$.« -/
theorem preveri3 (n : ℝ) : (2 * 3 + n = 0 ↔ n = -6) ∧ (∀ x : ℝ, 2 * x + -3 = 0 ↔ x = 1.5) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, fun x => ⟨fun h => ?_, fun h => ?_⟩⟩
  · norm_num; linarith
  · norm_num [h]

/-- Preveri se 3, napačen n = 6: 2 · 3 + n = 0 da n = −6, pri n = 6 pa 3 ni ničla.
trditev: MAT-OS-9/graf-linearne-funkcije#preveri3-predznak
besedilo: »Iz enačbe $2 \cdot 3 + n = 0$ sledi $n = -6$; predznak se pri prenosu na drugo stran spremeni.« -/
theorem preveri3_predznak (n : ℝ) : (f 2 n 3 = 2 * 3 + n) ∧ (2 * 3 + n = 0 ↔ n = -6) ∧ f 2 6 3 ≠ 0 := by
  unfold f
  exact ⟨rfl, by constructor <;> intro h <;> linarith, by norm_num⟩

/-- Preveri se 3, napačen n = 3: ničla je x točke grafa z y = 0, n pa y točke z x = 0; pri y = 2x + 3 je n = 3, ničla pa −1,5.
trditev: MAT-OS-9/graf-linearne-funkcije#preveri3-zacetna
besedilo: »Ničla ni začetna vrednost. Ničla je $x$ pri $y = 0$, $n$ pa $y$ pri $x = 0$.« -/
theorem preveri3_zacetna (k n : ℝ) :
    (∀ x, (x, 0) ∈ graf k n ↔ f k n x = 0) ∧ (∀ y, (0, y) ∈ graf k n ↔ y = n) ∧
    (∀ x, (x, 0) ∈ graf 2 3 ↔ x = -1.5) ∧ (3, 0) ∉ graf 2 3 := by
  simp only [na_grafu]
  refine ⟨fun x => eq_comm, fun y => by rw [mul_zero, zero_add], fun x => ?_, by norm_num⟩
  norm_num
  constructor <;> intro h <;> linarith

/-- Preveri se 3, napačen n = −3: ničla pri k = 2 je −n/2, ne −n (razen pri n = 0); pri n = −3 je ničla 1,5.
trditev: MAT-OS-9/graf-linearne-funkcije#preveri3-minus-n
besedilo: »Ničla ni $-n$, ampak $-\dfrac{n}{k}$. Pri $n = -3$ bi bila ničla $1{,}5$.« -/
theorem preveri3_minus_n : (∀ k n : ℝ, k ≠ 0 → {x : ℝ | f k n x = 0} = {-(n / k)}) ∧
    {x : ℝ | f 2 (-3) x = 0} = {1.5} ∧ f 2 (-3) (-(-3)) ≠ 0 := by
  refine ⟨nicla_formula, ?_, by unfold f; norm_num⟩
  rw [nicla_formula 2 (-3) (by norm_num)]; norm_num

/-- Predpostavka v trditvi `preveri3_minus_n` se da izpolniti (k = 2, n = −3). -/
example := preveri3_minus_n.1 2 (-3) (by norm_num)

/-- Preveri se 4: −2,4x + 250 = 0 ⇔ x = 250/2,4; to je približno 104 (|250/2,4 − 104| < 1/2), torej
približno 100 s (100 < 250/2,4 < 105); 250·2,4 = 600 (napačen odgovor).
trditev: MAT-OS-9/graf-linearne-funkcije#preveri4
besedilo: »ničla je $x = \dfrac{250}{2{,}4} \approx 104$, torej približno $100\,\mathrm{s}$« -/
theorem preveri4 (x : ℝ) :
    (-2.4 * x + 250 = 0 ↔ x = 250 / 2.4) ∧ |(250:ℝ) / 2.4 - 104| < 1 / 2 ∧
      (100:ℝ) < 250 / 2.4 ∧ (250:ℝ) / 2.4 < 105 ∧ (250:ℝ) * 2.4 = 600 := by
  refine ⟨?_, by norm_num [abs_lt], by norm_num, by norm_num, by norm_num⟩
  rw [eq_div_iff (by norm_num)]
  constructor <;> intro h <;> linarith

/-- Preveri se 4, napačnih 600 s: ničla je rešitev −2,4x + 250 = 0, dobimo jo z deljenjem 250 : 2,4; zmnožek
250 · 2,4 = 600 enačbe ne reši.
trditev: MAT-OS-9/graf-linearne-funkcije#preveri4-zmnozek
besedilo: »Zmnožil si $250 \cdot 2{,}4$. Ničla je rešitev $-2{,}4x + 250 = 0$, torej deljenje.« -/
theorem preveri4_zmnozek : (∀ x : ℝ, -2.4 * x + 250 = 0 ↔ x = 250 / 2.4) ∧ (250:ℝ) * 2.4 = 600 ∧
    (-2.4:ℝ) * 600 + 250 ≠ 0 := ⟨fun x => (preveri4 x).1, by norm_num, by norm_num⟩

/-- Preveri se 4, napačnih 250 s: 250 je začetna vrednost (višina pri x = 0), pri x = 250 pa višina ni 0.
trditev: MAT-OS-9/graf-linearne-funkcije#preveri4-zacetna
besedilo: »$250$ je začetna vrednost $n$ (višina pri $x = 0$), ne ničla.« -/
theorem preveri4_zacetna : f (-2.4) 250 0 = 250 ∧ f (-2.4) 250 250 ≠ 0 := by unfold f; norm_num

/-- Preveri se 5: −40x + 1200 = 0 ⇔ 40x = 1200 ⇔ x = 30; −1200/(−40) = 30; 1200 − 40 = 1160 in
1200·40 = 48 000 (napačna odgovora).
trditev: MAT-OS-9/graf-linearne-funkcije#preveri5
besedilo: »Iz enačbe $-40x + 1200 = 0$ sledi $40x = 1200$ in $x = 30$.« -/
theorem preveri5 (x : ℝ) :
    (-40 * x + 1200 = 0 ↔ x = 30) ∧ -(1200:ℝ) / (-40) = 30 ∧ (1200:ℝ) - 40 = 1160 ∧
      (1200:ℝ) * 40 = 48000 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  calc -40 * x + 1200 = 0 ↔ 40 * x = 1200 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 30 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Preveri se 5, napačnih −30 s: ničla −n/k = −(1200/(−40)) = 30 je edina; −30 ni ničla in je negativen čas.
trditev: MAT-OS-9/graf-linearne-funkcije#preveri5-predznak
besedilo: »Izgubljen predznak: $x = -\dfrac{n}{k} = -\dfrac{1200}{-40} = 30$. Čas tu ne more biti negativen.« -/
theorem preveri5_predznak : {x : ℝ | f (-40) 1200 x = 0} = {-(1200 / -40)} ∧ -((1200:ℝ) / -40) = 30 ∧
    f (-40) 1200 (-30) ≠ 0 ∧ (-30:ℝ) < 0 :=
  ⟨nicla_formula (-40) 1200 (by norm_num), by norm_num, by unfold f; norm_num, by norm_num⟩

end Evklid.Lekcije.MAT_OS_9.GrafLinearneFunkcije
