/-
vir: content/lessons/MAT-SS-1/sistemi-linearnih-enacb.md
sha256: 314408126be0bb7846e00cb6170bbb0cf775407a573156d1d545979518658107
Model: neznanke in koeficienti so realna števila, enote (€, mm, °C, °F) so izpuščene; decimalna števila so točna
racionalna števila v ℝ. `resitve` je množica rešitev sistema, `premica a b c` množica točk z ax + by = c (a, b ne
oba 0), kar je dokazano premica (točka + smer, `JePremica`). Premici sta vzporedni (ali sovpadata), ko je
a₁b₂ − a₂b₁ = 0, različni, ko sta različni množici točk. »Račun da 0 = d« pomeni: l-kratnik prve in m-kratnik druge
enačbe v vsoti izničita obe neznanki, na desni ostane d. Živali in vstopnice so seznami, x in y njihova števila.
Približki (Naloga 2 c, Preveri se 2) so |točna − približek| < pol enote zadnjega mesta (»blizu (3, 7)«: < 1/2 v obeh
koordinatah). »Običajno natanko ena rešitev« je dokazano kot: natanko ena pri a₁b₂ − a₂b₁ ≠ 0.
Ni v Leanu: risbe in simulacija (grafična metoda, »odčitamo presečišče«, »iz risbe le ocenimo«); beseda »običajno«;
splošna oblika sistema in »rešitev je par (x, y)« (definiciji); vrstica glave tabele v Razlagi 1; postopki v korakih
(»enačbi uredimo v obliko ax + by = c«, zamenjava, nasprotni koeficienti, Ponovitev, Ustno 3) in nasveti (»najraje
koeficient 1«, »raje množi z negativnim številom«, »izberi neznanko z najkrajšim množenjem«, kdaj je katera metoda
praktična) kot navodila; vsebinski podatki (Sibirija, Velika planina); Naloga 3 d) risba; besedila nalog, vprašanja in
ponujeni odgovori; točkovanje maturitetnih nalog.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.SistemiLinearnihEnacb

/-! ## Uvod -/

/-- Zakaj se tega učimo: y = 1,8x + 32 da pare 0 °C → 32 °F, 10 °C → 50 °F, 20 °C → 68 °F; vsakih 10 °C
prinese 18 °F; v teh parih je število v °F večje.
trditev: MAT-SS-1/sistemi-linearnih-enacb#uvod-pari
besedilo: »$0\,°\text{C}$ je $32\,°\text{F}$, $10\,°\text{C}$ je $50\,°\text{F}$, $20\,°\text{C}$ je $68\,°\text{F}$. Število v °F je tu vedno večje.« -/
theorem uvod_pari : (1.8:ℝ) * 0 + 32 = 32 ∧ (1.8:ℝ) * 10 + 32 = 50 ∧ (1.8:ℝ) * 20 + 32 = 68 ∧
    (50:ℝ) - 32 = 18 ∧ (68:ℝ) - 50 = 18 ∧ (18:ℝ) / 10 = 1.8 ∧
    (0:ℝ) < 32 ∧ (10:ℝ) < 50 ∧ (20:ℝ) < 68 := by norm_num

/-- Zakaj se tega učimo: pari (0, 32) in (10, 50) natanko določata y = 1,8x + 32.
trditev: MAT-SS-1/sistemi-linearnih-enacb#uvod-predpis
besedilo: »vsakih $10\,°\text{C}$ prinese $18\,°\text{F}$ več, torej vsaka stopinja Celzija $1{,}8\,°\text{F}$, začne pa se pri $32\,°\text{F}$. Zato je $y = 1{,}8x + 32$« -/
theorem uvod_predpis (k n : ℝ) : (k * 0 + n = 32 ∧ k * 10 + n = 50) ↔ (k = 1.8 ∧ n = 32) := by
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Razlaga 3, Premisli: sistem y = 1,8x + 32, y = x ima natanko rešitev x = y = −40 (pod lediščem):
x = 1,8x + 32 ⇔ −0,8x = 32 ⇔ x = −40.
trditev: MAT-SS-1/sistemi-linearnih-enacb#uvod-sistem
besedilo: »$x = 1{,}8x + 32$, torej $-0{,}8x = 32$ in $x = -40$. Pri $-40\,°\text{C}$ termometer kaže tudi $-40\,°\text{F}$.« -/
theorem uvod_sistem (x y : ℝ) : (y = 1.8 * x + 32 ∧ y = x) ↔ (x = -40 ∧ y = -40) := by
  constructor
  · rintro ⟨h1, h2⟩
    have h3 : x = 1.8 * x + 32 := by rw [h2] at h1; exact h1
    have h4 : -0.8 * x = 32 := by linarith
    have hx : x = -40 := by linarith
    exact ⟨hx, by rw [h2, hx]⟩
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Razlaga 3, Premisli: −40 je pod lediščem.
trditev: MAT-SS-1/sistemi-linearnih-enacb#pod-lediscem
besedilo: »Pod lediščem.«
besedilo-kratko: odgovor v Premisli je ta kratki stavek -/
theorem pod_lediscem : (-40:ℝ) < 0 := by norm_num

/-! ## Razlaga 1: rešitev sistema -/

/-- Razlaga 1: sistem x + y = 6, y = 2x ima natanko rešitev (2, 4).
trditev: MAT-SS-1/sistemi-linearnih-enacb#r1-sistem
besedilo: »Le pri $x = 2$ se ujemata: par $(2, 4)$ ustreza obema enačbama.« -/
theorem r1_sistem (x y : ℝ) : (x + y = 6 ∧ y = 2 * x) ↔ (x = 2 ∧ y = 4) := by
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Razlaga 1, tabela: y iz x + y = 6 je 6, 5, 4, 3, y iz y = 2x je 0, 2, 4, 6 pri x = 0, 1, 2, 3; ujemata se
samo pri x = 2.
trditev: MAT-SS-1/sistemi-linearnih-enacb#r1-tabela
besedilo: »Le pri $x = 2$ se ujemata« -/
theorem r1_tabela : ((6:ℝ) - 0 = 6 ∧ (6:ℝ) - 1 = 5 ∧ (6:ℝ) - 2 = 4 ∧ (6:ℝ) - 3 = 3) ∧
    ((2:ℝ) * 0 = 0 ∧ (2:ℝ) * 1 = 2 ∧ (2:ℝ) * 2 = 4 ∧ (2:ℝ) * 3 = 6) ∧
    (∀ x : ℝ, 6 - x = 2 * x ↔ x = 2) := by
  refine ⟨by norm_num, by norm_num, fun x => ⟨fun h => by linarith, fun h => by subst h; norm_num⟩⟩

/-- Razlaga 1: ena sama enačba x + y = 6 ima neskončno mnogo rešitev.
pomozno – izrek je le primer x + y = 6, lekcija trdi splošno »Ena sama enačba ima neskončno mnogo rešitev« -/
theorem r1_ena_enacba : Set.Infinite {p : ℝ × ℝ | p.1 + p.2 = 6} := by
  refine Set.infinite_of_injective_forall_mem (f := fun t : ℝ => (t, 6 - t)) ?_ ?_
  · intro a b h
    exact (Prod.ext_iff.mp h).1
  · intro t
    show t + (6 - t) = 6
    ring

/-! ## Splošni sistem: koliko rešitev -/

/-- Pomožno: množica rešitev sistema a₁x + b₁y = c₁, a₂x + b₂y = c₂. -/
def resitve (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) : Set (ℝ × ℝ) :=
  {p | a₁ * p.1 + b₁ * p.2 = c₁ ∧ a₂ * p.1 + b₂ * p.2 = c₂}

/-- Pomožno: množica točk (x, y) z ax + by = c. -/
def premica (a b c : ℝ) : Set (ℝ × ℝ) := {p | a * p.1 + b * p.2 = c}

/-- Pomožno: množica točk ravnine je premica, če gre skozi neko točko p₀ v smeri v ≠ 0. -/
def JePremica (S : Set (ℝ × ℝ)) : Prop := ∃ p₀ v : ℝ × ℝ, v ≠ 0 ∧ S = {p | ∃ t : ℝ, p = p₀ + t • v}

/-- Razlaga 2: rešitve ax + by = c (a in b nista oba 0) so natanko točke premice skozi
(ac/(a² + b²), bc/(a² + b²)) v smeri (b, −a).
trditev: MAT-SS-1/sistemi-linearnih-enacb#enacba-premice
besedilo: »vsaka linearna enačba z dvema neznankama (če $a$ in $b$ nista oba $0$) enačba premice« -/
theorem je_premica (a b c : ℝ) (h : a ≠ 0 ∨ b ≠ 0) : JePremica (premica a b c) := by
  have hs : a ^ 2 + b ^ 2 ≠ 0 := by
    rcases h with h | h <;> positivity
  refine ⟨(a * c / (a ^ 2 + b ^ 2), b * c / (a ^ 2 + b ^ 2)), (b, -a), ?_, ?_⟩
  · intro h0
    have e1 : b = 0 := congrArg Prod.fst h0
    have e2 : -a = 0 := congrArg Prod.snd h0
    rcases h with h | h
    · exact h (by linarith)
    · exact h e1
  · ext ⟨x, y⟩
    constructor
    · intro hp
      have hp' : a * x + b * y = c := hp
      subst hp'
      refine ⟨(b * x - a * y) / (a ^ 2 + b ^ 2), Prod.ext ?_ ?_⟩
      · show x = a * (a * x + b * y) / (a ^ 2 + b ^ 2) + (b * x - a * y) / (a ^ 2 + b ^ 2) * b
        field_simp; ring
      · show y = b * (a * x + b * y) / (a ^ 2 + b ^ 2) + (b * x - a * y) / (a ^ 2 + b ^ 2) * (-a)
        field_simp; ring
    · rintro ⟨t, ht⟩
      have hx : x = a * c / (a ^ 2 + b ^ 2) + t * b := congrArg Prod.fst ht
      have hy : y = b * c / (a ^ 2 + b ^ 2) + t * (-a) := congrArg Prod.snd ht
      show a * x + b * y = c
      rw [hx, hy]; field_simp; ring

/-- Predpostavka `je_premica` se da izpolniti (x + y = 6). -/
example := je_premica 1 1 6 (by norm_num)

/-- Množenje enačbe z l ≠ 0 ne spremeni rešitev.
pomozno -/
theorem pomnozi' (a b c l x y : ℝ) (hl : l ≠ 0) : a * x + b * y = c ↔ (l * a) * x + (l * b) * y = l * c := by
  rw [show (l * a) * x + (l * b) * y = l * (a * x + b * y) by ring]
  exact (mul_right_inj' hl).symm

/-- Razlaga 1: ena sama linearna enačba ax + by = c (a in b nista oba 0) ima neskončno mnogo rešitev.
trditev: MAT-SS-1/sistemi-linearnih-enacb#ena-enacba
besedilo: »Ena sama enačba ima neskončno mnogo rešitev« -/
theorem ena_enacba_neskoncno (a b c : ℝ) (h : a ≠ 0 ∨ b ≠ 0) : (premica a b c).Infinite := by
  obtain ⟨p₀, v, hv, hS⟩ := je_premica a b c h
  rw [hS]
  refine Set.infinite_of_injective_forall_mem (f := fun t : ℝ => p₀ + t • v) ?_ fun t => ⟨t, rfl⟩
  intro s t hst
  exact smul_left_injective ℝ hv (add_left_cancel hst)

/-- Predpostavka `ena_enacba_neskoncno` se da izpolniti (x + y = 6). -/
example := ena_enacba_neskoncno 1 1 6 (by norm_num)

/-- Razlaga 1: x + y = 6 in y = 2x (tj. 2x − y = 0) imata vsaka zase neskončno mnogo rešitev.
trditev: MAT-SS-1/sistemi-linearnih-enacb#r1-vsaka
besedilo: »Vzemimo enačbi $x + y = 6$ in $y = 2x$. Vsaka ima veliko rešitev« -/
theorem r1_vsaka : {p : ℝ × ℝ | p.1 + p.2 = 6}.Infinite ∧ {p : ℝ × ℝ | p.2 = 2 * p.1}.Infinite := by
  constructor
  · refine Set.infinite_of_injective_forall_mem (f := fun t : ℝ => (t, 6 - t))
      (fun a b h => (Prod.ext_iff.mp h).1) fun t => ?_
    show t + (6 - t) = 6; ring
  · exact Set.infinite_of_injective_forall_mem (f := fun t : ℝ => (t, 2 * t))
      (fun a b h => (Prod.ext_iff.mp h).1) fun t => rfl

/-- Razlaga 1 in 5 (natančna oblika »sistem ima običajno natanko eno rešitev«): če je a₁b₂ − a₂b₁ ≠ 0, ima
sistem natanko eno rešitev.
trditev: MAT-SS-1/sistemi-linearnih-enacb#ena-resitev
besedilo: »sistem pa običajno natanko eno« -/
theorem ena_resitev (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) (hD : a₁ * b₂ - a₂ * b₁ ≠ 0) :
    ∃! p : ℝ × ℝ, p ∈ resitve a₁ b₁ c₁ a₂ b₂ c₂ := by
  refine ⟨((c₁ * b₂ - c₂ * b₁) / (a₁ * b₂ - a₂ * b₁), (a₁ * c₂ - a₂ * c₁) / (a₁ * b₂ - a₂ * b₁)),
    ⟨?_, ?_⟩, ?_⟩
  · show a₁ * ((c₁ * b₂ - c₂ * b₁) / (a₁ * b₂ - a₂ * b₁)) + b₁ * ((a₁ * c₂ - a₂ * c₁) / (a₁ * b₂ - a₂ * b₁))
      = c₁
    rw [mul_div_assoc', mul_div_assoc', ← add_div, div_eq_iff hD]; ring
  · show a₂ * ((c₁ * b₂ - c₂ * b₁) / (a₁ * b₂ - a₂ * b₁)) + b₂ * ((a₁ * c₂ - a₂ * c₁) / (a₁ * b₂ - a₂ * b₁))
      = c₂
    rw [mul_div_assoc', mul_div_assoc', ← add_div, div_eq_iff hD]; ring
  · rintro ⟨x, y⟩ ⟨h1, h2⟩
    simp only at h1 h2
    refine Prod.ext ?_ ?_
    · show x = _
      rw [eq_div_iff hD]; linear_combination b₂ * h1 - b₁ * h2
    · show y = _
      rw [eq_div_iff hD]; linear_combination a₁ * h2 - a₂ * h1

/-- Predpostavka `ena_resitev` se da izpolniti (Primer 2: a₁ = 2, b₁ = 1, a₂ = 3, b₂ = −2). -/
example := ena_resitev 2 1 11 3 (-2) 6 (by norm_num)

/-- Razlaga 5 in Ustno vprašanje 1: če je a₁b₂ − a₂b₁ = 0 (prva enačba ima a₁, b₁ ne oba 0), sistem nima
natanko ene rešitve (premici sta vzporedni ali sovpadata).
pomozno – sestavni del trditve o treh primerih; lekcija pogoja a₁b₂ − a₂b₁ = 0 ne omenja -/
theorem ni_ene_resitve (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) (h₁ : a₁ ≠ 0 ∨ b₁ ≠ 0) (hD : a₁ * b₂ - a₂ * b₁ = 0) :
    ¬ ∃! p : ℝ × ℝ, p ∈ resitve a₁ b₁ c₁ a₂ b₂ c₂ := by
  rintro ⟨⟨x, y⟩, ⟨h1, h2⟩, hu⟩
  simp only at h1 h2
  have := hu (x + b₁, y - a₁) ⟨by simp only; linear_combination h1,
    by simp only; linear_combination h2 - hD⟩
  have e1 : x + b₁ = x := congrArg Prod.fst this
  have e2 : y - a₁ = y := congrArg Prod.snd this
  rcases h₁ with h | h
  · exact h (by linarith)
  · exact h (by linarith)

/-- Predpostavke `ni_ene_resitve` se dajo izpolniti (x + y = 3, 2x + 2y = 8). -/
example := ni_ene_resitve 1 1 3 2 2 8 (by norm_num) (by norm_num)

/-- Razlaga 5 in Ustno vprašanje 1: če je a₁b₂ − a₂b₁ = 0 (a₁, b₁ ne oba 0) in ima sistem kakšno rešitev,
ima neskončno mnogo rešitev. Skupaj z `ena_resitev` in `ni_ene_resitve`: ena, nobena ali neskončno.
pomozno – sestavni del trditve o treh primerih; lekcija pogoja a₁b₂ − a₂b₁ = 0 ne omenja -/
theorem neskoncno_resitev (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) (h₁ : a₁ ≠ 0 ∨ b₁ ≠ 0) (hD : a₁ * b₂ - a₂ * b₁ = 0)
    (hp : (resitve a₁ b₁ c₁ a₂ b₂ c₂).Nonempty) : (resitve a₁ b₁ c₁ a₂ b₂ c₂).Infinite := by
  obtain ⟨⟨x, y⟩, h1, h2⟩ := hp
  simp only at h1 h2
  refine Set.infinite_of_injective_forall_mem (f := fun t : ℝ => (x + t * b₁, y - t * a₁)) ?_ ?_
  · intro s t hst
    have e1 : x + s * b₁ = x + t * b₁ := congrArg Prod.fst hst
    have e2 : y - s * a₁ = y - t * a₁ := congrArg Prod.snd hst
    rcases h₁ with h | h
    · exact mul_right_cancel₀ h (by linarith)
    · exact mul_right_cancel₀ h (by linarith)
  · intro t
    exact ⟨by simp only; linear_combination h1, by simp only; linear_combination h2 - t * hD⟩

/-- Predpostavke `neskoncno_resitev` se dajo izpolniti (x + y = 3, 2x + 2y = 6, rešitev (3, 0)). -/
example := neskoncno_resitev 1 1 3 2 2 6 (by norm_num) (by norm_num) ⟨(3, 0), by norm_num [resitve]⟩

/-- Razlaga 2: če premici nista vzporedni (a₁b₂ − a₂b₁ ≠ 0), imata natanko eno skupno točko in ta je edina
rešitev sistema.
trditev: MAT-SS-1/sistemi-linearnih-enacb#presecisce
besedilo: »rešitev sistema so koordinate **presečišča** premic, ker je presečišče edina točka, ki leži na obeh premicah.« -/
theorem presecisce (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) (hD : a₁ * b₂ - a₂ * b₁ ≠ 0) :
    ∃ p, premica a₁ b₁ c₁ ∩ premica a₂ b₂ c₂ = {p} ∧ resitve a₁ b₁ c₁ a₂ b₂ c₂ = {p} := by
  obtain ⟨p, hp, hu⟩ := ena_resitev a₁ b₁ c₁ a₂ b₂ c₂ hD
  have h : resitve a₁ b₁ c₁ a₂ b₂ c₂ = {p} := by
    ext q; exact ⟨fun hq => hu q hq, fun hq => by rw [Set.mem_singleton_iff.mp hq]; exact hp⟩
  exact ⟨p, h, h⟩

/-- Predpostavka `presecisce` se da izpolniti (x + y = 6, 2x − y = 0). -/
example := presecisce 1 1 6 2 (-1) 0 (by norm_num)

/-- Pri a₁b₂ − a₂b₁ = 0 (obe enačbi neničelni) je leva stran druge enačbe l-kratnik leve strani prve, l ≠ 0.
pomozno -/
theorem veckratnik (a₁ b₁ a₂ b₂ : ℝ) (h₁ : a₁ ≠ 0 ∨ b₁ ≠ 0) (h₂ : a₂ ≠ 0 ∨ b₂ ≠ 0)
    (hD : a₁ * b₂ - a₂ * b₁ = 0) : ∃ l : ℝ, l ≠ 0 ∧ a₂ = l * a₁ ∧ b₂ = l * b₁ := by
  have key : ∃ l : ℝ, a₂ = l * a₁ ∧ b₂ = l * b₁ := by
    rcases h₁ with h | h
    · exact ⟨a₂ / a₁, by field_simp, by field_simp; linarith⟩
    · exact ⟨b₂ / b₁, by field_simp; linarith, by field_simp⟩
  obtain ⟨l, e1, e2⟩ := key
  refine ⟨l, ?_, e1, e2⟩
  rintro rfl
  rcases h₂ with h | h
  · exact h (by linarith)
  · exact h (by linarith)

/-- Povzetek: pri vzporednih premicah prva enačba, pomnožena z −l in prišteta drugi, izniči obe neznanki;
na desni ostane −lc₁ + c₂. To je ≠ 0 (nemogoča enakost) natanko tedaj, ko sta premici različni, in = 0
natanko tedaj, ko sovpadata. Zgled: x + y = 3, 2x + 2y = 8 da 0 = 2.
trditev: MAT-SS-1/sistemi-linearnih-enacb#racun-lega
besedilo: »Pri vzporednih premicah račun da nemogočo enakost, npr. $0 = 2$; pri sovpadajočih pa $0 = 0$.« -/
theorem racun_lega (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) (h₁ : a₁ ≠ 0 ∨ b₁ ≠ 0) (h₂ : a₂ ≠ 0 ∨ b₂ ≠ 0)
    (hD : a₁ * b₂ - a₂ * b₁ = 0) :
    (∃ l : ℝ, (∀ x y, -l * (a₁ * x + b₁ * y) + (a₂ * x + b₂ * y) = 0) ∧
      (premica a₁ b₁ c₁ ≠ premica a₂ b₂ c₂ ↔ -l * c₁ + c₂ ≠ 0) ∧
      (premica a₁ b₁ c₁ = premica a₂ b₂ c₂ ↔ -l * c₁ + c₂ = 0)) ∧
    (∀ x y : ℝ, -2 * (x + y) + (2 * x + 2 * y) = 0) ∧ (-2:ℝ) * 3 + 8 = 2 := by
  refine ⟨?_, fun x y => by ring, by norm_num⟩
  obtain ⟨l, hl, e1, e2⟩ := veckratnik a₁ b₁ a₂ b₂ h₁ h₂ hD
  have key : premica a₁ b₁ c₁ = premica a₂ b₂ c₂ ↔ -l * c₁ + c₂ = 0 := by
    constructor
    · intro h
      obtain ⟨p, hp⟩ := (ena_enacba_neskoncno a₁ b₁ c₁ h₁).nonempty
      have hq : p ∈ premica a₂ b₂ c₂ := h ▸ hp
      have hp' : a₁ * p.1 + b₁ * p.2 = c₁ := hp
      have hq' : a₂ * p.1 + b₂ * p.2 = c₂ := hq
      rw [e1, e2] at hq'
      linear_combination l * hp' - hq'
    · intro h
      ext p
      have hc : c₂ = l * c₁ := by linarith
      rw [e1, e2, hc]
      exact ⟨fun hp => (pomnozi' a₁ b₁ c₁ l p.1 p.2 hl).mp hp, fun hp => (pomnozi' a₁ b₁ c₁ l p.1 p.2 hl).mpr hp⟩
  exact ⟨l, fun x y => by rw [e1, e2]; ring, not_congr key, key⟩

/-- Predpostavke `racun_lega` se dajo izpolniti (x + y = 3, 2x + 2y = 8). -/
example := racun_lega 1 1 3 2 2 8 (by norm_num) (by norm_num) (by norm_num)

/-- Ustno vprašanje 1: vsaka od obeh enačb določa premico, rešitve so skupne točke. Nevzporedni premici:
natanko ena rešitev, presečišče. Vzporedni in različni: brez rešitve, račun da 0 = −lc₁ + c₂ ≠ 0. Premici
sovpadata: neskončno mnogo rešitev, račun da 0 = 0. (Vzporedni: a₁b₂ − a₂b₁ = 0.)
trditev: MAT-SS-1/sistemi-linearnih-enacb#lege
besedilo: »Vsaka linearna enačba z dvema neznankama, pri kateri koeficienta pri neznankah nista oba enaka $0$, določa premico v ravnini, rešitev sistema pa je skupna točka obeh premic. Če se premici sekata, ima sistem natanko eno rešitev, to je presečišče. Če sta premici vzporedni in različni, sistem nima rešitve, pri računanju pa dobimo protislovje, na primer $0 = 2$. Če premici sovpadata, ima sistem neskončno mnogo rešitev, pri računanju pa dobimo enakost $0 = 0$.« -/
theorem lege (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) (h₁ : a₁ ≠ 0 ∨ b₁ ≠ 0) (h₂ : a₂ ≠ 0 ∨ b₂ ≠ 0) :
    (JePremica (premica a₁ b₁ c₁) ∧ JePremica (premica a₂ b₂ c₂) ∧
      resitve a₁ b₁ c₁ a₂ b₂ c₂ = premica a₁ b₁ c₁ ∩ premica a₂ b₂ c₂) ∧
    (a₁ * b₂ - a₂ * b₁ ≠ 0 → ∃! p, p ∈ premica a₁ b₁ c₁ ∩ premica a₂ b₂ c₂) ∧
    (a₁ * b₂ - a₂ * b₁ = 0 ∧ premica a₁ b₁ c₁ ≠ premica a₂ b₂ c₂ → resitve a₁ b₁ c₁ a₂ b₂ c₂ = ∅ ∧
      ∃ l : ℝ, (∀ x y, -l * (a₁ * x + b₁ * y) + (a₂ * x + b₂ * y) = 0) ∧ -l * c₁ + c₂ ≠ 0) ∧
    (premica a₁ b₁ c₁ = premica a₂ b₂ c₂ → (resitve a₁ b₁ c₁ a₂ b₂ c₂).Infinite ∧
      ∃ l : ℝ, (∀ x y, -l * (a₁ * x + b₁ * y) + (a₂ * x + b₂ * y) = 0) ∧ -l * c₁ + c₂ = 0) := by
  refine ⟨⟨je_premica _ _ _ h₁, je_premica _ _ _ h₂, rfl⟩, ena_resitev a₁ b₁ c₁ a₂ b₂ c₂, ?_, ?_⟩
  · rintro ⟨hD, hne⟩
    obtain ⟨⟨l, hl, hr, -⟩, -⟩ := racun_lega a₁ b₁ c₁ a₂ b₂ c₂ h₁ h₂ hD
    refine ⟨Set.eq_empty_of_forall_notMem ?_, l, hl, hr.mp hne⟩
    rintro p ⟨e1, e2⟩
    exact hr.mp hne (by linear_combination hl p.1 p.2 + l * e1 - e2)
  · intro he
    have hR : resitve a₁ b₁ c₁ a₂ b₂ c₂ = premica a₁ b₁ c₁ := by
      show premica a₁ b₁ c₁ ∩ premica a₂ b₂ c₂ = _
      rw [← he, Set.inter_self]
    have hinf := ena_enacba_neskoncno a₁ b₁ c₁ h₁
    have hD : a₁ * b₂ - a₂ * b₁ = 0 := by
      by_contra hD
      obtain ⟨p, -, hp⟩ := presecisce a₁ b₁ c₁ a₂ b₂ c₂ hD
      rw [hR] at hp
      rw [hp] at hinf
      exact hinf (Set.finite_singleton p)
    obtain ⟨⟨l, hl, -, hr⟩, -⟩ := racun_lega a₁ b₁ c₁ a₂ b₂ c₂ h₁ h₂ hD
    exact ⟨hR ▸ hinf, l, hl, hr.mp he⟩

/-- Predpostavke `lege` se dajo izpolniti (x + y = 3 z 2x + 2y = 8, z 2x + 2y = 6 in z 2x + y = 11). -/
example := (lege 1 1 3 2 2 8 (by norm_num) (by norm_num)).2.2.1 ⟨by norm_num, fun h => by
  have h3 : ((3:ℝ), (0:ℝ)) ∈ premica 1 1 3 := by norm_num [premica]
  rw [h] at h3; norm_num [premica] at h3⟩
example := (lege 1 1 3 2 2 6 (by norm_num) (by norm_num)).2.2.2 (by
  ext p; exact ⟨fun h => by
    have h' : 1 * p.1 + 1 * p.2 = (3:ℝ) := h
    show 2 * p.1 + 2 * p.2 = (6:ℝ); linarith, fun h => by
    have h' : 2 * p.1 + 2 * p.2 = (6:ℝ) := h
    show 1 * p.1 + 1 * p.2 = (3:ℝ); linarith⟩)
example := (lege 1 1 3 2 1 11 (by norm_num) (by norm_num)).2.1 (by norm_num)

/-- Razlaga 5: dve premici imata natanko eno od treh leg – nista vzporedni (ena rešitev), sta vzporedni in
različni (nobene), sovpadata (neskončno mnogo) – in ti trije izidi se med seboj izključujejo.
trditev: MAT-SS-1/sistemi-linearnih-enacb#tri-lege
besedilo: »Premici v ravnini imata natanko eno od treh leg, zato so možni trije primeri« -/
theorem tri_lege (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) (h₁ : a₁ ≠ 0 ∨ b₁ ≠ 0) (h₂ : a₂ ≠ 0 ∨ b₂ ≠ 0) :
    ((a₁ * b₂ - a₂ * b₁ ≠ 0 ∧ ∃! p, p ∈ resitve a₁ b₁ c₁ a₂ b₂ c₂) ∨
      (a₁ * b₂ - a₂ * b₁ = 0 ∧ premica a₁ b₁ c₁ ≠ premica a₂ b₂ c₂ ∧ resitve a₁ b₁ c₁ a₂ b₂ c₂ = ∅) ∨
      (premica a₁ b₁ c₁ = premica a₂ b₂ c₂ ∧ (resitve a₁ b₁ c₁ a₂ b₂ c₂).Infinite)) ∧
    ¬ ((∃! p, p ∈ resitve a₁ b₁ c₁ a₂ b₂ c₂) ∧ resitve a₁ b₁ c₁ a₂ b₂ c₂ = ∅) ∧
    ¬ ((∃! p, p ∈ resitve a₁ b₁ c₁ a₂ b₂ c₂) ∧ (resitve a₁ b₁ c₁ a₂ b₂ c₂).Infinite) ∧
    ¬ (resitve a₁ b₁ c₁ a₂ b₂ c₂ = ∅ ∧ (resitve a₁ b₁ c₁ a₂ b₂ c₂).Infinite) := by
  obtain ⟨-, hs, hv, hi⟩ := lege a₁ b₁ c₁ a₂ b₂ c₂ h₁ h₂
  refine ⟨?_, ?_, ?_, ?_⟩
  · by_cases he : premica a₁ b₁ c₁ = premica a₂ b₂ c₂
    · exact Or.inr (Or.inr ⟨he, (hi he).1⟩)
    · by_cases hD : a₁ * b₂ - a₂ * b₁ = 0
      · exact Or.inr (Or.inl ⟨hD, he, (hv ⟨hD, he⟩).1⟩)
      · exact Or.inl ⟨hD, hs hD⟩
  · rintro ⟨⟨p, hp, -⟩, h⟩; rw [h] at hp; exact hp
  · rintro ⟨⟨p, -, hu⟩, h⟩
    exact h ((Set.finite_singleton p).subset fun q hq => hu q hq)
  · rintro ⟨h, h'⟩; rw [h] at h'; exact h' Set.finite_empty

/-- Predpostavke `tri_lege` se dajo izpolniti (x + y = 3, 2x + 2y = 8). -/
example := tri_lege 1 1 3 2 2 8 (by norm_num) (by norm_num)

/-- Ponovitev: če vsota l-kratnika prve in m-kratnika druge enačbe (obe sta enačbi premic) izniči obe neznanki in da
0 = 2, sistem nima rešitve, premici pa sta vzporedni (a₁b₂ − a₂b₁ = 0) in različni.
trditev: MAT-SS-1/sistemi-linearnih-enacb#formula-nemogoce
besedilo: »$0 = 2$: ni rešitve, premici sta vzporedni« -/
theorem formula_nemogoce (a₁ b₁ c₁ a₂ b₂ c₂ l m : ℝ) (h₁ : a₁ ≠ 0 ∨ b₁ ≠ 0) (h₂ : a₂ ≠ 0 ∨ b₂ ≠ 0)
    (ha : l * a₁ + m * a₂ = 0) (hb : l * b₁ + m * b₂ = 0) (hc : l * c₁ + m * c₂ = 2) :
    resitve a₁ b₁ c₁ a₂ b₂ c₂ = ∅ ∧ a₁ * b₂ - a₂ * b₁ = 0 ∧ premica a₁ b₁ c₁ ≠ premica a₂ b₂ c₂ := by
  have he : resitve a₁ b₁ c₁ a₂ b₂ c₂ = ∅ := by
    refine Set.eq_empty_of_forall_notMem ?_
    rintro p ⟨e1, e2⟩
    have : (0:ℝ) = 2 := by linear_combination hc + l * e1 + m * e2 - p.1 * ha - p.2 * hb
    norm_num at this
  have hD : a₁ * b₂ - a₂ * b₁ = 0 := by
    by_cases hl : l = 0
    · by_cases hm : m = 0
      · rw [hl, hm] at hc; norm_num at hc
      · have : m * (a₁ * b₂ - a₂ * b₁) = 0 := by linear_combination a₁ * hb - b₁ * ha
        exact (mul_eq_zero.mp this).resolve_left hm
    · have : l * (a₁ * b₂ - a₂ * b₁) = 0 := by linear_combination b₂ * ha - a₂ * hb
      exact (mul_eq_zero.mp this).resolve_left hl
  refine ⟨he, hD, fun h => ?_⟩
  have hi := ((lege a₁ b₁ c₁ a₂ b₂ c₂ h₁ h₂).2.2.2 h).1
  rw [he] at hi; exact hi Set.finite_empty

/-- Predpostavke `formula_nemogoce` se dajo izpolniti (x + y = 3, 2x + 2y = 8, l = −2, m = 1). -/
example := formula_nemogoce 1 1 3 2 2 8 (-2) 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Ponovitev: če vsota l-kratnika prve in m-kratnika druge enačbe (l, m nista oba 0) da 0 = 0, premici
sovpadata in rešitev je neskončno mnogo.
trditev: MAT-SS-1/sistemi-linearnih-enacb#formula-vedno
besedilo: »$0 = 0$: neskončno rešitev, premici sovpadata« -/
theorem formula_vedno (a₁ b₁ c₁ a₂ b₂ c₂ l m : ℝ) (h₁ : a₁ ≠ 0 ∨ b₁ ≠ 0) (h₂ : a₂ ≠ 0 ∨ b₂ ≠ 0)
    (hlm : l ≠ 0 ∨ m ≠ 0) (ha : l * a₁ + m * a₂ = 0) (hb : l * b₁ + m * b₂ = 0) (hc : l * c₁ + m * c₂ = 0) :
    (resitve a₁ b₁ c₁ a₂ b₂ c₂).Infinite ∧ premica a₁ b₁ c₁ = premica a₂ b₂ c₂ := by
  have nic : ∀ k a b : ℝ, (a ≠ 0 ∨ b ≠ 0) → k * a = 0 → k * b = 0 → k = 0 := by
    intro k a b h e1 e2
    rcases h with h | h
    · exact (mul_eq_zero.mp e1).resolve_right h
    · exact (mul_eq_zero.mp e2).resolve_right h
  have hl : l ≠ 0 := by
    intro h; rw [h] at ha hb
    exact hlm.elim (fun h' => h' h) fun h' => h' (nic m a₂ b₂ h₂ (by linarith) (by linarith))
  have hm : m ≠ 0 := by
    intro h; rw [h] at ha hb
    exact hl (nic l a₁ b₁ h₁ (by linarith) (by linarith))
  have he : premica a₁ b₁ c₁ = premica a₂ b₂ c₂ := by
    ext p
    constructor
    · intro hp
      have hp' : a₁ * p.1 + b₁ * p.2 = c₁ := hp
      have : m * (a₂ * p.1 + b₂ * p.2 - c₂) = 0 := by linear_combination p.1 * ha + p.2 * hb - hc - l * hp'
      show a₂ * p.1 + b₂ * p.2 = c₂
      linarith [(mul_eq_zero.mp this).resolve_left hm]
    · intro hp
      have hp' : a₂ * p.1 + b₂ * p.2 = c₂ := hp
      have : l * (a₁ * p.1 + b₁ * p.2 - c₁) = 0 := by linear_combination p.1 * ha + p.2 * hb - hc - m * hp'
      show a₁ * p.1 + b₁ * p.2 = c₁
      linarith [(mul_eq_zero.mp this).resolve_left hl]
  exact ⟨((lege a₁ b₁ c₁ a₂ b₂ c₂ h₁ h₂).2.2.2 he).1, he⟩

/-- Predpostavke `formula_vedno` se dajo izpolniti (x + y = 3, 2x + 2y = 6, l = −2, m = 1). -/
example := formula_vedno 1 1 3 2 2 6 (-2) 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-! ## Razlaga 2 -/

/-- Razlaga 2: pri b ≠ 0 je ax + by = c ⇔ y = −a/b·x + c/b (iz enačbe izrazimo y).
pomozno – orodje: splošno izražanje y iz ax + by = c; lekcija ga pove le kot navodilo -/
theorem izrazi_y (a b c x y : ℝ) (hb : b ≠ 0) : a * x + b * y = c ↔ y = -a / b * x + c / b := by
  constructor
  · intro h; field_simp; linarith
  · intro h; rw [h]; field_simp; ring

/-- Predpostavka `izrazi_y` se da izpolniti (b = 1). -/
example := izrazi_y 1 1 6 2 4 (by norm_num)

/-- Razlaga 2: x + y = 6 postane y = 6 − x.
trditev: MAT-SS-1/sistemi-linearnih-enacb#r2-izrazi
besedilo: »npr. $x + y = 6$ postane $y = 6 - x$« -/
theorem r2_izrazi (x y : ℝ) : x + y = 6 ↔ y = 6 - x := ⟨fun h => by linarith, fun h => by linarith⟩

/-! ## Razlaga 3: zamenjava -/

/-- Razlaga 3 (zamenjava): če je y = f(x), lahko y v drugi enačbi zamenjamo z f(x); množica rešitev se ne
spremeni.
pomozno – orodje: splošna zamenjava y = f(x); lekcija je ne trdi kot izrek -/
theorem zamenjava (f : ℝ → ℝ) (P : ℝ → ℝ → Prop) (x y : ℝ) :
    (y = f x ∧ P x y) ↔ (y = f x ∧ P x (f x)) := by
  constructor
  · rintro ⟨rfl, h⟩; exact ⟨rfl, h⟩
  · rintro ⟨rfl, h⟩; exact ⟨rfl, h⟩

/-- Ponovitev (zamenjava splošno): pri b₁ ≠ 0 iz prve enačbe izrazimo y = (c₁ − a₁x)/b₁ in ga vstavimo v
drugo; dobljeni sistem ima iste rešitve.
trditev: MAT-SS-1/sistemi-linearnih-enacb#zamenjava-splosno
besedilo: »zamenjava: izrazi $y = \ldots$ in vstavi v drugo enačbo« -/
theorem zamenjava_splosno (a₁ b₁ c₁ a₂ b₂ c₂ x y : ℝ) (hb : b₁ ≠ 0) :
    (a₁ * x + b₁ * y = c₁ ∧ a₂ * x + b₂ * y = c₂) ↔
      (y = (c₁ - a₁ * x) / b₁ ∧ a₂ * x + b₂ * ((c₁ - a₁ * x) / b₁) = c₂) := by
  have h : a₁ * x + b₁ * y = c₁ ↔ y = (c₁ - a₁ * x) / b₁ := by
    rw [eq_div_iff hb]; constructor <;> intro h <;> linarith
  rw [h]
  exact ⟨fun ⟨e, h2⟩ => ⟨e, e ▸ h2⟩, fun ⟨e, h2⟩ => ⟨e, by rw [e]; exact h2⟩⟩

/-- Predpostavka `zamenjava_splosno` se da izpolniti (2x + y = 11, 3x − 2y = 6). -/
example := zamenjava_splosno 2 1 11 3 (-2) 6 4 3 (by norm_num)

/-- Razlaga 3: x + 2x = 6 ⇔ 3x = 6 ⇔ x = 2, nato y = 2·2 = 4.
trditev: MAT-SS-1/sistemi-linearnih-enacb#r3-zamenjava
besedilo: »dobimo $x + 2x = 6$, torej $3x = 6$ in $x = 2$, nato $y = 2 \cdot 2 = 4$« -/
theorem r3_zamenjava (x : ℝ) : (x + 2 * x = 6 ↔ x = 2) ∧ (2:ℝ) * 2 = 4 := by
  refine ⟨?_, by norm_num⟩
  calc x + 2 * x = 6 ↔ 3 * x = 6 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 2 := ⟨fun h => by linarith, fun h => by linarith⟩

/-! ## Razlaga 4 in 6: nasprotni koeficienti, ekvivalentna preoblikovanja -/

/-- Razlaga 4, Premisli: enačbi smemo sešteti (iz a = b in c = d sledi a + c = b + d).
trditev: MAT-SS-1/sistemi-linearnih-enacb#sestej
besedilo: »Če enakim številom prištejemo enaki števili, dobimo spet enakost.« -/
theorem sestej (a b c d : ℝ) (h1 : a = b) (h2 : c = d) : a + c = b + d := by rw [h1, h2]

/-- Predpostavki `sestej` se dasta izpolniti. -/
example := sestej (6 + 3) 9 (6 - 3) 3 (by norm_num) (by norm_num)

/-- Razlaga 6 in Ustno vprašanje 2: če drugo enačbo nadomestimo z vsoto obeh (prvo obdržimo), se množica
rešitev ne spremeni.
trditev: MAT-SS-1/sistemi-linearnih-enacb#nadomesti-z-vsoto
besedilo: »Stari in novi sistem imata zato isto množico rešitev« -/
theorem nadomesti_z_vsoto (a₁ b₁ c₁ a₂ b₂ c₂ x y : ℝ) :
    (a₁ * x + b₁ * y = c₁ ∧ a₂ * x + b₂ * y = c₂) ↔
      (a₁ * x + b₁ * y = c₁ ∧ (a₁ + a₂) * x + (b₁ + b₂) * y = c₁ + c₂) := by
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨h1, by linear_combination h1 + h2⟩
  · rintro ⟨h1, h2⟩; exact ⟨h1, by linear_combination h2 - h1⟩

/-- Razlaga 6: če eno enačbo pomnožimo s številom λ ≠ 0 (vse člene), se množica rešitev ne spremeni.
trditev: MAT-SS-1/sistemi-linearnih-enacb#pomnozi
besedilo: »Rešitve sistema ne spremenimo, če eno enačbo pomnožimo s številom, različnim od $0$« -/
theorem pomnozi (a b c l x y : ℝ) (hl : l ≠ 0) : a * x + b * y = c ↔ (l * a) * x + (l * b) * y = l * c := by
  constructor
  · intro h; linear_combination l * h
  · intro h
    have : l * (a * x + b * y - c) = 0 := by linear_combination h
    rcases mul_eq_zero.mp this with h0 | h0
    · exact absurd h0 hl
    · linarith

/-- Predpostavka `pomnozi` se da izpolniti (λ = −2). -/
example := pomnozi 1 1 3 (-2) 1 2 (by norm_num)

/-- Razlaga 4: zamenjava (y iz prve v drugo) in nasprotni koeficienti (prva krat b₂ plus druga krat −b₁, da
y izpade) dasta isto množico rešitev kot sistem (b₁ ≠ 0: v prvi enačbi y nastopa).
trditev: MAT-SS-1/sistemi-linearnih-enacb#enakovredni-metodi
besedilo: »Metodi zamenjave in nasprotnih koeficientov sta enakovredni: obe dasta isto rešitev« -/
theorem enakovredni_metodi (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) (hb : b₁ ≠ 0) :
    {p : ℝ × ℝ | p.2 = (c₁ - a₁ * p.1) / b₁ ∧ a₂ * p.1 + b₂ * ((c₁ - a₁ * p.1) / b₁) = c₂} =
      resitve a₁ b₁ c₁ a₂ b₂ c₂ ∧
    {p : ℝ × ℝ | a₁ * p.1 + b₁ * p.2 = c₁ ∧ (b₂ * a₁ + -b₁ * a₂) * p.1 = b₂ * c₁ + -b₁ * c₂} =
      resitve a₁ b₁ c₁ a₂ b₂ c₂ := by
  constructor
  · ext p; exact (zamenjava_splosno a₁ b₁ c₁ a₂ b₂ c₂ p.1 p.2 hb).symm
  · ext p
    constructor
    · rintro ⟨h1, h2⟩
      refine ⟨h1, ?_⟩
      have : b₁ * (a₂ * p.1 + b₂ * p.2 - c₂) = 0 := by linear_combination b₂ * h1 - h2
      linarith [(mul_eq_zero.mp this).resolve_left hb]
    · rintro ⟨h1, h2⟩
      exact ⟨h1, by linear_combination b₂ * h1 - b₁ * h2⟩

/-- Predpostavka `enakovredni_metodi` se da izpolniti (3x + 2y = 7, 5x − 4y = −3). -/
example := enakovredni_metodi 3 2 7 5 (-4) (-3) (by norm_num)

/-- Razlaga 4: x + y = 9, x − y = 3: vsota je 2x = 12, rešitev natanko (6, 3).
trditev: MAT-SS-1/sistemi-linearnih-enacb#r4-prvi
besedilo: »dobiš $2x = 12$. Neznanka $y$ je izginila, ker sta $+y$ in $-y$ skupaj $0$. Iz $x = 6$ sledi še $y = 3$.« -/
theorem r4_prvi (x y : ℝ) : (x + y = 9 ∧ x - y = 3) ↔ (x = 6 ∧ y = 3) := by
  constructor
  · rintro ⟨h1, h2⟩
    have h3 : 2 * x = 12 := by linarith
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Razlaga 4: pri 3x + y = 7, x + y = 3 vsota da 4x + 2y = 10 (y ne izpade); z −1 pomnožena druga enačba
−x − y = −3 da v vsoti 2x = 4; rešitev natanko (2, 1).
trditev: MAT-SS-1/sistemi-linearnih-enacb#r4-drugi
besedilo: »Drugo enačbo zato najprej pomnožimo z $-1$: $-x - y = -3$. Zdaj imamo $+y$ in $-y$, vsota da $2x = 4$, torej $x = 2$ in $y = 1$.« -/
theorem r4_drugi (x y : ℝ) :
    ((3 * x + y = 7 ∧ x + y = 3) → 4 * x + 2 * y = 10 ∧ -x - y = -3 ∧ 2 * x = 4) ∧
      ((3 * x + y = 7 ∧ x + y = 3) ↔ (x = 2 ∧ y = 1)) := by
  refine ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith, by linarith⟩, ⟨?_, ?_⟩⟩
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Predpostavke `r4_drugi` se dajo izpolniti. -/
example := (r4_drugi 2 1).1 ⟨by norm_num, by norm_num⟩

/-! ## Razlaga 5: lega premic -/

/-- Razlaga 5 (premici se sekata): pri k₁ ≠ k₂ imata y = k₁x + n₁ in y = k₂x + n₂ natanko eno skupno točko.
trditev: MAT-SS-1/sistemi-linearnih-enacb#sekata
besedilo: »premici **se sekata**: natanko ena rešitev« -/
theorem sekata (k₁ n₁ k₂ n₂ : ℝ) (hk : k₁ ≠ k₂) :
    ∃! p : ℝ × ℝ, p.2 = k₁ * p.1 + n₁ ∧ p.2 = k₂ * p.1 + n₂ := by
  have hd : k₁ - k₂ ≠ 0 := sub_ne_zero.mpr hk
  refine ⟨((n₂ - n₁) / (k₁ - k₂), k₁ * ((n₂ - n₁) / (k₁ - k₂)) + n₁), ⟨rfl, ?_⟩, ?_⟩
  · have hc : (n₂ - n₁) / (k₁ - k₂) * (k₁ - k₂) = n₂ - n₁ := div_mul_cancel₀ _ hd
    simp only
    linear_combination hc
  · rintro ⟨x, y⟩ ⟨h1, h2⟩
    simp only at h1 h2
    have hx : x = (n₂ - n₁) / (k₁ - k₂) := by
      rw [eq_div_iff hd]; linear_combination h2 - h1
    refine Prod.ext hx ?_
    simp only
    rw [h1, hx]

/-- Predpostavka `sekata` se da izpolniti (k₁ = 1, k₂ = −1). -/
example := sekata 1 1 (-1) 5 (by norm_num)

/-- Razlaga 5 (vzporedni premici): pri k₁ = k₂ in n₁ ≠ n₂ ni skupne točke.
trditev: MAT-SS-1/sistemi-linearnih-enacb#vzporedni
besedilo: »premici **sta vzporedni**: nobene rešitve« -/
theorem vzporedni (k n₁ n₂ : ℝ) (hn : n₁ ≠ n₂) : ∀ x y : ℝ, ¬ (y = k * x + n₁ ∧ y = k * x + n₂) := by
  rintro x y ⟨h1, h2⟩
  exact hn (by linarith)

/-- Predpostavka `vzporedni` se da izpolniti (n₁ = −3, n₂ = 1). -/
example := vzporedni 2 (-3) 1 (by norm_num)

/-- Razlaga 5 (sovpadanje): pri k₁ = k₂ in n₁ = n₂ je vsaka točka premice rešitev, rešitev je neskončno
mnogo.
trditev: MAT-SS-1/sistemi-linearnih-enacb#sovpadata
besedilo: »premici **sovpadata**: neskončno mnogo rešitev« -/
theorem sovpadata (k n : ℝ) :
    Set.Infinite {p : ℝ × ℝ | p.2 = k * p.1 + n ∧ p.2 = k * p.1 + n} := by
  refine Set.infinite_of_injective_forall_mem (f := fun t : ℝ => (t, k * t + n)) ?_ ?_
  · intro a b h
    exact (Prod.ext_iff.mp h).1
  · intro t
    exact ⟨rfl, rfl⟩

/-- Razlaga 5: x + y = 3 in 2x + 2y = 8: −2-kratnik prve plus druga da 0 = 2 (−2·3 + 8 = 2), rešitve ni.
trditev: MAT-SS-1/sistemi-linearnih-enacb#r5-vzporedni
besedilo: »Če prvo pomnožimo z $-2$ in seštejemo, dobimo $0 = 2$, kar je nemogoče, zato rešitve ni.« -/
theorem r5_vzporedni (x y : ℝ) : (-2 * (x + y) + (2 * x + 2 * y) = 0 ∧ (-2:ℝ) * 3 + 8 = 2) ∧
    ¬ (x + y = 3 ∧ 2 * x + 2 * y = 8) := by
  refine ⟨⟨by ring, by norm_num⟩, ?_⟩
  rintro ⟨h1, h2⟩; linarith

/-- Razlaga 5: x + y = 3 in 2x + 2y = 6: −2-kratnik prve plus druga da 0 = 0; rešitve so natanko pari
(x, 3 − x).
trditev: MAT-SS-1/sistemi-linearnih-enacb#r5-sovpadata
besedilo: »Druga enačba je le dvakratnik prve, zato dobimo $0 = 0$ in vsak par $(x, 3 - x)$ je rešitev.« -/
theorem r5_sovpadata (x y : ℝ) : (-2:ℝ) * 3 + 6 = 0 ∧ ((x + y = 3 ∧ 2 * x + 2 * y = 6) ↔ y = 3 - x) := by
  refine ⟨by norm_num, ⟨fun ⟨h1, _⟩ => by linarith, fun h => ⟨by linarith, by linarith⟩⟩⟩

/-! ## Primer 1 -/

/-- Primer 1, koraki 1–3: y = 5 − x; tabeli: y = x + 1 da 1, 3, 4 pri 0, 2, 3; y = 5 − x da 5, 3, 0 pri 0, 2, 5.
trditev: MAT-SS-1/sistemi-linearnih-enacb#p1-tabeli
besedilo: »Iz druge enačbe izrazimo $y$: $y = 5 - x$. 2. Tabela točk za prvo premico $y = x + 1$: pri $x = 0$ je $y = 1$, pri $x = 2$ je $y = 3$, pri $x = 3$ je $y = 4$. 3. Tabela točk za drugo premico $y = 5 - x$: pri $x = 0$ je $y = 5$, pri $x = 2$ je $y = 3$, pri $x = 5$ je $y = 0$.« -/
theorem p1_tabeli (x y : ℝ) : (x + y = 5 ↔ y = 5 - x) ∧
    ((0:ℝ) + 1 = 1 ∧ (2:ℝ) + 1 = 3 ∧ (3:ℝ) + 1 = 4) ∧ ((5:ℝ) - 0 = 5 ∧ (5:ℝ) - 2 = 3 ∧ (5:ℝ) - 5 = 0) :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num⟩

/-- Primer 1, korak 1: iz x + y = 5 izrazimo y = 5 − x.
trditev: MAT-SS-1/sistemi-linearnih-enacb#p1-izrazi
besedilo: »Iz druge enačbe izrazimo $y$: $y = 5 - x$.« -/
theorem p1_izrazi (x y : ℝ) : x + y = 5 ↔ y = 5 - x := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 1, korak 2: na premici y = x + 1 leži nad x = 0 natanko y = 1, nad 2 natanko 3, nad 3 natanko 4.
trditev: MAT-SS-1/sistemi-linearnih-enacb#p1-tabela-prva
besedilo: »Tabela točk za prvo premico $y = x + 1$: pri $x = 0$ je $y = 1$, pri $x = 2$ je $y = 3$, pri $x = 3$ je $y = 4$.« -/
theorem p1_tabela_prva (y : ℝ) : ((0, y) ∈ {p : ℝ × ℝ | p.2 = p.1 + 1} ↔ y = 1) ∧
    ((2, y) ∈ {p : ℝ × ℝ | p.2 = p.1 + 1} ↔ y = 3) ∧ ((3, y) ∈ {p : ℝ × ℝ | p.2 = p.1 + 1} ↔ y = 4) := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [Set.mem_ofPred_eq]

/-- Primer 1, korak 3: na premici y = 5 − x leži nad x = 0 natanko y = 5, nad 2 natanko 3, nad 5 natanko 0.
trditev: MAT-SS-1/sistemi-linearnih-enacb#p1-tabela-druga
besedilo: »Tabela točk za drugo premico $y = 5 - x$: pri $x = 0$ je $y = 5$, pri $x = 2$ je $y = 3$, pri $x = 5$ je $y = 0$.« -/
theorem p1_tabela_druga (y : ℝ) : ((0, y) ∈ {p : ℝ × ℝ | p.2 = 5 - p.1} ↔ y = 5) ∧
    ((2, y) ∈ {p : ℝ × ℝ | p.2 = 5 - p.1} ↔ y = 3) ∧ ((5, y) ∈ {p : ℝ × ℝ | p.2 = 5 - p.1} ↔ y = 0) := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [Set.mem_ofPred_eq]

/-- Primer 1, korak 4: prva premica narašča, druga pada.
trditev: MAT-SS-1/sistemi-linearnih-enacb#p1-lega
besedilo: »Prva narašča, druga pada« -/
theorem p1_lega : StrictMono (fun x : ℝ => x + 1) ∧ StrictAnti (fun x : ℝ => 5 - x) :=
  ⟨fun a b h => by show a + 1 < b + 1; linarith, fun a b h => by show 5 - b < 5 - a; linarith⟩

/-- Primer 1, koraka 4–6: sistem y = x + 1, x + y = 5 ima natanko rešitev (2, 3); preizkus 3 = 2 + 1,
2 + 3 = 5.
trditev: MAT-SS-1/sistemi-linearnih-enacb#p1-sistem
besedilo: »Odgovor: rešitev sistema je $x = 2$, $y = 3$, torej par $(2, 3)$.« -/
theorem p1_sistem (x y : ℝ) : (y = x + 1 ∧ x + y = 5) ↔ (x = 2 ∧ y = 3) := by
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Primer 1, korak 5: par (2, 3) ustreza obema enačbama, zato je rešitev; drugih rešitev ni.
trditev: MAT-SS-1/sistemi-linearnih-enacb#p1-preizkus
besedilo: »Preizkus: $y = x + 1$ da $3 = 2 + 1$, kar velja. $x + y = 5$ da $2 + 3 = 5$, kar velja.« -/
theorem p1_preizkus : ((3:ℝ) = 2 + 1 ∧ (2:ℝ) + 3 = 5) ∧
    {p : ℝ × ℝ | p.2 = p.1 + 1 ∧ p.1 + p.2 = 5} = {(2, 3)} := by
  refine ⟨by norm_num, ?_⟩
  ext ⟨x, y⟩
  rw [Set.mem_singleton_iff, Prod.mk.injEq]
  exact p1_sistem x y

/-! ## Primer 2 -/

/-- Primer 2 (formula): sistem 2x + y = 11, 3x − 2y = 6 ima iste rešitve kot y = 11 − 2x in enačba, ki
nastane, ko ta izraz vstavimo v drugo.
trditev: MAT-SS-1/sistemi-linearnih-enacb#p2-formula
besedilo: »Iz ene enačbe izrazimo neznanko (npr. $y = 11 - 2x$) in jo vstavimo v drugo enačbo.« -/
theorem p2_formula (x y : ℝ) : (2 * x + y = 11 ∧ 3 * x - 2 * y = 6) ↔
    (y = 11 - 2 * x ∧ 3 * x - 2 * (11 - 2 * x) = 6) := by
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨h1, h2⟩; constructor <;> linarith

/-- Primer 2, korak 1: iz 2x + y = 11 izrazimo y = 11 − 2x.
trditev: MAT-SS-1/sistemi-linearnih-enacb#p2-izrazi
besedilo: »Iz prve enačbe izrazimo $y$: $y = 11 - 2x$.« -/
theorem p2_izrazi (x y : ℝ) : 2 * x + y = 11 ↔ y = 11 - 2 * x := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 2, korak 2: ko velja y = 11 − 2x, je druga enačba 3x − 2y = 6 isto kot 3x − 2(11 − 2x) = 6.
trditev: MAT-SS-1/sistemi-linearnih-enacb#p2-vstavi
besedilo: »Vstavimo v drugo enačbo: $3x - 2(11 - 2x) = 6$.« -/
theorem p2_vstavi (x y : ℝ) (h : y = 11 - 2 * x) : 3 * x - 2 * y = 6 ↔ 3 * x - 2 * (11 - 2 * x) = 6 := by rw [h]

/-- Predpostavka `p2_vstavi` se da izpolniti (x = 4, y = 3). -/
example := p2_vstavi 4 3 (by norm_num)

/-- Primer 2, korak 3: 3x − 2(11 − 2x) = 3x − 22 + 4x = 7x − 22, zato so enačbe enakovredne.
trditev: MAT-SS-1/sistemi-linearnih-enacb#p2-oklepaj
besedilo: »Odpremo oklepaj: $3x - 22 + 4x = 6$, torej $7x - 22 = 6$.« -/
theorem p2_oklepaj (x : ℝ) : (3 * x - 2 * (11 - 2 * x) = 6 ↔ 3 * x - 22 + 4 * x = 6) ∧
    (3 * x - 22 + 4 * x = 6 ↔ 7 * x - 22 = 6) := by
  constructor <;> constructor <;> intro h <;> linarith

/-- Primer 2, korak 4: 7x − 22 = 6 ⇔ 7x = 28 ⇔ x = 4.
trditev: MAT-SS-1/sistemi-linearnih-enacb#p2-x
besedilo: »$7x = 28$, od tod $x = 4$.« -/
theorem p2_x (x : ℝ) : (7 * x - 22 = 6 ↔ 7 * x = 28) ∧ (7 * x = 28 ↔ x = 4) := by
  constructor <;> constructor <;> intro h <;> linarith

/-- Primer 2, koraki 1–4: y = 11 − 2x vstavimo: 3x − 2(11 − 2x) = 6 ⇔ 3x − 22 + 4x = 6 ⇔ 7x − 22 = 6 ⇔
7x = 28 ⇔ x = 4.
trditev: MAT-SS-1/sistemi-linearnih-enacb#p2-koraki
besedilo: »Vstavimo v drugo enačbo: $3x - 2(11 - 2x) = 6$. 3. Odpremo oklepaj: $3x - 22 + 4x = 6$, torej $7x - 22 = 6$. 4. $7x = 28$, od tod $x = 4$.« -/
theorem p2_koraki (x : ℝ) : 3 * x - 2 * (11 - 2 * x) = 6 ↔ x = 4 := by
  calc 3 * x - 2 * (11 - 2 * x) = 6 ↔ 3 * x - 22 + 4 * x = 6 := by constructor <;> intro h <;> linarith
    _ ↔ 7 * x - 22 = 6 := by constructor <;> intro h <;> linarith
    _ ↔ 7 * x = 28 := by constructor <;> intro h <;> linarith
    _ ↔ x = 4 := by constructor <;> intro h <;> linarith

/-- Primer 2, korak 5: pri x = 4 da izraz y = 11 − 2x natanko y = 11 − 8 = 3.
trditev: MAT-SS-1/sistemi-linearnih-enacb#p2-y
besedilo: »Vstavimo v izraz za $y$: $y = 11 - 2 \cdot 4 = 11 - 8 = 3$.« -/
theorem p2_y (x y : ℝ) (hx : x = 4) : (y = 11 - 2 * x ↔ y = 3) ∧ (11:ℝ) - 2 * 4 = 11 - 8 ∧ (11:ℝ) - 8 = 3 := by
  subst hx; norm_num

/-- Predpostavka `p2_y` se da izpolniti (x = 4). -/
example := p2_y 4 3 rfl

/-- Primer 2, korak 6: (4, 3) ustreza obema prvotnima enačbama; z le eno zamenjano vrednostjo, npr. (4, 4),
preizkus ne uspe.
trditev: MAT-SS-1/sistemi-linearnih-enacb#p2-preizkus
besedilo: »Preizkus: $2 \cdot 4 + 3 = 11$ velja, $3 \cdot 4 - 2 \cdot 3 = 12 - 6 = 6$ velja.« -/
theorem p2_preizkus : ((4:ℝ), (3:ℝ)) ∈ resitve 2 1 11 3 (-2) 6 ∧ (2:ℝ) * 4 + 3 = 11 ∧
    (3:ℝ) * 4 - 2 * 3 = 12 - 6 ∧ (12:ℝ) - 6 = 6 ∧ ((4:ℝ), (4:ℝ)) ∉ resitve 2 1 11 3 (-2) 6 := by
  norm_num [resitve]

/-- Primer 2, koraka 5–6: y = 11 − 2·4 = 11 − 8 = 3; preizkus 2·4 + 3 = 11, 3·4 − 2·3 = 12 − 6 = 6.
trditev: MAT-SS-1/sistemi-linearnih-enacb#p2-racun
besedilo: »$y = 11 - 2 \cdot 4 = 11 - 8 = 3$. 6. Preizkus: $2 \cdot 4 + 3 = 11$ velja, $3 \cdot 4 - 2 \cdot 3 = 12 - 6 = 6$ velja.« -/
theorem p2_racun : (11:ℝ) - 2 * 4 = 11 - 8 ∧ (11:ℝ) - 8 = 3 ∧ (2:ℝ) * 4 + 3 = 11 ∧
    (3:ℝ) * 4 - 2 * 3 = 12 - 6 ∧ (12:ℝ) - 6 = 6 := by norm_num

/-- Primer 2, odgovor: sistem 2x + y = 11, 3x − 2y = 6 ima natanko rešitev (4, 3).
trditev: MAT-SS-1/sistemi-linearnih-enacb#p2-sistem
besedilo: »Odgovor: $x = 4$, $y = 3$.« -/
theorem p2_sistem (x y : ℝ) : (2 * x + y = 11 ∧ 3 * x - 2 * y = 6) ↔ (x = 4 ∧ y = 3) := by
  constructor
  · rintro ⟨h1, h2⟩
    have hy : y = 11 - 2 * x := by linarith
    rw [hy] at h2
    have hx := (p2_koraki x).mp h2
    exact ⟨hx, by rw [hy, hx]; norm_num⟩
  · rintro ⟨rfl, rfl⟩; norm_num

/-! ## Primer 3 -/

/-- Pomožno: žival na travniku. -/
inductive Zival | storklja | srna
  deriving DecidableEq

/-- Pomožno: vsaka žival ima eno glavo. -/
def glave : Zival → ℕ := fun _ => 1

/-- Pomožno: štorklja ima 2 nogi, srna 4. -/
def noge : Zival → ℕ
  | .storklja => 2
  | .srna => 4

/-- Primer 3, korak 1: za poljuben seznam živali z x štorkljami in y srnami je glav x + y in nog 2x + 4y,
zato podatka 14 glav in 44 nog pomenita x + y = 14 in 2x + 4y = 44 (torej x = 6, y = 8).
trditev: MAT-SS-1/sistemi-linearnih-enacb#p3-model
besedilo: »Vsaka žival ima eno glavo, zato $x + y = 14$. Štorklje prinesejo $2x$ nog, srne $4y$, zato $2x + 4y = 44$.« -/
theorem p3_model (L : List Zival) :
    (L.map glave).sum = L.count .storklja + L.count .srna ∧
    (L.map noge).sum = 2 * L.count .storklja + 4 * L.count .srna ∧
    (((L.map glave).sum = 14 ∧ (L.map noge).sum = 44) ↔ (L.count .storklja = 6 ∧ L.count .srna = 8)) := by
  have h1 : (L.map glave).sum = L.count .storklja + L.count .srna := by
    induction L with
    | nil => rfl
    | cons a L ih => cases a <;> simp [glave] at ih ⊢ <;> omega
  have h2 : (L.map noge).sum = 2 * L.count .storklja + 4 * L.count .srna := by
    clear h1
    induction L with
    | nil => rfl
    | cons a L ih => cases a <;> simp [noge] at ih ⊢ <;> omega
  refine ⟨h1, h2, ?_⟩
  rw [h1, h2]; omega

/-- Primer 3 (formula): prva enačba, pomnožena z −2, je −2x − 2y = −28; v vsoti z 2x + 4y sta koeficienta pri
x nasprotna (−2 + 2 = 0), sistem pa ostane enakovreden.
trditev: MAT-SS-1/sistemi-linearnih-enacb#p3-formula
besedilo: »Prvo enačbo pomnožimo z $-2$, da dobimo nasprotna koeficienta pri $x$.« -/
theorem p3_formula (x y : ℝ) : (-2 * x - 2 * y) + (2 * x + 4 * y) = 0 * x + 2 * y ∧ (-2:ℝ) + 2 = 0 ∧
    ((x + y = 14 ∧ 2 * x + 4 * y = 44) ↔ (-2 * x - 2 * y = -28 ∧ 2 * x + 4 * y = 44)) := by
  refine ⟨by ring, by norm_num, ?_⟩
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Primer 3, korak 2: x + y = 14 ⇔ −2x − 2y = −28 (vsi členi krat −2).
trditev: MAT-SS-1/sistemi-linearnih-enacb#p3-pomnozi
besedilo: »Prvo enačbo pomnožimo z $-2$ (vse člene): $-2x - 2y = -28$.« -/
theorem p3_pomnozi (x y : ℝ) : -2 * (x + y) = -2 * x - 2 * y ∧ (-2:ℝ) * 14 = -28 ∧
    (x + y = 14 ↔ -2 * x - 2 * y = -28) :=
  ⟨by ring, by norm_num, fun h => by linarith, fun h => by linarith⟩

/-- Primer 3, korak 3: ob prvi enačbi je druga enakovredna vsoti 2y = 16, ta pa y = 8.
trditev: MAT-SS-1/sistemi-linearnih-enacb#p3-sestej
besedilo: »Enačbi seštejemo, $x$ izpade: $2y = 16$, torej $y = 8$.« -/
theorem p3_sestej (x y : ℝ) : (-2 * x - 2 * y) + (2 * x + 4 * y) = 2 * y ∧ (-28:ℝ) + 44 = 16 ∧
    ((x + y = 14 ∧ 2 * x + 4 * y = 44) ↔ (x + y = 14 ∧ 2 * y = 16)) ∧ (2 * y = 16 ↔ y = 8) := by
  refine ⟨by ring, by norm_num, ?_, fun h => by linarith, fun h => by linarith⟩
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Primer 3, koraka 2–3: z −2 pomnožena prva enačba je −2x − 2y = −28; vsota z drugo da 2y = 16, y = 8.
trditev: MAT-SS-1/sistemi-linearnih-enacb#p3-koraki
besedilo: »Prvo enačbo pomnožimo z $-2$ (vse člene): $-2x - 2y = -28$. 3. Enačbi seštejemo, $x$ izpade: $2y = 16$, torej $y = 8$.« -/
theorem p3_koraki (x y : ℝ) (h1 : x + y = 14) (h2 : 2 * x + 4 * y = 44) :
    -2 * x - 2 * y = -28 ∧ 2 * y = 16 ∧ y = 8 := ⟨by linarith, by linarith, by linarith⟩

/-- Predpostavke `p3_koraki` se dajo izpolniti (x = 6, y = 8). -/
example := p3_koraki 6 8 (by norm_num) (by norm_num)

/-- Primer 3, Premisli: sistem x + y = 14, 2x + 4y = 44 ima natanko rešitev x = 6 štorkelj, y = 8 srn;
x + 8 = 14 ⇔ x = 6; preizkus 2·6 + 4·8 = 12 + 32 = 44.
trditev: MAT-SS-1/sistemi-linearnih-enacb#p3-sistem
besedilo: »Iz $x + 8 = 14$ sledi $x = 6$. Preizkus: $2 \cdot 6 + 4 \cdot 8 = 12 + 32 = 44$ nog, kar velja. Odgovor: na travniku je $6$ štorkelj in $8$ srn.« -/
theorem p3_sistem (x y : ℝ) : ((x + y = 14 ∧ 2 * x + 4 * y = 44) ↔ (x = 6 ∧ y = 8)) ∧
    (x + 8 = 14 ↔ x = 6) ∧ (2:ℝ) * 6 + 4 * 8 = 12 + 32 ∧ (12:ℝ) + 32 = 44 := by
  refine ⟨⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, ?_⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num⟩
  rintro ⟨rfl, rfl⟩; norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake 1 in Pazi na: 2·(5x − 4y) = 10x − 8y in 2·(−3) = −6; zapis 10x − 4y = −3 ni enakovreden
(par (1, 2) reši 5x − 4y = −3, ne pa 10x − 4y = −3).
trditev: MAT-SS-1/sistemi-linearnih-enacb#napaka-mnozenje
besedilo: »Pomnoži vsak člen: $5x - 4y = -3$ krat $2$ je $10x - 8y = -6$.« -/
theorem napaka_mnozenje (x y : ℝ) : 2 * (5 * x - 4 * y) = 10 * x - 8 * y ∧ (2:ℝ) * (-3) = -6 ∧
    ((5:ℝ) * 1 - 4 * 2 = -3 ∧ (10:ℝ) * 1 - 4 * 2 ≠ -3) := ⟨by ring, by norm_num, by norm_num⟩

/-- Pogoste napake 1: 5x − 4y = −3 ⇔ 10x − 8y = −6; zapis 10x − 4y = −3 (pomnožen le prvi člen) ni
enakovreden – skupna rešitev obeh je le pri x = 0, par (1, 2) pa reši samo pravo enačbo.
trditev: MAT-SS-1/sistemi-linearnih-enacb#napaka-prvi-clen
besedilo: »Če enačbo $5x - 4y = -3$ pomnožiš z $2$ in zapišeš $10x - 4y = -3$, si pomnožil samo prvi člen. Razlog: pozabil si, da množimo *obe strani* enačbe, torej vsak člen. Pravilno: $10x - 8y = -6$.« -/
theorem napaka_prvi_clen (x y : ℝ) : (5 * x - 4 * y = -3 ↔ 10 * x - 8 * y = -6) ∧
    ((2 * (5 * x) - 4 * y = -3 ↔ 10 * x - 4 * y = -3)) ∧
    ((5 * x - 4 * y = -3 ∧ 10 * x - 4 * y = -3) → x = 0) ∧
    ((5:ℝ) * 1 - 4 * 2 = -3 ∧ (10:ℝ) * 1 - 4 * 2 ≠ -3) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    fun ⟨h1, h2⟩ => by linarith, by norm_num⟩

/-- Predpostavki v `napaka_prvi_clen` se dasta izpolniti (x = 0, y = 3/4). -/
example := (napaka_prvi_clen 0 (3 / 4)).2.2.1 ⟨by norm_num, by norm_num⟩

/-- Pogoste napake 2: (6x + 4y) − (5x − 4y) = x + 8y (ne x + 0y).
trditev: MAT-SS-1/sistemi-linearnih-enacb#napaka-odstevanje
besedilo: »Pri odštevanju $(6x + 4y) - (5x - 4y)$ pogosto zapišeš $x + 0y$, pravilno pa je $x + 8y$« -/
theorem napaka_odstevanje (x y : ℝ) : (6 * x + 4 * y) - (5 * x - 4 * y) = x + 8 * y := by ring

/-- Pogoste napake 3: vstavitev y = 2x − 1 nazaj v isto enačbo da 0 = 0 (enačba velja za vsak x).
trditev: MAT-SS-1/sistemi-linearnih-enacb#napaka-ista-enacba
besedilo: »Če iz $y = 2x - 1$ vstaviš nazaj v isto enačbo, dobiš $0 = 0$« -/
theorem napaka_ista_enacba (x : ℝ) : (2 * x - 1) - (2 * x - 1) = 0 := by ring

/-- Pogoste napake 4: preizkus v eni enačbi ne zadošča: (5, 1) reši 2x + y = 11, ne pa 3x − 2y = 6.
trditev: MAT-SS-1/sistemi-linearnih-enacb#napaka-en-preizkus
besedilo: »Preizkus samo v eni enačbi ne zadošča.« -/
theorem napaka_en_preizkus : (2:ℝ) * 5 + 1 = 11 ∧ (3:ℝ) * 5 - 2 * 1 ≠ 6 := by norm_num

/-- Pogoste napake 5: (2,1; 2,9) ni rešitev sistema y = x + 1, x + y = 5 (2,9 ≠ 2,1 + 1), rešitev je (2, 3).
pomozno – lekcija ne trdi izrecno, da (2,1; 2,9) ni rešitev; pravi le, da ju lahko zamenjaš -/
theorem napaka_risba : (2.9:ℝ) ≠ 2.1 + 1 := by norm_num

/-! ## Za maturo -/

/-- Naloga 1, koraka 1–2: −2-kratnik druge enačbe je −4x − 10y = −18; vsota s prvo da −13y = −13, y = 1;
nato 4x − 3 = 5 ⇔ 4x = 8 ⇔ x = 2.
trditev: MAT-SS-1/sistemi-linearnih-enacb#m1-koraki
besedilo: »Drugo enačbo pomnožimo z $-2$: $-4x - 10y = -18$. 2. Seštejemo jo s prvo enačbo, $x$ izpade: $-13y = -13$, torej $y = 1$.« -/
theorem m1_koraki (x y : ℝ) (h1 : 4 * x - 3 * y = 5) (h2 : 2 * x + 5 * y = 9) :
    -4 * x - 10 * y = -18 ∧ -13 * y = -13 ∧ y = 1 := ⟨by linarith, by linarith, by linarith⟩

/-- Predpostavke `m1_koraki` se dajo izpolniti (x = 2, y = 1). -/
example := m1_koraki 2 1 (by norm_num) (by norm_num)

/-- Naloga 1, korak 1: 2x + 5y = 9 ⇔ −4x − 10y = −18 (vsi členi krat −2).
trditev: MAT-SS-1/sistemi-linearnih-enacb#m1-pomnozi
besedilo: »Drugo enačbo pomnožimo z $-2$: $-4x - 10y = -18$.« -/
theorem m1_pomnozi (x y : ℝ) : -2 * (2 * x + 5 * y) = -4 * x - 10 * y ∧ (-2:ℝ) * 9 = -18 ∧
    (2 * x + 5 * y = 9 ↔ -4 * x - 10 * y = -18) :=
  ⟨by ring, by norm_num, fun h => by linarith, fun h => by linarith⟩

/-- Naloga 1, korak 2: vsota leve strani je −13y (x izpade), desne 5 − 18 = −13; ob prvi enačbi je druga
enakovredna −13y = −13, ta pa y = 1.
trditev: MAT-SS-1/sistemi-linearnih-enacb#m1-sestej
besedilo: »Seštejemo jo s prvo enačbo, $x$ izpade: $-13y = -13$, torej $y = 1$.« -/
theorem m1_sestej (x y : ℝ) : (4 * x - 3 * y) + (-4 * x - 10 * y) = -13 * y ∧ (5:ℝ) + (-18) = -13 ∧
    ((4 * x - 3 * y = 5 ∧ 2 * x + 5 * y = 9) ↔ (4 * x - 3 * y = 5 ∧ -13 * y = -13)) ∧
    (-13 * y = -13 ↔ y = 1) := by
  refine ⟨by ring, by norm_num, ?_, fun h => by linarith, fun h => by linarith⟩
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Naloga 1, korak 4: (2, 1) ustreza obema enačbama, zamenjani par (1, 2) pa ne.
trditev: MAT-SS-1/sistemi-linearnih-enacb#m1-preizkus
besedilo: »Preizkus: $4 \cdot 2 - 3 \cdot 1 = 5$ in $2 \cdot 2 + 5 \cdot 1 = 9$.« -/
theorem m1_preizkus : ((2:ℝ), (1:ℝ)) ∈ resitve 4 (-3) 5 2 5 9 ∧ ((4:ℝ) * 2 - 3 * 1 = 5 ∧ (2:ℝ) * 2 + 5 * 1 = 9) ∧
    ((1:ℝ), (2:ℝ)) ∉ resitve 4 (-3) 5 2 5 9 := by
  norm_num [resitve]

/-- Naloga 1, korak 3: 4x − 3 = 5 ⇔ 4x = 8 ⇔ x = 2.
trditev: MAT-SS-1/sistemi-linearnih-enacb#m1-x
besedilo: »$4x - 3 = 5$, torej $4x = 8$ in $x = 2$« -/
theorem m1_x (x : ℝ) : 4 * x - 3 = 5 ↔ x = 2 := by
  calc 4 * x - 3 = 5 ↔ 4 * x = 8 := by constructor <;> intro h <;> linarith
    _ ↔ x = 2 := by constructor <;> intro h <;> linarith

/-- Naloga 1, RACUN: sistem 4x − 3y = 5, 2x + 5y = 9 ima natanko rešitev (2, 1).
trditev: MAT-SS-1/sistemi-linearnih-enacb#m1-sistem
besedilo: »Odgovor: $(x, y) = (2, 1)$.« -/
theorem m1_sistem (x y : ℝ) : (4 * x - 3 * y = 5 ∧ 2 * x + 5 * y = 9) ↔ (x = 2 ∧ y = 1) := by
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Pomožno: vrsta vstopnice. -/
inductive Vstopnica | dijak | odrasli
  deriving DecidableEq

/-- Pomožno: cena vstopnice v evrih. -/
noncomputable def cena : Vstopnica → ℝ
  | .dijak => 3.5
  | .odrasli => 6.8

/-- Naloga 2 a), 1. enačba: v seznamu prodanih vstopnic z x dijaškimi in y za odrasle jih je 236 natanko
tedaj, ko je x + y = 236.
trditev: MAT-SS-1/sistemi-linearnih-enacb#m2-stevilo
besedilo: »a) Število vstopnic: $x + y = 236$.« -/
theorem m2_stevilo (L : List Vstopnica) : L.length = L.count .dijak + L.count .odrasli ∧
    (L.length = 236 ↔ L.count .dijak + L.count .odrasli = 236) := by
  have h : L.length = L.count .dijak + L.count .odrasli := by
    induction L with
    | nil => rfl
    | cons a L ih => cases a <;> simp at ih ⊢ <;> omega
  exact ⟨h, by rw [h]⟩

/-- Naloga 2 a), 2. enačba: vsota cen prodanih vstopnic je 3,5x + 6,8y, zato je iztržek 1103,2 natanko tedaj,
ko je 3,5x + 6,8y = 1103,2.
trditev: MAT-SS-1/sistemi-linearnih-enacb#m2-iztrzek
besedilo: »a) Iztržek: $3{,}5x + 6{,}8y = 1103{,}2$.« -/
theorem m2_iztrzek (L : List Vstopnica) :
    (L.map cena).sum = 3.5 * (L.count .dijak : ℝ) + 6.8 * (L.count .odrasli : ℝ) ∧
    ((L.map cena).sum = 1103.2 ↔ 3.5 * (L.count .dijak : ℝ) + 6.8 * (L.count .odrasli : ℝ) = 1103.2) := by
  have h : (L.map cena).sum = 3.5 * (L.count .dijak : ℝ) + 6.8 * (L.count .odrasli : ℝ) := by
    induction L with
    | nil => simp
    | cons a L ih => cases a <;> simp [cena] at ih ⊢ <;> rw [ih] <;> ring
  exact ⟨h, by rw [h]⟩

/-- Naloga 2 b), korak 3: x + y = 236 ⇔ x = 236 − y; vstavljeno v drugo enačbo da 3,5(236 − y) + 6,8y = 1103,2,
kar je 826 + 3,3y = 1103,2.
trditev: MAT-SS-1/sistemi-linearnih-enacb#m2-vstavi
besedilo: »b) Iz prve enačbe $x = 236 - y$, vstavimo v drugo: $3{,}5(236 - y) + 6{,}8y = 1103{,}2$, torej $826 + 3{,}3y = 1103{,}2$.« -/
theorem m2_vstavi (x y : ℝ) : (x + y = 236 ↔ x = 236 - y) ∧
    ((x + y = 236 ∧ 3.5 * x + 6.8 * y = 1103.2) ↔ (x = 236 - y ∧ 3.5 * (236 - y) + 6.8 * y = 1103.2)) ∧
    (3.5 * (236 - y) + 6.8 * y = 1103.2 ↔ 826 + 3.3 * y = 1103.2) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ?_, fun h => by linarith, fun h => by linarith⟩
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Naloga 2 b), korak 4: 826 + 3,3y = 1103,2 ⇔ 3,3y = 277,2 ⇔ y = 84; tedaj je x = 236 − y natanko 152.
trditev: MAT-SS-1/sistemi-linearnih-enacb#m2-y
besedilo: »b) $3{,}3y = 277{,}2$, zato $y = 84$ in $x = 236 - 84 = 152$.« -/
theorem m2_y (x y : ℝ) : (826 + 3.3 * y = 1103.2 ↔ 3.3 * y = 277.2) ∧ (3.3 * y = 277.2 ↔ y = 84) ∧
    ((y = 84 ∧ x = 236 - y) ↔ (y = 84 ∧ x = 152)) ∧ (236:ℝ) - 84 = 152 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩, ?_,
    by norm_num⟩
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Naloga 2 b): 3,5(236 − y) + 6,8y = 1103,2 ⇔ 826 + 3,3y = 1103,2 ⇔ 3,3y = 277,2 ⇔ y = 84; x = 236 − 84 = 152.
trditev: MAT-SS-1/sistemi-linearnih-enacb#m2-koraki
besedilo: »$3{,}5(236 - y) + 6{,}8y = 1103{,}2$, torej $826 + 3{,}3y = 1103{,}2$. 4. b) $3{,}3y = 277{,}2$, zato $y = 84$ in $x = 236 - 84 = 152$.« -/
theorem m2_koraki (y : ℝ) : (3.5 * (236 - y) + 6.8 * y = 1103.2 ↔ y = 84) ∧ (236:ℝ) - 84 = 152 ∧
    (3.5:ℝ) * 236 = 826 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  calc 3.5 * (236 - y) + 6.8 * y = 1103.2 ↔ 826 + 3.3 * y = 1103.2 := by
        constructor <;> intro h <;> linarith
    _ ↔ 3.3 * y = 277.2 := by constructor <;> intro h <;> linarith
    _ ↔ y = 84 := by constructor <;> intro h <;> linarith

/-- Naloga 2 a), b), RACUN: sistem x + y = 236, 3,5x + 6,8y = 1103,2 ima natanko rešitev (152, 84).
trditev: MAT-SS-1/sistemi-linearnih-enacb#m2-sistem
besedilo: »prodali so $152$ vstopnic za dijake in $84$ vstopnic za odrasle« -/
theorem m2_sistem (x y : ℝ) : (x + y = 236 ∧ 3.5 * x + 6.8 * y = 1103.2) ↔ (x = 152 ∧ y = 84) := by
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Naloga 2 b), korak 5: (152, 84) ustreza obema enačbama; 3,5 · 152 + 6,8 · 84 = 532 + 571,2 = 1103,2.
trditev: MAT-SS-1/sistemi-linearnih-enacb#m2-preizkus
besedilo: »b) Preizkus: $3{,}5 \cdot 152 + 6{,}8 \cdot 84 = 532 + 571{,}2 = 1103{,}2$.« -/
theorem m2_preizkus : ((152:ℝ), (84:ℝ)) ∈ resitve 1 1 236 3.5 6.8 1103.2 ∧
    (3.5:ℝ) * 152 + 6.8 * 84 = 532 + 571.2 ∧ (532:ℝ) + 571.2 = 1103.2 := by
  norm_num [resitve]

/-- Naloga 2 c), korak 6: če x in y ustrezata sistemu, so vstopnice za odrasle prinesle 6,8y = 6,8 · 84 = 571,20.
trditev: MAT-SS-1/sistemi-linearnih-enacb#m2-odrasli
besedilo: »c) Vstopnice za odrasle so prinesle $6{,}8 \cdot 84 = 571{,}20\,\text{€}$.« -/
theorem m2_odrasli (x y : ℝ) (h1 : x + y = 236) (h2 : 3.5 * x + 6.8 * y = 1103.2) :
    6.8 * y = 6.8 * 84 ∧ (6.8:ℝ) * 84 = 571.20 := by
  refine ⟨?_, by norm_num⟩
  rw [((m2_sistem x y).mp ⟨h1, h2⟩).2]

/-- Predpostavki `m2_odrasli` se dasta izpolniti (x = 152, y = 84). -/
example := m2_odrasli 152 84 (by norm_num) (by norm_num)

/-- Naloga 2 b), c): preizkus 3,5·152 + 6,8·84 = 532 + 571,2 = 1103,2; odrasli 6,8·84 = 571,2 €;
delež 571,2/1103,2 ≈ 0,51777 ≈ 51,8 % (RACUN: ≈ 51,78).
trditev: MAT-SS-1/sistemi-linearnih-enacb#m2-c
besedilo: »Delež: $\dfrac{571{,}2}{1103{,}2} \approx 0{,}51777$, torej približno $51{,}8\,\%$.« -/
theorem m2_c : (3.5:ℝ) * 152 + 6.8 * 84 = 532 + 571.2 ∧ (532:ℝ) + 571.2 = 1103.2 ∧ (6.8:ℝ) * 84 = 571.2 ∧
    |(571.2:ℝ) / 1103.2 - 0.51777| < 0.000005 ∧ |(571.2:ℝ) / 1103.2 * 100 - 51.8| < 0.05 ∧
    |(571.2:ℝ) / 1103.2 * 100 - 51.78| < 0.005 := by
  norm_num [abs_lt]

/-- Pomožno: sistem iz Naloge 3: 2x − y = 3, mx + 2y = p. -/
def sistem3 (m p x y : ℝ) : Prop := 2 * x - y = 3 ∧ m * x + 2 * y = p

/-- Naloga 3 a): pri m = 3, p = 1: y = 2x − 3, 3x + 4x − 6 = 1 ⇔ 7x = 7 ⇔ x = 1; y = 2·1 − 3 = −1;
rešitev natanko (1, −1); preizkus 3·1 + 2·(−1) = 1.
trditev: MAT-SS-1/sistemi-linearnih-enacb#m3-a
besedilo: »Iz prve enačbe izrazimo $y = 2x - 3$ in vstavimo: $3x + 4x - 6 = 1$, torej $7x = 7$ in $x = 1$. 2. a) $y = 2 \cdot 1 - 3 = -1$. Preizkus: $3 \cdot 1 + 2 \cdot (-1) = 1$. Rešitev je $(1, -1)$.« -/
theorem m3_a (x y : ℝ) : (3 * x + 4 * x - 6 = 1 ↔ x = 1) ∧ (2:ℝ) * 1 - 3 = -1 ∧ (3:ℝ) * 1 + 2 * (-1) = 1 ∧
    (sistem3 3 1 x y ↔ (x = 1 ∧ y = -1)) := by
  refine ⟨?_, by norm_num, by norm_num, ?_⟩
  · calc 3 * x + 4 * x - 6 = 1 ↔ 7 * x = 7 := by constructor <;> intro h <;> linarith
      _ ↔ x = 1 := by constructor <;> intro h <;> linarith
  · unfold sistem3
    constructor
    · rintro ⟨h1, h2⟩; constructor <;> linarith
    · rintro ⟨rfl, rfl⟩; norm_num

/-- Naloga 3 a), korak 1: pri m = 3, p = 1 je sistem 2x − y = 3, 3x + 2y = 1; iz prve y = 2x − 3, vstavljeno
3x + 4x − 6 = 1 ⇔ 7x = 7 ⇔ x = 1.
trditev: MAT-SS-1/sistemi-linearnih-enacb#m3-a-x
besedilo: »a) Pri $m = 3$ in $p = 1$ je druga enačba $3x + 2y = 1$. Iz prve enačbe izrazimo $y = 2x - 3$ in vstavimo: $3x + 4x - 6 = 1$, torej $7x = 7$ in $x = 1$.« -/
theorem m3_a_x (x y : ℝ) : (sistem3 3 1 x y ↔ (2 * x - y = 3 ∧ 3 * x + 2 * y = 1)) ∧
    (2 * x - y = 3 ↔ y = 2 * x - 3) ∧
    ((y = 2 * x - 3 ∧ 3 * x + 2 * y = 1) ↔ (y = 2 * x - 3 ∧ 3 * x + 4 * x - 6 = 1)) ∧
    (3 * x + 4 * x - 6 = 1 ↔ 7 * x = 7) ∧ (7 * x = 7 ↔ x = 1) := by
  refine ⟨Iff.rfl, ⟨fun h => by linarith, fun h => by linarith⟩, ?_, ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩⟩
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Naloga 3 a), korak 2: y = 2 · 1 − 3 = −1, preizkus 3 · 1 + 2 · (−1) = 1; sistem ima natanko rešitev (1, −1).
trditev: MAT-SS-1/sistemi-linearnih-enacb#m3-a-resitev
besedilo: »a) $y = 2 \cdot 1 - 3 = -1$. Preizkus: $3 \cdot 1 + 2 \cdot (-1) = 1$. Rešitev je $(1, -1)$.« -/
theorem m3_a_resitev : (2:ℝ) * 1 - 3 = -1 ∧ (3:ℝ) * 1 + 2 * (-1) = 1 ∧
    {q : ℝ × ℝ | sistem3 3 1 q.1 q.2} = {(1, -1)} := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  ext ⟨x, y⟩
  rw [Set.mem_singleton_iff, Prod.mk.injEq]
  exact (m3_a x y).2.2.2

/-- Naloga 3 b), RACUN: 2(2x − y) + (mx + 2y) = (m + 4)x, zato iz sistema sledi (m + 4)x = p + 6.
trditev: MAT-SS-1/sistemi-linearnih-enacb#m3-b-izpeljava
besedilo: »Prištejemo jo drugi enačbi, $y$ izpade: $(m + 4)x = p + 6$.« -/
theorem m3_b_izpeljava (m p x y : ℝ) : 2 * (2 * x - y) + (m * x + 2 * y) = (m + 4) * x ∧
    (sistem3 m p x y → (m + 4) * x = p + 6) := by
  refine ⟨by ring, fun ⟨h1, h2⟩ => by linear_combination 2 * h1 + h2⟩

/-- Predpostavke `m3_b_izpeljava` se dajo izpolniti. -/
example := (m3_b_izpeljava 3 1 1 (-1)).2 ⟨by norm_num, by norm_num⟩

/-- Naloga 3 b): sistem ima natanko eno rešitev natanko tedaj, ko je m ≠ −4 (pri poljubnem p).
trditev: MAT-SS-1/sistemi-linearnih-enacb#m3-b
besedilo: »Sistem ima natanko eno rešitev za vsak $m \ne -4$ (pri poljubnem $p$).« -/
theorem m3_b (m p : ℝ) : (∃! q : ℝ × ℝ, sistem3 m p q.1 q.2) ↔ m ≠ -4 := by
  constructor
  · rintro ⟨⟨x, y⟩, ⟨h1, h2⟩, hu⟩ hm
    subst hm
    have := hu (x + 1, y + 2) ⟨by simp only; linarith, by simp only; linarith⟩
    have e : x + 1 = x := congrArg Prod.fst this
    linarith
  · intro hm
    have hd : m + 4 ≠ 0 := fun h => hm (by linarith)
    refine ⟨((p + 6) / (m + 4), 2 * ((p + 6) / (m + 4)) - 3), ⟨by simp only; ring, ?_⟩, ?_⟩
    · have hc : (p + 6) / (m + 4) * (m + 4) = p + 6 := div_mul_cancel₀ _ hd
      simp only
      linear_combination hc
    · rintro ⟨x, y⟩ ⟨h1, h2⟩
      simp only at h1 h2
      have hx : x = (p + 6) / (m + 4) := by
        rw [eq_div_iff hd]; linear_combination 2 * h1 + h2
      refine Prod.ext hx ?_
      simp only
      rw [← hx]; linarith

/-- Naloga 3 b) (geometrijsko): mx + 2y = p ⇔ y = −m/2·x + p/2; smerna koeficienta 2 in −m/2 sta različna
natanko pri m ≠ −4 (RACUN: −m/2 = 2 ⇔ m = −4).
trditev: MAT-SS-1/sistemi-linearnih-enacb#m3-b-geometrija
besedilo: »prva premica ima smerni koeficient $2$, druga $-\dfrac{m}{2}$; ta sta različna natanko pri $m \ne -4$« -/
theorem m3_b_geometrija (m p x y : ℝ) : (m * x + 2 * y = p ↔ y = -m / 2 * x + p / 2) ∧
    (-m / 2 = 2 ↔ m = -4) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by subst h; norm_num⟩⟩

/-- Naloga 3 c): pri m = −4 enačba 0·x = p + 6 velja za vsak x natanko tedaj, ko je p = −6.
trditev: MAT-SS-1/sistemi-linearnih-enacb#m3-c-p
besedilo: »Ta enačba velja za vsak $x$ natanko tedaj, ko je $p = -6$.« -/
theorem m3_c_p (p : ℝ) : (∀ x : ℝ, 0 * x = p + 6) ↔ p = -6 := by
  constructor
  · intro h; have := h 0; linarith
  · rintro rfl x; ring

/-- Naloga 3 c), RACUN: pri p = −6 je −4x + 2y = −6 −2-kratnik prve (−4t + 2(2t − 3) = −6,
2t − (2t − 3) = 3); rešitve so natanko pari (t, 2t − 3), t ∈ ℝ.
trditev: MAT-SS-1/sistemi-linearnih-enacb#m3-c-neskoncno
besedilo: »Rešitve so vsi pari $(t, 2t - 3)$, kjer je $t$ poljubno realno število.« -/
theorem m3_c_neskoncno (x y : ℝ) : sistem3 (-4) (-6) x y ↔ ∃ t : ℝ, x = t ∧ y = 2 * t - 3 := by
  unfold sistem3
  constructor
  · rintro ⟨h1, _⟩; exact ⟨x, rfl, by linarith⟩
  · rintro ⟨t, rfl, rfl⟩; constructor <;> ring

/-- Blok RACUN: 2t − (2t − 3) = 3 in −4t + 2(2t − 3) = −6.
pomozno – preizkus iz bloka RACUN, ki ga učenec ne vidi -/
theorem m3_c_racun (t : ℝ) : 2 * t - (2 * t - 3) = 3 ∧ -4 * t + 2 * (2 * t - 3) = -6 := ⟨by ring, by ring⟩

/-- Naloga 3 c): pri m = −4 in p ≠ −6 sistem nima rešitve (0 = p + 6 ≠ 0).
trditev: MAT-SS-1/sistemi-linearnih-enacb#m3-c-nobene
besedilo: »Pri $m = -4$ in $p \ne -6$ dobimo protislovje $0 = p + 6 \ne 0$, zato sistem nima rešitve.« -/
theorem m3_c_nobene (p : ℝ) (hp : p ≠ -6) : ∀ x y : ℝ, ¬ sistem3 (-4) p x y := by
  rintro x y ⟨h1, h2⟩
  exact hp (by linarith)

/-- Predpostavka `m3_c_nobene` se da izpolniti (p = 2). -/
example := m3_c_nobene 2 (by norm_num)

/-- Naloga 3 d), RACUN: −4x + 2y = 2 ⇔ y = 2x + 1; (0, −3), (2, 1) sta na y = 2x − 3, (0, 1), (1, 3) na
y = 2x + 1; −3 ≠ 1; sistem pri m = −4, p = 2 nima rešitve.
trditev: MAT-SS-1/sistemi-linearnih-enacb#m3-d
besedilo: »Premici sta $y = 2x - 3$ (skozi točki $(0, -3)$ in $(2, 1)$) in iz $-4x + 2y = 2$ premica $y = 2x + 1$ (skozi točki $(0, 1)$ in $(1, 3)$). 10. d) Obe imata smerni koeficient $2$, os $y$ pa sekata v različnih točkah, zato sta vzporedni in različni. Skupne točke nimata, sistem nima rešitve.« -/
theorem m3_d (x y : ℝ) : (-4 * x + 2 * y = 2 ↔ y = 2 * x + 1) ∧
    ((2:ℝ) * 0 - 3 = -3 ∧ (2:ℝ) * 2 - 3 = 1) ∧ ((2:ℝ) * 0 + 1 = 1 ∧ (2:ℝ) * 1 + 1 = 3) ∧ (-3:ℝ) ≠ 1 ∧
    ¬ sistem3 (-4) 2 x y :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num, by norm_num,
    m3_c_nobene 2 (by norm_num) x y⟩

/-- Naloga 3 d), korak 9: 2x − y = 3 je premica y = 2x − 3, na njej ležita (0, −3) in (2, 1); −4x + 2y = 2 je
premica y = 2x + 1, na njej ležita (0, 1) in (1, 3).
trditev: MAT-SS-1/sistemi-linearnih-enacb#m3-d-premici
besedilo: »d) Premici sta $y = 2x - 3$ (skozi točki $(0, -3)$ in $(2, 1)$) in iz $-4x + 2y = 2$ premica $y = 2x + 1$ (skozi točki $(0, 1)$ in $(1, 3)$).« -/
theorem m3_d_premici : premica 2 (-1) 3 = {p | p.2 = 2 * p.1 - 3} ∧ premica (-4) 2 2 = {p | p.2 = 2 * p.1 + 1} ∧
    ((0, -3) ∈ premica 2 (-1) 3 ∧ (2, 1) ∈ premica 2 (-1) 3) ∧
    ((0, 1) ∈ premica (-4) 2 2 ∧ (1, 3) ∈ premica (-4) 2 2) := by
  refine ⟨?_, ?_, by norm_num [premica], by norm_num [premica]⟩
  · ext p
    show 2 * p.1 + -1 * p.2 = 3 ↔ p.2 = 2 * p.1 - 3
    constructor <;> intro h <;> linarith
  · ext p
    show -4 * p.1 + 2 * p.2 = 2 ↔ p.2 = 2 * p.1 + 1
    constructor <;> intro h <;> linarith

/-- Naloga 3, odgovor: a) natanko (1, −1); b) natanko ena rešitev natanko pri m ≠ −4; c) pri m = −4, p = −6 so
rešitve natanko (t, 2t − 3), pri p ≠ −6 ni nobene; d) premici pri m = −4, p = 2 sta vzporedni in brez skupne
točke.
trditev: MAT-SS-1/sistemi-linearnih-enacb#m3-odgovor
besedilo: »Odgovor: a) $(1, -1)$; b) natanko ena rešitev za $m \ne -4$; c) pri $p = -6$ neskončno rešitev $(t, 2t - 3)$, $t \in \mathbb{R}$, pri $p \ne -6$ nobene; d) vzporedni premici, sistem nima rešitve.« -/
theorem m3_odgovor : (∀ x y, sistem3 3 1 x y ↔ (x = 1 ∧ y = -1)) ∧
    (∀ m p, (∃! q : ℝ × ℝ, sistem3 m p q.1 q.2) ↔ m ≠ -4) ∧
    {q : ℝ × ℝ | sistem3 (-4) (-6) q.1 q.2} = Set.range (fun t : ℝ => (t, 2 * t - 3)) ∧
    {q : ℝ × ℝ | sistem3 (-4) (-6) q.1 q.2}.Infinite ∧
    (∀ p, p ≠ -6 → ∀ x y, ¬ sistem3 (-4) p x y) ∧
    ((2:ℝ) * 2 - (-4) * (-1) = 0 ∧ premica 2 (-1) 3 ∩ premica (-4) 2 2 = ∅ ∧ ∀ x y, ¬ sistem3 (-4) 2 x y) := by
  have hR : {q : ℝ × ℝ | sistem3 (-4) (-6) q.1 q.2} = Set.range (fun t : ℝ => (t, 2 * t - 3)) := by
    ext ⟨x, y⟩
    refine (m3_c_neskoncno x y).trans ?_
    constructor
    · rintro ⟨t, rfl, rfl⟩; exact ⟨x, rfl⟩
    · rintro ⟨t, ht⟩; exact ⟨t, (congrArg Prod.fst ht).symm, (congrArg Prod.snd ht).symm⟩
  refine ⟨fun x y => (m3_a x y).2.2.2, m3_b, hR, ?_, m3_c_nobene, by norm_num, ?_,
    m3_c_nobene 2 (by norm_num)⟩
  · rw [hR]
    exact Set.infinite_range_of_injective fun a b h => (Prod.ext_iff.mp h).1
  · refine Set.eq_empty_of_forall_notMem ?_
    rintro p ⟨h1, h2⟩
    have h1' : 2 * p.1 + -1 * p.2 = 3 := h1
    have h2' : -4 * p.1 + 2 * p.2 = 2 := h2
    linarith

/-- Predpostavka v `m3_odgovor` se da izpolniti (p = 2). -/
example := m3_odgovor.2.2.2.2.1 2 (by norm_num) 0 1

/-! ## Drugače -/

/-- Kot zgodba: 2 kroasana + 1 kava = 5 €, 1 kroasan + 2 kavi = 5,50 €; podvojeno 2a + 4c = 11,
11 − 5 = 6, 3c = 6, c = 2, 2a = 5 − 2 = 3, a = 1,50; preizkus 1,50 + 2·2 = 5,50.
trditev: MAT-SS-1/sistemi-linearnih-enacb#zgodba-koraki
besedilo: »Naročili se razlikujeta za $11 - 5 = 6\,\text{€}$, torej tri kave stanejo $6\,\text{€}$ in ena kava $2\,\text{€}$. Njena dva kroasana potem staneta $5 - 2 = 3\,\text{€}$, en kroasan $1{,}50\,\text{€}$.« -/
theorem zgodba_koraki (a c : ℝ) (h1 : 2 * a + c = 5) (h2 : a + 2 * c = 5.5) :
    2 * a + 4 * c = 11 ∧ (11:ℝ) - 5 = 6 ∧ 3 * c = 6 ∧ c = 2 ∧ 2 * a = 5 - 2 ∧ a = 1.5 := by
  refine ⟨by linarith, by norm_num, by linarith, by linarith, by linarith, by linarith⟩

/-- Predpostavke `zgodba_koraki` se dajo izpolniti (a = 1,5, c = 2). -/
example := zgodba_koraki 1.5 2 (by norm_num) (by norm_num)

/-- Kot zgodba: sistem ima natanko rešitev kroasan 1,50 €, kava 2 €.
trditev: MAT-SS-1/sistemi-linearnih-enacb#zgodba
besedilo: »ena kava $2\,\text{€}$. Njena dva kroasana potem staneta $5 - 2 = 3\,\text{€}$, en kroasan $1{,}50\,\text{€}$« -/
theorem zgodba (a c : ℝ) : (2 * a + c = 5 ∧ a + 2 * c = 5.5) ↔ (a = 1.5 ∧ c = 2) := by
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Kot zgodba, preizkus: iz prvega naročila 2a + c = 5 in cene kave c = 2 dobimo a = 1,50; prijateljevo naročilo
a + 2c je potem res 5,50.
trditev: MAT-SS-1/sistemi-linearnih-enacb#zgodba-preizkus
besedilo: »Preizkus pri prijatelju: $1{,}50 + 2 \cdot 2 = 5{,}50$ velja.« -/
theorem zgodba_preizkus (a c : ℝ) (h1 : 2 * a + c = 5) (hc : c = 2) :
    a = 1.50 ∧ a + 2 * c = 5.50 ∧ (1.50:ℝ) + 2 * 2 = 5.50 := by
  subst hc
  exact ⟨by linarith, by linarith, by norm_num⟩

/-- Predpostavki `zgodba_preizkus` se dasta izpolniti (a = 1,5, c = 2). -/
example := zgodba_preizkus 1.5 2 (by norm_num) rfl

/-- Korak za korakom: 2(3x + 2y) = 2·7 je 6x + 4y = 14; vsota z 5x − 4y = −3 da 11x = 11 (6x + 5x = 11x,
4y − 4y = 0, 14 + (−3) = 11), x = 1; 3·1 + 2y = 7 ⇔ 2y = 4 ⇔ y = 2.
trditev: MAT-SS-1/sistemi-linearnih-enacb#kzk-koraki
besedilo: »$2 \cdot (3x + 2y) = 2 \cdot 7$, torej $6x + 4y = 14$. Druge enačbe ne spreminjamo: $5x - 4y = -3$. 3. Pri $y$ imamo zdaj $+4y$ in $-4y$. Enačbi seštejemo: $6x + 5x = 11x$, $4y - 4y = 0$, $14 + (-3) = 11$. 4. Dobimo $11x = 11$, torej $x = 1$.« -/
theorem kzk_koraki (x y : ℝ) (h1 : 3 * x + 2 * y = 7) (h2 : 5 * x - 4 * y = -3) :
    6 * x + 4 * y = 14 ∧ 6 * x + 5 * x = 11 * x ∧ 4 * y - 4 * y = 0 ∧ (14:ℝ) + (-3) = 11 ∧
      11 * x = 11 ∧ x = 1 := by
  refine ⟨by linarith, by ring, by ring, by norm_num, by linarith, by linarith⟩

/-- Predpostavke `kzk_koraki` se dajo izpolniti (x = 1, y = 2). -/
example := kzk_koraki 1 2 (by norm_num) (by norm_num)

/-- Korak za korakom 2: 2 · (3x + 2y) = 2 · 7 je 6x + 4y = 14; sistem z drugo enačbo 5x − 4y = −3 ostane
enakovreden.
trditev: MAT-SS-1/sistemi-linearnih-enacb#kzk-pomnozi
besedilo: »$2 \cdot (3x + 2y) = 2 \cdot 7$, torej $6x + 4y = 14$. Druge enačbe ne spreminjamo: $5x - 4y = -3$.« -/
theorem kzk_pomnozi (x y : ℝ) : (3 * x + 2 * y = 7 ↔ 2 * (3 * x + 2 * y) = 2 * 7) ∧
    (2 * (3 * x + 2 * y) = 2 * 7 ↔ 6 * x + 4 * y = 14) ∧
    ((3 * x + 2 * y = 7 ∧ 5 * x - 4 * y = -3) ↔ (6 * x + 4 * y = 14 ∧ 5 * x - 4 * y = -3)) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Korak za korakom 3: vsota levih strani: 6x + 5x = 11x, 4y − 4y = 0; vsota desnih 14 + (−3) = 11.
trditev: MAT-SS-1/sistemi-linearnih-enacb#kzk-sestej
besedilo: »Pri $y$ imamo zdaj $+4y$ in $-4y$. Enačbi seštejemo: $6x + 5x = 11x$, $4y - 4y = 0$, $14 + (-3) = 11$.« -/
theorem kzk_sestej (x y : ℝ) : 6 * x + 5 * x = 11 * x ∧ 4 * y - 4 * y = 0 ∧ (14:ℝ) + (-3) = 11 ∧
    (6 * x + 4 * y) + (5 * x - 4 * y) = 11 * x + 0 :=
  ⟨by ring, by ring, by norm_num, by ring⟩

/-- Korak za korakom 4: ob prvi enačbi je druga enakovredna 11x = 11, ta pa x = 1.
trditev: MAT-SS-1/sistemi-linearnih-enacb#kzk-x
besedilo: »Dobimo $11x = 11$, torej $x = 1$.« -/
theorem kzk_x (x y : ℝ) : ((3 * x + 2 * y = 7 ∧ 5 * x - 4 * y = -3) ↔ (3 * x + 2 * y = 7 ∧ 11 * x = 11)) ∧
    (11 * x = 11 ↔ x = 1) := by
  refine ⟨?_, fun h => by linarith, fun h => by linarith⟩
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Korak za korakom 5: pri x = 1 je prva enačba 3 · 1 + 2y = 7 ⇔ 2y = 4 ⇔ y = 2.
trditev: MAT-SS-1/sistemi-linearnih-enacb#kzk-y
besedilo: »Vstavimo v prvo prvotno enačbo: $3 \cdot 1 + 2y = 7$, torej $2y = 4$ in $y = 2$.« -/
theorem kzk_y (x y : ℝ) (hx : x = 1) : (3 * x + 2 * y = 7 ↔ 3 * 1 + 2 * y = 7) ∧
    (3 * 1 + 2 * y = 7 ↔ 2 * y = 4) ∧ (2 * y = 4 ↔ y = 2) := by
  subst hx
  refine ⟨Iff.rfl, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Predpostavka `kzk_y` se da izpolniti (x = 1). -/
example := kzk_y 1 2 rfl

/-- Korak za korakom 6: (1, 2) ustreza obema prvotnima enačbama.
trditev: MAT-SS-1/sistemi-linearnih-enacb#kzk-preizkus
besedilo: »Preizkus v prvi enačbi: $3 + 4 = 7$ velja. V drugi: $5 \cdot 1 - 4 \cdot 2 = 5 - 8 = -3$ velja.« -/
theorem kzk_preizkus : ((1:ℝ), (2:ℝ)) ∈ resitve 3 2 7 5 (-4) (-3) ∧ (3:ℝ) * 1 + 2 * 2 = 3 + 4 ∧ (3:ℝ) + 4 = 7 ∧
    (5:ℝ) * 1 - 4 * 2 = 5 - 8 ∧ (5:ℝ) - 8 = -3 := by
  norm_num [resitve]

/-- Korak za korakom: 3·1 + 2y = 7 ⇔ 2y = 4 ⇔ y = 2; preizkus 3 + 4 = 7, 5·1 − 4·2 = 5 − 8 = −3;
rešitev sistema natanko (1, 2).
trditev: MAT-SS-1/sistemi-linearnih-enacb#kzk-sistem
besedilo: »Odgovor: $(x, y) = (1, 2)$.« -/
theorem kzk_sistem (x y : ℝ) : (3 * 1 + 2 * y = 7 ↔ y = 2) ∧ (3:ℝ) + 4 = 7 ∧
    (5:ℝ) * 1 - 4 * 2 = 5 - 8 ∧ (5:ℝ) - 8 = -3 ∧
    ((3 * x + 2 * y = 7 ∧ 5 * x - 4 * y = -3) ↔ (x = 1 ∧ y = 2)) := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num, ?_⟩
  · calc 3 * 1 + 2 * y = 7 ↔ 2 * y = 4 := by constructor <;> intro h <;> linarith
      _ ↔ y = 2 := by constructor <;> intro h <;> linarith
  · constructor
    · rintro ⟨h1, h2⟩; constructor <;> linarith
    · rintro ⟨rfl, rfl⟩; norm_num

/-! ## Preveri se -/

/-- Preveri se 1, premici sovpadata: vsaka točka premice je skupna, skupnih točk je neskončno mnogo.
trditev: MAT-SS-1/sistemi-linearnih-enacb#preveri-1-sovpadanje
besedilo: »Pri sovpadanju je vsaka točka premice skupna, zato je rešitev neskončno mnogo.« -/
theorem preveri_1_sovpadanje (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) (h₁ : a₁ ≠ 0 ∨ b₁ ≠ 0)
    (he : premica a₁ b₁ c₁ = premica a₂ b₂ c₂) :
    (∀ p ∈ premica a₁ b₁ c₁, p ∈ resitve a₁ b₁ c₁ a₂ b₂ c₂) ∧ (resitve a₁ b₁ c₁ a₂ b₂ c₂).Infinite := by
  have h : ∀ p ∈ premica a₁ b₁ c₁, p ∈ resitve a₁ b₁ c₁ a₂ b₂ c₂ := fun p hp =>
    ⟨hp, (he ▸ hp : p ∈ premica a₂ b₂ c₂)⟩
  exact ⟨h, (ena_enacba_neskoncno a₁ b₁ c₁ h₁).mono h⟩

/-- Predpostavke `preveri_1_sovpadanje` se dajo izpolniti (x + y = 3 in 2x + 2y = 6, točka (1, 2)). -/
example := (preveri_1_sovpadanje 1 1 3 2 2 6 (by norm_num) (formula_vedno 1 1 3 2 2 6 (-2) 1 (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2).1 (1, 2) (by norm_num [premica])

/-- Preveri se 1: rešitev je točka na obeh premicah; vzporedni različni premici nimata skupne točke, račun
da 0 = −lc₁ + c₂ ≠ 0 (pri x + y = 3 in 2x + 2y = 8 je to 0 = 2).
trditev: MAT-SS-1/sistemi-linearnih-enacb#preveri-1
besedilo: »Rešitev je točka na obeh premicah. Vzporedni različni premici nimata skupne točke, pri računanju pa dobiš protislovje, npr. $0 = 2$.« -/
theorem preveri_1 (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) (h₁ : a₁ ≠ 0 ∨ b₁ ≠ 0) (h₂ : a₂ ≠ 0 ∨ b₂ ≠ 0)
    (hD : a₁ * b₂ - a₂ * b₁ = 0) (hne : premica a₁ b₁ c₁ ≠ premica a₂ b₂ c₂) :
    (∀ p, p ∈ resitve a₁ b₁ c₁ a₂ b₂ c₂ ↔ p ∈ premica a₁ b₁ c₁ ∧ p ∈ premica a₂ b₂ c₂) ∧
    premica a₁ b₁ c₁ ∩ premica a₂ b₂ c₂ = ∅ ∧
    (∃ l : ℝ, (∀ x y, -l * (a₁ * x + b₁ * y) + (a₂ * x + b₂ * y) = 0) ∧ -l * c₁ + c₂ ≠ 0) ∧
    ((∀ x y : ℝ, -2 * (x + y) + (2 * x + 2 * y) = 0) ∧ (-2:ℝ) * 3 + 8 = 2) :=
  ⟨fun _ => Iff.rfl, ((lege a₁ b₁ c₁ a₂ b₂ c₂ h₁ h₂).2.2.1 ⟨hD, hne⟩).1,
    ((lege a₁ b₁ c₁ a₂ b₂ c₂ h₁ h₂).2.2.1 ⟨hD, hne⟩).2, fun x y => by ring, by norm_num⟩

/-- Predpostavke `preveri_1` se dajo izpolniti (x + y = 3 in 2x + 2y = 8). -/
example := preveri_1 1 1 3 2 2 8 (by norm_num) (by norm_num) (by norm_num) fun h => by
  have h3 : ((3:ℝ), (0:ℝ)) ∈ premica 1 1 3 := by norm_num [premica]
  rw [h] at h3; norm_num [premica] at h3

/-- Preveri se 2: presečišče y = 2x in y = −x + 10 je natanko (10/3, 20/3) ≈ (3,3; 6,7), blizu (3, 7)
(razlika v obeh koordinatah < 1/2); (7, 3) in (10, 0) nista na y = 2x.
trditev: MAT-SS-1/sistemi-linearnih-enacb#preveri-2
besedilo: »Iz $2x = -x + 10$ sledi $x = \dfrac{10}{3} \approx 3{,}3$ in $y \approx 6{,}7$.« -/
theorem preveri_2 (x y : ℝ) : ((y = 2 * x ∧ y = -x + 10) ↔ (x = 10 / 3 ∧ y = 20 / 3)) ∧
    |(10:ℝ) / 3 - 3| < 1 / 2 ∧ |(20:ℝ) / 3 - 7| < 1 / 2 ∧
    |(10:ℝ) / 3 - 3.3| < 0.05 ∧ |(20:ℝ) / 3 - 6.7| < 0.05 ∧ (3:ℝ) ≠ 2 * 7 ∧ (0:ℝ) ≠ 2 * 10 := by
  refine ⟨⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, ?_⟩, by norm_num [abs_lt], by norm_num [abs_lt],
    by norm_num [abs_lt], by norm_num [abs_lt], by norm_num, by norm_num⟩
  rintro ⟨rfl, rfl⟩; constructor <;> norm_num

/-- Preveri se 2, napačen odgovor (10, 0): x = 10 je natanko ničla druge premice y = −x + 10; prva premica
y = 2x ima pri x = 10 vrednost natanko 20, ne 0, zato (10, 0) ni presečišče.
trditev: MAT-SS-1/sistemi-linearnih-enacb#preveri-2-nicla
besedilo: »To je ničla druge premice. Prva premica pri $x = 10$ ni na višini $0$, ampak $20$.« -/
theorem preveri_2_nicla (x y : ℝ) : (-x + 10 = 0 ↔ x = 10) ∧ (y = 2 * 10 ↔ y = 20) ∧ (20:ℝ) ≠ 0 ∧
    ((10:ℝ), (0:ℝ)) ∉ {p : ℝ × ℝ | p.2 = 2 * p.1 ∧ p.2 = -p.1 + 10} := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num, ?_⟩
  rintro ⟨h, -⟩; norm_num at h

/-- Preveri se 2, napačen odgovor (7, 3): prva premica ima y dvakrat večji od x, točka (7, 3) pa ne (3 ≠ 14);
pravi vrstni red koordinat je (3, 7).
trditev: MAT-SS-1/sistemi-linearnih-enacb#preveri-2-zamenjani
besedilo: »Koordinati sta zamenjani. Prva premica ima $y$ dvakrat večji od $x$.« -/
theorem preveri_2_zamenjani : (∀ x y : ℝ, (x, y) ∈ premica 2 (-1) 0 ↔ y = 2 * x) ∧ (3:ℝ) ≠ 2 * 7 ∧
    (Prod.swap ((7:ℝ), (3:ℝ))) = (3, 7) := by
  refine ⟨fun x y => ?_, by norm_num, rfl⟩
  show 2 * x + -1 * y = 0 ↔ y = 2 * x
  constructor <;> intro h <;> linarith

/-- Preveri se 3: pri +3y in −3y je vsota 0·y.
trditev: MAT-SS-1/sistemi-linearnih-enacb#preveri-3
besedilo: »Pri $+3y$ in $-3y$ je vsota $0 \cdot y$« -/
theorem preveri_3 (y : ℝ) : 3 * y + (-3) * y = 0 * y := by ring

/-- Preveri se 4: (2, −1) reši x + y = 1 in 3x + by = 8 natanko pri b = −2 (6 − b = 8); 2 in −14 nista
pravilna.
trditev: MAT-SS-1/sistemi-linearnih-enacb#preveri-4
besedilo: »Vstavimo $x = 2$ in $y = -1$: $3 \cdot 2 + b \cdot (-1) = 8$, torej $6 - b = 8$ in $b = -2$. Prva enačba je izpolnjena: $2 + (-1) = 1$.« -/
theorem preveri_4 (b : ℝ) : (2:ℝ) + (-1) = 1 ∧ (3 * 2 + b * (-1) = 8 ↔ b = -2) ∧
    (3:ℝ) * 2 + 2 * (-1) ≠ 8 ∧ (3:ℝ) * 2 + (-14) * (-1) ≠ 8 := by
  refine ⟨by norm_num, ?_, by norm_num, by norm_num⟩
  calc 3 * 2 + b * (-1) = 8 ↔ 6 - b = 8 := by constructor <;> intro h <;> linarith
    _ ↔ b = -2 := by constructor <;> intro h <;> linarith

/-- Preveri se 4, napačen odgovor 2: z y = 1 namesto y = −1 dobimo 6 + b = 8, b = 2; pri b = 2 pa (2, −1) ne reši
druge enačbe.
trditev: MAT-SS-1/sistemi-linearnih-enacb#preveri-4-predznak
besedilo: »Namesto $y = -1$ si vstavil $y = 1$: $6 + b = 8$. Pazi na predznak.« -/
theorem preveri_4_predznak (b : ℝ) : (3 * 2 + b * 1 = 8 ↔ 6 + b = 8) ∧ (6 + b = 8 ↔ b = 2) ∧
    (3:ℝ) * 2 + 2 * (-1) ≠ 8 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Preveri se 4, napačen odgovor −14: iz 6 − b = 8 pravilno sledi −b = 8 − 6, z napačnim predznakom −b = 8 + 6 pa
b = −14, ki druge enačbe ne reši.
trditev: MAT-SS-1/sistemi-linearnih-enacb#preveri-4-prenos
besedilo: »Število $6$ si prenesel na drugo stran brez spremembe predznaka: $-b = 8 + 6$.« -/
theorem preveri_4_prenos (b : ℝ) : (6 - b = 8 ↔ -b = 8 - 6) ∧ (-b = 8 + 6 ↔ b = -14) ∧
    (3:ℝ) * 2 + (-14) * (-1) ≠ 8 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Preveri se 5: x + y = 30, y − x = 8: vsota 2y = 38, y = 19, x = 30 − 19 = 11; rešitev natanko (11, 19);
preizkus 19 − 11 = 8; 19, 22 in 15 niso prvi dan.
trditev: MAT-SS-1/sistemi-linearnih-enacb#preveri-5
besedilo: »Seštejemo: $2y = 38$, $y = 19$, nato $x = 30 - 19 = 11$. Preizkus: $19 - 11 = 8$ velja.« -/
theorem preveri_5 (x y : ℝ) : ((x + y = 30 ∧ y - x = 8) → 2 * y = 38) ∧
    ((x + y = 30 ∧ y - x = 8) ↔ (x = 11 ∧ y = 19)) ∧ (30:ℝ) - 19 = 11 ∧
    (19:ℝ) - 11 = 8 ∧ (11:ℝ) ≠ 19 ∧ (11:ℝ) ≠ 22 ∧ (11:ℝ) ≠ 15 := by
  refine ⟨fun ⟨h1, h2⟩ => by linarith, ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, ?_⟩, by norm_num,
    by norm_num, by norm_num, by norm_num, by norm_num⟩
  rintro ⟨rfl, rfl⟩; norm_num

/-- Predpostavke `preveri_5` se dajo izpolniti. -/
example := (preveri_5 11 19).1 ⟨by norm_num, by norm_num⟩

/-- Preveri se 5, napačen odgovor 19: 19 je količina drugega dne, prvi dan je padlo 11.
trditev: MAT-SS-1/sistemi-linearnih-enacb#preveri-5-drugi-dan
besedilo: »To je količina drugega dne. Vprašanje sprašuje po prvem.« -/
theorem preveri_5_drugi_dan (x y : ℝ) (h1 : x + y = 30) (h2 : y - x = 8) : y = 19 ∧ x ≠ 19 := by
  obtain ⟨rfl, rfl⟩ := (preveri_5 x y).2.1.mp ⟨h1, h2⟩
  norm_num

/-- Predpostavki `preveri_5_drugi_dan` se dasta izpolniti (11 in 19). -/
example := preveri_5_drugi_dan 11 19 (by norm_num) (by norm_num)

/-- Preveri se 5, napačen odgovor 22: iz sistema je 2x = 30 − 8 = 22, zato je x = 22/2 = 11 in ne 22.
trditev: MAT-SS-1/sistemi-linearnih-enacb#preveri-5-deljenje
besedilo: »Od $30$ si odštel $8$ in dobil $2x = 22$, nato pa pozabil deliti z $2$.« -/
theorem preveri_5_deljenje (x y : ℝ) (h1 : x + y = 30) (h2 : y - x = 8) :
    2 * x = 30 - 8 ∧ 2 * x = 22 ∧ x = 22 / 2 ∧ x ≠ 22 := by
  obtain ⟨rfl, rfl⟩ := (preveri_5 x y).2.1.mp ⟨h1, h2⟩
  norm_num

/-- Predpostavki `preveri_5_deljenje` se dasta izpolniti (11 in 19). -/
example := preveri_5_deljenje 11 19 (by norm_num) (by norm_num)

/-- Preveri se 5, napačen odgovor 15: 15 je polovica vsote in bi veljalo, če bi oba dneva padlo enako; tu dneva
nista enaka in x ≠ 15.
trditev: MAT-SS-1/sistemi-linearnih-enacb#preveri-5-polovica
besedilo: »Vsoto si razdelil na pol, kot da bi oba dneva padlo enako.« -/
theorem preveri_5_polovica (x y : ℝ) (h1 : x + y = 30) (h2 : y - x = 8) :
    (∀ u v : ℝ, (u + v = 30 ∧ u = v) ↔ (u = 15 ∧ v = 15)) ∧ x ≠ y ∧ x ≠ 15 := by
  refine ⟨fun u v => ⟨fun ⟨a, b⟩ => ⟨by linarith, by linarith⟩, fun ⟨a, b⟩ => ⟨by linarith, by linarith⟩⟩, ?_, ?_⟩
  · intro h; linarith
  · intro h; linarith

/-- Predpostavki `preveri_5_polovica` se dasta izpolniti (11 in 19). -/
example := preveri_5_polovica 11 19 (by norm_num) (by norm_num)

end Evklid.Lekcije.MAT_SS_1.SistemiLinearnihEnacb
