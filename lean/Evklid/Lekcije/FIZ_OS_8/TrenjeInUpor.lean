/-
vir: content/lessons/FIZ-OS-8/trenje-in-upor.md
sha256: 7506a71cd431e2f3ecde560afa6cbb5f35cebc7a145af88fba3ffe77ade76a64
Model: količine so realna števila v osnovnih enotah SI, enota je faktor (N = kg = 1, km = 1000 m, h = 3600 s), g = 9,81 N/kg.
Zakon trenja je privzet: sila trenja pri drsenju je k·F_N, kjer je koeficient k odvisen le od vrste ploskev (`trenje`;
v trditvah `zakon` in `plenice_obrazec` je privzeta le sorazmernost trenja s pritisno silo),
na vodoravnih tleh je pritisna sila enaka teži (telo se navpično ne pospešuje). Enakomerno gibanje pomeni, da je rezultanta
sil 0. Pritisk na vsak del stične ploskve je F_N/S, trenje na enoto ploščine je k·F_N/S. Zakon upora je privzet:
F_u = c·S·v², kjer sta S čelna ploskev, c > 0 pa pove obliko in snov okoli telesa (`upor`); v lekciji je opisan z besedami
»približno štirikrat pri dvakratni hitrosti«. Lepenje: dokler telo miruje, je enako vlečni sili (ravnovesje).
»≈« je meja napake polovice zadnjega mesta. Tabela je dana v lekciji.
Ni v Leanu: zakona trenja in upora (izkustvena), zakaj upor raste s kvadratom hitrosti (odrivanje zraka), vrednosti koeficientov (merjeni podatki), hrapavost in grbinice, da je
največje lepenje večje od trenja pri drsenju, da je kotalno trenje manjše od drsnega, da je upor v vodi večji kot v zraku
(poskus), poraba goriva, koristi trenja, simulacija, prispodobe, zgodbe, navodila in risbe.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.FIZ_OS_8.TrenjeInUpor

/-- newton -/
noncomputable def N : ℝ := 1
/-- kilogram -/
noncomputable def kg : ℝ := 1
/-- kilometer -/
noncomputable def km : ℝ := 1000
/-- ura -/
noncomputable def h : ℝ := 3600

/-- Težni pospešek na Zemlji. -/
noncomputable def g₀ : ℝ := 9.81 * (N / kg)

/-- Zakon trenja pri drsenju: koeficient krat pritisna sila. -/
noncomputable def trenje (k Fn : ℝ) : ℝ := k * Fn

/-- Zakon upora: c opisuje obliko in snov, S je čelna ploskev, v hitrost. -/
noncomputable def upor (c S v : ℝ) : ℝ := c * S * v ^ 2

/-! ## Razlaga -/

/-- Meritev s silomerom: pri enakomernem drsenju je rezultanta vlečne sile in trenja 0.
trditev: FIZ-OS-8/trenje-in-upor#silomer
besedilo: »Takrat sta vlečna sila in sila trenja v ravnovesju, zato silomer kaže ravno silo trenja« -/
theorem silomer (F Ftr : ℝ) (enakomerno : F - Ftr = 0) : F = Ftr := by linarith

example := silomer 8 8 (by norm_num)

/-- Tabela meritev: razmerje trenja in teže je v vseh vrsticah 0,4.
trditev: FIZ-OS-8/trenje-in-upor#tabela
besedilo: »| 20 | 8 | 0,4 | | 40 | 16 | 0,4 | | 60 | 24 | 0,4 |« -/
theorem tabela : ∀ p ∈ ([(20, 8), (40, 16), (60, 24)] : List (ℝ × ℝ)), p.2 / p.1 = 0.4 ∧ p.2 = trenje 0.4 p.1 := by
  intro p hp
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl <;> norm_num [trenje]

example := tabela (20, 8) (by simp)

/-- Dvakrat (trikrat) težji zaboj, dvakrat (trikrat) večje trenje: v tabeli in splošno; razmerje je stalno (teža ≠ 0).
trditev: FIZ-OS-8/trenje-in-upor#sorazmerno
besedilo: »Dvakrat težji zaboj, dvakrat večje trenje. Trikrat težji, trikrat večje. Razmerje v zadnjem stolpcu je ves čas enako.« -/
theorem sorazmerno (k Fg : ℝ) (hF : Fg ≠ 0) : (40 : ℝ) = 2 * 20 ∧ (16 : ℝ) = 2 * 8 ∧ (60 : ℝ) = 3 * 20 ∧ (24 : ℝ) = 3 * 8 ∧
    trenje k (2 * Fg) = 2 * trenje k Fg ∧ trenje k (3 * Fg) = 3 * trenje k Fg ∧ trenje k Fg / Fg = k := by
  unfold trenje
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by ring, by ring, by field_simp⟩

example := sorazmerno 0.4 20 (by norm_num)

/-- Premisli: na polovični ploskvi S/2 je sila ista, na enoto ploščine deluje dvakrat večji pritisk, skupno trenje
(trenje na enoto krat ploščina) ostane 8 N.
trditev: FIZ-OS-8/trenje-in-upor#polovicna-ploskev
besedilo: »Na manjšo ploskev zaboj pritiska z enako silo kot prej na večjo, saj se teža ni spremenila. Na vsak kvadratni centimeter pritiska močneje, a takih centimetrov je manj; učinka se izravnata« -/
theorem polovicna_ploskev (S : ℝ) (hS : 0 < S) : 20 * N / (S / 2) = 2 * (20 * N / S) ∧ S / 2 < S ∧
    20 * N / (S / 2) * (S / 2) = 20 * N / S * S ∧ trenje 0.4 (20 * N / (S / 2)) * (S / 2) = 8 * N ∧
    trenje 0.4 (20 * N / S) * S = 8 * N := by
  unfold trenje
  refine ⟨by field_simp, by linarith, by field_simp, ?_, ?_⟩ <;> field_simp <;> norm_num [N, kg, km, h]

example := polovicna_ploskev 0.06 (by norm_num)

/-- Upor: pri dvakratni hitrosti štirikraten, za vsako telo.
trditev: FIZ-OS-8/trenje-in-upor#upor-hitrost
besedilo: »od **hitrosti**: pri dvakrat večji hitrosti je upor približno štirikrat večji;« -/
theorem upor_hitrost (c S v : ℝ) : upor c S (2 * v) = 4 * upor c S v := by unfold upor; ring

/-- Upor narašča s čelno ploskvijo S (c > 0, v ≠ 0).
trditev: FIZ-OS-8/trenje-in-upor#upor-ploskev
besedilo: »od **velikosti čelne ploskve**, ki jo telo obrača v smer gibanja« -/
theorem upor_ploskev (c S₁ S₂ v : ℝ) (hc : 0 < c) (hv : v ≠ 0) : S₁ < S₂ ↔ upor c S₁ v < upor c S₂ v := by
  have : 0 < v ^ 2 := by positivity
  unfold upor
  rw [mul_lt_mul_iff_left₀ this, mul_lt_mul_iff_right₀ hc]

example := upor_ploskev 0.5 0.4 0.6 5 (by norm_num) (by norm_num)

/-- Premisli: 30 km/h je trikrat 10 km/h, upor je zato devetkrat večji.
trditev: FIZ-OS-8/trenje-in-upor#kolesar
besedilo: »Približno devetkrat ($3 \cdot 3 = 9$).« -/
theorem kolesar (c S : ℝ) : 30 * (km / h) = 3 * (10 * (km / h)) ∧
    upor c S (30 * (km / h)) = 3 * 3 * upor c S (10 * (km / h)) ∧ (3 : ℝ) * 3 = 9 := by
  refine ⟨by ring, by unfold upor; ring, by norm_num⟩

/-- Simboli: če je sila trenja tr sorazmerna s pritisno silo, je z eno meritvijo določeni koeficient k = tr(n₀)/n₀ (n₀ ≠ 0) isti
pri vsaki pritisni sili.
trditev: FIZ-OS-8/trenje-in-upor#zakon
besedilo: »$$F_{tr} = k_{tr} \cdot F_N$$« -/
theorem zakon (tr : ℝ → ℝ) (sor : ∀ c n, tr (c * n) = c * tr n) (n₀ Fn k : ℝ) (h₀ : n₀ ≠ 0) (hk : k = tr n₀ / n₀) :
    tr Fn = k * Fn := by
  have := sor (Fn / n₀) n₀
  rw [div_mul_cancel₀ _ h₀] at this
  rw [this, hk]; ring

example := zakon (fun n => 0.4 * n) (fun c n => by ring) 10 20 0.4 (by norm_num) (by norm_num)

/-- Simboli: na vodoravnih tleh se telo navpično ne giblje, pritisk tal P uravnovesi težo; telo pritiska nasprotno enako.
trditev: FIZ-OS-8/trenje-in-upor#pritisna-sila
besedilo: »Na vodoravnih tleh je enaka teži, $F_N = F_g$« -/
theorem pritisna_sila (P Fg Fn : ℝ) (mir : P - Fg = 0) (vzajemno : Fn = P) : Fn = Fg := by linarith

example := pritisna_sila 90 90 90 (by norm_num) rfl

/-! ## Primer 1: plenice -/

/-- Primer 1, obrazec: trenje tr je sorazmerno s pritisno silo, koeficient k je določen pri pritisni sili n₀ ≠ 0.
trditev: FIZ-OS-8/trenje-in-upor#plenice-obrazec
besedilo: »$F_{tr} = k_{tr} \cdot F_N$, na vodoravnih tleh $F_N = F_g$« -/
theorem plenice_obrazec (tr : ℝ → ℝ) (sor : ∀ c n, tr (c * n) = c * tr n) (n₀ k P Fg Fn : ℝ) (h₀ : n₀ ≠ 0) (hk : k = tr n₀ / n₀)
    (mir : P - Fg = 0) (vzajemno : Fn = P) : tr Fn = k * Fn ∧ Fn = Fg :=
  ⟨zakon tr sor n₀ Fn k h₀ hk, pritisna_sila P Fg Fn mir vzajemno⟩

example := plenice_obrazec (fun n => 0.3 * n) (fun c n => by ring) 10 0.3 90 90 90 (by norm_num) (by norm_num) (by norm_num) rfl

/-- Primer 1, 1. korak.
trditev: FIZ-OS-8/trenje-in-upor#plenice-1
besedilo: »Tla so vodoravna, zato paket pritiska nanje s celo težo: $F_N = 90\,\mathrm{N}$.« -/
theorem plenice_1 (P Fn : ℝ) (mir : P - 90 * N = 0) (vzajemno : Fn = P) : Fn = 90 * N :=
  pritisna_sila P _ Fn mir vzajemno

example := plenice_1 90 90 (by norm_num [N, kg, km, h]) rfl

/-- Primer 1, 2. korak.
trditev: FIZ-OS-8/trenje-in-upor#plenice-2
besedilo: »$F_{tr} = 0{,}3 \cdot 90\,\mathrm{N} = 27\,\mathrm{N}$.« -/
theorem plenice_2 : trenje 0.3 (90 * N) = 0.3 * (90 * N) ∧ 0.3 * (90 * N) = 27 * N := by norm_num [N, kg, km, h, trenje]

/-- Primer 1, 3. korak.
trditev: FIZ-OS-8/trenje-in-upor#plenice-3
besedilo: »Pri enakomernem drsenju sta tvoja sila in trenje v ravnovesju, torej sta enako veliki.« -/
theorem plenice_3 (F Ftr : ℝ) : F - Ftr = 0 ↔ F = Ftr := sub_eq_zero

/-- Primer 1, odgovor.
trditev: FIZ-OS-8/trenje-in-upor#plenice-4
besedilo: »Odgovor: potiskati moraš s silo $27\,\mathrm{N}$.« -/
theorem plenice_4 (F : ℝ) (enakomerno : F - trenje 0.3 (90 * N) = 0) : F = 27 * N := by
  rw [← plenice_2.2, ← plenice_2.1]; linarith

example := plenice_4 27 (by norm_num [N, kg, km, h, trenje])

/-! ## Primer 2: voziček -/

/-- Primer 2, obrazec: sili s predznakoma F in −Ftr; pri F > Ftr je rezultanta pozitivna (naprej), pri F < Ftr nazaj.
trditev: FIZ-OS-8/trenje-in-upor#vozicek-obrazec
besedilo: »Sili v nasprotnih smereh: $R = F - F_{tr}$, v smeri večje sile« -/
theorem vozicek_obrazec (F Ftr R : ℝ) (hR : R = F + (-Ftr)) : R = F - Ftr ∧ (0 < R ↔ Ftr < F) ∧ (R < 0 ↔ F < Ftr) := by
  have e : R = F - Ftr := by rw [hR]; ring
  exact ⟨e, by rw [e]; exact sub_pos, by rw [e]; exact sub_neg⟩

example := vozicek_obrazec 35 20 15 (by norm_num)

/-- Primer 2, 1. korak.
trditev: FIZ-OS-8/trenje-in-upor#vozicek-1
besedilo: »Sili ležita na isti premici in kažeta nasprotno, zato ju odštejemo: $R = 35\,\mathrm{N} - 20\,\mathrm{N} = 15\,\mathrm{N}$.« -/
theorem vozicek_1 (R : ℝ) (hR : R = 35 * N + (-(20 * N))) : R = 35 * N - 20 * N ∧ 35 * N - 20 * N = 15 * N := by
  refine ⟨by rw [hR]; ring, by norm_num [N, kg, km, h]⟩

example := vozicek_1 15 (by norm_num [N, kg, km, h])

/-- Primer 2, 2. korak: 2. Newtonov zakon R = M·a, masa M > 0; pospešek kaže naprej.
trditev: FIZ-OS-8/trenje-in-upor#vozicek-2
besedilo: »Rezultanta kaže naprej, v smer večje sile, zato voziček pospešuje.« -/
theorem vozicek_2 (M a : ℝ) (hM : 0 < M) (newton : 35 * N - 20 * N = M * a) : 0 < 35 * N - 20 * N ∧ 0 < a := by
  have h15 : 35 * N - 20 * N = 15 := by norm_num [N, kg, km, h]
  rw [h15] at newton ⊢
  exact ⟨by norm_num, by by_contra h; nlinarith⟩

example := vozicek_2 30 0.5 (by norm_num) (by norm_num [N, kg, km, h])

/-- Primer 2, 3. korak.
trditev: FIZ-OS-8/trenje-in-upor#vozicek-3
besedilo: »Za enakomerno vožnjo morata biti sili v ravnovesju, $R = 0$; tvoja sila mora biti enaka trenju, $20\,\mathrm{N}$.« -/
theorem vozicek_3 (F : ℝ) : F - 20 * N = 0 ↔ F = 20 * N := sub_eq_zero

/-- Primer 2, odgovor.
trditev: FIZ-OS-8/trenje-in-upor#vozicek-4
besedilo: »Odgovor: rezultanta je $15\,\mathrm{N}$ naprej in voziček pospešuje. Enakomerno bi se peljal pri sili $20\,\mathrm{N}$.« -/
theorem vozicek_4 : 35 * N + (-(20 * N)) = 15 * N ∧ 0 < 15 * N ∧ ∀ F : ℝ, F + (-(20 * N)) = 0 ↔ F = 20 * N := by
  refine ⟨by norm_num [N, kg, km, h], by norm_num [N, kg, km, h], fun F => ?_⟩
  rw [← sub_eq_add_neg]; exact sub_eq_zero

/-! ## Primer 3: škatla z moko -/

/-- Primer 3, obrazec: isti ploskvi (isti k) v obeh meritvah.
trditev: FIZ-OS-8/trenje-in-upor#skatla-obrazec
besedilo: »$k_{tr} = \dfrac{F_{tr}}{F_N}$, nato $F_{tr2} = k_{tr} \cdot F_{N2}$« -/
theorem skatla_obrazec (k Fn₁ Ft₁ Fn₂ Ft₂ : ℝ) (hF : Fn₁ ≠ 0) (h₁ : Ft₁ = trenje k Fn₁) (h₂ : Ft₂ = trenje k Fn₂) :
    k = Ft₁ / Fn₁ ∧ Ft₂ = k * Fn₂ ∧ Ft₂ = Ft₁ / Fn₁ * Fn₂ := by
  have e : k = Ft₁ / Fn₁ := by rw [h₁, trenje]; field_simp
  exact ⟨e, h₂, by rw [← e]; exact h₂⟩

example := skatla_obrazec 0.3 50 15 100 30 (by norm_num) (by norm_num [trenje]) (by norm_num [trenje])

/-- Primer 3, 1. korak.
trditev: FIZ-OS-8/trenje-in-upor#skatla-1
besedilo: »Iz prve meritve dobimo koeficient, saj se podlaga in karton nista spremenila: $k_{tr} = \dfrac{15\,\mathrm{N}}{50\,\mathrm{N}} = 0{,}3$.« -/
theorem skatla_1 (k : ℝ) (meritev : 15 * N = trenje k (50 * N)) : k = 15 * N / (50 * N) ∧ 15 * N / (50 * N) = 0.3 := by
  norm_num [N, kg, km, h, trenje] at *
  linarith

example := skatla_1 0.3 (by norm_num [N, kg, km, h, trenje])

/-- Primer 3, 2. korak.
trditev: FIZ-OS-8/trenje-in-upor#skatla-2
besedilo: »$F_g = 3\,\mathrm{kg} \cdot 9{,}81\,\mathrm{N/kg} = 29{,}43\,\mathrm{N}$.« -/
theorem skatla_2 : 3 * kg * g₀ = 3 * kg * (9.81 * (N / kg)) ∧ 3 * kg * (9.81 * (N / kg)) = 29.43 * N := by
  norm_num [N, kg, km, h, g₀]

/-- Primer 3, 3. korak: teži se seštejeta.
trditev: FIZ-OS-8/trenje-in-upor#skatla-3
besedilo: »Nova pritisna sila: $F_{N2} = 50\,\mathrm{N} + 29{,}43\,\mathrm{N} = 79{,}43\,\mathrm{N}$.« -/
theorem skatla_3 (P Fn : ℝ) (mir : P - 50 * N - 3 * kg * g₀ = 0) (vzajemno : Fn = P) :
    Fn = 50 * N + 29.43 * N ∧ 50 * N + 29.43 * N = 79.43 * N := by
  norm_num [N, kg, km, h, g₀] at *
  linarith

example := skatla_3 79.43 79.43 (by norm_num [N, kg, km, h, g₀]) rfl

/-- Primer 3, 4. korak (natančno 23,829 N).
trditev: FIZ-OS-8/trenje-in-upor#skatla-4
besedilo: »$F_{tr2} = 0{,}3 \cdot 79{,}43\,\mathrm{N} \approx 23{,}8\,\mathrm{N}$.« -/
theorem skatla_4 : trenje 0.3 (79.43 * N) = 0.3 * (79.43 * N) ∧ |0.3 * (79.43 * N) - 23.8 * N| < 0.05 * N := by
  norm_num [N, kg, km, h, trenje, abs_lt]

/-- Primer 3, odgovor iz obeh meritev; trenje se poveča.
trditev: FIZ-OS-8/trenje-in-upor#skatla-5
besedilo: »Odgovor: sila trenja naraste na približno $23{,}8\,\mathrm{N}$.« -/
theorem skatla_5 (k Ft₂ : ℝ) (meritev : 15 * N = trenje k (50 * N)) (h₂ : Ft₂ = trenje k (50 * N + 3 * kg * g₀)) :
    15 * N < Ft₂ ∧ |Ft₂ - 23.8 * N| < 0.05 * N := by
  have hk : k = 0.3 := (skatla_1 k meritev).1.trans (skatla_1 k meritev).2
  rw [h₂, hk]; norm_num [N, kg, km, h, trenje, g₀, abs_lt]

example := skatla_5 0.3 23.829 (by norm_num [N, kg, km, h, trenje]) (by norm_num [N, kg, km, h, trenje, g₀])

/-! ## Primer 4: mineralna voda -/

/-- Primer 4, obrazec: telo z maso M na vodoravnih tleh.
trditev: FIZ-OS-8/trenje-in-upor#voda-obrazec
besedilo: »$F_g = m \cdot g$, nato $F_{tr} = k_{tr} \cdot F_N$ z $F_N = F_g$« -/
theorem voda_obrazec (M g k P Fn Ftr : ℝ) (mir : P - M * g = 0) (vzajemno : Fn = P) (ht : Ftr = trenje k Fn) :
    Fn = M * g ∧ Ftr = k * Fn ∧ Ftr = k * (M * g) := by
  have e : Fn = M * g := pritisna_sila P _ Fn mir vzajemno
  exact ⟨e, ht, by rw [← e]; exact ht⟩

example := voda_obrazec 9 10 0.25 90 90 22.5 (by norm_num) rfl (by norm_num [trenje])

/-- Primer 4, 1. korak.
trditev: FIZ-OS-8/trenje-in-upor#voda-1
besedilo: »Najprej teža, ker je dana masa: $F_g = 9\,\mathrm{kg} \cdot 9{,}81\,\mathrm{N/kg} = 88{,}29\,\mathrm{N}$.« -/
theorem voda_1 : 9 * kg * g₀ = 9 * kg * (9.81 * (N / kg)) ∧ 9 * kg * (9.81 * (N / kg)) = 88.29 * N := by
  norm_num [N, kg, km, h, g₀]

/-- Primer 4, 2. korak.
trditev: FIZ-OS-8/trenje-in-upor#voda-2
besedilo: »Tla so vodoravna, zato je $F_N = 88{,}29\,\mathrm{N}$.« -/
theorem voda_2 (P Fn : ℝ) (mir : P - 9 * kg * g₀ = 0) (vzajemno : Fn = P) : Fn = 88.29 * N := by
  norm_num [N, kg, km, h, g₀] at *
  linarith

example := voda_2 88.29 88.29 (by norm_num [N, kg, km, h, g₀]) rfl

/-- Primer 4, izid.
trditev: FIZ-OS-8/trenje-in-upor#voda-3
besedilo: »$F_{tr} \approx 22{,}1\,\mathrm{N}$ (natančno $22{,}0725\,\mathrm{N}$).« -/
theorem voda_3 : trenje 0.25 (9 * kg * g₀) = 22.0725 * N ∧ |trenje 0.25 (9 * kg * g₀) - 22.1 * N| < 0.05 * N := by
  norm_num [N, kg, km, h, trenje, g₀, abs_lt]

/-! ## Pogoste napake -/

/-- Napaka 1: teža Fn, razporejena na ploskev S₂ > S₁, pritiska na vsak del šibkeje; skupno trenje je v obeh primerih k·Fn.
trditev: FIZ-OS-8/trenje-in-upor#sirsa-ploskev
besedilo: »na večjo ploskev se ista teža razporedi na več mesta, zato vsak del pritiska šibkeje. Trenje je odvisno od pritisne sile in vrste ploskev, ne od ploščine stika« -/
theorem sirsa_ploskev (k Fn S₁ S₂ : ℝ) (hF : 0 < Fn) (h₁ : 0 < S₁) (h₂ : S₁ < S₂) :
    Fn / S₂ < Fn / S₁ ∧ trenje k (Fn / S₁) * S₁ = trenje k Fn ∧ trenje k (Fn / S₂) * S₂ = trenje k Fn := by
  have : 0 < S₂ := h₁.trans h₂
  refine ⟨div_lt_div_of_pos_left hF h₁ h₂, ?_, ?_⟩ <;> unfold trenje <;> field_simp

example := sirsa_ploskev 0.4 20 0.03 0.06 (by norm_num) (by norm_num) (by norm_num)

/-- Napaka 2: 0,25 · 9 = 2,25 ni sila trenja paketa z maso 9 kg.
trditev: FIZ-OS-8/trenje-in-upor#masa-teza
besedilo: »**Masa namesto teže.** Kdor v $F_{tr} = k_{tr} \cdot F_N$ vstavi $9\,\mathrm{kg}$, dobi $2{,}25$ in misli, da so to newtoni. Pritisna sila je sila v N. Maso najprej pomnoži z $g$.« -/
theorem masa_teza : (0.25 : ℝ) * 9 = 2.25 ∧ trenje 0.25 (9 * kg * g₀) ≠ 2.25 * N := by
  norm_num [N, kg, km, h, trenje, g₀]

/-- Napaka 3: zaboj miruje, zato je lepenje Fl enako potisni sili 5 N in ne 0,3 · 100 N = 30 N.
trditev: FIZ-OS-8/trenje-in-upor#lepenje
besedilo: »Takrat ga drži lepenje, ki je enako tvoji sili, $5\,\mathrm{N}$. Formula velja za drsenje.« -/
theorem lepenje (Fl : ℝ) (mir : 5 * N - Fl = 0) : Fl = 5 * N ∧ Fl ≠ trenje 0.3 (100 * N) := by
  norm_num [N, kg, km, h, trenje] at *
  constructor <;> linarith

example := lepenje 5 (by norm_num [N, kg, km, h])

/-! ## Povzetek -/

/-- Povzetek: na vodoravnih tleh je trenje k·F_g, sorazmerno s pritisno silo in enako pri vsaki stični ploskvi S > 0.
trditev: FIZ-OS-8/trenje-in-upor#povzetek-trenje
besedilo: »Sila trenja: $F_{tr} = k_{tr} \cdot F_N$. Odvisna je od pritisne sile (na vodoravnih tleh $F_N = F_g$) in od vrste ter hrapavosti ploskev, skoraj nič od ploščine stika.« -/
theorem povzetek_trenje (k P Fg Fn : ℝ) (mir : P - Fg = 0) (vzajemno : Fn = P) :
    trenje k Fn = k * Fn ∧ Fn = Fg ∧ ∀ S : ℝ, 0 < S → trenje k (Fn / S) * S = trenje k Fn := by
  refine ⟨rfl, pritisna_sila P Fg Fn mir vzajemno, fun S hS => ?_⟩
  unfold trenje; field_simp

example := (povzetek_trenje 0.4 20 20 20 (by norm_num) rfl).2.2 0.06 (by norm_num)

/-- Povzetek: upor pri dvakratni hitrosti in večji čelni ploskvi (c, S > 0, v > 0).
trditev: FIZ-OS-8/trenje-in-upor#povzetek-upor
besedilo: »Upor zraka ali vode raste s hitrostjo (pri dvakratni hitrosti približno štirikrat), s čelno ploskvijo in je odvisen od oblike« -/
theorem povzetek_upor (c S v : ℝ) (hc : 0 < c) (hS : 0 < S) (hv : 0 < v) :
    (∀ w, v < w → upor c S v < upor c S w) ∧ upor c S (2 * v) = 4 * upor c S v ∧
    (∀ S', S < S' → upor c S v < upor c S' v) ∧ ∀ c', c < c' → upor c S v < upor c' S v := by
  unfold upor
  refine ⟨fun w hw => ?_, by ring, fun S' h' => ?_, fun c' h' => ?_⟩
  · have : v ^ 2 < w ^ 2 := by nlinarith
    exact mul_lt_mul_of_pos_left this (by positivity)
  · exact mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left h' hc) (by positivity)
  · exact mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_right h' hS) (by positivity)

example := (povzetek_upor 0.5 0.4 5 (by norm_num) (by norm_num) (by norm_num)).1 10 (by norm_num)
example := (povzetek_upor 0.5 0.4 5 (by norm_num) (by norm_num) (by norm_num)).2.2.1 1 (by norm_num)
example := (povzetek_upor 0.5 0.4 5 (by norm_num) (by norm_num) (by norm_num)).2.2.2 1 (by norm_num)

/-- Povzetek: ravnovesje pri enakomernem gibanju.
trditev: FIZ-OS-8/trenje-in-upor#povzetek-ravnovesje
besedilo: »Pri enakomernem gibanju je vlečna sila v ravnovesju s trenjem in uporom.« -/
theorem povzetek_ravnovesje (F Ftr Fu : ℝ) : F - Ftr - Fu = 0 ↔ F = Ftr + Fu := by
  constructor <;> intro h <;> linarith

/-! ## Preveri se -/

/-- Kviz 2: čelne ploskve A < B < C pri isti hitrosti v ≠ 0 in enaki obliki.
trditev: FIZ-OS-8/trenje-in-upor#kviz-upor
besedilo: »Upor raste s čelno ploskvijo: sklonjen kolesar ima najmanjšo, vzravnan večjo, vzravnan s škatlo največjo.« -/
theorem kviz_upor (c SA SB SC v : ℝ) (hc : 0 < c) (hv : v ≠ 0) (h₁ : SA < SB) (h₂ : SB < SC) :
    upor c SA v < upor c SB v ∧ upor c SB v < upor c SC v :=
  ⟨(upor_ploskev c SA SB v hc hv).mp h₁, (upor_ploskev c SB SC v hc hv).mp h₂⟩

example := kviz_upor 0.5 0.4 0.6 0.9 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 3: na manjši ploskvi S₁ je pritisk na enoto večji, skupna sila (pritisk krat ploščina) enaka teži Fg.
trditev: FIZ-OS-8/trenje-in-upor#zaboj-pritisk
besedilo: »Na vsak kvadratni centimeter res pritiska močneje, a takih centimetrov je manj. Skupna pritisna sila je enaka.« -/
theorem zaboj_pritisk (Fg S₁ S₂ : ℝ) (hF : 0 < Fg) (h₁ : 0 < S₁) (h₂ : S₁ < S₂) :
    Fg / S₂ < Fg / S₁ ∧ Fg / S₁ * S₁ = Fg ∧ Fg / S₂ * S₂ = Fg := by
  have : 0 < S₂ := h₁.trans h₂
  exact ⟨div_lt_div_of_pos_left hF h₁ h₂, by field_simp, by field_simp⟩

example := zaboj_pritisk 100 0.03 0.06 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 3: ista pritisna sila in ista k dasta isto trenje, ne glede na stični ploskvi S₁, S₂.
trditev: FIZ-OS-8/trenje-in-upor#zaboj
besedilo: »Pritisna sila (teža) in vrsta ploskev se nista spremenili, zato je $F_{tr} = k_{tr} \cdot F_N$ enaka.« -/
theorem zaboj (k₁ k₂ Fn₁ Fn₂ S₁ S₂ : ℝ) (hk : k₁ = k₂) (hF : Fn₁ = Fn₂) (h₁ : S₁ ≠ 0) (h₂ : S₂ ≠ 0) :
    trenje k₁ Fn₁ = trenje k₂ Fn₂ ∧ trenje k₁ (Fn₁ / S₁) * S₁ = trenje k₂ (Fn₂ / S₂) * S₂ := by
  subst hk hF
  refine ⟨rfl, ?_⟩
  unfold trenje; field_simp

example := zaboj 0.4 0.4 20 20 0.03 0.06 rfl rfl (by norm_num) (by norm_num)

/-- Kviz 4: 150 : 0,2 = 750 ni sila trenja.
trditev: FIZ-OS-8/trenje-in-upor#skatla-150-1
besedilo: »To je $150 : 0{,}2$. Koeficient trenja pomnožiš s pritisno silo, ne deliš z njim.« -/
theorem skatla_150_1 : (150 : ℝ) / 0.2 = 750 ∧ trenje 0.2 (150 * N) ≠ 750 * N := by norm_num [N, kg, km, h, trenje]

/-- Kviz 4: trenje je petina teže, ne cela teža.
trditev: FIZ-OS-8/trenje-in-upor#skatla-150-2
besedilo: »To je cela teža. Trenje je le del pritisne sile, kolikor pove koeficient.« -/
theorem skatla_150_2 : trenje 0.2 (150 * N) / (150 * N) = 0.2 ∧ trenje 0.2 (150 * N) < 150 * N := by
  norm_num [N, kg, km, h, trenje]

/-- Kviz 4, izid.
trditev: FIZ-OS-8/trenje-in-upor#skatla-150-3
besedilo: »$F_{tr} = k_{tr} \cdot F_N = 0{,}2 \cdot 150\,\mathrm{N} = 30\,\mathrm{N}$.« -/
theorem skatla_150_3 (P Fn : ℝ) (mir : P - 150 * N = 0) (vzajemno : Fn = P) :
    trenje 0.2 Fn = 0.2 * (150 * N) ∧ 0.2 * (150 * N) = 30 * N := by
  rw [pritisna_sila P _ Fn mir vzajemno]; norm_num [N, kg, km, h, trenje]

example := skatla_150_3 150 150 (by norm_num [N, kg, km, h]) rfl

/-- Kviz 5: 0,3 · 20 = 6 (masa namesto teže) ni sila trenja.
trditev: FIZ-OS-8/trenje-in-upor#zaboj-20-1
besedilo: »Vstavil si maso v kilogramih. Pritisna sila je teža: najprej $m \cdot g$.« -/
theorem zaboj_20_1 : (0.3 : ℝ) * 20 = 6 ∧ trenje 0.3 (20 * kg * g₀) ≠ 6 * N := by norm_num [N, kg, km, h, trenje, g₀]

/-- Kviz 5: 196,2 N je teža, trenje je 0,3 te sile.
trditev: FIZ-OS-8/trenje-in-upor#zaboj-20-2
besedilo: »To je teža zaboja, pritisna sila. Pomnožiti jo moraš še s koeficientom trenja.« -/
theorem zaboj_20_2 : 20 * kg * g₀ = 196.2 * N ∧ trenje 0.3 (20 * kg * g₀) = 0.3 * (196.2 * N) ∧
    trenje 0.3 (20 * kg * g₀) ≠ 196.2 * N := by norm_num [N, kg, km, h, trenje, g₀]

/-- Kviz 5, izid (natančno 58,86 N).
trditev: FIZ-OS-8/trenje-in-upor#zaboj-20-3
besedilo: »$F_N = F_g = 20\,\mathrm{kg} \cdot 9{,}81\,\mathrm{N/kg} = 196{,}2\,\mathrm{N}$, nato $F_{tr} = 0{,}3 \cdot 196{,}2\,\mathrm{N} \approx 58{,}9\,\mathrm{N}$.« -/
theorem zaboj_20_3 (P Fn : ℝ) (mir : P - 20 * kg * g₀ = 0) (vzajemno : Fn = P) :
    Fn = 20 * kg * g₀ ∧ 20 * kg * g₀ = 20 * kg * (9.81 * (N / kg)) ∧ 20 * kg * (9.81 * (N / kg)) = 196.2 * N ∧
    trenje 0.3 Fn = 0.3 * (196.2 * N) ∧ |0.3 * (196.2 * N) - 58.9 * N| < 0.05 * N := by
  have e := pritisna_sila P _ Fn mir vzajemno
  refine ⟨e, ?_⟩
  rw [e]; norm_num [N, kg, km, h, trenje, g₀, abs_lt]

example := zaboj_20_3 196.2 196.2 (by norm_num [N, kg, km, h, g₀]) rfl

end Evklid.Lekcije.FIZ_OS_8.TrenjeInUpor
