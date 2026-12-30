/-
vir: content/lessons/KEM-OS-8/kemijska-reakcija.md
sha256: 3e7166900b365556d9e75c20db179659eb6fec8825d7ce066f36d7c00cee55e0
Model: formula snovi je preslikava elementov v število atomov; enačba je urejena, če je na obeh straneh enako atomov vsakega elementa. Masa
strani enačbe je vsota mas vseh atomov (poljubne mase atomov `m e`), zato zakon o ohranitvi mase sledi iz ohranitve atomov (dokazano). Pri
nalogah s tehtanjem je zakon predpostavka: skupna masa pred reakcijo je enaka skupni masi po njej, skupaj s plini. Mase so realna števila v g.
Relativne atomske mase: C 12, O 16, Cu 64, H 1 (podatek lekcije oziroma zaokroženo).
Ni v Leanu: da se pri reakciji atomi ohranijo (naravni zakon; tu predpostavka `Urejena`), kaj je kemijska in kaj fizikalna sprememba, znaki reakcije, poskusi, gorenje in rjavenje kot dejstvi, sestava voska, masa litra
zraka, zgodovina, imena, simulaciji, risba.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_8.KemijskaReakcija

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | C | O | Cu

/-- Formula snovi: koliko atomov vsakega elementa je v enem delcu (molekuli ali formulski enoti). -/
abbrev Snov := El → ℕ

/-- Število atomov elementa `e` na eni strani enačbe s koeficienti. -/
def atomi (s : List (ℕ × Snov)) (e : El) : ℕ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: vsak element ima na obeh straneh enako število atomov. -/
def Urejena (L D : List (ℕ × Snov)) : Prop := ∀ e, atomi L e = atomi D e

/-- Množina (mol) atomov elementa `e` v danih množinah snovi. -/
def molAtomov (s : List (ℝ × Snov)) (e : El) : ℝ := (s.map fun p => p.1 * (p.2 e : ℝ)).sum

/-- Porabljene množine `L` in nastale množine `D` ohranijo atome vsakega elementa. -/
def Ohranitev (L D : List (ℝ × Snov)) : Prop := ∀ e, molAtomov L e = molAtomov D e

/-- Vsi elementi lekcije. -/
def vsi : List El := [.H, .C, .O, .Cu]

/-- Relativne atomske mase, zaokrožene kot v lekciji. -/
def Ar : El → ℕ
  | .H => 1
  | .C => 12
  | .O => 16
  | .Cu => 64

/-- Masa ene strani enačbe, če ima atom elementa `e` maso `m e`. -/
def masa (m : El → ℝ) (s : List (ℕ × Snov)) : ℝ := (s.map fun p => (p.1 : ℝ) * (vsi.map fun e => (p.2 e : ℝ) * m e).sum).sum

/-- Relativna molekulska masa. -/
def Mr (f : Snov) : ℕ := (vsi.map fun e => f e * Ar e).sum

/-- Ogljik C. -/
def C : Snov | .C => 1 | _ => 0
/-- Kisik O₂. -/
def O2 : Snov | .O => 2 | _ => 0
/-- Ogljikov dioksid CO₂. -/
def CO2 : Snov | .C => 1 | .O => 2 | _ => 0
/-- Vodik H₂. -/
def H2 : Snov | .H => 2 | _ => 0
/-- Voda H₂O. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Vodikov peroksid H₂O₂. -/
def H2O2 : Snov | .H => 2 | .O => 2 | _ => 0
/-- Metan CH₄. -/
def CH4 : Snov | .C => 1 | .H => 4 | _ => 0
/-- Bakrov oksid CuO. -/
def CuO : Snov | .Cu => 1 | .O => 1 | _ => 0

/-- Masa strani enačbe je vsota po elementih: število atomov krat masa atoma.
pomozno -/
theorem masa_po_elementih (m : El → ℝ) (s : List (ℕ × Snov)) : masa m s = (vsi.map fun e => (atomi s e : ℝ) * m e).sum := by
  induction s with
  | nil => simp [masa, atomi, vsi]
  | cons p s ih =>
    have h1 : masa m (p :: s) = (p.1 : ℝ) * (vsi.map fun e => (p.2 e : ℝ) * m e).sum + masa m s := by simp [masa]
    have h2 : ∀ e, atomi (p :: s) e = p.1 * p.2 e + atomi s e := fun e => by simp [atomi]
    rw [h1, ih]
    simp only [h2, vsi, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    push_cast; ring

/-- Zakon o ohranitvi mase iz ohranitve atomov.
pomozno -/
theorem ohranitev (m : El → ℝ) (L D : List (ℕ × Snov)) (h : Urejena L D) : masa m L = masa m D := by
  rw [masa_po_elementih, masa_po_elementih]
  simp only [h _]

/-- Tabela atomov pri gorenju ogljika: C 1 in 1, O 2 in 2.
besedilo-kratko: vrstica tabele
trditev: KEM-OS-8/kemijska-reakcija#tabela-kisik
besedilo: »| O | 2 | 2 |« -/
theorem tabela_kisik : atomi [(1, C), (1, O2)] .O = 2 ∧ atomi [(1, CO2)] .O = 2 ∧ atomi [(1, C), (1, O2)] .C = 1 ∧
    atomi [(1, CO2)] .C = 1 := ⟨rfl, rfl, rfl, rfl⟩

/-- Atomi med urejeno reakcijo ne nastanejo in ne izginejo: element, ki ga med reaktanti ni, ga tudi med produkti ni.
trditev: KEM-OS-8/kemijska-reakcija#novi-atomi
besedilo: »Atomi pri kemijski reakciji ne nastajajo in ne izginjajo.« -/
theorem novi_atomi (L D : List (ℕ × Snov)) (h : Urejena L D) (e : El) : atomi L e = atomi D e ∧ (atomi L e = 0 → atomi D e = 0) :=
  ⟨h e, fun h0 => by rw [← h e, h0]⟩

example := (novi_atomi [(1, C), (1, O2)] [(1, CO2)] (by intro e; cases e <;> rfl) .Cu).2 rfl

/-- Če je atomov vsake vrste enako, je za vsako izbiro mas atomov enaka tudi skupna masa.
trditev: KEM-OS-8/kemijska-reakcija#enaka-masa
besedilo: »Če je atomov vsake vrste pred reakcijo in po njej enako, je enaka tudi skupna masa« -/
theorem enaka_masa (m : El → ℝ) (L D : List (ℕ × Snov)) (h : ∀ e, atomi L e = atomi D e) : masa m L = masa m D := ohranitev m L D h

example := enaka_masa (fun _ => 1) [(1, C), (1, O2)] [(1, CO2)] (by intro e; cases e <;> rfl)

/-- Zakon o ohranitvi mase za urejeno reakcijo.
trditev: KEM-OS-8/kemijska-reakcija#zakon
besedilo: »$$m(\text{reaktantov}) = m(\text{produktov})$$« -/
theorem zakon (m : El → ℝ) (L D : List (ℕ × Snov)) (h : Urejena L D) : masa m L = masa m D := ohranitev m L D h

example := zakon (fun _ => 1) [(2, H2), (1, O2)] [(2, H2O)] (by intro e; cases e <;> rfl)

/-- Premisli: bakrena žica po gretju je težja natanko za maso vezanega kisika.
trditev: KEM-OS-8/kemijska-reakcija#zica
besedilo: »Težja. Na baker se je vezal kisik iz zraka, zato plast bakrovega oksida tehta več kot baker, iz katerega je nastala.« -/
theorem zica (baker kisik oksid : ℝ) (h : baker + kisik = oksid) (hk : 0 < kisik) : baker < oksid ∧ oksid - baker = kisik := by
  constructor <;> linarith

example := zica 6.4 1.6 8 (by norm_num) (by norm_num)

/-- Enačba C + O₂ → CO₂ je urejena.
trditev: KEM-OS-8/kemijska-reakcija#ogljik
besedilo: »$$\mathrm{C} + \mathrm{O_2} \longrightarrow \mathrm{CO_2}$$« -/
theorem ogljik : Urejena [(1, C), (1, O2)] [(1, CO2)] := by intro e; cases e <;> rfl

/-- Levo 2 atoma O, desno le 1: enačba H₂ + O₂ → H₂O ni urejena; s koeficienti jo uredimo.
trditev: KEM-OS-8/kemijska-reakcija#neurejena-voda
besedilo: »Levo sta 2 atoma O, desno le 1.« -/
theorem neurejena_voda : atomi [(1, H2), (1, O2)] .O = 2 ∧ atomi [(1, H2O)] .O = 1 ∧ ¬ Urejena [(1, H2), (1, O2)] [(1, H2O)] :=
  ⟨rfl, rfl, fun h => absurd (h .O) (by decide)⟩

/-- Urejena enačba vode z najmanjšimi celimi koeficienti 2, 1, 2.
trditev: KEM-OS-8/kemijska-reakcija#voda
besedilo: »$$2\,\mathrm{H_2} + \mathrm{O_2} \longrightarrow 2\,\mathrm{H_2O}$$« -/
theorem voda : Urejena [(2, H2), (1, O2)] [(2, H2O)] ∧
    ∀ a b c : ℕ, Urejena [(a, H2), (b, O2)] [(c, H2O)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 1 * k ∧ c = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have hH := h .H
    have hO := h .O
    simp [atomi, H2, O2, H2O] at hH hO
    exact ⟨c / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, H2, O2, H2O] <;> ring

/-- Levo 4 H in 2 O, desno 2 · 2 = 4 H in 2 · 1 = 2 O.
trditev: KEM-OS-8/kemijska-reakcija#voda-atomi
besedilo: »Levo so zdaj 4 atomi H in 2 atoma O, desno $2 \cdot 2 = 4$ atomi H in $2 \cdot 1 = 2$ atoma O. Taka enačba je **urejena**.« -/
theorem voda_atomi : atomi [(2, H2), (1, O2)] .H = 4 ∧ atomi [(2, H2), (1, O2)] .O = 2 ∧ atomi [(2, H2O)] .H = 2 * 2 ∧ 2 * 2 = 4 ∧
    atomi [(2, H2O)] .O = 2 * 1 ∧ 2 * 1 = 2 ∧ Urejena [(2, H2), (1, O2)] [(2, H2O)] := ⟨rfl, rfl, rfl, rfl, rfl, rfl, voda.1⟩

/-- Iz dveh molekul vodika nastaneta natanko dve molekuli vode.
trditev: KEM-OS-8/kemijska-reakcija#dve-molekuli
besedilo: »*Hitro preverjanje:* koliko molekul vode nastane po tej enačbi iz dveh molekul vodika? *(Dve.)*« -/
theorem dve_molekuli (b c : ℕ) (h : Urejena [(2, H2), (b, O2)] [(c, H2O)]) : c = 2 := by
  obtain ⟨k, h1, -, h3⟩ := (voda.2 2 b c).1 h; omega

example := dve_molekuli 1 2 voda.1

/-- Primer 2: za bakrov oksid iz bakra in kisika: 2 Cu + O₂ → 2 CuO ohrani maso pri poljubnih masah atomov.
trditev: KEM-OS-8/kemijska-reakcija#primer2-zakon
besedilo: »Reaktanta sta baker in kisik, produkt je bakrov oksid, zato velja $m(\text{baker}) + m(\text{kisik}) = m(\text{bakrov oksid})$.« -/
theorem primer2_zakon (m : El → ℝ) (Cu : Snov) (h : Cu = fun e => match e with | .Cu => 1 | _ => 0) :
    masa m [(2, Cu)] + masa m [(1, O2)] = masa m [(2, CuO)] := by
  have h1 : Urejena [(2, Cu), (1, O2)] [(2, CuO)] := by subst h; intro e; cases e <;> rfl
  have h2 := ohranitev m _ _ h1
  rw [← h2]; simp [masa]

example := primer2_zakon (fun _ => 1) _ rfl

/-- Primer 2: zakon z vstavljenima masama bakra in oksida.
trditev: KEM-OS-8/kemijska-reakcija#primer2-vstavljeno
besedilo: »Vstavimo znane mase: $6{,}4\,\text{g} + m(\text{kisik}) = 8{,}0\,\text{g}$.« -/
theorem primer2_vstavljeno (baker kisik oksid : ℝ) (h : baker + kisik = oksid) (h1 : baker = 6.4) (h2 : oksid = 8.0) :
    6.4 + kisik = 8.0 := by rw [← h1, ← h2]; exact h

example := primer2_vstavljeno 6.4 1.6 8 (by norm_num) rfl (by norm_num)

/-- Primer 2: iz 6,4 + m = 8,0 sledi m = 8,0 - 6,4 = 1,6 (in obratno).
trditev: KEM-OS-8/kemijska-reakcija#primer2-kisik
besedilo: »Neznano maso dobimo z odštevanjem: $m(\text{kisik}) = 8{,}0\,\text{g} - 6{,}4\,\text{g} = 1{,}6\,\text{g}$.« -/
theorem primer2_kisik (m : ℝ) : (6.4 + m = 8.0 ↔ m = 8.0 - 6.4) ∧ (8.0 - 6.4 : ℝ) = 1.6 := by
  norm_num
  constructor <;> intro h <;> linarith

/-- Primer 2, preverjanje: 6,4 + 1,6 = 8,0.
trditev: KEM-OS-8/kemijska-reakcija#primer2-preverjanje
besedilo: »Preverimo: $6{,}4 + 1{,}6 = 8{,}0$. ✓« -/
theorem primer2_preverjanje : (6.4 + 1.6 : ℝ) = 8.0 := by norm_num

/-- Primer 2, odgovor: vezalo se je 1,6 g kisika, oksid je težji od bakra.
trditev: KEM-OS-8/kemijska-reakcija#primer2
besedilo: »Odgovor: na baker se je vezalo $1{,}6\,\text{g}$ kisika iz zraka, zato je oksid težji od bakra.« -/
theorem primer2 (baker kisik oksid : ℝ) (h : baker + kisik = oksid) (h1 : baker = 6.4) (h2 : oksid = 8) :
    kisik = 1.6 ∧ baker < oksid := by
  subst h1 h2; constructor <;> linarith

example := primer2 6.4 1.6 8 (by norm_num) rfl rfl

/-- Primer 3, obrazec: iz zakona (vse, kar je bilo, je v kozarcu ali je ušlo) sledi `m(plina) = m₁ - m₂`.
trditev: KEM-OS-8/kemijska-reakcija#primer3-obrazec
besedilo: »$m(\text{reaktantov}) = m(\text{produktov})$; ušli plin: $m(\text{plina}) = m_1 - m_2$« -/
theorem primer3_obrazec (m₁ m₂ plin : ℝ) (h : m₁ = m₂ + plin) : plin = m₁ - m₂ := by linarith

example := primer3_obrazec 215 214.4 0.6 (by norm_num)

/-- Primer 3: 215,0 - 214,4 = 0,6 g plina.
trditev: KEM-OS-8/kemijska-reakcija#primer3-plin
besedilo: »Razlika je masa ušlega plina: $m(\text{plina}) = 215{,}0\,\text{g} - 214{,}4\,\text{g} = 0{,}6\,\text{g}$« -/
theorem primer3_plin (m₁ m₂ plin : ℝ) (h : m₁ = m₂ + plin) (h1 : m₁ = 215) (h2 : m₂ = 214.4) :
    plin = 215 - 214.4 ∧ plin = 0.6 := by
  subst h1 h2; constructor <;> linarith

example := primer3_plin 215 214.4 0.6 (by norm_num) rfl rfl

/-- Primer 3 a: masa ni izginila, le ni več v kozarcu: vsebina in plin skupaj tehtata toliko kot prej.
trditev: KEM-OS-8/kemijska-reakcija#primer3-usel
besedilo: »a) V zrak je ušlo $0{,}6\,\text{g}$ plina. Masa ni izginila, le odšla je iz kozarca.« -/
theorem primer3_usel (m₂ plin : ℝ) (h : 215 = m₂ + plin) (h2 : m₂ = 214.4) : plin = 0.6 ∧ m₂ + plin = 215 := by
  constructor <;> linarith

example := primer3_usel 214.4 0.6 (by norm_num) rfl

/-- Primer 3 b: v zaprti plastenki ne uide nič, zato tehtnica kaže enako.
trditev: KEM-OS-8/kemijska-reakcija#primer3-plastenka
besedilo: »$228{,}0\,\text{g}$. Plin ostane v plastenki, zato tehtnica tehta vse produkte. Skupna masa se ne spremeni, kot pravi zakon o ohranitvi mase.« -/
theorem primer3_plastenka (m₁ m₂ plin : ℝ) (h : m₁ = m₂ + plin) (h0 : plin = 0) (h1 : m₁ = 228) : m₂ = 228 := by linarith

example := primer3_plastenka 228 228 0 (by norm_num) rfl rfl

/-- Napaka »pri gorenju masa izgine«: plini tehtajo več kot vosek (drva), ker se jim je pridružil kisik.
trditev: KEM-OS-8/kemijska-reakcija#napaka-gorenje
besedilo: »Če bi jih ujel, bi tehtali celo več kot vosek oziroma drva, ker se jim je pridružil kisik iz zraka.« -/
theorem napaka_gorenje (gorivo kisik produkti : ℝ) (h : gorivo + kisik = produkti) (hk : 0 < kisik) : gorivo < produkti := by linarith

example := napaka_gorenje 20 60 80 (by norm_num) (by norm_num)

/-- Napaka »novi atomi«: urejenost pomeni enako število atomov vsake vrste levo in desno.
trditev: KEM-OS-8/kemijska-reakcija#napaka-atomi
besedilo: »preštej atome vsake vrste levo in desno, števili morata biti enaki.« -/
theorem napaka_atomi : (∀ e, atomi [(2, H2), (1, O2)] e = atomi [(2, H2O)] e) ∧ ∀ L D : List (ℕ × Snov), Urejena L D →
    ∀ e, atomi L e = atomi D e := ⟨voda.1, fun _ _ h => h⟩

example := napaka_atomi.2 [(1, C), (1, O2)] [(1, CO2)] ogljik

/-- Povzetek: ohranitev mase, ker se atomi le preuredijo.
trditev: KEM-OS-8/kemijska-reakcija#povzetek-masa
besedilo: »masa reaktantov je enaka masi produktov, ker se atomi le preuredijo.« -/
theorem povzetek_masa (m : El → ℝ) (L D : List (ℕ × Snov)) (h : Urejena L D) : masa m L = masa m D := ohranitev m L D h

example := povzetek_masa (fun _ => 1) [(1, C), (1, O2)] [(1, CO2)] ogljik

/-- Povzetek: v odprti posodi masa pade, če plin uide, in naraste, če se veže kisik.
trditev: KEM-OS-8/kemijska-reakcija#povzetek-odprta
besedilo: »v odprti posodi masa navidezno pade, ker plin uide, ali naraste, ker se veže kisik iz zraka.« -/
theorem povzetek_odprta (prej potem uide vezan : ℝ) (h : prej + vezan = potem + uide) :
    (vezan = 0 → 0 < uide → potem < prej) ∧ (uide = 0 → 0 < vezan → prej < potem) := by
  constructor <;> intro h1 h2 <;> linarith

example := (povzetek_odprta 215 214.4 0.6 0 (by norm_num)).1 rfl (by norm_num)
example := (povzetek_odprta 6.4 8 0 1.6 (by norm_num)).2 rfl (by norm_num)

/-- Slika: levo 4 H in 2 O, desno prav tako, zato je masa enaka.
trditev: KEM-OS-8/kemijska-reakcija#slika
besedilo: »Levo so 4 kroglice H in 2 kroglici O, desno prav tako. Kroglice so se le drugače povezale, zato je masa na obeh straneh enaka.« -/
theorem slika (m : El → ℝ) : atomi [(2, H2), (1, O2)] .H = 4 ∧ atomi [(2, H2), (1, O2)] .O = 2 ∧ atomi [(2, H2O)] .H = 4 ∧
    atomi [(2, H2O)] .O = 2 ∧ masa m [(2, H2), (1, O2)] = masa m [(2, H2O)] := ⟨rfl, rfl, rfl, rfl, ohranitev m _ _ voda.1⟩

/-- Gorenje metana: koeficienti 1, 2, 1, 2 uredijo vse elemente hkrati.
trditev: KEM-OS-8/kemijska-reakcija#metan
besedilo: »Pri gorenju metana nastavi koeficiente $1, 2, 1, 2$ in opazuj, da se ✓ pokaže pri vseh elementih hkrati.« -/
theorem metan : Urejena [(1, CH4), (2, O2)] [(1, CO2), (2, H2O)] := by intro e; cases e <;> rfl

/-- Dve molekuli vodika reagirata z eno molekulo kisika in nastaneta dve molekuli vode.
trditev: KEM-OS-8/kemijska-reakcija#koeficienti
besedilo: »V enačbi $2\,\mathrm{H_2} + \mathrm{O_2} \longrightarrow 2\,\mathrm{H_2O}$ dve molekuli vodika reagirata z eno molekulo kisika in nastaneta dve molekuli vode.« -/
theorem koeficienti (b c : ℕ) : Urejena [(2, H2), (b, O2)] [(c, H2O)] ↔ b = 1 ∧ c = 2 := by
  rw [voda.2 2 b c]
  constructor
  · rintro ⟨k, h1, h2, h3⟩; omega
  · rintro ⟨rfl, rfl⟩; exact ⟨1, rfl, rfl, rfl⟩

/-- Mase v enačbi: Mr(CO₂) = 12 + 2 · 16 = 44 in 12 g + 32 g = 44 g; v CuO je na 64 delov bakra 16 delov kisika, 6,4 : 1,6 = 64 : 16.
trditev: KEM-OS-8/kemijska-reakcija#mase-v-enacbi
besedilo: »**Preverjanje mase v enačbi.** Pri ogljiku in kisiku: z relativnimi atomskimi masami $A_r(\mathrm{C}) = 12$ in $A_r(\mathrm{O}) = 16$ je relativna molekulska masa $\mathrm{CO_2}$ enaka $12 + 2 \cdot 16 = 44$. Iz $12\,\text{g}$ ogljika in $32\,\text{g}$ kisika zato nastane $44\,\text{g}$ ogljikovega dioksida. Podobno pri primeru 2: $A_r(\mathrm{Cu}) \approx 64$, zato je v bakrovem oksidu ($\mathrm{CuO}$) na vsakih $64$ delov mase bakra $16$ delov kisika. Ker je $6{,}4 : 1{,}6 = 64 : 16$, se s $6{,}4\,\text{g}$ bakra veže prav $1{,}6\,\text{g}$ kisika.« -/
theorem mase_v_enacbi (kisik : ℝ) (h : 6.4 / kisik = (Ar .Cu : ℝ) / Ar .O) (h0 : kisik ≠ 0) : Mr CO2 = 12 + 2 * 16 ∧ 12 + 2 * 16 = 44 ∧
    Mr C + Mr O2 = 12 + 32 ∧ 12 + 32 = 44 ∧ CuO .Cu * Ar .Cu = 64 ∧ CuO .O * Ar .O = 16 ∧ (6.4 / 1.6 : ℝ) = 64 / 16 ∧ kisik = 1.6 := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, by norm_num, ?_⟩
  simp only [Ar] at h
  rw [div_eq_div_iff h0 (by norm_num)] at h
  push_cast at h; linarith

example := mase_v_enacbi 1.6 (by norm_num [Ar]) (by norm_num)

/-- Kviz 1, ena molekula vode: 2 atoma H in 1 atom O bi izginili.
trditev: KEM-OS-8/kemijska-reakcija#kviz1-izginili
besedilo: »Tu bi 2 atoma H in 1 atom O izginili. Atomi pri reakciji ne izginjajo.« -/
theorem kviz1_izginili : atomi [(2, H2), (1, O2)] .H = atomi [(1, H2O)] .H + 2 ∧
    atomi [(2, H2), (1, O2)] .O = atomi [(1, H2O)] .O + 1 := ⟨rfl, rfl⟩

/-- Kviz 1, dve molekuli H₂O₂: 2 atoma O bi nastala iz nič.
trditev: KEM-OS-8/kemijska-reakcija#kviz1-nastali
besedilo: »Tu bi 2 atoma O nastala iz nič. Pri reakciji ne nastajajo novi atomi.« -/
theorem kviz1_nastali : atomi [(2, H2O2)] .O = atomi [(2, H2), (1, O2)] .O + 2 ∧ atomi [(2, H2O2)] .H = atomi [(2, H2), (1, O2)] .H :=
  ⟨rfl, rfl⟩

/-- Kviz 1: levo in desno 4 atomi H in 2 atoma O, masi sta enaki.
trditev: KEM-OS-8/kemijska-reakcija#kviz1
besedilo: »Atomi se le preuredijo: levo in desno so 4 atomi H in 2 atoma O. Zato je masa produktov enaka masi reaktantov.« -/
theorem kviz1 (m : El → ℝ) : (atomi [(2, H2), (1, O2)] .H = 4 ∧ atomi [(2, H2O)] .H = 4) ∧
    (atomi [(2, H2), (1, O2)] .O = 2 ∧ atomi [(2, H2O)] .O = 2) ∧ masa m [(2, H2O)] = masa m [(2, H2), (1, O2)] :=
  ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩, (ohranitev m _ _ voda.1).symm⟩

/-- Kviz 3: produkti tehtajo toliko kot vosek in kisik skupaj, torej ne natanko 20 g.
trditev: KEM-OS-8/kemijska-reakcija#kviz3-kisik
besedilo: »Produkti tehtajo toliko kot vosek in kisik skupaj.« -/
theorem kviz3_kisik (vosek kisik produkti : ℝ) (h : vosek + kisik = produkti) (hv : vosek = 20) (hk : 0 < kisik) :
    produkti = 20 + kisik ∧ produkti ≠ 20 := by
  subst hv; exact ⟨h.symm, by linarith [h] |> fun h1 : 20 < produkti => h1.ne'⟩

example := kviz3_kisik 20 60 80 (by norm_num) rfl (by norm_num)

/-- Kviz 3: ker kisik prispeva svojo maso, produkti tehtajo več kot sveča.
trditev: KEM-OS-8/kemijska-reakcija#kviz3
besedilo: »Masa voska in kisika skupaj je enaka masi produktov. Kisik prispeva svojo maso, zato produkti tehtajo več kot sama sveča« -/
theorem kviz3 (vosek kisik produkti : ℝ) (h : vosek + kisik = produkti) (hk : 0 < kisik) : vosek < produkti := by linarith

example := kviz3 20 60 80 (by norm_num) (by norm_num)

/-- Kviz 4: enako število atomov vsake vrste, vsak s svojo maso, da enako skupno maso.
trditev: KEM-OS-8/kemijska-reakcija#kviz4
besedilo: »Število atomov vsake vrste se ne spremeni, vsak atom pa ima svojo maso. Zato je skupna masa enaka.« -/
theorem kviz4 (m : El → ℝ) (L D : List (ℕ × Snov)) (h : ∀ e, atomi L e = atomi D e) : masa m L = masa m D := ohranitev m L D h

example := kviz4 (fun _ => 1) [(1, C), (1, O2)] [(1, CO2)] ogljik

/-- Kviz 5, napačni odgovor 28: razlika 32 - 4; prava je vsota.
trditev: KEM-OS-8/kemijska-reakcija#kviz5-razlika
besedilo: »To je razlika mas. Voda je reaktant, zato je njena masa enaka vsoti mas obeh produktov.« -/
theorem kviz5_razlika (voda : ℝ) (h : voda = 4 + 32) : (32 - 4 : ℝ) = 28 ∧ voda ≠ 28 := by subst h; norm_num

example := kviz5_razlika 36 (by norm_num)

/-- Kviz 5: masa vode je 4 + 32 = 36 g; razmerje 4 : 32 ustreza enačbi 2 H₂O → 2 H₂ + O₂.
trditev: KEM-OS-8/kemijska-reakcija#kviz5
besedilo: »Masa reaktanta je enaka masi produktov: $4\,\text{g} + 32\,\text{g} = 36\,\text{g}$ vode.« -/
theorem kviz5 (voda vodik kisik : ℝ) (h : voda = vodik + kisik) (h1 : vodik = 4) (h2 : kisik = 32) :
    voda = 4 + 32 ∧ voda = 36 ∧ 2 * Mr H2 = 4 ∧ Mr O2 = 32 ∧ 2 * Mr H2O = 36 := by
  subst h1 h2 h; exact ⟨rfl, by norm_num, rfl, rfl, rfl⟩

example := kviz5 36 4 32 (by norm_num) rfl rfl

end Evklid.Lekcije.KEM_OS_8.KemijskaReakcija
