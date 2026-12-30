/-
vir: content/lessons/KEM-TEK-OS/organske-spojine-v-nalogah.md
sha256: 7c1a8201ac5bf2984cf12161daef671629ec9df5b17b3de5e00c33744bf5ef8f
Model: molekulska formula je število atomov C, H in O; molska masa `M` (g/mol) je vsota relativnih atomskih mas iz lekcije
(C 12,01; H 1,008; O 16,00), množine so v mol, mase v g. Vezavnosti: C 4, O 2, H 1; `D` je število vezi (dvojna šteje 2, trojna 3)
nad tistimi, ki jih potrebuje odprto drevo vezi; klor v kloroetenu šteje kot vodik (enovezen). Izomeri nasičenih spojin z enim kisikom: alkilna skupina je drevo ogljikov, v
katerem ima vsak ogljik poleg vezi navzgor tri mesta (vodik ali nova skupina); vrstni red mest ni pomemben, zato štejemo le zapise z
urejenimi mesti (`Kanon`, urejenost `red` je linearna). Alkohol je alkilna skupina z OH, eter neurejen par dveh skupin na O.
Za zaokrožene molske mase in vmesne rezultate so dokazane meje zaokrožitve na zapisana mesta.
Ni v Leanu: vrelišča, mešanje z vodo, bromovica, kislost (izkustvo), imena spojin in funkcionalne skupine (definicije), zgodba, risbe,
števila izomerov alkanov C₅H₁₂ (3) in C₆H₁₄ (5): tu bi bilo treba šteti drevesa brez izbranega korena.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_TEK_OS.OrganskeSpojineVNalogah

/-- Molekulska formula: število atomov ogljika, vodika in kisika. -/
@[ext] structure Formula where
  /-- ogljik -/
  c : ℕ
  /-- vodik -/
  h : ℕ
  /-- kisik -/
  o : ℕ
deriving DecidableEq

/-- Sestavljanje molekule iz skupin: atomi se seštejejo. -/
instance : Add Formula := ⟨fun a b => ⟨a.c + b.c, a.h + b.h, a.o + b.o⟩⟩

/-- Molska masa (g/mol) iz relativnih atomskih mas C 12,01; H 1,008; O 16,00. -/
noncomputable def M (f : Formula) : ℝ := f.c * 12.01 + f.h * 1.008 + f.o * 16.00

/-- Masni delež ogljika v spojini. -/
noncomputable def wC (f : Formula) : ℝ := f.c * 12.01 / M f

/-- Stopnja nenasičenosti za `x` ogljikov in `y` vodikov (obrazec iz lekcije). -/
noncomputable def D (x y : ℕ) : ℝ := (2 * x + 2 - y) / 2

/-- Skupine CH₃, CH₂, COO, COOH in OH. -/
def CH3 : Formula := ⟨1, 3, 0⟩
/-- Skupina CH₂. -/
def CH2 : Formula := ⟨1, 2, 0⟩
/-- Skupina COO. -/
def COO : Formula := ⟨1, 0, 2⟩
/-- Skupina COOH. -/
def COOH : Formula := ⟨1, 1, 2⟩
/-- Nasičeni alkohol z eno skupino OH: CₓH₂ₓ₊₁OH. -/
def alkohol (x : ℕ) : Formula := ⟨x, 2 * x + 2, 1⟩
/-- Ogljikov dioksid. -/
def CO2 : Formula := ⟨1, 0, 2⟩
/-- Kisik O₂. -/
def O2 : Formula := ⟨0, 0, 2⟩
/-- Voda. -/
def H2O : Formula := ⟨0, 2, 1⟩

/-- Alkilna skupina ali vodik: ogljik ima poleg vezi navzgor še tri mesta. -/
inductive Alkil
  | H
  | C (a b c : Alkil)
deriving DecidableEq

/-- Število ogljikov v skupini. -/
def Alkil.ogljiki : Alkil → ℕ
  | .H => 0
  | .C a b c => 1 + a.ogljiki + b.ogljiki + c.ogljiki

/-- Število vodikov v skupini. -/
def Alkil.vodiki : Alkil → ℕ
  | .H => 1
  | .C a b c => a.vodiki + b.vodiki + c.vodiki

/-- Linearna urejenost skupin (najprej vodik, nato leksikografsko po mestih). -/
def red : Alkil → Alkil → Bool
  | .H, _ => true
  | .C _ _ _, .H => false
  | .C a b c, .C a' b' c' =>
    if a = a' then (if b = b' then red c c' else red b b') else red a a'

/-- Zapis z urejenimi mesti: vsaka skupina ima natanko en tak zapis, ne glede na vrstni red mest. -/
def Alkil.Kanon : Alkil → Bool
  | .H => true
  | .C a b c => red a b && red b c && a.Kanon && b.Kanon && c.Kanon

/-- Urejenost je sovisna.
pomozno -/
theorem red_sovisna (x y : Alkil) : red x y = true ∨ red y x = true := by
  induction x generalizing y with
  | H => left; cases y <;> rfl
  | C a b c ha hb hc =>
    cases y with
    | H => right; rfl
    | C a' b' c' =>
      by_cases h1 : a = a'
      · by_cases h2 : b = b'
        · subst h1 h2; simpa [red] using hc c'
        · subst h1; simpa [red, h2, Ne.symm h2] using hb b'
      · simpa [red, h1, Ne.symm h1] using ha a'

/-- Urejenost je antisimetrična.
pomozno -/
theorem red_antisimetricna (x y : Alkil) (h : red x y = true) (h' : red y x = true) : x = y := by
  induction x generalizing y with
  | H => cases y with
    | H => rfl
    | C a' b' c' => simp [red] at h'
  | C a b c ha hb hc =>
    cases y with
    | H => simp [red] at h
    | C a' b' c' =>
      by_cases h1 : a = a'
      · by_cases h2 : b = b'
        · subst h1 h2; simp [red] at h h'; rw [hc c' h h']
        · subst h1; simp [red, h2, Ne.symm h2] at h h'; exact absurd (hb b' h h') h2
      · simp [red, h1, Ne.symm h1] at h h'; exact absurd (ha a' h h') h1

/-- Metil CH₃–. -/
def metil : Alkil := .C .H .H .H
/-- Etil CH₃CH₂–. -/
def etil : Alkil := .C .H .H metil
/-- Propil (veriga na koncu). -/
def propil : Alkil := .C .H .H etil
/-- Izopropil (veriga na sredini). -/
def izopropil : Alkil := .C .H metil metil
/-- Butan-1-il: prosto mesto na koncu ravne verige. -/
def butil1 : Alkil := .C .H .H propil
/-- Butan-2-il: prosto mesto na drugem ogljiku ravne verige. -/
def butil2 : Alkil := .C .H metil etil
/-- 2-metilpropan-1-il: prosto mesto na koncu razvejane verige. -/
def izobutil : Alkil := .C .H .H izopropil
/-- 2-metilpropan-2-il: prosto mesto na srednjem ogljiku razvejane verige. -/
def tercbutil : Alkil := .C metil metil metil

/-- Vse skupine z največ štirimi ogljiki. -/
def male : List Alkil := [.H, metil, etil, propil, izopropil, butil1, butil2, izobutil, tercbutil]

/-- Popolnost seznama skupin z največ štirimi ogljiki.
pomozno -/
theorem popolnost (r : Alkil) (h : r.Kanon = true) (h4 : r.ogljiki ≤ 4) : r ∈ male := by
  have k : ∀ a ∈ male, ∀ b ∈ male, ∀ c ∈ male, (Alkil.C a b c).ogljiki ≤ 4 → red a b = true → red b c = true →
      Alkil.C a b c ∈ male := by decide +kernel
  induction r with
  | H => simp [male]
  | C a b c ha hb hc =>
    simp only [Alkil.Kanon, Bool.and_eq_true] at h
    have h5 := h4
    simp only [Alkil.ogljiki] at h5
    exact k a (ha h.1.1.2 (by omega)) b (hb h.1.2 (by omega)) c (hc h.2 (by omega)) h4 h.1.1.1.1 h.1.1.1.2

/-- Alkoholi R–OH z `n` ogljiki (R je alkilna skupina, ne vodik, ker je `n > 0`). -/
def Alkoholi (n : ℕ) : Set Alkil := {r | r.Kanon = true ∧ r.ogljiki = n}

/-- Etri R–O–R' z `n` ogljiki: neurejen par (zapisan urejeno) dveh skupin z vsaj enim ogljikom. -/
def Etri (n : ℕ) : Set (Alkil × Alkil) := {p | p.1.Kanon = true ∧ p.2.Kanon = true ∧ red p.1 p.2 = true ∧
  0 < p.1.ogljiki ∧ 0 < p.2.ogljiki ∧ p.1.ogljiki + p.2.ogljiki = n}

/-- Alkoholi z `n ≤ 4` ogljiki so natanko tisti s seznama.
pomozno -/
theorem alkoholi_seznam (n : ℕ) (hn : n ≤ 4) : Alkoholi n = ↑(male.toFinset.filter fun r => r.Kanon = true ∧ r.ogljiki = n) := by
  ext r
  simp only [Alkoholi, Set.mem_ofPred_eq, Finset.coe_filter, List.mem_toFinset]
  exact ⟨fun h => ⟨popolnost r h.1 (by omega), h⟩, fun h => h.2⟩

/-- Etri z `n ≤ 4` ogljiki so natanko tisti s seznama.
pomozno -/
theorem etri_seznam (n : ℕ) (hn : n ≤ 4) : Etri n = ↑((male.toFinset ×ˢ male.toFinset).filter fun p =>
    p.1.Kanon = true ∧ p.2.Kanon = true ∧ red p.1 p.2 = true ∧ 0 < p.1.ogljiki ∧ 0 < p.2.ogljiki ∧
      p.1.ogljiki + p.2.ogljiki = n) := by
  ext p
  simp only [Etri, Set.mem_ofPred_eq, Finset.coe_filter, Finset.mem_product, List.mem_toFinset]
  exact ⟨fun h => ⟨⟨popolnost _ h.1 (by omega), popolnost _ h.2.1 (by omega)⟩, h⟩, fun h => h.2⟩

/-- Skupina z `n` ogljiki ima `2n + 1` vodikov.
pomozno -/
theorem vodiki (r : Alkil) : r.vodiki = 2 * r.ogljiki + 1 := by
  induction r with
  | H => rfl
  | C a b c ha hb hc => simp only [Alkil.vodiki, Alkil.ogljiki, ha, hb, hc]; ring

/-- Iz dveh C, šestih H in enega O nastaneta (brez dvojnih vezi in obročev) natanko dve molekuli: en alkohol in en eter.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#dve-molekuli
besedilo: »Iz dveh C, šestih H in enega O lahko sestaviš dve različni molekuli« -/
theorem dve_molekuli : (Alkoholi 2).ncard + (Etri 2).ncard = 2 ∧ Alkoholi 2 = {etil} ∧ Etri 2 = {(metil, metil)} ∧
    etil.vodiki + 1 = 6 ∧ metil.vodiki + metil.vodiki = 6 := by
  have h1 : Alkoholi 2 = {etil} := by
    rw [alkoholi_seznam 2 (by norm_num), show (male.toFinset.filter fun r => r.Kanon = true ∧ r.ogljiki = 2) = {etil} by decide]
    simp
  have h2 : Etri 2 = {(metil, metil)} := by
    rw [etri_seznam 2 (by norm_num), show ((male.toFinset ×ˢ male.toFinset).filter fun p =>
      p.1.Kanon = true ∧ p.2.Kanon = true ∧ red p.1 p.2 = true ∧ 0 < p.1.ogljiki ∧ 0 < p.2.ogljiki ∧
      p.1.ogljiki + p.2.ogljiki = 2) = {(metil, metil)} by decide +kernel]
    simp
  exact ⟨by rw [h1, h2]; simp, h1, h2, rfl, rfl⟩

/-- Stopnja nenasičenosti: če ima molekula iz `x` C, `y` H in `z` O skupaj `B` vezi (dvojna šteje 2), vsaka vez pa porabi dve
vezavni mesti (C 4, O 2, H 1), je vezi `(2x + 2 - y)/2` več, kot jih potrebuje odprto drevo iz `x + y + z` atomov.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#stopnja
besedilo: »$$D = \frac{2x + 2 - y}{2}$$« -/
theorem stopnja (x y z B : ℕ) (h : 4 * x + 2 * z + y = 2 * B) : (B : ℝ) - (x + y + z - 1) = (2 * x + 2 - y) / 2 := by
  have : (4 : ℝ) * x + 2 * z + y = 2 * B := by exact_mod_cast h
  linarith

example := stopnja 2 6 1 8 (by norm_num)

/-- Eten CH₂–CH₂: ogljik s štirimi vezmi in dvema vodikoma ima do drugega ogljika dvojno vez (red vezi `b`); `D = 1`.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#alkeni
besedilo: »| alkeni | $\mathrm{C{=}C}$ | eten $\mathrm{CH_2{=}CH_2}$ |« -/
theorem alkeni (b : ℕ) (h : 2 * 1 + b = 4) : b = 2 ∧ CH2 + CH2 = ⟨2, 4, 0⟩ ∧ D 2 4 = 1 :=
  ⟨by omega, rfl, by norm_num [D]⟩

example := alkeni 2 rfl

/-- Etin CH–CH: ogljik z enim vodikom ima do drugega ogljika trojno vez; `D = 2`.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#alkini
besedilo: »| alkini | $\mathrm{C{\equiv}C}$ | etin $\mathrm{HC{\equiv}CH}$ |« -/
theorem alkini (b : ℕ) (h : 1 + b = 4) : b = 3 ∧ (⟨1, 1, 0⟩ + ⟨1, 1, 0⟩ : Formula) = ⟨2, 2, 0⟩ ∧ D 2 2 = 2 :=
  ⟨by omega, rfl, by norm_num [D]⟩

example := alkini 3 rfl

/-- Propanon CH₃–CO–CH₃: srednji ogljik ima dve enojni vezi do sosednjih C, zato je vez do kisika dvojna (kisik je dvovezen);
`D = 1`.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#ketoni
besedilo: »| ketoni | $\mathrm{C{=}O}$ med dvema C | propanon (aceton) $\mathrm{CH_3COCH_3}$ |« -/
theorem ketoni (b : ℕ) (h : 1 + 1 + b = 4) : b = 2 ∧ CH3 + ⟨1, 0, 1⟩ + CH3 = ⟨3, 6, 1⟩ ∧ D 3 6 = 1 :=
  ⟨by omega, rfl, by norm_num [D]⟩

example := ketoni 2 rfl

/-- Nasičena odprta veriga: `D = 0` natanko tedaj, ko je vodikov `2x + 2`; vsak manjkajoči par vodikov poveča `D` za 1.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#nasicena
besedilo: »Nasičena odprta veriga (same enojne vezi, brez obroča) z $x$ ogljiki ima $2x + 2$ vodikov (alkani $\mathrm{C}_x\mathrm{H}_{2x+2}$). Vsaka dvojna vez ali obroč vzame dva vodika.« -/
theorem nasicena (x y : ℕ) : (D x y = 0 ↔ y = 2 * x + 2) ∧ D x y = D x (y + 2) + 1 := by
  unfold D
  constructor
  · constructor
    · intro h; exact_mod_cast (by linarith : (y : ℝ) = 2 * x + 2)
    · rintro rfl; push_cast; ring
  · push_cast; ring

/-- Trojna vez porabi dve vezi več kot enojna (šteje kot dve); pri C₂H₆O je `D = 0` in ostaneta samo en alkohol in en eter.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#trojna
besedilo: »Trojna vez šteje kot dve. Pri $\mathrm{C_2H_6O}$ je $D = 0$: ni dvojne vezi ne obroča. Ostaneta samo alkohol in eter.« -/
theorem trojna : (3 - 1 : ℕ) = 2 * (2 - 1) ∧ D 2 2 = 2 ∧ D 2 6 = 0 ∧ (Alkoholi 2).ncard = 1 ∧ (Etri 2).ncard = 1 := by
  obtain ⟨-, h1, h2, -, -⟩ := dve_molekuli
  refine ⟨rfl, by norm_num [D], by norm_num [D], by rw [h1]; simp, by rw [h2]; simp⟩

/-- Premisli: za C₅H₁₀ je `D = 1`.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#penten
besedilo: »$D = \dfrac{2 \cdot 5 + 2 - 10}{2} = 1$« -/
theorem penten : D 5 10 = (2 * 5 + 2 - 10) / 2 ∧ D 5 10 = 1 := by norm_num [D]

/-- Primer 1, obrazec: ogljikovodik CₓH_y je nasičen (brez dvojnih vezi in obročev) natanko pri `y = 2x + 2`.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#primer1-alkan
besedilo: »samo C in H z $y = 2x + 2$ je alkan« -/
theorem primer1_alkan (x y : ℕ) : y = 2 * x + 2 ↔ D x y = 0 := (nasicena x y).1.symm

/-- Primer 1 (c): v kloroetenu CH₂–CHCl ima prvi ogljik dva vodika, drugi vodik in klor, zato je med njima dvojna vez.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#primer1-kloroeten
besedilo: »Ima dvojno vez $\mathrm{C{=}C}$; namesto enega vodika ima klor« -/
theorem primer1_kloroeten (b : ℕ) : (1 + 1 + b = 4 ↔ b = 2) ∧ D 2 (3 + 1) = 1 := by
  refine ⟨by omega, by norm_num [D]⟩

/-- Primer 1 (d): 2 · 25 + 2 = 52 vodikov, torej je C₂₅H₅₂ nasičen (D = 0).
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#vosek
besedilo: »(d) $2 \cdot 25 + 2 = 52$, kar je ravno število vodikov: alkan, nasičen.« -/
theorem vosek : 2 * 25 + 2 = 52 ∧ D 25 52 = 0 := by norm_num [D]

/-- Primer 2, korak 1: za C₄H₁₀O je `D = 0`.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#primer2-stopnja
besedilo: »$D = \dfrac{2 \cdot 4 + 2 - 10}{2} = 0$, zato ni dvojnih vezi ne obročev.« -/
theorem primer2_stopnja : D 4 10 = (2 * 4 + 2 - 10) / 2 ∧ D 4 10 = 0 := by norm_num [D]

/-- Štirje alkoholi s štirimi ogljiki.
pomozno -/
theorem alkoholi4 : Alkoholi 4 = ↑({butil1, butil2, izobutil, tercbutil} : Finset Alkil) := by
  rw [alkoholi_seznam 4 (by norm_num), show (male.toFinset.filter fun r => r.Kanon = true ∧ r.ogljiki = 4) =
    {butil1, butil2, izobutil, tercbutil} by decide]

/-- Trije etri s štirimi ogljiki.
pomozno -/
theorem etri4 : Etri 4 = ↑({(metil, propil), (metil, izopropil), (etil, etil)} : Finset (Alkil × Alkil)) := by
  rw [etri_seznam 4 (by norm_num), show ((male.toFinset ×ˢ male.toFinset).filter fun p =>
    p.1.Kanon = true ∧ p.2.Kanon = true ∧ red p.1 p.2 = true ∧ 0 < p.1.ogljiki ∧ 0 < p.2.ogljiki ∧
      p.1.ogljiki + p.2.ogljiki = 4) = {(metil, propil), (metil, izopropil), (etil, etil)} by decide +kernel]

/-- Primer 2, korak 5: kisik razdeli štiri ogljike na 1 + 3 (del s tremi C raven ali razvejan) ali 2 + 2.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#primer2-etri
besedilo: »Pri $1 + 3$ je del s tremi C raven ali razvejan (1-metoksipropan, 2-metoksipropan), pri $2 + 2$ dobimo etoksietan« -/
theorem primer2_etri : Etri 4 = ↑({(metil, propil), (metil, izopropil), (etil, etil)} : Finset (Alkil × Alkil)) ∧
    Alkoholi 3 = ↑({propil, izopropil} : Finset Alkil) ∧
    {p : ℕ × ℕ | 1 ≤ p.1 ∧ p.1 ≤ p.2 ∧ p.1 + p.2 = 4} = {(1, 3), (2, 2)} := by
  refine ⟨etri4, ?_, ?_⟩
  · rw [alkoholi_seznam 3 (by norm_num), show (male.toFinset.filter fun r => r.Kanon = true ∧ r.ogljiki = 3) =
      {propil, izopropil} by decide]
  · ext ⟨a, b⟩
    simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff, Prod.mk.injEq]
    omega

/-- Primer 2, korak 6: alkoholov je 4, etrov 3, skupaj 7.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#primer2-vsota
besedilo: »Seštejemo: $4 + 3 = 7$.« -/
theorem primer2_vsota : (Alkoholi 4).ncard = 4 ∧ (Etri 4).ncard = 3 ∧ (Alkoholi 4).ncard + (Etri 4).ncard = 7 := by
  have h1 : (Alkoholi 4).ncard = 4 := by rw [alkoholi4, Set.ncard_coe_finset]; decide
  have h2 : (Etri 4).ncard = 3 := by rw [etri4, Set.ncard_coe_finset]; decide
  rw [h1, h2]; decide

/-- Primer 2, odgovor: sedem spojin s formulo C₄H₁₀O; vsaka od njih ima res 10 vodikov.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#primer2-odgovor
besedilo: »Odgovor: formulo $\mathrm{C_4H_{10}O}$ ima sedem spojin, štirje alkoholi in trije etri.« -/
theorem primer2_odgovor : (Alkoholi 4).ncard + (Etri 4).ncard = 7 ∧ (Alkoholi 4).ncard = 4 ∧ (Etri 4).ncard = 3 ∧
    (∀ r : Alkil, r.ogljiki = 4 → r.vodiki + 1 = 10) ∧
    ∀ p : Alkil × Alkil, p.1.ogljiki + p.2.ogljiki = 4 → p.1.vodiki + p.2.vodiki = 10 := by
  obtain ⟨h1, h2, h3⟩ := primer2_vsota
  refine ⟨h3, h1, h2, fun r hr => ?_, fun p hp => ?_⟩
  · rw [vodiki]; omega
  · rw [vodiki, vodiki]; omega

example := primer2_odgovor.2.2.2.1 butil1 rfl

/-- Obrazec za `D`: `D = d` natanko tedaj, ko ima molekula `2x + 2 - 2d` vodikov.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#stopnja-obrazec
besedilo: »$D = \dfrac{2x + 2 - y}{2}$« -/
theorem stopnja_obrazec (x y : ℕ) (d : ℝ) : D x y = (2 * x + 2 - y) / 2 ∧ (D x y = d ↔ (y : ℝ) = 2 * x + 2 - 2 * d) := by
  refine ⟨rfl, ?_⟩
  unfold D
  constructor <;> intro h <;> linarith

/-- Primer 3, obrazec: v `n` mol CO₂ je `n` mol ogljika, zato je `m(C) = m(CO₂) · A_r(C) / M(CO₂)`; nato `w = m(C) / m(alkohol)`.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#primer3-obrazec
besedilo: »$m(\mathrm{C}) = m(\mathrm{CO_2}) \cdot \dfrac{A_r(\mathrm{C})}{M(\mathrm{CO_2})}$, nato $w(\mathrm{C}) = \dfrac{m(\mathrm{C})}{m(\mathrm{alkohol})}$« -/
theorem primer3_obrazec (n mCO2 mC ma w : ℝ) (h1 : mCO2 = n * M CO2) (h2 : mC = n * 12.01) (ha : 0 < ma)
    (hw : mC = w * ma) : mC = mCO2 * (12.01 / M CO2) ∧ w = mC / ma := by
  have h : M CO2 = 44.01 := by norm_num [M, CO2]
  refine ⟨by rw [h1, h2, h]; ring, by rw [eq_div_iff ha.ne', hw]⟩

example := primer3_obrazec 0.1 4.401 1.201 2 0.6005 (by norm_num [M, CO2]) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 1: molska masa CO₂ je 44,01 g/mol.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#primer3-co2
besedilo: »Ves ogljik iz alkohola konča v $\mathrm{CO_2}$, zato iz mase $\mathrm{CO_2}$ dobimo maso ogljika. $M(\mathrm{CO_2}) = 44{,}01\,\mathrm{g/mol}$.« -/
theorem primer3_co2 : M CO2 = 12.01 + 2 * 16.00 ∧ M CO2 = 44.01 := by norm_num [M, CO2]

/-- Primer 3, korak 2: masa ogljika je (zaokroženo na dve decimalki) 1,80 g.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#primer3-ogljik
besedilo: »$m(\mathrm{C}) = 6{,}60\,\mathrm{g} \cdot \dfrac{12{,}01}{44{,}01} \approx 1{,}80\,\mathrm{g}$« -/
theorem primer3_ogljik (n mC : ℝ) (h1 : 6.60 = n * M CO2) (h2 : mC = n * 12.01) :
    mC = 6.60 * (12.01 / 44.01) ∧ |mC - 1.80| < 0.005 := by
  rw [primer3_co2.2] at h1
  have h3 : mC = 6.60 * (12.01 / 44.01) := by rw [h1, h2]; ring
  exact ⟨h3, by rw [h3, abs_lt]; constructor <;> norm_num⟩

example := primer3_ogljik (6.60 / 44.01) (6.60 / 44.01 * 12.01) (by norm_num [M, CO2]) rfl

/-- Primer 3, korak 3: masni delež ogljika 1,80/3,00 = 0,600 = 60,0 %.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#primer3-delez
besedilo: »$w(\mathrm{C}) = \dfrac{1{,}80\,\mathrm{g}}{3{,}00\,\mathrm{g}} = 0{,}600$, torej $60{,}0\,\%$.« -/
theorem primer3_delez : (1.80 / 3.00 : ℝ) = 0.600 ∧ (0.600 : ℝ) = 60.0 / 100 := by norm_num

/-- Tabela, x = 1: metanol ima 37,5 % ogljika.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#tabela-metanol
besedilo: »| 1 | $\mathrm{CH_3OH}$ | $37{,}5\,\%$ |« -/
theorem tabela_metanol : alkohol 1 = CH3 + ⟨0, 1, 1⟩ ∧ |wC (alkohol 1) * 100 - 37.5| < 0.05 := by
  refine ⟨rfl, by rw [abs_lt]; constructor <;> norm_num [wC, M, alkohol]⟩

/-- Tabela, x = 2: etanol ima 52,1 % ogljika.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#tabela-etanol
besedilo: »| 2 | $\mathrm{C_2H_5OH}$ | $52{,}1\,\%$ |« -/
theorem tabela_etanol : alkohol 2 = ⟨2, 5, 0⟩ + ⟨0, 1, 1⟩ ∧ |wC (alkohol 2) * 100 - 52.1| < 0.05 := by
  refine ⟨rfl, by rw [abs_lt]; constructor <;> norm_num [wC, M, alkohol]⟩

/-- Tabela, x = 3: propanol ima 60,0 % ogljika.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#tabela-propanol
besedilo: »| 3 | $\mathrm{C_3H_7OH}$ | $60{,}0\,\%$ |« -/
theorem tabela_propanol : alkohol 3 = ⟨3, 7, 0⟩ + ⟨0, 1, 1⟩ ∧ |wC (alkohol 3) * 100 - 60.0| < 0.05 := by
  refine ⟨rfl, by rw [abs_lt]; constructor <;> norm_num [wC, M, alkohol]⟩

/-- Tabela, x = 4: butanol ima 64,8 % ogljika.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#tabela-butanol
besedilo: »| 4 | $\mathrm{C_4H_9OH}$ | $64{,}8\,\%$ |« -/
theorem tabela_butanol : alkohol 4 = ⟨4, 9, 0⟩ + ⟨0, 1, 1⟩ ∧ |wC (alkohol 4) * 100 - 64.8| < 0.05 := by
  refine ⟨rfl, by rw [abs_lt]; constructor <;> norm_num [wC, M, alkohol]⟩

/-- Primer 3, korak 5: med vsemi nasičenimi alkoholi CₓH₂ₓ₊₁OH se deležu 60,0 % (na 0,5 odstotne točke) prilega samo x = 3;
molska masa C₃H₇OH je (zaokroženo) 60,09 g/mol.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#primer3-ujemanje
besedilo: »Ujema se $x = 3$: $\mathrm{C_3H_7OH}$ z $M \approx 60{,}09\,\mathrm{g/mol}$.« -/
theorem primer3_ujemanje : (∀ x : ℕ, |wC (alkohol x) - 0.600| < 0.005 ↔ x = 3) ∧ |M (alkohol 3) - 60.09| < 0.005 := by
  refine ⟨fun x => ⟨fun h => ?_, ?_⟩, by rw [abs_lt]; constructor <;> norm_num [M, alkohol]⟩
  · have h0 : (0 : ℝ) ≤ x := Nat.cast_nonneg x
    have hM : M (alkohol x) = 14.026 * x + 18.016 := by
      simp only [M, alkohol]; push_cast; norm_num; ring
    have hp : (0 : ℝ) < 14.026 * x + 18.016 := by positivity
    rw [wC, hM, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hp, div_lt_iff₀ hp] at h
    simp only [alkohol] at h
    have h1 : (2 : ℝ) < x := by linarith [h.1]
    have h2 : (x : ℝ) < 4 := by linarith [h.2]
    have h1' : 2 < x := by exact_mod_cast h1
    have h2' : x < 4 := by exact_mod_cast h2
    omega
  · rintro rfl
    rw [abs_lt]; constructor <;> norm_num [wC, M, alkohol]

/-- Primer 3, korak 6: enačba sežiga je urejena (C, H, O); 3,00 g alkohola je 0,04993 mol, nastane 0,1498 mol CO₂ oziroma 6,59 g
(vmesni rezultati zaokroženi kot v lekciji), razlika do 6,60 g je en stotink grama.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#primer3-preizkus
besedilo: »Preizkus z enačbo $\mathrm{2\,C_3H_7OH + 9\,O_2 \rightarrow 6\,CO_2 + 8\,H_2O}$: $n = \dfrac{3{,}00}{60{,}09} \approx 0{,}04993\,\mathrm{mol}$ alkohola da $3 \cdot 0{,}04993 \approx 0{,}1498\,\mathrm{mol}$ $\mathrm{CO_2}$, to je $0{,}1498 \cdot 44{,}01 \approx 6{,}59\,\mathrm{g}$. Razlika do $6{,}60\,\mathrm{g}$ je le zaokroževanje.« -/
theorem primer3_preizkus :
    (2 * (alkohol 3).c + 9 * O2.c = 6 * CO2.c + 8 * H2O.c ∧ 2 * (alkohol 3).h + 9 * O2.h = 6 * CO2.h + 8 * H2O.h ∧
      2 * (alkohol 3).o + 9 * O2.o = 6 * CO2.o + 8 * H2O.o) ∧
    |3.00 / 60.09 - (0.04993 : ℝ)| < 0.000005 ∧ |3 * 0.04993 - (0.1498 : ℝ)| < 0.00005 ∧
    |0.1498 * 44.01 - (6.59 : ℝ)| < 0.005 ∧ (6.60 - 6.59 : ℝ) = 0.01 := by
  refine ⟨by decide, ?_, ?_, ?_, by norm_num⟩ <;> (rw [abs_lt]; constructor <;> norm_num)

/-- Primer 3, korak 7: trije ogljiki dajo natanko dva alkohola (OH na koncu ali na sredini) in en eter (metoksietan).
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#primer3-izomera
besedilo: »Skupina OH je lahko na koncu ali na sredini verige treh ogljikov. Metoksietan ima isto formulo, a je eter, zato odpade.« -/
theorem primer3_izomera : Alkoholi 3 = ↑({propil, izopropil} : Finset Alkil) ∧ Etri 3 = {(metil, etil)} := by
  refine ⟨primer2_etri.2.1, ?_⟩
  rw [etri_seznam 3 (by norm_num), show ((male.toFinset ×ˢ male.toFinset).filter fun p =>
    p.1.Kanon = true ∧ p.2.Kanon = true ∧ red p.1 p.2 = true ∧ 0 < p.1.ogljiki ∧ 0 < p.2.ogljiki ∧
      p.1.ogljiki + p.2.ogljiki = 3) = {(metil, etil)} by decide +kernel]
  exact Finset.coe_singleton _

/-- Primer 4, obrazec: masa ogljika v `n` mol spojine z `x` ogljiki, deljena z maso spojine, je `x · A_r(C) / M`.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#primer4-obrazec
besedilo: »$w(\mathrm{C}) = \dfrac{x \cdot A_r(\mathrm{C})}{M}$« -/
theorem primer4_obrazec (n : ℝ) (f : Formula) (hn : 0 < n) :
    n * (f.c * 12.01) / (n * M f) = f.c * 12.01 / M f ∧ wC f = f.c * 12.01 / M f :=
  ⟨mul_div_mul_left _ _ hn.ne', rfl⟩

example := primer4_obrazec 1 ⟨4, 8, 2⟩ one_pos

/-- Primer 4, korak 1: CH₃–COO–CH₂–CH₃ in CH₃–CH₂–CH₂–COOH imata obe 4 C, 8 H in 2 O.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#primer4-formula
besedilo: »Preštejemo atome: obe imata 4 C, 8 H in 2 O, torej $\mathrm{C_4H_8O_2}$« -/
theorem primer4_formula : CH3 + COO + CH2 + CH3 = ⟨4, 8, 2⟩ ∧ CH3 + CH2 + CH2 + COOH = ⟨4, 8, 2⟩ := ⟨rfl, rfl⟩

/-- Primer 4, korak 2: molska masa C₄H₈O₂ je natančno 88,104, zaokroženo 88,10 g/mol.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#primer4-molska
besedilo: »$M = 4 \cdot 12{,}01 + 8 \cdot 1{,}008 + 2 \cdot 16{,}00 \approx 88{,}10\,\mathrm{g/mol}$« -/
theorem primer4_molska : M ⟨4, 8, 2⟩ = 4 * 12.01 + 8 * 1.008 + 2 * 16.00 ∧ |M ⟨4, 8, 2⟩ - 88.10| < 0.005 := by
  have h : M ⟨4, 8, 2⟩ = 4 * 12.01 + 8 * 1.008 + 2 * 16.00 := by simp [M]
  exact ⟨h, by rw [h, abs_lt]; constructor <;> norm_num⟩

/-- Primer 4, odgovor: delež ogljika je v obeh 0,545 = 54,5 %; spojini z isto formulo imata vedno isti delež.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#primer4-odgovor
besedilo: »$w(\mathrm{C}) = \dfrac{4 \cdot 12{,}01}{88{,}10} \approx 0{,}545$, torej $54{,}5\,\%$ v obeh. Izomeri imajo isto formulo, zato vedno tudi isto masno sestavo.« -/
theorem primer4_odgovor : |4 * 12.01 / 88.10 - (0.545 : ℝ)| < 0.0005 ∧ (0.545 : ℝ) = 54.5 / 100 ∧
    |wC (CH3 + COO + CH2 + CH3) - 0.545| < 0.0005 ∧ |wC (CH3 + CH2 + CH2 + COOH) - 0.545| < 0.0005 ∧
    ∀ f g : Formula, f = g → wC f = wC g := by
  have h : wC ⟨4, 8, 2⟩ = 48.04 / 88.104 := by norm_num [wC, M]
  rw [primer4_formula.1, primer4_formula.2, h]
  refine ⟨?_, by norm_num, ?_, ?_, fun f g e => by rw [e]⟩ <;> (rw [abs_lt]; constructor <;> norm_num)

example := primer4_odgovor.2.2.2.2 ⟨4, 8, 2⟩ ⟨4, 8, 2⟩ rfl

/-- Obroč iz x skupin CH₂ (cikloalkan) ima formulo CₓH₂ₓ; ta ima `D = 1`: dva vodika manjkata zaradi ene dvojne vezi ali enega obroča.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#alken-ali-cikloalkan
besedilo: »Formulo $\mathrm{C}_x\mathrm{H}_{2x}$ ima tudi cikloalkan.« -/
theorem alken_ali_cikloalkan (x : ℕ) : (∑ _i : Fin x, CH2.c) = x ∧ (∑ _i : Fin x, CH2.h) = 2 * x ∧
    D x (2 * x) = 1 ∧ 2 * x + 2 - 2 * x = 2 := by
  refine ⟨by simp [CH2], by simp [CH2, mul_comm], by unfold D; push_cast; ring, by omega⟩

/-- Povzetek: `D` šteje, koliko vezi je več kot v odprtem drevesu (vsaka dvojna vez in vsak obroč prispeva eno).
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#povzetek-stopnja
besedilo: »Stopnja nenasičenosti $D = \dfrac{2x + 2 - y}{2}$ šteje dvojne vezi in obroče.« -/
theorem povzetek_stopnja (x y z B : ℕ) (h : 4 * x + 2 * z + y = 2 * B) :
    D x y = B - (x + y + z - 1) := by
  rw [stopnja x y z B h]; rfl

example := povzetek_stopnja 5 10 0 15 (by norm_num)

/-- Korak za korakom: C₅H₁₂ ima `D = 0`.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#pentan
besedilo: »$D = \dfrac{2 \cdot 5 + 2 - 12}{2} = 0$« -/
theorem pentan : D 5 12 = (2 * 5 + 2 - 12) / 2 ∧ D 5 12 = 0 := by norm_num [D]

/-- Kviz 2: molske mase pentana C₅H₁₂, butanola C₄H₉OH in propanojske kisline C₂H₅COOH so (zaokroženo) med 72 in 74 g/mol.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#kviz2-mase
besedilo: »Vse imajo molsko maso okoli $72$ do $74\,\mathrm{g/mol}$« -/
theorem kviz2_mase : |M ⟨5, 12, 0⟩ - 72| < 0.5 ∧ |M (alkohol 4) - 74| < 0.5 ∧ |M (⟨2, 5, 0⟩ + COOH) - 74| < 0.5 := by
  rw [show (⟨2, 5, 0⟩ + COOH : Formula) = ⟨3, 6, 2⟩ from rfl]
  refine ⟨?_, ?_, ?_⟩ <;> (rw [abs_lt]; constructor <;> norm_num [M, alkohol])

/-- Kviz 5, napačno razmerje 1 : 1: dobiš 0,90 g; iz enega mola etanola nastanejo trije moli vode.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#kviz5-ena
besedilo: »Vzel si razmerje $1 : 1$. Iz enega mola etanola nastanejo trije moli vode.« -/
theorem kviz5_ena (a b c d : ℝ) (h : 2 * a = c ∧ 6 * a = 2 * d ∧ a + 2 * b = 2 * c + d) :
    d = 3 * a ∧ |2.30 / 46.07 * 1 * 18.02 - (0.90 : ℝ)| < 0.005 := by
  refine ⟨by linarith [h.2.1], by rw [abs_lt]; constructor <;> norm_num⟩

example := kviz5_ena 1 3 2 3 (by norm_num)

/-- Kviz 5, napačni koeficient 2 (od CO₂): dobiš 1,80 g.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#kviz5-dva
besedilo: »Uporabil si koeficient $2$ (od $\mathrm{CO_2}$). Pri vodi je koeficient $3$.« -/
theorem kviz5_dva (a b c d : ℝ) (ha : 0 < a) (h : 2 * a = c ∧ 6 * a = 2 * d ∧ a + 2 * b = 2 * c + d) :
    c / a = 2 ∧ d / a = 3 ∧ |2.30 / 46.07 * 2 * 18.02 - (1.80 : ℝ)| < 0.005 := by
  refine ⟨by rw [div_eq_iff ha.ne']; linarith [h.1], by rw [div_eq_iff ha.ne']; linarith [h.2.1], by
    rw [abs_lt]; constructor <;> norm_num⟩

example := kviz5_dva 1 3 2 3 (by norm_num) (by norm_num)

/-- Kviz 5: 2,30 g etanola je 0,0499 mol, vode je (ohranitev H) trikrat toliko, 0,150 mol, to je 2,70 g; tudi brez vmesnega
zaokroževanja.
trditev: KEM-TEK-OS/organske-spojine-v-nalogah#kviz5
besedilo: »$n(\mathrm{C_2H_5OH}) = \dfrac{2{,}30}{46{,}07} \approx 0{,}0499\,\mathrm{mol}$, vode je trikrat toliko, $0{,}150\,\mathrm{mol}$, kar je $0{,}150 \cdot 18{,}02 \approx 2{,}70\,\mathrm{g}$.« -/
theorem kviz5 (a b c d : ℝ) (h : 2 * a = c ∧ 6 * a = 2 * d ∧ a + 2 * b = 2 * c + d) (hm : a * 46.07 = 2.30) :
    a = 2.30 / 46.07 ∧ |a - 0.0499| < 0.00005 ∧ d = 3 * a ∧ |d - 0.150| < 0.0005 ∧ |0.150 * 18.02 - (2.70 : ℝ)| < 0.005 ∧
      |d * 18.02 - 2.70| < 0.005 := by
  have h1 : a = 2.30 / 46.07 := by rw [eq_div_iff (by norm_num)]; exact hm
  have h2 : d = 3 * a := by linarith [h.2.1]
  refine ⟨h1, ?_, h2, ?_, ?_, ?_⟩ <;> (try rw [h2]) <;> (try rw [h1]) <;> (rw [abs_lt]; constructor <;> norm_num)

example := kviz5 (2.30 / 46.07) (3 * (2.30 / 46.07)) (2 * (2.30 / 46.07)) (3 * (2.30 / 46.07)) (by norm_num)
  (by norm_num)

end Evklid.Lekcije.KEM_TEK_OS.OrganskeSpojineVNalogah
