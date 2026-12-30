/-
vir: content/lessons/FIZ-SS-1/navor-in-ravnovesje.md
sha256: 5fed4121c3be3ee86d4628b349db0468da944bedb71a09435e1222b4f83301ed
Model: količine so realna števila v osnovnih enotah SI (N, m, kg, N·m); enote so izpuščene. V ravnini je točka ali sila par
koordinat; `nav O P F` = (P − O) × F je navor sile F s prijemališčem P glede na os O (pozitiven v nasprotni smeri urnega kazalca).
Ročica je dolžina pravokotnice iz osi na nosilko (`Nozisce` je njeno nožišče); M = F·r je iz tega izpeljan. Za navpične sile
na vodoravnem telesu je sila par (lega x, sila F, navzgor +), `navorL o l` je vsota navorov (x − o)·F glede na os o in
`Ravnovesje l` pomeni: vsota sil je 0 in vsota navorov glede na VSAKO os je 0 (`nav_navpicna` poveže oba zapisa). Kot x stopinj
je `st x` v radianih, g = 9,81. »≈« je dokazan z mejami na zapisana mesta (245 · 1,5 = 367,5 leži na polovici, meja je ≤).
Ni v Leanu: da se telo pri neničelnem navoru zavrti in pri ničelnem ne (izkustveni zakon, uporabljen kot pogoj ravnovesja), kritični
nagib »približno 27°« kot število (dokazan je pogoj tan β = 1/2), meritve (masa skale), risbe, simulacija, navodila, nahrbtnik,
lomljenje vej, debelejše deblo pri korenini, vrstni red korakov in tabela primerjave.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_1.NavorInRavnovesje

open Real

set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

/-- Navor sile F s prijemališčem P glede na os O v ravnini. -/
def nav (O P F : ℝ × ℝ) : ℝ := (P.1 - O.1) * F.2 - (P.2 - O.2) * F.1

/-- Dolžina vektorja. -/
noncomputable def dol (v : ℝ × ℝ) : ℝ := √(v.1 ^ 2 + v.2 ^ 2)

/-- N je nožišče pravokotnice iz osi O na nosilko sile F skozi P. -/
structure Nozisce (O P F N : ℝ × ℝ) : Prop where
  na : ∃ t : ℝ, N = P + t • F
  prav : (N.1 - O.1) * F.1 + (N.2 - O.2) * F.2 = 0

/-- Vsota navorov navpičnih sil (lega, sila) glede na os o. -/
def navorL (o : ℝ) (l : List (ℝ × ℝ)) : ℝ := (l.map fun s => (s.1 - o) * s.2).sum

/-- Ravnovesje togega vodoravnega telesa pod navpičnimi silami. -/
def Ravnovesje (l : List (ℝ × ℝ)) : Prop := (l.map Prod.snd).sum = 0 ∧ ∀ o, navorL o l = 0

/-- Kot x stopinj v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180

/-- Navpična sila: navor v ravnini je (x − o)·F.
pomozno -/
theorem nav_navpicna (o y₀ x y F : ℝ) : nav (o, y₀) (x, y) (0, F) = (x - o) * F := by simp [nav]

/-- Navor glede na drugo os se razlikuje za premik krat vsota sil.
pomozno -/
theorem premik_osi (o p : ℝ) (l : List (ℝ × ℝ)) : navorL p l = navorL o l + (o - p) * (l.map Prod.snd).sum := by
  induction l with
  | nil => simp [navorL]
  | cons a l ih =>
    simp only [navorL, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih]; ring

/-- Zadošča ena os.
pomozno -/
theorem ena_os (o : ℝ) (l : List (ℝ × ℝ)) : Ravnovesje l ↔ (l.map Prod.snd).sum = 0 ∧ navorL o l = 0 :=
  ⟨fun h => ⟨h.1, h.2 o⟩, fun h => ⟨h.1, fun p => by rw [premik_osi o p, h.2, h.1]; ring⟩⟩

/-- pomozno -/
theorem nav_nosilka (O P F : ℝ × ℝ) (t : ℝ) : nav O (P + t • F) F = nav O P F := by simp [nav]; ring

/-- pomozno -/
theorem velikost {O P F N : ℝ × ℝ} (h : Nozisce O P F N) : |nav O P F| = dol F * dol (N - O) := by
  obtain ⟨⟨t, ht⟩, hp⟩ := h
  rw [← nav_nosilka O P F t, ← ht, dol, dol, ← Real.sqrt_mul (by positivity), ← Real.sqrt_sq_eq_abs]
  congr 1
  simp only [nav, Prod.fst_sub, Prod.snd_sub]
  linear_combination -((N.1 - O.1) * F.1 + (N.2 - O.2) * F.2) * hp

/-- Ravnovesje na opori v 0: sili A na levi (ročica a), B na desni (ročica b), sila opore N.
pomozno -/
theorem vzvod_iff (A B N a b : ℝ) : Ravnovesje [(-a, -A), (0, N), (b, -B)] ↔ N = A + B ∧ A * a = B * b := by
  rw [ena_os 0]
  simp only [navorL, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨by linarith, by linarith⟩
  · rintro ⟨h1, h2⟩; exact ⟨by linarith, by linarith⟩

/-- pomozno -/
theorem st60 : st 60 = π / 3 := by unfold st; ring

/-- pomozno -/
theorem koren3 : (1.732 : ℝ) < √3 ∧ √3 < 1.7321 :=
  ⟨(Real.lt_sqrt (by norm_num)).2 (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩

/-! ## Navor in ročica -/

/-- 2. Sili 50 N na koncih debla dolžine L > 0 pravokotno nanj, nasprotni: vsota sil je 0, navor glede na vsako os pa ni.
trditev: FIZ-SS-1/navor-in-ravnovesje#deblo
besedilo: »Rezultanta je nič. Deblo se kljub temu zavrti.« -/
theorem deblo (L o : ℝ) (hL : 0 < L) : ([(0, 50), (L, -50)].map (Prod.snd : ℝ × ℝ → ℝ)).sum = 0 ∧
    navorL o [(0, 50), (L, -50)] = -(50 * L) ∧ navorL o [(0, 50), (L, -50)] ≠ 0 := by
  have e : navorL o [(0, 50), (L, -50)] = -(50 * L) := by simp [navorL]; ring
  exact ⟨by simp, e, by rw [e]; exact (neg_neg_of_pos (by positivity)).ne⟩

example := deblo 3 0 (by norm_num)

/-- 3. Poskus: utež 4 kg na 0,2 m uravnovesi 2 kg na 0,4 m ali 1 kg na 0,8 m; splošno polovična sila potrebuje dvojno razdaljo.
trditev: FIZ-SS-1/navor-in-ravnovesje#poskus
besedilo: »utež $4\,\mathrm{kg}$ na $0{,}2\,\mathrm{m}$ od opore uravnovesi $2\,\mathrm{kg}$ na $0{,}4\,\mathrm{m}$ ali $1\,\mathrm{kg}$ na $0{,}8\,\mathrm{m}$. Pol manjša teža potrebuje dvakrat večjo razdaljo, njun produkt pa ostane enak.« -/
theorem poskus (g F r x : ℝ) (hF : F ≠ 0) :
    Ravnovesje [(-0.2, -(4 * g)), (0, 4 * g + 2 * g), (0.4, -(2 * g))] ∧
      Ravnovesje [(-0.2, -(4 * g)), (0, 4 * g + 1 * g), (0.8, -(1 * g))] ∧ (F * r = F / 2 * x ↔ x = 2 * r) := by
  refine ⟨(vzvod_iff _ _ _ _ _).2 ⟨rfl, by ring_nf⟩, (vzvod_iff _ _ _ _ _).2 ⟨rfl, by ring_nf⟩, ?_⟩
  constructor
  · intro h; exact mul_left_cancel₀ hF (by linarith)
  · rintro rfl; ring

example := poskus 9.81 40 0.2 0.4 (by norm_num)

/-- 3. Velikost navora (P − O) × F je sila krat ročica, kjer je ročica dolžina pravokotnice iz osi na nosilko; ta je
najkrajša razdalja od osi do nosilke.
trditev: FIZ-SS-1/navor-in-ravnovesje#navor
besedilo: »$$M = F\,r$$«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem navor (O P F N : ℝ × ℝ) (h : Nozisce O P F N) :
    |nav O P F| = dol F * dol (N - O) ∧ ∀ t : ℝ, dol (N - O) ≤ dol (P + t • F - O) := by
  refine ⟨velikost h, fun t => ?_⟩
  obtain ⟨⟨u, hu⟩, hp⟩ := h
  apply Real.sqrt_le_sqrt
  have e1 : P.1 = N.1 - u * F.1 := by rw [hu]; simp
  have e2 : P.2 = N.2 - u * F.2 := by rw [hu]; simp
  simp only [Prod.fst_sub, Prod.snd_sub, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, e1, e2]
  have : (N.1 - u * F.1 + t * F.1 - O.1) ^ 2 + (N.2 - u * F.2 + t * F.2 - O.2) ^ 2 =
      (N.1 - O.1) ^ 2 + (N.2 - O.2) ^ 2 + (t - u) ^ 2 * (F.1 ^ 2 + F.2 ^ 2) := by
    linear_combination 2 * (t - u) * hp
  rw [this]
  exact le_add_of_nonneg_right (by positivity)

example := navor (0, 0) (2, 0) (0, 100) (2, 0) ⟨⟨0, by simp⟩, by norm_num⟩

/-- Premisli: sila (−100, 0) na koncu veje (2, 0): os je sama nožišče, ročica 0, navor 0.
trditev: FIZ-SS-1/navor-in-ravnovesje#vzdolz-veje
besedilo: »Nosilka sile poteka skozi os, zato je ročica $0$ in $M = 100\,\mathrm{N} \cdot 0 = 0$.« -/
theorem vzdolz_veje : Nozisce (0, 0) (2, 0) (-100, 0) (0, 0) ∧ dol ((0, 0) - (0, 0)) = 0 ∧ nav (0, 0) (2, 0) (-100, 0) = 0 ∧
    (100 * 0 : ℝ) = 0 :=
  ⟨⟨⟨0.02, by norm_num⟩, by norm_num⟩, by simp [dol], by simp [nav], by norm_num⟩

/-- Slika: sila 100 N pod kotom 60° na veji 2 m; nožišče je (3/2, −√3/2). Kateta na nosilki je 1, ročica √3 ≈ 1,73,
navor 100√3 ≈ 173 in ne 200.
trditev: FIZ-SS-1/navor-in-ravnovesje#kateta
besedilo: »kateta na nosilki pol hipotenuze, $1\,\mathrm{m}$. Po Pitagorovem izreku je ročica $r = \sqrt{(2\,\mathrm{m})^2 - (1\,\mathrm{m})^2} \approx 1{,}73\,\mathrm{m}$, zato $M \approx 173\,\mathrm{N\,m}$, ne $200\,\mathrm{N\,m}$.« -/
theorem kateta : Nozisce (0, 0) (2, 0) (100 * cos (st 60), 100 * sin (st 60)) (3 / 2, -(√3 / 2)) ∧
    dol ((3 / 2, -(√3 / 2)) - (2, 0)) = 2 / 2 ∧ dol ((3 / 2, -(√3 / 2)) - (0, 0)) = √(2 ^ 2 - 1 ^ 2) ∧
    |√(2 ^ 2 - 1 ^ 2) - 1.73| < 0.005 ∧ nav (0, 0) (2, 0) (100 * cos (st 60), 100 * sin (st 60)) = 100 * √3 ∧
    |100 * √3 - 173| < 0.5 ∧ 100 * √3 ≠ 200 := by
  have h3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  obtain ⟨b1, b2⟩ := koren3
  have e : (2 ^ 2 - 1 ^ 2 : ℝ) = 3 := by norm_num
  rw [st60, cos_pi_div_three, sin_pi_div_three, e]
  refine ⟨⟨⟨-(1 / 100), ?_⟩, ?_⟩, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · refine Prod.ext ?_ ?_ <;> simp <;> ring
  · simp only; linear_combination -25 * h3
  · rw [dol, show ((3 / 2, -(√3 / 2)) - (2, 0) : ℝ × ℝ).1 ^ 2 + ((3 / 2, -(√3 / 2)) - (2, 0) : ℝ × ℝ).2 ^ 2 = 1 by
      simp only [Prod.fst_sub, Prod.snd_sub]; linear_combination h3 / 4]
    norm_num
  · rw [dol, show ((3 / 2, -(√3 / 2)) - (0, 0) : ℝ × ℝ).1 ^ 2 + ((3 / 2, -(√3 / 2)) - (0, 0) : ℝ × ℝ).2 ^ 2 = 3 by
      simp only [Prod.fst_sub, Prod.snd_sub]; linear_combination h3 / 4]
  · rw [abs_lt]; constructor <;> linarith
  · simp only [nav]; ring
  · rw [abs_lt]; constructor <;> linarith
  · intro h; linarith

/-- Razstavljanje: pod kotom a je navor F·sin a · 2 (samo pravokotna komponenta s celo vejo), vzdolžna komponenta nima navora;
pri 60° sta komponenti 100·cos 60° = 50 in 100·sin 60° = 50√3 ≈ 86,6, navor 86,6 · 2 ≈ 173.
trditev: FIZ-SS-1/navor-in-ravnovesje#komponenti
besedilo: »Komponenta pravokotno na vejo je $100\,\mathrm{N} \cdot \sin 60^\circ \approx 86{,}6\,\mathrm{N}$; njena ročica je cela dolžina veje: $86{,}6\,\mathrm{N} \cdot 2\,\mathrm{m} \approx 173\,\mathrm{N\,m}$. Komponenta vzdolž veje, $50\,\mathrm{N}$, vejo le razteza. Ročica je torej samo krajši zapis za »vrti le pravokotni del sile«.« -/
theorem komponenti (F a : ℝ) : 100 * cos (st 60) = 50 ∧ |100 * sin (st 60) - 86.6| < 0.05 ∧ |(86.6 * 2 : ℝ) - 173| < 0.5 ∧ nav (0, 0) (2, 0) (F * cos a, 0) = 0 ∧
    nav (0, 0) (2, 0) (F * cos a, F * sin a) = nav (0, 0) (2, 0) (0, F * sin a) ∧
    nav (0, 0) (2, 0) (0, F * sin a) = F * sin a * 2 := by
  obtain ⟨b1, b2⟩ := koren3
  rw [st60, cos_pi_div_three, sin_pi_div_three]
  refine ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; norm_num, by simp [nav], by simp [nav],
    by simp [nav]; ring⟩

/-- pomozno -/
theorem sin15 : sin (st 15) = (√6 - √2) / 4 := by
  rw [show st 15 = π / 3 - π / 4 by unfold st; ring, sin_sub, sin_pi_div_three, cos_pi_div_four, cos_pi_div_three, sin_pi_div_four,
    show (6 : ℝ) = 3 * 2 by norm_num, Real.sqrt_mul (by norm_num)]
  ring

/-- pomozno -/
theorem cos15 : cos (st 15) = (√6 + √2) / 4 := by
  rw [show st 15 = π / 3 - π / 4 by unfold st; ring, cos_sub, sin_pi_div_three, cos_pi_div_four, cos_pi_div_three, sin_pi_div_four,
    show (6 : ℝ) = 3 * 2 by norm_num, Real.sqrt_mul (by norm_num)]
  ring

/-- pomozno -/
theorem koreni : (2.4494 : ℝ) < √6 ∧ √6 < 2.4495 ∧ (1.4142 : ℝ) < √2 ∧ √2 < 1.4143 :=
  ⟨(Real.lt_sqrt (by norm_num)).2 (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num),
    (Real.lt_sqrt (by norm_num)).2 (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩

/-- Drsnik: pri kotu a (0 ≤ a ≤ π) je ročica 2·sin a (navor je 100 krat toliko), največ 2 pri 90°; pri 15° in 165° je 0,52, navor 52.
trditev: FIZ-SS-1/navor-in-ravnovesje#drsnik-kot
besedilo: »ročica je najdaljša ($2\,\mathrm{m}$) pri $90^\circ$, ko sila stoji pravokotno na vejo. Bolj ko se kot bliža $0^\circ$ ali $180^\circ$, bolj gre nosilka skozi O: pri $15^\circ$ in $165^\circ$ je ročica le še $0{,}52\,\mathrm{m}$, navor pa $52\,\mathrm{N\,m}$, čeprav je sila ves čas $100\,\mathrm{N}$.« -/
theorem drsnik_kot (a : ℝ) : nav (0, 0) (2, 0) (100 * cos a, 100 * sin a) = 100 * (2 * sin a) ∧ 2 * sin a ≤ 2 ∧
    2 * sin (st 90) = 2 ∧ 2 * sin (st 0) = 0 ∧ 2 * sin (st 180) = 0 ∧ sin (st 165) = sin (st 15) ∧
    |2 * sin (st 15) - 0.52| < 0.005 ∧ |100 * (2 * sin (st 15)) - 52| < 0.5 := by
  obtain ⟨h1, h2, h3, h4⟩ := koreni
  refine ⟨by simp [nav]; ring, by linarith [sin_le_one a], ?_, by simp [st], ?_, ?_, ?_, ?_⟩
  · rw [show st 90 = π / 2 by unfold st; ring, sin_pi_div_two]; norm_num
  · rw [show st 180 = π by unfold st; ring, sin_pi]; norm_num
  · rw [← sin_pi_sub, show π - st 165 = st 15 by unfold st; ring]
  · rw [sin15, abs_lt]; constructor <;> linarith
  · rw [sin15, abs_lt]; constructor <;> linarith

/-! ## Ravnovesje in vzvod -/

/-- 5. Neža na −1,5, oče na 0,5: teži na celo, navora in natančna vsota navorov.
trditev: FIZ-SS-1/navor-in-ravnovesje#gugalnica
besedilo: »Nežina teža je $25\,\mathrm{kg} \cdot 9{,}81\,\mathrm{m/s^2} \approx 245\,\mathrm{N}$, očetova $75\,\mathrm{kg} \cdot 9{,}81\,\mathrm{m/s^2} \approx 736\,\mathrm{N}$. Ko sedi oče $0{,}5\,\mathrm{m}$ od osi, sta navora $245\,\mathrm{N} \cdot 1{,}5\,\mathrm{m} \approx 368\,\mathrm{N\,m}$ in $736\,\mathrm{N} \cdot 0{,}5\,\mathrm{m} \approx 368\,\mathrm{N\,m}$, vsota pa $+368\,\mathrm{N\,m} - 368\,\mathrm{N\,m} = 0$.« -/
theorem gugalnica : |(25 * 9.81 : ℝ) - 245| < 0.5 ∧ |(75 * 9.81 : ℝ) - 736| < 0.5 ∧ |(245 * 1.5 : ℝ) - 368| ≤ 0.5 ∧
    (736 * 0.5 : ℝ) = 368 ∧ (368 - 368 : ℝ) = 0 ∧ navorL 0 [(-1.5, -(25 * 9.81)), (0.5, -(75 * 9.81))] = 0 := by
  simp only [abs_lt, abs_le, navorL, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]; norm_num

/-- 6. Če je vsota sil 0 in vsota navorov glede na eno os o 0, je vsota navorov 0 glede na vsako os p.
trditev: FIZ-SS-1/navor-in-ravnovesje#katerakoli-os
besedilo: »Os si lahko izberemo poljubno.« -/
theorem katerakoli_os (l : List (ℝ × ℝ)) (o p : ℝ) (h : (l.map Prod.snd).sum = 0) (ho : navorL o l = 0) : navorL p l = 0 := by
  rw [premik_osi o p, h, ho]; ring

example := katerakoli_os [(-1, -2), (0, 4), (1, -2)] 0 1 (by norm_num) (by norm_num [navorL])

/-- 6. Os na nosilki sile (O = P + t·F): navor te sile je nič, kakršna koli je.
trditev: FIZ-SS-1/navor-in-ravnovesje#os-na-nosilki
besedilo: »njena nosilka gre skozi os, zato je njen navor nič in sila iz enačbe izpade« -/
theorem os_na_nosilki (P F : ℝ × ℝ) (t : ℝ) : nav (P + t • F) P F = 0 := by simp [nav]; ring

/-- 7. Vzvod z oporo v 0: ravnovesje je natanko enakost navorov (opora nosi vsoto sil).
trditev: FIZ-SS-1/navor-in-ravnovesje#vzvod
besedilo: »Vzvod miruje, ko je vsota navorov nič (točka 6): $+F_1 r_1 - F_2 r_2 = 0$, torej« -/
theorem vzvod (F₁ F₂ r₁ r₂ : ℝ) : navorL 0 [(-r₁, -F₁), (r₂, -F₂)] = F₁ * r₁ - F₂ * r₂ ∧
    ((∃ N, Ravnovesje [(-r₁, -F₁), (0, N), (r₂, -F₂)]) ↔ F₁ * r₁ - F₂ * r₂ = 0) := by
  refine ⟨by simp [navorL]; ring, ?_⟩
  simp only [vzvod_iff, exists_eq_left, sub_eq_zero]

/-- 7. Pogoj vzvoda.
trditev: FIZ-SS-1/navor-in-ravnovesje#vzvod-enacba
besedilo: »$$F_1 r_1 = F_2 r_2$$« -/
theorem vzvod_enacba (F₁ F₂ r₁ r₂ : ℝ) : (∃ N, Ravnovesje [(-r₁, -F₁), (0, N), (r₂, -F₂)]) ↔ F₁ * r₁ = F₂ * r₂ := by
  rw [(vzvod F₁ F₂ r₁ r₂).2, sub_eq_zero]

/-- 7. Pri istem bremenu F₂r₂ > 0 daljša ročica r < s zahteva manjšo silo.
trditev: FIZ-SS-1/navor-in-ravnovesje#daljsa-rocica
besedilo: »Daljša ročica pomeni manjšo potrebno silo.« -/
theorem daljsa_rocica (F G F₂ r₂ r s : ℝ) (hM : 0 < F₂ * r₂) (hr : 0 < r) (hs : r < s) (h1 : F * r = F₂ * r₂)
    (h2 : G * s = F₂ * r₂) : G < F := by
  rw [eq_div_of_mul_eq hr.ne' h1, eq_div_of_mul_eq (hr.trans hs).ne' h2]
  exact div_lt_div_of_pos_left hM hr hs

example := daljsa_rocica 6 3 6 1 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- 7. Dvakrat lažja utež: ročica je dvakrat daljša; razmerje ročic je obratno razmerju sil (vse > 0).
trditev: FIZ-SS-1/navor-in-ravnovesje#dvakrat-lazja
besedilo: »najdeš jo na dvakrat daljši ročici, razmerje ročic je obratno razmerju sil.« -/
theorem dvakrat_lazja (F F₁ F₂ r r₁ r₂ : ℝ) (hF : 0 < F) (h2 : 0 < F₂) (hr : 0 < r₁) (h : F₁ * r₁ = F₂ * r₂) :
    (F * r = F / 2 * r₂ ↔ r₂ = 2 * r) ∧ r₂ / r₁ = F₁ / F₂ := by
  refine ⟨?_, by rw [div_eq_div_iff hr.ne' h2.ne']; linarith⟩
  constructor
  · intro h; exact mul_left_cancel₀ hF.ne' (by linarith)
  · rintro rfl; ring

example := dvakrat_lazja 10 10 5 1 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Gugalnica, oče 1 m od osi: 736 > 368 (z zaokroženimi in z natančnima navoroma), skupni navor je v smeri očeta (negativen).
trditev: FIZ-SS-1/navor-in-ravnovesje#oce-meter
besedilo: »njegov navor $736\,\mathrm{N} \cdot 1\,\mathrm{m} = 736\,\mathrm{N\,m}$ je večji od Nežinega, $368\,\mathrm{N\,m}$, zato se njegova stran spusti.« -/
theorem oce_meter : (736 * 1 : ℝ) = 736 ∧ (368 : ℝ) < 736 ∧ |(25 * 9.81 * 1.5 : ℝ) - 368| < 0.5 ∧
    navorL 0 [(-1.5, -(25 * 9.81)), (1, -(75 * 9.81))] < 0 := by
  simp only [abs_lt, navorL, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]; norm_num

/-- Oče na razdalji d: ravnovesje natanko pri 0,5; bliže (d < 0,5) prevesi Neža (pozitiven navor). Splošno trikratna sila uravnovesi na
tretjini ročice.
trditev: FIZ-SS-1/navor-in-ravnovesje#pol-metra
besedilo: »Pri $0{,}5\,\mathrm{m}$ sta navora enaka in gugalnica je vodoravna: trikrat večja sila na trikrat krajši ročici. Še bliže osi prevesi Neža.« -/
theorem pol_metra (d F r : ℝ) : (navorL 0 [(-1.5, -(25 * 9.81)), (d, -(75 * 9.81))] = 0 ↔ d = 0.5) ∧
    (0 < navorL 0 [(-1.5, -(25 * 9.81)), (d, -(75 * 9.81))] ↔ d < 0.5) ∧ (75 : ℝ) = 3 * 25 ∧ (0.5 : ℝ) = 1.5 / 3 ∧
    3 * F * (r / 3) = F * r := by
  simp only [navorL, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  refine ⟨?_, ?_, by norm_num, by norm_num, by ring⟩ <;> constructor <;> intro h <;> linarith

/-- Palica dolžine L, opora na razdalji x od skale: sila rok je F₂·x/(L − x); bliže skali (x < y) je potrebna sila manjša.
trditev: FIZ-SS-1/navor-in-ravnovesje#opora-blize
besedilo: »Bliže skali. Tako je ročica bremena kratka, tvoja ročica pa dolga. Ker mora biti $F_1 r_1 = F_2 r_2$, z dolgo ročico $r_1$ zadošča majhna sila $F_1$.« -/
theorem opora_blize (F G F₂ L x y : ℝ) (h2 : 0 < F₂) (hx : 0 < x) (hxy : x < y) (hy : y < L) (hF : F * (L - x) = F₂ * x)
    (hG : G * (L - y) = F₂ * y) : F < G := by
  have a : 0 < L - y := by linarith
  have b : 0 < L - x := by linarith
  rw [eq_div_of_mul_eq b.ne' hF, eq_div_of_mul_eq a.ne' hG]
  exact div_lt_div₀ (mul_lt_mul_of_pos_left hxy h2) (by linarith) (mul_pos h2 (hx.trans hxy)).le a

example := opora_blize 1 2 2 3 1 1.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Težišče -/

/-- 8. Delci z masami m i na legah x i: vsota navorov njihovih tež je navor teže M·g v težišču x_T = Σmx/Σm, glede na vsako os o.
trditev: FIZ-SS-1/navor-in-ravnovesje#tezisce
besedilo: »Pri računanju navorov jo nadomestimo z eno silo $F_\mathrm{g} = m\,g$, ki prijemlje v **težišču**.« -/
theorem tezisce {ι : Type*} [Fintype ι] (m x : ι → ℝ) (g o : ℝ) (hM : ∑ i, m i ≠ 0) :
    ∑ i, (x i - o) * -(m i * g) = ((∑ i, m i * x i) / ∑ i, m i - o) * -((∑ i, m i) * g) := by
  have h : ((∑ i, m i * x i) / ∑ i, m i - o) * -((∑ i, m i) * g) = -(g * ∑ i, m i * x i) + o * g * ∑ i, m i := by
    field_simp; ring
  rw [h, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_neg_distrib, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => by ring

example := tezisce (ι := Fin 2) (![1, 3]) (![0, 4]) 9.81 0 (by simp [Fin.sum_univ_two]; norm_num)

/-- 8. Enakomerna deska dolžine L: povprečje leg (∫₀ᴸ x dx)/L je L/2.
trditev: FIZ-SS-1/navor-in-ravnovesje#sredina
besedilo: »Pri enakomernem deblu ali deski je težišče na sredini.« -/
theorem sredina (L : ℝ) (hL : 0 < L) : (∫ x in (0 : ℝ)..L, x) / L = L / 2 := by
  rw [integral_id]; field_simp; ring

example := sredina 2.2 (by norm_num)

/-- Telo s težo W > 0 v x_T se podlage dotika med a in b (a < b); podlaga lahko le potiska (sili na robovih P, Q ≥ 0).
Ravnovesje je mogoče natanko tedaj, ko je a ≤ x_T ≤ b.
pomozno -/
theorem podpora {a b x W : ℝ} (hab : a < b) (hW : 0 < W) :
    (∃ P Q, 0 ≤ P ∧ 0 ≤ Q ∧ Ravnovesje [(a, P), (x, -W), (b, Q)]) ↔ a ≤ x ∧ x ≤ b := by
  have hd : 0 < b - a := by linarith
  simp only [ena_os a, navorL, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  constructor
  · rintro ⟨P, Q, hP, hQ, h1, h2⟩
    have e1 : (b - a) * Q = (x - a) * W := by linarith
    have e2 : (b - a) * P = (b - x) * W := by linear_combination (b - a) * h1 - h2
    have p1 : 0 ≤ (x - a) * W := e1 ▸ mul_nonneg hd.le hQ
    have p2 : 0 ≤ (b - x) * W := e2 ▸ mul_nonneg hd.le hP
    exact ⟨by linarith [nonneg_of_mul_nonneg_left p1 hW], by linarith [nonneg_of_mul_nonneg_left p2 hW]⟩
  · rintro ⟨h1, h2⟩
    refine ⟨(b - x) * W / (b - a), (x - a) * W / (b - a), ?_, ?_, ?_, ?_⟩
    · have := sub_nonneg.2 h2; positivity
    · have := sub_nonneg.2 h1; positivity
    · field_simp; ring
    · field_simp; ring

/-- 8. Telo (teža W > 0 v x_T) na podpori med a in b, ki lahko le potiska: ravnovesje je mogoče natanko, ko je težišče nad podporo; čez
rob b ima teža navor, ki vrti navzven (pri nas negativen).
trditev: FIZ-SS-1/navor-in-ravnovesje#prevrnitev
besedilo: »Telo, ki stoji na podlagi, se ne prevrne, dokler navpičnica skozi težišče pada **znotraj podporne ploskve**, to je ploskve med točkami, kjer se telo dotika podlage. Skala na pobočju ali nagnjeno drevo se prevrne, ko težišče pride čez rob podpore: takrat teža ustvari navor, ki telo vrti navzven« -/
theorem prevrnitev (a b x W : ℝ) (hab : a < b) (hW : 0 < W) :
    ((∃ P Q, 0 ≤ P ∧ 0 ≤ Q ∧ Ravnovesje [(a, P), (x, -W), (b, Q)]) ↔ a ≤ x ∧ x ≤ b) ∧ (navorL b [(x, -W)] < 0 ↔ b < x) := by
  refine ⟨podpora hab hW, ?_⟩
  simp only [navorL, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  constructor
  · intro h; by_contra hc; nlinarith [mul_nonneg (sub_nonneg.2 (not_lt.1 hc)) hW.le]
  · intro h; nlinarith [mul_pos (sub_pos.2 h) hW]

example := prevrnitev 0 1 0.5 10 (by norm_num) (by norm_num)

/-- Kvader 1 m × 2 m, nagnjen za 15°: težišče je 0,5·cos 15° − 1·sin 15° ≈ 0,22 levo od roba, navor teže (W > 0) glede na rob ga vrti nazaj.
trditev: FIZ-SS-1/navor-in-ravnovesje#kvader
besedilo: »kvader nagnjen za $15^\circ$ in navpičnica skozi težišče pade še $0{,}22\,\mathrm{m}$ levo od roba: ko ga spustiš, teža zavrti kvader nazaj na podlago.« -/
theorem kvader (W : ℝ) (hW : 0 < W) : |0.5 * cos (st 15) - 1 * sin (st 15) - 0.22| < 0.005 ∧
    0 < navorL 0 [(-(0.5 * cos (st 15) - 1 * sin (st 15)), -W)] := by
  obtain ⟨h1, h2, h3, h4⟩ := koreni
  have p : 0 < 0.5 * cos (st 15) - 1 * sin (st 15) := by rw [sin15, cos15]; linarith
  refine ⟨by rw [sin15, cos15, abs_lt]; constructor <;> linarith, ?_⟩
  simp only [navorL, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero, sub_zero, neg_mul_neg]
  exact mul_pos p hW

example := kvader 10 (by norm_num)

/-- Kvader širine w in višine h (> 0), nagib b med 0 in 90°: težišče je nad robom natanko pri tan b = w/h; višji ali ožji kvader ima
manjši kritični tangens in s tem kritični kot arctan(w/h).
trditev: FIZ-SS-1/navor-in-ravnovesje#nagib
besedilo: »Višje težišče ali ožja podlaga pomeni, da zadošča manjši nagib.« -/
theorem nagib (w h w' h' b : ℝ) (hw : 0 < w') (hh : 0 < h) (hb0 : 0 ≤ b) (hb : b < π / 2) (h1 : w' < w) (h2 : h < h') :
    (w / 2 * cos b - h / 2 * sin b = 0 ↔ tan b = w / h) ∧ arctan (w / h') < arctan (w / h) ∧ arctan (w' / h) < arctan (w / h) := by
  have hc : 0 < cos b := cos_pos_of_mem_Ioo ⟨by linarith [pi_pos], hb⟩
  refine ⟨?_, arctan_strictMono (div_lt_div_of_pos_left (hw.trans h1) hh h2), arctan_strictMono (div_lt_div_of_pos_right h1 hh)⟩
  rw [tan_eq_sin_div_cos, div_eq_div_iff hc.ne' hh.ne']
  constructor <;> intro h <;> linarith

example := nagib 1 2 0.5 3 0 (by norm_num) (by norm_num) (by norm_num) (by positivity) (by norm_num) (by norm_num)

/-! ## Primer 1 -/

/-- Primer 1: vodoravna sila F ≥ 0 na višini h ≥ 0 glede na vznožje.
trditev: FIZ-SS-1/navor-in-ravnovesje#p1-obrazec
besedilo: »$M = F\,r$, ročica je navpična razdalja od tal do vodoravne nosilke« -/
theorem p1_obrazec (F h : ℝ) (hF : 0 ≤ F) (hh : 0 ≤ h) : Nozisce (0, 0) (0, h) (F, 0) (0, h) ∧ dol ((0, h) - (0, 0)) = h ∧
    |nav (0, 0) (0, h) (F, 0)| = F * h := by
  refine ⟨⟨⟨0, by simp⟩, by simp⟩, by simp [dol, Real.sqrt_sq hh], ?_⟩
  simp only [nav]
  rw [show (0 - 0) * 0 - (h - 0) * F = -(F * h) by ring, abs_neg, abs_of_nonneg (mul_nonneg hF hh)]

example := p1_obrazec 400 6 (by norm_num) (by norm_num)

/-- Primer 1, korak 2.
trditev: FIZ-SS-1/navor-in-ravnovesje#p1-visoko
besedilo: »Visoko: $M_1 = 400\,\mathrm{N} \cdot 6\,\mathrm{m} = 2400\,\mathrm{N\,m}$.« -/
theorem p1_visoko : |nav (0, 0) (0, 6) (400, 0)| = 400 * 6 ∧ (400 * 6 : ℝ) = 2400 :=
  ⟨(p1_obrazec 400 6 (by norm_num) (by norm_num)).2.2, by norm_num⟩

/-- Primer 1, korak 3.
trditev: FIZ-SS-1/navor-in-ravnovesje#p1-nizko
besedilo: »Nizko: $M_2 = 400\,\mathrm{N} \cdot 0{,}5\,\mathrm{m} = 200\,\mathrm{N\,m}$.« -/
theorem p1_nizko : |nav (0, 0) (0, 0.5) (400, 0)| = 400 * 0.5 ∧ (400 * 0.5 : ℝ) = 200 :=
  ⟨(p1_obrazec 400 0.5 (by norm_num) (by norm_num)).2.2, by norm_num⟩

/-- Primer 1, odgovor.
trditev: FIZ-SS-1/navor-in-ravnovesje#p1-odgovor
besedilo: »navor na krošnji je $2400\,\mathrm{N\,m}$, ob vznožju le $200\,\mathrm{N\,m}$, dvanajstkrat manj.« -/
theorem p1_odgovor : |nav (0, 0) (0, 6) (400, 0)| = 2400 ∧ |nav (0, 0) (0, 0.5) (400, 0)| = 200 ∧ (200 : ℝ) = 2400 / 12 :=
  ⟨by rw [p1_visoko.1]; norm_num, by rw [p1_nizko.1]; norm_num, by norm_num⟩

/-! ## Primer 2 -/

/-- Primer 2, obrazec (r₁ ≠ 0).
trditev: FIZ-SS-1/navor-in-ravnovesje#p2-obrazec
besedilo: »Ravnovesje vzvoda: $F_1 r_1 = F_2 r_2$, torej $F_1 = \dfrac{F_2 r_2}{r_1}$« -/
theorem p2_obrazec (F₁ F₂ r₁ r₂ : ℝ) (h : r₁ ≠ 0) :
    ((∃ N, Ravnovesje [(-r₁, -F₁), (0, N), (r₂, -F₂)]) ↔ F₁ * r₁ = F₂ * r₂) ∧ (F₁ * r₁ = F₂ * r₂ ↔ F₁ = F₂ * r₂ / r₁) :=
  ⟨vzvod_enacba F₁ F₂ r₁ r₂, (eq_div_iff h).symm⟩

example := p2_obrazec 240 1200 1.5 0.3 (by norm_num)

/-- Primer 2, korak 2.
trditev: FIZ-SS-1/navor-in-ravnovesje#p2-breme
besedilo: »Navor bremena: $M_2 = 1200\,\mathrm{N} \cdot 0{,}3\,\mathrm{m} = 360\,\mathrm{N\,m}$.« -/
theorem p2_breme : |navorL 0 [(0.3, -1200)]| = 1200 * 0.3 ∧ (1200 * 0.3 : ℝ) = 360 := by norm_num [navorL, abs_of_neg]

/-- Primer 2, korak 3.
trditev: FIZ-SS-1/navor-in-ravnovesje#p2-sila
besedilo: »$F_1 = \dfrac{360\,\mathrm{N\,m}}{1{,}5\,\mathrm{m}} = 240\,\mathrm{N}$.« -/
theorem p2_sila (F₁ : ℝ) : (F₁ * 1.5 = 1200 * 0.3 ↔ F₁ = 360 / 1.5) ∧ (360 / 1.5 : ℝ) = 240 := by
  refine ⟨?_, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Primer 2, odgovor.
trditev: FIZ-SS-1/navor-in-ravnovesje#p2-odgovor
besedilo: »pritisniti moraš s silo $240\,\mathrm{N}$, petkrat manj od sile bremena, ker je tvoja ročica petkrat daljša.« -/
theorem p2_odgovor (F₁ N : ℝ) (h : Ravnovesje [(-1.5, -F₁), (0, N), (0.3, -1200)]) :
    F₁ = 240 ∧ F₁ = 1200 / 5 ∧ (1.5 : ℝ) = 5 * 0.3 := by
  have := ((vzvod_iff _ _ _ _ _).1 h).2
  exact ⟨by linarith, by linarith, by norm_num⟩

example := p2_odgovor 240 1440 ((vzvod_iff _ _ _ _ _).2 (by norm_num))

/-! ## Primer 3 -/

/-- Drog: kljuki na −0,6 in 0,6, teža droga md·g v 0, teža koluta mk·g v 0,7. -/
def drog (md mk g FL FD : ℝ) : List (ℝ × ℝ) := [(-0.6, FL), (0, -(md * g)), (0.6, FD), (0.7, -(mk * g))]

/-- pomozno -/
theorem drog_iff (md mk g FL FD : ℝ) : Ravnovesje (drog md mk g FL FD) ↔
    FD * 1.2 = md * g * 0.6 + mk * g * 1.3 ∧ FL + FD = (md + mk) * g := by
  rw [ena_os (-0.6)]
  simp only [drog, navorL, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨by linarith, by linarith⟩

/-- Primer 3: vsota navorov glede na levo kljuko.
trditev: FIZ-SS-1/navor-in-ravnovesje#p3-navori
besedilo: »Vsota navorov glede na levo kljuko je nič: $F_\mathrm{D} \cdot 1{,}2\,\mathrm{m} = m_\mathrm{d} g \cdot 0{,}6\,\mathrm{m} + m_\mathrm{k} g \cdot 1{,}3\,\mathrm{m}$« -/
theorem p3_navori (md mk g FL FD : ℝ) : navorL (-0.6) (drog md mk g FL FD) = 0 ↔ FD * 1.2 = md * g * 0.6 + mk * g * 1.3 := by
  simp only [drog, navorL, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  constructor <;> intro h <;> linarith

/-- Primer 3: vsota sil.
trditev: FIZ-SS-1/navor-in-ravnovesje#p3-sile
besedilo: »Vsota sil je nič: $F_\mathrm{L} + F_\mathrm{D} = (m_\mathrm{d} + m_\mathrm{k})\,g$« -/
theorem p3_sile (md mk g FL FD : ℝ) : ((drog md mk g FL FD).map Prod.snd).sum = 0 ↔ FL + FD = (md + mk) * g := by
  simp only [drog, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  constructor <;> intro h <;> linarith

/-- Primer 3, korak 1; težišče enakomernega droga dolžine 2,2 je na sredini.
trditev: FIZ-SS-1/navor-in-ravnovesje#p3-tezi
besedilo: »Teži: drog $20\,\mathrm{kg} \cdot 9{,}81\,\mathrm{m/s^2} = 196{,}2\,\mathrm{N}$ v težišču na sredini (drog je enakomeren), kolut prav tako $196{,}2\,\mathrm{N}$.« -/
theorem p3_tezi : (20 * 9.81 : ℝ) = 196.2 ∧ (∫ x in (0 : ℝ)..2.2, x) / 2.2 = 2.2 / 2 := ⟨by norm_num, sredina 2.2 (by norm_num)⟩

/-- Primer 3, korak 2: leva sila nima navora, ročici tež od leve kljuke.
trditev: FIZ-SS-1/navor-in-ravnovesje#p3-rocici
besedilo: »Os postavimo v levo kljuko, da njena neznana sila nima navora. Ročici tež sta $0{,}6\,\mathrm{m}$ in $0{,}6\,\mathrm{m} + 0{,}7\,\mathrm{m} = 1{,}3\,\mathrm{m}$.« -/
theorem p3_rocici (FL : ℝ) : navorL (-0.6) [(-0.6, FL)] = 0 ∧ (0 - -0.6 : ℝ) = 0.6 ∧ (0.7 - -0.6 : ℝ) = 0.6 + 0.7 ∧
    (0.6 + 0.7 : ℝ) = 1.3 := by
  norm_num [navorL]

/-- Primer 3, korak 3.
trditev: FIZ-SS-1/navor-in-ravnovesje#p3-navora
besedilo: »Navora tež: $196{,}2\,\mathrm{N} \cdot 0{,}6\,\mathrm{m} = 117{,}72\,\mathrm{N\,m}$ in $196{,}2\,\mathrm{N} \cdot 1{,}3\,\mathrm{m} = 255{,}06\,\mathrm{N\,m}$; skupaj $372{,}78\,\mathrm{N\,m}$.« -/
theorem p3_navora : (196.2 * 0.6 : ℝ) = 117.72 ∧ (196.2 * 1.3 : ℝ) = 255.06 ∧ (117.72 + 255.06 : ℝ) = 372.78 := by norm_num

/-- Primer 3, korak 4.
trditev: FIZ-SS-1/navor-in-ravnovesje#p3-desna
besedilo: »Desna kljuka je $1{,}2\,\mathrm{m}$ od osi in mora dati enak navor v nasprotno smer: $F_\mathrm{D} = \dfrac{372{,}78\,\mathrm{N\,m}}{1{,}2\,\mathrm{m}} = 310{,}65\,\mathrm{N}$.« -/
theorem p3_desna (FL FD : ℝ) (h : Ravnovesje (drog 20 20 9.81 FL FD)) :
    (0.6 - -0.6 : ℝ) = 1.2 ∧ FD = 372.78 / 1.2 ∧ (372.78 / 1.2 : ℝ) = 310.65 := by
  have := ((drog_iff _ _ _ _ _).1 h).1
  exact ⟨by norm_num, by linarith, by norm_num⟩

example := p3_desna 81.75 310.65 ((drog_iff _ _ _ _ _).2 (by norm_num))

/-- Primer 3, korak 5.
trditev: FIZ-SS-1/navor-in-ravnovesje#p3-leva
besedilo: »Iz vsote sil: $F_\mathrm{L} = 392{,}4\,\mathrm{N} - 310{,}65\,\mathrm{N} = 81{,}75\,\mathrm{N}$.« -/
theorem p3_leva (FL FD : ℝ) (h : Ravnovesje (drog 20 20 9.81 FL FD)) :
    FL = 392.4 - 310.65 ∧ (392.4 - 310.65 : ℝ) = 81.75 := by
  obtain ⟨h1, h2⟩ := (drog_iff _ _ _ _ _).1 h
  exact ⟨by linarith, by norm_num⟩

example := p3_leva 81.75 310.65 ((drog_iff _ _ _ _ _).2 (by norm_num))

/-- Primer 3, odgovor: 311, 82, leva pod polovico teže droga, razmerje 3,8; s kolutom mase mk je F_L < 0 natanko pri mk > 120 (g > 0).
trditev: FIZ-SS-1/navor-in-ravnovesje#p3-odgovor
besedilo: »desna kljuka nosi približno $311\,\mathrm{N}$, leva le približno $82\,\mathrm{N}$. Kolut je zunaj desne kljuke, zato leva kljuka nosi manj kot polovico teže droga. Zato je na sliki puščica $F_\mathrm{D}$ skoraj štirikrat daljša od $F_\mathrm{L}$. Če bi bil kolut težji od $120\,\mathrm{kg}$ (takrat je $m_\mathrm{k} \cdot 0{,}1\,\mathrm{m} > m_\mathrm{d} \cdot 0{,}6\,\mathrm{m}$), bi $F_\mathrm{L}$ padla pod nič« -/
theorem p3_odgovor (FL FD g mk KL KD : ℝ) (h : Ravnovesje (drog 20 20 9.81 FL FD)) (hg : 0 < g)
    (hk : Ravnovesje (drog 20 mk g KL KD)) : |FD - 311| < 0.5 ∧ |FL - 82| < 0.5 ∧ FL < 196.2 / 2 ∧ |FD / FL - 4| < 0.25 ∧
      FD / FL < 4 ∧ (KL < 0 ↔ 120 < mk) ∧ (120 < mk ↔ 20 * 0.6 < mk * 0.1) := by
  obtain ⟨h1, h2⟩ := (drog_iff _ _ _ _ _).1 h
  obtain ⟨k1, k2⟩ := (drog_iff _ _ _ _ _).1 hk
  have e1 : FD = 310.65 := by linarith
  have e2 : FL = 81.75 := by linarith
  have e3 : 12 * KL = g * (120 - mk) := by linarith
  subst e1 e2
  refine ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, by norm_num, by rw [abs_lt]; norm_num, by norm_num, ?_,
    by constructor <;> intro h <;> linarith⟩
  constructor
  · intro hn
    by_contra hc
    nlinarith [mul_nonneg hg.le (sub_nonneg.2 (not_lt.1 hc))]
  · intro hn
    nlinarith [mul_pos hg (sub_pos.2 hn)]

example := p3_odgovor 81.75 310.65 9.81 20 81.75 310.65 ((drog_iff _ _ _ _ _).2 (by norm_num)) (by norm_num)
  ((drog_iff _ _ _ _ _).2 (by norm_num))

/-! ## Primer 4 -/

/-- Primer 4: g ≠ 0 se okrajša.
trditev: FIZ-SS-1/navor-in-ravnovesje#p4-obrazec
besedilo: »$F_1 r_1 = F_2 r_2$ s $F = m\,g$; ker je $g$ na obeh straneh, velja tudi $m_1 r_1 = m_2 r_2$« -/
theorem p4_obrazec (m₁ m₂ r₁ r₂ g : ℝ) (hg : g ≠ 0) : m₁ * g * r₁ = m₂ * g * r₂ ↔ m₁ * r₁ = m₂ * r₂ := by
  constructor
  · intro h; exact mul_right_cancel₀ hg (by linarith)
  · intro h; linear_combination g * h

example := p4_obrazec 30 40 2 1.5 9.81 (by norm_num)

/-- Primer 4, korak 2.
trditev: FIZ-SS-1/navor-in-ravnovesje#p4-navor
besedilo: »Navor prvega otroka: $M_1 = 30\,\mathrm{kg} \cdot 9{,}81\,\mathrm{m/s^2} \cdot 2\,\mathrm{m} = 588{,}6\,\mathrm{N\,m}$.« -/
theorem p4_navor : (30 * 9.81 * 2 : ℝ) = 588.6 := by norm_num

/-- Primer 4, rešitev; teža debla D prijemlje v opori in ne vpliva.
trditev: FIZ-SS-1/navor-in-ravnovesje#p4-resitev
besedilo: »$r_2 = \dfrac{588{,}6\,\mathrm{N\,m}}{392{,}4\,\mathrm{N}} = 1{,}5\,\mathrm{m}$. Težji otrok sede bliže opori.« -/
theorem p4_resitev (r₂ N D : ℝ) (h : Ravnovesje [(-2, -(30 * 9.81)), (0, N - D), (r₂, -(40 * 9.81))]) :
    r₂ = 588.6 / 392.4 ∧ (588.6 / 392.4 : ℝ) = 1.5 ∧ r₂ < 2 := by
  have := ((vzvod_iff _ _ _ _ _).1 h).2
  exact ⟨by linarith, by norm_num, by linarith⟩

example := p4_resitev 1.5 (686.7 + 100) 100 ((vzvod_iff _ _ _ _ _).2 (by norm_num))

/-! ## Pogoste napake in povzetek -/

/-- Navor iste sile na krošnji in ob vznožju.
trditev: FIZ-SS-1/navor-in-ravnovesje#napaka-kje
besedilo: »Ista sila na krošnji ima dvanajstkrat večji navor kot ob vznožju« -/
theorem napaka_kje (F : ℝ) (hF : 0 ≤ F) : |nav (0, 0) (0, 6) (F, 0)| = 12 * |nav (0, 0) (0, 0.5) (F, 0)| := by
  rw [(p1_obrazec F 6 hF (by norm_num)).2.2, (p1_obrazec F 0.5 hF (by norm_num)).2.2]; ring

example := napaka_kje 400 (by norm_num)

/-- Sila vzdolž veje: račun z razdaljo do prijemališča da 200, pravi navor je 0; ročica (dolžina pravokotnice) je 0.
trditev: FIZ-SS-1/navor-in-ravnovesje#napaka-razdalja
besedilo: »**Razdalja do prijemališča namesto ročice.** Pri sili vzdolž veje nekdo izračuna $100\,\mathrm{N} \cdot 2\,\mathrm{m} = 200\,\mathrm{N\,m}$. Nosilka gre skozi os, ročica je nič, navor je nič.« -/
theorem napaka_razdalja : (100 * 2 : ℝ) = 200 ∧ nav (0, 0) (2, 0) (-100, 0) = 0 ∧ nav (0, 0) (2, 0) (-100, 0) ≠ 200 ∧
    Nozisce (0, 0) (2, 0) (-100, 0) (0, 0) ∧ dol ((0, 0) - (0, 0)) = 0 :=
  ⟨by norm_num, vzdolz_veje.2.2.1, by rw [vzdolz_veje.2.2.1]; norm_num, vzdolz_veje.1, vzdolz_veje.2.1⟩

/-- Vzvod: F₁ = F₂r₂/r₁; obrnjeni obrazec F₂r₁/r₂ je pri r₁ ≠ r₂ (vse > 0) napačen; dvojna ročica da polovično silo.
trditev: FIZ-SS-1/navor-in-ravnovesje#napaka-obrnjeno
besedilo: »**Obrnjeno sorazmerje pri vzvodu.** Kdor misli, da daljša ročica zahteva večjo silo, zapiše $F_1 = \dfrac{F_2 r_1}{r_2}$. Pri vzvodu sta sila in ročica obratno sorazmerni: dvakrat daljša ročica, pol manjša sila.« -/
theorem napaka_obrnjeno (F₁ F₂ r₁ r₂ G : ℝ) (h2 : 0 < F₂) (hr1 : 0 < r₁) (hr2 : 0 < r₂) (hne : r₁ ≠ r₂) (h : F₁ * r₁ = F₂ * r₂)
    (hG : G * (2 * r₁) = F₂ * r₂) : F₁ ≠ F₂ * r₁ / r₂ ∧ G = F₁ / 2 := by
  refine ⟨fun e => hne ?_, mul_right_cancel₀ hr1.ne' (by linarith)⟩
  rw [eq_div_iff hr2.ne'] at e
  have k : F₂ * (r₁ ^ 2 - r₂ ^ 2) = 0 := by linear_combination r₂ * h - r₁ * e
  have := (mul_eq_zero.1 k).resolve_left h2.ne'
  nlinarith [mul_pos hr1 hr2, (sq_eq_sq₀ hr1.le hr2.le).1 (by linarith)]

example := napaka_obrnjeno 240 1200 1.5 0.3 120 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kepa: 2·3 = 6 ni navor, teža je 19,62, navor pa 58,86.
trditev: FIZ-SS-1/navor-in-ravnovesje#napaka-masa
besedilo: »**Masa namesto teže.** Za kepo $2\,\mathrm{kg}$ na $3\,\mathrm{m}$ nekdo zapiše $2 \cdot 3 = 6\,\mathrm{N\,m}$. Navor je sila krat ročica, zato najprej izračunaj težo: $2\,\mathrm{kg} \cdot 9{,}81\,\mathrm{m/s^2} = 19{,}62\,\mathrm{N}$.« -/
theorem napaka_masa : (2 * 3 : ℝ) = 6 ∧ (2 * 9.81 : ℝ) = 19.62 ∧ |navorL 0 [(3, -(2 * 9.81))]| = 19.62 * 3 ∧ (19.62 * 3 : ℝ) ≠ 6 := by
  norm_num [navorL, abs_of_neg]

/-- Primer 3 brez teže droga (md = 0): leva sila bi bila negativna.
trditev: FIZ-SS-1/navor-in-ravnovesje#napaka-drog
besedilo: »**Pozabljena teža telesa samega.** Kdor v Primeru 3 upošteva le kolut, dobi $F_\mathrm{D} = 212{,}55\,\mathrm{N}$ in $F_\mathrm{L} = -16{,}35\,\mathrm{N}$« -/
theorem napaka_drog (FL FD : ℝ) : (Ravnovesje (drog 0 20 9.81 FL FD) ↔ FD = 212.55 ∧ FL = -16.35) ∧ (-16.35 : ℝ) < 0 := by
  rw [drog_iff]
  refine ⟨?_, by norm_num⟩
  constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨by linarith, by linarith⟩

/-- Ročica je dolžina pravokotnice; če os leži na nosilki (O = P + t·F), je navor nič.
trditev: FIZ-SS-1/navor-in-ravnovesje#povzetek-rocica
besedilo: »Ročica $r$ je pravokotna razdalja od osi do nosilke sile; če nosilka gre skozi os, je navor nič.« -/
theorem povzetek_rocica (O P F N : ℝ × ℝ) (h : Nozisce O P F N) :
    |nav O P F| = dol F * dol (N - O) ∧ (∀ t : ℝ, dol (N - O) ≤ dol (P + t • F - O)) ∧ ∀ t : ℝ, nav (P + t • F) P F = 0 :=
  ⟨(navor O P F N h).1, (navor O P F N h).2, os_na_nosilki P F⟩

example := povzetek_rocica (0, 0) (2, 0) (0, 100) (2, 0) ⟨⟨0, by simp⟩, by norm_num⟩

/-- Povzetek vzvoda.
trditev: FIZ-SS-1/navor-in-ravnovesje#povzetek-vzvod
besedilo: »Vzvod: $F_1 r_1 = F_2 r_2$; daljša ročica, manjša sila.« -/
theorem povzetek_vzvod (F₁ F₂ r₁ r₂ G s : ℝ) (hM : 0 < F₂ * r₂) (hr : 0 < r₁) (hs : r₁ < s) (h2 : G * s = F₂ * r₂)
    (h : ∃ N, Ravnovesje [(-r₁, -F₁), (0, N), (r₂, -F₂)]) : F₁ * r₁ = F₂ * r₂ ∧ G < F₁ :=
  have e := (vzvod_enacba F₁ F₂ r₁ r₂).1 h
  ⟨e, daljsa_rocica F₁ G F₂ r₂ r₁ s hM hr hs e h2⟩

example := povzetek_vzvod 240 1200 1.5 0.3 120 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  ⟨1440, (vzvod_iff _ _ _ _ _).2 (by norm_num)⟩

/-- Povzetek težišča (kot pri podpori med a in b, ki lahko le potiska).
trditev: FIZ-SS-1/navor-in-ravnovesje#povzetek-tezisce
besedilo: »telo se ne prevrne, dokler je težišče nad podporno ploskvijo.« -/
theorem povzetek_tezisce (a b x W : ℝ) (hab : a < b) (hW : 0 < W) :
    (∃ P Q, 0 ≤ P ∧ 0 ≤ Q ∧ Ravnovesje [(a, P), (x, -W), (b, Q)]) ↔ a ≤ x ∧ x ≤ b := podpora hab hW

example := povzetek_tezisce 0 1 0.5 10 (by norm_num) (by norm_num)

/-! ## Drugače -/

/-- Analogija s ploščinama 2·3 in 3·2.
trditev: FIZ-SS-1/navor-in-ravnovesje#ploscini
besedilo: »Levi ima $2 \cdot 3 = 6$ kvadratkov, desni $3 \cdot 2 = 6$. Ploščini sta enaki, zato je vzvod v ravnovesju.« -/
theorem ploscini : (2 * 3 : ℝ) = 6 ∧ (3 * 2 : ℝ) = 6 ∧ Ravnovesje [(-2, -3), (0, 3 + 2), (3, -2)] :=
  ⟨by norm_num, by norm_num, (vzvod_iff _ _ _ _ _).2 (by norm_num)⟩

/-- Ključ: ista sila F > 0, daljša ročica, večji navor.
trditev: FIZ-SS-1/navor-in-ravnovesje#kljuc
besedilo: »ista sila, daljša ročica, večji navor.« -/
theorem kljuc (F r s : ℝ) (hF : 0 < F) (h : r < s) : F * r < F * s := mul_lt_mul_of_pos_left h hF

example := kljuc 100 0.2 0.4 (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Sili F in −F na legah a ≠ b (F ≠ 0): vsota 0, navor glede na nobeno os ni 0.
trditev: FIZ-SS-1/navor-in-ravnovesje#k-dve-sili
besedilo: »Dve nasprotni sili na različnih koncih dasta rezultanto nič, a telo zavrtita.« -/
theorem k_dve_sili (F a b o : ℝ) (hF : F ≠ 0) (hab : a ≠ b) :
    ([(a, F), (b, -F)].map (Prod.snd : ℝ × ℝ → ℝ)).sum = 0 ∧ navorL o [(a, F), (b, -F)] ≠ 0 := by
  refine ⟨by simp, ?_⟩
  have e : navorL o [(a, F), (b, -F)] = (a - b) * F := by simp [navorL]; ring
  rw [e]; exact mul_ne_zero (sub_ne_zero.2 hab) hF

example := k_dve_sili 50 0 3 1 (by norm_num) (by norm_num)

/-- Ročica (razdalja O–N) je enaka razdalji do prijemališča P natanko, ko je sila F ≠ 0 pravokotna na zveznico OP.
trditev: FIZ-SS-1/navor-in-ravnovesje#k-rocica
besedilo: »Ročica je razdalja do nosilke, merjena pravokotno. Do prijemališča je enaka le, če je sila pravokotna na zveznico med osjo in prijemališčem.« -/
theorem k_rocica (O P F N : ℝ × ℝ) (h : Nozisce O P F N) (hF : 0 < F.1 ^ 2 + F.2 ^ 2) :
    dol (N - O) = dol (P - O) ↔ (P.1 - O.1) * F.1 + (P.2 - O.2) * F.2 = 0 := by
  obtain ⟨⟨u, hu⟩, hp⟩ := h
  have e1 : N.1 = P.1 + u * F.1 := by rw [hu]; simp
  have e2 : N.2 = P.2 + u * F.2 := by rw [hu]; simp
  rw [dol, dol, Real.sqrt_inj (by positivity) (by positivity)]
  simp only [Prod.fst_sub, Prod.snd_sub]
  rw [e1, e2] at hp ⊢
  have k : (P.1 - O.1) * F.1 + (P.2 - O.2) * F.2 = -(u * (F.1 ^ 2 + F.2 ^ 2)) := by linear_combination hp
  have k2 : (P.1 + u * F.1 - O.1) ^ 2 + (P.2 + u * F.2 - O.2) ^ 2 =
      (P.1 - O.1) ^ 2 + (P.2 - O.2) ^ 2 - u ^ 2 * (F.1 ^ 2 + F.2 ^ 2) := by linear_combination 2 * u * hp
  rw [k2, k]
  constructor
  · intro h
    have : u ^ 2 * (F.1 ^ 2 + F.2 ^ 2) = 0 := by linarith
    have hu0 : u = 0 := by simpa using (mul_eq_zero.1 this).resolve_right hF.ne'
    rw [hu0]; ring
  · intro h
    have hu0 : u = 0 := (mul_eq_zero.1 (neg_eq_zero.1 h)).resolve_right hF.ne'
    rw [hu0]; ring

example := k_rocica (0, 0) (2, 0) (0, 100) (2, 0) ⟨⟨0, by simp⟩, by norm_num⟩ (by norm_num)

/-- Nosilka skozi os: ročica je 0 in navor je nič.
trditev: FIZ-SS-1/navor-in-ravnovesje#k-skozi-os
besedilo: »Če gre nosilka skozi os, je ročica nič in $M = F \cdot 0 = 0$.« -/
theorem k_skozi_os (O P F N : ℝ × ℝ) (t : ℝ) (h : Nozisce O P F N) (hO : O = P + t • F) :
    dol (N - O) = 0 ∧ |nav O P F| = dol F * 0 ∧ nav O P F = 0 := by
  have h0 : dol (N - O) = 0 := by
    refine le_antisymm ?_ (Real.sqrt_nonneg _)
    refine ((navor O P F N h).2 t).trans (le_of_eq ?_)
    rw [← hO, sub_self]; simp [dol]
  exact ⟨h0, by rw [velikost h, h0], by rw [hO]; exact os_na_nosilki P F t⟩

example := k_skozi_os (0, 0) (2, 0) (-100, 0) (0, 0) 0.02 vzdolz_veje.1 (by norm_num)

/-- Gugalnica 300 N na 2 m in 400 N na 1,5 m.
trditev: FIZ-SS-1/navor-in-ravnovesje#k-gugalnica
besedilo: »Levo: $300\,\mathrm{N} \cdot 2\,\mathrm{m} = 600\,\mathrm{N\,m}$, desno: $400\,\mathrm{N} \cdot 1{,}5\,\mathrm{m} = 600\,\mathrm{N\,m}$. Navora sta enaka, zato gugalnica ostane v ravnovesju.« -/
theorem k_gugalnica : (300 * 2 : ℝ) = 600 ∧ (400 * 1.5 : ℝ) = 600 ∧ Ravnovesje [(-2, -300), (0, 300 + 400), (1.5, -400)] :=
  ⟨by norm_num, by norm_num, (vzvod_iff _ _ _ _ _).2 (by norm_num)⟩

/-- Ključ in matica v (0, 0): navori petih primerov naraščajo, sile pa padajo.
trditev: FIZ-SS-1/navor-in-ravnovesje#k-kljuc
besedilo: »Navori: $0$ (nosilka skozi os); $60$; $75$; $80$ in $100\,\mathrm{N\,m}$. Največja sila ima najmanjši navor, najmanjša sila največjega: šteje produkt $F\,r$.« -/
theorem k_kljuc : nav (0, 0) (0.2, 0) (-400, 0) = 0 ∧ nav (0, 0) (0.2, 0) (0, 300) = 60 ∧ nav (0, 0) (0.3, 0) (0, 250) = 75 ∧
    nav (0, 0) (0.4, 0) (0, 200) = 80 ∧ nav (0, 0) (0.8, 0) (0, 125) = 100 ∧ List.Pairwise (· < ·) ([0, 60, 75, 80, 100] : List ℝ) ∧
    List.Pairwise (· > ·) ([400, 300, 250, 200, 125] : List ℝ) := by
  norm_num [nav]

/-- Vzvod 50 N na 0,6 m: enaka sila 50 N na 0,2 m ga ne uravnovesi.
trditev: FIZ-SS-1/navor-in-ravnovesje#k-vzvod-50
besedilo: »Pri vzvodu morata biti enaka navora, ne sili. Ročici sta različni.« -/
theorem k_vzvod_50 : (50 * 0.6 : ℝ) ≠ 50 * 0.2 ∧ (0.6 : ℝ) ≠ 0.2 := by norm_num

/-- Vzvod: obrnjeno razmerje da 16,7; krajša ročica (0,2 < 0,6) zahteva večjo silo (150 > 50).
trditev: FIZ-SS-1/navor-in-ravnovesje#k-vzvod-16
besedilo: »To je $\dfrac{50 \cdot 0{,}2}{0{,}6}$: razmerje ročic je obrnjeno. Krajša ročica zahteva večjo silo.« -/
theorem k_vzvod_16 (F : ℝ) (h : 50 * 0.6 = F * 0.2) : |(50 * 0.2 / 0.6 : ℝ) - 16.7| < 0.05 ∧ F ≠ 50 * 0.2 / 0.6 ∧ 50 < F := by
  have e : F = 150 := by linarith
  subst e; refine ⟨by rw [abs_lt]; norm_num, by norm_num, by norm_num⟩

example := k_vzvod_16 150 (by norm_num)

/-- Vzvod: 30 je navor.
trditev: FIZ-SS-1/navor-in-ravnovesje#k-vzvod-30
besedilo: »To je navor $50 \cdot 0{,}6 = 30\,\mathrm{N\,m}$, ne sila. Deliti ga moraš še z ročico $0{,}2\,\mathrm{m}$.« -/
theorem k_vzvod_30 (F : ℝ) (h : 50 * 0.6 = F * 0.2) : (50 * 0.6 : ℝ) = 30 ∧ F ≠ 30 ∧ F = 30 / 0.2 := by
  have e : F = 150 := by linarith
  subst e; norm_num

example := k_vzvod_30 150 (by norm_num)

/-- Vzvod: pravilni račun.
trditev: FIZ-SS-1/navor-in-ravnovesje#k-vzvod
besedilo: »$F_2 = \dfrac{F_1 r_1}{r_2} = \dfrac{50\,\mathrm{N} \cdot 0{,}6\,\mathrm{m}}{0{,}2\,\mathrm{m}} = 150\,\mathrm{N}$.« -/
theorem k_vzvod (F₂ N : ℝ) (h : Ravnovesje [(-0.6, -50), (0, N), (0.2, -F₂)]) :
    F₂ = 50 * 0.6 / 0.2 ∧ (50 * 0.6 / 0.2 : ℝ) = 150 := by
  have := ((vzvod_iff _ _ _ _ _).1 h).2
  exact ⟨by linarith, by norm_num⟩

example := k_vzvod 150 200 ((vzvod_iff _ _ _ _ _).2 (by norm_num))

/-- Kepa: navor na 1 m; na 3 m je ročica trikrat daljša.
trditev: FIZ-SS-1/navor-in-ravnovesje#k-kepa-19
besedilo: »To je navor na $1\,\mathrm{m}$. Teža je res enaka, ročica pa je zdaj trikrat daljša.« -/
theorem k_kepa_19 : |navorL 0 [(1, -(2 * 9.81))]| = 19.62 ∧ (3 : ℝ) = 3 * 1 ∧ |navorL 0 [(3, -(2 * 9.81))]| ≠ 19.62 := by
  norm_num [navorL, abs_of_neg]

/-- Kepa: 19,62 : 3 = 6,54; pri isti sili krajša ročica pomeni manjši navor.
trditev: FIZ-SS-1/navor-in-ravnovesje#k-kepa-6
besedilo: »To je deljenje s $3$: bliže osi pomeni krajšo ročico in manjši navor, dlje od osi pa večjega.« -/
theorem k_kepa_6 (F r s : ℝ) (hF : 0 < F) : (19.62 / 3 : ℝ) = 6.54 ∧ (F * r < F * s ↔ r < s) :=
  ⟨by norm_num, mul_lt_mul_iff_right₀ hF⟩

example := k_kepa_6 19.62 1 3 (by norm_num)

/-- Kepa: masa krat ročica.
trditev: FIZ-SS-1/navor-in-ravnovesje#k-kepa-masa
besedilo: »To je $2\,\mathrm{kg} \cdot 3\,\mathrm{m}$. Masa ni sila: v navor vstaviš težo $m\,g = 19{,}62\,\mathrm{N}$.« -/
theorem k_kepa_masa : (2 * 3 : ℝ) = 6 ∧ (2 * 9.81 : ℝ) = 19.62 ∧ |navorL 0 [(3, -(2 * 9.81))]| ≠ 6 := by
  norm_num [navorL, abs_of_neg]

/-- Kepa: pravilni navor.
trditev: FIZ-SS-1/navor-in-ravnovesje#k-kepa
besedilo: »$M = F\,r = 19{,}62\,\mathrm{N} \cdot 3\,\mathrm{m} = 58{,}86\,\mathrm{N\,m}$, trikrat več kot pri $1\,\mathrm{m}$.« -/
theorem k_kepa : |navorL 0 [(3, -(2 * 9.81))]| = 19.62 * 3 ∧ (19.62 * 3 : ℝ) = 58.86 ∧
    |navorL 0 [(3, -(2 * 9.81))]| = 3 * |navorL 0 [(1, -(2 * 9.81))]| := by
  norm_num [navorL, abs_of_neg]

/-- Skala: težišče x čez spodnji rob b: teža (W > 0) glede na rob vrti navzven, ravnovesja s podlago, ki lahko le potiska, ni.
trditev: FIZ-SS-1/navor-in-ravnovesje#k-skala
besedilo: »Takrat teža glede na spodnji rob ustvari navor, ki skalo vrti navzven, podlaga pa ga ne more več uravnovesiti.« -/
theorem k_skala (a b x W : ℝ) (hab : a < b) (hW : 0 < W) (h : b < x) :
    navorL b [(x, -W)] < 0 ∧ ¬ ∃ P Q, 0 ≤ P ∧ 0 ≤ Q ∧ Ravnovesje [(a, P), (x, -W), (b, Q)] :=
  ⟨(prevrnitev a b x W hab hW).2.2 h, fun e => absurd ((podpora hab hW).1 e).2 h.not_ge⟩

example := k_skala 0 1 1.5 10 (by norm_num) (by norm_num) (by norm_num)

end Evklid.Lekcije.FIZ_SS_1.NavorInRavnovesje
