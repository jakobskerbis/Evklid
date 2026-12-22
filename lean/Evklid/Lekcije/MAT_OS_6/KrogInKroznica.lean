/-
vir: content/lessons/MAT-OS-6/krog-in-kroznica.md
sha256: 2ba249fd5fd00006e3beb601862e2db65630b1363d944acda7afc6950f2199c6
Model: točke so v evklidskem prostoru `P` (v zgledih v ravnini ℂ). `kroznica S r` so točke T z |ST| = r, `krog S r` točke z
|ST| ≤ r. Tetiva DE (`Tetiva`): krajišči sta na krožnici. Premer AB (`Premer`): tetiva, ki gre skozi središče (S leži na daljici
AB). Dolžina premera d je `dist A B`; d = 2r je izrek, ne definicija. Enote so izpuščene, pretvorba cm v mm je množenje z
`mmVcm = 10`.
Ni v Leanu: zgodbe (znamenje, zenica, pašnik, kolo, pica); risbe in simulacija; imena in oznake; risanje s šestilom kot navodilo;
krožna loka (poimenovanje); vrstici »$$d = 2r$$« in »$d = 2r$« sta prekratki za citat (dokazano v `premer_dva_polmera`,
`polmer_pol_premera`); korak »Izračunaj polmer 6 : 2 = 3« v »Preveri se« (razvrščanje); tabela oznak; pica: enaki polovici (ploščina);
branje s slike: 1. vprašanje v »Preveri se« (daljica $DE$ je tetiva, ki ni premer) in »Na sliki je $T$ dlje od $S$ kot $C$«.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_6.KrogInKroznica

variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-- Krožnica k(S, r): vse točke, ki so od S oddaljene za r. -/
def kroznica (S : P) (r : ℝ) : Set P := {T | dist S T = r}

/-- Notranjost: točke, ki so od S oddaljene manj kot r. -/
def notranjost (S : P) (r : ℝ) : Set P := {T | dist S T < r}

/-- Krog: točke, ki so od S oddaljene največ r. -/
def krog (S : P) (r : ℝ) : Set P := {T | dist S T ≤ r}

/-- Tetiva: daljica s krajiščema na krožnici. -/
def Tetiva (S : P) (r : ℝ) (D E : P) : Prop := D ∈ kroznica S r ∧ E ∈ kroznica S r

/-- Premer: tetiva, ki gre skozi središče. -/
def Premer (S : P) (r : ℝ) (A B : P) : Prop := Tetiva S r A B ∧ Wbtw ℝ A S B

/-- Milimetrov v centimetru. -/
def mmVcm : ℝ := 10

/-- Vsaka krožnica s polmerom r ≥ 0 v ravnini ima premer (od −r do r).
pomozno -/
theorem premer_obstaja {r : ℝ} (hr : 0 ≤ r) : Premer (0 : ℂ) r (-r : ℂ) (r : ℂ) := by
  refine ⟨⟨?_, ?_⟩, 1 / 2, ⟨by norm_num, by norm_num⟩, ?_⟩
  · simp [kroznica, abs_of_nonneg hr]
  · simp [kroznica, abs_of_nonneg hr]
  · rw [AffineMap.lineMap_apply]
    apply Complex.ext <;> simp
    ring

/-! ## Razlaga 2–5 -/

/-- Krog je krožnica skupaj z notranjostjo; točka znotraj kroga ni na krožnici.
trditev: MAT-OS-6/krog-in-kroznica#krog-je
besedilo: »**Krožnica** $k(S, r)$ je črta iz vseh točk, ki so od središča $S$ oddaljene za $r$. **Krog** je krožnica skupaj z notranjostjo.« -/
theorem krog_je (S : P) (r : ℝ) : (∀ T, T ∈ kroznica S r ↔ dist S T = r) ∧
    krog S r = kroznica S r ∪ notranjost S r ∧ kroznica S r ∩ notranjost S r = ∅ := by
  refine ⟨fun _ => Iff.rfl, ?_, ?_⟩
  · ext T
    simp only [krog, kroznica, notranjost, Set.mem_union, Set.mem_ofPred_eq]
    exact le_iff_eq_or_lt
  · ext T
    simp only [kroznica, notranjost, Set.mem_inter_iff, Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false, not_and]
    exact fun h => h.not_lt

/-- Vsi polmeri iste krožnice so enako dolgi.
trditev: MAT-OS-6/krog-in-kroznica#polmeri-enaki
besedilo: »**Polmer** je daljica od središča do točke na krožnici; vsi polmeri so enako dolgi.« -/
theorem polmeri_enaki {S C C' : P} {r : ℝ} (h : C ∈ kroznica S r) (h' : C' ∈ kroznica S r) :
    dist S C = r ∧ dist S C = dist S C' := ⟨h, Eq.trans h (Eq.symm h')⟩

example := polmeri_enaki ((premer_obstaja (r := 2) (by norm_num)).1.1) ((premer_obstaja (r := 2) (by norm_num)).1.2)

/-- Premer sestavljata dva polmera: |AB| = |SA| + |SB| = 2r.
trditev: MAT-OS-6/krog-in-kroznica#premer-dva-polmera
besedilo: »Na sliki premer $AB$ sestavljata dva polmera, $SA$ in $SB$. Zato je premer dvakrat daljši od polmera:« -/
theorem premer_dva_polmera {S A B : P} {r : ℝ} (h : Premer S r A B) :
    dist A B = dist S A + dist S B ∧ dist A B = 2 * r := by
  have h1 := h.2.dist_add_dist
  have hA : dist S A = r := h.1.1
  have hB : dist S B = r := h.1.2
  rw [dist_comm A S] at h1
  exact ⟨h1.symm, by linarith⟩

example := premer_dva_polmera (premer_obstaja (r := 2) (by norm_num))

/-- Polmer je polovica premera.
trditev: MAT-OS-6/krog-in-kroznica#polmer-pol-premera
besedilo: »$$r = \frac{d}{2}$$« -/
theorem polmer_pol_premera {S A B : P} {r d : ℝ} (h : Premer S r A B) (hd : dist A B = d) : r = d / 2 ∧ d = 2 * r := by
  have := (premer_dva_polmera h).2
  constructor <;> linarith

example := polmer_pol_premera (premer_obstaja (r := 2) (by norm_num)) rfl

/-- Pot od D do E čez središče je r + r; tetiva ni daljša, enako dolga je natanko, ko gre skozi S (je premer).
trditev: MAT-OS-6/krog-in-kroznica#najdaljsa-tetiva
besedilo: »Najdaljša je premer. Pot od $D$ do $E$ čez središče je dolga $r + r$. Ravna daljica $DE$ je najkrajša pot med točkama, zato ni daljša od $r + r$. Enako dolga je le, če gre skozi $S$, torej če je premer.« -/
theorem najdaljsa_tetiva {S D E : P} {r : ℝ} (h : Tetiva S r D E) :
    dist D S + dist S E = r + r ∧ dist D E ≤ r + r ∧ (dist D E = r + r ↔ Premer S r D E) := by
  have hD : dist D S = r := by rw [dist_comm]; exact h.1
  have hE : dist S E = r := h.2
  refine ⟨by rw [hD, hE], by have := dist_triangle D S E; linarith, fun he => ⟨h, ?_⟩, fun hp => ?_⟩
  · rw [← dist_add_dist_eq_iff, hD, hE, he]
  · rw [(premer_dva_polmera hp).2]; ring

example := najdaljsa_tetiva (premer_obstaja (r := 2) (by norm_num)).1

/-- Tetiva, ki ni premer, je krajša od premera.
trditev: MAT-OS-6/krog-in-kroznica#druga-tetiva-krajsa
besedilo: »Pravilno: premer je le tetiva skozi središče. Vsaka druga tetiva je krajša od premera.« -/
theorem druga_tetiva_krajsa {S A B D E : P} {r : ℝ} (hp : Premer S r A B) (h : Tetiva S r D E)
    (hn : ¬ Wbtw ℝ D S E) : dist D E < dist A B := by
  obtain ⟨-, h1, h2⟩ := najdaljsa_tetiva h
  rw [(premer_dva_polmera hp).2]
  refine lt_of_le_of_ne (by linarith) fun he => hn (h2.mp (by linarith)).2

/-- Tetiva od 1 do i na enotski krožnici.
pomozno -/
theorem tetiva_1_I : Tetiva (0 : ℂ) 1 1 Complex.I := by constructor <;> simp [kroznica]

/-- Ta tetiva ne gre skozi središče.
pomozno -/
theorem tetiva_1_I_ni_premer : ¬ Wbtw ℝ (1 : ℂ) 0 Complex.I := by
  rintro ⟨t, -, ht⟩
  rw [AffineMap.lineMap_apply] at ht
  have h1 := congrArg Complex.re ht
  have h2 := congrArg Complex.im ht
  simp at h1 h2
  rw [h2] at h1
  norm_num at h1

example := druga_tetiva_krajsa (premer_obstaja (r := 1) (by norm_num)) tetiva_1_I tetiva_1_I_ni_premer

/-- Povzetek: d = 2r, r = d/2, premer je najdaljša tetiva.
trditev: MAT-OS-6/krog-in-kroznica#povzetek-premer
besedilo: »$d = 2r$ in $r = \dfrac{d}{2}$. Premer je najdaljša tetiva.« -/
theorem povzetek_premer {S A B : P} {r d : ℝ} (h : Premer S r A B) (hd : dist A B = d) :
    d = 2 * r ∧ r = d / 2 ∧ ∀ D E, Tetiva S r D E → dist D E ≤ d := by
  have h1 := polmer_pol_premera h hd
  exact ⟨h1.2, h1.1, fun D E hT => by have := (najdaljsa_tetiva hT).2.1; linarith [h1.2]⟩

example := povzetek_premer (premer_obstaja (r := 2) (by norm_num)) rfl

/-- Zenica s premerom 4 ima polmer 2.
trditev: MAT-OS-6/krog-in-kroznica#zenica
besedilo: »Pri zenici s premerom $4\,\text{mm}$ je torej polmer $2\,\text{mm}$.« -/
theorem zenica {S A B : P} {r : ℝ} (h : Premer S r A B) : dist A B = 4 ↔ r = 2 := by
  rw [(premer_dva_polmera h).2]
  constructor <;> intro h <;> linarith

example := zenica (premer_obstaja (r := 2) (by norm_num))

/-- Šestilo na 4: premer je 8, dvakrat preveliko; za premer 4 je pravi razpon 2.
trditev: MAT-OS-6/krog-in-kroznica#sestilo
besedilo: »Krožnico s polmerom $4\,\text{cm}$, torej s premerom $8\,\text{cm}$: dvakrat preveliko. Šestilo meri polmer, zato ga razpreš na $4\,\text{cm} : 2 = 2\,\text{cm}$.« -/
theorem sestilo : (∀ {S A B : P}, Premer S 4 A B → dist A B = 8) ∧ (8 : ℝ) = 2 * 4 ∧
    (∀ {S A B : P} {r : ℝ}, Premer S r A B → (dist A B = 4 ↔ r = 4 / 2)) ∧ (4 : ℝ) / 2 = 2 := by
  refine ⟨fun h => by rw [(premer_dva_polmera h).2]; norm_num, by norm_num, fun h => ?_, by norm_num⟩
  rw [zenica h]; norm_num

example := (sestilo (P := ℂ)).1 (premer_obstaja (r := 4) (by norm_num))

/-! ## Razlaga 7: lega točke -/

/-- |ST| < r natanko tedaj, ko je T v krogu, a ne na krožnici.
trditev: MAT-OS-6/krog-in-kroznica#lega-znotraj
besedilo: »| $\lvert ST\rvert < r$ | v krogu, znotraj krožnice |« -/
theorem lega_znotraj (S T : P) (r : ℝ) : dist S T < r ↔ T ∈ krog S r ∧ T ∉ kroznica S r := lt_iff_le_and_ne

/-- |ST| = r natanko tedaj, ko je T na krožnici.
trditev: MAT-OS-6/krog-in-kroznica#lega-na
besedilo: »| $\lvert ST\rvert = r$ | na krožnici |« -/
theorem lega_na (S T : P) (r : ℝ) : dist S T = r ↔ T ∈ kroznica S r := Iff.rfl

/-- |ST| > r natanko tedaj, ko T ni v krogu.
trditev: MAT-OS-6/krog-in-kroznica#lega-zunaj
besedilo: »| $\lvert ST\rvert > r$ | zunaj kroga |« -/
theorem lega_zunaj (S T : P) (r : ℝ) : dist S T > r ↔ T ∉ krog S r := not_le.symm

/-- Povzetek: vse tri lege; vsaka točka je v natanko eni.
trditev: MAT-OS-6/krog-in-kroznica#lega-povzetek
besedilo: »Lega točke $T$: $\lvert ST\rvert < r$ v krogu, $\lvert ST\rvert = r$ na krožnici, $\lvert ST\rvert > r$ zunaj kroga.« -/
theorem lega_povzetek (S T : P) (r : ℝ) :
    (dist S T < r ↔ T ∈ notranjost S r) ∧ (dist S T = r ↔ T ∈ kroznica S r) ∧ (dist S T > r ↔ T ∉ krog S r) ∧
      (T ∈ notranjost S r ∨ T ∈ kroznica S r ∨ T ∉ krog S r) :=
  ⟨Iff.rfl, Iff.rfl, not_le.symm, (lt_trichotomy (dist S T) r).imp id (Or.imp id not_le.mpr)⟩

/-- Ruter z dosegom 15: telefon na 12 je v krogu, na 15 na robu, na 20 zunaj.
trditev: MAT-OS-6/krog-in-kroznica#ruter
besedilo: »Telefon na razdalji $12\,\text{m}$ je v krogu dosega, na $15\,\text{m}$ na robu, na $20\,\text{m}$ zunaj.« -/
theorem ruter (S T : P) : (dist S T = 12 → T ∈ notranjost S 15) ∧ (dist S T = 15 → T ∈ kroznica S 15) ∧
    (dist S T = 20 → T ∉ krog S 15) := by
  refine ⟨fun h => ?_, fun h => h, fun h => ?_⟩
  · change dist S T < 15; rw [h]; norm_num
  · change ¬ dist S T ≤ 15; rw [h]; norm_num

example := (ruter (0 : ℝ) 12).1 (by rw [Real.dist_eq]; norm_num)

/-! ## Primer 1 -/

/-- Primer 1, korak 1.
trditev: MAT-OS-6/krog-in-kroznica#primer-1-korak-1
besedilo: »Premer sestavljata dva polmera: $d = 2 \cdot 2{,}4\,\text{cm} = 4{,}8\,\text{cm}$.« -/
theorem primer1_korak1 {S A B : P} (h : Premer S 2.4 A B) : dist A B = 2 * 2.4 ∧ (2 : ℝ) * 2.4 = 4.8 :=
  ⟨(premer_dva_polmera h).2, by norm_num⟩

example := primer1_korak1 (premer_obstaja (r := 2.4) (by norm_num))

/-- Primer 1, korak 2: preizkus.
trditev: MAT-OS-6/krog-in-kroznica#primer-1-korak-2
besedilo: »Preizkus: $4{,}8\,\text{cm} : 2 = 2{,}4\,\text{cm}$, kar je res polmer.« -/
theorem primer1_korak2 {S A B : P} (h : Premer S 2.4 A B) :
    (4.8 : ℝ) / 2 = 2.4 ∧ dist A B / 2 = 2.4 ∧ dist S A = 2.4 := by
  refine ⟨by norm_num, ?_, h.1.1⟩
  rw [(premer_dva_polmera h).2]; norm_num

example := primer1_korak2 (premer_obstaja (r := 2.4) (by norm_num))

/-- Primer 1, odgovor: premer je 4,8 natanko pri polmeru 2,4.
trditev: MAT-OS-6/krog-in-kroznica#primer-1-odgovor
besedilo: »Odgovor: premer elektrode je $4{,}8\,\text{cm}$.« -/
theorem primer1_odgovor {S A B : P} {r : ℝ} (h : Premer S r A B) : r = 2.4 ↔ dist A B = 4.8 := by
  rw [(premer_dva_polmera h).2]
  constructor <;> intro h <;> linarith

example := primer1_odgovor (premer_obstaja (r := 2.4) (by norm_num))

/-! ## Primer 2 (v milimetrih) -/

/-- Primer 2, formula.
trditev: MAT-OS-6/krog-in-kroznica#primer-2-formula
besedilo: »$r = \dfrac{d}{2}$; najdaljša tetiva je premer« -/
theorem primer2_formula {S A B : P} {r : ℝ} (h : Premer S r A B) :
    r = dist A B / 2 ∧ ∀ D E, Tetiva S r D E → dist D E ≤ dist A B :=
  (povzetek_premer h rfl).2

example := primer2_formula (premer_obstaja (r := 45) (by norm_num))

/-- Primer 2, korak 1: pretvorba.
trditev: MAT-OS-6/krog-in-kroznica#primer-2-korak-1
besedilo: »Pretvorimo enote: $9\,\text{cm} = 90\,\text{mm}$ (množimo z $10$).« -/
theorem primer2_korak1 : 9 * mmVcm = 9 * 10 ∧ 9 * mmVcm = 90 := by norm_num [mmVcm]

/-- Primer 2, korak 2.
trditev: MAT-OS-6/krog-in-kroznica#primer-2-korak-2
besedilo: »Polmer je polovica premera: $r = \dfrac{90\,\text{mm}}{2} = 45\,\text{mm}$.« -/
theorem primer2_korak2 {S A B : P} {r : ℝ} (h : Premer S r A B) (hd : dist A B = 9 * mmVcm) :
    r = 90 / 2 ∧ (90 : ℝ) / 2 = 45 := by
  rw [primer2_korak1.2] at hd
  exact ⟨(polmer_pol_premera h hd).1, by norm_num⟩

/-- Premer krožnice s polmerom 45 je 9 cm v mm.
pomozno -/
theorem petrijevka : dist ((-(45 : ℝ) : ℂ)) ((45 : ℝ) : ℂ) = 9 * mmVcm := by
  rw [(premer_dva_polmera (premer_obstaja (r := 45) (by norm_num))).2]; norm_num [mmVcm]

example := primer2_korak2 (premer_obstaja (r := 45) (by norm_num)) petrijevka

/-- Primer 2, korak 3: najdaljša tetiva meri 90 (nobena ni daljša, premer jo doseže).
trditev: MAT-OS-6/krog-in-kroznica#primer-2-korak-3
besedilo: »Poteza od roba do roba je tetiva. Najdaljša tetiva je premer, torej $90\,\text{mm}$.« -/
theorem primer2_korak3 {S A B : P} {r : ℝ} (h : Premer S r A B) (hd : dist A B = 9 * mmVcm) :
    IsGreatest {x | ∃ D E, Tetiva S r D E ∧ x = dist D E} 90 := by
  rw [primer2_korak1.2] at hd
  refine ⟨⟨A, B, h.1, hd.symm⟩, ?_⟩
  rintro x ⟨D, E, hT, rfl⟩
  exact (povzetek_premer h hd).2.2 D E hT

example := primer2_korak3 (premer_obstaja (r := 45) (by norm_num)) petrijevka

/-- Primer 2, korak 4: preizkus.
trditev: MAT-OS-6/krog-in-kroznica#primer-2-korak-4
besedilo: »Preizkus: $2 \cdot 45\,\text{mm} = 90\,\text{mm}$.« -/
theorem primer2_korak4 : (2 : ℝ) * 45 = 90 := by norm_num

/-- Primer 2, odgovor.
trditev: MAT-OS-6/krog-in-kroznica#primer-2-odgovor
besedilo: »Odgovor: polmer petrijevke je $45\,\text{mm}$, najdaljša poteza meri $90\,\text{mm}$.« -/
theorem primer2_odgovor {S A B : P} {r : ℝ} (h : Premer S r A B) (hd : dist A B = 9 * mmVcm) :
    r = 45 ∧ IsGreatest {x | ∃ D E, Tetiva S r D E ∧ x = dist D E} 90 :=
  ⟨(primer2_korak2 h hd).1.trans (by norm_num), primer2_korak3 h hd⟩

example := primer2_odgovor (premer_obstaja (r := 45) (by norm_num)) petrijevka

/-! ## Primer 3: pegice -/

/-- Primer 3, formula: r = d/2; nobena tetiva ni daljša od d; lega po primerjavi z r.
trditev: MAT-OS-6/krog-in-kroznica#primer-3-formula
besedilo: »$r = \dfrac{d}{2}$; primerjaj $\lvert ST\rvert$ z $r$; nobena tetiva ni daljša od $d$« -/
theorem primer3_formula {S A B : P} {r d : ℝ} (h : Premer S r A B) (hd : dist A B = d) :
    r = d / 2 ∧ (∀ T, (T ∈ notranjost S r ↔ dist S T < r) ∧ (T ∈ kroznica S r ↔ dist S T = r) ∧
      (T ∉ krog S r ↔ r < dist S T)) ∧ ¬ ∃ D E, Tetiva S r D E ∧ d < dist D E := by
  refine ⟨(polmer_pol_premera h hd).1, fun T => ⟨Iff.rfl, Iff.rfl, (lega_zunaj S T r).symm⟩, ?_⟩
  rintro ⟨D, E, hT, hl⟩
  exact absurd ((povzetek_premer h hd).2.2 D E hT) (not_le.mpr hl)

example := primer3_formula (premer_obstaja (r := 1) (by norm_num)) rfl

/-- Primer 3, korak 1.
trditev: MAT-OS-6/krog-in-kroznica#primer-3-korak-1
besedilo: »Polmer: $r = \dfrac{2\,\text{cm}}{2} = 1\,\text{cm}$.« -/
theorem primer3_korak1 {S A B : P} {r : ℝ} (h : Premer S r A B) (hd : dist A B = 2) : r = 2 / 2 ∧ (2 : ℝ) / 2 = 1 :=
  ⟨(polmer_pol_premera h hd).1, by norm_num⟩

example := primer3_korak1 (premer_obstaja (r := 1) (by norm_num))
  ((premer_dva_polmera (premer_obstaja (r := 1) (by norm_num))).2.trans (by norm_num))

/-- Primer 3, korak 2: pegica A.
trditev: MAT-OS-6/krog-in-kroznica#primer-3-korak-2
besedilo: »Pegica $A$: $0{,}6\,\text{cm} < 1\,\text{cm}$, zato leži v krogu in bo izrezana.« -/
theorem primer3_korak2 {S A : P} (h : dist S A = 0.6) : (0.6 : ℝ) < 1 ∧ A ∈ krog S 1 ∧ A ∉ kroznica S 1 := by
  have h1 : (0.6 : ℝ) < 1 := by norm_num
  exact ⟨h1, (lega_znotraj S A 1).mp (h ▸ h1)⟩

example := primer3_korak2 (S := (0 : ℝ)) (A := 0.6) (by rw [Real.dist_eq]; norm_num)

/-- Primer 3, korak 3: pegica B.
trditev: MAT-OS-6/krog-in-kroznica#primer-3-korak-3
besedilo: »Pegica $B$: $1\,\text{cm} = 1\,\text{cm}$, zato leži na krožnici, natanko na črti reza.« -/
theorem primer3_korak3 {S B : P} (h : dist S B = 1) : B ∈ kroznica S 1 := h

example := primer3_korak3 (S := (0 : ℝ)) (B := 1) (by rw [Real.dist_eq]; norm_num)

/-- Primer 3, odgovor: C je zunaj kroga; tetive dolžine 2,2 pri d = 2 ni.
trditev: MAT-OS-6/krog-in-kroznica#primer-3-odgovor
besedilo: »$1{,}3\,\text{cm} > 1\,\text{cm}$, zato je $C$ zunaj kroga in ostane. Rez od roba do roba je tetiva. Najdaljša tetiva je premer, $2\,\text{cm}$. Ker je $2{,}2\,\text{cm} > 2\,\text{cm}$, takega reza ni.« -/
theorem primer3_odgovor {S A' B' C : P} (h : dist S C = 1.3) (hp : Premer S 1 A' B') :
    ((1.3 : ℝ) > 1 ∧ C ∉ krog S 1) ∧ IsGreatest {x | ∃ D E, Tetiva S 1 D E ∧ x = dist D E} 2 ∧ (2.2 : ℝ) > 2 ∧
      ¬ ∃ D E, Tetiva S 1 D E ∧ dist D E = 2.2 := by
  have h1 : (1.3 : ℝ) > 1 := by norm_num
  have h2 : dist A' B' = 2 := (premer_dva_polmera hp).2.trans (by norm_num)
  have h3 := (povzetek_premer hp h2).2.2
  refine ⟨⟨h1, (lega_zunaj S C 1).mp (h ▸ h1)⟩, ⟨⟨A', B', hp.1, h2.symm⟩, ?_⟩, by norm_num, ?_⟩
  · rintro x ⟨D, E, hT, rfl⟩
    exact h3 D E hT
  · rintro ⟨D, E, hT, he⟩
    have := h3 D E hT
    rw [he] at this
    norm_num at this

example := primer3_odgovor (S := (0 : ℂ)) (C := (1.3 : ℝ))
  (by rw [dist_comm, dist_zero_right, Complex.norm_real, Real.norm_of_nonneg (by norm_num)])
  (premer_obstaja (r := 1) (by norm_num))

/-! ## Pogoste napake, analogija, Preveri se -/

/-- Premer 4 pomeni polmer 2, ne 8; premer je daljši od polmera (r > 0).
trditev: MAT-OS-6/krog-in-kroznica#napaka-zamenjava
besedilo: »Pravilno: $d = 2r$, premer je daljši. Iz premera dobiš polmer z deljenjem z $2$, iz polmera premer z množenjem z $2$.« -/
theorem napaka_zamenjava {S A B : P} {r d : ℝ} (h : Premer S r A B) (hd : dist A B = d) (hr : 0 < r) :
    d = 2 * r ∧ r < d ∧ r = d / 2 ∧ (d = 4 → r ≠ 8) := by
  have h1 := polmer_pol_premera h hd
  exact ⟨h1.2, by linarith [h1.2], h1.1, fun h4 h8 => by linarith [h1.2]⟩

example := (napaka_zamenjava (premer_obstaja (r := 2) (by norm_num)) rfl (by norm_num)).2.2.2
  ((premer_dva_polmera (premer_obstaja (r := 2) (by norm_num))).2.trans (by norm_num))

/-- Podvojen polmer podvoji premer; polmer, večji za 1, da premer, večji za 2.
trditev: MAT-OS-6/krog-in-kroznica#podvojen-polmer
besedilo: »Če polmer podvojiš, se podvoji tudi premer; če polmer povečaš za $1\,\text{cm}$, se premer poveča za $2\,\text{cm}$.« -/
theorem podvojen_polmer {S A B A' B' : P} {r r' : ℝ} (h : Premer S r A B) (h' : Premer S r' A' B') :
    (r' = 2 * r → dist A' B' = 2 * dist A B) ∧ (r' = r + 1 → dist A' B' = dist A B + 2) := by
  rw [(premer_dva_polmera h).2, (premer_dva_polmera h').2]
  constructor <;> rintro rfl <;> ring

example := (podvojen_polmer (premer_obstaja (r := 2) (by norm_num)) (premer_obstaja (r := 4) (by norm_num))).1
  (by norm_num)

/-- Kozi na nasprotnih straneh količka z enako dolgima vrvema sta narazen za dve dolžini vrvi.
trditev: MAT-OS-6/krog-in-kroznica#kozi
besedilo: »Dve kozi z enako dolgima vrvema na istem količku se postavita na nasprotni strani. Narazen sta za dve dolžini vrvi: to je **premer**, $d = 2r$.« -/
theorem kozi {S K L : P} {r : ℝ} (hK : dist S K = r) (hL : dist S L = r) (h : Wbtw ℝ K S L) :
    Premer S r K L ∧ dist K L = 2 * r :=
  ⟨⟨⟨hK, hL⟩, h⟩, (premer_dva_polmera ⟨⟨hK, hL⟩, h⟩).2⟩

example := kozi ((premer_obstaja (r := 5) (by norm_num)).1.1) ((premer_obstaja (r := 5) (by norm_num)).1.2)
  ((premer_obstaja (r := 5) (by norm_num)).2)

/-- Preveri se: rob 2,5 od sredine ⇒ premer 5.
trditev: MAT-OS-6/krog-in-kroznica#preveri-rdecina
besedilo: »Razdalja od sredine do roba je polmer: $d = 2r = 2 \cdot 2{,}5\,\text{cm} = 5\,\text{cm}$.« -/
theorem preveri_rdecina {S A B : P} {r : ℝ} (h : Premer S r A B) (hr : dist S A = 2.5) :
    r = 2.5 ∧ dist A B = 2 * r ∧ 2 * r = 2 * 2.5 ∧ (2 : ℝ) * 2.5 = 5 := by
  have h1 : r = 2.5 := h.1.1.symm.trans hr
  exact ⟨h1, (premer_dva_polmera h).2, by rw [h1], by norm_num⟩

example := preveri_rdecina (premer_obstaja (r := 2.5) (by norm_num)) (premer_obstaja (r := 2.5) (by norm_num)).1.1

/-- Preveri se: nov polmer 2r da nov premer 4r, dvakrat toliko kot prej.
trditev: MAT-OS-6/krog-in-kroznica#preveri-podvoji
besedilo: »$d = 2r$. Če je nov polmer $2r$, je nov premer $2 \cdot 2r = 4r$, kar je dvakrat več kot prej $2r$.« -/
theorem preveri_podvoji {S A B A' B' : P} {r : ℝ} (h : Premer S r A B) (h' : Premer S (2 * r) A' B') :
    dist A B = 2 * r ∧ dist A' B' = 2 * (2 * r) ∧ 2 * (2 * r) = 4 * r ∧ 4 * r = 2 * (2 * r) ∧
      dist A' B' = 2 * dist A B := by
  have h1 := (premer_dva_polmera h).2
  have h2 := (premer_dva_polmera h').2
  exact ⟨h1, h2, by ring, by ring, by rw [h1, h2]⟩

example := preveri_podvoji (premer_obstaja (r := 2) (by norm_num)) (premer_obstaja (r := 2 * 2) (by norm_num))

/-- Preveri se: najdaljša tetiva 7 ⇒ polmer 3,5.
trditev: MAT-OS-6/krog-in-kroznica#preveri-obliz
besedilo: »Najdaljša tetiva je premer, $d = 7\,\text{cm}$. Rob je od središča oddaljen za polmer: $r = \dfrac{7\,\text{cm}}{2} = 3{,}5\,\text{cm}$.« -/
theorem preveri_obliz {S A B : P} {r : ℝ} (hp : Premer S r A B)
    (h : IsGreatest {x | ∃ D E, Tetiva S r D E ∧ x = dist D E} 7) : dist A B = 7 ∧ r = 7 / 2 ∧ (7 : ℝ) / 2 = 3.5 := by
  obtain ⟨⟨D, E, hT, h7⟩, hmax⟩ := h
  have h1 := (povzetek_premer hp rfl).2.2 D E hT
  have h2 : dist A B ≤ 7 := hmax ⟨A, B, hp.1, rfl⟩
  have h3 : dist A B = 7 := by linarith
  exact ⟨h3, (polmer_pol_premera hp h3).1, by norm_num⟩

/-- Obliž s polmerom 3,5 ima najdaljšo tetivo 7.
pomozno -/
theorem obliz : IsGreatest {x | ∃ D E, Tetiva (0 : ℂ) 3.5 D E ∧ x = dist D E} 7 := by
  have hp := premer_obstaja (r := 3.5) (by norm_num)
  have h7 : dist ((-(3.5 : ℝ) : ℂ)) ((3.5 : ℝ) : ℂ) = 7 := (premer_dva_polmera hp).2.trans (by norm_num)
  refine ⟨⟨_, _, hp.1, h7.symm⟩, ?_⟩
  rintro x ⟨D, E, hT, rfl⟩
  exact (povzetek_premer hp h7).2.2 D E hT

example := preveri_obliz (premer_obstaja (r := 3.5) (by norm_num)) obliz

end Evklid.Lekcije.MAT_OS_6.KrogInKroznica
