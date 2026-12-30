/-
vir: content/lessons/KEM-SS-3/izomerija.md
sha256: 4651b135fd2246ebd36699723da0005c1cb594d7da100a016aaf944d189d9e26
Model: spojina je seznam skupin (atom ogljika ali kisika z vodiki, ki jih nosi), molekulska formula je vsota atomov. Dve spojini imata gotovo različno zgradbo, če nimata istih skupin (seznama
nista preureditvi drug drugega; pri nerazvejanih so skupine zapisane po vrsti v verigi); obratno ne velja in ni trditev. Dvojna vez nosi na vsakem ogljiku po dve skupini; ravninski molekuli sta isti, če se prekrijeta z obratom cele molekule
(vrtenja okoli dvojne vezi ni, to je predpostavka lekcije); trans oblika ima na enem ogljiku skupini zamenjani. Kiralno središče: razporeditev štirih skupin, ki se s svojo zrcalno sliko
ne prekrije z nobenim zasukom (soda permutacija mest). Skupina alkil z n ogljiki je zapisana s številom n, H je 0. Molske mase: C 12, H 1.
Ni v Leanu: vrelišča kot meritve in njihova razlaga z disperzijskimi silami, število verižnih izomerov (tri za C₅H₁₂, 5, 9, 18, 35, 75; propan eden) in štirje alkeni C₄H₈ (popoln popis zgradb ni
izpeljan), konformacije, oznaki E in Z, delovanje v telesu, vesoljski podatki, prisotnost aminokislin v meteoritu, analogije, simulacija, risbe in vprašanja.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_3.Izomerija

/-! ## Model -/

/-- Skupina v racionalni formuli: število atomov C, H in O. -/
abbrev Sk := ℕ × ℕ × ℕ

/-- Skupina CH₃. -/
def CH3 : Sk := (1, 3, 0)
/-- Skupina CH₂. -/
def CH2 : Sk := (1, 2, 0)
/-- Skupina CH. -/
def CH : Sk := (1, 1, 0)
/-- Ogljik brez vodika. -/
def C : Sk := (1, 0, 0)
/-- Skupina OH. -/
def OH : Sk := (0, 1, 1)
/-- Kisik med dvema skupinama. -/
def O : Sk := (0, 0, 1)

/-- Molekulska formula (C, H, O) spojine iz danih skupin. -/
def formula (s : List Sk) : ℕ × ℕ × ℕ := ((s.map fun x => x.1).sum, (s.map fun x => x.2.1).sum, (s.map fun x => x.2.2).sum)

/-- Enaka formula in gotovo različna zgradba (različne skupine). -/
def Izomera (s t : List Sk) : Prop := formula s = formula t ∧ ¬ s.Perm t

instance (s t : List Sk) : Decidable (Izomera s t) := inferInstanceAs (Decidable (_ ∧ _))

/-- Butan. -/
def butan : List Sk := [CH3, CH2, CH2, CH3]
/-- 2-metilpropan. -/
def metilpropan : List Sk := [CH3, CH, CH3, CH3]
/-- But-1-en. -/
def but1en : List Sk := [CH2, CH, CH2, CH3]
/-- But-2-en. -/
def but2en : List Sk := [CH3, CH, CH, CH3]
/-- Pentan. -/
def pentan : List Sk := [CH3, CH2, CH2, CH2, CH3]
/-- 2-metilbutan. -/
def metilbutan : List Sk := [CH3, CH, CH2, CH3, CH3]
/-- 2,2-dimetilpropan. -/
def dimetilpropan : List Sk := [CH3, C, CH3, CH3, CH3]

/-- Zrcalna slika tetraedričnega središča: zamenjani sta dve skupini. -/
def zrcalna {α : Type} (f : Fin 4 → α) : Fin 4 → α := f ∘ Equiv.swap 0 1

/-- Razporeditvi štirih skupin okoli ogljika sta isti molekuli, če se prekrijeta z zasukom (sodo permutacijo mest). -/
def Prekrivni {α : Type} (f g : Fin 4 → α) : Prop := ∃ s : Equiv.Perm (Fin 4), Equiv.Perm.sign s = 1 ∧ g = f ∘ s

/-- Središče je kiralno, če se s svojo zrcalno sliko ne prekriva. -/
def Kiralen {α : Type} (f : Fin 4 → α) : Prop := ¬ Prekrivni f (zrcalna f)

/-- Središče je kiralno natanko tedaj, ko so vse štiri skupine različne.
pomozno -/
theorem kiralen_iff {α : Type} (f : Fin 4 → α) : Kiralen f ↔ Function.Injective f := by
  constructor
  · intro h i j hij
    by_contra hne
    apply h
    refine ⟨Equiv.swap i j * Equiv.swap 0 1, ?_, ?_⟩
    · rw [Equiv.Perm.sign_mul, Equiv.Perm.sign_swap hne, Equiv.Perm.sign_swap (by decide)]; rfl
    · funext k
      have q : ∀ m, f (Equiv.swap i j m) = f m := by
        intro m
        rcases eq_or_ne m i with rfl | hi
        · rw [Equiv.swap_apply_left, hij]
        · rcases eq_or_ne m j with rfl | hj
          · rw [Equiv.swap_apply_right, hij]
          · rw [Equiv.swap_apply_of_ne_of_ne hi hj]
      simp [zrcalna, q]
  · rintro hf ⟨s, hs, e⟩
    have k : Equiv.swap (0 : Fin 4) 1 = s := by
      ext m
      exact congrArg _ (hf (congrFun e m))
    rw [← k, Equiv.Perm.sign_swap (by decide)] at hs
    exact absurd hs (by decide)

/-- Skupine ob dvojni vezi: ((a, b), (c, d)), a in c sta na isti strani, b in d na drugi. -/
abbrev Dvojna (α : Type) := (α × α) × (α × α)

/-- Ista molekula po obratu cele ravninske molekule: brez obrata, zrcaljenje strani, zamenjava koncev, oboje. -/
def Ista {α : Type} (x y : Dvojna α) : Prop :=
  y = x ∨ y = ((x.1.2, x.1.1), (x.2.2, x.2.1)) ∨ y = (x.2, x.1) ∨ y = ((x.2.2, x.2.1), (x.1.2, x.1.1))

/-- Cis in trans obliki obstajata kot različni spojini: z zamenjavo skupin na enem ogljiku nastane druga molekula. -/
def CisTrans {α : Type} (a b c d : α) : Prop := ¬ Ista ((a, b), (c, d)) ((a, b), (d, c))

/-- Cis/trans obstaja natanko tedaj, ko vsak ogljik dvojne vezi nosi dve različni skupini.
pomozno -/
theorem cisTrans_iff {α : Type} (a b c d : α) : CisTrans a b c d ↔ a ≠ b ∧ c ≠ d := by
  unfold CisTrans Ista
  simp only [Prod.mk.injEq]
  constructor
  · intro h
    refine ⟨fun e => h ?_, fun e => h ?_⟩
    · subst e; right; left; simp
    · subst e; left; simp
  · rintro ⟨h1, h2⟩ (⟨-, h, -⟩ | ⟨⟨h, -⟩, -⟩ | ⟨⟨h3, h4⟩, h5, h6⟩ | ⟨⟨h3, h4⟩, h5, h6⟩)
    · exact h2 h.symm
    · exact h1 h
    · exact h1 (h3.trans h6)
    · exact h1 (h3.trans h5)

/-! ## Razlaga -/

/-- Kode iz štirih različnih števk so permutacije: 24.
trditev: KEM-SS-3/izomerija#kode
besedilo: »$4 \cdot 3 \cdot 2 \cdot 1 = 24$« -/
theorem kode : 4 * 3 * 2 * 1 = 24 ∧ Fintype.card (Equiv.Perm (Fin 4)) = 24 := by
  refine ⟨by norm_num, ?_⟩
  rw [Fintype.card_perm, Fintype.card_fin]; rfl

/-- Butan in 2-metilpropan: ista formula C₄H₁₀, različna zgradba.
trditev: KEM-SS-3/izomerija#butan-izomera
besedilo: »Butan in 2-metilpropan sta izomera: oba sta $\mathrm{C_4H_{10}}$, atomi pa so povezani drugače.« -/
theorem butan_izomera : Izomera butan metilpropan ∧ formula butan = (4, 10, 0) := by decide

/-- Butan C₄H₁₀ in but-1-en C₄H₈ nimata iste formule.
trditev: KEM-SS-3/izomerija#butan-buten
besedilo: »*(Ne: butan je $\mathrm{C_4H_{10}}$, but-1-en pa $\mathrm{C_4H_8}$.)*« -/
theorem butan_buten : formula butan = (4, 10, 0) ∧ formula but1en = (4, 8, 0) ∧ ¬ Izomera butan but1en := by decide

/-- Pentan in 2-metilbutan.
trditev: KEM-SS-3/izomerija#pentan-metilbutan
besedilo: »*(Da: oba sta $\mathrm{C_5H_{12}}$, skelet je drugačen.)*« -/
theorem pentan_metilbutan : Izomera pentan metilbutan ∧ formula pentan = (5, 12, 0) ∧ formula metilbutan = (5, 12, 0) := by decide

/-- But-1-en in but-2-en: oba C₄H₈ s štirimi ogljiki v verigi, različna zgradba.
trditev: KEM-SS-3/izomerija#polozajna
besedilo: »Primer sta but-1-en $\mathrm{CH_2{=}CH{-}CH_2{-}CH_3}$ in but-2-en $\mathrm{CH_3{-}CH{=}CH{-}CH_3}$. Oba sta $\mathrm{C_4H_8}$, oba imata ravno verigo štirih C, le dvojna vez je premaknjena.« -/
theorem polozajna : formula but1en = (4, 8, 0) ∧ formula but2en = (4, 8, 0) ∧ but1en.length = 4 ∧ but2en.length = 4 ∧ Izomera but1en but2en := by decide

/-- But-1-in in but-2-in.
trditev: KEM-SS-3/izomerija#butin
besedilo: »*(Da: oba sta $\mathrm{C_4H_6}$ z ravno verigo štirih C, trojna vez je na drugem mestu.)*« -/
theorem butin : Izomera [CH, C, CH2, CH3] [CH3, C, C, CH3] ∧ formula [CH, C, CH2, CH3] = (4, 6, 0) ∧ formula [CH3, C, C, CH3] = (4, 6, 0) := by decide

/-- Propen in ciklopropan (C₃H₆), etanol in dimetil eter (C₂H₆O).
trditev: KEM-SS-3/izomerija#funkcionalna
besedilo: »Formula $\mathrm{C_3H_6}$ je lahko propen (alken z dvojno vezjo) ali ciklopropan (cikloalkan, obroč iz treh C). Formula $\mathrm{C_2H_6O}$ iz Orionove meglice je lahko etanol $\mathrm{CH_3{-}CH_2{-}OH}$ ali dimetil eter $\mathrm{CH_3{-}O{-}CH_3}$« -/
theorem funkcionalna : Izomera [CH2, CH, CH3] [CH2, CH2, CH2] ∧ formula [CH2, CH, CH3] = (3, 6, 0) ∧
    Izomera [CH3, CH2, OH] [CH3, O, CH3] ∧ formula [CH3, CH2, OH] = (2, 6, 1) := by decide

/-- Cikloheksan in heks-1-en.
trditev: KEM-SS-3/izomerija#heksen
besedilo: »*(Da, funkcionalna: oba sta $\mathrm{C_6H_{12}}$.)*« -/
theorem heksen : Izomera [CH2, CH2, CH2, CH2, CH2, CH2] [CH2, CH, CH2, CH2, CH2, CH3] ∧ formula [CH2, CH, CH2, CH2, CH2, CH3] = (6, 12, 0) := by decide

/-- Pogoj za cis/trans; but-1-en ga ne izpolni (C1 nosi H in H). Alkil z n ogljiki je n, H je 0.
trditev: KEM-SS-3/izomerija#pogoj-cis-trans
besedilo: »Pogoj: vsak od obeh ogljikov dvojne vezi mora nositi **dve različni** skupini. But-1-en cis/trans izomerov nima, ker ima C1 dva atoma H.« -/
theorem pogoj_cis_trans : (∀ a b c d : ℕ, CisTrans a b c d ↔ a ≠ b ∧ c ≠ d) ∧ ¬ CisTrans 0 0 0 2 :=
  ⟨cisTrans_iff, by rw [cisTrans_iff]; decide⟩

/-- But-2-en ima cis in trans obliko (na vsakem ogljiku H in CH₃).
trditev: KEM-SS-3/izomerija#buten-dve-obliki
besedilo: »Zato ima but-2-en dve obliki:« -/
theorem buten_dve_obliki : CisTrans 1 0 1 0 := by rw [cisTrans_iff]; decide

/-- 2-metilbut-2-en: C2 nosi dva metila; zamenjava da isto molekulo.
trditev: KEM-SS-3/izomerija#metilbuten
besedilo: »Nima. Ogljik C2 nosi dve enaki skupini $\mathrm{CH_3}$. Če zamenjaš njuni legi, dobiš isto molekulo, zato ni dveh različnih oblik.« -/
theorem metilbuten : ¬ CisTrans 1 1 0 1 ∧ ∀ a c d : ℕ, Ista ((a, a), (c, d)) ((a, a), (d, c)) := by
  refine ⟨by rw [cisTrans_iff]; decide, fun a c d => ?_⟩
  by_contra h; exact ((cisTrans_iff a a c d).1 h).1 rfl

/-- Propen: C1 nosi dva H.
trditev: KEM-SS-3/izomerija#propen
besedilo: »*(Ne: C1 nosi dva H.)*« -/
theorem propen : ¬ CisTrans 0 0 0 1 := by rw [cisTrans_iff]; decide

/-- Ogljik s štirimi različnimi skupinami (in samo tak) se ne prekrije s svojo zrcalno sliko.
trditev: KEM-SS-3/izomerija#kiralni
besedilo: »Enako velja za ogljik, ki je vezan na **štiri različne** skupine. Tak ogljik je **kiralni** (asimetrični) atom C« -/
theorem kiralni {α : Type} (f : Fin 4 → α) : ¬ Prekrivni f (zrcalna f) ↔ Function.Injective f := kiralen_iff f

/-- C2 v butanu nosi dva H (H, H, metil, etil).
trditev: KEM-SS-3/izomerija#butan-c2
besedilo: »*(Ne: nosi dva atoma H.)*« -/
theorem butan_c2 : ¬ Kiralen (![0, 0, 1, 2] : Fin 4 → ℕ) := by rw [kiralen_iff]; decide

/-! ## Rešeni primeri -/

/-- Alkan z n ogljiki: dva končna CH₃ in n − 2 vmesnih CH₂ (n ≥ 2) dajo 2n + 2 vodikov.
trditev: KEM-SS-3/izomerija#alkan-formula
besedilo: »alkan $\mathrm{C}_n\mathrm{H}_{2n+2}$« -/
theorem alkan_formula (k : ℕ) : formula (CH3 :: CH3 :: List.replicate k CH2) = (k + 2, 2 * (k + 2) + 2, 0) := by
  simp [formula, CH3, CH2, List.map_replicate, List.sum_replicate]; omega

/-- Pentan: 5 C in 12 H.
trditev: KEM-SS-3/izomerija#p1-pentan
besedilo: »Pentan ima 5 atomov C in $2 \cdot 5 + 2 = 12$ atomov H: $\mathrm{C_5H_{12}}$.« -/
theorem p1_pentan : 2 * 5 + 2 = 12 ∧ formula pentan = (5, 12, 0) := by decide

/-- 2,2-dimetilpropan: 3 C v verigi in 2 v metilih.
trditev: KEM-SS-3/izomerija#p1-ogljiki
besedilo: »2,2-dimetilpropan: glavna veriga ima 3 C, dva metila dodata 2 C, skupaj $3 + 2 = 5$ C.« -/
theorem p1_ogljiki : 3 + 2 = 5 ∧ (formula dimetilpropan).1 = (formula [CH3, C, CH3]).1 + (formula [CH3, CH3]).1 ∧ (formula dimetilpropan).1 = 5 := by decide

/-- Vodiki so v štirih skupinah CH₃.
trditev: KEM-SS-3/izomerija#p1-vodiki
besedilo: »Vodiki so le v štirih skupinah $\mathrm{CH_3}$ (srednji C jih nima): $4 \cdot 3 = 12$. Formula je $\mathrm{C_5H_{12}}$.« -/
theorem p1_vodiki : dimetilpropan.count CH3 = 4 ∧ C.2.1 = 0 ∧ 4 * 3 = 12 ∧ formula dimetilpropan = (5, 12, 0) := by decide

/-- Enaka formula, različna zgradba.
trditev: KEM-SS-3/izomerija#p1-izomera
besedilo: »Formuli sta enaki, zgradba pa ne« -/
theorem p1_izomera : Izomera pentan dimetilpropan := by decide

/-- Splošni pogoj za cis/trans.
trditev: KEM-SS-3/izomerija#p2-pravilo
besedilo: »Cis/trans obstaja, če vsak ogljik dvojne vezi nosi dve različni skupini.« -/
theorem p2_pravilo {α : Type} (a b c d : α) : CisTrans a b c d ↔ a ≠ b ∧ c ≠ d := cisTrans_iff a b c d

/-- Pent-1-en: C1 nosi H in H.
trditev: KEM-SS-3/izomerija#p2-pent1en
besedilo: »Pent-1-en: C1 nosi H in H. Skupini sta enaki, zato cis/trans ni.« -/
theorem p2_pent1en : ¬ CisTrans 0 0 0 3 := by rw [cisTrans_iff]; decide

/-- Pent-2-en: H in CH₃ na C2, H in C₂H₅ na C3.
trditev: KEM-SS-3/izomerija#p2-pent2en
besedilo: »Pent-2-en: C2 nosi H in $\mathrm{CH_3}$, C3 nosi H in $\mathrm{C_2H_5}$. Na obeh ogljikih sta skupini različni, zato cis/trans obstaja.« -/
theorem p2_pent2en : (0 : ℕ) ≠ 1 ∧ (0 : ℕ) ≠ 2 ∧ CisTrans 0 1 0 2 := by rw [cisTrans_iff]; decide

/-- 2-metilbut-2-en: en ogljik z enakima skupinama zadošča, da cis/trans ni.
trditev: KEM-SS-3/izomerija#p2-metilbuten
besedilo: »2-metilbut-2-en: C2 nosi dva metila. Že en ogljik z enakima skupinama zadošča, da cis/trans ni.« -/
theorem p2_metilbuten : ¬ CisTrans 1 1 0 1 ∧ ∀ a c d : ℕ, ¬ CisTrans a a c d :=
  ⟨by rw [cisTrans_iff]; decide, fun a c d h => ((cisTrans_iff a a c d).1 h).1 rfl⟩

/-- Od treh spojin ima cis in trans obliko samo pent-2-en.
trditev: KEM-SS-3/izomerija#p2-odgovor
besedilo: »cis in trans izomer ima samo pent-2-en.« -/
theorem p2_odgovor : ¬ CisTrans 0 0 0 3 ∧ CisTrans 0 1 0 2 ∧ ¬ CisTrans 1 1 0 1 := ⟨p2_pent1en, p2_pent2en.2.2, p2_metilbuten.1⟩

/-- Molska masa alkana (C 12, H 1).
trditev: KEM-SS-3/izomerija#p3-formula
besedilo: »$M(\mathrm{C}_n\mathrm{H}_{2n+2}) = 12n + (2n + 2) = 14n + 2$« -/
theorem p3_formula (n : ℕ) : 12 * n + 1 * (2 * n + 2) = 12 * n + (2 * n + 2) ∧ 12 * n + (2 * n + 2) = 14 * n + 2 := by omega

/-- Enačba 14n + 2 = 72 ima edino rešitev 5.
trditev: KEM-SS-3/izomerija#p3-enacba
besedilo: »Nastavimo enačbo $14n + 2 = 72$, torej $14n = 70$ in $n = 5$.« -/
theorem p3_enacba (n : ℕ) : (14 * n + 2 = 72 ↔ 14 * n = 70) ∧ (14 * n + 2 = 72 ↔ n = 5) := by omega

/-- Formula C₅H₁₂ in preizkus mase.
trditev: KEM-SS-3/izomerija#p3-preizkus
besedilo: »Formula je $\mathrm{C_5H_{12}}$. Preverimo: $5 \cdot 12 + 12 \cdot 1 = 72$.« -/
theorem p3_preizkus (n : ℕ) (h : 12 * n + (2 * n + 2) = 72) : n = 5 ∧ 2 * n + 2 = 12 ∧ 5 * 12 + 12 * 1 = 72 := by omega

example := p3_preizkus 5 (by norm_num)

/-- Vse tri zgradbe imajo formulo C₅H₁₂ in so paroma različne.
trditev: KEM-SS-3/izomerija#p3-trije
besedilo: »pentan, 2-metilbutan in 2,2-dimetilpropan.« -/
theorem p3_trije : formula pentan = (5, 12, 0) ∧ formula metilbutan = (5, 12, 0) ∧ formula dimetilpropan = (5, 12, 0) ∧
    ¬ pentan.Perm metilbutan ∧ ¬ pentan.Perm dimetilpropan ∧ ¬ metilbutan.Perm dimetilpropan := by decide

/-- Vrelišča iz preglednice (36, 28, 10 °C): najnižje ima 2,2-dimetilpropan.
trditev: KEM-SS-3/izomerija#p3-vrelisce
besedilo: »najnižje vrelišče ima 2,2-dimetilpropan.« -/
theorem p3_vrelisce : ∀ i : Fin 3, (![36, 28, 10] : Fin 3 → ℤ) 2 ≤ (![36, 28, 10] : Fin 3 → ℤ) i := by decide

/-- Ogljik z dvema enakima H ni kiralen.
trditev: KEM-SS-3/izomerija#p4-dva-vodika
besedilo: »Ogljiki $\mathrm{CH_3}$ in $\mathrm{CH_2}$ nosijo vsaj dva enaka atoma H, zato ne morejo biti kiralni.« -/
theorem p4_dva_vodika {α : Type} (H x y : α) : ¬ Kiralen ![H, H, x, y] := by
  rw [kiralen_iff]; intro h
  exact absurd (h (show (![H, H, x, y] : Fin 4 → α) 0 = ![H, H, x, y] 1 from rfl)) (by decide)

/-- C3 v 3-metilheksanu nosi H, metil, etil, propil in je kiralen; v 3-metilpentanu nosi dva etila in ni.
trditev: KEM-SS-3/izomerija#p4-resitev
besedilo: »H, $-\mathrm{CH_3}$ (metil), $-\mathrm{CH_2CH_3}$ (etil) in $-\mathrm{CH_2CH_2CH_3}$ (propil). Vse štiri so različne, zato je C3 kiralen in 3-metilheksan ima dva enantiomera. Pri 3-metilpentanu pa C3 nosi dva etila, zato ni kiralen.« -/
theorem p4_resitev : Kiralen (![0, 1, 2, 3] : Fin 4 → ℕ) ∧ ¬ Kiralen (![0, 1, 2, 2] : Fin 4 → ℕ) := by
  constructor <;> rw [kiralen_iff] <;> decide

/-! ## Pogoste napake in povzetek -/

/-- Formuli butana in butena sta različni.
trditev: KEM-SS-3/izomerija#napaka-ime
besedilo: »Butan in buten imata različni formuli ($\mathrm{C_4H_{10}}$ in $\mathrm{C_4H_8}$), zato nista izomera« -/
theorem napaka_ime : formula butan = (4, 10, 0) ∧ formula but1en = (4, 8, 0) ∧ formula but2en = (4, 8, 0) ∧ ¬ Izomera butan but1en ∧ ¬ Izomera butan but2en := by decide

/-- But-1-en in 2-metilbut-2-en nimata druge oblike; preveriti je treba oba ogljika.
trditev: KEM-SS-3/izomerija#napaka-dvojna
besedilo: »Pri but-1-enu ali 2-metilbut-2-enu en ogljik dvojne vezi nosi dve enaki skupini, zato druge oblike ni. Preveri oba ogljika.« -/
theorem napaka_dvojna : ¬ CisTrans 0 0 0 2 ∧ ¬ CisTrans 1 1 0 1 ∧ ∀ a b c d : ℕ, CisTrans a b c d ↔ a ≠ b ∧ c ≠ d :=
  ⟨pogoj_cis_trans.2, p2_metilbuten.1, cisTrans_iff⟩

/-- Etil in propil sta različni skupini (2 in 3 ogljiki), čeprav se obe začneta s CH₂.
trditev: KEM-SS-3/izomerija#napaka-prvi-atom
besedilo: »V 3-metilheksanu sta ob C3 dve skupini $\mathrm{CH_2}$, a eno nadaljuje en ogljik (etil), drugo dva (propil). Primerjaj cele skupine, ne le sosednji atom.« -/
theorem napaka_prvi_atom : [CH2, CH3].head? = [CH2, CH2, CH3].head? ∧ [CH2, CH3] ≠ [CH2, CH2, CH3] ∧ formula [CH2, CH3] ≠ formula [CH2, CH2, CH3] := by decide

/-- Pogoj za cis/trans v povzetku.
trditev: KEM-SS-3/izomerija#povzetek-cis
besedilo: »vsak ogljik dvojne vezi mora nositi dve različni skupini.« -/
theorem povzetek_cis {α : Type} (a b c d : α) (h : CisTrans a b c d) : a ≠ b ∧ c ≠ d := (cisTrans_iff a b c d).1 h

example := povzetek_cis 0 1 0 2 p2_pent2en.2.2

/-- Štiri različne skupine: molekula in zrcalna slika sta različni, dvakrat zrcaljena je spet prva.
trditev: KEM-SS-3/izomerija#povzetek-kiralni
besedilo: »Kiralni C nosi štiri različne skupine; molekula z njim ima dva enantiomera, ki sta si zrcalni sliki.« -/
theorem povzetek_kiralni {α : Type} (f : Fin 4 → α) : (¬ Prekrivni f (zrcalna f) ↔ Function.Injective f) ∧ zrcalna (zrcalna f) = f := by
  refine ⟨kiralen_iff f, ?_⟩
  funext i; simp [zrcalna]

/-- Zmes deležev x in 1 − x enantiomerov z zasukoma α in −α ne zasuče svetlobe natanko pri razmerju 1 : 1.
trditev: KEM-SS-3/izomerija#racemat
besedilo: »Zmes obeh v razmerju $1 : 1$ se imenuje **racemat** in svetlobe ne zasuče.« -/
theorem racemat (x a : ℝ) (ha : a ≠ 0) : x * a + (1 - x) * (-a) = 0 ↔ x = 1 / 2 := by
  constructor
  · intro h
    have : a * (2 * x - 1) = 0 := by linarith
    rcases mul_eq_zero.1 this with k | k
    · exact absurd k ha
    · linarith
  · rintro rfl; ring

example := racemat (1 / 2) 1 one_ne_zero

/-! ## Preveri se -/

/-- Butan in but-1-en nista izomera.
trditev: KEM-SS-3/izomerija#k1-formuli
besedilo: »Formuli sta različni ($\mathrm{C_4H_{10}}$ in $\mathrm{C_4H_8}$), zato sploh nista izomera.« -/
theorem k1_formuli : formula butan = (4, 10, 0) ∧ formula but1en = (4, 8, 0) ∧ ¬ Izomera butan but1en := by decide

/-- But-1-en in but-2-en.
trditev: KEM-SS-3/izomerija#k1-razlaga
besedilo: »Oba sta $\mathrm{C_4H_8}$ z enako ravno verigo, dvojna vez pa je na drugem mestu. To je položajna izomerija.« -/
theorem k1_razlaga : formula but1en = (4, 8, 0) ∧ formula but2en = (4, 8, 0) ∧ Izomera but1en but2en := by decide

/-- 52 = 35 + 17, kjer je 17 zadnja razlika (35 − 18); razlike 2, 4, 9, 17 se večajo.
trditev: KEM-SS-3/izomerija#k2-razlika
besedilo: »To je $35 + 17$, kot da bi se število povečalo za enako kot v zadnjem koraku. Pri teh številkah pa se razlike tudi same večajo.« -/
theorem k2_razlika : 35 + 17 = 52 ∧ 35 - 18 = 17 ∧ [5 - 3, 9 - 5, 18 - 9, 35 - 18] = [2, 4, 9, 17] ∧ [5 - 3, 9 - 5, 18 - 9, 35 - 18].Pairwise (· < ·) := by decide

/-- Ocena 35 · 2 = 70; zadnja dva količnika (18/9 in 35/18) sta blizu 2.
trditev: KEM-SS-3/izomerija#k2-razlaga
besedilo: »Vsak nov ogljik število izomerov približno podvoji: $35 \cdot 2 = 70$« -/
theorem k2_razlaga : 35 * 2 = 70 ∧ (18 / 9 : ℚ) = 2 ∧ |(35 / 18 : ℚ) - 2| < 0.1 ∧ (9 / 5 : ℚ) = 1.8 := by
  refine ⟨by norm_num, by norm_num, by rw [abs_lt]; norm_num, by norm_num⟩

/-- Pent-1-en: C1 nosi dva H.
trditev: KEM-SS-3/izomerija#k4-pent1en
besedilo: »Pri pent-1-enu nosi C1 dva atoma H. Že en ogljik z dvema enakima skupinama zadošča, da cis/trans ni.« -/
theorem k4_pent1en : ¬ CisTrans 0 0 0 3 ∧ ∀ a c d : ℕ, ¬ CisTrans a a c d := ⟨p2_pent1en, p2_metilbuten.2⟩

/-- Zamenjava enakih skupin da isto molekulo.
trditev: KEM-SS-3/izomerija#k4-metilbuten
besedilo: »C2 nosi dve skupini $\mathrm{CH_3}$. Če ju zamenjaš, dobiš isto molekulo.« -/
theorem k4_metilbuten : Ista ((1, 1), (0, 1)) ((1, 1), ((1 : ℕ), (0 : ℕ))) := metilbuten.2 1 0 1

/-- Pent-2-en izpolni pogoj na obeh ogljikih.
trditev: KEM-SS-3/izomerija#k4-razlaga
besedilo: »V pent-2-enu C2 nosi H in $\mathrm{CH_3}$, C3 pa H in $\mathrm{C_2H_5}$. Na obeh ogljikih sta skupini različni.« -/
theorem k4_razlaga : (0 : ℕ) ≠ 1 ∧ (0 : ℕ) ≠ 2 ∧ CisTrans 0 1 0 2 := p2_pent2en

/-- Skupine na srednjem ogljiku alanina. -/
inductive Alanin | H | CH3 | NH2 | COOH
  deriving DecidableEq

/-- Srednji ogljik alanina nosi štiri različne skupine in je kiralen.
trditev: KEM-SS-3/izomerija#k5-razlaga
besedilo: »Srednji ogljik nosi štiri različne skupine, zato je kiralen« -/
theorem k5_razlaga : Kiralen ![Alanin.H, Alanin.CH3, Alanin.NH2, Alanin.COOH] := by rw [kiralen_iff]; decide

/-- 86/12 ≈ 7,2 izpusti vodik; prava rešitev je 6.
trditev: KEM-SS-3/izomerija#k6-napaka
besedilo: »Molsko maso si delil le z $12$, vodik pa si izpustil. Alkani imajo formulo $\mathrm{C}_n\mathrm{H}_{2n+2}$.« -/
theorem k6_napaka : |(86 / 12 : ℚ) - 7.2| < 0.05 ∧ ∀ n : ℕ, 12 * n + (2 * n + 2) = 86 ↔ n = 6 :=
  ⟨by rw [abs_lt]; norm_num, fun n => by omega⟩

/-- n = 6, C₆H₁₄.
trditev: KEM-SS-3/izomerija#k6-razlaga
besedilo: »$\mathrm{C}_n\mathrm{H}_{2n+2}$: $12n + 2n + 2 = 86$, $14n = 84$, $n = 6$. To je $\mathrm{C_6H_{14}}$ (heksan in njegovi izomeri).« -/
theorem k6_razlaga (n : ℕ) : (12 * n + 2 * n + 2 = 86 ↔ 14 * n = 84) ∧ (12 * n + 2 * n + 2 = 86 ↔ n = 6) ∧ (n = 6 → 2 * n + 2 = 14) := by omega

example := (k6_razlaga 6).2.2 rfl

end Evklid.Lekcije.KEM_SS_3.Izomerija
