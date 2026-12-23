/-
vir: content/lessons/MAT-OS-6/kocka-in-kvader.md
sha256: 3ab7ed66f763f1a85e73e8849245772d149827c419a3071cb86402ac5c1f5b45
Model: prostornina kvadra `V a b c` je Lebesgueova mera množice [0, a] × [0, b] × [0, c] v prostoru (za cele mere
dokazano tudi kot število enotskih kock, moč `Fin a × Fin b × Fin c`); površina `P a b c` je vsota ploščin šestih
ploskev ab, ab, ac, ac, bc, bc; kocka je kvader z a = b = c. Oglišča kocke so trojice Bool × Bool × Bool, ploskev je
množica štirih oglišč z isto koordinato, rob je neprazen presek dveh različnih ploskev. Enote so izpuščene (dolžine v
cm oziroma v enoti naloge); pretvorbe so dokazane z dm = 10 cm, m = 10 dm (poljubna dolžina cm), l = 1000 ml. Da je
1 l = 1 dm³, je podatek iz lekcije Merske enote; izrek `tekocine` dokaže, da je enakovreden podatku 1 ml = 1 cm³.
Ploščine ploskev v `P` so zmnožki; da so to mere pravokotnikov, pove `povrsina_mera`.
Lean: x/0 = 0, zato ima izražanje višine pogoj a·b ≠ 0.
Ni v Leanu: zgodbe (Tilen, Maja, darilo, zračenje učilnice) kot besedilo; mreže (risbi, sestavljanje iz mreže, število
11 različnih mrež); simulacija; »papir se prekriva«; navodila postopkov; besedilo vprašanj kviza; vrstice simbolov.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_6.KockaInKvader

open Finset

/-- Prostornina kvadra z robovi a, b, c: mera množice [0, a] × [0, b] × [0, c]. -/
noncomputable def V (a b c : ℝ) : ℝ :=
  (MeasureTheory.volume (Set.Icc 0 a ×ˢ Set.Icc 0 b ×ˢ Set.Icc 0 c : Set (ℝ × ℝ × ℝ))).toReal

/-- Površina kvadra: vsota ploščin šestih ploskev (spodnja, zgornja, sprednja, zadnja, leva, desna). -/
def P (a b c : ℝ) : ℝ := [a * b, a * b, a * c, a * c, b * c, b * c].sum

/-- Oglišča kocke (kvadra). -/
abbrev Oglisce := Bool × Bool × Bool

/-- Šest ploskev: oglišča z isto prvo, drugo ali tretjo koordinato. -/
def ploskve : Finset (Finset Oglisce) :=
  univ.image (fun b : Bool => univ.filter fun v : Oglisce => v.1 = b) ∪
    univ.image (fun b : Bool => univ.filter fun v : Oglisce => v.2.1 = b) ∪
      univ.image (fun b : Bool => univ.filter fun v : Oglisce => v.2.2 = b)

/-- Robovi: neprazni preseki dveh različnih ploskev. -/
def robovi : Finset (Finset Oglisce) :=
  ((ploskve ×ˢ ploskve).filter fun p => p.1 ≠ p.2 ∧ (p.1 ∩ p.2).Nonempty).image fun p => p.1 ∩ p.2

/-! ## Razlaga 1: deli telesa -/

/-- Tabela: ploskev je 6, vsaka ima 4 oglišča.
trditev: MAT-OS-6/kocka-in-kvader#sest-ploskev
besedilo: »| **ploskev** | ravna površina, ki telo omejuje | $6$ |« -/
theorem sest_ploskev : #ploskve = 6 ∧ ∀ F ∈ ploskve, #F = 4 := by decide +kernel

example := sest_ploskev.2 (univ.filter fun v : Oglisce => v.1 = true) (by decide +kernel)

/-- Tabela: robov je 12; rob ima dve krajišči in v njem se stikata natanko dve ploskvi.
trditev: MAT-OS-6/kocka-in-kvader#dvanajst-robov
besedilo: »| **rob** | daljica, v kateri se stikata dve ploskvi | $12$ |« -/
theorem dvanajst_robov : #robovi = 12 ∧ ∀ r ∈ robovi, #r = 2 ∧ #(ploskve.filter (r ⊆ ·)) = 2 := by decide +kernel

example := dvanajst_robov.2 {(true, true, true), (true, true, false)} (by decide +kernel)

/-- Robovi v smeri i-te mere (i = 0: dolžina a, 1: širina b, 2: višina c): krajišči se razlikujeta v i-ti koordinati. -/
def vSmeri (i : Fin 3) : Finset (Finset Oglisce) :=
  robovi.filter fun r => (r.image fun v => ![v.1, v.2.1, v.2.2] i) = univ

/-- Lega oglišča v prostoru pri merah a, b, c. -/
def lega (a b c : ℝ) (v : Oglisce) : ℝ × ℝ × ℝ := (bif v.1 then a else 0, bif v.2.1 then b else 0, bif v.2.2 then c else 0)

/-- Tri skupine po štiri robove: vsak rob je v natanko eni skupini; krajišči roba iz prve skupine se razlikujeta natanko za
±(a, 0, 0), iz druge za ±(0, b, 0), iz tretje za ±(0, 0, c), zato so robovi iste skupine vzporedni in enako dolgi.
trditev: MAT-OS-6/kocka-in-kvader#tri-skupine-robov
besedilo: »Robovi se delijo v tri skupine po štiri vzporedne in enako dolge robove.« -/
theorem tri_skupine_robov (a b c : ℝ) :
    (∀ i, #(vSmeri i) = 4) ∧ (∀ r ∈ robovi, #(univ.filter fun i => r ∈ vSmeri i) = 1) ∧
      ∀ i, ∀ r ∈ vSmeri i, ∃ v w, r = {v, w} ∧
        lega a b c v - lega a b c w = ![(a, 0, 0), (0, b, 0), (0, 0, c)] i := by
  have h0 : ∀ r ∈ vSmeri 0, ∃ v w : Oglisce, r = {v, w} ∧ v.1 = true ∧ w.1 = false ∧ v.2.1 = w.2.1 ∧ v.2.2 = w.2.2 := by
    decide +kernel
  have h1 : ∀ r ∈ vSmeri 1, ∃ v w : Oglisce, r = {v, w} ∧ v.2.1 = true ∧ w.2.1 = false ∧ v.1 = w.1 ∧ v.2.2 = w.2.2 := by
    decide +kernel
  have h2 : ∀ r ∈ vSmeri 2, ∃ v w : Oglisce, r = {v, w} ∧ v.2.2 = true ∧ w.2.2 = false ∧ v.1 = w.1 ∧ v.2.1 = w.2.1 := by
    decide +kernel
  refine ⟨by decide +kernel, by decide +kernel, fun i r hr => ?_⟩
  fin_cases i
  · obtain ⟨v, w, hvw, e1, e2, e3, e4⟩ := h0 r hr
    exact ⟨v, w, hvw, by simp [lega, e1, e2, e3, e4]; rfl⟩
  · obtain ⟨v, w, hvw, e1, e2, e3, e4⟩ := h1 r hr
    exact ⟨v, w, hvw, by simp [lega, e1, e2, e3, e4]⟩
  · obtain ⟨v, w, hvw, e1, e2, e3, e4⟩ := h2 r hr
    exact ⟨v, w, hvw, by simp [lega, e1, e2, e3, e4]⟩

example := (tri_skupine_robov 9 4 5).2.1 {(true, true, true), (true, true, false)} (by decide +kernel)

example := (tri_skupine_robov 9 4 5).2.2 2 {(true, true, true), (true, true, false)} (by decide +kernel)

/-- Tabela: oglišč je 8, v vsakem se stikajo trije robovi.
trditev: MAT-OS-6/kocka-in-kvader#osem-oglisc
besedilo: »| **oglišče** | točka, v kateri se stikajo trije robovi | $8$ |« -/
theorem osem_oglisc : Fintype.card Oglisce = 8 ∧ ∀ v : Oglisce, #(robovi.filter (v ∈ ·)) = 3 := by decide +kernel

/-- Mreža, premisli o 2 × 2: v oglišču kocke se stikajo le tri ploskve (ne štiri).
trditev: MAT-OS-6/kocka-in-kvader#tri-ploskve-v-ogliscu
besedilo: »v oglišču kocke pa se stikajo le tri ploskve.« -/
theorem tri_ploskve_v_ogliscu : ∀ v : Oglisce, #(ploskve.filter (v ∈ ·)) = 3 := by decide +kernel

/-! ## Razlaga 3 in 4: površina in prostornina -/

/-- Prostornina kvadra: V = a·b·c (robovi niso negativni).
trditev: MAT-OS-6/kocka-in-kvader#prostornina-kvadra
besedilo: »$$V = a \cdot b \cdot c$$« -/
theorem prostornina_kvadra {a b c : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) : V a b c = a * b * c := by
  simp only [V, MeasureTheory.Measure.volume_eq_prod, MeasureTheory.Measure.prod_prod, Real.volume_Icc, sub_zero,
    ENNReal.toReal_mul, ENNReal.toReal_ofReal ha, ENNReal.toReal_ofReal hb, ENNReal.toReal_ofReal hc]
  ring

example := prostornina_kvadra (a := 8) (b := 5) (c := 3) (by norm_num) (by norm_num) (by norm_num)

/-- Prostornina kocke: V = a·a·a = a³.
trditev: MAT-OS-6/kocka-in-kvader#prostornina-kocke
besedilo: »$$V = a \cdot a \cdot a = a^3$$« -/
theorem prostornina_kocke {a : ℝ} (ha : 0 ≤ a) : V a a a = a * a * a ∧ a * a * a = a ^ 3 :=
  ⟨prostornina_kvadra ha ha ha, by ring⟩

example := prostornina_kocke (a := 5) (by norm_num)

/-- Kvader ima ploskve s stranicama (a, b), (a, b), (a, c), (a, c), (b, c), (b, c). Vseh šest je skladnih kvadratov a × a
natanko tedaj, ko je a = b = c (kocka); takrat ima vsaka ploščino a · a in je P = 6a².
trditev: MAT-OS-6/kocka-in-kvader#kocka-je-kvader
besedilo: »Kocka je poseben kvader, pri katerem velja $a = b = c$.« -/
theorem kocka_je_kvader (a b c : ℝ) :
    ([(a, b), (a, b), (a, c), (a, c), (b, c), (b, c)] = List.replicate 6 (a, a) ↔ a = b ∧ b = c) ∧
      (a = b → b = c → [a * b, a * b, a * c, a * c, b * c, b * c] = List.replicate 6 (a * a) ∧ P a b c = 6 * a ^ 2) := by
  constructor
  · simp only [List.replicate, List.cons.injEq, Prod.mk.injEq, true_and, and_true]
    constructor
    · rintro ⟨h1, -, h2, -⟩; exact ⟨h1.symm, h1.trans h2.symm⟩
    · rintro ⟨rfl, rfl⟩; simp
  · rintro rfl rfl
    refine ⟨rfl, ?_⟩
    simp only [P, List.sum_cons, List.sum_nil]
    ring

example := (kocka_je_kvader 5 5 5).2 rfl rfl

/-- Površina kocke je vsota šestih enakih ploščin a·a = a².
trditev: MAT-OS-6/kocka-in-kvader#sest-kvadratov
besedilo: »Pri kocki je $6$ enakih kvadratov s ploščino $a \cdot a = a^2$« -/
theorem sest_kvadratov (a : ℝ) : a * a = a ^ 2 ∧ P a a a = (List.replicate 6 (a ^ 2)).sum := by
  refine ⟨by ring, ?_⟩
  simp only [P, List.sum_cons, List.sum_nil, List.sum_replicate, nsmul_eq_mul]
  push_cast
  ring

/-- Površina kocke: P = 6a².
trditev: MAT-OS-6/kocka-in-kvader#povrsina-kocke
besedilo: »$$P = 6 \cdot a^2$$« -/
theorem povrsina_kocke (a : ℝ) : P a a a = 6 * a ^ 2 := by
  simp only [P, List.sum_cons, List.sum_nil]; ring

/-- Površina kvadra: vsota šestih ploskev je P = 2(ab + ac + bc).
trditev: MAT-OS-6/kocka-in-kvader#povrsina-kvadra
besedilo: »$$P = 2 \cdot (a \cdot b + a \cdot c + b \cdot c)$$« -/
theorem povrsina_kvadra (a b c : ℝ) : P a b c = 2 * (a * b + a * c + b * c) := by
  simp only [P, List.sum_cons, List.sum_nil]; ring

/-- Ploščina ploskve kot mera pravokotnika [0, x] × [0, y]. -/
noncomputable def pl (x y : ℝ) : ℝ := (MeasureTheory.volume (Set.Icc 0 x ×ˢ Set.Icc 0 y : Set (ℝ × ℝ))).toReal

/-- Površina `P` je vsota mer šestih ploskev.
pomozno -/
theorem povrsina_mera {a b c : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) :
    P a b c = [pl a b, pl a b, pl a c, pl a c, pl b c, pl b c].sum := by
  have h : ∀ x y : ℝ, 0 ≤ x → 0 ≤ y → pl x y = x * y := fun x y hx hy => by
    rw [pl, MeasureTheory.Measure.volume_eq_prod, MeasureTheory.Measure.prod_prod, Real.volume_Icc, Real.volume_Icc,
      sub_zero, sub_zero, ENNReal.toReal_mul, ENNReal.toReal_ofReal hx, ENNReal.toReal_ofReal hy]
  rw [P, h a b ha hb, h a c ha hc, h b c hb hc]

example := povrsina_mera (a := 8) (b := 5) (c := 3) (by norm_num) (by norm_num) (by norm_num)

/-- Zlaganje kock, ena plast.
trditev: MAT-OS-6/kocka-in-kvader#ena-plast
besedilo: »| $3 \cdot 2 = 6$ | $1$ | $6$ |« -/
theorem ena_plast : Fintype.card (Fin 3 × Fin 2) = 3 * 2 ∧ 3 * 2 = 6 ∧ Fintype.card ((Fin 3 × Fin 2) × Fin 1) = 6 := by
  decide

/-- Zlaganje kock, dve plasti.
trditev: MAT-OS-6/kocka-in-kvader#dve-plasti
besedilo: »| $3 \cdot 2 = 6$ | $2$ | $12$ |« -/
theorem dve_plasti : Fintype.card (Fin 3 × Fin 2) = 3 * 2 ∧ 3 * 2 = 6 ∧ Fintype.card ((Fin 3 × Fin 2) × Fin 2) = 12 := by
  decide

/-- Zlaganje kock, tri plasti.
trditev: MAT-OS-6/kocka-in-kvader#tri-plasti
besedilo: »| $3 \cdot 2 = 6$ | $3$ | $18$ |« -/
theorem tri_plasti : Fintype.card (Fin 3 × Fin 2) = 3 * 2 ∧ 3 * 2 = 6 ∧ Fintype.card ((Fin 3 × Fin 2) × Fin 3) = 18 := by
  decide

/-- Pravilo: v plasti je a·b kock, plasti je c, skupaj a·b·c, kar je prostornina (cele mere).
trditev: MAT-OS-6/kocka-in-kvader#plasti-splosno
besedilo: »V eni plasti je toliko kock, kolikšna je ploščina dna $a \cdot b$, plasti pa je toliko, kolikšna je višina $c$.« -/
theorem plasti_splosno (a b c : ℕ) :
    Fintype.card (Fin a × Fin b) = a * b ∧ Fintype.card ((Fin a × Fin b) × Fin c) = a * b * c ∧
      V a b c = Fintype.card ((Fin a × Fin b) × Fin c) := by
  refine ⟨by simp, by simp, ?_⟩
  rw [prostornina_kvadra a.cast_nonneg b.cast_nonneg c.cast_nonneg]
  simp

/-- Premisli: kvader 5 × 4 × 3 ima 20 kock v plasti, 3 plasti, 60 kock.
trditev: MAT-OS-6/kocka-in-kvader#sestdeset-kock
besedilo: »V eno plast gre $5 \cdot 4 = 20$ kock, plasti so $3$, zato je kock $20 \cdot 3 = 60$.« -/
theorem sestdeset_kock :
    Fintype.card (Fin 5 × Fin 4) = 20 ∧ 5 * 4 = 20 ∧ 20 * 3 = 60 ∧ Fintype.card ((Fin 5 × Fin 4) × Fin 3) = 60 := by
  simp

/-! ## Razlaga 5: enote -/

/-- Enote za prostornino: v kocko z robom 1 dm = 10 cm gre 10·10·10 = 1000 enotskih kock; faktor je 1000, ne 10 ali 100.
trditev: MAT-OS-6/kocka-in-kvader#po-tisoc
besedilo: »Pretvorba je tokrat po $1000$, ne po $10$ ali $100$, ker pretvorimo vse tri mere« -/
theorem po_tisoc :
    Fintype.card (Fin 10 × Fin 10 × Fin 10) = 1000 ∧ 10 * 10 * 10 = 1000 ∧
      ∀ cm dm : ℝ, dm = 10 * cm → dm * dm * dm = 1000 * (cm * cm * cm) := by
  refine ⟨by simp, by norm_num, ?_⟩
  rintro cm _ rfl
  ring

example := po_tisoc.2.2 1 10 (by norm_num)

/-- 1 dm³ = 1000 cm³, 1 m³ = 1000 dm³.
trditev: MAT-OS-6/kocka-in-kvader#kubicne-enote
besedilo: »$$1\,\text{dm}^3 = 1000\,\text{cm}^3 \qquad 1\,\text{m}^3 = 1000\,\text{dm}^3$$« -/
theorem kubicne_enote (cm dm m : ℝ) (h1 : dm = 10 * cm) (h2 : m = 10 * dm) :
    dm ^ 3 = 1000 * cm ^ 3 ∧ m ^ 3 = 1000 * dm ^ 3 := by
  constructor
  · rw [h1]; ring
  · rw [h2]; ring

example := kubicne_enote 1 10 100 (by norm_num) (by norm_num)

/-- Tekočine: iz 1 l = 1000 ml in 1 dm = 10 cm sledi, da sta znani enakosti 1 l = 1 dm³ in 1 ml = 1 cm³ enakovredni
(vsaka da drugo).
trditev: MAT-OS-6/kocka-in-kvader#tekocine
besedilo: »Za tekočine pa že poznaš $1\,\text{l} = 1\,\text{dm}^3$ in $1\,\text{ml} = 1\,\text{cm}^3$.« -/
theorem tekocine (cm dm l ml : ℝ) (h : dm = 10 * cm) (hl : l = 1000 * ml) :
    1 * l = 1 * dm ^ 3 ↔ 1 * ml = 1 * cm ^ 3 := by
  subst h hl
  constructor <;> intro h <;> linarith

example := tekocine 1 10 1000 1 (by norm_num) (by norm_num)

/-- 1 dm² = 100 cm², 1 m² = 100 dm².
trditev: MAT-OS-6/kocka-in-kvader#kvadratne-enote
besedilo: »Pri pretvarjanju površin pa velja po $100$« -/
theorem kvadratne_enote (cm dm m : ℝ) (h1 : dm = 10 * cm) (h2 : m = 10 * dm) :
    dm ^ 2 = 100 * cm ^ 2 ∧ m ^ 2 = 100 * dm ^ 2 := by
  constructor
  · rw [h1]; ring
  · rw [h2]; ring

example := kvadratne_enote 1 10 100 (by norm_num) (by norm_num)

/-! ## Razlaga 6: dvakrat daljši robovi -/

/-- Tabela: kocka z robom 2.
trditev: MAT-OS-6/kocka-in-kvader#kocka-2
besedilo: »| $2\,\text{cm}$ | $24\,\text{cm}^2$ | $8\,\text{cm}^3$ |« -/
theorem kocka_2 : P 2 2 2 = 24 ∧ V 2 2 2 = 8 := by norm_num [povrsina_kocke, prostornina_kvadra]

/-- Tabela: kocka z robom 4.
trditev: MAT-OS-6/kocka-in-kvader#kocka-4
besedilo: »| $4\,\text{cm}$ | $96\,\text{cm}^2$ | $64\,\text{cm}^3$ |« -/
theorem kocka_4 : P 4 4 4 = 96 ∧ V 4 4 4 = 64 := by norm_num [povrsina_kocke, prostornina_kvadra]

/-- Premisli: površina 4-krat, prostornina 8-krat.
trditev: MAT-OS-6/kocka-in-kvader#podvojen-rob
besedilo: »Površina se je povečala $4$-krat ($96 : 24 = 4$), prostornina $8$-krat ($64 : 8 = 8$). Vsaka ploskev je dvakrat daljša in dvakrat širša, zato ima $2 \cdot 2 = 4$-krat večjo ploščino. Pri prostornini se podvojijo vse tri mere: $2 \cdot 2 \cdot 2 = 8$.« -/
theorem podvojen_rob :
    P 4 4 4 / P 2 2 2 = 4 ∧ (96 : ℝ) / 24 = 4 ∧ V 4 4 4 / V 2 2 2 = 8 ∧ (64 : ℝ) / 8 = 8 ∧ 2 * 2 = 4 ∧ 2 * 2 * 2 = 8 ∧
      ∀ x y : ℝ, 2 * x * (2 * y) = 4 * (x * y) := by
  refine ⟨?_, by norm_num, ?_, by norm_num, by norm_num, by norm_num, fun x y => by ring⟩
  · rw [kocka_4.1, kocka_2.1]; norm_num
  · rw [kocka_4.2, kocka_2.2]; norm_num

/-- Mere, pomnožene s k ≥ 0: površina se pomnoži s k², prostornina s k³.
pomozno -/
theorem povecava {a b c k : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hk : 0 ≤ k) :
    P (k * a) (k * b) (k * c) = k ^ 2 * P a b c ∧ V (k * a) (k * b) (k * c) = k ^ 3 * V a b c := by
  rw [povrsina_kvadra, povrsina_kvadra, prostornina_kvadra (by positivity) (by positivity) (by positivity),
    prostornina_kvadra ha hb hc]
  constructor <;> ring

/-- Za vsak kvader: dvakrat daljši robovi, 4-krat večja površina, 8-krat večja prostornina.
trditev: MAT-OS-6/kocka-in-kvader#podvojen-kvader
besedilo: »Enako velja za vsak kvader, tudi za škatlo telefona: dvakrat daljši robovi pomenijo $4$-krat več kartona in $8$-krat več prostora.« -/
theorem podvojen_kvader {a b c : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) :
    P (2 * a) (2 * b) (2 * c) = 4 * P a b c ∧ V (2 * a) (2 * b) (2 * c) = 8 * V a b c := by
  have h := povecava ha hb hc (k := 2) (by norm_num)
  norm_num at h
  exact h

example := podvojen_kvader (a := 16) (b := 9) (c := 5) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 1 -/

/-- Primer 1, formuli za kocko.
trditev: MAT-OS-6/kocka-in-kvader#primer-1-formula
besedilo: »$P = 6 \cdot a^2$ in $V = a^3$« -/
theorem primer1_formula {a : ℝ} (ha : 0 ≤ a) : P a a a = 6 * a ^ 2 ∧ V a a a = a ^ 3 :=
  ⟨povrsina_kocke a, by rw [prostornina_kvadra ha ha ha]; ring⟩

example := primer1_formula (a := 5) (by norm_num)

/-- Primer 1, korak 1.
trditev: MAT-OS-6/kocka-in-kvader#primer-1-povrsina
besedilo: »Površina: $P = 6 \cdot (5\,\text{cm})^2 = 6 \cdot 25\,\text{cm}^2 = 150\,\text{cm}^2$.« -/
theorem primer1_povrsina : P 5 5 5 = 150 := by
  calc P 5 5 5 = 6 * 5 ^ 2 := povrsina_kocke 5
    _ = 6 * 25 := by norm_num
    _ = 150 := by norm_num

/-- Primer 1, korak 2.
trditev: MAT-OS-6/kocka-in-kvader#primer-1-prostornina
besedilo: »Prostornina: $V = (5\,\text{cm})^3 = 5 \cdot 5 \cdot 5\,\text{cm}^3 = 125\,\text{cm}^3$.« -/
theorem primer1_prostornina : V 5 5 5 = 5 ^ 3 ∧ (5 : ℝ) ^ 3 = 5 * 5 * 5 ∧ (5 : ℝ) * 5 * 5 = 125 :=
  ⟨(primer1_formula (by norm_num)).2, by norm_num, by norm_num⟩

/-- Primer 1, odgovor.
trditev: MAT-OS-6/kocka-in-kvader#primer-1-odgovor
besedilo: »površina kocke je $150\,\text{cm}^2$, prostornina pa $125\,\text{cm}^3$.« -/
theorem primer1_odgovor : P 5 5 5 = 150 ∧ V 5 5 5 = 125 := by norm_num [povrsina_kocke, prostornina_kvadra]

/-! ## Primer 2 -/

/-- Primer 2, formuli za kvader.
trditev: MAT-OS-6/kocka-in-kvader#primer-2-formula
besedilo: »$P = 2 \cdot (a \cdot b + a \cdot c + b \cdot c)$ in $V = a \cdot b \cdot c$« -/
theorem primer2_formula {a b c : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) :
    P a b c = 2 * (a * b + a * c + b * c) ∧ V a b c = a * b * c :=
  ⟨povrsina_kvadra a b c, prostornina_kvadra ha hb hc⟩

example := primer2_formula (a := 8) (b := 5) (c := 3) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 1.
trditev: MAT-OS-6/kocka-in-kvader#primer-2-ploskve
besedilo: »Ploščine treh vrst ploskev: $a \cdot b = 8 \cdot 5 = 40\,\text{cm}^2$, $a \cdot c = 8 \cdot 3 = 24\,\text{cm}^2$, $b \cdot c = 5 \cdot 3 = 15\,\text{cm}^2$.« -/
theorem primer2_ploskve (a b c : ℝ) (ha : a = 8) (hb : b = 5) (hc : c = 3) : a * b = 40 ∧ a * c = 24 ∧ b * c = 15 := by
  subst ha hb hc
  norm_num

example := primer2_ploskve 8 5 3 rfl rfl rfl

/-- Primer 2, korak 2: vsota 79 je polovica površine.
trditev: MAT-OS-6/kocka-in-kvader#primer-2-vsota
besedilo: »Njihova vsota je $40 + 24 + 15 = 79\,\text{cm}^2$ (to je polovica površine).« -/
theorem primer2_vsota : (40 : ℝ) + 24 + 15 = 79 ∧ 79 = P 8 5 3 / 2 := by norm_num [povrsina_kvadra]

/-- Primer 2, korak 3.
trditev: MAT-OS-6/kocka-in-kvader#primer-2-povrsina
besedilo: »Površina: $P = 2 \cdot 79\,\text{cm}^2 = 158\,\text{cm}^2$.« -/
theorem primer2_povrsina : P 8 5 3 = 2 * 79 ∧ (2 : ℝ) * 79 = 158 := by norm_num [povrsina_kvadra]

/-- Primer 2, korak 4.
trditev: MAT-OS-6/kocka-in-kvader#primer-2-prostornina
besedilo: »Prostornina: $V = 8 \cdot 5 \cdot 3\,\text{cm}^3 = 40 \cdot 3\,\text{cm}^3 = 120\,\text{cm}^3$.« -/
theorem primer2_prostornina : V 8 5 3 = 8 * 5 * 3 ∧ (8 : ℝ) * 5 * 3 = 40 * 3 ∧ (40 : ℝ) * 3 = 120 :=
  ⟨prostornina_kvadra (by norm_num) (by norm_num) (by norm_num), by norm_num, by norm_num⟩

/-- Primer 2, odgovor.
trditev: MAT-OS-6/kocka-in-kvader#primer-2-odgovor
besedilo: »za škatlo potrebujemo $158\,\text{cm}^2$ kartona, njena prostornina je $120\,\text{cm}^3$.« -/
theorem primer2_odgovor : P 8 5 3 = 158 ∧ V 8 5 3 = 120 := by norm_num [povrsina_kvadra, prostornina_kvadra]

/-! ## Primer 3 (akvarij brez pokrova) -/

/-- Primer 3, formuli: površina brez zgornje ploskve je P − ab = ab + 2ac + 2bc; voda je kvader z višino h.
trditev: MAT-OS-6/kocka-in-kvader#primer-3-formula
besedilo: »$P = a \cdot b + 2 \cdot a \cdot c + 2 \cdot b \cdot c$, $V = a \cdot b \cdot h$« -/
theorem primer3_formula {a b h : ℝ} (c : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hh : 0 ≤ h) :
    P a b c - a * b = a * b + 2 * a * c + 2 * b * c ∧ V a b h = a * b * h :=
  ⟨by rw [povrsina_kvadra]; ring, prostornina_kvadra ha hb hh⟩

example := primer3_formula (a := 80) (b := 40) (h := 35) 50 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 1.
trditev: MAT-OS-6/kocka-in-kvader#primer-3-dno
besedilo: »Dno: $a \cdot b = 80 \cdot 40 = 3200\,\text{cm}^2$.« -/
theorem primer3_dno (a b : ℝ) (ha : a = 80) (hb : b = 40) : a * b = 80 * 40 ∧ (80 : ℝ) * 40 = 3200 := by
  subst ha hb
  norm_num

example := primer3_dno 80 40 rfl rfl

/-- Primer 3, korak 2.
trditev: MAT-OS-6/kocka-in-kvader#primer-3-vecji-steni
besedilo: »Dve večji stranski steni: $2 \cdot a \cdot c = 2 \cdot 80 \cdot 50 = 8000\,\text{cm}^2$.« -/
theorem primer3_vecji_steni (a c : ℝ) (ha : a = 80) (hc : c = 50) :
    2 * a * c = 2 * 80 * 50 ∧ (2 : ℝ) * 80 * 50 = 8000 := by
  subst ha hc
  norm_num

example := primer3_vecji_steni 80 50 rfl rfl

/-- Primer 3, korak 3.
trditev: MAT-OS-6/kocka-in-kvader#primer-3-manjsi-steni
besedilo: »Dve manjši stranski steni: $2 \cdot b \cdot c = 2 \cdot 40 \cdot 50 = 4000\,\text{cm}^2$.« -/
theorem primer3_manjsi_steni (b c : ℝ) (hb : b = 40) (hc : c = 50) :
    2 * b * c = 2 * 40 * 50 ∧ (2 : ℝ) * 40 * 50 = 4000 := by
  subst hb hc
  norm_num

example := primer3_manjsi_steni 40 50 rfl rfl

/-- Primer 3, korak 4: vse ploskve razen zgornje.
trditev: MAT-OS-6/kocka-in-kvader#primer-3-skupaj
besedilo: »Skupaj: $3200 + 8000 + 4000 = 15\,200\,\text{cm}^2$.« -/
theorem primer3_skupaj : (3200 : ℝ) + 8000 + 4000 = 15200 ∧ P 80 40 50 - 80 * 40 = 15200 := by
  norm_num [povrsina_kvadra]

/-- Primer 3, korak 5: pretvorba v dm² (dm = 10 cm).
trditev: MAT-OS-6/kocka-in-kvader#primer-3-dm2
besedilo: »Pretvorba: $15\,200\,\text{cm}^2 : 100 = 152\,\text{dm}^2$.« -/
theorem primer3_dm2 (cm dm : ℝ) (h : dm = 10 * cm) : (15200 : ℝ) / 100 = 152 ∧ 15200 * cm ^ 2 = 152 * dm ^ 2 := by
  subst h
  constructor
  · norm_num
  · ring

example := primer3_dm2 1 10 (by norm_num)

/-- Primer 3, korak 6: voda.
trditev: MAT-OS-6/kocka-in-kvader#primer-3-voda
besedilo: »Voda tvori kvader z enakim dnom, a visok je le $35\,\text{cm}$: $V = 80 \cdot 40 \cdot 35 = 112\,000\,\text{cm}^3$.« -/
theorem primer3_voda : V 80 40 35 = 80 * 40 * 35 ∧ (80 : ℝ) * 40 * 35 = 112000 :=
  ⟨prostornina_kvadra (by norm_num) (by norm_num) (by norm_num), by norm_num⟩

/-- Primer 3, korak 7: pretvorba v dm³ = l.
trditev: MAT-OS-6/kocka-in-kvader#primer-3-litri
besedilo: »Pretvorba: $112\,000\,\text{cm}^3 : 1000 = 112\,\text{dm}^3 = 112\,\text{l}$.« -/
theorem primer3_litri (cm dm l : ℝ) (h : dm = 10 * cm) (hl : l = dm ^ 3) :
    (112000 : ℝ) / 1000 = 112 ∧ 112000 * cm ^ 3 = 112 * dm ^ 3 ∧ 112 * dm ^ 3 = 112 * l := by
  subst hl h
  refine ⟨by norm_num, by ring, rfl⟩

example := primer3_litri 1 10 1000 (by norm_num) (by norm_num)

/-! ## Primer 4 -/

/-- Primer 4, formuli: V = abc ↔ c = V : (ab), ko dno ni prazno.
trditev: MAT-OS-6/kocka-in-kvader#primer-4-formula
besedilo: »$V = a \cdot b \cdot c$, zato $c = V : (a \cdot b)$; $P = 2 \cdot (a \cdot b + a \cdot c + b \cdot c)$« -/
theorem primer4_formula {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 ≤ c) :
    V a b c = a * b * c ∧ (∀ v x : ℝ, v = a * b * x ↔ x = v / (a * b)) ∧ c = V a b c / (a * b) ∧
      P a b c = 2 * (a * b + a * c + b * c) := by
  have hab : a * b ≠ 0 := by positivity
  have h := prostornina_kvadra ha.le hb.le hc
  refine ⟨h, fun v x => ?_, ?_, povrsina_kvadra a b c⟩
  · rw [eq_div_iff hab, mul_comm x, eq_comm]
  · rw [h, mul_div_cancel_left₀ _ hab]

example := primer4_formula (a := 16) (b := 9) (c := 5) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, korak 1: dno 16·9 = 144, toliko kock je v plasti.
trditev: MAT-OS-6/kocka-in-kvader#primer-4-dno
besedilo: »Toliko enotskih kock gre v eno plast.« -/
theorem primer4_dno : 16 * 9 = 144 ∧ Fintype.card (Fin 16 × Fin 9) = 144 := by simp

/-- Primer 4, korak 2: prostornina 720 zahteva c = 720 : 144.
trditev: MAT-OS-6/kocka-in-kvader#primer-4-visina
besedilo: »Višina pove, koliko je plasti: $c = 720 : 144$.« -/
theorem primer4_visina {c : ℝ} (hc : 0 ≤ c) : V 16 9 c = 720 ↔ c = 720 / 144 := by
  rw [prostornina_kvadra (by norm_num) (by norm_num) hc]
  constructor <;> intro h <;> linarith

example := primer4_visina (c := 5) (by norm_num)

/-- Primer 4, odgovor: c = 5, P = 538.
trditev: MAT-OS-6/kocka-in-kvader#primer-4-odgovor
besedilo: »$c = 720 : 144 = 5\,\text{cm}$. Površina: $P = 2 \cdot (144 + 16 \cdot 5 + 9 \cdot 5) = 2 \cdot (144 + 80 + 45) = 2 \cdot 269 = 538\,\text{cm}^2$.« -/
theorem primer4_odgovor : (720 : ℝ) / 144 = 5 ∧ V 16 9 5 = 720 ∧ P 16 9 5 = 538 := by
  refine ⟨by norm_num, by norm_num [prostornina_kvadra], ?_⟩
  calc P 16 9 5 = 2 * (144 + 16 * 5 + 9 * 5) := by rw [povrsina_kvadra]; norm_num
    _ = 2 * (144 + 80 + 45) := by norm_num
    _ = 2 * 269 := by norm_num
    _ = 538 := by norm_num

/-! ## Pogoste napake -/

/-- Napaka 1: P je vsota ploščin ploskev in se pri menjavi enote dolžine (k manjših enot v eni) pomnoži s k² (kvadratna
enota), V = abc pa s k³ (kubična enota).
trditev: MAT-OS-6/kocka-in-kvader#napaka-enote
besedilo: »površina je vsota ploščin ploskev, enota je kvadratna ($\text{cm}^2$); prostornina je $a \cdot b \cdot c$, enota je kubična ($\text{cm}^3$).« -/
theorem napaka_enote {a b c k : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hk : 0 ≤ k) :
    P a b c = a * b + a * b + a * c + a * c + b * c + b * c ∧ P (k * a) (k * b) (k * c) = k ^ 2 * P a b c ∧
      V a b c = a * b * c ∧ V (k * a) (k * b) (k * c) = k ^ 3 * V a b c :=
  ⟨by rw [povrsina_kvadra]; ring, (povecava ha hb hc hk).1, prostornina_kvadra ha hb hc, (povecava ha hb hc hk).2⟩

example := napaka_enote (a := 8) (b := 5) (c := 3) (k := 10) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Napaka 2: a³ = a·a·a, za a = 4 je 64, ne 3·4 = 12.
trditev: MAT-OS-6/kocka-in-kvader#napaka-tri-a
besedilo: »Pravilno: $a^3 = a \cdot a \cdot a$« -/
theorem napaka_tri_a :
    (∀ a : ℝ, a ^ 3 = a * a * a) ∧ (4 : ℝ) * 4 * 4 = 64 ∧ V 4 4 4 = 64 ∧ V 4 4 4 ≠ 3 * 4 :=
  ⟨fun a => by ring, by norm_num, kocka_4.2, by rw [kocka_4.2]; norm_num⟩

/-- Napaka 3: 6 ploskev, vsoto treh ploščin pomnožimo z 2.
trditev: MAT-OS-6/kocka-in-kvader#napaka-tri-ploskve
besedilo: »Pravilno: kvader ima $6$ ploskev, zato vsoto treh ploščin pomnožimo z $2$.« -/
theorem napaka_tri_ploskve : #ploskve = 6 ∧ ∀ a b c : ℝ, P a b c = 2 * (a * b + a * c + b * c) :=
  ⟨sest_ploskev.1, povrsina_kvadra⟩

/-- Napaka 4: kocka z robom 10 cm ima 1000 cm³, ne 10.
trditev: MAT-OS-6/kocka-in-kvader#napaka-pretvorba
besedilo: »Pravilno: kocka z robom $1\,\text{dm} = 10\,\text{cm}$ ima prostornino $10 \cdot 10 \cdot 10 = 1000\,\text{cm}^3$.« -/
theorem napaka_pretvorba : V 10 10 10 = 10 * 10 * 10 ∧ (10 : ℝ) * 10 * 10 = 1000 ∧ V 10 10 10 ≠ 10 := by
  norm_num [prostornina_kvadra]

/-- Napaka 4, različne enote: 2 m = 200 cm, zato je 2 m · 50 cm · 40 cm = 400 000 cm³ (z 2 namesto 200 je 100-krat premalo).
trditev: MAT-OS-6/kocka-in-kvader#napaka-razlicne-enote
besedilo: »najprej pretvori ($2\,\text{m} = 200\,\text{cm}$), šele nato računaj.« -/
theorem napaka_razlicne_enote (cm dm m : ℝ) (h1 : dm = 10 * cm) (h2 : m = 10 * dm) :
    2 * m = 200 * cm ∧ 2 * m * (50 * cm) * (40 * cm) = 200 * 50 * 40 * cm ^ 3 ∧
      (200 : ℝ) * 50 * 40 = 100 * (2 * 50 * 40) := by
  subst h2 h1
  exact ⟨by ring, by ring, by norm_num⟩

example := napaka_razlicne_enote 1 10 100 (by norm_num) (by norm_num)

/-- Napaka 5: ploščina ploskve 2·2 = 4-krat, prostornina 2·2·2 = 8-krat.
trditev: MAT-OS-6/kocka-in-kvader#napaka-dvakrat
besedilo: »ploščina vsake ploskve se poveča $2 \cdot 2 = 4$-krat, prostornina $2 \cdot 2 \cdot 2 = 8$-krat.« -/
theorem napaka_dvakrat {a b c : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) :
    2 * 2 = 4 ∧ 2 * a * (2 * b) = 4 * (a * b) ∧ 2 * a * (2 * c) = 4 * (a * c) ∧ 2 * b * (2 * c) = 4 * (b * c) ∧
      2 * 2 * 2 = 8 ∧ V (2 * a) (2 * b) (2 * c) = 8 * V a b c :=
  ⟨by norm_num, by ring, by ring, by ring, by norm_num, (podvojen_kvader ha hb hc).2⟩

example := napaka_dvakrat (a := 16) (b := 9) (c := 5) (by norm_num) (by norm_num) (by norm_num)

/-! ## Povzetek -/

/-- Povzetek 1: 6 ploskev, 12 robov, 8 oglišč.
trditev: MAT-OS-6/kocka-in-kvader#povzetek-deli
besedilo: »Kocka in kvader imata $6$ ploskev, $12$ robov in $8$ oglišč.« -/
theorem povzetek_deli : #ploskve = 6 ∧ #robovi = 12 ∧ Fintype.card Oglisce = 8 :=
  ⟨sest_ploskev.1, dvanajst_robov.1, osem_oglisc.1⟩

/-- Povzetek 2: kocka.
trditev: MAT-OS-6/kocka-in-kvader#povzetek-kocka
besedilo: »Kocka: $P = 6 \cdot a^2$, $V = a^3$.« -/
theorem povzetek_kocka {a : ℝ} (ha : 0 ≤ a) : P a a a = 6 * a ^ 2 ∧ V a a a = a ^ 3 := primer1_formula ha

example := povzetek_kocka (a := 3) (by norm_num)

/-- Povzetek 3: kvader.
trditev: MAT-OS-6/kocka-in-kvader#povzetek-kvader
besedilo: »Kvader: $P = 2 \cdot (a \cdot b + a \cdot c + b \cdot c)$, $V = a \cdot b \cdot c$.« -/
theorem povzetek_kvader {a b c : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) :
    P a b c = 2 * (a * b + a * c + b * c) ∧ V a b c = a * b * c := primer2_formula ha hb hc

example := povzetek_kvader (a := 9) (b := 4) (c := 5) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek 5: pretvorba prostornin je po 1000.
trditev: MAT-OS-6/kocka-in-kvader#povzetek-pretvorba
besedilo: »Pretvorba prostornin je po $1000$« -/
theorem povzetek_pretvorba (cm dm m : ℝ) (h1 : dm = 10 * cm) (h2 : m = 10 * dm) :
    dm ^ 3 = 1000 * cm ^ 3 ∧ m ^ 3 = 1000 * dm ^ 3 := kubicne_enote cm dm m h1 h2

example := povzetek_pretvorba 1 10 100 (by norm_num) (by norm_num)

/-- Povzetek 7: podvojeni robovi.
trditev: MAT-OS-6/kocka-in-kvader#povzetek-podvojitev
besedilo: »Če vse robove podvojimo, se površina poveča $4$-krat, prostornina pa $8$-krat.« -/
theorem povzetek_podvojitev {a b c : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) :
    P (2 * a) (2 * b) (2 * c) = 4 * P a b c ∧ V (2 * a) (2 * b) (2 * c) = 8 * V a b c := podvojen_kvader ha hb hc

example := povzetek_podvojitev (a := 2) (b := 2) (c := 2) (by norm_num) (by norm_num) (by norm_num)

/-! ## Drugače: iz vsakdanjega življenja -/

/-- Darilo 30 × 20 × 10: površina 2200.
trditev: MAT-OS-6/kocka-in-kvader#darilo
besedilo: »Izračunaš: $30 \cdot 20 = 600$, $30 \cdot 10 = 300$, $20 \cdot 10 = 200$, skupaj $1100$, krat $2$ je« -/
theorem darilo :
    (30 : ℝ) * 20 = 600 ∧ (30 : ℝ) * 10 = 300 ∧ (20 : ℝ) * 10 = 200 ∧ (600 : ℝ) + 300 + 200 = 1100 ∧
      (1100 : ℝ) * 2 = 2200 ∧ P 30 20 10 = 2200 := by norm_num [povrsina_kvadra]

/-- Liter mleka: kocka s prostornino 1000 cm³ (1 l) ima rob natanko 10 cm.
trditev: MAT-OS-6/kocka-in-kvader#liter-mleka
besedilo: »Če bi bila embalaža kocka, bi bil njen rob $1\,\text{dm} = 10\,\text{cm}$, saj je $10 \cdot 10 \cdot 10 = 1000\,\text{cm}^3$.« -/
theorem liter_mleka {x : ℝ} (hx : 0 ≤ x) : (V x x x = 1000 ↔ x = 10) ∧ (10 : ℝ) * 10 * 10 = 1000 := by
  refine ⟨?_, by norm_num⟩
  rw [prostornina_kvadra hx hx hx]
  constructor
  · intro h
    have h1 : (x - 10) * (x ^ 2 + 10 * x + 100) = 0 := by linear_combination h
    rcases mul_eq_zero.mp h1 with h2 | h2
    · linarith
    · nlinarith
  · rintro rfl; norm_num

example := liter_mleka (x := 10) (by norm_num)

/-- Učilnica 8 × 6 × 3.
trditev: MAT-OS-6/kocka-in-kvader#ucilnica
besedilo: »Njena prostornina je $8 \cdot 6 \cdot 3 = 144\,\text{m}^3$.« -/
theorem ucilnica : V 8 6 3 = 8 * 6 * 3 ∧ (8 : ℝ) * 6 * 3 = 144 := by norm_num [prostornina_kvadra]

/-- Bazen 10 × 5 × 2 m: 100 m³ = 100 000 l (1 m³ = 1000 dm³, l = dm³).
trditev: MAT-OS-6/kocka-in-kvader#bazen
besedilo: »torej je poln $100\,\text{m}^3$ vode. Ker je $1\,\text{m}^3 = 1000\,\text{l}$, je to $100\,000$ litrov.« -/
theorem bazen (dm m l : ℝ) (h : m = 10 * dm) (hl : l = dm ^ 3) :
    V 10 5 2 = 100 ∧ m ^ 3 = 1000 * l ∧ 100 * m ^ 3 = 100000 * l := by
  subst h hl
  refine ⟨by norm_num [prostornina_kvadra], by ring, by ring⟩

example := bazen 1 10 1 (by norm_num) (by norm_num)

/-- Čarobna kocka: 27 kock; 6 strani po 9 kvadratkov, skupaj 54.
trditev: MAT-OS-6/kocka-in-kvader#carobna-kocka
besedilo: »je na pogled sestavljena iz $3 \cdot 3 \cdot 3 = 27$ majhnih kock. Na vsaki od šestih strani vidiš $3 \cdot 3 = 9$ barvnih kvadratkov, skupaj $54$.« -/
theorem carobna_kocka :
    Fintype.card (Fin 3 × Fin 3 × Fin 3) = 27 ∧ 3 * 3 * 3 = 27 ∧ Fintype.card (Fin 3 × Fin 3) = 9 ∧ 3 * 3 = 9 ∧
      Fintype.card (Fin 6 × Fin 3 × Fin 3) = 54 ∧ P 3 3 3 = 54 := by
  refine ⟨by simp, by norm_num, by simp, by norm_num, by simp, by norm_num [povrsina_kocke]⟩

/-! ## Drugače: korak za korakom (kvader 9 × 4 × 5) -/

/-- A1: formula za prostornino.
trditev: MAT-OS-6/kocka-in-kvader#korak-a1
besedilo: »Izberi formulo: $V = a \cdot b \cdot c$.« -/
theorem korak_a1 {a b c : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) : V a b c = a * b * c :=
  prostornina_kvadra ha hb hc

example := korak_a1 (a := 9) (b := 4) (c := 5) (by norm_num) (by norm_num) (by norm_num)

/-- A2: vstavimo.
trditev: MAT-OS-6/kocka-in-kvader#korak-a2
besedilo: »Vstavi: $V = 9 \cdot 4 \cdot 5\,\text{cm}^3$.« -/
theorem korak_a2 : V 9 4 5 = 9 * 4 * 5 := prostornina_kvadra (by norm_num) (by norm_num) (by norm_num)

/-- A3: 9·4 = 36, 36·5 = 180.
trditev: MAT-OS-6/kocka-in-kvader#korak-a3
besedilo: »Najprej $9 \cdot 4 = 36$ (to je ploščina dna v $\text{cm}^2$), nato $36 \cdot 5 = 180$.« -/
theorem korak_a3 : 9 * 4 = 36 ∧ Fintype.card (Fin 9 × Fin 4) = 36 ∧ 36 * 5 = 180 := by simp

/-- A4: V = 180.
trditev: MAT-OS-6/kocka-in-kvader#korak-a4
besedilo: »Odgovor: $V = 180\,\text{cm}^3$.« -/
theorem korak_a4 : V 9 4 5 = 180 := by rw [korak_a2]; norm_num

/-- B1: formula za površino.
trditev: MAT-OS-6/kocka-in-kvader#korak-b1
besedilo: »Izberi formulo: $P = 2 \cdot (ab + ac + bc)$.« -/
theorem korak_b1 (a b c : ℝ) : P a b c = 2 * (a * b + a * c + b * c) := povrsina_kvadra a b c

/-- B2: ab = 36, ac = 45, bc = 20.
trditev: MAT-OS-6/kocka-in-kvader#korak-b2
besedilo: »Izračunaj: $ab = 36$, $ac = 9 \cdot 5 = 45$, $bc = 4 \cdot 5 = 20$.« -/
theorem korak_b2 (a b c : ℝ) (ha : a = 9) (hb : b = 4) (hc : c = 5) :
    a * b = 36 ∧ (a * c = 9 * 5 ∧ (9 : ℝ) * 5 = 45) ∧ (b * c = 4 * 5 ∧ (4 : ℝ) * 5 = 20) := by
  subst ha hb hc
  norm_num

example := korak_b2 9 4 5 rfl rfl rfl

/-- B3: vsota.
trditev: MAT-OS-6/kocka-in-kvader#korak-b3
besedilo: »Vsota: $36 + 45 + 20 = 101$.« -/
theorem korak_b3 : (36 : ℝ) + 45 + 20 = 101 ∧ (9 : ℝ) * 4 + 9 * 5 + 4 * 5 = 101 := by norm_num

/-- B4: podvojimo.
trditev: MAT-OS-6/kocka-in-kvader#korak-b4
besedilo: »Podvoji: $2 \cdot 101 = 202$.« -/
theorem korak_b4 : (2 : ℝ) * 101 = 202 ∧ P 9 4 5 = 2 * 101 := by norm_num [povrsina_kvadra]

/-- B5: P = 202.
trditev: MAT-OS-6/kocka-in-kvader#korak-b5
besedilo: »Odgovor: $P = 202\,\text{cm}^2$.« -/
theorem korak_b5 : P 9 4 5 = 202 := by norm_num [povrsina_kvadra]

/-- C1: V = 360 pri a = 10, b = 6 pomeni 360 = 60c.
trditev: MAT-OS-6/kocka-in-kvader#korak-c1
besedilo: »Zapis: $360 = 10 \cdot 6 \cdot c$, torej $360 = 60 \cdot c$.« -/
theorem korak_c1 {c : ℝ} (hc : 0 ≤ c) :
    (360 = V 10 6 c ↔ 360 = 10 * 6 * c) ∧ (360 = 10 * 6 * c ↔ 360 = 60 * c) := by
  rw [prostornina_kvadra (by norm_num) (by norm_num) hc]
  norm_num

example := korak_c1 (c := 6) (by norm_num)

/-- C2: c = 360 : 60 = 6.
trditev: MAT-OS-6/kocka-in-kvader#korak-c2
besedilo: »Delimo: $c = 360 : 60 = 6\,\text{cm}$.« -/
theorem korak_c2 (c : ℝ) : (360 = 60 * c ↔ c = 360 / 60) ∧ (360 : ℝ) / 60 = 6 := by
  refine ⟨?_, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- C3: preizkus.
trditev: MAT-OS-6/kocka-in-kvader#korak-c3
besedilo: »Preizkus: $10 \cdot 6 \cdot 6 = 360$, kar se ujema.« -/
theorem korak_c3 : (10 : ℝ) * 6 * 6 = 360 ∧ V 10 6 6 = 360 := by norm_num [prostornina_kvadra]

/-- C5: višina je natanko 6.
trditev: MAT-OS-6/kocka-in-kvader#korak-c5
besedilo: »Odgovor: višina kvadra je $6\,\text{cm}$.« -/
theorem korak_c5 {c : ℝ} (hc : 0 ≤ c) : V 10 6 c = 360 ↔ c = 6 := by
  rw [prostornina_kvadra (by norm_num) (by norm_num) hc]
  constructor <;> intro h <;> linarith

example := korak_c5 (c := 6) (by norm_num)

/-! ## Drugače: kot zgodba -/

/-- Zlaganje škatel: 2 po dolžini, 3 po širini, 6 v plasti, 4 plasti, 24 skupaj.
trditev: MAT-OS-6/kocka-in-kvader#zgodba-zlaganje
besedilo: »Po dolžini gresta $40 : 20 = 2$, po širini $30 : 10 = 3$, zato je v eni plasti $2 \cdot 3 = 6$ škatel. Po višini zloži $20 : 5 = 4$ plasti. Skupaj $6 \cdot 4 = 24$ škatel.« -/
theorem zgodba_zlaganje :
    40 / 20 = 2 ∧ 30 / 10 = 3 ∧ 2 * 3 = 6 ∧ Fintype.card (Fin (40 / 20) × Fin (30 / 10)) = 6 ∧ 20 / 5 = 4 ∧
      6 * 4 = 24 ∧ Fintype.card (Fin (40 / 20) × Fin (30 / 10) × Fin (20 / 5)) = 24 := by
  simp

/-- Preizkus s prostornino: 24 000 : 1000 = 24.
trditev: MAT-OS-6/kocka-in-kvader#zgodba-prostornina
besedilo: »Velika škatla ima $40 \cdot 30 \cdot 20 = 24\,000\,\text{cm}^3$, mala $20 \cdot 10 \cdot 5 = 1000\,\text{cm}^3$. Ker je $24\,000 : 1000 = 24$, se štetje ujema.« -/
theorem zgodba_prostornina :
    V 40 30 20 = 24000 ∧ (40 : ℝ) * 30 * 20 = 24000 ∧ V 20 10 5 = 1000 ∧ (20 : ℝ) * 10 * 5 = 1000 ∧
      (24000 : ℝ) / 1000 = 24 := by norm_num [prostornina_kvadra]

/-- Papir: 1200 + 800 + 600 = 2600, površina 5200.
trditev: MAT-OS-6/kocka-in-kvader#zgodba-papir
besedilo: »Maja sešteje ploskve: $40 \cdot 30 = 1200$, $40 \cdot 20 = 800$, $30 \cdot 20 = 600$, skupaj $2600$, ploskev pa je dvakrat toliko.« -/
theorem zgodba_papir :
    (40 : ℝ) * 30 = 1200 ∧ (40 : ℝ) * 20 = 800 ∧ (30 : ℝ) * 20 = 600 ∧ (1200 : ℝ) + 800 + 600 = 2600 ∧
      P 40 30 20 = 2 * 2600 ∧ P 40 30 20 = 5200 := by norm_num [povrsina_kvadra]

/-- Papir v dm²: površina škatle je 5200 cm² = 52 dm² (dm = 10 cm).
trditev: MAT-OS-6/kocka-in-kvader#zgodba-papir-dm2
besedilo: »Potrebujeta vsaj $5200\,\text{cm}^2$, to je $52\,\text{dm}^2$ papirja.« -/
theorem zgodba_papir_dm2 (cm dm : ℝ) (h : dm = 10 * cm) :
    P (40 * cm) (30 * cm) (20 * cm) = 5200 * cm ^ 2 ∧ 5200 * cm ^ 2 = 52 * dm ^ 2 := by
  subst h
  rw [povrsina_kvadra]
  constructor <;> ring

example := zgodba_papir_dm2 1 10 (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1 (povratna informacija): v oglišču se stikajo le tri ploskve.
trditev: MAT-OS-6/kocka-in-kvader#kviz-1-tri-ploskve
besedilo: »V oglišču kocke se stikajo le tri ploskve« -/
theorem kviz1_tri_ploskve : ∀ v : Oglisce, #(ploskve.filter (v ∈ ·)) = 3 := tri_ploskve_v_ogliscu

/-- Kviz 2 (povratna informacija): 20 + 10 + 8 = 38.
trditev: MAT-OS-6/kocka-in-kvader#kviz-2-vsota
besedilo: »Vsota $20 + 10 + 8 = 38$ je pravilna.« -/
theorem kviz2_vsota : (20 : ℝ) + 10 + 8 = 38 ∧ (5 : ℝ) * 4 + 5 * 2 + 4 * 2 = 38 := by norm_num

/-- Kviz 2: P = 2·38 = 76, ne 38.
trditev: MAT-OS-6/kocka-in-kvader#kviz-2
besedilo: »Vsaka ploskev se pojavi dvakrat, zato je $P = 2 \cdot 38 = 76\,\text{cm}^2$.« -/
theorem kviz2 : P 5 4 2 = 2 * 38 ∧ (2 : ℝ) * 38 = 76 ∧ P 5 4 2 ≠ 38 := by norm_num [povrsina_kvadra]

/-- Kviz 3 (povratna informacija): pri podvojenih merah ploskev 4-krat, prostornina 8-krat.
trditev: MAT-OS-6/kocka-in-kvader#kviz-3-meri
besedilo: »ploskev ima dve meri ($2 \cdot 2 = 4$), prostornina tri ($2 \cdot 2 \cdot 2 = 8$).« -/
theorem kviz3_meri :
    2 * 2 = 4 ∧ 2 * 2 * 2 = 8 ∧ (∀ x y : ℝ, 2 * x * (2 * y) = 2 * 2 * (x * y)) ∧
      ∀ x y z : ℝ, 2 * x * (2 * y) * (2 * z) = 2 * 2 * 2 * (x * y * z) :=
  ⟨by norm_num, by norm_num, fun x y => by ring, fun x y z => by ring⟩

/-- Kviz 3: kocki z robom 3 in 6.
trditev: MAT-OS-6/kocka-in-kvader#kviz-3
besedilo: »Res $216 : 54 = 4$ in $216 : 27 = 8$.« -/
theorem kviz3 :
    P 3 3 3 = 54 ∧ V 3 3 3 = 27 ∧ P 6 6 6 = 216 ∧ V 6 6 6 = 216 ∧ (216 : ℝ) / 54 = 4 ∧ (216 : ℝ) / 27 = 8 := by
  norm_num [povrsina_kocke, prostornina_kvadra]

/-- Kviz 4 (povratna informacija): površina kvadra 3 × 2 × 1 je 22.
trditev: MAT-OS-6/kocka-in-kvader#kviz-4-povrsina
besedilo: »To je površina: ploščina vseh šestih pravokotnikov.« -/
theorem kviz4_povrsina : P 3 2 1 = 22 ∧ (3 : ℝ) * 1 + 3 * 2 + 3 * 1 + 3 * 2 + 1 * 2 + 1 * 2 = 22 := by
  norm_num [povrsina_kvadra]

/-- Kviz 4: V = 3·2·1 = 6 (mere z mreže).
trditev: MAT-OS-6/kocka-in-kvader#kviz-4
besedilo: »$V = 3 \cdot 2 \cdot 1 = 6\,\text{cm}^3$.« -/
theorem kviz4 : V 3 2 1 = 3 * 2 * 1 ∧ (3 : ℝ) * 2 * 1 = 6 := by norm_num [prostornina_kvadra]

/-- Kviz 5: 2500 cm³ = 2,5 dm³ = 2,5 l.
trditev: MAT-OS-6/kocka-in-kvader#kviz-5
besedilo: »$1\,\text{l} = 1\,\text{dm}^3 = 1000\,\text{cm}^3$, zato je $2500\,\text{cm}^3 = 2{,}5\,\text{dm}^3 = 2{,}5\,\text{l}$.« -/
theorem kviz5 (cm dm l : ℝ) (h : dm = 10 * cm) (hl : l = dm ^ 3) :
    l = 1000 * cm ^ 3 ∧ 2500 * cm ^ 3 = 2.5 * dm ^ 3 ∧ 2.5 * dm ^ 3 = 2.5 * l := by
  subst hl h
  refine ⟨by ring, by ring, rfl⟩

example := kviz5 1 10 1000 (by norm_num) (by norm_num)

end Evklid.Lekcije.MAT_OS_6.KockaInKvader
