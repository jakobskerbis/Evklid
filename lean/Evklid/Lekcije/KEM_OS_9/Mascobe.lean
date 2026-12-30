/-
vir: content/lessons/KEM-OS-9/mascobe.md
sha256: fe7a665cc19b61f909d59c56aeac8d3501ec620fc6cd527bab256558b65770b1
Model: molekula je preslikava elementov v število atomov, molska masa (g/mol, realno število) je vsota atomskih mas iz lekcije (za
natrij, ki ga lekcija ne navaja, masa ni uporabljena). Enačba je urejena, če ima vsak element na obeh straneh enako atomov. Maščobna
kislina je nerazvejana in brez obročev: molekula s `C` ogljiki in `D` dvojnimi vezmi (skupaj s C=O) ima `2C + 2 - 2D` vodikov.
Energija je v kJ, energijska vrednost v kJ/g, masa v g. Plavanje: Arhimedov zakon, gostota vode 1 g/cm³. Približki so dokazani z mejami,
ki ustrezajo zapisanim mestom.
Ni v Leanu: agregatno stanje in zlaganje repov, topnost, nevtralnost, poskusi z bromovico in papirjem, izvor in pomen maščob v
telesu, milo in membrane, energijski vrednosti 38 in 17 kJ/g (izmerjeni), risba črke E; definicija energijske vrednosti.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_9.Mascobe

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | C | O | Na

/-- Formula snovi: koliko atomov vsakega elementa je v enem delcu (molekuli ali formulski enoti). -/
abbrev Snov := El → ℕ

/-- Vsi elementi lekcije. -/
def vsi : List El := [.H, .C, .O, .Na]

/-- Relativne atomske mase, zaokrožene kot v lekciji. -/
noncomputable def Ar : El → ℝ
  | .H => 1
  | .C => 12
  | .O => 16
  | .Na => 23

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

/-- Glicerol CH₂OH–CHOH–CH₂OH, sestavljen iz skupin. -/
def glicerol : Snov | .C => 1 + 1 + 1 | .H => 3 + 2 + 3 | .O => 1 + 1 + 1 | _ => 0
/-- Palmitinska kislina C₁₅H₃₁COOH. -/
def palmitinska : Snov | .C => 15 + 1 | .H => 31 + 1 | .O => 2 | _ => 0
/-- Stearinska kislina C₁₇H₃₅COOH. -/
def stearinska : Snov | .C => 17 + 1 | .H => 35 + 1 | .O => 2 | _ => 0
/-- Oleinska kislina C₁₇H₃₃COOH. -/
def oleinska : Snov | .C => 17 + 1 | .H => 33 + 1 | .O => 2 | _ => 0
/-- Tristearin C₅₇H₁₁₀O₆. -/
def tristearin : Snov | .C => 57 | .H => 110 | .O => 6 | _ => 0
/-- Maščoba s tremi oleinskimi kislinami C₅₇H₁₀₄O₆. -/
def triolein : Snov | .C => 57 | .H => 104 | .O => 6 | _ => 0
/-- Voda H₂O. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Vodik H₂. -/
def H2 : Snov | .H => 2 | _ => 0
/-- Natrijev hidroksid NaOH. -/
def NaOH : Snov | .Na => 1 | .O => 1 | .H => 1 | _ => 0
/-- Natrijev stearat C₁₇H₃₅COONa. -/
def stearat : Snov | .C => 18 | .H => 35 | .O => 2 | .Na => 1

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mglicerol : M glicerol = 92 := by norm_num [M, vsi, Ar, glicerol]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mstearinska : M stearinska = 284 := by norm_num [M, vsi, Ar, stearinska]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mtristearin : M tristearin = 890 := by norm_num [M, vsi, Ar, tristearin]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mH2O : M H2O = 18 := by norm_num [M, vsi, Ar, H2O]

/-- Število vodikov v molekuli brez obročev z `D` dvojnimi vezmi: `H = 2C + 2 - 2D`. -/
def DvojneVezi (f : Snov) (D : ℕ) : Prop := f .H + 2 * D = 2 * f .C + 2

/-- Nastanek maščobe `v` iz glicerola in treh molekul kisline `k`: na vsaki od treh vezi odide voda. -/
def Mascoba (k v : Snov) : Prop := Urejena [(1, glicerol), (3, k)] [(1, v), (3, H2O)]

/-- Tristearin nastane iz glicerola in stearinske kisline.
pomozno -/
theorem tristearin_nastanek : Mascoba stearinska tristearin := by intro e; cases e <;> rfl

/-- Molska masa maščobe iz ohranitve mase.
pomozno -/
theorem mascoba_masa (k v : Snov) (h : Mascoba k v) : M v = M glicerol + 3 * M k - 3 * M H2O := by
  have := ohranitev_mase _ _ h
  simp only [masa, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at this
  norm_num at this
  linarith

/-- Molska masa glicerola.
trditev: KEM-OS-9/mascobe#glicerol-masa
besedilo: »Molska masa je $92\,\text{g/mol}$.« -/
theorem glicerol_masa : M glicerol = 3 * 12 + 8 * 1 + 3 * 16 ∧ M glicerol = 92 := by rw [mglicerol]; norm_num

/-- Palmitinska kislina: poleg vezi C=O v skupini COOH nima dvojnih vezi (C=C jih je 0).
trditev: KEM-OS-9/mascobe#palmitinska
besedilo: »| palmitinska | $\mathrm{C_{15}H_{31}COOH}$ | $0$ |« -/
theorem palmitinska_vezi (d : ℕ) : DvojneVezi palmitinska (d + 1) ↔ d = 0 := by
  simp only [DvojneVezi, palmitinska]; omega

/-- Stearinska kislina: 0 dvojnih vezi C=C.
trditev: KEM-OS-9/mascobe#stearinska
besedilo: »| stearinska | $\mathrm{C_{17}H_{35}COOH}$ | $0$ |« -/
theorem stearinska_vezi (d : ℕ) : DvojneVezi stearinska (d + 1) ↔ d = 0 := by
  simp only [DvojneVezi, stearinska]; omega

/-- Oleinska kislina: ena dvojna vez C=C.
trditev: KEM-OS-9/mascobe#oleinska
besedilo: »| oleinska | $\mathrm{C_{17}H_{33}COOH}$ | $1$ |« -/
theorem oleinska_vezi (d : ℕ) : DvojneVezi oleinska (d + 1) ↔ d = 1 := by
  simp only [DvojneVezi, oleinska]; omega

/-- Dodatna dvojna vez pri enakem številu ogljikov pomeni dva vodika manj, pri kislinah in pri alkenih.
trditev: KEM-OS-9/mascobe#dva-vodika-manj
besedilo: »(Ker ima eno dvojno vez; tako ima tudi alken manj vodika kot alkan.)« -/
theorem dva_vodika_manj : stearinska .H = oleinska .H + 2 ∧ ∀ (f g : Snov) (D : ℕ), f .C = g .C → DvojneVezi f D →
    DvojneVezi g (D + 1) → f .H = g .H + 2 := by
  refine ⟨rfl, fun f g D hC hf hg => ?_⟩
  simp only [DvojneVezi] at hf hg
  omega

example := dva_vodika_manj.2 stearinska oleinska 1 rfl rfl rfl

/-- Glicerol in tri molekule poljubne kisline CₙHₕO₂ dajo maščobo C₃ₙ₊₃H₃ₕ₊₂O₆ in tri vode; druge koeficiente vode atomi izključijo.
trditev: KEM-OS-9/mascobe#nastanek-mascobe
besedilo: »$$\text{glicerol} + 3\ \text{maščobne kisline} \rightarrow \text{maščoba} + 3\,\mathrm{H_2O}$$« -/
theorem nastanek_mascobe (n h w : ℕ) (k v : Snov) (hk : k = fun | .C => n | .H => h | .O => 2 | _ => 0)
    (hv : v = fun | .C => 3 * n + 3 | .H => 3 * h + 2 | .O => 6 | _ => 0) :
    Urejena [(1, glicerol), (3, k)] [(1, v), (w, H2O)] ↔ w = 3 := by
  subst hk hv
  constructor
  · intro H
    have := H .O
    simp [atomi, glicerol, H2O] at this
    omega
  · rintro rfl e
    cases e <;> simp [atomi, glicerol, H2O] <;> ring

example := nastanek_mascobe 18 36 3 _ _ rfl rfl

/-- Olje z več dvojnimi vezmi na gram (`d₁ > d₂`) porabi enako množino broma `b` pri manjši masi, in obratno.
trditev: KEM-OS-9/mascobe#bromovica
besedilo: »Sončnično olje ima v enaki količini več dvojnih vezi, zato manj olja porabi ves brom.« -/
theorem bromovica (d₁ d₂ m₁ m₂ b : ℝ) (hb : 0 < b) (h₁ : 0 < d₁) (h₂ : 0 < d₂) (e₁ : b = m₁ * d₁) (e₂ : b = m₂ * d₂) :
    d₂ < d₁ ↔ m₁ < m₂ := by
  have k₁ : m₁ = b / d₁ := by rw [e₁, mul_div_cancel_right₀ _ h₁.ne']
  have k₂ : m₂ = b / d₂ := by rw [e₂, mul_div_cancel_right₀ _ h₂.ne']
  rw [k₁, k₂, div_lt_div_iff_of_pos_left hb h₁ h₂]

example := bromovica 3 1 2 6 6 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Olje z gostoto 0,9 je redkejše od vode, zato po Arhimedovem zakonu (masa olja je masa izpodrinjene vode) ni v celoti potopljeno.
trditev: KEM-OS-9/mascobe#olje-plava
besedilo: »Gostota olja je okoli $0{,}9\,\text{g/cm}^3$, manj kot gostota vode, zato olje plava.« -/
theorem olje_plava (V U : ℝ) (hV : 0 < V) (h : 0.9 * V = 1 * U) : (0.9 : ℝ) < 1 ∧ U < V := by
  constructor
  · norm_num
  · linarith

example := olje_plava 10 9 (by norm_num) (by norm_num)

/-- Energija maščob v ploščici.
trditev: KEM-OS-9/mascobe#ploscica-energija
besedilo: »$E = 15 \cdot 38 = 570$, v $\text{kJ}$.« -/
theorem ploscica_energija (E m : ℝ) (hm : m = 15) (h : E = m * 38) : E = 15 * 38 ∧ E = 570 := by
  rw [h, hm]; norm_num

example := ploscica_energija 570 15 rfl (by norm_num)

/-- Energija maščob v ploščici, odgovor.
trditev: KEM-OS-9/mascobe#ploscica-odgovor
besedilo: »Odgovor: maščobe v ploščici dajo približno $570\,\text{kJ}$ energije.« -/
theorem ploscica_odgovor (E m : ℝ) (hm : m = 15) (h : E = m * 38) : E = 570 := (ploscica_energija E m hm h).2

example := ploscica_odgovor 570 15 rfl (by norm_num)

/-- Obrazec za molsko maso maščobe, posledica ohranitve mase.
trditev: KEM-OS-9/mascobe#mascoba-obrazec
besedilo: »$M = M(\text{glicerol}) + 3 \cdot M(\text{kislina}) - 3 \cdot M(\mathrm{H_2O})$« -/
theorem mascoba_obrazec (k v : Snov) (h : Mascoba k v) : M v = M glicerol + 3 * M k - 3 * M H2O := mascoba_masa k v h

example := mascoba_obrazec stearinska tristearin tristearin_nastanek

/-- Molska masa stearinske kisline.
trditev: KEM-OS-9/mascobe#tristearin-kislina
besedilo: »Molska masa kisline: $18 \cdot 12 + 36 \cdot 1 + 2 \cdot 16 = 284$, v $\text{g/mol}$.« -/
theorem tristearin_kislina : M stearinska = 18 * 12 + 36 * 1 + 2 * 16 ∧ M stearinska = 284 := by rw [mstearinska]; norm_num

/-- Tri molekule kisline.
trditev: KEM-OS-9/mascobe#tristearin-tri-kisline
besedilo: »Tri kisline: $3 \cdot 284 = 852$.« -/
theorem tristearin_tri_kisline : 3 * M stearinska = 3 * 284 ∧ 3 * M stearinska = 852 := by rw [mstearinska]; norm_num

/-- Tri vode.
trditev: KEM-OS-9/mascobe#tristearin-voda
besedilo: »Pri treh estrskih vezeh odidejo tri vode: $3 \cdot 18 = 54$.« -/
theorem tristearin_voda (w : ℕ) (h : Urejena [(1, glicerol), (3, stearinska)] [(1, tristearin), (w, H2O)]) :
    w = 3 ∧ w * M H2O = 3 * 18 ∧ w * M H2O = 54 := by
  have := h .O
  simp [atomi, glicerol, H2O, stearinska, tristearin] at this
  have : w = 3 := by omega
  subst this
  rw [mH2O]; norm_num

example := tristearin_voda 3 tristearin_nastanek

/-- Molska masa tristearina.
trditev: KEM-OS-9/mascobe#tristearin-masa
besedilo: »$M = 92 + 852 - 54 = 890$.« -/
theorem tristearin_masa (v : Snov) (h : Mascoba stearinska v) : M v = 92 + 852 - 54 ∧ M v = 890 := by
  rw [mascoba_masa _ _ h, mglicerol, mstearinska, mH2O]; norm_num

example := tristearin_masa tristearin tristearin_nastanek

/-- Tristearin, odgovor: molska masa in formula, ki jo določi ohranitev atomov.
trditev: KEM-OS-9/mascobe#tristearin-odgovor
besedilo: »Odgovor: tristearin ima molsko maso $890\,\text{g/mol}$ (formula $\mathrm{C_{57}H_{110}O_6}$).« -/
theorem tristearin_odgovor (v : Snov) (h : Mascoba stearinska v) : M v = 890 ∧ v .C = 57 ∧ v .H = 110 ∧ v .O = 6 ∧ v .Na = 0 := by
  have hC := h .C; have hH := h .H; have hO := h .O; have hN := h .Na
  simp [atomi, glicerol, H2O, stearinska] at hC hH hO hN
  exact ⟨(tristearin_masa v h).2, by omega, by omega, by omega, by omega⟩

example := tristearin_odgovor tristearin tristearin_nastanek

/-- Obrazca za maso iz energije in razliko mas za `t` dni.
trditev: KEM-OS-9/mascobe#hrana-obrazec
besedilo: »$m = \dfrac{E}{e}$, $\Delta m = (m_{\text{oh}} - m_{\text{m}}) \cdot t$« -/
theorem hrana_obrazec (E em eoh mm moh t : ℝ) (h₁ : 0 < em) (h₂ : 0 < eoh) (k₁ : E = mm * em) (k₂ : E = moh * eoh) :
    mm = E / em ∧ moh = E / eoh ∧ moh * t - mm * t = (moh - mm) * t :=
  ⟨by rw [k₁, mul_div_cancel_right₀ _ h₁.ne'], by rw [k₂, mul_div_cancel_right₀ _ h₂.ne'], by ring⟩

example := hrana_obrazec 646 38 17 17 38 180 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Masa maščob na dan.
trditev: KEM-OS-9/mascobe#hrana-mascobe
besedilo: »Iz maščob na dan: $m_{\text{m}} = \dfrac{12\,000}{38} \approx 316$, v gramih.« -/
theorem hrana_mascobe (m : ℝ) (h : 12000 = m * 38) : m = 12000 / 38 ∧ |m - 316| < 0.5 := by
  have : m = 12000 / 38 := by linarith
  subst this
  exact ⟨rfl, by rw [abs_lt]; constructor <;> norm_num⟩

example := hrana_mascobe (12000 / 38) (by norm_num)

/-- Masa ogljikovih hidratov na dan.
trditev: KEM-OS-9/mascobe#hrana-hidrati
besedilo: »Iz ogljikovih hidratov na dan: $m_{\text{oh}} = \dfrac{12\,000}{17} \approx 706$, v gramih.« -/
theorem hrana_hidrati (m : ℝ) (h : 12000 = m * 17) : m = 12000 / 17 ∧ |m - 706| < 0.5 := by
  have : m = 12000 / 17 := by linarith
  subst this
  exact ⟨rfl, by rw [abs_lt]; constructor <;> norm_num⟩

example := hrana_hidrati (12000 / 17) (by norm_num)

/-- Razlika na dan: razlika zaokroženih mas je 390, tudi prava razlika se zaokroži na 390.
trditev: KEM-OS-9/mascobe#hrana-razlika
besedilo: »Razlika na dan: $706 - 316 = 390$, torej $390\,\text{g}$.« -/
theorem hrana_razlika (mm moh : ℝ) (h₁ : 12000 = mm * 38) (h₂ : 12000 = moh * 17) :
    (706 - 316 : ℝ) = 390 ∧ |moh - mm - 390| < 0.5 := by
  refine ⟨by norm_num, ?_⟩
  rw [abs_lt]; constructor <;> linarith

example := hrana_razlika (12000 / 38) (12000 / 17) (by norm_num) (by norm_num)

/-- Razlika za 180 dni: 70200 g, kar je na desetice okoli 70 kg.
trditev: KEM-OS-9/mascobe#hrana-pol-leta
besedilo: »Za $180$ dni: $390 \cdot 180 = 70\,200$, v gramih, kar je okoli $70\,\text{kg}$.« -/
theorem hrana_pol_leta (kg : ℝ) (h : kg = 1000) : (390 * 180 : ℝ) = 70200 ∧ |70200 / kg - 70| < 0.5 := by
  rw [h, abs_lt]; norm_num

example := hrana_pol_leta 1000 rfl

/-- Hrana, odgovor: tudi z nezaokroženimi masami je razlika približno 70 kg.
trditev: KEM-OS-9/mascobe#hrana-odgovor
besedilo: »tovor bi bil lažji za približno $70\,\text{kg}$« -/
theorem hrana_odgovor (mm moh : ℝ) (h₁ : 12000 = mm * 38) (h₂ : 12000 = moh * 17) : |(moh - mm) * 180 / 1000 - 70| < 0.5 := by
  rw [abs_lt]; constructor <;> linarith

example := hrana_odgovor (12000 / 38) (12000 / 17) (by norm_num) (by norm_num)

/-- Masa maščobe z enako energijo, obrazec.
trditev: KEM-OS-9/mascobe#sladkor-obrazec
besedilo: »$E = m_{\text{oh}} \cdot e_{\text{oh}}$, nato $m_{\text{m}} = \dfrac{E}{e_{\text{m}}}$« -/
theorem sladkor_obrazec (E moh eoh mm em : ℝ) (hE : E = moh * eoh) (he : 0 < em) (h : E = mm * em) :
    mm = E / em ∧ mm = moh * eoh / em := by
  have k : mm = E / em := by rw [h, mul_div_cancel_right₀ _ he.ne']
  exact ⟨k, by rw [← hE, k]⟩

example := sladkor_obrazec 1700 100 17 (1700 / 38) 38 (by norm_num) (by norm_num) (by norm_num)

/-- Energija sladkorja.
trditev: KEM-OS-9/mascobe#sladkor-energija
besedilo: »Energija sladkorja: $E = 100 \cdot 17 = 1700$, v $\text{kJ}$.« -/
theorem sladkor_energija (E m : ℝ) (hm : m = 100) (h : E = m * 17) : E = 100 * 17 ∧ E = 1700 := by rw [h, hm]; norm_num

example := sladkor_energija 1700 100 rfl (by norm_num)

/-- Masa maščobe z enako energijo kot 100 g sladkorja.
trditev: KEM-OS-9/mascobe#sladkor-mascoba
besedilo: »$m_{\text{m}} \approx 44{,}7\,\text{g}$, torej manj kot polovica mase sladkorja.« -/
theorem sladkor_mascoba (m : ℝ) (h : 100 * 17 = m * 38) : |m - 44.7| < 0.05 ∧ m < 100 / 2 := by
  constructor
  · rw [abs_lt]; constructor <;> linarith
  · linarith

example := sladkor_mascoba (1700 / 38) (by norm_num)

/-- Napaka: če odšteješ eno vodo (18), dobiš premalo odšteto; odidejo tri vode.
trditev: KEM-OS-9/mascobe#ena-voda
besedilo: »mnogi tudi pri maščobi odštejejo le $18\,\text{g/mol}$. Glicerol ima tri skupine $\mathrm{{-}OH}$ in tvori tri estrske vezi, zato odidejo tri molekule vode.« -/
theorem ena_voda (k v : Snov) (w : ℕ) (hk : k .O = 2) (hv : v .O = 6) (h : Urejena [(1, glicerol), (3, k)] [(1, v), (w, H2O)]) :
    w = 3 ∧ M H2O = 18 ∧ M v ≠ M glicerol + 3 * M k - 18 := by
  have h3 := h .O
  simp [atomi, glicerol, H2O, hk, hv] at h3
  have : w = 3 := by omega
  subst this
  refine ⟨rfl, mH2O, ?_⟩
  rw [mascoba_masa k v h, mH2O]
  intro h'; linarith

example := ena_voda stearinska tristearin 3 rfl rfl tristearin_nastanek

/-- Povzetek: iz glicerola in treh maščobnih kislin (vsaka z dvema kisikoma) nastane maščoba s šestimi kisiki in tri vode.
trditev: KEM-OS-9/mascobe#povzetek-tri-vode
besedilo: »in treh maščobnih kislin; pri nastanku odidejo tri molekule vode.« -/
theorem povzetek_tri_vode (k v : Snov) (w : ℕ) (hk : k .O = 2) (hv : v .O = 6) :
    Urejena [(1, glicerol), (3, k)] [(1, v), (w, H2O)] → w = 3 := by
  intro h
  have h3 := h .O
  simp [atomi, glicerol, H2O, hk, hv] at h3
  omega

example := povzetek_tri_vode stearinska tristearin 3 rfl rfl tristearin_nastanek

/-- Energijska vrednost maščob je več kot dvakrat večja od vrednosti ogljikovih hidratov.
trditev: KEM-OS-9/mascobe#vec-kot-dvakrat
besedilo: »zaloga energije ($\approx 38\,\text{kJ/g}$, več kot dvakrat več od ogljikovih hidratov)« -/
theorem vec_kot_dvakrat (m : ℝ) (hm : 0 < m) : 2 * (m * 17) < m * 38 := by linarith

example := vec_kot_dvakrat 1 (by norm_num)

/-- Vezava vodika na maščobo z oleinskimi repi: tri dvojne vezi porabijo tri H₂, nastane nasičena maščoba (ostanejo le tri vezi C=O).
trditev: KEM-OS-9/mascobe#hidrogenacija
besedilo: »Olje postane bolj nasičeno« -/
theorem hidrogenacija : Urejena [(1, triolein), (3, H2)] [(1, tristearin)] ∧ DvojneVezi triolein (3 + 3) ∧ DvojneVezi tristearin 3 := by
  refine ⟨?_, rfl, rfl⟩
  intro e; cases e <;> rfl

/-- Umiljenje tristearina: urejena enačba z glicerolom in natrijevo soljo kisline.
trditev: KEM-OS-9/mascobe#umiljenje
besedilo: »Nastanejo glicerol in natrijeve soli maščobnih kislin« -/
theorem umiljenje : Urejena [(1, tristearin), (3, NaOH)] [(1, glicerol), (3, stearat)] := by
  intro e; cases e <;> rfl

/-- Žlica olja: 1 g da 38 kJ, žlica (10 g) desetkrat toliko.
trditev: KEM-OS-9/mascobe#zlica-gram
besedilo: »Toliko da $1\,\text{g}$ maščobe; žlica jih ima okoli deset.« -/
theorem zlica_gram : (1 * 38 : ℝ) = 38 ∧ (10 * 38 : ℝ) = 10 * (1 * 38) ∧ (10 * 38 : ℝ) ≠ 38 := by norm_num

/-- Žlica olja, račun z vrednostjo ogljikovih hidratov da 170, ne 380.
trditev: KEM-OS-9/mascobe#zlica-hidrati
besedilo: »Tako bi računal s $17\,\text{kJ/g}$, energijsko vrednostjo ogljikovih hidratov, ne maščob.« -/
theorem zlica_hidrati : (10 * 17 : ℝ) = 170 ∧ (10 * 17 : ℝ) ≠ 10 * 38 := by norm_num

/-- Žlica olja: 3800 kJ je desetkrat preveč, to je energija 100 g olja.
trditev: KEM-OS-9/mascobe#zlica-desetkrat
besedilo: »To je desetkrat preveč; tolikšna bi bila energija $100\,\text{g}$ olja.« -/
theorem zlica_desetkrat : (3800 : ℝ) = 10 * (10 * 38) ∧ (3800 : ℝ) = 100 * 38 := by norm_num

/-- Žlica olja, energija.
trditev: KEM-OS-9/mascobe#zlica-energija
besedilo: »$E = 10\,\text{g} \cdot 38\,\text{kJ/g} = 380\,\text{kJ}$.« -/
theorem zlica_energija (E m : ℝ) (hm : m = 10) (h : E = m * 38) : E = 10 * 38 ∧ E = 380 := by rw [h, hm]; norm_num

example := zlica_energija 380 10 rfl (by norm_num)

/-- Dvojne vezi v repih pomenijo manj vodika pri enakem številu ogljikov.
trditev: KEM-OS-9/mascobe#manj-vodika
besedilo: »olje ima dvojne vezi in zato manj vodika.« -/
theorem manj_vodika (f g : Snov) (D₁ D₂ : ℕ) (hC : f .C = g .C) (h₁ : DvojneVezi f D₁) (h₂ : DvojneVezi g D₂) :
    D₁ < D₂ ↔ g .H < f .H := by
  simp only [DvojneVezi] at h₁ h₂
  omega

example := manj_vodika tristearin triolein 3 6 rfl rfl rfl

/-- Molska masa kisline pri hidrolizi maščobe z molsko maso 890.
pomozno -/
theorem hidroliza_kislina (k v : Snov) (h : Mascoba k v) (hv : M v = 890) : M k = 284 := by
  have := mascoba_masa k v h
  rw [hv, mglicerol, mH2O] at this
  linarith

/-- Hidroliza brez vode da 266, kar ni prava masa.
trditev: KEM-OS-9/mascobe#hidroliza-brez-vode
besedilo: »To je $\dfrac{890 - 92}{3}$: pozabil si, da se pri hidrolizi vežejo tri molekule vode.« -/
theorem hidroliza_brez_vode (k v : Snov) (h : Mascoba k v) (hv : M v = 890) :
    ((890 - 92) / 3 : ℝ) = 266 ∧ M k ≠ (890 - 92) / 3 ∧ Urejena [(1, v), (3, H2O)] [(1, glicerol), (3, k)] := by
  rw [hidroliza_kislina k v h hv]
  exact ⟨by norm_num, by norm_num, fun e => (h e).symm⟩

example := hidroliza_brez_vode stearinska tristearin tristearin_nastanek mtristearin

/-- Hidroliza z eno vodo da 272, kar ni prava masa.
trditev: KEM-OS-9/mascobe#hidroliza-ena-voda
besedilo: »To je $\dfrac{890 + 18 - 92}{3}$: prišteta je le ena molekula vode, a razpadejo tri estrske vezi.« -/
theorem hidroliza_ena_voda (k v : Snov) (h : Mascoba k v) (hv : M v = 890) :
    ((890 + 18 - 92) / 3 : ℝ) = 272 ∧ M k ≠ (890 + 18 - 92) / 3 := by
  rw [hidroliza_kislina k v h hv]; norm_num

example := hidroliza_ena_voda stearinska tristearin tristearin_nastanek mtristearin

/-- Hidroliza s prištetim glicerolom da približno 327, kar ni prava masa.
trditev: KEM-OS-9/mascobe#hidroliza-pristet-glicerol
besedilo: »To je $\dfrac{890 + 92}{3}$: glicerol moraš odšteti, ne prišteti.« -/
theorem hidroliza_pristet_glicerol (k v : Snov) (h : Mascoba k v) (hv : M v = 890) :
    |((890 + 92) / 3 : ℝ) - 327| < 0.5 ∧ M k ≠ (890 + 92) / 3 := by
  rw [hidroliza_kislina k v h hv]
  exact ⟨by rw [abs_lt]; norm_num, by norm_num⟩

example := hidroliza_pristet_glicerol stearinska tristearin tristearin_nastanek mtristearin

/-- Hidroliza: molska masa kisline je 284. Edina maščobna kislina brez obročev z `d < 7` dvojnimi vezmi C=C (`H + 2 d = 2 n`) in to maso je
stearinska (n = 18, d = 0).
trditev: KEM-OS-9/mascobe#hidroliza-kislina
besedilo: »$\dfrac{890 + 3 \cdot 18 - 92}{3} = \dfrac{852}{3} = 284\,\text{g/mol}$, to je stearinska kislina.« -/
theorem hidroliza_pravilno (k v : Snov) (h : Mascoba k v) (hv : M v = 890) :
    M k = (890 + 3 * 18 - 92) / 3 ∧ M k = 852 / 3 ∧ M k = 284 ∧ M k = M stearinska ∧
      ∀ n d : ℕ, d < 7 → k .C = n → k .H + 2 * d = 2 * n → k .O = 2 → k .Na = 0 → n = 18 ∧ d = 0 ∧ k = stearinska := by
  have m' := hidroliza_kislina k v h hv
  refine ⟨by rw [m']; norm_num, by rw [m']; norm_num, m', by rw [m', mstearinska], fun n d hd hC hH hO hN => ?_⟩
  simp only [M, vsi, Ar, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, hC, hO, hN] at m'
  have q : k .H + 12 * n + 32 = 284 := by
    have : ((k .H + 12 * n + 32 : ℕ) : ℝ) = (284 : ℕ) := by push_cast at m' ⊢; linarith
    exact_mod_cast this
  have hn : n = 18 := by omega
  have h0 : d = 0 := by omega
  refine ⟨hn, h0, ?_⟩
  funext x
  cases x <;> simp only [stearinska] <;> omega

example := hidroliza_pravilno stearinska tristearin tristearin_nastanek mtristearin

end Evklid.Lekcije.KEM_OS_9.Mascobe
