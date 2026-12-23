/-
vir: content/lessons/KEM-OS-9/karboksilne-kisline-in-estri.md
sha256: 9d16150ae8822c3c1ec1858e541e410743036d50b2c0036f89640fc3accacc76
Model: molekula ali skupina je preslikava elementov v število atomov, molska masa (g/mol, realno število) je vsota atomskih mas iz lekcije.
Enačba je urejena, če ima vsak element na obeh straneh enako atomov; pri ionih se ohrani še naboj. Ime kisline po pravilu lekcije je
odvisno le od števila ogljikov (koren imena alkana + »ojska«), ime estra pa od števila ogljikov v alkoholu (-il) in kislini (-oat).
Kislina je pri esterifikaciji ostanek `X` s skupino OH, alkohol pa `Y` z vodikom. Mase so v gramih, množine v mol; `m = n · M` je pomen
molske mase, razmerje 1 : 1 sledi iz urejene enačbe.
Ni v Leanu: uganka, vsakdanja imena in viri kislin, vonji, vrenje, bakterije, pH in lakmus, šibkost kisline, ravnotežje, hidroliza kot
proces, katalizator, vrelišča in tališča, reakcije s kovinami, karbonati in bazami; da kisel ostane le vodik iz
skupine COOH; tabela estrov. Enačbe so preverjene kot urejene,
ne kot reakcije, ki res potečejo.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_9.KarboksilneKislineInEstri

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | C | O

/-- Formula snovi: koliko atomov vsakega elementa je v enem delcu (molekuli ali formulski enoti). -/
abbrev Snov := El → ℕ

/-- Vsi elementi lekcije. -/
def vsi : List El := [.H, .C, .O]

/-- Relativne atomske mase, zaokrožene kot v lekciji. -/
noncomputable def Ar : El → ℝ
  | .H => 1
  | .C => 12
  | .O => 16

/-- Molska masa (g/mol): vsota relativnih atomskih mas vseh atomov v formuli. -/
noncomputable def M (f : Snov) : ℝ := (vsi.map fun e => Ar e * f e).sum

/-- Število atomov elementa `e` na eni strani enačbe s koeficienti. -/
def atomi (s : List (ℕ × Snov)) (e : El) : ℕ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: vsak element ima na obeh straneh enako število atomov. -/
def Urejena (L D : List (ℕ × Snov)) : Prop := ∀ e, atomi L e = atomi D e

/-- Množina (mol) atomov elementa `e` v danih množinah snovi. -/
def molAtomov (s : List (ℝ × Snov)) (e : El) : ℝ := (s.map fun p => p.1 * (p.2 e : ℝ)).sum

/-- Porabljene množine `L` in nastale množine `D` ohranijo atome vsakega elementa. -/
def Ohranitev (L D : List (ℝ × Snov)) : Prop := ∀ e, molAtomov L e = molAtomov D e

/-- Skupna masa (g) danih množin snovi (v mol): vsota `n · M`. -/
noncomputable def masa (s : List (ℕ × Snov)) : ℝ := (s.map fun p => (p.1 : ℝ) * M p.2).sum

/-- Masa je vsota po elementih: relativna atomska masa krat število atomov.
pomozno -/
theorem masa_po_elementih (s : List (ℕ × Snov)) : masa s = (vsi.map fun e => Ar e * (atomi s e : ℝ)).sum := by
  induction s with
  | nil => simp [masa, atomi, vsi]
  | cons p s ih =>
    have h1 : masa (p :: s) = (p.1 : ℝ) * M p.2 + masa s := by simp [masa]
    have h2 : ∀ e, atomi (p :: s) e = p.1 * p.2 e + atomi s e := fun e => by simp [atomi]
    rw [h1, ih]
    simp only [h2, M, vsi, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    push_cast
    ring

/-- Če je enačba urejena, je masa na obeh straneh enaka.
pomozno -/
theorem ohranitev_mase (L D : List (ℕ × Snov)) (h : Urejena L D) : masa L = masa D := by
  rw [masa_po_elementih, masa_po_elementih]
  congr 1
  exact List.map_congr_left fun e _ => by rw [h e]

/-- Delec z nabojem: formula in naboj. -/
abbrev Delec := Snov × ℤ

/-- Skupni naboj na eni strani enačbe s koeficienti. -/
def naboj (s : List (ℕ × Delec)) : ℤ := (s.map fun p => (p.1 : ℤ) * p.2.2).sum

/-- Enačba z ioni je urejena: ohranijo se atomi vsakega elementa in naboj. -/
def UrejenaZNabojem (L D : List (ℕ × Delec)) : Prop :=
  Urejena (L.map fun p => (p.1, p.2.1)) (D.map fun p => (p.1, p.2.1)) ∧ naboj L = naboj D

/-- Vodik kot atom (ali ion H⁺). -/
def vodik : Snov | .H => 1 | _ => 0
/-- Skupina –OH. -/
def OH : Snov | .O => 1 | .H => 1 | _ => 0
/-- Skupina –CH₃. -/
def CH3 : Snov | .C => 1 | .H => 3 | _ => 0
/-- Karboksilna skupina –COOH: ogljik, dvojno vezan kisik in –OH. -/
def COOH : Snov | .C => 1 | .O => 1 + 1 | .H => 1
/-- Metanojska kislina HCOOH. -/
def HCOOH : Snov | .C => 1 | .H => 1 + 1 | .O => 2
/-- Etanojska kislina CH₃COOH. -/
def CH3COOH : Snov | .C => 1 + 1 | .H => 3 + 1 | .O => 2
/-- Etanoatni ion CH₃COO⁻ (atomi). -/
def CH3COO : Snov | .C => 1 + 1 | .H => 3 | .O => 2
/-- Propanojska kislina C₂H₅COOH. -/
def C2H5COOH : Snov | .C => 2 + 1 | .H => 5 + 1 | .O => 2
/-- Butanojska kislina C₃H₇COOH. -/
def C3H7COOH : Snov | .C => 3 + 1 | .H => 7 + 1 | .O => 2
/-- Pentanojska kislina C₄H₉COOH. -/
def C4H9COOH : Snov | .C => 4 + 1 | .H => 9 + 1 | .O => 2
/-- Metanol CH₃OH. -/
def CH3OH : Snov | .C => 1 | .H => 3 + 1 | .O => 1
/-- Etanol C₂H₅OH. -/
def C2H5OH : Snov | .C => 2 | .H => 5 + 1 | .O => 1
/-- Propanol C₃H₇OH. -/
def C3H7OH : Snov | .C => 3 | .H => 7 + 1 | .O => 1
/-- Metil etanoat CH₃COOCH₃. -/
def CH3COOCH3 : Snov | .C => 1 + 1 + 1 | .H => 3 + 3 | .O => 2
/-- Etil etanoat CH₃COOC₂H₅. -/
def CH3COOC2H5 : Snov | .C => 1 + 1 + 2 | .H => 3 + 5 | .O => 2
/-- Propil etanoat CH₃COOC₃H₇. -/
def CH3COOC3H7 : Snov | .C => 1 + 1 + 3 | .H => 3 + 7 | .O => 2
/-- Etil butanoat C₃H₇COOC₂H₅. -/
def C3H7COOC2H5 : Snov | .C => 3 + 1 + 2 | .H => 7 + 5 | .O => 2
/-- Voda H₂O. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Kisik O₂. -/
def O2 : Snov | .O => 2 | _ => 0

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mCH3COOH : M CH3COOH = 60 := by norm_num [M, vsi, Ar, CH3COOH]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mC3H7COOH : M C3H7COOH = 88 := by norm_num [M, vsi, Ar, C3H7COOH]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mC2H5OH : M C2H5OH = 46 := by norm_num [M, vsi, Ar, C2H5OH]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mC3H7OH : M C3H7OH = 60 := by norm_num [M, vsi, Ar, C3H7OH]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mCH3COOC2H5 : M CH3COOC2H5 = 88 := by norm_num [M, vsi, Ar, CH3COOC2H5]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mCH3COOC3H7 : M CH3COOC3H7 = 102 := by norm_num [M, vsi, Ar, CH3COOC3H7]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mC3H7COOC2H5 : M C3H7COOC2H5 = 116 := by norm_num [M, vsi, Ar, C3H7COOC2H5]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mH2O : M H2O = 18 := by norm_num [M, vsi, Ar, H2O]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mO2 : M O2 = 32 := by norm_num [M, vsi, Ar, O2]

/-- Koren imena alkana z danim številom ogljikov. -/
def koren : ℕ → String
  | 1 => "met" | 2 => "et" | 3 => "prop" | 4 => "but" | 5 => "pent" | _ => "?"

/-- Ime kisline: ime alkana z enakim številom ogljikov (skupaj s tistim v COOH) in končnica -ojska. -/
def imeKisline (f : Snov) : String := koren (f .C) ++ "an" ++ "ojska"

/-- Ime estra iz alkohola in kisline: najprej alkoholni del na -il, nato kislinski na -oat. -/
def imeEstra (alkohol kislina : Snov) : String := koren (alkohol .C) ++ "il " ++ koren (kislina .C) ++ "an" ++ "oat"

/-- Esterifikacija: kislina in alkohol dasta ester in eno vodo. -/
def Esterifikacija (k a s : Snov) : Prop := Urejena [(1, k), (1, a)] [(1, s), (1, H2O)]

/-- Karboksilna skupina ima dva kisika.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#dva-kisika
besedilo: »koliko atomov kisika ima ena karboksilna skupina? *(Dva.)*« -/
theorem dva_kisika : COOH .O = 2 := rfl

/-- Metanojska kislina: en ogljik.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#ime-metanojska
besedilo: »$\mathrm{HCOOH}$ | metanojska« -/
theorem ime_metanojska : HCOOH .C = 1 ∧ imeKisline HCOOH = "metanojska" := by decide

/-- Etanojska kislina: dva ogljika.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#ime-etanojska
besedilo: »$\mathrm{CH_3COOH}$ | etanojska« -/
theorem ime_etanojska : CH3COOH .C = 2 ∧ imeKisline CH3COOH = "etanojska" := by decide

/-- Propanojska kislina: trije ogljiki.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#ime-propanojska
besedilo: »$\mathrm{C_2H_5COOH}$ | propanojska« -/
theorem ime_propanojska : C2H5COOH .C = 3 ∧ imeKisline C2H5COOH = "propanojska" := by decide

/-- Butanojska kislina: štirje ogljiki.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#ime-butanojska
besedilo: »$\mathrm{C_3H_7COOH}$ | butanojska« -/
theorem ime_butanojska : C3H7COOH .C = 4 ∧ imeKisline C3H7COOH = "butanojska" := by decide

/-- Pentanojska kislina: 4 + 1 ogljikov; brez ogljika v skupini bi bilo ime napačno.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#ime-pentanojska
besedilo: »Pentanojska kislina. Atomov ogljika je pet: štirje v $\mathrm{C_4H_9}$ in eden v skupini $\mathrm{{-}COOH}$. Če bi pozabil na ogljik v skupini, bi napačno rekel »butanojska«.« -/
theorem ime_pentanojska : C4H9COOH .C = 5 ∧ C4H9COOH .C = 4 + COOH .C ∧ imeKisline C4H9COOH = "pentanojska" ∧
    koren 4 ++ "an" ++ "ojska" = "butanojska" ∧ imeKisline C4H9COOH ≠ "butanojska" := by decide

/-- Ocetnokislinsko vrenje: enačba je urejena.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#vrenje
besedilo: »$$\mathrm{C_2H_5OH + O_2 \rightarrow CH_3COOH + H_2O}$$« -/
theorem vrenje : Urejena [(1, C2H5OH), (1, O2)] [(1, CH3COOH), (1, H2O)] := by intro e; cases e <;> rfl

/-- Od štirih vodikov ocetne kisline jih je troje v CH₃, eden v COOH.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#trije-vodiki
besedilo: »Ostali trije vodiki so vezani na ogljik« -/
theorem trije_vodiki : (∀ e, CH3COOH e = CH3 e + COOH e) ∧ COOH .H = 1 ∧ CH3 .H = 3 ∧ CH3COOH .H = 1 + 3 :=
  ⟨fun e => by cases e <;> rfl, rfl, rfl, rfl⟩

/-- Razpad ocetne kisline: urejeni so atomi in naboj.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#razpad
besedilo: »$$\mathrm{CH_3COOH \rightleftharpoons CH_3COO^- + H^+}$$« -/
theorem razpad : UrejenaZNabojem [(1, CH3COOH, 0)] [(1, CH3COO, -1), (1, vodik, 1)] := by
  refine ⟨fun e => ?_, rfl⟩
  cases e <;> rfl

/-- Skupina OH iz kisline in vodik iz alkohola tvorita molekulo vode, za poljubna ostanka.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#nastanek-estra
besedilo: »Od kisline odide skupina $\mathrm{{-}OH}$, od alkohola vodik iz njegove skupine $\mathrm{{-}OH}$. Skupaj tvorita molekulo vode« -/
theorem nastanek_estra (X Y : Snov) (w : ℕ) : (∀ e, OH e + vodik e = H2O e) ∧
    (Urejena [(1, fun e => X e + OH e), (1, fun e => vodik e + Y e)] [(1, fun e => X e + Y e), (w, H2O)] ↔ w = 1) := by
  refine ⟨fun e => by cases e <;> rfl, fun h => ?_, ?_⟩
  · have := h .O
    simp [atomi, OH, vodik, H2O] at this
    omega
  · rintro rfl e
    cases e <;> simp [atomi, OH, vodik, H2O] <;> ring

/-- Etil etanoat: enačba je urejena.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#etil-etanoat
besedilo: »$$\mathrm{CH_3COOH + C_2H_5OH \rightarrow CH_3COOC_2H_5 + H_2O}$$« -/
theorem etil_etanoat : Esterifikacija CH3COOH C2H5OH CH3COOC2H5 := by intro e; cases e <;> rfl

/-- Ime estra iz etanola in etanojske kisline.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#ime-etil-etanoat
besedilo: »najprej ostanek alkohola s končnico **-il** (metil, etil, propil), nato kislinski del s končnico **-oat**. Nastali ester je **etil etanoat**« -/
theorem ime_etil_etanoat : imeEstra C2H5OH CH3COOH = "etil etanoat" ∧
    ∀ a k : Snov, imeEstra a k = koren (a .C) ++ "il " ++ koren (k .C) ++ "an" ++ "oat" := ⟨by decide, fun _ _ => rfl⟩

/-- Obrazec za maso topljenca iz masnega deleža `w = m_s / m_r`.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#masa-topljenca
besedilo: »$m_\mathrm{s} = w \cdot m_\mathrm{r}$« -/
theorem masa_topljenca (w ms mr : ℝ) (hr : 0 < mr) : w = ms / mr ↔ ms = w * mr := by
  rw [eq_div_iff hr.ne', eq_comm]

example := masa_topljenca 0.09 45 500 (by norm_num)

/-- Kis: 9 % je 0,09.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#kis-odstotek
besedilo: »Odstotek pretvorimo v decimalno število, ker računamo z deležem: $9\,\% = 0{,}09$.« -/
theorem kis_odstotek : (9 / 100 : ℝ) = 0.09 := by norm_num

/-- Kis: masa ocetne kisline pri masnem deležu 9 % v 500 g raztopine.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#kis-masa
besedilo: »$m_\mathrm{s} = 0{,}09 \cdot 500\,\text{g} = 45\,\text{g}$.« -/
theorem kis_masa (ms : ℝ) (h : ms / 500 = 9 / 100) : ms = 0.09 * 500 ∧ ms = 45 := by
  constructor <;> linarith

example := kis_masa 45 (by norm_num)

/-- Kis, odgovor: v 500 g kisa je 45 g kisline, ostalega je 455 g.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#kis-odgovor
besedilo: »v $500\,\text{g}$ kisa je $45\,\text{g}$ ocetne kisline« -/
theorem kis_odgovor (ms : ℝ) (h : ms / 500 = 9 / 100) : ms = 45 ∧ 500 - ms = 455 := by
  constructor <;> linarith

example := kis_odgovor 45 (by norm_num)

/-- Propil etanoat: nastanek vode in urejena enačba.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#propil-enacba
besedilo: »Od kisline odide $\mathrm{{-}OH}$, od alkohola $\mathrm{H}$, zato nastane voda: $\mathrm{CH_3COOH + C_3H_7OH \rightarrow CH_3COOC_3H_7 + H_2O}$.« -/
theorem propil_enacba : (∀ e, OH e + vodik e = H2O e) ∧ Esterifikacija CH3COOH C3H7OH CH3COOC3H7 :=
  ⟨fun e => by cases e <;> rfl, fun e => by cases e <;> rfl⟩

/-- Ime estra iz propanola in etanojske kisline.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#propil-ime
besedilo: »Alkohol je propanol, zato je prvi del imena propil; kislina je etanojska, zato je drugi del etanoat. Ester je **propil etanoat**.« -/
theorem propil_ime : koren (C3H7OH .C) ++ "il" = "propil" ∧ koren (CH3COOH .C) ++ "an" ++ "oat" = "etanoat" ∧
    imeEstra C3H7OH CH3COOH = "propil etanoat" := by decide

/-- Molski masi etanojske kisline in propanola.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#propil-reaktanta
besedilo: »Molska masa kisline in alkohola: $2 \cdot 12 + 4 \cdot 1 + 2 \cdot 16 = 60$ in $3 \cdot 12 + 8 \cdot 1 + 16 = 60$.« -/
theorem propil_reaktanta : M CH3COOH = 2 * 12 + 4 * 1 + 2 * 16 ∧ M CH3COOH = 60 ∧ M C3H7OH = 3 * 12 + 8 * 1 + 16 ∧
    M C3H7OH = 60 := by rw [mCH3COOH, mC3H7OH]; norm_num

/-- Molska masa propil etanoata C₅H₁₀O₂.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#propil-masa
besedilo: »Ester $\mathrm{C_5H_{10}O_2}$: $5 \cdot 12 + 10 \cdot 1 + 2 \cdot 16 = 102$, torej $M = 102\,\text{g/mol}$.« -/
theorem propil_masa : CH3COOC3H7 .C = 5 ∧ CH3COOC3H7 .H = 10 ∧ CH3COOC3H7 .O = 2 ∧
    M CH3COOC3H7 = 5 * 12 + 10 * 1 + 2 * 16 ∧ M CH3COOC3H7 = 102 := by
  refine ⟨rfl, rfl, rfl, ?_, ?_⟩ <;> rw [mCH3COOC3H7] <;> norm_num

/-- Ohranitev mase pri nastanku propil etanoata.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#propil-ohranitev
besedilo: »Preverimo ohranitev mase: $60 + 60 = 120$ na levi in $102 + 18 = 120$ na desni.« -/
theorem propil_ohranitev : M CH3COOH + M C3H7OH = 60 + 60 ∧ (60 + 60 : ℝ) = 120 ∧ M CH3COOC3H7 + M H2O = 102 + 18 ∧
    (102 + 18 : ℝ) = 120 := by rw [mCH3COOH, mC3H7OH, mCH3COOC3H7, mH2O]; norm_num

/-- Propil etanoat, odgovor: masi obeh strani sta enaki.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#propil-odgovor
besedilo: »$M = 102\,\text{g/mol}$; masa na obeh straneh je enaka.« -/
theorem propil_odgovor : M CH3COOC3H7 = 102 ∧ masa [(1, CH3COOH), (1, C3H7OH)] = masa [(1, CH3COOC3H7), (1, H2O)] :=
  ⟨mCH3COOC3H7, ohranitev_mase _ _ propil_enacba.2⟩

/-- Množina iz mase in obratno.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#mnozina-in-masa
besedilo: »$n = \dfrac{m}{M}$, nato $m = n \cdot M$« -/
theorem mnozina_in_masa (m n Mm : ℝ) (hM : 0 < Mm) : n = m / Mm ↔ m = n * Mm := by
  rw [eq_div_iff hM.ne', eq_comm]

example := mnozina_in_masa 29 0.25 116 (by norm_num)

/-- Ime etil butanoat med alkoholi in kislinami z 1 do 5 ogljiki enolično kaže na etanol (2) in butanojsko kislino (4).
trditev: KEM-OS-9/karboksilne-kisline-in-estri#butanoat-ime
besedilo: »»etil« pomeni etanol, »butanoat« butanojsko kislino.« -/
theorem butanoat_ime : imeEstra C2H5OH C3H7COOH = "etil butanoat" ∧ imeKisline C3H7COOH = "butanojska" ∧
    (∀ i j : Fin 5, koren (i + 1) ++ "il " ++ koren (j + 1) ++ "an" ++ "oat" = "etil butanoat" ↔ i = 1 ∧ j = 3) ∧
    Esterifikacija C3H7COOH C2H5OH C3H7COOC2H5 := ⟨by decide, by decide, by decide, fun e => by cases e <;> rfl⟩

/-- Etil butanoat: množina estra.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#butanoat-mnozina
besedilo: »Množina estra: $n = \dfrac{29\,\text{g}}{116\,\text{g/mol}} = 0{,}25\,\text{mol}$.« -/
theorem butanoat_mnozina (n : ℝ) (h : 29 = n * M C3H7COOC2H5) : n = 29 / 116 ∧ n = 0.25 := by
  rw [mC3H7COOC2H5] at h
  constructor <;> linarith

example := butanoat_mnozina 0.25 (by rw [mC3H7COOC2H5]; norm_num)

/-- Razmerje 1 : 1 iz ohranitve ogljika, vodika in kisika: množine kisline, alkohola, estra in vode so enake.
pomozno -/
theorem razmerje_estra (k a s w : ℝ)
    (h : Ohranitev [(k, C3H7COOH), (a, C2H5OH)] [(s, C3H7COOC2H5), (w, H2O)]) : k = s ∧ a = s ∧ w = s := by
  have hC := h .C; have hO := h .O; have hH := h .H
  simp [molAtomov, C3H7COOH, C2H5OH, C3H7COOC2H5, H2O] at hC hO hH
  refine ⟨?_, ?_, ?_⟩ <;> linarith

/-- Iz enega mola kisline nastane en mol estra; razmerje sledi iz ohranitve atomov, zato 0,25 mol kisline (`k`) za 0,25 mol estra (`s`).
trditev: KEM-OS-9/karboksilne-kisline-in-estri#butanoat-razmerje
besedilo: »Iz enega mola kisline nastane en mol estra, zato potrebuje $0{,}25\,\text{mol}$ kisline.« -/
theorem butanoat_razmerje (k a s w : ℝ) (hs : s = 29 / 116)
    (h : Ohranitev [(k, C3H7COOH), (a, C2H5OH)] [(s, C3H7COOC2H5), (w, H2O)]) :
    Esterifikacija C3H7COOH C2H5OH C3H7COOC2H5 ∧ k = s ∧ k = 0.25 := by
  have := (razmerje_estra k a s w h).1
  exact ⟨butanoat_ime.2.2.2, this, by rw [this, hs]; norm_num⟩

example := butanoat_razmerje 0.25 0.25 0.25 0.25 (by norm_num)
  (by intro e; cases e <;> norm_num [molAtomov, C3H7COOH, C2H5OH, C3H7COOC2H5, H2O])

/-- Etil butanoat: masa kisline.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#butanoat-masa
besedilo: »Masa kisline: $m = 0{,}25\,\text{mol} \cdot 88\,\text{g/mol} = 22\,\text{g}$.« -/
theorem butanoat_masa (m n : ℝ) (hn : n = 29 / 116) (h : m = n * M C3H7COOH) : m = 0.25 * 88 ∧ m = 22 := by
  rw [h, hn, mC3H7COOH]; norm_num

example := butanoat_masa 22 0.25 (by norm_num) (by rw [mC3H7COOH]; norm_num)

/-- Etil butanoat, odgovor.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#butanoat-odgovor
besedilo: »zmeša butanojsko kislino in etanol; kisline potrebuje $22\,\text{g}$« -/
theorem butanoat_odgovor (n : ℝ) (h : 29 = n * M C3H7COOC2H5) :
    imeEstra C2H5OH C3H7COOH = "etil butanoat" ∧ n * M C3H7COOH = 22 := by
  refine ⟨by decide, ?_⟩
  rw [(butanoat_mnozina n h).2, mC3H7COOH]; norm_num

example := butanoat_odgovor 0.25 (by rw [mC3H7COOC2H5]; norm_num)

/-- Vino: 23 g etanola je 0,5 mol, nastane 0,5 mol oziroma 30 g kisline, več kot etanola; razlika je kisik brez nastale vode.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#vino
besedilo: »$n = \dfrac{23\,\text{g}}{46\,\text{g/mol}} = 0{,}5\,\text{mol}$. Nastane $0{,}5\,\text{mol}$ kisline: $m = 0{,}5\,\text{mol} \cdot 60\,\text{g/mol} = 30\,\text{g}$. Kisline je več kot etanola, ker se nanj veže kisik iz zraka.« -/
theorem vino (n m : ℝ) (h : 23 = n * M C2H5OH) (hm : m = n * M CH3COOH) :
    n = 23 / 46 ∧ n = 0.5 ∧ m = 0.5 * 60 ∧ m = 30 ∧ 23 < m ∧ m - 23 = n * M O2 - n * M H2O := by
  rw [mC2H5OH] at h
  have h1 : n = 0.5 := by linarith
  subst h1
  rw [hm, mCH3COOH, mO2, mH2O]; norm_num

example := vino 0.5 30 (by rw [mC2H5OH]; norm_num) (by rw [mCH3COOH]; norm_num)

/-- Štirje vodiki v ocetni kislini: trije na ogljiku, eden v COOH.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#stirje-vodiki
besedilo: »Formula $\mathrm{CH_3COOH}$ ima štiri atome H« -/
theorem stirje_vodiki : CH3COOH .H = 4 ∧ CH3 .H = 3 ∧ COOH .H = 1 := ⟨rfl, rfl, rfl⟩

/-- Ime estra iz etanojske kisline in metanola.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#ime-metil-etanoat
besedilo: »Končnica -il vedno pripada alkoholu, -oat kislini: pravilno je metil etanoat.« -/
theorem ime_metil_etanoat : imeEstra CH3OH CH3COOH = "metil etanoat" ∧ imeEstra CH3OH CH3COOH ≠ "etil metanoat" ∧
    Esterifikacija CH3COOH CH3OH CH3COOCH3 := ⟨by decide, by decide, fun e => by cases e <;> rfl⟩

/-- Brez vode se masa ne ujema: ester ima za vodo manjšo maso od vsote kisline in alkohola.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#pozabljena-voda
besedilo: »Učenec sešteje molekuli v eno in masa se ne ujema. Kislina izgubi $\mathrm{{-}OH}$, alkohol $\mathrm{H}$, zato vedno nastane tudi voda.« -/
theorem pozabljena_voda (k a s : Snov) (h : Esterifikacija k a s) :
    M s = M k + M a - M H2O ∧ M s ≠ M k + M a ∧ (∀ e, OH e + vodik e = H2O e) := by
  have h1 := ohranitev_mase _ _ h
  simp only [masa, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.cast_one] at h1
  have h2 := mH2O
  exact ⟨by linarith, fun h' => by linarith, fun e => by cases e <;> rfl⟩

example := pozabljena_voda CH3COOH C2H5OH CH3COOC2H5 etil_etanoat

/-- Povzetek: vrenje.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#povzetek-vrenje
besedilo: »$\mathrm{C_2H_5OH + O_2 \rightarrow CH_3COOH + H_2O}$.« -/
theorem povzetek_vrenje : Urejena [(1, C2H5OH), (1, O2)] [(1, CH3COOH), (1, H2O)] := vrenje

/-- Povzetek: ime estra.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#povzetek-ime
besedilo: »Ime estra: alkoholni del na -il + kislinski del na -oat (etil etanoat).« -/
theorem povzetek_ime : imeEstra C2H5OH CH3COOH = "etil etanoat" ∧ imeEstra C3H7OH CH3COOH = "propil etanoat" ∧
    imeEstra C2H5OH C3H7COOH = "etil butanoat" := by decide

/-- Čepa OH in H skupaj tvorita vodo.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#cepa
besedilo: »Kislina ima čep $\mathrm{OH}$, alkohol čep $\mathrm{H}$. Ko čepa odstraniš, skupaj tvorita vodo« -/
theorem cepa : ∀ e, OH e + vodik e = H2O e := by intro e; cases e <;> rfl

/-- Butanojska kislina in etil etanoat imata isto formulo C₄H₈O₂ in isto molsko maso 88.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#izomera
besedilo: »Butanojska kislina $\mathrm{C_3H_7COOH}$ in etil etanoat $\mathrm{CH_3COOC_2H_5}$ imata isto molekulsko formulo $\mathrm{C_4H_8O_2}$ in isto molsko maso $88\,\text{g/mol}$« -/
theorem izomera : C3H7COOH = CH3COOC2H5 ∧ C3H7COOH .C = 4 ∧ C3H7COOH .H = 8 ∧ C3H7COOH .O = 2 ∧
    M C3H7COOH = 88 ∧ M CH3COOC2H5 = 88 :=
  ⟨by funext e; cases e <;> rfl, rfl, rfl, rfl, mC3H7COOH, mCH3COOC2H5⟩

/-- Trije vodiki so v skupini CH₃, eden v COOH.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#vodiki-razlaga
besedilo: »Trije vodiki so vezani na ogljik« -/
theorem vodiki_razlaga : CH3COOH .H = CH3 .H + COOH .H ∧ CH3 .H = 3 ∧ COOH .H = 1 := ⟨rfl, rfl, rfl⟩

/-- 250 g kisa: 8 · 250 = 2000 ni masa kisline; ta je manjša od mase kisa pri vsakem deležu pod 1.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#odstotek-ni-pretvorjen
besedilo: »Tako dobiš z $8 \cdot 250$, če odstotka ne pretvoriš v $0{,}08$. Masa kisline ne more biti večja od mase kisa.« -/
theorem odstotek_ni_pretvorjen (ms : ℝ) (h : ms / 250 = 8 / 100) : (8 * 250 : ℝ) = 2000 ∧ (8 / 100 : ℝ) = 0.08 ∧ ms ≠ 2000 ∧
    ∀ w mr : ℝ, 0 ≤ mr → w ≤ 1 → w * mr ≤ mr := by
  have h1 : ms = 20 := by linarith
  refine ⟨by norm_num, by norm_num, by rw [h1]; norm_num, fun w mr hm hw => ?_⟩
  nlinarith

example := (odstotek_ni_pretvorjen 20 (by norm_num)).2.2.2 0.08 250 (by norm_num) (by norm_num)

/-- 250 g kisa: deljenje da 31,25, masa pa je zmnožek deleža in mase raztopine.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#deljenje-ni-prav
besedilo: »To je $250 : 8$. Delež pomnožiš z maso raztopine, ne deliš.« -/
theorem deljenje_ni_prav (ms : ℝ) (h : ms / 250 = 8 / 100) : (250 / 8 : ℝ) = 31.25 ∧ ms = 8 / 100 * 250 ∧ ms ≠ 31.25 := by
  have h1 : ms = 20 := by linarith
  rw [h1]; norm_num

example := deljenje_ni_prav 20 (by norm_num)

/-- 250 g kisa z 8 % kisline ima 20 g kisline.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#kis-osem
besedilo: »$m_\mathrm{s} = w \cdot m_\mathrm{r} = 0{,}08 \cdot 250\,\text{g} = 20\,\text{g}$.« -/
theorem kis_osem (ms w mr : ℝ) (hr : mr = 250) (hw : w = 8 / 100) (h : w = ms / mr) : ms = w * mr ∧ ms = 0.08 * 250 ∧ ms = 20 := by
  subst hr
  have h1 : ms = 20 := by rw [hw] at h; linarith
  rw [h1, hw]; norm_num

example := kis_osem 20 0.08 250 rfl (by norm_num) (by norm_num)

/-- Pri esterifikaciji vedno nastane voda iz skupine OH kisline in vodika alkohola.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#voda-vedno
besedilo: »Voda vedno nastane: kislina odda $\mathrm{{-}OH}$, alkohol $\mathrm{H}$.« -/
theorem voda_vedno (X Y : Snov) :
    Urejena [(1, fun e => X e + OH e), (1, fun e => vodik e + Y e)] [(1, fun e => X e + Y e), (1, H2O)] ∧
    ¬ Urejena [(1, fun e => X e + OH e), (1, fun e => vodik e + Y e)] [(1, fun e => X e + Y e)] := by
  refine ⟨((nastanek_estra X Y 1).2).2 rfl, fun h => ?_⟩
  have := h .O
  simp [atomi, OH, vodik] at this

/-- Končnici v imenu: metanol da metil, etanojska kislina etanoat.
trditev: KEM-OS-9/karboksilne-kisline-in-estri#koncnici
besedilo: »Končnica -il pripada alkoholu (metanol $\rightarrow$ metil), -oat kislini (etanojska $\rightarrow$ etanoat).« -/
theorem koncnici : koren (CH3OH .C) ++ "an" ++ "ol" = "metanol" ∧ koren (CH3OH .C) ++ "il" = "metil" ∧
    imeKisline CH3COOH = "etanojska" ∧ koren (CH3COOH .C) ++ "an" ++ "oat" = "etanoat" := by decide

end Evklid.Lekcije.KEM_OS_9.KarboksilneKislineInEstri
