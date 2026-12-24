/-
vir: content/lessons/MAT-SS-1/linearna-funkcija.md
sha256: 9e2ea2b8a95b48b5281a4b3758137f7d7507a3f646477beb03293f23f671a9b8
Model: funkcija f(x) = kx + n je `lin k n : ℝ → ℝ`, njen graf množica točk (x, y) ∈ ℝ × ℝ z y = f(x), osi sta množici točk
z y = 0 oziroma x = 0. »Graf je premica« pomeni: graf je množica točk A + t(B − A), t ∈ ℝ, za poljubni različni točki A, B grafa.
»Strmejša premica« je dokazana kot |k₁| < |k₂| ⇒ |k₁h| < |k₂h| (večja sprememba y pri istem premiku x ≠ 0); »premica se vrti
okoli (0, n)« kot: vse premice z istim n gredo skozi (0, n), dve z različnima k imata skupno samo to točko. »Enaka sprememba na
enoto ⇒ linearna« je dokazana kot: enak količnik sprememb za vsak par točk ⇒ f(x) = cx + f(0) (samo enaka sprememba pri koraku 1
linearnosti ne zagotavlja). Naročnina in kartica sta zaporedji (cena m GB, stanje po d dneh) z začetno vrednostjo in stalnim
prirastkom. Ploščina trikotnika (Naloga 1) je ploščinska mera točk z 0 < x, 0 < y < f(x). Približki so |točna − približek| ≤ pol
enote zadnjega mesta. Enote (€, GB, km, l, %) so izpuščene; decimalna števila so točna racionalna števila v ℝ.
Ni v Leanu: risbe, drsniki in simulacija; gole definicije in poimenovanja (linearna funkcija, smerni koeficient, začetna vrednost,
neodvisna/odvisna spremenljivka) ter glava tabele v Povzetku; navodila in postopki (Recept, »nariši«, »vedno preveri«, »ničlo
dobiš iz f(x) = 0«); besedila nalog, vprašanja, ponujeni odgovori in točkovanje; pomen količin v zgodbah (cena, baterija, gorivo,
hoja) razen v zgornjih modelih; stavek »če se spreminja vedno hitreje ali počasneje, ni linearna«.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.LinearnaFunkcija

/-! ## Definicije -/

/-- Linearna funkcija f(x) = kx + n. -/
def lin (k n : ℝ) : ℝ → ℝ := fun x => k * x + n

/-- Graf funkcije f: množica točk (x, y) ravnine z y = f(x). -/
def graf (f : ℝ → ℝ) : Set (ℝ × ℝ) := {p | p.2 = f p.1}

/-- Os x: točke z y = 0. -/
def osX : Set (ℝ × ℝ) := {p | p.2 = 0}

/-- Os y: točke z x = 0. -/
def osY : Set (ℝ × ℝ) := {p | p.1 = 0}

/-- Pomožno: točka (x, y) je na grafu f(x) = kx + n natanko tedaj, ko je y = kx + n.
pomozno – orodje (razvije definicijo grafa) -/
theorem na_grafu (k n x y : ℝ) : (x, y) ∈ graf (lin k n) ↔ y = k * x + n := Iff.rfl

/-- Pomožno: graf seka os y natanko v (0, n).
pomozno – orodje (presečišče z osjo y kot množica) -/
theorem presek_osY (k n : ℝ) : graf (lin k n) ∩ osY = {(0, n)} := by
  ext ⟨x, y⟩
  simp only [Set.mem_inter_iff, na_grafu, osY, Set.mem_ofPred_eq, Set.mem_singleton_iff, Prod.mk.injEq]
  constructor
  · rintro ⟨h, rfl⟩; exact ⟨rfl, by linarith⟩
  · rintro ⟨rfl, rfl⟩; exact ⟨by ring, rfl⟩

/-- Pomožno: pri k ≠ 0 graf seka os x natanko v (−n/k, 0).
pomozno – orodje (presečišče z osjo x kot množica) -/
theorem presek_osX (k n : ℝ) (hk : k ≠ 0) : graf (lin k n) ∩ osX = {(-n / k, 0)} := by
  ext ⟨x, y⟩
  simp only [Set.mem_inter_iff, na_grafu, osX, Set.mem_ofPred_eq, Set.mem_singleton_iff, Prod.mk.injEq]
  rw [eq_div_iff hk]
  constructor
  · rintro ⟨h, rfl⟩; exact ⟨by linarith, rfl⟩
  · rintro ⟨h, rfl⟩; exact ⟨by linarith, rfl⟩

/-- Pomožno: premica skozi dani točki z x₁ ≠ x₂ ima natanko k = (y₂ − y₁)/(x₂ − x₁), n = y₁ − kx₁.
pomozno – orodje (enačbi za k in n iz dveh točk) -/
theorem skozi_tocki (k n x₁ y₁ x₂ y₂ : ℝ) (h : x₁ ≠ x₂) :
    ((x₁, y₁) ∈ graf (lin k n) ∧ (x₂, y₂) ∈ graf (lin k n)) ↔
      (k = (y₂ - y₁) / (x₂ - x₁) ∧ n = y₁ - k * x₁) := by
  have hx : x₂ - x₁ ≠ 0 := sub_ne_zero.mpr (Ne.symm h)
  simp only [na_grafu]
  rw [eq_div_iff hx]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨by linarith, by linarith⟩
  · rintro ⟨h1, h2⟩; exact ⟨by linarith, by linarith⟩

/-! ## Uvod -/

/-- Zakaj se tega učimo: paket y = 2x + 5 stane pri 3 GB 11 €, pri 7 GB 19 €.
trditev: MAT-SS-1/linearna-funkcija#uvod-cene
besedilo: »Hitro izračunaš $11\,\text{€}$ in $19\,\text{€}$.« -/
theorem uvod_cene : (2:ℝ) * 3 + 5 = 11 ∧ (2:ℝ) * 7 + 5 = 19 := by norm_num

/-- Zakaj se tega učimo: vsak dodatni GB doda enakih 2 € (sprememba pri x + 1 je vedno 2).
trditev: MAT-SS-1/linearna-funkcija#uvod-enakomerno
besedilo: »Vsak dodatni GB doda enakih $2\,\text{€}$, zato cena raste enakomerno.« -/
theorem uvod_enakomerno (x : ℝ) : (2 * (x + 1) + 5) - (2 * x + 5) = 2 := by ring

/-! ## Razlaga 1 in 2: definicija, k in n -/

/-- Razlaga 1, hitri preizkus: y = 3x² + 1 ni linearna funkcija (ni k, n, da bi bilo 3x² + 1 = kx + n
za vse x).
trditev: MAT-SS-1/linearna-funkcija#kvadrat-ni-linearna
besedilo: »Ne, ker $x$ nastopa s kvadratom.« -/
theorem kvadrat_ni_linearna : ¬ ∃ k n : ℝ, ∀ x : ℝ, 3 * x ^ 2 + 1 = k * x + n := by
  rintro ⟨k, n, h⟩
  have h0 := h 0
  have h1 := h 1
  have h2 := h (-1)
  norm_num at h0 h1 h2
  linarith

/-- Razlaga 1: paket (5 € pri 0 GB, vsak GB doda 2 €) je med vsemi linearnimi funkcijami natanko y = 2x + 5.
trditev: MAT-SS-1/linearna-funkcija#cena-paketa
besedilo: »Cena paketa iz uvoda je $y = 2x + 5$« -/
theorem cena_paketa (k n : ℝ) :
    (lin k n 0 = 5 ∧ ∀ x : ℝ, lin k n (x + 1) = lin k n x + 2) ↔ lin k n = fun x => 2 * x + 5 := by
  constructor
  · rintro ⟨h0, h1⟩
    have h2 := h1 0
    simp only [lin] at h0 h2
    have hk : k = 2 := by linarith
    have hn : n = 5 := by linarith
    subst hk hn; rfl
  · intro h
    rw [h]
    exact ⟨by norm_num, fun x => by ring⟩

/-- Razlaga 2 (pomen k): ko se x poveča za 1, se y = kx + n spremeni za k.
trditev: MAT-SS-1/linearna-funkcija#pomen-k
besedilo: »Pove, za koliko se spremeni $y$, ko se $x$ poveča za $1$.« -/
theorem pomen_k (k n x : ℝ) : (k * (x + 1) + n) - (k * x + n) = k := by ring

/-- Razlaga 2 (pomen n): pri x = 0 je y = n, graf seka os y v (0, n).
trditev: MAT-SS-1/linearna-funkcija#pomen-n
besedilo: »Pove, kolikšen je $y$ pri $x = 0$, torej kje graf seka os $y$: v točki $(0, n)$.« -/
theorem pomen_n (k n : ℝ) : k * 0 + n = n := by ring

/-- Razlaga 2: k in n sta s funkcijo natanko določena (če je kx + n = k'x + n' za vse x, je k = k', n = n').
Zato ju iz predpisa »preberemo«.
pomozno – lekcija k in n le prebere iz predpisa; enoličnosti koeficientov ne izreče -/
theorem koeficienta (k n k' n' : ℝ) (h : ∀ x : ℝ, k * x + n = k' * x + n') : k = k' ∧ n = n' := by
  have h0 := h 0
  have h1 := h 1
  constructor <;> linarith

/-- Predpostavka `koeficienta` se da izpolniti (k = k' = 2, n = n' = 5). -/
example : ∀ x : ℝ, 2 * x + 5 = 2 * x + 5 := fun _ => rfl

/-- Pomožno: predpis ax + b je enak kx + n natanko tedaj, ko je k = a in n = b.
pomozno – orodje (docstring »Pomožno«) za branje k in n iz predpisa -/
theorem preberi (a b k n : ℝ) : (∀ x : ℝ, a * x + b = k * x + n) ↔ (k = a ∧ n = b) := by
  constructor
  · intro h
    obtain ⟨h1, h2⟩ := koeficienta a b k n h
    exact ⟨h1.symm, h2.symm⟩
  · rintro ⟨rfl, rfl⟩ _
    rfl

/-- Razlaga 1: paket y = 2x + 5 ima k = 2 in n = 5.
trditev: MAT-SS-1/linearna-funkcija#paket-k-n
besedilo: »V paketu je $k = 2$: vsak GB doda $2\,\text{€}$.« -/
theorem paket_k_n (k n : ℝ) : (∀ x : ℝ, 2 * x + 5 = k * x + n) ↔ (k = 2 ∧ n = 5) := preberi 2 5 k n

/-- Razlaga 2, hitri preizkus: pri y = 0,5x + 8 je k = 0,5 in n = 8.
trditev: MAT-SS-1/linearna-funkcija#preizkus-k-n
besedilo: »$k = 0{,}5$; $n = 8$.« -/
theorem preizkus_k_n (k n : ℝ) : (∀ x : ℝ, 0.5 * x + 8 = k * x + n) ↔ (k = 0.5 ∧ n = 8) :=
  preberi 0.5 8 k n

/-! ## Razlaga 3: graf -/

/-- Razlaga 3: graf linearne funkcije je premica: za poljubni različni točki A, B grafa je graf natanko množica vseh točk
A + t(B − A), t ∈ ℝ, torej premica skozi A in B.
trditev: MAT-SS-1/linearna-funkcija#graf-premica
besedilo: »Graf linearne funkcije je **premica**.« -/
theorem graf_premica (k n : ℝ) (A B : ℝ × ℝ) (hA : A ∈ graf (lin k n)) (hB : B ∈ graf (lin k n)) (h : A ≠ B) :
    graf (lin k n) = {P | ∃ t : ℝ, P = A + t • (B - A)} := by
  obtain ⟨a₁, a₂⟩ := A
  obtain ⟨b₁, b₂⟩ := B
  rw [na_grafu] at hA hB
  have hd : b₁ - a₁ ≠ 0 := by
    intro h0
    have e : b₁ = a₁ := by linarith
    exact h (by rw [hA, hB, e])
  ext ⟨x, y⟩
  simp only [na_grafu, Set.mem_ofPred_eq, Prod.mk_sub_mk, Prod.smul_mk, Prod.mk_add_mk, Prod.mk.injEq, smul_eq_mul]
  constructor
  · intro hy
    have e : (x - a₁) / (b₁ - a₁) * (b₁ - a₁) = x - a₁ := div_mul_cancel₀ _ hd
    refine ⟨(x - a₁) / (b₁ - a₁), by linarith, ?_⟩
    rw [hy, hA, hB]; linear_combination -k * e
  · rintro ⟨t, rfl, rfl⟩
    rw [hA, hB]; ring
/-- Predpostavke trditve `graf_premica` se dajo izpolniti (paket y = 2x + 5, točki (0, 5) in (3, 11)). -/
example := graf_premica 2 5 (0, 5) (3, 11) (by rw [na_grafu]; norm_num) (by rw [na_grafu]; norm_num)
  (by norm_num)

/-- Razlaga 3: točke (0, 5), (3, 11) in (6, 17) ležijo na grafu y = 2x + 5 (pri 6 GB je cena 17 €).
trditev: MAT-SS-1/linearna-funkcija#graf-tocke
besedilo: »Točka $(6, 17)$, torej $17\,\text{€}$.« -/
theorem graf_tocke : (2:ℝ) * 0 + 5 = 5 ∧ (2:ℝ) * 3 + 5 = 11 ∧ (2:ℝ) * 6 + 5 = 17 := by norm_num

/-- Razlaga 3 in 5: dve točki z različnima abscisama natanko določata linearno funkcijo: obstaja natanko en
par (k, n), da gre y = kx + n skozi (x₁, y₁) in (x₂, y₂). Zato za risanje zadostujeta dve točki.
trditev: MAT-SS-1/linearna-funkcija#dve-tocki
besedilo: »Za risanje zadostujeta dve točki.« -/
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

/-- Predpostavka `dve_tocki` se da izpolniti (x₁ = 0, x₂ = 3). -/
example := dve_tocki 0 5 3 11 (by norm_num)

/-! ## Razlaga 4: lega premice -/

/-- Razlaga 4: pri k > 0 je funkcija naraščajoča.
trditev: MAT-SS-1/linearna-funkcija#narasca
besedilo: »$k > 0$: funkcija je **naraščajoča**« -/
theorem narasca (k n : ℝ) (hk : 0 < k) : StrictMono (fun x : ℝ => k * x + n) := by
  intro a b hab
  show k * a + n < k * b + n
  nlinarith

/-- Predpostavka `narasca` se da izpolniti (k = 2). -/
example := narasca 2 5 (by norm_num)

/-- Razlaga 4: pri k < 0 je funkcija padajoča.
trditev: MAT-SS-1/linearna-funkcija#pada
besedilo: »$k < 0$: funkcija je **padajoča**« -/
theorem pada (k n : ℝ) (hk : k < 0) : StrictAnti (fun x : ℝ => k * x + n) := by
  intro a b hab
  show k * b + n < k * a + n
  nlinarith

/-- Predpostavka `pada` se da izpolniti (k = −2). -/
example := pada (-2) 7 (by norm_num)

/-- Razlaga 4: pri k = 0 je funkcija konstantna y = n.
trditev: MAT-SS-1/linearna-funkcija#konstantna
besedilo: »$k = 0$: funkcija je **konstantna** $y = n$« -/
theorem konstantna (n x : ℝ) : 0 * x + n = n := by ring

/-- Razlaga 4: večja ko je |k|, strmejša je premica: pri istem premiku h ≠ 0 se y pri večjem |k| spremeni
za več (|k₁h| < |k₂h|).
trditev: MAT-SS-1/linearna-funkcija#strmejsa
besedilo: »Večja ko je $|k|$, strmejša je premica.« -/
theorem strmejsa (k₁ k₂ h : ℝ) (hk : |k₁| < |k₂|) (hh : h ≠ 0) : |k₁ * h| < |k₂ * h| := by
  rw [abs_mul, abs_mul]
  exact mul_lt_mul_of_pos_right hk (abs_pos.mpr hh)

/-- Predpostavke `strmejsa` se dajo izpolniti (k₁ = 1, k₂ = 2, h = 1). -/
example := strmejsa 1 2 1 (by norm_num) (by norm_num)

/-- Razlaga 4 (slika s stopnico): od točke (0, n) za 1 v desno se premica dvigne za k.
trditev: MAT-SS-1/linearna-funkcija#stopnica
besedilo: »ko greš od točke $(0, n)$ za $1$ v desno, se premica dvigne za $k$« -/
theorem stopnica (k n : ℝ) : k * 1 + n = (k * 0 + n) + k := by ring

/-- Razlaga 4 (simulacija pri n = 5): pri vsakem k gre premica y = kx + 5 skozi (0, 5); pri k = 0 je
vodoravna.
trditev: MAT-SS-1/linearna-funkcija#simulacija-n5
besedilo: »Opazi, da se premica vrti okoli točke $(0, 5)$ in da je pri $k = 0$ vodoravna.« -/
theorem simulacija_n5 (k : ℝ) : k * 0 + 5 = 5 ∧ ∀ x : ℝ, 0 * x + 5 = (5:ℝ) := ⟨by ring, fun x => by ring⟩

/-- Razlaga 4, Premisli: y = 3x + 2 je strmejši od y = 2x + 5 (3 > 2), začne nižje (2 < 5), premici se
sekata natanko pri x = 3, kjer sta obe ceni 11 €.
trditev: MAT-SS-1/linearna-funkcija#premisli-operaterja
besedilo: »Strmejši je $y = 3x + 2$, ker je $3 > 2$. Začne nižje ($2 < 5$), a raste hitreje, zato drugo premico na neki točki dohiti (pri $x = 3$ sta obe ceni $11\,\text{€}$).« -/
theorem premisli_operaterja :
    (2:ℝ) < 3 ∧ (2:ℝ) < 5 ∧ (∀ x : ℝ, 3 * x + 2 = 2 * x + 5 ↔ x = 3) ∧
      (3:ℝ) * 3 + 2 = 11 ∧ (2:ℝ) * 3 + 5 = 11 := by
  refine ⟨by norm_num, by norm_num, fun x => ⟨fun h => by linarith, fun h => by subst h; norm_num⟩,
    by norm_num, by norm_num⟩

/-! ## Razlaga 5: k iz dveh točk -/

/-- Razlaga 5, Ustno vprašanje 2 in Bolj natančno: za točki (x₁, kx₁ + n) in (x₂, kx₂ + n) grafa z
x₁ ≠ x₂ je (y₂ − y₁)/(x₂ − x₁) = k(x₂ − x₁)/(x₂ − x₁) = k, za vsak par točk.
trditev: MAT-SS-1/linearna-funkcija#kolicnik
besedilo: »$$\frac{y_2 - y_1}{x_2 - x_1} = \frac{(kx_2 + n) - (kx_1 + n)}{x_2 - x_1} = \frac{k(x_2 - x_1)}{x_2 - x_1} = k.$$ Razmerje je za **vsak** par točk enako $k$.« -/
theorem kolicnik (k n x₁ x₂ : ℝ) (h : x₁ ≠ x₂) :
    ((k * x₂ + n) - (k * x₁ + n)) / (x₂ - x₁) = k := by
  have hx : x₂ - x₁ ≠ 0 := sub_ne_zero.mpr (Ne.symm h)
  calc ((k * x₂ + n) - (k * x₁ + n)) / (x₂ - x₁) = k * (x₂ - x₁) / (x₂ - x₁) := by ring
    _ = k := mul_div_cancel_right₀ k hx

/-- Predpostavka `kolicnik` se da izpolniti (x₁ = 1, x₂ = 4). -/
example := kolicnik (-2) 7 1 4 (by norm_num)

/-- Razlaga 5: smerni koeficient je z dvema točkama določen natanko tedaj, ko je x₁ ≠ x₂ (pri x₁ = x₂ takega k ni ali pa ni en
sam).
trditev: MAT-SS-1/linearna-funkcija#dolocen-k
besedilo: »Izračun smernega koeficienta iz dveh točk.** Če poznaš točki $A(x_1, y_1)$ in $B(x_2, y_2)$, kjer je $x_1 \ne x_2$« -/
theorem dolocen_k (x₁ y₁ x₂ y₂ : ℝ) :
    (∃! k : ℝ, ∃ n, (x₁, y₁) ∈ graf (lin k n) ∧ (x₂, y₂) ∈ graf (lin k n)) ↔ x₁ ≠ x₂ := by
  constructor
  · rintro ⟨k, ⟨n, h1, h2⟩, hu⟩ rfl
    rw [na_grafu] at h1 h2
    have h3 := hu (k + 1) ⟨y₁ - (k + 1) * x₁, by rw [na_grafu]; ring, by rw [na_grafu, h2, h1]; ring⟩
    linarith
  · intro h
    exact ⟨_, ⟨_, (skozi_tocki _ _ x₁ y₁ x₂ y₂ h).mpr ⟨rfl, rfl⟩⟩,
      fun k ⟨n, hn⟩ => ((skozi_tocki k n x₁ y₁ x₂ y₂ h).mp hn).1⟩

/-- Razlaga 5: če točki (x₁, y₁) in (x₂, y₂) z x₁ ≠ x₂ ležita na grafu f(x) = kx + n, je k = (y₂ − y₁)/(x₂ − x₁).
trditev: MAT-SS-1/linearna-funkcija#k-iz-dveh-tock
besedilo: »$$k = \frac{y_2 - y_1}{x_2 - x_1}.$$« -/
theorem k_iz_dveh_tock (k n x₁ y₁ x₂ y₂ : ℝ) (h : x₁ ≠ x₂) (hA : (x₁, y₁) ∈ graf (lin k n))
    (hB : (x₂, y₂) ∈ graf (lin k n)) : k = (y₂ - y₁) / (x₂ - x₁) :=
  ((skozi_tocki k n x₁ y₁ x₂ y₂ h).mp ⟨hA, hB⟩).1
/-- Predpostavke trditve `k_iz_dveh_tock` se dajo izpolniti (paket y = 2x + 5, točki (0, 5) in (3, 11)). -/
example := k_iz_dveh_tock 2 5 0 5 3 11 (by norm_num) (by rw [na_grafu]; norm_num) (by rw [na_grafu]; norm_num)

/-- Razlaga 5, hitri preizkus: k skozi (0, 5) in (3, 11) je 6/3 = 2.
trditev: MAT-SS-1/linearna-funkcija#preizkus-k
besedilo: »$k = \dfrac{6}{3} = 2$, kot pri paketu.« -/
theorem preizkus_k : ((11:ℝ) - 5) / (3 - 0) = 6 / 3 ∧ (6:ℝ) / 3 = 2 := by norm_num

/-! ## Razlaga 6: ničla -/

/-- Razlaga 6: ničle katere koli funkcije f so natanko abscise presečišč grafa z osjo x: graf seka os x natanko v točkah
(x₀, 0), kjer je f(x₀) = 0.
trditev: MAT-SS-1/linearna-funkcija#nicla-presecisce
besedilo: »Ničla funkcije je vrednost $x$, pri kateri je $f(x) = 0$. Na grafu je to presečišče z osjo $x$, točka $(x_0, 0)$.« -/
theorem nicla_presecisce (f : ℝ → ℝ) : graf f ∩ osX = (fun x₀ => (x₀, (0:ℝ))) '' {x₀ | f x₀ = 0} := by
  ext ⟨x, y⟩
  simp only [graf, osX, Set.mem_inter_iff, Set.mem_ofPred_eq, Set.mem_image, Prod.mk.injEq]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨x, by rw [← h1, h2], rfl, h2.symm⟩
  · rintro ⟨a, h1, rfl, rfl⟩; exact ⟨h1.symm, rfl⟩

/-- Razlaga 6: natanko ena ničla obstaja natanko tedaj, ko je k ≠ 0; takrat je to x₀ = −n/k.
trditev: MAT-SS-1/linearna-funkcija#nicla-obrazec
besedilo: »$$x_0 = -\frac{n}{k}, \qquad k \ne 0.$$« -/
theorem nicla_obrazec (k n : ℝ) : ((∃! x : ℝ, lin k n x = 0) ↔ k ≠ 0) ∧
    (k ≠ 0 → {x | lin k n x = 0} = {-n / k}) := by
  have key : k ≠ 0 → ∀ x, (lin k n x = 0 ↔ x = -n / k) := by
    intro hk x
    rw [eq_div_iff hk]; simp only [lin]
    constructor <;> intro h <;> linarith
  refine ⟨⟨?_, fun hk => ⟨-n / k, (key hk _).mpr rfl, fun y hy => (key hk y).mp hy⟩⟩, fun hk => Set.ext (key hk)⟩
  rintro ⟨x, hx, hu⟩ rfl
  have h1 := hu (x + 1) (by simpa [lin] using hx)
  linarith
/-- Predpostavka trditve `nicla_obrazec` se da izpolniti (y = 2x + 5). -/
example := (nicla_obrazec 2 5).2 (by norm_num)

/-- Razlaga 6 in Povzetek: pri k ≠ 0 je kx + n = 0 natanko tedaj, ko je x = −n/k.
trditev: MAT-SS-1/linearna-funkcija#nicla
besedilo: »Dobimo jo z reševanjem enačbe $kx + n = 0$: $$x_0 = -\frac{n}{k}, \qquad k \ne 0.$$« -/
theorem nicla (k n x : ℝ) (hk : k ≠ 0) : k * x + n = 0 ↔ x = -n / k := by
  rw [eq_div_iff hk]
  constructor <;> intro h <;> linarith

/-- Predpostavka `nicla` se da izpolniti (k = 2). -/
example := nicla 2 (-4) 2 (by norm_num)

/-- Ustno vprašanje 3: pri k ≠ 0 ima funkcija natanko eno ničlo.
trditev: MAT-SS-1/linearna-funkcija#nicla-enolicna
besedilo: »Pri $k \ne 0$ ima funkcija natanko eno ničlo $x_0 = -\dfrac{n}{k}$« -/
theorem nicla_enolicna (k n : ℝ) (hk : k ≠ 0) : ∃! x : ℝ, k * x + n = 0 :=
  ⟨-n / k, (nicla k n _ hk).mpr rfl, fun y hy => (nicla k n y hk).mp hy⟩

/-- Predpostavka `nicla_enolicna` se da izpolniti (k = −2). -/
example := nicla_enolicna (-2) 7 (by norm_num)

/-- Razlaga 6 in Bolj natančno: pri k = 0 in n ≠ 0 ničle ni.
trditev: MAT-SS-1/linearna-funkcija#brez-nicle
besedilo: »Če je $k = 0$ in $n \ne 0$, ničle ni (premica je vzporedna osi $x$).« -/
theorem brez_nicle (n : ℝ) (hn : n ≠ 0) : ∀ x : ℝ, 0 * x + n ≠ 0 := by
  intro x
  simpa using hn

/-- Predpostavka `brez_nicle` se da izpolniti (n = 3). -/
example := brez_nicle 3 (by norm_num)

/-- Razlaga 6 in Bolj natančno: pri k = 0 in n = 0 je vsak x ničla.
trditev: MAT-SS-1/linearna-funkcija#vse-nicle
besedilo: »Če je $k = 0$ in $n = 0$, je vsak $x$ ničla.« -/
theorem vse_nicle (x : ℝ) : 0 * x + 0 = (0:ℝ) := by ring

/-- Bolj natančno: konstantna funkcija (k = 0) nima natanko ene ničle.
trditev: MAT-SS-1/linearna-funkcija#konstantna-ni-ene-nicle
besedilo: »Zato konstantna funkcija nima natanko ene ničle.« -/
theorem konstantna_ni_ene_nicle (n : ℝ) : ¬ ∃! x : ℝ, 0 * x + n = 0 := by
  rintro ⟨x, hx, hu⟩
  have h1 := hu (x + 1) (by simpa using hx)
  linarith

/-- Ustno vprašanje 3: f(x) = 3 nima ničle.
trditev: MAT-SS-1/linearna-funkcija#f3-brez-nicle
besedilo: »Pri $k = 0$ in $n \ne 0$ ničle ni: funkcija $f(x) = 3$ ima na primer povsod vrednost $3$« -/
theorem f3_brez_nicle : ∀ x : ℝ, 0 * x + 3 ≠ (0:ℝ) := brez_nicle 3 (by norm_num)

/-- Razlaga 6, Premisli: baterija y = −10x + 100 ima ničlo natanko x₀ = 10.
trditev: MAT-SS-1/linearna-funkcija#baterija-10
besedilo: »Ničla $x_0 = 10$ pomeni, da je telefon po $10$ urah prazen.« -/
theorem baterija_10 (x : ℝ) : -10 * x + 100 = 0 ↔ x = 10 :=
  ⟨fun h => by linarith, fun h => by subst h; norm_num⟩

/-- Razlaga 6, Premisli: paket y = 2x + 5 pri x ≥ 0 nikoli ni 0 (cena je vsaj 5), ničla je −2,5 < 0.
trditev: MAT-SS-1/linearna-funkcija#paket-brez-nicle
besedilo: »Pri paketu cena samo raste od $5\,\text{€}$ naprej, zato pri $x \ge 0$ nikoli ni $0$ (ničla $-2{,}5$ nima smisla, število GB ne more biti negativno).« -/
theorem paket_brez_nicle :
    (∀ x : ℝ, 0 ≤ x → 5 ≤ 2 * x + 5) ∧ (∀ x : ℝ, 2 * x + 5 = 0 ↔ x = -2.5) ∧ (-2.5 : ℝ) < 0 := by
  refine ⟨fun x hx => by linarith, fun x => ⟨fun h => by linarith, fun h => by subst h; norm_num⟩,
    by norm_num⟩
/-- Predpostavka trditve `paket_brez_nicle` se da izpolniti (3 GB). -/
example := paket_brez_nicle.1 3 (by norm_num)

/-! ## Primer 1 -/

/-- Formula: presečišče grafa z osjo y je natanko (0, n), točka (x₀, 0) pa je na grafu natanko tedaj, ko je f(x₀) = 0.
trditev: MAT-SS-1/linearna-funkcija#formula-osi
besedilo: »$f(x) = kx + n$, presečišče z osjo $y$ je $(0, n)$; ničla: $f(x_0) = 0$« -/
theorem formula_osi (k n : ℝ) : graf (lin k n) ∩ osY = {(0, n)} ∧
    ∀ x₀ : ℝ, (x₀, 0) ∈ graf (lin k n) ∩ osX ↔ lin k n x₀ = 0 :=
  ⟨presek_osY k n, fun _ => ⟨fun h => h.1.symm, fun h => ⟨h.symm, rfl⟩⟩⟩

/-- Primer 1, korak 1: f(x) = 2x − 4 ima k = 2, n = −4.
trditev: MAT-SS-1/linearna-funkcija#p1-k-n
besedilo: »Preberemo: $k = 2$, $n = -4$.« -/
theorem p1_k_n (k n : ℝ) : (∀ x : ℝ, 2 * x + (-4) = k * x + n) ↔ (k = 2 ∧ n = -4) := preberi 2 (-4) k n

/-- Primer 1, korak 1: f(x) = 2x − 4 narašča.
trditev: MAT-SS-1/linearna-funkcija#p1-narasca
besedilo: »Ker je $k > 0$, funkcija narašča.« -/
theorem p1_narasca : StrictMono (fun x : ℝ => 2 * x + (-4)) := narasca 2 (-4) (by norm_num)

/-- Primer 1, korak 2: f(0) = −4, točka (0, −4).
trditev: MAT-SS-1/linearna-funkcija#p1-f0
besedilo: »Prva točka je presečišče z osjo $y$: $(0, -4)$.« -/
theorem p1_f0 : (2:ℝ) * 0 - 4 = -4 := by norm_num

/-- Primer 1, korak 3: f(3) = 2·3 − 4 = 2.
trditev: MAT-SS-1/linearna-funkcija#p1-f3
besedilo: »$f(3) = 2 \cdot 3 - 4 = 2$« -/
theorem p1_f3 : (2:ℝ) * 3 - 4 = 2 := by norm_num

/-- Primer 1, korak 5: 2x − 4 = 0 ⇔ 2x = 4 ⇔ x = 2.
trditev: MAT-SS-1/linearna-funkcija#p1-nicla
besedilo: »Ničla: $2x - 4 = 0$, torej $2x = 4$ in $x_0 = 2$.« -/
theorem p1_nicla (x : ℝ) : 2 * x - 4 = 0 ↔ x = 2 := by
  calc 2 * x - 4 = 0 ↔ 2 * x = 4 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 2 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 1, korak 6: f(2) = 2·2 − 4 = 0 in 0 < 2 < 3 (ničla leži med izbranima točkama).
trditev: MAT-SS-1/linearna-funkcija#p1-preizkus
besedilo: »Preverimo: $f(2) = 2 \cdot 2 - 4 = 0$. ✓ Točka $(2, 0)$ leži na premici med izbranima točkama« -/
theorem p1_preizkus : (2:ℝ) * 2 - 4 = 0 ∧ (0:ℝ) < 2 ∧ (2:ℝ) < 3 := by norm_num

/-- Primer 1, odgovor: premica gre skozi (0, −4) in (3, 2) natanko pri k = 2, n = −4 (to je f(x) = 2x − 4), edina ničla je 2.
trditev: MAT-SS-1/linearna-funkcija#p1-odgovor
besedilo: »premica gre skozi $(0, -4)$ in $(3, 2)$, ničla funkcije je $x_0 = 2$.« -/
theorem p1_odgovor (k n : ℝ) :
    (((0:ℝ), (-4:ℝ)) ∈ graf (lin k n) ∧ ((3:ℝ), (2:ℝ)) ∈ graf (lin k n) ↔ k = 2 ∧ n = -4) ∧
      {x | lin 2 (-4) x = 0} = {2} := by
  constructor
  · simp only [na_grafu]
    constructor
    · rintro ⟨h1, h2⟩; constructor <;> linarith
    · rintro ⟨rfl, rfl⟩; norm_num
  · rw [(nicla_obrazec 2 (-4)).2 (by norm_num)]; norm_num

/-! ## Primer 2 -/

/-- Primer 2, formula: premica skozi (x₁, y₁) in (x₂, y₂), x₁ ≠ x₂, ima natanko k = (y₂ − y₁)/(x₂ − x₁) in tisti n, ki
reši y₁ = kx₁ + n.
trditev: MAT-SS-1/linearna-funkcija#formula-k-n
besedilo: »$k = \dfrac{y_2 - y_1}{x_2 - x_1}$, nato $n$ iz $y_1 = k x_1 + n$« -/
theorem formula_k_n (k n x₁ y₁ x₂ y₂ : ℝ) (h : x₁ ≠ x₂) :
    ((x₁, y₁) ∈ graf (lin k n) ∧ (x₂, y₂) ∈ graf (lin k n)) ↔
      (k = (y₂ - y₁) / (x₂ - x₁) ∧ y₁ = k * x₁ + n) := by
  rw [skozi_tocki k n x₁ y₁ x₂ y₂ h]
  refine and_congr_right fun _ => ⟨fun h => by linarith, fun h => by linarith⟩
/-- Predpostavka trditve `formula_k_n` se da izpolniti (A(1, 5), B(4, −1)). -/
example := formula_k_n (-2) 7 1 5 4 (-1) (by norm_num)

/-- Primer 2, korak 1: k = (−1 − 5)/(4 − 1) = −6/3 = −2 (k < 0).
trditev: MAT-SS-1/linearna-funkcija#p2-k
besedilo: »Smerni koeficient: $k = \dfrac{-1 - 5}{4 - 1} = \dfrac{-6}{3} = -2$.« -/
theorem p2_k : ((-1:ℝ) - 5) / (4 - 1) = -6 / 3 ∧ (-6:ℝ) / 3 = -2 ∧ (-2:ℝ) < 0 := by norm_num

/-- Primer 2, korak 2: premica y = −2x + n gre skozi A(1, 5) natanko tedaj, ko je 5 = −2·1 + n, torej samo za en n (n = 7).
trditev: MAT-SS-1/linearna-funkcija#p2-vstavimo
besedilo: »Zapišemo $y = -2x + n$ in vstavimo točko $A$: $5 = -2 \cdot 1 + n$.« -/
theorem p2_vstavimo (n : ℝ) : (((1:ℝ), (5:ℝ)) ∈ graf (lin (-2) n) ↔ 5 = -2 * 1 + n) ∧
    (((1:ℝ), (5:ℝ)) ∈ graf (lin (-2) n) ↔ n = 7) := by
  simp only [na_grafu, true_and]
  constructor <;> intro h <;> linarith

/-- Primer 2, koraka 2–3: iz 5 = −2·1 + n sledi n = 5 + 2 = 7 (in obratno).
trditev: MAT-SS-1/linearna-funkcija#p2-n
besedilo: »vstavimo točko $A$: $5 = -2 \cdot 1 + n$. 3. Rešimo: $n = 5 + 2 = 7$.« -/
theorem p2_n (n : ℝ) : (5:ℝ) = -2 * 1 + n ↔ n = 5 + 2 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 2, koraka 3–4: 5 + 2 = 7.
trditev: MAT-SS-1/linearna-funkcija#p2-n7
besedilo: »Rešimo: $n = 5 + 2 = 7$.« -/
theorem p2_n7 : (5:ℝ) + 2 = 7 := by norm_num

/-- Primer 2, korak 4: premica skozi A(1, 5) in B(4, −1) je natanko y = −2x + 7.
trditev: MAT-SS-1/linearna-funkcija#p2-enacba
besedilo: »Enačba: $y = -2x + 7$.« -/
theorem p2_enacba (k n : ℝ) : (k * 1 + n = 5 ∧ k * 4 + n = -1) ↔ (k = -2 ∧ n = 7) := by
  constructor
  · rintro ⟨h1, h2⟩
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩
    norm_num

/-- Primer 2, korak 5: −2·4 + 7 = −8 + 7 = −1.
trditev: MAT-SS-1/linearna-funkcija#p2-preizkus
besedilo: »Preverimo z drugo točko: $-2 \cdot 4 + 7 = -8 + 7 = -1$.« -/
theorem p2_preizkus : (-2:ℝ) * 4 + 7 = -8 + 7 ∧ (-8:ℝ) + 7 = -1 := by norm_num

/-- Primer 2, korak 6: −2x + 7 = 0 ⇔ x = 7/2 in 7/2 = 3,5.
trditev: MAT-SS-1/linearna-funkcija#p2-nicla
besedilo: »Ničla: $-2x + 7 = 0$, $x_0 = \dfrac{7}{2} = 3{,}5$.« -/
theorem p2_nicla (x : ℝ) : (-2 * x + 7 = 0 ↔ x = 7 / 2) ∧ (7:ℝ) / 2 = 3.5 :=
  ⟨⟨fun h => by linarith, fun h => by subst h; norm_num⟩, by norm_num⟩

/-- Primer 2, odgovor: premica skozi A(1, 5) in B(4, −1) je natanko graf funkcije y = −2x + 7, njena edina ničla je 3,5.
trditev: MAT-SS-1/linearna-funkcija#p2-odgovor
besedilo: »funkcija je $y = -2x + 7$, njena ničla je $x_0 = 3{,}5$.« -/
theorem p2_odgovor (k n : ℝ) :
    (((1:ℝ), (5:ℝ)) ∈ graf (lin k n) ∧ ((4:ℝ), (-1:ℝ)) ∈ graf (lin k n) ↔ lin k n = fun x => -2 * x + 7) ∧
      {x | lin (-2) 7 x = 0} = {3.5} := by
  constructor
  · simp only [na_grafu]
    constructor
    · rintro ⟨h1, h2⟩
      have hk : k = -2 := by linarith
      have hn : n = 7 := by linarith
      subst hk hn; rfl
    · intro h
      have h1 := congrFun h 1
      have h4 := congrFun h 4
      simp only [lin] at h1 h4
      constructor <;> linarith
  · rw [(nicla_obrazec (-2) 7).2 (by norm_num)]; norm_num

/-! ## Primer 3 -/

/-- Primer 3, formula: če pri 0 GB plačamo naročnino n in vsak naslednji GB doda k, je cena m GB enaka km + n.
trditev: MAT-SS-1/linearna-funkcija#cena-narocnina
besedilo: »$y = kx + n$: $k$ je cena enega GB, $n$ je naročnina« -/
theorem cena_narocnina (c : ℕ → ℝ) (k n : ℝ) (h0 : c 0 = n) (h1 : ∀ m, c (m + 1) = c m + k) (m : ℕ) :
    c m = lin k n m := by
  induction m with
  | zero => simp [lin, h0]
  | succ m ih => rw [h1, ih]; simp only [lin]; push_cast; ring
/-- Predpostavki trditve `cena_narocnina` se dasta izpolniti (tablica: naročnina 3 €, 1,20 € na GB, 15 GB). -/
example := cena_narocnina (fun m => 1.2 * m + 3) 1.2 3 (by norm_num) (fun m => by push_cast; ring) 15

/-- Primer 3 (a): pogoja »pri x = 0 plačamo 3« in »vsak GB doda 1,20« natanko določata y = 1,2x + 3.
trditev: MAT-SS-1/linearna-funkcija#p3-a
besedilo: »Pri $x = 0$ plačamo $3$, zato je $n = 3$. Vsak GB doda $1{,}20$, zato je $k = 1{,}2$. Funkcija: $y = 1{,}2x + 3$.« -/
theorem p3_a (k n : ℝ) :
    (k * 0 + n = 3 ∧ ∀ x : ℝ, (k * (x + 1) + n) - (k * x + n) = 1.2) ↔ (k = 1.2 ∧ n = 3) := by
  constructor
  · rintro ⟨h0, h1⟩
    have := h1 0
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩
    exact ⟨by norm_num, fun x => by ring⟩

/-- Primer 3 (b): y = 1,2·15 + 3 = 18 + 3 = 21.
trditev: MAT-SS-1/linearna-funkcija#p3-b
besedilo: »$y = 1{,}2 \cdot 15 + 3 = 18 + 3 = 21$. Račun je $21\,\text{€}$.« -/
theorem p3_b : (1.2:ℝ) * 15 + 3 = 18 + 3 ∧ (18:ℝ) + 3 = 21 := by norm_num

/-- Primer 3 (c): račun je 27 € natanko pri tistem x, ki reši 1,2x + 3 = 27; tak je en sam (20), preizkus da 27.
trditev: MAT-SS-1/linearna-funkcija#p3-enacba
besedilo: »Tu je znan $y$, iščemo $x$, zato zapišemo enačbo $1{,}2x + 3 = 27$« -/
theorem p3_enacba (x : ℝ) : ((x, 27) ∈ graf (lin 1.2 3) ↔ 1.2 * x + 3 = 27) ∧
    ((x, 27) ∈ graf (lin 1.2 3) ↔ x = 20) ∧ lin 1.2 3 20 = 27 := by
  refine ⟨⟨fun h => h.symm, fun h => h.symm⟩, ?_, by norm_num [lin]⟩
  rw [na_grafu]
  exact ⟨fun h => by linarith, fun h => by subst h; norm_num⟩

/-- Primer 3 (c), Premisli: 1,2x + 3 = 27 ⇔ 1,2x = 24 ⇔ x = 20; preizkus 1,2·20 + 3 = 27.
trditev: MAT-SS-1/linearna-funkcija#p3-c
besedilo: »Odštejemo $3$: $1{,}2x = 24$. Delimo z $1{,}2$: $x = 20$. Preizkus: $1{,}2 \cdot 20 + 3 = 27$.« -/
theorem p3_c (x : ℝ) : (1.2 * x + 3 = 27 ↔ x = 20) ∧ (1.2:ℝ) * 20 + 3 = 27 := by
  refine ⟨?_, by norm_num⟩
  calc 1.2 * x + 3 = 27 ↔ 1.2 * x = 24 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 20 := ⟨fun h => by linarith, fun h => by subst h; norm_num⟩

/-! ## Pogoste napake -/

/-- Pogoste napake 1: pri y = −4x + 1 je k = −4 in n = 1 (ne (0, −4)).
trditev: MAT-SS-1/linearna-funkcija#napaka-k-n
besedilo: »pri $y = -4x + 1$ je $k = -4$, $n = 1$.« -/
theorem napaka_k_n (k n : ℝ) : (∀ x : ℝ, -4 * x + 1 = k * x + n) ↔ (k = -4 ∧ n = 1) :=
  preberi (-4) 1 k n

/-- Pogoste napake 2: 3x − 12 = 0 ⇔ 3x = +12 ⇔ x = 4; napačni −4 reši enačbo z napačno prenesenim predznakom (3x = −12),
ničla pa ni.
trditev: MAT-SS-1/linearna-funkcija#napaka-predznak
besedilo: »Napačno: $-12$ preneseš na desno kot $+12$, zato $3x = 12$ in $x = 4$.« -/
theorem napaka_predznak (x : ℝ) : (3 * x - 12 = 0 ↔ 3 * x = 12) ∧ (3 * x = 12 ↔ x = 4) ∧
    (3 * x = -12 ↔ x = -4) ∧ lin 3 (-12) (-4) ≠ 0 :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num [lin]⟩

/-- Pogoste napake 2 in 4, Preveri se 1: 3x − 12 = 0 ⇔ 3x = 12 ⇔ x = 4; −4, −12 in 12 niso ničle.
trditev: MAT-SS-1/linearna-funkcija#nicla-3x-12
besedilo: »Rešimo $3x - 12 = 0$, torej $3x = 12$ in $x = 4$.« -/
theorem nicla_3x_12 (x : ℝ) : 3 * x - 12 = 0 ↔ x = 4 := by
  calc 3 * x - 12 = 0 ↔ 3 * x = 12 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 4 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Pogoste napake 2 in 4, Preveri se 1: napačni odgovori −4, −12 in 12 niso ničle 3x − 12; f(0) = −12.
trditev: MAT-SS-1/linearna-funkcija#nicla-3x-12-napacne
besedilo: »Vrednost $-12$ je presečišče z osjo $y$ ($f(0) = -12$), ne ničla.« -/
theorem nicla_3x_12_napacne :
    (3:ℝ) * (-4) - 12 ≠ 0 ∧ (3:ℝ) * (-12) - 12 ≠ 0 ∧ (3:ℝ) * 12 - 12 ≠ 0 ∧ (3:ℝ) * 0 - 12 = -12 := by
  norm_num

/-- Pogoste napake 3: za točki grafa z x₁ ≠ x₂ je k = (y₂ − y₁)/(x₂ − x₁); zamenjava obeh vrstnih redov ne spremeni nič,
zamenjava samo enega da −k, obrnjen ulomek pa 1/k (pri k ≠ 0).
trditev: MAT-SS-1/linearna-funkcija#napaka-obrnjen
besedilo: »Napačno: $k$ pove spremembo $y$ na enoto $x$, zato je razlika $y$ v števcu. Popravek: $k = \dfrac{y_2 - y_1}{x_2 - x_1}$, obe razliki odštej v istem vrstnem redu.« -/
theorem napaka_obrnjen (k n x₁ y₁ x₂ y₂ : ℝ) (h : x₁ ≠ x₂) (hA : (x₁, y₁) ∈ graf (lin k n))
    (hB : (x₂, y₂) ∈ graf (lin k n)) : k = (y₂ - y₁) / (x₂ - x₁) ∧ (y₁ - y₂) / (x₁ - x₂) = k ∧
      (y₂ - y₁) / (x₁ - x₂) = -k ∧ (k ≠ 0 → (x₂ - x₁) / (y₂ - y₁) = 1 / k) := by
  have e := k_iz_dveh_tock k n x₁ y₁ x₂ y₂ h hA hB
  refine ⟨e, ?_, ?_, ?_⟩
  · rw [e, ← neg_sub y₂ y₁, ← neg_sub x₂ x₁, neg_div_neg_eq]
  · rw [e, ← neg_sub x₂ x₁, div_neg]
  · intro _; rw [e, one_div_div]
/-- Predpostavke trditve `napaka_obrnjen` se dajo izpolniti (y = 2x − 3, točki (2, 1) in (5, 7)). -/
example := (napaka_obrnjen 2 (-3) 2 1 5 7 (by norm_num) (by rw [na_grafu]; norm_num) (by rw [na_grafu]; norm_num)).2.2.2
  (by norm_num)

/-- Pogoste napake 4: točka (0, n) je na osi y, ničla pa na osi x: graf 3x − 12 seka os y natanko v (0, −12), os x natanko v
(4, 0); točka (0, n) je na osi x samo pri n = 0.
trditev: MAT-SS-1/linearna-funkcija#napaka-nicla-tocka
besedilo: »Napačno: $(0, n)$ leži na osi $y$, ničla pa na osi $x$, kjer je $y = 0$.« -/
theorem napaka_nicla_tocka (k n : ℝ) : graf (lin k n) ∩ osY = {(0, n)} ∧ ((0, n) ∈ osX ↔ n = 0) ∧
    (∀ x, (x, 0) ∈ osX) ∧ graf (lin 3 (-12)) ∩ osY = {(0, -12)} ∧ graf (lin 3 (-12)) ∩ osX = {(4, 0)} := by
  refine ⟨presek_osY k n, Iff.rfl, fun _ => rfl, presek_osY 3 (-12), ?_⟩
  rw [presek_osX 3 (-12) (by norm_num)]; norm_num

/-- Pogoste napake 3, Preveri se 2: obrnjen ulomek ne da k: za (2, 1), (5, 7) je (5 − 2)/(7 − 1) = 1/2 ≠ 2.
trditev: MAT-SS-1/linearna-funkcija#obrnjen-ulomek
besedilo: »Odgovor $\dfrac12$ je obrnjen ulomek« -/
theorem obrnjen_ulomek : ((5:ℝ) - 2) / (7 - 1) = 1 / 2 ∧ (1:ℝ) / 2 ≠ 2 := by norm_num

/-- Pogoste napake 5, Preveri se 5: točki (0, 6) in (3, 0) dasta k = (0 − 6)/(3 − 0) = −2, ne 2 (in ne 1/2,
ne 3).
trditev: MAT-SS-1/linearna-funkcija#padajoca-k
besedilo: »Točki $(0, 6)$ in $(3, 0)$ dasta $k = \dfrac{0 - 6}{3 - 0} = -2$.« -/
theorem padajoca_k :
    ((0:ℝ) - 6) / (3 - 0) = -2 ∧ (-2:ℝ) ≠ 2 ∧ (-2:ℝ) ≠ 1 / 2 ∧ (-2:ℝ) ≠ 3 := by norm_num

/-- Pogoste napake 5: če y z večanjem x pada (x₁ < x₂, y₂ < y₁), je k < 0; premica skozi (0, 6) in (3, 0) ima k = −2.
trditev: MAT-SS-1/linearna-funkcija#napaka-padajoca
besedilo: »Napačno: če $y$ z večanjem $x$ pada (od $6$ pri $x = 0$ do $0$ pri $x = 3$), je $k$ negativen. Popravek: računaj z obrazcem iz točk $(0, 6)$ in $(3, 0)$, ki da $k = -2$.« -/
theorem napaka_padajoca (k n x₁ y₁ x₂ y₂ : ℝ) (hx : x₁ < x₂) (hy : y₂ < y₁) (hA : (x₁, y₁) ∈ graf (lin k n))
    (hB : (x₂, y₂) ∈ graf (lin k n)) : k < 0 ∧
      (((0:ℝ), (6:ℝ)) ∈ graf (lin k n) ∧ ((3:ℝ), (0:ℝ)) ∈ graf (lin k n) → k = -2) := by
  constructor
  · rw [k_iz_dveh_tock k n x₁ y₁ x₂ y₂ hx.ne hA hB]
    exact div_neg_of_neg_of_pos (by linarith) (by linarith)
  · rintro ⟨h1, h2⟩
    rw [k_iz_dveh_tock k n 0 6 3 0 (by norm_num) h1 h2]; norm_num
/-- Predpostavke trditve `napaka_padajoca` se dajo izpolniti (y = −2x + 6, točki (0, 6) in (3, 0)). -/
example := (napaka_padajoca (-2) 6 0 6 3 0 (by norm_num) (by norm_num) (by rw [na_grafu]; norm_num)
  (by rw [na_grafu]; norm_num)).2 ⟨by rw [na_grafu]; norm_num, by rw [na_grafu]; norm_num⟩

/-! ## Povzetek in Ponovitev -/

/-- Povzetek, tabela: pri x₁ < x₂ vrednost naraste natanko za k > 0, pade natanko za k < 0, ostane enaka natanko za k = 0.
trditev: MAT-SS-1/linearna-funkcija#povzetek-tabela
besedilo: »| narašča | pada | konstantna |« -/
theorem povzetek_tabela (k n x₁ x₂ : ℝ) (h : x₁ < x₂) : (lin k n x₁ < lin k n x₂ ↔ 0 < k) ∧
    (lin k n x₂ < lin k n x₁ ↔ k < 0) ∧ (lin k n x₁ = lin k n x₂ ↔ k = 0) := by
  have hd : 0 < x₂ - x₁ := by linarith
  have e : lin k n x₂ - lin k n x₁ = k * (x₂ - x₁) := by simp only [lin]; ring
  refine ⟨?_, ?_, ?_⟩
  · rw [← sub_pos, e]; exact mul_pos_iff_of_pos_right hd
  · rw [← sub_neg, e]; exact ⟨fun h => by by_contra hk; push Not at hk; nlinarith, fun h => mul_neg_of_neg_of_pos h hd⟩
  · rw [eq_comm, ← sub_eq_zero, e, mul_eq_zero, or_iff_left hd.ne']
/-- Predpostavka trditve `povzetek_tabela` se da izpolniti (y = 2x + 5 pri x = 0 in x = 3). -/
example := povzetek_tabela 2 5 0 3 (by norm_num)

/-- Povzetek: smerni koeficient iz dveh točk: med premicami y = kx + n skozi dani točki (x₁ ≠ x₂) je natanko ena, njen k je
(y₂ − y₁)/(x₂ − x₁).
trditev: MAT-SS-1/linearna-funkcija#povzetek-k
besedilo: »$$k = \dfrac{y_2 - y_1}{x_2 - x_1}$$« -/
theorem povzetek_k (x₁ y₁ x₂ y₂ : ℝ) (h : x₁ ≠ x₂) :
    {k : ℝ | ∃ n, (x₁, y₁) ∈ graf (lin k n) ∧ (x₂, y₂) ∈ graf (lin k n)} = {(y₂ - y₁) / (x₂ - x₁)} := by
  ext k
  simp only [Set.mem_ofPred_eq, Set.mem_singleton_iff]
  constructor
  · rintro ⟨n, hn⟩; exact ((skozi_tocki k n x₁ y₁ x₂ y₂ h).mp hn).1
  · intro hk; exact ⟨y₁ - k * x₁, (skozi_tocki k _ x₁ y₁ x₂ y₂ h).mpr ⟨hk, rfl⟩⟩
/-- Predpostavka trditve `povzetek_k` se da izpolniti (točki (1, 5) in (4, −1)). -/
example := povzetek_k 1 5 4 (-1) (by norm_num)

/-- Povzetek: za k ≠ 0 ima graf z osjo x natanko eno presečišče, njegova abscisa pa je ničla.
trditev: MAT-SS-1/linearna-funkcija#povzetek-presecisce
besedilo: »**Ničla** je presečišče z osjo $x$; za $k \ne 0$« -/
theorem povzetek_presecisce (k n : ℝ) (hk : k ≠ 0) :
    ∃! p : ℝ × ℝ, p ∈ graf (lin k n) ∩ osX ∧ lin k n p.1 = 0 := by
  have e := presek_osX k n hk
  have hp : ∀ p : ℝ × ℝ, p ∈ graf (lin k n) ∩ osX ↔ p = (-n / k, 0) := fun p => by rw [e]; rfl
  refine ⟨(-n / k, 0), ⟨(hp _).mpr rfl, ((hp _).mpr rfl).1.symm⟩, fun q hq => (hp q).mp hq.1⟩
/-- Predpostavka trditve `povzetek_presecisce` se da izpolniti (y = −2x + 7). -/
example := povzetek_presecisce (-2) 7 (by norm_num)

/-- Povzetek: graf seka os x natanko v točki (x₀, 0) z x₀ = −n/k (k ≠ 0).
trditev: MAT-SS-1/linearna-funkcija#povzetek-nicla
besedilo: »$$x_0 = -\dfrac{n}{k}$$« -/
theorem povzetek_nicla (k n : ℝ) (hk : k ≠ 0) : graf (lin k n) ∩ osX = {(-n / k, 0)} := presek_osX k n hk
/-- Predpostavka trditve `povzetek_nicla` se da izpolniti (y = 2x − 4). -/
example := povzetek_nicla 2 (-4) (by norm_num)

/-- Ponovitev: začetna vrednost n je vrednost pri x = 0, graf seka os y natanko v točki (0, n).
trditev: MAT-SS-1/linearna-funkcija#ponovitev-n
besedilo: »$f(x) = kx + n$, začetna vrednost $n$: točka $(0, n)$« -/
theorem ponovitev_n (k n : ℝ) : lin k n 0 = n ∧ graf (lin k n) ∩ osY = {(0, n)} :=
  ⟨by simp [lin], presek_osY k n⟩

/-- Ponovitev, Pazi na 2: razlika y je v števcu: razlika vrednosti je k-kratnik razlike x, zato je k njun količnik.
trditev: MAT-SS-1/linearna-funkcija#ponovitev-k
besedilo: »$k = \frac{y_2 - y_1}{x_2 - x_1}$« -/
theorem ponovitev_k (k n x₁ y₁ x₂ y₂ : ℝ) (h : x₁ ≠ x₂) (hA : y₁ = lin k n x₁) (hB : y₂ = lin k n x₂) :
    y₂ - y₁ = k * (x₂ - x₁) ∧ k = (y₂ - y₁) / (x₂ - x₁) :=
  ⟨by rw [hA, hB]; simp only [lin]; ring, k_iz_dveh_tock k n x₁ y₁ x₂ y₂ h hA hB⟩
/-- Predpostavke trditve `ponovitev_k` se dajo izpolniti (y = −2x + 7, točki (1, 5) in (4, −1)). -/
example := ponovitev_k (-2) 7 1 5 4 (-1) (by norm_num) (by norm_num [lin]) (by norm_num [lin])

/-- Ponovitev: funkcija kx + n strogo narašča natanko za k > 0, strogo pada natanko za k < 0, je konstantna natanko za k = 0.
trditev: MAT-SS-1/linearna-funkcija#ponovitev-lega
besedilo: »$k > 0$ narašča, $k < 0$ pada, $k = 0$ konstantna« -/
theorem ponovitev_lega (k n : ℝ) : (StrictMono (lin k n) ↔ 0 < k) ∧ (StrictAnti (lin k n) ↔ k < 0) ∧
    ((∃ c, ∀ x, lin k n x = c) ↔ k = 0) := by
  have t := povzetek_tabela k n 0 1 (by norm_num)
  refine ⟨⟨fun h => t.1.mp (h (by norm_num)), fun h => narasca k n h⟩,
    ⟨fun h => t.2.1.mp (h (by norm_num)), fun h => pada k n h⟩, ?_⟩
  refine ⟨fun ⟨c, hc⟩ => t.2.2.mp ((hc 0).trans (hc 1).symm), ?_⟩
  rintro rfl
  exact ⟨n, fun x => by simp [lin]⟩

/-- Ponovitev: pri k ≠ 0 je kx + n = k(x − x₀) z x₀ = −n/k, zato je x₀ edina ničla.
trditev: MAT-SS-1/linearna-funkcija#ponovitev-nicla
besedilo: »Ničla: $x_0 = -\frac{n}{k}$, $k \ne 0$« -/
theorem ponovitev_nicla (k n : ℝ) (hk : k ≠ 0) : (∀ x, lin k n x = k * (x - -n / k)) ∧
    ∀ x₀, lin k n x₀ = 0 ↔ x₀ = -n / k := by
  have e : ∀ x, lin k n x = k * (x - -n / k) := by
    intro x; simp only [lin]; field_simp; ring
  exact ⟨e, fun x₀ => by rw [e, mul_eq_zero, or_iff_right hk, sub_eq_zero]⟩
/-- Predpostavka trditve `ponovitev_nicla` se da izpolniti (y = −10x + 100). -/
example := ponovitev_nicla (-10) 100 (by norm_num)

/-- Ponovitev, Postopek 2: pri znanem k ena točka (x₁, y₁) natanko določi n: premica gre skozi točko natanko pri n = y₁ − kx₁.
trditev: MAT-SS-1/linearna-funkcija#postopek-n
besedilo: »Vstavi eno točko v $y = kx + n$ in izračunaj $n$.« -/
theorem postopek_n (k n x₁ y₁ : ℝ) : (x₁, y₁) ∈ graf (lin k n) ↔ n = y₁ - k * x₁ := by
  rw [na_grafu]; exact ⟨fun h => by linarith, fun h => by linarith⟩

open Polynomial in
/-- Ponovitev, Pazi na 1: v predpisu kx + n je k koeficient ob x in n prosti člen; pri −4x + 1 sta to −4 in 1.
trditev: MAT-SS-1/linearna-funkcija#pazi-koeficienta
besedilo: »$k$ je število ob $x$, $n$ prosti člen: pri $y = -4x + 1$ je $k = -4$.« -/
theorem pazi_koeficienta (k n : ℝ) : (C k * X + C n : ℝ[X]).coeff 1 = k ∧ (C k * X + C n : ℝ[X]).coeff 0 = n ∧
    (∀ x, (C k * X + C n : ℝ[X]).eval x = lin k n x) ∧ (C (-4) * X + C 1 : ℝ[X]).coeff 1 = -4 := by
  have g : ∀ a b : ℝ, (C a * X + C b : ℝ[X]).coeff 1 = a := fun a b => by simp [coeff_C]
  exact ⟨g k n, by simp, fun x => by simp [lin], g (-4) 1⟩

/-- Ponovitev, Pazi na 3: ničla da točko (x₀, 0) na osi x; sam n je ničla le v izjemnih primerih (n = 0 ali k = −1).
trditev: MAT-SS-1/linearna-funkcija#pazi-nicla
besedilo: »Ničla leži na osi $x$: postavi $f(x) = 0$, ne vzemi $n$.« -/
theorem pazi_nicla (k n : ℝ) : (∀ x₀, lin k n x₀ = 0 ↔ (x₀, 0) ∈ graf (lin k n) ∩ osX) ∧
    (lin k n n = 0 ↔ n = 0 ∨ k = -1) := by
  refine ⟨fun x₀ => ⟨fun h => ⟨h.symm, rfl⟩, fun h => h.1.symm⟩, ?_⟩
  have e : lin k n n = n * (k + 1) := by simp only [lin]; ring
  rw [e, mul_eq_zero, add_eq_zero_iff_eq_neg]

/-! ## Za maturo -/

/-- Naloga 1, korak 1: −2/3·x + 4 = 0 ⇔ 2/3·x = 4 ⇔ x = 6.
trditev: MAT-SS-1/linearna-funkcija#m1-nicla
besedilo: »$-\dfrac{2}{3}x + 4 = 0$, torej $\dfrac{2}{3}x = 4$ in $x_0 = 6$.« -/
theorem m1_nicla (x : ℝ) : -(2 / 3) * x + 4 = 0 ↔ x = 6 := by
  calc -(2 / 3) * x + 4 = 0 ↔ 2 / 3 * x = 4 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 6 := ⟨fun h => by linarith, fun h => by subst h; norm_num⟩

/-- Naloga 1, korak 2: f(0) = 4, graf seka os y v (0, 4).
trditev: MAT-SS-1/linearna-funkcija#m1-f0
besedilo: »Začetna vrednost je $n = 4$, zato graf seka os $y$ v točki $(0, 4)$.« -/
theorem m1_f0 : -(2 / 3 : ℝ) * 0 + 4 = 4 := by norm_num

/-- Naloga 1, korak 3: P = 6·4/2 = 12.
trditev: MAT-SS-1/linearna-funkcija#m1-ploscina
besedilo: »$P = \dfrac{6 \cdot 4}{2} = 12$« -/
theorem m1_ploscina : (6:ℝ) * 4 / 2 = 12 := by norm_num

/-- Naloga 1, odgovor: ničla je 6, trikotnik med grafom in osema (0 < x, 0 < y < f(x); rob nima ploščine) pa ima ploščino
(mero) 12.
trditev: MAT-SS-1/linearna-funkcija#m1-odgovor
besedilo: »ničla je $x_0 = 6$, ploščina trikotnika je $12$ kvadratnih enot.« -/
theorem m1_odgovor : {x | lin (-(2 / 3)) 4 x = 0} = {6} ∧
    MeasureTheory.volume {p : ℝ × ℝ | 0 < p.1 ∧ 0 < p.2 ∧ p.2 < lin (-(2 / 3)) 4 p.1} = 12 := by
  constructor
  · rw [(nicla_obrazec _ 4).2 (by norm_num)]; norm_num
  · have e : {p : ℝ × ℝ | 0 < p.1 ∧ 0 < p.2 ∧ p.2 < lin (-(2 / 3)) 4 p.1} =
        regionBetween (fun _ => 0) (lin (-(2 / 3)) 4) (Set.Ioc 0 6) := by
      ext ⟨x, y⟩
      simp only [regionBetween, lin, Set.mem_ofPred_eq, Set.mem_Ioc, Set.mem_Ioo]
      constructor
      · rintro ⟨h1, h2, h3⟩; exact ⟨⟨h1, by linarith⟩, h2, h3⟩
      · rintro ⟨⟨h1, _⟩, h2, h3⟩; exact ⟨h1, h2, h3⟩
    have hc : Continuous (lin (-(2 / 3)) 4) := by unfold lin; fun_prop
    rw [e, MeasureTheory.Measure.volume_eq_prod, volume_regionBetween_eq_integral
      (by exact MeasureTheory.integrableOn_const (by simp)) (hc.integrableOn_Ioc) measurableSet_Ioc
      (fun x hx => by have := hx.2; simp only [lin]; linarith),
      ← intervalIntegral.integral_of_le (by norm_num)]
    have i : ∫ x in (0:ℝ)..6, (lin (-(2 / 3)) 4 - fun _ => (0:ℝ) : ℝ → ℝ) x = 12 := by
      have h1 : ∀ x : ℝ, (lin (-(2 / 3)) 4 - fun _ => (0:ℝ) : ℝ → ℝ) x = -(2 / 3) * x + 4 := fun x => by simp [lin]
      simp only [h1]
      rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _) (by simp),
        intervalIntegral.integral_const_mul, integral_id]
      norm_num
    rw [i]; norm_num

/-- Naloga 2 a): 6,4/100 = 0,064, zato k = −0,064 in n = 48; k pomeni spremembo −0,064 l na km.
trditev: MAT-SS-1/linearna-funkcija#m2-a
besedilo: »Na vsak kilometer se količina goriva zmanjša za $\dfrac{6{,}4}{100} = 0{,}064$ litra, zato je $k = -0{,}064$.« -/
theorem m2_a (x : ℝ) : (6.4:ℝ) / 100 = 0.064 ∧ (-0.064 * (x + 1) + 48) - (-0.064 * x + 48) = -0.064 :=
  ⟨by norm_num, by ring⟩

/-- Naloga 2 a): predpis y = kx + n s k = −0,064 in n = 48 je natanko y = −0,064x + 48.
trditev: MAT-SS-1/linearna-funkcija#m2-predpis
besedilo: »Predpis: $y = -0{,}064x + 48$.« -/
theorem m2_predpis (k n : ℝ) : (∀ x : ℝ, -0.064 * x + 48 = k * x + n) ↔ (k = -0.064 ∧ n = 48) :=
  preberi (-0.064) 48 k n

/-- Naloga 2 b): y = −0,064·285 + 48 = −18,24 + 48 = 29,76 ≈ 29,8.
trditev: MAT-SS-1/linearna-funkcija#m2-b
besedilo: »$y = -0{,}064 \cdot 285 + 48 = -18{,}24 + 48 = 29{,}76$, torej približno $29{,}8$ litra.« -/
theorem m2_b : (-0.064:ℝ) * 285 + 48 = -18.24 + 48 ∧ (-18.24:ℝ) + 48 = 29.76 ∧
    |(29.76:ℝ) - 29.8| < 0.05 := by
  norm_num [abs_lt]

/-- Naloga 2 c): −0,064x + 48 = 7 ⇔ 0,064x = 41 ⇔ x = 640,625 ≈ 641.
trditev: MAT-SS-1/linearna-funkcija#m2-c
besedilo: »$-0{,}064x + 48 = 7$, torej $0{,}064x = 41$ in $x = 640{,}625$. 5. c) Lučka zasveti po približno $641\,\text{km}$ vožnje.« -/
theorem m2_c (x : ℝ) : (-0.064 * x + 48 = 7 ↔ x = 640.625) ∧ |(640.625:ℝ) - 641| < 0.5 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  calc -0.064 * x + 48 = 7 ↔ 0.064 * x = 41 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 640.625 := ⟨fun h => by linarith, fun h => by subst h; norm_num⟩

/-- Naloga 2 c): −0,064x + 48 = 7 ⇔ 0,064x = 41 ⇔ x = 640,625; v rezervoarju je 7 l natanko po tej poti.
trditev: MAT-SS-1/linearna-funkcija#m2-c-enacba
besedilo: »$-0{,}064x + 48 = 7$, torej $0{,}064x = 41$ in $x = 640{,}625$.« -/
theorem m2_c_enacba (x : ℝ) : (lin (-0.064) 48 x = 7 ↔ 0.064 * x = 41) ∧ (0.064 * x = 41 ↔ x = 640.625) := by
  simp only [lin]
  exact ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by subst h; norm_num⟩⟩

/-- Naloga 2 d): −0,064x + 48 = 0 ⇔ x = 48/0,064 = 750.
trditev: MAT-SS-1/linearna-funkcija#m2-d
besedilo: »$-0{,}064x + 48 = 0$, torej $x_0 = \dfrac{48}{0{,}064} = 750$.« -/
theorem m2_d (x : ℝ) : (-0.064 * x + 48 = 0 ↔ x = 48 / 0.064) ∧ (48:ℝ) / 0.064 = 750 := by
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, by norm_num⟩
  · rw [eq_div_iff (by norm_num)]; linarith
  · rw [h]; norm_num

/-- Naloga 2 d): pot in količina goriva nista negativni natanko za 0 ≤ x ≤ 750 (model velja na [0, 750]).
trditev: MAT-SS-1/linearna-funkcija#m2-d-interval
besedilo: »Prevožena pot ni negativna, količina goriva pa tudi ne, zato je model smiseln za $0 \le x \le 750$.« -/
theorem m2_d_interval (x : ℝ) : (0 ≤ x ∧ 0 ≤ -0.064 * x + 48) ↔ x ∈ Set.Icc (0:ℝ) 750 := by
  rw [Set.mem_Icc]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨h1, by linarith⟩
  · rintro ⟨h1, h2⟩; exact ⟨h1, by linarith⟩

/-- Naloga 2, odgovor: linearna funkcija z vrednostjo 48 pri 0, ki se na vsakih 100 km zmanjša za 6,4, je natanko
f(x) = −0,064x + 48; zanjo je f(285) ≈ 29,8 (na desetinko), f(x) = 7 samo pri x ≈ 641 (na enoto), ničla je natanko 750, pot in gorivo pa nista negativni natanko na [0, 750].
trditev: MAT-SS-1/linearna-funkcija#m2-odgovor
besedilo: »$y = -0{,}064x + 48$; po $285\,\text{km}$ ostane približno $29{,}8$ litra; lučka zasveti po približno $641\,\text{km}$; ničla $750$ pomeni prazen rezervoar, model velja za $x \in [0, 750]$.« -/
theorem m2_odgovor : (∀ k n : ℝ, (lin k n 0 = 48 ∧ ∀ x, lin k n (x + 100) = lin k n x - 6.4) ↔
      lin k n = lin (-0.064) 48) ∧ |lin (-0.064) 48 285 - 29.8| ≤ 0.05 ∧ (∃ x, lin (-0.064) 48 x = 7) ∧
    (∀ x, lin (-0.064) 48 x = 7 → |x - 641| ≤ 0.5) ∧ {x | lin (-0.064) 48 x = 0} = {750} ∧
    {x | 0 ≤ x ∧ 0 ≤ lin (-0.064) 48 x} = Set.Icc 0 750 := by
  refine ⟨fun k n => ⟨fun ⟨h1, h2⟩ => ?_, fun h => ?_⟩, ?_, ⟨640.625, by norm_num [lin]⟩, fun x hx => ?_, ?_,
    Set.ext m2_d_interval⟩
  · have h3 := h2 0
    simp only [lin] at h1 h3
    have hn : n = 48 := by linarith
    have hk : k = -0.064 := by linarith
    rw [hn, hk]
  · have h' := fun x => congrFun h x
    exact ⟨by rw [h']; norm_num [lin], fun x => by rw [h', h']; simp only [lin]; ring⟩
  · norm_num [lin, abs_le]
  · rw [((m2_c_enacba x).1.trans (m2_c_enacba x).2).mp hx]; norm_num [abs_le]
  · rw [(nicla_obrazec _ 48).2 (by norm_num)]; norm_num
/-- Predpostavka trditve `m2_odgovor` se da izpolniti (lučka zasveti pri x = 640,625). -/
example := m2_odgovor.2.2.2.1 640.625 (by norm_num [lin])

/-! ## Ustna vprašanja -/

/-- Ustno vprašanje 1: k je sprememba vrednosti pri povečanju x za 1, predznak k odloča o naraščanju, n je vrednost pri x = 0,
graf seka os y natanko v (0, n).
trditev: MAT-SS-1/linearna-funkcija#ustno1
besedilo: »Smerni koeficient $k$ pove, za koliko se vrednost funkcije spremeni, ko se $x$ poveča za $1$. Pri $k > 0$ funkcija narašča, pri $k < 0$ pada, pri $k = 0$ je konstantna. Začetna vrednost $n$ je vrednost funkcije pri $x = 0$, zato graf seka os $y$ v točki $(0, n)$.« -/
theorem ustno1 (k n : ℝ) : (∀ x, lin k n (x + 1) - lin k n x = k) ∧ (0 < k → StrictMono (lin k n)) ∧
    (k < 0 → StrictAnti (lin k n)) ∧ (k = 0 → ∀ x, lin k n x = n) ∧ lin k n 0 = n ∧
    graf (lin k n) ∩ osY = {(0, n)} :=
  ⟨fun x => by simp only [lin]; ring, narasca k n, pada k n, by rintro rfl x; simp [lin], by simp [lin],
    presek_osY k n⟩
/-- Predpostavke trditve `ustno1` se dajo izpolniti (k = 2, k = −2, k = 0). -/
example := (ustno1 2 5).2.1 (by norm_num)
example := (ustno1 (-2) 7).2.2.1 (by norm_num)
example := (ustno1 0 3).2.2.2.1 rfl

/-- Ustno vprašanje 2: točki grafa z abscisama x₁ ≠ x₂ sta (x₁, kx₁ + n), (x₂, kx₂ + n); razlika ordinat je k(x₂ − x₁), količnik
pa za vsak par točk k.
trditev: MAT-SS-1/linearna-funkcija#ustno2
besedilo: »Točki na grafu funkcije $f(x) = kx + n$ imata koordinati $(x_1, kx_1 + n)$ in $(x_2, kx_2 + n)$. Razlika ordinat je $(kx_2 + n) - (kx_1 + n) = k(x_2 - x_1)$, saj se $n$ odšteje. Ker je $x_2 \ne x_1$, smemo deliti z $x_2 - x_1$ in dobimo količnik $k$. Količnik je torej za vsak par točk enak, zato smerni koeficient izračunamo iz katerih koli dveh točk grafa.« -/
theorem ustno2 (k n : ℝ) (A B : ℝ × ℝ) (hA : A ∈ graf (lin k n)) (hB : B ∈ graf (lin k n)) (h : A.1 ≠ B.1) :
    A = (A.1, k * A.1 + n) ∧ B = (B.1, k * B.1 + n) ∧ (k * B.1 + n) - (k * A.1 + n) = k * (B.1 - A.1) ∧
      (B.2 - A.2) / (B.1 - A.1) = k :=
  ⟨Prod.ext rfl hA, Prod.ext rfl hB, by ring, (k_iz_dveh_tock k n A.1 A.2 B.1 B.2 h hA hB).symm⟩
/-- Predpostavke trditve `ustno2` se dajo izpolniti (y = −2x + 7, A(1, 5), B(4, −1)). -/
example := ustno2 (-2) 7 (1, 5) (4, -1) (by rw [na_grafu]; norm_num) (by rw [na_grafu]; norm_num) (by norm_num)

/-! ## Drugače -/

/-- Na sliki: vse premice z istim n gredo skozi (0, n), dve z različnima k imata skupno samo to točko (»vrtenje«); pri k > 0
gre premica navzgor, pri k < 0 navzdol, pri k = 0 je vodoravna.
trditev: MAT-SS-1/linearna-funkcija#na-sliki-k
besedilo: »Ko spreminjaš **$k$**, se premica vrti okoli točke $(0, n)$. Pri pozitivnem $k$ gre navzgor, pri negativnem navzdol, pri $k = 0$ je vodoravna.« -/
theorem na_sliki_k (n : ℝ) : (∀ k k' : ℝ, k ≠ k' → graf (lin k n) ∩ graf (lin k' n) = {(0, n)}) ∧
    (∀ k : ℝ, 0 < k → StrictMono (lin k n)) ∧ (∀ k : ℝ, k < 0 → StrictAnti (lin k n)) ∧
    ∀ x, lin 0 n x = n := by
  refine ⟨fun k k' h => ?_, fun k => narasca k n, fun k => pada k n, fun x => by simp [lin]⟩
  ext ⟨x, y⟩
  simp only [Set.mem_inter_iff, na_grafu, Set.mem_singleton_iff, Prod.mk.injEq]
  constructor
  · rintro ⟨h1, h2⟩
    have hx : (k - k') * x = 0 := by linarith
    have hx0 : x = 0 := (mul_eq_zero.mp hx).resolve_left (sub_ne_zero.mpr h)
    subst hx0; exact ⟨rfl, by linarith⟩
  · rintro ⟨rfl, rfl⟩; constructor <;> ring
/-- Predpostavke trditve `na_sliki_k` se dajo izpolniti (n = 5; k = 2, k = −2). -/
example := (na_sliki_k 5).1 2 (-2) (by norm_num)
example := (na_sliki_k 5).2.1 2 (by norm_num)
example := (na_sliki_k 5).2.2.1 (-2) (by norm_num)

/-- Iz vsakdanjega življenja: z začetnim stanjem 10 € in porabo 2 € na dan je stanje po d dneh vrednost −2x + 10 pri x = d;
n = 10 je stanje na začetku.
trditev: MAT-SS-1/linearna-funkcija#kartica-n
besedilo: »$n = 10$: začetno stanje.« -/
theorem kartica_n (s : ℕ → ℝ) (h0 : s 0 = 10) (h1 : ∀ d, s (d + 1) = s d - 2) :
    (∀ d : ℕ, s d = lin (-2) 10 d) ∧ lin (-2) 10 0 = s 0 := by
  refine ⟨cena_narocnina s (-2) 10 h0 (fun m => by rw [h1]; ring), ?_⟩
  rw [h0]; norm_num [lin]
/-- Predpostavki trditve `kartica_n` se dasta izpolniti (s(d) = 10 − 2d). -/
example := kartica_n (fun d => 10 - 2 * d) (by norm_num) (fun d => by push_cast; ring)

/-- Iz vsakdanjega življenja: pri k = −2 je stanje vsak dan za 2 € manjše, funkcija pada.
trditev: MAT-SS-1/linearna-funkcija#kartica-k
besedilo: »$k = -2$: stanje pada za $2\,\text{€}$ na dan.« -/
theorem kartica_k : (∀ x, lin (-2) 10 (x + 1) = lin (-2) 10 x - 2) ∧ StrictAnti (lin (-2) 10) :=
  ⟨fun x => by simp only [lin]; ring, pada (-2) 10 (by norm_num)⟩

/-- Iz vsakdanjega življenja: kartica je prazna natanko čez 5 dni, prej je na njej še denar.
trditev: MAT-SS-1/linearna-funkcija#kartica-nicla
besedilo: »Ničla: $-2x + 10 = 0$, torej $x = 5$. Čez $5$ dni bo kartica prazna.« -/
theorem kartica_nicla : (∀ x : ℝ, -2 * x + 10 = 0 ↔ x = 5) ∧ ∀ x, x < 5 → 0 < lin (-2) 10 x := by
  refine ⟨fun x => ⟨fun h => by linarith, fun h => by subst h; norm_num⟩, fun x hx => ?_⟩
  simp only [lin]; linarith
/-- Predpostavka trditve `kartica_nicla` se da izpolniti (po 3 dneh). -/
example := kartica_nicla.2 3 (by norm_num)

/-- Iz vsakdanjega življenja: kartica y = −2x + 10 ima n = 10, k = −2 in je prazna natanko pri x = 5.
trditev: MAT-SS-1/linearna-funkcija#kartica
besedilo: »$n = 10$: začetno stanje. - $k = -2$: stanje pada za $2\,\text{€}$ na dan. - Ničla: $-2x + 10 = 0$, torej $x = 5$.« -/
theorem kartica (x : ℝ) : (-2:ℝ) * 0 + 10 = 10 ∧ (-2 * (x + 1) + 10) - (-2 * x + 10) = -2 ∧
    (-2 * x + 10 = 0 ↔ x = 5) :=
  ⟨by norm_num, by ring, ⟨fun h => by linarith, fun h => by subst h; norm_num⟩⟩

/-- Iz vsakdanjega življenja: pri y = 1,5x + 100 je hitrost 1,5 m/s smerni koeficient (sprememba na sekundo).
trditev: MAT-SS-1/linearna-funkcija#hoja
besedilo: »Hitrost je smerni koeficient.« -/
theorem hoja (x : ℝ) : (1.5 * (x + 1) + 100) - (1.5 * x + 100) = (1.5:ℝ) := by ring

/-- Iz vsakdanjega življenja (natančna oblika »enaka sprememba na enoto ⇒ linearna«): če je količnik sprememb
(f(b) − f(a))/(b − a) za vsak par a ≠ b enak c, je f(x) = cx + f(0).
trditev: MAT-SS-1/linearna-funkcija#enak-kolicnik-linearna
besedilo: »Vsakič, ko se nekaj spreminja **za enako količino na enoto**, je to linearna funkcija.« -/
theorem enak_kolicnik_linearna (f : ℝ → ℝ) (c : ℝ)
    (h : ∀ a b : ℝ, a ≠ b → (f b - f a) / (b - a) = c) : ∀ x, f x = c * x + f 0 := by
  intro x
  by_cases hx : x = 0
  · subst hx; ring
  · have := h 0 x (Ne.symm hx)
    rw [sub_zero, div_eq_iff hx] at this
    linarith

/-- Predpostavka `enak_kolicnik_linearna` se da izpolniti (f(x) = 2x + 5, c = 2). -/
example := enak_kolicnik_linearna (fun x => 2 * x + 5) 2 (fun a b hab => kolicnik 2 5 a b hab)

/-- Korak za korakom, korak 1: predpis −½x + 3 je kx + n natanko pri k = −½, n = 3.
trditev: MAT-SS-1/linearna-funkcija#korak-k-n
besedilo: »$k = -\tfrac{1}{2}$ in $n = 3$« -/
theorem korak_k_n (k n : ℝ) : (∀ x, lin (-(1 / 2)) 3 x = lin k n x) ↔ (k = -(1 / 2) ∧ n = 3) :=
  preberi (-(1 / 2)) 3 k n

/-- Korak za korakom: tabela za f(x) = −½x + 3: f(−2) = 1 + 3 = 4, f(0) = 3, f(2) = −1 + 3 = 2,
f(6) = −3 + 3 = 0.
trditev: MAT-SS-1/linearna-funkcija#tabela
besedilo: »Preveri izračune: $-\tfrac{1}{2}\cdot(-2) + 3 = 1 + 3 = 4$; $-\tfrac{1}{2}\cdot 2 + 3 = -1 + 3 = 2$; $-\tfrac{1}{2}\cdot 6 + 3 = -3 + 3 = 0$.« -/
theorem tabela :
    (-(1 / 2) * (-2) + 3 : ℝ) = 1 + 3 ∧ (1 + 3 : ℝ) = 4 ∧ (-(1 / 2) * 0 + 3 : ℝ) = 3 ∧
      (-(1 / 2) * 2 + 3 : ℝ) = -1 + 3 ∧ (-1 + 3 : ℝ) = 2 ∧
      (-(1 / 2) * 6 + 3 : ℝ) = -3 + 3 ∧ (-3 + 3 : ℝ) = 0 := by norm_num

/-- Korak za korakom, korak 4: ko se x poveča za 2, se y zmanjša za 1; razmerje −1/2 = k.
trditev: MAT-SS-1/linearna-funkcija#tabela-razmerje
besedilo: »ko se $x$ poveča za $2$, se $y$ zmanjša za $1$. Razmerje je $\dfrac{-1}{2} = -\dfrac{1}{2} = k$.« -/
theorem tabela_razmerje (x : ℝ) : (-(1 / 2) * (x + 2) + 3) - (-(1 / 2) * x + 3) = -1 ∧
    (-1:ℝ) / 2 = -(1 / 2) := ⟨by ring, by norm_num⟩

/-- Korak za korakom, korak 5: −½x + 3 = 0 ⇔ x = 6.
trditev: MAT-SS-1/linearna-funkcija#tabela-nicla
besedilo: »Ničla: $-\tfrac{1}{2}x + 3 = 0$, $x = 6$.« -/
theorem tabela_nicla (x : ℝ) : -(1 / 2) * x + 3 = 0 ↔ x = 6 :=
  ⟨fun h => by linarith, fun h => by subst h; norm_num⟩

/-- Na sliki: pri k = 2 greš 1 desno in 2 gor, pri k = −½ greš 2 desno in 1 dol.
trditev: MAT-SS-1/linearna-funkcija#na-sliki
besedilo: »Pri $k = 2$ greš $1$ desno in $2$ gor, pri $k = -\tfrac{1}{2}$ greš $2$ desno in $1$ dol.« -/
theorem na_sliki (n x : ℝ) : (2 * (x + 1) + n) - (2 * x + n) = 2 ∧
    (-(1 / 2) * (x + 2) + n) - (-(1 / 2) * x + n) = -1 := ⟨by ring, by ring⟩

/-- Na sliki: sprememba n ne spremeni spremembe na enoto (naklon ostane k).
trditev: MAT-SS-1/linearna-funkcija#na-sliki-n
besedilo: »Ko spreminjaš **$n$**, se premica premika gor in dol, njen naklon pa ostane enak.« -/
theorem na_sliki_n (k n n' x : ℝ) :
    (k * (x + 1) + n) - (k * x + n) = (k * (x + 1) + n') - (k * x + n') := by ring

/-- Bolj natančno: za vsaki točki A(x₁, y₁), B(x₂, y₂) grafa z x₁ ≠ x₂ velja cela veriga enakosti količnika do k.
trditev: MAT-SS-1/linearna-funkcija#natancno-kolicnik
besedilo: »$$\frac{y_2 - y_1}{x_2 - x_1} = \frac{(kx_2 + n) - (kx_1 + n)}{x_2 - x_1} = \frac{k(x_2 - x_1)}{x_2 - x_1} = k.$$« -/
theorem natancno_kolicnik (k n x₁ y₁ x₂ y₂ : ℝ) (h : x₁ ≠ x₂) (hA : (x₁, y₁) ∈ graf (lin k n))
    (hB : (x₂, y₂) ∈ graf (lin k n)) :
    (y₂ - y₁) / (x₂ - x₁) = ((k * x₂ + n) - (k * x₁ + n)) / (x₂ - x₁) ∧
      ((k * x₂ + n) - (k * x₁ + n)) / (x₂ - x₁) = k * (x₂ - x₁) / (x₂ - x₁) ∧ k * (x₂ - x₁) / (x₂ - x₁) = k := by
  rw [na_grafu] at hA hB
  exact ⟨by rw [hA, hB], by ring, mul_div_cancel_right₀ k (sub_ne_zero.mpr (Ne.symm h))⟩
/-- Predpostavke trditve `natancno_kolicnik` se dajo izpolniti (y = −½x + 3, točki (2, 2) in (6, 0)). -/
example := natancno_kolicnik (-(1 / 2)) 3 2 2 6 0 (by norm_num) (by rw [na_grafu]; norm_num)
  (by rw [na_grafu]; norm_num)

/-! ## Preveri se -/

/-- Preveri se 1, napačni odgovor −4: dobimo ga iz 3x = −12; pravilno je 3x = +12 in x = 4, pri −4 funkcija ni 0.
trditev: MAT-SS-1/linearna-funkcija#preveri1-minus4
besedilo: »Napačen predznak: $-12$ na desni postane $+12$, zato $3x = 12$ in $x = 4$.« -/
theorem preveri1_minus4 (x : ℝ) : (lin 3 (-12) x = 0 ↔ 3 * x = 12) ∧ (3 * x = 12 ↔ x = 4) ∧
    (3 * x = -12 ↔ x = -4) ∧ lin 3 (-12) (-4) = -24 := by
  simp only [lin]
  exact ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Preveri se 1, napačni odgovor −12: to je n, graf seka os y natanko v (0, −12); pri x = −12 funkcija ni 0.
trditev: MAT-SS-1/linearna-funkcija#preveri1-minus12
besedilo: »To je $n$, presečišče z osjo $y$, ne ničla. Ničla je pri $f(x) = 0$.« -/
theorem preveri1_minus12 : graf (lin 3 (-12)) ∩ osY = {(0, -12)} ∧ lin 3 (-12) (-12) ≠ 0 ∧
    {x | lin 3 (-12) x = 0} = {4} := by
  refine ⟨presek_osY 3 (-12), by norm_num [lin], ?_⟩
  rw [(nicla_obrazec 3 (-12)).2 (by norm_num)]; norm_num

/-- Preveri se 1, napačni odgovor 12: to je 3x, ne x; iz 3x = 12 sledi x = 4, pri x = 12 funkcija ni 0.
trditev: MAT-SS-1/linearna-funkcija#preveri1-12
besedilo: »Pozabil si deliti s $3$: iz $3x = 12$ sledi $x = 4$.« -/
theorem preveri1_12 (x : ℝ) : (3 * x = 12 ↔ x = 4) ∧ lin 3 (-12) 12 ≠ 0 :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num [lin]⟩

/-- Preveri se 2: k = (7 − 1)/(5 − 2) = 6/3 = 2; napačni odgovori 0,5, 3, 6 in −2 niso 2.
trditev: MAT-SS-1/linearna-funkcija#preveri-2
besedilo: »$k = \dfrac{7 - 1}{5 - 2} = \dfrac{6}{3} = 2$.« -/
theorem preveri_2 : ((7:ℝ) - 1) / (5 - 2) = 6 / 3 ∧ (6:ℝ) / 3 = 2 ∧
    (0.5:ℝ) ≠ 2 ∧ (3:ℝ) ≠ 2 ∧ (6:ℝ) ≠ 2 ∧ (-2:ℝ) ≠ 2 := by norm_num

/-- Preveri se 2, napačni odgovor 0,5: to je obrnjen ulomek (5 − 2)/(7 − 1); premica skozi (2, 1) in (5, 7) ima
k = (7 − 1)/(5 − 2) = 2.
trditev: MAT-SS-1/linearna-funkcija#preveri2-obrnjen
besedilo: »Obrnjen ulomek: razlika $x$ ne sodi v števec. $k = \dfrac{y_2 - y_1}{x_2 - x_1}$.« -/
theorem preveri2_obrnjen (k n : ℝ) (hA : ((2:ℝ), (1:ℝ)) ∈ graf (lin k n)) (hB : ((5:ℝ), (7:ℝ)) ∈ graf (lin k n)) :
    k = (7 - 1) / (5 - 2) ∧ k = 2 ∧ ((5:ℝ) - 2) / (7 - 1) = 0.5 ∧ k ≠ 0.5 := by
  have e := k_iz_dveh_tock k n 2 1 5 7 (by norm_num) hA hB
  have e2 : k = 2 := by rw [e]; norm_num
  exact ⟨e, e2, by norm_num, by rw [e2]; norm_num⟩
/-- Predpostavki trditve `preveri2_obrnjen` se dasta izpolniti (y = 2x − 3). -/
example := preveri2_obrnjen 2 (-3) (by rw [na_grafu]; norm_num) (by rw [na_grafu]; norm_num)

/-- Preveri se 2, napačni odgovor −2: razliki v različnem vrstnem redu dasta (7 − 1)/(2 − 5) = −2; če z x raste tudi y, je
k > 0.
trditev: MAT-SS-1/linearna-funkcija#preveri2-vrstni-red
besedilo: »Razliki si odštel v različnem vrstnem redu. Ko $x$ raste, raste tudi $y$, zato je $k > 0$.« -/
theorem preveri2_vrstni_red (k n x₁ y₁ x₂ y₂ : ℝ) (hx : x₁ < x₂) (hy : y₁ < y₂) (hA : (x₁, y₁) ∈ graf (lin k n))
    (hB : (x₂, y₂) ∈ graf (lin k n)) : 0 < k ∧ (y₂ - y₁) / (x₁ - x₂) = -k ∧ ((7:ℝ) - 1) / (2 - 5) = -2 := by
  refine ⟨?_, (napaka_obrnjen k n x₁ y₁ x₂ y₂ hx.ne hA hB).2.2.1, by norm_num⟩
  rw [k_iz_dveh_tock k n x₁ y₁ x₂ y₂ hx.ne hA hB]
  exact div_pos (by linarith) (by linarith)
/-- Predpostavke trditve `preveri2_vrstni_red` se dajo izpolniti (y = 2x − 3, točki (2, 1) in (5, 7)). -/
example := preveri2_vrstni_red 2 (-3) 2 1 5 7 (by norm_num) (by norm_num) (by rw [na_grafu]; norm_num)
  (by rw [na_grafu]; norm_num)

/-- Preveri se 3, prva tabela: vrednosti −4, −3, −2 pri x = 0, 1, 2 ima med linearnimi funkcijami natanko y = x − 4;
y = −4x + 1 ima začetno vrednost 1.
trditev: MAT-SS-1/linearna-funkcija#preveri3-zamenjava
besedilo: »Zamenjal si $k$ in $n$: to je tabela za $y = x - 4$. Začetna vrednost je $n = 1$.« -/
theorem preveri3_zamenjava (k n : ℝ) : ((lin k n 0 = -4 ∧ lin k n 1 = -3 ∧ lin k n 2 = -2) ↔ k = 1 ∧ n = -4) ∧
    lin (-4) 1 0 = 1 := by
  simp only [lin]
  refine ⟨⟨fun ⟨h0, h1, _⟩ => ⟨by linarith, by linarith⟩, ?_⟩, by norm_num⟩
  rintro ⟨rfl, rfl⟩; norm_num

/-- Preveri se 3, druga tabela: vrednosti 1, 5, 9 ima natanko y = 4x + 1; ta narašča, y = −4x + 1 pa pada.
trditev: MAT-SS-1/linearna-funkcija#preveri3-minus
besedilo: »Izpustil si minus pri $k$: to je $y = 4x + 1$, ki narašča.« -/
theorem preveri3_minus (k n : ℝ) : ((lin k n 0 = 1 ∧ lin k n 1 = 5 ∧ lin k n 2 = 9) ↔ k = 4 ∧ n = 1) ∧
    StrictMono (lin 4 1) ∧ StrictAnti (lin (-4) 1) := by
  refine ⟨?_, narasca 4 1 (by norm_num), pada (-4) 1 (by norm_num)⟩
  simp only [lin]
  refine ⟨fun ⟨h0, h1, _⟩ => ⟨by linarith, by linarith⟩, ?_⟩
  rintro ⟨rfl, rfl⟩; norm_num

/-- Preveri se 4, napačni odgovor 7: 7 je padec na uro (k = −7), po 7 urah baterija ni prazna (51 %); ničla je 100/7.
trditev: MAT-SS-1/linearna-funkcija#preveri4-sedem
besedilo: »$7$ je smerni koeficient (poraba na uro), ne čas. Iščeš ničlo funkcije $y = -7x + 100$.« -/
theorem preveri4_sedem : (∀ x, lin (-7) 100 x - lin (-7) 100 (x + 1) = 7) ∧ lin (-7) 100 7 = 51 ∧
    {x | lin (-7) 100 x = 0} = {100 / 7} := by
  refine ⟨fun x => by simp only [lin]; ring, by norm_num [lin], ?_⟩
  rw [(nicla_obrazec (-7) 100).2 (by norm_num)]; norm_num

/-- Preveri se 4, napačni odgovor 100: 100 je vrednost pri x = 0 (n), ničla je tam, kjer graf seka os x (y = 0), to je 100/7.
trditev: MAT-SS-1/linearna-funkcija#preveri4-sto
besedilo: »$100$ je začetna vrednost $n$, ne ničla. Ničla je tam, kjer je $y = 0$.« -/
theorem preveri4_sto : lin (-7) 100 0 = 100 ∧ lin (-7) 100 100 ≠ 0 ∧ graf (lin (-7) 100) ∩ osX = {(100 / 7, 0)} := by
  refine ⟨by norm_num [lin], by norm_num [lin], ?_⟩
  rw [presek_osX (-7) 100 (by norm_num)]; norm_num

/-- Preveri se 4, napačni odgovor −14: ničla je −n/k = −100/(−7) > 0; pri −14 funkcija ni 0.
trditev: MAT-SS-1/linearna-funkcija#preveri4-predznak
besedilo: »Napačen predznak: $x_0 = -\dfrac{n}{k} = -\dfrac{100}{-7}$, kar je pozitivno.« -/
theorem preveri4_predznak (x₀ : ℝ) (h : lin (-7) 100 x₀ = 0) : x₀ = -100 / -7 ∧ 0 < x₀ ∧ lin (-7) 100 (-14) ≠ 0 := by
  have e := ((ponovitev_nicla (-7) 100 (by norm_num)).2 x₀).mp h
  exact ⟨e, by rw [e]; norm_num, by norm_num [lin]⟩
/-- Predpostavka trditve `preveri4_predznak` se da izpolniti (x₀ = 100/7). -/
example := preveri4_predznak (100 / 7) (by norm_num [lin])

/-- Preveri se 3: pri y = −4x + 1 so vrednosti pri x = 0, 1, 2 enake 1, −3, −7 (ne −4, −3, −2 in ne 1, 5, 9).
trditev: MAT-SS-1/linearna-funkcija#preveri-3
besedilo: »Pri $x = 0$ je $y = n = 1$, nato se $y$ ob vsakem koraku za $1$ zmanjša za $4$, ker je $k = -4$.« -/
theorem preveri_3 : ((-4:ℝ) * 0 + 1 = 1 ∧ (-4:ℝ) * 1 + 1 = -3 ∧ (-4:ℝ) * 2 + 1 = -7) ∧
    (-4:ℝ) * 0 + 1 ≠ -4 ∧ (-4:ℝ) * 1 + 1 ≠ 5 := by norm_num

/-- Preveri se 4: ničla y = −7x + 100 je x₀ = −100/(−7) = 100/7 ≈ 14 (|100/7 − 14| < 0,5); ni 7, 100 ali −14.
trditev: MAT-SS-1/linearna-funkcija#preveri-4
besedilo: »Ničla funkcije $y = -7x + 100$: $x_0 = \dfrac{100}{7} \approx 14{,}3$. Po približno $14$ urah je baterija prazna.« -/
theorem preveri_4 (x : ℝ) : (-7 * x + 100 = 0 ↔ x = 100 / 7) ∧ -(100:ℝ) / (-7) = 100 / 7 ∧
    |(100:ℝ) / 7 - 14| < 0.5 ∧ (100:ℝ) / 7 ≠ 7 ∧ (100:ℝ) / 7 ≠ 100 ∧ (100:ℝ) / 7 ≠ -14 := by
  refine ⟨⟨fun h => by linarith, fun h => by subst h; norm_num⟩, by norm_num, by norm_num [abs_lt],
    by norm_num, by norm_num, by norm_num⟩

/-! ## RACUN -/

/-- RACUN: vse vrstice bloka (rešitve enačb so dokazane zgoraj kot ↔).
pomozno – zbirni izrek skritega bloka RACUN; njegove vrednosti so citirane pri m1_ploscina, m2_a, m2_b, m2_d in preveri_2 -/
theorem racun : (6:ℝ) * 4 / 2 = 12 ∧ (6.4:ℝ) / 100 = 0.064 ∧ (-0.064:ℝ) * 285 + 48 = 29.76 ∧
    (48:ℝ) / 0.064 = 750 ∧ ((7:ℝ) - 1) / (5 - 2) = 2 := by norm_num

end Evklid.Lekcije.MAT_SS_1.LinearnaFunkcija
