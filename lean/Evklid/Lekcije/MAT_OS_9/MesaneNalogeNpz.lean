/-
vir: content/lessons/MAT-OS-9/mesane-naloge-npz.md
sha256: 5f77d23ae42f003ab8605e56559379b386cacd8a8d861e8cf5bbf144f81ec685
Model: decimalna števila so točna racionalna števila v ℝ; odstotek je decimalno število (20 % = 0,2).
Pitagorov izrek je dokazan z Mathlibovim izrekom za evklidske prostore (c² = a² + b² ⇔ pravi kot), lestev je trikotnik
s točkami in pravim kotom. Ploščina `Pl` in prostornina `Vol` sta Lebesgueovi meri množic točk (`pravokotnik`, `krog`,
`prizma` – tudi valj, `piramida` – tudi stožec, `kocka`); obrazci V = O·v, πr²v in tretjina so dokazani iz presekov. Enoti:
`cm` = 0,01 m, `dm` = 0,1 m; liter je kocka z robom 1 dm, 1 ml je 1 cm³. `odst k x` je k stotin od x. `cena d k n` je cena
najema (dostava d enkrat, vsak dan še k). Verjetnost `Ver Ω p` je #ugodnih/#vseh na množici vijakov (relativna frekvenca je ocena).
»Zaokroži navzgor« je ⌈·⌉ (`Int.ceil`) skupaj z dokazom, da je eno manj premalo. Zaokrožene vrednosti so
dokazane kot |točna − približek| < pol enote zadnjega mesta (π med 3,141592 in 3,141593); »približno« pri
večjih številih (≈ 250 L, ≈ 1000 L) kot zaokrožitev na desetice oziroma stotice.
Ni v Leanu: kateri znak v nalogi pove, kateri sklop potrebuješ (dokazani so obrazci iz stolpca »orodje«), vprašanja in ponujeni
odgovori v Preveri se, navodila za branje naloge, skice in »Na sliki« (faze
gradbišča; dokazan je le prerez valja); simulacija kot slika; »hipotenuza leži nasproti pravega kota« kot
poimenovanje; definicije povprečja, mediane in modusa (v lekciji ni podatkov za račun); smiselnost
(»steber ne more imeti več kot nekaj kubičnih metrov«) kot ocena; besedilo napačnih odgovorov v Preveri se
(dokazano je, da so napačne vrednosti take, kot pravi razlaga). Pitagorov izrek je zapisan brez pogoja
p₁ ≠ p₂, p₃ ≠ p₂: pri izrojenem »trikotniku« je po Mathlibovem dogovoru kot z ničelnim vektorjem π/2,
ekvivalenca velja tudi tedaj.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_9.MesaneNalogeNpz

open Real

/-! ## Orodja: telesa kot množice točk, prostornina in ploščina kot Lebesgueovi meri -/

section Telesa

open MeasureTheory Set

/-- Osnovna ravnina z običajno razdaljo; prostor je `Ravnina × ℝ` (točka ravnine in višina). -/
abbrev Ravnina := EuclideanSpace ℝ (Fin 2)

/-- Ploščina lika (Lebesgueova mera v ravnini). -/
noncomputable def Pl (B : Set Ravnina) : ℝ := (volume B).toReal

/-- Prostornina telesa (Lebesgueova mera v prostoru). -/
noncomputable def Vol (K : Set (Ravnina × ℝ)) : ℝ := (volume K).toReal

/-- Vodoravni presek telesa na višini h. -/
def presek (K : Set (Ravnina × ℝ)) (h : ℝ) : Set Ravnina := {p | (p, h) ∈ K}

/-- Prizma (valj) z osnovno ploskvijo B: vse daljice od (b, 0) do (b + t, v); pokončna je pri t = 0. -/
def prizma (B : Set Ravnina) (t : Ravnina) (v : ℝ) : Set (Ravnina × ℝ) :=
  {x | ∃ b ∈ B, ∃ u ∈ Icc (0:ℝ) 1, x = (b + u • t, u * v)}

/-- Piramida (stožec) z osnovno ploskvijo B: vse daljice od (b, 0) do vrha (T, v). -/
def piramida (B : Set Ravnina) (T : Ravnina) (v : ℝ) : Set (Ravnina × ℝ) :=
  {x | ∃ b ∈ B, ∃ u ∈ Icc (0:ℝ) 1, x = ((1 - u) • b + u • T, u * v)}

/-- Krog s polmerom r in središčem v izhodišču. -/
noncomputable def krog (r : ℝ) : Set Ravnina := Metric.closedBall 0 r

/-- Prostornina telesa med višinama a in b je integral ploščin presekov.
pomozno – orodje za prostornino teles kot mero -/
theorem vol_presekov {K : Set (Ravnina × ℝ)} (hK : MeasurableSet K) {a b : ℝ} (hab : a ≤ b) (A : ℝ → ℝ)
    (hA : Continuous A) (hA0 : ∀ h ∈ Icc a b, 0 ≤ A h)
    (h1 : ∀ h ∈ Icc a b, volume (presek K h) = ENNReal.ofReal (A h))
    (h0 : ∀ h, h ∉ Icc a b → presek K h = ∅) : Vol K = ∫ h in a..b, A h := by
  have e : volume K = ∫⁻ h in Icc a b, ENNReal.ofReal (A h) := by
    rw [Measure.volume_eq_prod, Measure.prod_apply_symm hK, ← lintegral_indicator measurableSet_Icc]; refine lintegral_congr fun h => ?_
    by_cases hh : h ∈ Icc a b
    · rw [indicator_of_mem hh]; exact h1 h hh
    · rw [indicator_of_notMem hh]; have := h0 h hh; unfold presek at this; change volume {p | (p, h) ∈ K} = 0; rw [this, measure_empty]
  rw [Vol, e, ← ofReal_integral_eq_lintegral_ofReal hA.integrableOn_Icc
    ((ae_restrict_iff' measurableSet_Icc).2 (Filter.Eventually.of_forall hA0)),
    ENNReal.toReal_ofReal (setIntegral_nonneg measurableSet_Icc hA0), intervalIntegral.integral_of_le hab, integral_Icc_eq_integral_Ioc]

/-- Prizma in piramida s kompaktno osnovno ploskvijo sta merljivi (sliki kompaktne množice).
pomozno – orodje za prostornino teles kot mero -/
theorem telo_merljivo {B : Set Ravnina} (hB : IsCompact B) (t : Ravnina) (v : ℝ) :
    MeasurableSet (prizma B t v) ∧ MeasurableSet (piramida B t v) := by
  have k : ∀ f : Ravnina × ℝ → Ravnina × ℝ, Continuous f → MeasurableSet {x | ∃ b ∈ B, ∃ u ∈ Icc (0:ℝ) 1, x = f (b, u)} := by
    intro f hf; convert ((hB.prod isCompact_Icc).image hf).measurableSet using 1; ext x; constructor
    · rintro ⟨b, hb, u, hu, rfl⟩; exact ⟨(b, u), ⟨hb, hu⟩, rfl⟩
    · rintro ⟨⟨b, u⟩, ⟨hb, hu⟩, rfl⟩; exact ⟨b, hb, u, hu, rfl⟩
  exact ⟨k (fun q => (q.1 + q.2 • t, q.2 * v)) (by fun_prop), k (fun q => ((1 - q.2) • q.1 + q.2 • t, q.2 * v)) (by fun_prop)⟩

/-- Presek prizme na višini h je vzporedno premaknjena osnovna ploskev.
pomozno – orodje za prostornino teles kot mero -/
theorem presek_prizme (B : Set Ravnina) (t : Ravnina) {v h : ℝ} (hv : 0 < v) (hh : h ∈ Icc 0 v) :
    presek (prizma B t v) h = (fun b => b + (h / v) • t) '' B := by
  ext p; constructor
  · rintro ⟨b, hb, u, hu, e⟩; obtain ⟨e1, e2⟩ := Prod.mk.inj e; exact ⟨b, hb, by rw [e1, e2, mul_div_cancel_right₀ _ hv.ne']⟩
  · rintro ⟨b, hb, rfl⟩; exact ⟨b, hb, h / v, ⟨div_nonneg hh.1 hv.le, (div_le_one hv).2 hh.2⟩, by rw [div_mul_cancel₀ _ hv.ne']⟩

/-- Presek piramide na višini h je osnovna ploskev, pomanjšana v razmerju (v − h)/v.
pomozno – orodje za prostornino teles kot mero -/
theorem presek_piramide (B : Set Ravnina) (T : Ravnina) {v h : ℝ} (hv : 0 < v) (hh : h ∈ Icc 0 v) :
    presek (piramida B T v) h = AffineMap.homothety T ((v - h) / v) '' B := by
  have k : ∀ b : Ravnina, AffineMap.homothety T ((v - h) / v) b = (1 - h / v) • b + (h / v) • T := by
    intro b; rw [AffineMap.homothety_apply, vsub_eq_sub, vadd_eq_add, sub_div, div_self hv.ne']; module
  ext p; constructor
  · rintro ⟨b, hb, u, hu, e⟩; obtain ⟨e1, e2⟩ := Prod.mk.inj e; exact ⟨b, hb, by rw [k, e1, e2, mul_div_cancel_right₀ _ hv.ne']⟩
  · rintro ⟨b, hb, rfl⟩; exact ⟨b, hb, h / v, ⟨div_nonneg hh.1 hv.le, (div_le_one hv).2 hh.2⟩, by rw [div_mul_cancel₀ _ hv.ne', ← k]⟩

/-- Zunaj višin 0 do v prizma in piramida nimata točk.
pomozno – orodje za prostornino teles kot mero -/
theorem presek_prazen (B : Set Ravnina) (t : Ravnina) {v h : ℝ} (hv : 0 < v) (hh : h ∉ Icc 0 v) :
    presek (prizma B t v) h = ∅ ∧ presek (piramida B t v) h = ∅ := by
  constructor <;>
  · refine eq_empty_of_forall_notMem ?_; rintro p ⟨b, -, u, hu, e⟩; obtain ⟨-, e2⟩ := Prod.mk.inj e
    exact hh (e2 ▸ ⟨mul_nonneg hu.1 hv.le, by nlinarith [hu.2]⟩)

/-- Ploščina preseka prizme je O, piramide O·((v − h)/v)².
pomozno – orodje za prostornino teles kot mero -/
theorem ploscina_preseka {B : Set Ravnina} (hB : IsCompact B) (t : Ravnina) {v h : ℝ} (hv : 0 < v)
    (hh : h ∈ Icc 0 v) : volume (presek (prizma B t v) h) = ENNReal.ofReal (Pl B) ∧
    volume (presek (piramida B t v) h) = ENNReal.ofReal (Pl B * ((v - h) / v) ^ 2) := by
  have e : ENNReal.ofReal (Pl B) = volume B := ENNReal.ofReal_toReal hB.measure_lt_top.ne; constructor
  · rw [presek_prizme B t hv hh, e, image_add_right, measure_preimage_add_right]
  · rw [presek_piramide B t hv hh, Measure.addHaar_image_homothety, finrank_euclideanSpace_fin,
      abs_of_nonneg (by positivity), mul_comm (Pl B), ENNReal.ofReal_mul (by positivity), e]

/-- Prostornina prizme in valja, pokončnega ali poševnega: V = S·v.
pomozno – orodje za prostornino teles kot mero -/
theorem vol_prizme {B : Set Ravnina} (hB : IsCompact B) (t : Ravnina) {v : ℝ} (hv : 0 < v) : Vol (prizma B t v) = Pl B * v := by
  rw [vol_presekov (telo_merljivo hB t v).1 hv.le (fun _ => Pl B) continuous_const
    (fun _ _ => ENNReal.toReal_nonneg) (fun h hh => (ploscina_preseka hB t hv hh).1)
    (fun h hh => (presek_prazen B t hv hh).1)]
  simp; ring

/-- Integral pomanjšav: ∫₀ᵛ ((v − h)/v)² dh = v/3, pomnožen s S.
pomozno – orodje za prostornino teles kot mero -/
theorem integral_pomanjsav (S v : ℝ) (hv : 0 < v) : ∫ h in (0:ℝ)..v, S * ((v - h) / v) ^ 2 = S * v / 3 := by
  have hF : ∀ x ∈ uIcc (0:ℝ) v, HasDerivAt (fun h : ℝ => -(S * (v - h) ^ 3 / (3 * v ^ 2)))
      (S * ((v - x) / v) ^ 2) x := by
    intro x _; have h1 := (((hasDerivAt_id' x).const_sub v).pow 3).const_mul (-(S / (3 * v ^ 2)))
    refine (h1.congr_deriv ?_).congr_of_eventuallyEq (Filter.Eventually.of_forall fun h => ?_)
    · norm_num; field_simp
    · simp only [Pi.pow_apply]; ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF
    ((by fun_prop : Continuous fun h : ℝ => S * ((v - h) / v) ^ 2).intervalIntegrable 0 v)]
  field_simp; ring

/-- Prostornina piramide in stožca, pokončnega ali poševnega (vrh kjerkoli na višini v): V = S·v/3.
pomozno – orodje za prostornino teles kot mero -/
theorem vol_piramide {B : Set Ravnina} (hB : IsCompact B) (T : Ravnina) {v : ℝ} (hv : 0 < v) : Vol (piramida B T v) = Pl B * v / 3 := by
  have h0 : 0 ≤ Pl B := ENNReal.toReal_nonneg
  rw [vol_presekov (telo_merljivo hB T v).2 hv.le (fun h => Pl B * ((v - h) / v) ^ 2) (by fun_prop)
    (fun _ _ => by positivity) (fun h hh => (ploscina_preseka hB T hv hh).2)
    (fun h hh => (presek_prazen B T hv hh).2), integral_pomanjsav _ v hv]

/-- Krog je kompakten.
pomozno – orodje za prostornino teles kot mero -/
theorem krog_komp (r : ℝ) : IsCompact (krog r) := isCompact_closedBall 0 r

/-- Ploščina kroga πr² (mera).
pomozno – orodje za prostornino teles kot mero -/
theorem pl_krog {r : ℝ} (hr : 0 ≤ r) : Pl (krog r) = π * r ^ 2 := by
  rw [Pl, krog, EuclideanSpace.volume_closedBall_fin_two, ENNReal.toReal_mul, ENNReal.toReal_pow,
    ENNReal.toReal_ofReal hr, ENNReal.toReal_ofReal pi_pos.le]; ring

/-- Prostornina valja in stožca s polmerom r in višino v (t oziroma T poljubna: tudi poševna).
pomozno – orodje za prostornino teles kot mero -/
theorem vol_valja_stozca {r v : ℝ} (hr : 0 ≤ r) (hv : 0 < v) (t : Ravnina) :
    Vol (prizma (krog r) t v) = π * r ^ 2 * v ∧ Vol (piramida (krog r) t v) = π * r ^ 2 * v / 3 := by
  rw [vol_prizme (krog_komp r) t hv, vol_piramide (krog_komp r) t hv, pl_krog hr]; simp

/-- Pravokotnik s stranicama a in b. -/
def pravokotnik (a b : ℝ) : Set Ravnina := {p | 0 ≤ p 0 ∧ p 0 ≤ a ∧ 0 ≤ p 1 ∧ p 1 ≤ b}

/-- Pravokotnik je kompakten in ima ploščino a · b.
pomozno – orodje: ploščina pravokotnika kot mera -/
theorem pl_pravokotnika {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    IsCompact (pravokotnik a b) ∧ Pl (pravokotnik a b) = a * b := by
  have e : pravokotnik a b = (WithLp.ofLp : Ravnina → Fin 2 → ℝ) ⁻¹' Icc 0 ![a, b] := by
    ext p; simp [pravokotnik, Pi.le_def, Fin.forall_fin_two]; tauto
  constructor
  · rw [e]; exact (EuclideanSpace.equiv (Fin 2) ℝ).toHomeomorph.isCompact_preimage.2 isCompact_Icc
  · rw [Pl, e, (PiLp.volume_preserving_ofLp (Fin 2)).measure_preimage measurableSet_Icc.nullMeasurableSet,
      Real.volume_Icc_pi_toReal (by intro i; fin_cases i <;> simp [ha, hb])]
    simp [Fin.prod_univ_two]

/-- Kocka z robom a: prizma nad kvadratom a × a z višino a. -/
def kocka (a : ℝ) : Set (Ravnina × ℝ) := prizma (pravokotnik a a) 0 a

/-- Prostornina kocke z robom a je a³.
pomozno – orodje: prostornina kocke kot mera -/
theorem vol_kocke {a : ℝ} (ha : 0 < a) : Vol (kocka a) = a ^ 3 := by
  rw [kocka, vol_prizme (pl_pravokotnika ha.le ha.le).1 0 ha, (pl_pravokotnika ha.le ha.le).2]; ring

end Telesa

/-- 1 cm v metrih. -/
noncomputable def cm : ℝ := 1 / 100

/-- 1 dm v metrih. -/
noncomputable def dm : ℝ := 1 / 10

/-- k odstotkov osnove x: k stotin od x. -/
noncomputable def odst (k x : ℝ) : ℝ := k * (x / 100)

/-- Cena najema po n dneh: dostava d enkrat, vsak dan doda k. -/
noncomputable def cena (d k : ℝ) : ℕ → ℝ
  | 0 => d
  | n + 1 => cena d k n + k

/-- Cena po n dneh je kn + d.
pomozno – obrazec za ceno iz dnevnega prištevanja -/
theorem cena_obrazec (d k : ℝ) (n : ℕ) : cena d k n = k * n + d := by
  induction n with
  | zero => simp [cena]
  | succ n ih => rw [cena, ih]; push_cast; ring

/-! ## Zakaj se tega učimo, Blok 1: odstotki -/

/-- Zemljevid sklopov (odstotki): del je p · osnova natanko tedaj, ko je del : osnova = p; k odstotkov osnove je (k/100) · osnova.
trditev: MAT-OS-9/mesane-naloge-npz#orodje-odstotki
besedilo: »$\text{del} = p \cdot \text{osnova}$« -/
theorem orodje_odstotki (del p osnova k : ℝ) (h : osnova ≠ 0) :
    (del / osnova = p ↔ del = p * osnova) ∧ odst k osnova = k / 100 * osnova :=
  ⟨div_eq_iff h, by unfold odst; ring⟩
/-- Predpostavka trditve `orodje_odstotki` se da izpolniti (15 % od 60 je 9). -/
example := orodje_odstotki 9 (15 / 100) 60 15 (by norm_num)

/-- Zakaj se tega učimo, Blok 1: −20 % pomeni ·0,8 (1 − 0,2), +20 % pomeni ·1,2; 300·0,8 = 240,
240·1,2 = 288, skupaj 300·0,8·1,2 = 288 ≠ 300.
trditev: MAT-OS-9/mesane-naloge-npz#telefon
besedilo: »Zato je telefon na koncu vreden $300 \cdot 0{,}8 \cdot 1{,}2 = 288\,€$.« -/
theorem telefon :
    (1:ℝ) - 0.2 = 0.8 ∧ (1:ℝ) + 0.2 = 1.2 ∧ (300:ℝ) * 0.8 = 240 ∧ (240:ℝ) * 1.2 = 288 ∧
    (300:ℝ) * 0.8 * 1.2 = 288 ∧ (288:ℝ) ≠ 300 := by norm_num

/-- Blok 1 (hitro vprašanje): 15 % od 60 € je 0,15·60 = 9 €.
trditev: MAT-OS-9/mesane-naloge-npz#blok1
besedilo: »$0{,}15 \cdot 60 = 9\,€$.« -/
theorem blok1 : (0.15 : ℝ) * 60 = 9 := by norm_num

/-- Blok 1 (premisli): najprej +20 % in nato −20 %: 300·1,2 = 360, 360·0,8 = 288; vrstni red faktorjev ne
vpliva na rezultat (x·a·b = x·b·a).
trditev: MAT-OS-9/mesane-naloge-npz#premisli-vrstni-red
besedilo: »Enak: $300 \cdot 1{,}2 = 360$ in $360 \cdot 0{,}8 = 288$, torej $288\,€$. Pri množenju vrstni red faktorjev ne vpliva na rezultat.« -/
theorem premisli_vrstni_red (x a b : ℝ) :
    (300:ℝ) * 1.2 = 360 ∧ (360:ℝ) * 0.8 = 288 ∧ x * a * b = x * b * a := ⟨by norm_num, by norm_num, by ring⟩

/-- Bolj natančno: pocenitev in podražitev za isti delež p dasta faktor (1 − p)(1 + p) = 1 − p², v obeh
vrstnih redih; za p = 0,2: 1 − 0,04 = 0,96 in 300·0,96 = 288, cena pade za
1 − 0,96 = 0,04 = 4 %; za p ≠ 0 je končna cena (x > 0) vedno nižja.
trditev: MAT-OS-9/mesane-naloge-npz#odstotki-se-ne-iznicijo
besedilo: »Ker je $p^2$ pri vsakem $p \neq 0$ pozitiven, je končna cena vedno nižja od začetne, ne glede na vrstni red.« -/
theorem odstotki_se_ne_iznicijo (p x : ℝ) (hp : p ≠ 0) (hx : 0 < x) :
    (1 - p) * (1 + p) = 1 - p ^ 2 ∧ (1 + p) * (1 - p) = 1 - p ^ 2 ∧ x * ((1 - p) * (1 + p)) < x ∧
    (1:ℝ) - 0.2 ^ 2 = 1 - 0.04 ∧ (1:ℝ) - 0.04 = 0.96 ∧ (300:ℝ) * 0.96 = 288 ∧ (1:ℝ) - 0.96 = 0.04 := by
  have hp2 : 0 < p ^ 2 := by positivity
  refine ⟨by ring, by ring, by nlinarith, by norm_num, by norm_num, by norm_num, by norm_num⟩
/-- Predpostavke trditve `odstotki_se_ne_iznicijo` se dajo izpolniti (p = 0,2, x = 300). -/
example := odstotki_se_ne_iznicijo 0.2 300 (by norm_num) (by norm_num)

/-- Preveri se (4): po 25 % popusta ostane x − 25 % · x = 0,75x; to je 60 natanko pri x = 80. Preizkus: 25 % od 80 je 20,
80 − 20 = 60.
trditev: MAT-OS-9/mesane-naloge-npz#vrtalnik-resitev
besedilo: »Po popustu ostane $75\,\%$ cene: $0{,}75 \cdot x = 60$, zato $x = 80\,€$. Preizkus: $25\,\%$ od $80\,€$ je $20\,€$, $80 - 20 = 60$.« -/
theorem vrtalnik_resitev (x : ℝ) : x - odst 25 x = odst 75 x ∧ odst 75 x = 0.75 * x ∧ (x - odst 25 x = 60 ↔ x = 80) ∧
    odst 25 80 = 20 ∧ (80:ℝ) - 20 = 60 := by
  unfold odst
  refine ⟨by ring, by ring, ?_, by norm_num, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Pogoste napake (prva), Preveri se (4): po 25 % popusta je cena 60 €: 0,75·x = 60 natanko pri x = 80
(ne 60 + 15 = 75 ali 60 + 25 = 85); preizkus 25 % od 80 je 20, 80 − 20 = 60.
trditev: MAT-OS-9/mesane-naloge-npz#vrtalnik
besedilo: »prvotna cena ni $60 + 15 = 75\,€$. Velja $0{,}75 \cdot x = 60$, zato $x = 80\,€$.« -/
theorem vrtalnik (x : ℝ) :
    (0.75 * x = 60 ↔ x = 80) ∧ (1:ℝ) - 0.25 = 0.75 ∧ (0.25 : ℝ) * 60 = 15 ∧ (60:ℝ) + 15 = 75 ∧
    (75:ℝ) ≠ 80 ∧ (60:ℝ) + 25 = 85 ∧ (0.25 : ℝ) * 80 = 20 ∧ (80:ℝ) - 20 = 60 := by
  refine ⟨⟨fun h => by linarith, by rintro rfl; norm_num⟩, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num, by norm_num⟩

/-! ## Blok 2: linearna funkcija in enačbe -/

/-- Zemljevid sklopov (funkcija): količina, ki se začne z n in se z vsako enoto (npr. dnevom) spremeni za k, je natanko y = kx + n.
trditev: MAT-OS-9/mesane-naloge-npz#orodje-funkcija
besedilo: »cena na enoto | $y = kx + n$« -/
theorem orodje_funkcija (f : ℕ → ℝ) (k n : ℝ) :
    (f 0 = n ∧ ∀ x, f (x + 1) - f x = k) ↔ ∀ x : ℕ, f x = k * x + n := by
  constructor
  · rintro ⟨h0, h⟩ x
    induction x with
    | zero => simp [h0]
    | succ x ih => push_cast; linarith [h x]
  · intro h
    refine ⟨by simp [h], fun x => ?_⟩
    rw [h, h]; push_cast; ring

/-- Zgled za `orodje_funkcija` (mešalnik: 20 € in 15 € na dan). -/
example := (orodje_funkcija (cena 20 15) 15 20).mp ⟨rfl, fun _ => add_sub_cancel_left _ _⟩

/-- Blok 2: dostava 20 € enkrat in 15 € za vsak dan; cena za x dni je 15x + 20. 15 je cena na dan (vsak dan se prišteje), 20 je
začetna vrednost (0 dni). Pri znani ceni c dobimo dneve z enačbo: x = (c − 20)/15.
trditev: MAT-OS-9/mesane-naloge-npz#blok2-cena
besedilo: »Najem betonskega mešalnika stane $15\,€$ na dan, dostava pa enkrat $20\,€$. Cena za $x$ dni je $c = 15x + 20$. To je linearna funkcija: $15$ je cena na dan (smerni koeficient), $20$ je začetna vrednost. Ko poznaš ceno in iščeš dneve, rešiš enačbo.« -/
theorem blok2_cena (x : ℕ) (c : ℝ) : cena 20 15 x = 15 * x + 20 ∧ cena 20 15 (x + 1) - cena 20 15 x = 15 ∧
    cena 20 15 0 = 20 ∧ (cena 20 15 x = c ↔ (x:ℝ) = (c - 20) / 15) := by
  refine ⟨cena_obrazec _ _ _, add_sub_cancel_left _ _, rfl, ?_⟩
  rw [cena_obrazec, eq_div_iff (by norm_num)]
  constructor <;> intro h <;> linarith

/-- Blok 2: c = 15x + 20; za 3 dni 15·3 + 20 = 65 €.
trditev: MAT-OS-9/mesane-naloge-npz#blok2
besedilo: »$15 \cdot 3 + 20 = 65\,€$.« -/
theorem blok2 : (15:ℝ) * 3 + 20 = 65 := by norm_num

/-- Blok 2, Povzetek: pri f(x) = kx + n je n začetna vrednost (f(0) = n), k pa sprememba na enoto
(f(x + 1) − f(x) = k); za c(x) = 15x + 20: c(0) = 20 in c(x + 1) − c(x) = 15 (cena na dan).
trditev: MAT-OS-9/mesane-naloge-npz#k-in-n
besedilo: »Linearna funkcija $y = kx + n$: $k$ je sprememba na enoto, $n$ začetna vrednost« -/
theorem k_in_n (k n x : ℝ) :
    k * 0 + n = n ∧ (k * (x + 1) + n) - (k * x + n) = k ∧
      (15:ℝ) * 0 + 20 = 20 ∧ (15 * (x + 1) + 20) - (15 * x + 20) = 15 :=
  ⟨by ring, by ring, by ring, by ring⟩

/-- Primer 4, korak 1: cena najema za x dni je 95 € natanko, ko velja 15x + 20 = 95.
trditev: MAT-OS-9/mesane-naloge-npz#primer4-enacba
besedilo: »Iz besedila zapišemo enačbo: $15x + 20 = 95$.« -/
theorem primer4_enacba (x : ℕ) : (cena 20 15 x = 95 ↔ (15:ℝ) * x + 20 = 95) ∧ (cena 20 15 x = 95 ↔ x = 5) := by
  rw [cena_obrazec]
  refine ⟨Iff.rfl, fun h => ?_, fun h => by subst h; norm_num⟩
  have : (x:ℝ) = 5 := by linarith
  exact_mod_cast this

/-- Primer 4, korak 2: odštejemo 20 na obeh straneh: enačba je enakovredna 15x = 75.
trditev: MAT-OS-9/mesane-naloge-npz#primer4-korak2
besedilo: »Na obeh straneh odštejemo $20$: $15x = 75$.« -/
theorem primer4_korak2 (x : ℝ) : (15 * x + 20 = 95 ↔ 15 * x + 20 - 20 = 95 - 20) ∧
    (15 * x + 20 - 20 = 95 - 20 ↔ 15 * x = 75) :=
  ⟨by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith⟩

/-- Primer 4: 15x + 20 = 95 natanko pri x = 5 (15x = 75, x = 75 : 15 = 5); preizkus 15·5 + 20 = 95.
trditev: MAT-OS-9/mesane-naloge-npz#primer4
besedilo: »$x = 75 : 15 = 5$ dni. Preizkus: $15 \cdot 5 + 20 = 95\,€$.« -/
theorem primer4 (x : ℝ) :
    (15 * x + 20 = 95 ↔ 15 * x = 75) ∧ (15 * x = 75 ↔ x = 5) ∧ (75:ℝ) / 15 = 5 ∧ (15:ℝ) * 5 + 20 = 95 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, by rintro rfl; norm_num⟩,
    by norm_num, by norm_num⟩

/-- Preveri se (1): najem lestve z 12 € dostave in 8 € na dan stane 8x + 12: vsak dan doda 8 €, dostava 12 € je vedno zraven (tudi
pri 0 dneh).
trditev: MAT-OS-9/mesane-naloge-npz#preveri1-cena
besedilo: »Cena je $c = 8x + 12$: vsak dan doda $8\,€$, dostava $12\,€$ je vedno zraven.« -/
theorem preveri1_cena (x : ℕ) : cena 12 8 x = 8 * x + 12 ∧ cena 12 8 (x + 1) = cena 12 8 x + 8 ∧ cena 12 8 0 = 12 ∧
    cena 12 8 x - 8 * x = 12 := by
  refine ⟨cena_obrazec _ _ _, rfl, rfl, ?_⟩
  rw [cena_obrazec]; ring

/-- Preveri se (1): c(x) = 8x + 12 da 20, 28, 36 za 1, 2, 3 dni; napačni tabeli: brez dostave 8x (8, 16, 24)
in dostava vsak dan 20x (20, 40, 60).
pomozno – razlaga (>) in povratni informaciji povedo le formulo c = 8x + 12, vrednosti tabel (20, 28, 36; 8, 16, 24; 20, 40, 60) ne navedejo -/
theorem preveri1 :
    (8:ℝ) * 1 + 12 = 20 ∧ (8:ℝ) * 2 + 12 = 28 ∧ (8:ℝ) * 3 + 12 = 36 ∧
    (8:ℝ) * 1 = 8 ∧ (8:ℝ) * 2 = 16 ∧ (8:ℝ) * 3 = 24 ∧
    (20:ℝ) * 1 = 20 ∧ (20:ℝ) * 2 = 40 ∧ (20:ℝ) * 3 = 60 ∧ (8:ℝ) * 2 + 12 ≠ 40 := by norm_num

/-! ## Blok 3: Pitagorov izrek -/

/-- Blok 3, Povzetek: v trikotniku p₁p₂p₃ (tudi izrojenem, glej glavo) (evklidska ravnina) velja |p₁p₃|² = |p₁p₂|² + |p₃p₂|² natanko
tedaj, ko je kot pri p₂ pravi: zato zidarjev preizkus 60² + 80² = 100² zagotovi pravi vogal.
trditev: MAT-OS-9/mesane-naloge-npz#pitagora
besedilo: »Pitagorov izrek: $c^2 = a^2 + b^2$« -/
theorem pitagora (p₁ p₂ p₃ : EuclideanSpace ℝ (Fin 2)) :
    dist p₁ p₃ * dist p₁ p₃ = dist p₁ p₂ * dist p₁ p₂ + dist p₃ p₂ * dist p₃ p₂ ↔
      EuclideanGeometry.angle p₁ p₂ p₃ = π / 2 :=
  EuclideanGeometry.dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two p₁ p₂ p₃

/-- Zemljevid sklopov (Pitagorov izrek): pri pravem kotu v p₂ je kvadrat hipotenuze p₁p₃ vsota kvadratov katet; diagonala
pravokotnika s stranicama a in b ima kvadrat a² + b².
trditev: MAT-OS-9/mesane-naloge-npz#orodje-pitagora
besedilo: »pravi kot, diagonala, lestev | $c^2 = a^2 + b^2$« -/
theorem orodje_pitagora (p₁ p₂ p₃ : Ravnina) (h : EuclideanGeometry.angle p₁ p₂ p₃ = π / 2) (a b : ℝ) :
    dist p₁ p₃ ^ 2 = dist p₁ p₂ ^ 2 + dist p₃ p₂ ^ 2 ∧ dist (!₂[0, 0] : Ravnina) !₂[a, b] ^ 2 = a ^ 2 + b ^ 2 := by
  refine ⟨by simpa only [sq] using (pitagora p₁ p₂ p₃).mpr h, ?_⟩
  rw [EuclideanSpace.dist_eq, Real.sq_sqrt (by positivity)]
  simp [Fin.sum_univ_two, Real.dist_eq]

/-- Trikotnik (a, 0), (0, 0), (0, b): pravi kot v izhodišču, kateti a in b, hipotenuza √(a² + b²).
pomozno – konkreten trikotnik za zglede izpolnljivosti -/
theorem pravi_trikotnik (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    EuclideanGeometry.angle (!₂[a, 0] : Ravnina) !₂[0, 0] !₂[0, b] = π / 2 ∧ dist (!₂[a, 0] : Ravnina) !₂[0, 0] = a ∧
      dist (!₂[0, b] : Ravnina) !₂[0, 0] = b ∧ dist (!₂[a, 0] : Ravnina) !₂[0, b] = √(a ^ 2 + b ^ 2) := by
  have h1 : dist (!₂[a, 0] : Ravnina) !₂[0, 0] = a := by
    simp [EuclideanSpace.dist_eq, Fin.sum_univ_two, Real.dist_eq, Real.sqrt_sq ha]
  have h2 : dist (!₂[0, b] : Ravnina) !₂[0, 0] = b := by
    simp [EuclideanSpace.dist_eq, Fin.sum_univ_two, Real.dist_eq, Real.sqrt_sq hb]
  have h3 : dist (!₂[a, 0] : Ravnina) !₂[0, b] = √(a ^ 2 + b ^ 2) := by
    simp [EuclideanSpace.dist_eq, Fin.sum_univ_two, Real.dist_eq]
  refine ⟨(pitagora _ _ _).mp ?_, h1, h2, h3⟩
  rw [h1, h2, h3, Real.mul_self_sqrt (by positivity)]; ring
/-- Predpostavka trditve `orodje_pitagora` se da izpolniti (kateti 3 in 4). -/
example := orodje_pitagora _ _ _ (pravi_trikotnik 3 4 (by norm_num) (by norm_num)).1 3 4

/-- Blok 3 (hitro vprašanje): pravokotni trikotnik s katetama 6 in 8 ima hipotenuzo √(36 + 64) = 10.
trditev: MAT-OS-9/mesane-naloge-npz#hipotenuza-6-8
besedilo: »$\sqrt{36 + 64} = 10\,\mathrm{dm}$« -/
theorem hipotenuza_6_8 (p₁ p₂ p₃ : Ravnina) (h : EuclideanGeometry.angle p₁ p₂ p₃ = π / 2) (ha : dist p₁ p₂ = 6)
    (hb : dist p₃ p₂ = 8) : dist p₁ p₃ = √(36 + 64) ∧ √((36:ℝ) + 64) = 10 := by
  have h1 := (orodje_pitagora p₁ p₂ p₃ h 0 0).1
  rw [ha, hb] at h1
  refine ⟨?_, by rw [show (36:ℝ) + 64 = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]⟩
  rw [show (36:ℝ) + 64 = 6 ^ 2 + 8 ^ 2 by norm_num, ← h1, Real.sqrt_sq dist_nonneg]
/-- Predpostavke trditve `hipotenuza_6_8` se dajo izpolniti. -/
example := hipotenuza_6_8 _ _ _ ((pravi_trikotnik 6 8 (by norm_num) (by norm_num)).1)
  ((pravi_trikotnik 6 8 (by norm_num) (by norm_num)).2.1) ((pravi_trikotnik 6 8 (by norm_num) (by norm_num)).2.2.1)

/-- Blok 3: 60² + 80² = 100²; hitro vprašanje √(36 + 64) = 10 (6² = 36, 8² = 64).
trditev: MAT-OS-9/mesane-naloge-npz#blok3
besedilo: »Razdalja med oznakama mora biti točno $100\,\mathrm{cm}$, saj je $60^2 + 80^2 = 100^2$.« -/
theorem blok3 : (60:ℝ) ^ 2 + 80 ^ 2 = 100 ^ 2 ∧ (6:ℝ) ^ 2 = 36 ∧ (8:ℝ) ^ 2 = 64 ∧ √((36:ℝ) + 64) = 10 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  rw [show (36:ℝ) + 64 = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Blok 3, Primer 1 (korak 4), Pogoste napake (zadnja), Na sliki: hipotenuza je najdaljša stranica: iz
c² = a² + b² z b > 0 (in a, c ≥ 0) sledi a < c; seštevanje √(c² + a²) bi dalo več kot c (a > 0).
trditev: MAT-OS-9/mesane-naloge-npz#kateta-krajsa
besedilo: »Hipotenuza leži nasproti pravega kota in je vedno najdaljša stranica.« -/
theorem kateta_krajsa (a b c : ℝ) (ha : 0 ≤ a) (hb : 0 < b) (hc : 0 ≤ c) (h : c ^ 2 = a ^ 2 + b ^ 2) :
    a < c ∧ (0 < a → c < √(c ^ 2 + a ^ 2)) := by
  refine ⟨by nlinarith, fun ha' => ?_⟩
  rw [show c = √(c ^ 2) from (Real.sqrt_sq hc).symm]
  rw [Real.sq_sqrt (by positivity)]
  exact Real.sqrt_lt_sqrt (by positivity) (by nlinarith)
/-- Predpostavke trditve `kateta_krajsa` se dajo izpolniti (lestev: a = 1,4, b = 4,8, c = 5). -/
example := (kateta_krajsa 1.4 4.8 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num)

/-- Primer 1 (obrazec): v trikotniku s pravim kotom v p₂, hipotenuzo c = |p₁p₃| in kateto a = |p₁p₂| je druga kateta
b = |p₃p₂| = √(c² − a²).
trditev: MAT-OS-9/mesane-naloge-npz#kateta-obrazec
besedilo: »Pitagorov izrek, iščemo kateto: $b = \sqrt{c^2 - a^2}$« -/
theorem kateta_obrazec (p₁ p₂ p₃ : Ravnina) (h : EuclideanGeometry.angle p₁ p₂ p₃ = π / 2) :
    dist p₃ p₂ = √(dist p₁ p₃ ^ 2 - dist p₁ p₂ ^ 2) := by
  rw [(orodje_pitagora p₁ p₂ p₃ h 0 0).1, add_sub_cancel_left, Real.sqrt_sq dist_nonneg]
/-- Predpostavka trditve `kateta_obrazec` se da izpolniti (lestev). -/
example := kateta_obrazec _ _ _ (pravi_trikotnik 1.4 4.8 (by norm_num) (by norm_num)).1

/-- Primer 1, korak 2: lestev p₁p₃ dolžine 5 je hipotenuza, p₁ je 1,4 od zidu, v p₂ je pravi kot. Kvadrat višine je
c² − a² = 25 − 1,96 = 23,04.
trditev: MAT-OS-9/mesane-naloge-npz#primer1-korak2
besedilo: »$c^2 - a^2 = 25 - 1{,}96 = 23{,}04$, v $\mathrm{m^2}$. Odštevamo, ker iščemo kateto.« -/
theorem primer1_korak2 (p₁ p₂ p₃ : Ravnina) (h : EuclideanGeometry.angle p₁ p₂ p₃ = π / 2) (hc : dist p₁ p₃ = 5)
    (ha : dist p₁ p₂ = 1.4) : dist p₃ p₂ ^ 2 = dist p₁ p₃ ^ 2 - dist p₁ p₂ ^ 2 ∧
      dist p₁ p₃ ^ 2 - dist p₁ p₂ ^ 2 = 25 - 1.96 ∧ (25:ℝ) - 1.96 = 23.04 := by
  refine ⟨by rw [(orodje_pitagora p₁ p₂ p₃ h 0 0).1]; ring, by rw [hc, ha]; norm_num, by norm_num⟩

/-- Lestev z višino 4,8, razdaljo od zidu 1,4 in dolžino 5.
pomozno – konkretna lestev za zglede izpolnljivosti -/
theorem lestev_obstaja : dist (!₂[1.4, 0] : Ravnina) !₂[0, 4.8] = 5 := by
  rw [(pravi_trikotnik 1.4 4.8 (by norm_num) (by norm_num)).2.2.2, show (1.4:ℝ) ^ 2 + 4.8 ^ 2 = 5 ^ 2 by norm_num,
    Real.sqrt_sq (by norm_num)]
/-- Predpostavke trditve `primer1_korak2` se dajo izpolniti. -/
example := primer1_korak2 _ _ _ ((pravi_trikotnik 1.4 4.8 (by norm_num) (by norm_num)).1) lestev_obstaja
  ((pravi_trikotnik 1.4 4.8 (by norm_num) (by norm_num)).2.1)

/-- Primer 1, korak 3: višina, do katere sega lestev, je √23,04 = 4,8.
trditev: MAT-OS-9/mesane-naloge-npz#primer1-korak3
besedilo: »$b = \sqrt{23{,}04} = 4{,}8$, torej $4{,}8\,\mathrm{m}$.« -/
theorem primer1_korak3 (p₁ p₂ p₃ : Ravnina) (h : EuclideanGeometry.angle p₁ p₂ p₃ = π / 2) (hc : dist p₁ p₃ = 5)
    (ha : dist p₁ p₂ = 1.4) : dist p₃ p₂ = √(23.04 : ℝ) ∧ √(23.04 : ℝ) = 4.8 := by
  obtain ⟨-, h2, h3⟩ := primer1_korak2 p₁ p₂ p₃ h hc ha
  refine ⟨by rw [kateta_obrazec p₁ p₂ p₃ h, h2, h3], ?_⟩
  rw [show (23.04 : ℝ) = 4.8 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Predpostavke trditve `primer1_korak3` se dajo izpolniti. -/
example := primer1_korak3 _ _ _ ((pravi_trikotnik 1.4 4.8 (by norm_num) (by norm_num)).1) lestev_obstaja
  ((pravi_trikotnik 1.4 4.8 (by norm_num) (by norm_num)).2.1)

/-- Primer 1 (lestev): za višino b > 0 velja b² + 1,4² = 5² natanko pri b = 4,8; c² − a² = 25 − 1,96 =
23,04, √23,04 = 4,8 < 5; napačno √(25 + 1,96) > 5.
trditev: MAT-OS-9/mesane-naloge-npz#primer1
besedilo: »Odgovor: lestev sega $4{,}8\,\mathrm{m}$ visoko.« -/
theorem primer1 (b : ℝ) (hb : 0 < b) :
    (b ^ 2 + 1.4 ^ 2 = 5 ^ 2 ↔ b = 4.8) ∧ (5:ℝ) ^ 2 - 1.4 ^ 2 = 25 - 1.96 ∧ (25:ℝ) - 1.96 = 23.04 ∧
    √(23.04 : ℝ) = 4.8 ∧ (4.8 : ℝ) < 5 ∧ (5:ℝ) < √(25 + 1.96) := by
  refine ⟨⟨fun h => by nlinarith [sq_nonneg (b - 4.8)], by rintro rfl; norm_num⟩, by norm_num, by norm_num,
    ?_, by norm_num, ?_⟩
  · rw [show (23.04 : ℝ) = 4.8 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [Real.lt_sqrt (by norm_num)]; norm_num
/-- Predpostavka trditve `primer1` se da izpolniti (b = 4,8). -/
example := primer1 4.8 (by norm_num)

/-! ## Blok 4: telesa in enote -/

/-- Blok 4 (enote): dolžine med sosednjimi enotami ·10, ploščine ·100 = 10², prostornine ·1000 = 10³;
1 m² = 100·100 = 10 000 cm² (ne 100 cm², Pogoste napake), 1 m³ = 10³ dm³ = 1000 L (Preveri se 3:
10·10·10 = 1000); hitro vprašanje: 0,5³ = 0,125 m³ = 125 L.
trditev: MAT-OS-9/mesane-naloge-npz#enote
besedilo: »med sosednjimi enotami (mm, cm, dm, m) dolžine pretvarjaš z $10$, ploščine s $100$, prostornine s $1000$.« -/
theorem enote :
    (10:ℝ) ^ 2 = 100 ∧ (10:ℝ) ^ 3 = 1000 ∧ (100:ℝ) * 100 = 10000 ∧ (10000:ℝ) ≠ 100 ∧
    (10:ℝ) * 10 * 10 = 1000 ∧ (0.5 : ℝ) ^ 3 = 0.125 ∧ (0.125 : ℝ) * 1000 = 125 := by norm_num

/-- Blok 4 (hitro vprašanje): kocka z robom 0,5 m ima prostornino 0,5³ = 0,125 m³, to je 125 litrov (kock z robom 1 dm).
trditev: MAT-OS-9/mesane-naloge-npz#posoda
besedilo: »$0{,}5^3 = 0{,}125\,\mathrm{m^3} = 125\,\mathrm{L}$« -/
theorem posoda : Vol (kocka 0.5) = 0.5 ^ 3 ∧ (0.5:ℝ) ^ 3 = 0.125 ∧ Vol (kocka 0.5) = 125 * Vol (kocka dm) := by
  have hd : (0:ℝ) < dm := by norm_num [dm]
  rw [vol_kocke (by norm_num), vol_kocke hd]
  norm_num [dm]

/-- Pogoste napake (tretja): kvadrat s stranico 1 m ima ploščino 100 · 100 = 10 000 kvadratkov s stranico 1 cm (v mreži jih je
100 vrst po 100), ne 100.
trditev: MAT-OS-9/mesane-naloge-npz#kvadratni-meter
besedilo: »**Ploščine in prostornine kot dolžine.** »$1\,\mathrm{m^2} = 100\,\mathrm{cm^2}$« je napačno. Kvadrat s stranico $1\,\mathrm{m}$ ima $100 \cdot 100 = 10\,000$ kvadratkov s stranico $1\,\mathrm{cm}$.« -/
theorem kvadratni_meter : Pl (pravokotnik 1 1) = 100 * 100 * Pl (pravokotnik cm cm) ∧
    (Finset.univ : Finset (Fin 100 × Fin 100)).card = 100 * 100 ∧ 100 * 100 = 10000 ∧
    Pl (pravokotnik 1 1) ≠ 100 * Pl (pravokotnik cm cm) := by
  have hc : (0:ℝ) ≤ cm := by norm_num [cm]
  rw [(pl_pravokotnika zero_le_one zero_le_one).2, (pl_pravokotnika hc hc).2]
  refine ⟨by norm_num [cm], by simp, by norm_num, by norm_num [cm]⟩

/-- Povzetek (enote): kvadrat s stranico 1 m ima 10 000 cm², kocka z robom 1 m pa 1000 litrov (kock z robom 1 dm).
trditev: MAT-OS-9/mesane-naloge-npz#povzetek-enote
besedilo: »$1\,\mathrm{m^2} = 10\,000\,\mathrm{cm^2}$, $1\,\mathrm{m^3} = 1000\,\mathrm{L}$.« -/
theorem povzetek_enote : Pl (pravokotnik 1 1) = 10000 * Pl (pravokotnik cm cm) ∧ Vol (kocka 1) = 1000 * Vol (kocka dm) := by
  have hc : (0:ℝ) ≤ cm := by norm_num [cm]
  have hd : (0:ℝ) < dm := by norm_num [dm]
  rw [(pl_pravokotnika zero_le_one zero_le_one).2, (pl_pravokotnika hc hc).2, vol_kocke one_pos, vol_kocke hd]
  norm_num [cm, dm]

/-- Preveri se (3): kubični decimeter je 1000 ml (kock z robom 1 cm), to je 1 liter.
trditev: MAT-OS-9/mesane-naloge-npz#liter
besedilo: »Liter je kubični decimeter, $1\,\mathrm{L} = 1\,\mathrm{dm^3}$.« -/
theorem liter : Vol (kocka dm) = 1000 * Vol (kocka cm) := by
  have hc : (0:ℝ) < cm := by norm_num [cm]
  have hd : (0:ℝ) < dm := by norm_num [dm]
  rw [vol_kocke hc, vol_kocke hd]
  norm_num [cm, dm]

/-- Povzetek (telesa): prizma s poljubno (kompaktno) osnovno ploskvijo B in višino v ima prostornino V = O · v, piramida z isto
osnovno ploskvijo in višino tretjino tega; valj s polmerom r (premer 2r) ima πr²v, stožec tretjino.
trditev: MAT-OS-9/mesane-naloge-npz#povzetek-telesa
besedilo: »Telesa: $V = O \cdot v$ (prizma, valj), tretjina tega (piramida, stožec); v formulo polmer.« -/
theorem povzetek_telesa (B : Set Ravnina) (hB : IsCompact B) (r v : ℝ) (hr : 0 ≤ r) (hv : 0 < v) :
    Vol (prizma B 0 v) = Pl B * v ∧ Vol (piramida B 0 v) = Vol (prizma B 0 v) / 3 ∧ Pl (krog r) = π * r ^ 2 ∧
      Vol (prizma (krog r) 0 v) = π * r ^ 2 * v ∧ Vol (piramida (krog r) 0 v) = Vol (prizma (krog r) 0 v) / 3 := by
  obtain ⟨h1, h2⟩ := vol_valja_stozca hr hv 0
  exact ⟨vol_prizme hB 0 hv, by rw [vol_piramide hB 0 hv, vol_prizme hB 0 hv], pl_krog hr, h1, by rw [h2, h1]⟩
/-- Predpostavke trditve `povzetek_telesa` se dajo izpolniti (pravokotnik 3,2 × 2,5; steber). -/
example := povzetek_telesa (pravokotnik 3.2 2.5) ((pl_pravokotnika (by norm_num) (by norm_num)).1) 0.2 2.5 (by norm_num)
  (by norm_num)

/-- Razlaga (simulacija): kocka s podvojenim robom (3 → 6) ima 2³ = 8-krat večjo prostornino, valj s podvojenim polmerom in enako
višino pa 2² = 4-krat večjo.
trditev: MAT-OS-9/mesane-naloge-npz#simulacija-podvojitev
besedilo: »ker se podaljšajo vsi trije robovi, se poveča $2^3 = 8$-krat. Pri valju se podvoji le polmer, zato le $2^2 = 4$-krat.« -/
theorem simulacija_podvojitev (r v : ℝ) (hr : 0 < r) (hv : 0 < v) :
    Vol (kocka 6) = 2 ^ 3 * Vol (kocka 3) ∧ (2:ℝ) ^ 3 = 8 ∧
      Vol (prizma (krog (2 * r)) 0 v) = 2 ^ 2 * Vol (prizma (krog r) 0 v) ∧ (2:ℝ) ^ 2 = 4 := by
  rw [vol_kocke (by norm_num), vol_kocke (by norm_num), (vol_valja_stozca (by positivity) hv 0).1,
    (vol_valja_stozca hr.le hv 0).1]
  exact ⟨by norm_num, by norm_num, by ring, by norm_num⟩
/-- Predpostavke trditve `simulacija_podvojitev` se dajo izpolniti (r = 3, v = 5). -/
example := simulacija_podvojitev 3 5 (by norm_num) (by norm_num)

/-- Bolj natančno: pri k-krat daljših dolžinah je ploščina k²-krat, prostornina k³-krat večja.
trditev: MAT-OS-9/mesane-naloge-npz#k-krat
besedilo: »Če dolžino povečaš $k$-krat, se ploščina poveča $k^2$-krat, prostornina pa $k^3$-krat.« -/
theorem k_krat (k a b c : ℝ) : (k * a) * (k * b) = k ^ 2 * (a * b) ∧
    (k * a) * (k * b) * (k * c) = k ^ 3 * (a * b * c) := ⟨by ring, by ring⟩

/-- Blok 4 (premisli), Bolj natančno: pri podvojenem polmeru se prostornina valja početveri:
π(2r)²v = 4·πr²v; simulacija: kocka z robom 6 = 2·3 ima 2³ = 8-krat večjo prostornino (6³ = 8·3³).
trditev: MAT-OS-9/mesane-naloge-npz#podvojeni
besedilo: »Prostornina se početveri. V formuli $V = \pi r^2 v$ je polmer na kvadrat: $(2r)^2 = 4r^2$.« -/
theorem podvojeni (r v : ℝ) :
    π * (2 * r) ^ 2 * v = 4 * (π * r ^ 2 * v) ∧ (2:ℝ) ^ 3 = 8 ∧ (6:ℝ) ^ 3 = 8 * 3 ^ 3 ∧ (2:ℝ) ^ 2 = 4 :=
  ⟨by ring, by norm_num, by norm_num, by norm_num⟩

/-- Pogoste napake (druga): premer 40 namesto polmera 20 da štirikrat preveč betona: π·40²·v = 4·π·20²·v.
trditev: MAT-OS-9/mesane-naloge-npz#premer-namesto-polmera
besedilo: »V $V = \pi r^2 v$ vstaviš $40\,\mathrm{cm}$ namesto $20\,\mathrm{cm}$ in dobiš štirikrat preveč betona.« -/
theorem premer_namesto_polmera (v : ℝ) : π * 40 ^ 2 * v = 4 * (π * 20 ^ 2 * v) := by ring

/-! ## Primer 2: ploščice -/

/-- Primer 2 (obrazec): ploščina tal je S = a · b; z 10 % dodatka je S + 10 % · S = 1,1 · S; najmanjše število škatel n s
ploščino p, ki pokrijejo potrebno ploščino, je S′ : p, zaokroženo navzgor.
trditev: MAT-OS-9/mesane-naloge-npz#ploscice-obrazec
besedilo: »$S = a \cdot b$; z $10\,\%$ dodatka: $1{,}1 \cdot S$; število škatel $= \dfrac{\text{potrebna ploščina}}{\text{ploščina ene škatle}}$, zaokroženo navzgor« -/
theorem ploscice_obrazec (a b p : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hp : 0 < p) :
    Pl (pravokotnik a b) = a * b ∧ Pl (pravokotnik a b) + odst 10 (Pl (pravokotnik a b)) = 1.1 * Pl (pravokotnik a b) ∧
      IsLeast {n : ℕ | 1.1 * Pl (pravokotnik a b) ≤ n * p} ⌈1.1 * Pl (pravokotnik a b) / p⌉₊ := by
  refine ⟨(pl_pravokotnika ha hb).2, by unfold odst; ring, ?_, fun n hn => ?_⟩
  · exact (div_le_iff₀ hp).mp (Nat.le_ceil _)
  · exact Nat.ceil_le.mpr ((div_le_iff₀ hp).mpr hn)
/-- Predpostavke trditve `ploscice_obrazec` se dajo izpolniti (podatki Primera 2). -/
example := ploscice_obrazec 3.2 2.5 1.5 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 1: tla 3,2 m × 2,5 m imajo ploščino 3,2 · 2,5 = 8 m².
trditev: MAT-OS-9/mesane-naloge-npz#primer2-korak1
besedilo: »Ploščina tal: $3{,}2 \cdot 2{,}5 = 8$, torej $8\,\mathrm{m^2}$.« -/
theorem primer2_korak1 : Pl (pravokotnik 3.2 2.5) = 3.2 * 2.5 ∧ (3.2:ℝ) * 2.5 = 8 :=
  ⟨(pl_pravokotnika (by norm_num) (by norm_num)).2, by norm_num⟩

/-- Primer 2, korak 2: ploščina tal (8 m²) in še 10 % od tega je 1,1 · 8 = 8,8 m².
trditev: MAT-OS-9/mesane-naloge-npz#primer2-korak2
besedilo: »Z dodatkom: $1{,}1 \cdot 8 = 8{,}8$, torej $8{,}8\,\mathrm{m^2}$.« -/
theorem primer2_korak2 : Pl (pravokotnik 3.2 2.5) + odst 10 (Pl (pravokotnik 3.2 2.5)) = 1.1 * 8 ∧ (1.1:ℝ) * 8 = 8.8 := by
  rw [(pl_pravokotnika (by norm_num) (by norm_num)).2]; norm_num [odst]

/-- Primer 2, korak 4: 6 je najmanjše število škatel po 1,5 m², ki pokrijejo tla z 10 % dodatka (8,8 m²); stanejo 6 · 24 = 144 €.
trditev: MAT-OS-9/mesane-naloge-npz#primer2-korak4
besedilo: »Cena: $6 \cdot 24 = 144$, torej $144\,€$.« -/
theorem primer2_korak4 : IsLeast {n : ℕ | Pl (pravokotnik 3.2 2.5) + odst 10 (Pl (pravokotnik 3.2 2.5)) ≤ n * 1.5} 6 ∧
    6 * 24 = 144 := by
  rw [primer2_korak2.1, primer2_korak2.2]
  refine ⟨⟨by norm_num, fun n hn => ?_⟩, by norm_num⟩
  have h : (8.8:ℝ) ≤ n * 1.5 := hn
  by_contra hc
  have : (n:ℝ) ≤ 5 := by exact_mod_cast (by omega : n ≤ 5)
  linarith

/-- Primer 2: 3,2·2,5 = 8 m², 1,1·8 = 8,8 m², 8,8 : 1,5 ≈ 5,87; navzgor ⌈8,8 : 1,5⌉ = 6 (5 škatel je
premalo: 5·1,5 < 8,8); 6·24 = 144 €.
trditev: MAT-OS-9/mesane-naloge-npz#primer2
besedilo: »Odgovor: keramik kupi $6$ škatel in plača $144\,€$.« -/
theorem primer2 :
    (3.2 : ℝ) * 2.5 = 8 ∧ (1.1 : ℝ) * 8 = 8.8 ∧ |(8.8 : ℝ) / 1.5 - 5.87| < 0.005 ∧
    ⌈(8.8 : ℝ) / 1.5⌉ = 6 ∧ (5:ℝ) * 1.5 < 8.8 ∧ (6:ℕ) * 24 = 144 := by
  refine ⟨by norm_num, by norm_num, by norm_num [abs_lt], ?_, by norm_num, by norm_num⟩
  rw [Int.ceil_eq_iff]; norm_num

/-! ## Blok 5: podatki in verjetnost -/

/-- Verjetnost dogodka p pri enako verjetnih izidih iz Ω: število ugodnih, deljeno s številom vseh. -/
def Ver {α : Type*} (Ω : Finset α) (p : α → Prop) [DecidablePred p] : ℚ := ((Ω.filter p).card : ℚ) / Ω.card

/-- Škatla s 40 vijaki; zvitih je 6 (vijaki 0–5). -/
abbrev vijaki : Finset ℕ := Finset.range 40

/-- Blok 5: 40 − 6 = 34 dobrih, P = 34/40 = 0,85; zvit: 1 − 0,85 = 0,15 = 6/40.
trditev: MAT-OS-9/mesane-naloge-npz#blok5
besedilo: »Če naključno vzame enega, je verjetnost, da je dober, $P = \dfrac{34}{40} = 0{,}85$, saj je dobrih $40 - 6 = 34$.« -/
theorem blok5 :
    (vijaki.filter fun i => i < 6).card = 6 ∧ (vijaki.filter fun i => ¬ i < 6).card = 40 - 6 ∧
    Ver vijaki (fun i => ¬ i < 6) = 34 / 40 ∧
    (40:ℝ) - 6 = 34 ∧ (34:ℝ) / 40 = 0.85 ∧ (1:ℝ) - 0.85 = 0.15 ∧ (6:ℝ) / 40 = 0.15 := by
  have h : (vijaki.filter fun i => ¬ i < 6).card = 40 - 6 := by decide
  refine ⟨by decide, h, ?_, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [Ver, h, show vijaki.card = 40 from by decide]
  norm_num

/-- Blok 5 (hitro vprašanje): »vijak je zvit« je nasprotni dogodek dogodka »vijak je dober«, zato je P = 1 − 0,85 = 0,15;
enako da štetje, 6/40.
trditev: MAT-OS-9/mesane-naloge-npz#blok5-zvit
besedilo: »$1 - 0{,}85 = 0{,}15$« -/
theorem blok5_zvit : Ver vijaki (fun i => i < 6) = 1 - Ver vijaki (fun i => ¬ i < 6) ∧
    Ver vijaki (fun i => i < 6) = 1 - 0.85 ∧ (1:ℚ) - 0.85 = 0.15 := by
  have h1 : Ver vijaki (fun i => i < 6) = 6 / 40 := by
    rw [Ver, blok5.1, show vijaki.card = 40 from by decide]; norm_num
  rw [h1, blok5.2.2.1]
  norm_num

/-- Preveri se (5): vijaki so pari (škatla, mesto v škatli) s petimi škatlami po 50 mest. -/
abbrev petSkatel : Finset (Fin 5 × Fin 50) := Finset.univ

/-- V i-ti škatli je zvitih prvih 2, 0, 3, 1 oziroma 4 vijakov. -/
abbrev zvit (x : Fin 5 × Fin 50) : Prop := x.2.val < (![2, 0, 3, 1, 4] : Fin 5 → ℕ) x.1

/-- V petih škatlah je 10 zvitih vijakov.
pomozno – preštevanje zvitih vijakov po škatlah -/
theorem zvitih_10 : (petSkatel.filter zvit).card = 10 := by
  rw [Finset.card_filter, Fintype.sum_prod_type, Fin.sum_univ_five]
  decide

/-- Preveri se (5), napačni odgovor 0,2: to je 10 zvitih, deljeno s 50 (ena škatla). Vseh vijakov je 5 · 50 = 250, zato je delež zvitih
10/250 = 0,04 in ne 0,2.
trditev: MAT-OS-9/mesane-naloge-npz#preveri5-ena-skatla
besedilo: »Zvite vijake si delil s $50$, kot da je škatla ena. Vseh vijakov je $5 \cdot 50 = 250$.« -/
theorem preveri5_ena_skatla : petSkatel.card = 5 * 50 ∧ 5 * 50 = 250 ∧ (10:ℚ) / 50 = 0.2 ∧
    Ver petSkatel zvit = 10 / 250 ∧ Ver petSkatel zvit ≠ 0.2 := by
  have hc : petSkatel.card = 250 := by simp [petSkatel]
  have h : Ver petSkatel zvit = 10 / 250 := by rw [Ver, zvitih_10, hc]; norm_num
  refine ⟨hc, by norm_num, by norm_num, h, by rw [h]; norm_num⟩

/-- Preveri se (5): zvitih 2 + 0 + 3 + 1 + 4 = 10 od 5·50 = 250, 10/250 = 0,04; napačni: 10/50 = 0,2,
povprečje 10/5 = 2 (> 1, ni verjetnost), nasprotni dogodek 1 − 0,04 = 0,96.
trditev: MAT-OS-9/mesane-naloge-npz#preveri5
besedilo: »Zvitih je $2 + 0 + 3 + 1 + 4 = 10$ od $250$ vijakov. Relativna frekvenca $\dfrac{10}{250} = 0{,}04$ je ocena za verjetnost.« -/
theorem preveri5 :
    (2:ℝ) + 0 + 3 + 1 + 4 = 10 ∧ (5:ℝ) * 50 = 250 ∧ (10:ℝ) / 250 = 0.04 ∧ (10:ℝ) / 50 = 0.2 ∧
    (10:ℝ) / 5 = 2 ∧ (1:ℝ) < 2 ∧ (1:ℝ) - 0.04 = 0.96 := by norm_num

/-! ## Primer 3: betonski steber -/

/-- Primer 3 (obrazec): valj s premerom d (polmer r = d/2) in višino v ima prostornino πr²v; število vreč po 0,012 m³ je najmanjši n,
pri katerem je n · 0,012 ≥ V, to je V : 0,012, zaokroženo navzgor.
trditev: MAT-OS-9/mesane-naloge-npz#steber-obrazec
besedilo: »$r = \dfrac{d}{2}$, $V = \pi r^2 v$, število vreč $= \dfrac{V}{0{,}012\,\mathrm{m^3}}$, zaokroženo navzgor« -/
theorem steber_obrazec (d v : ℝ) (hd : 0 ≤ d) (hv : 0 < v) :
    Vol (prizma (krog (d / 2)) 0 v) = π * (d / 2) ^ 2 * v ∧
      IsLeast {n : ℕ | Vol (prizma (krog (d / 2)) 0 v) ≤ n * 0.012} ⌈Vol (prizma (krog (d / 2)) 0 v) / 0.012⌉₊ := by
  refine ⟨(vol_valja_stozca (by positivity) hv 0).1, ?_, fun n hn => ?_⟩
  · exact (div_le_iff₀ (by norm_num : (0:ℝ) < 0.012)).mp (Nat.le_ceil _)
  · exact Nat.ceil_le.mpr ((div_le_iff₀ (by norm_num : (0:ℝ) < 0.012)).mpr hn)
/-- Predpostavke trditve `steber_obrazec` se dajo izpolniti (premer 0,4 m, višina 2,5 m). -/
example := steber_obrazec 0.4 2.5 (by norm_num) (by norm_num)

/-- Primer 3, korak 1: polmer je polovica premera, 40 cm : 2 = 20 cm = 0,2 m (1 cm = 0,01 m).
trditev: MAT-OS-9/mesane-naloge-npz#primer3-korak1
besedilo: »Polmer: $r = 40\,\mathrm{cm} : 2 = 20\,\mathrm{cm} = 0{,}2\,\mathrm{m}$. Vse enote spravimo v metre, ker je tudi vreča podana v $\mathrm{m^3}$.« -/
theorem primer3_korak1 : 40 * cm / 2 = 20 * cm ∧ 20 * cm = 0.2 := by
  unfold cm; norm_num

/-- Primer 3, korak 2: valj s polmerom 0,2 m in višino 2,5 m ima prostornino π · 0,2² · 2,5 = π · 0,1 ≈ 0,314 m³.
trditev: MAT-OS-9/mesane-naloge-npz#primer3-korak2
besedilo: »Prostornina: $V = \pi \cdot 0{,}2^2 \cdot 2{,}5 = \pi \cdot 0{,}1 \approx 0{,}314\,\mathrm{m^3}$.« -/
theorem primer3_korak2 : Vol (prizma (krog 0.2) 0 2.5) = π * 0.2 ^ 2 * 2.5 ∧ π * 0.2 ^ 2 * 2.5 = π * 0.1 ∧
    |π * 0.1 - 0.314| < 0.0005 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  refine ⟨(vol_valja_stozca (by norm_num) (by norm_num) 0).1, by ring, ?_⟩
  rw [abs_lt]; constructor <;> linarith

/-- Na sliki: navpični prerez valja (polmer r, višina v) skozi os je pravokotnik s širino 2r = d in višino v; pri stebru s polmerom
20 cm je to 40 cm (= 0,4 m) krat 2,5 m.
trditev: MAT-OS-9/mesane-naloge-npz#prerez-stebra
besedilo: »Pri betonskem stebru nariši pravokotnik (prerez valja) in nanj napiši $d = 40\,\mathrm{cm}$ in $v = 2{,}5\,\mathrm{m}$« -/
theorem prerez_stebra (r v : ℝ) (hv : 0 < v) :
    {q : ℝ × ℝ | ((!₂[q.1, 0] : Ravnina), q.2) ∈ prizma (krog r) 0 v} = Set.Icc (-r) r ×ˢ Set.Icc 0 v ∧
      r - -r = 2 * r ∧ 2 * (20 * cm) = 40 * cm ∧ 40 * cm = 0.4 := by
  refine ⟨?_, by ring, by ring, by norm_num [cm]⟩
  have hn : ∀ x : ℝ, ‖(!₂[x, 0] : Ravnina)‖ = |x| := fun x => by
    rw [EuclideanSpace.norm_eq]; simp [Fin.sum_univ_two, Real.sqrt_sq_eq_abs]
  ext ⟨x, z⟩
  simp only [prizma, krog, Set.mem_ofPred_eq, Set.mem_prod, smul_zero, add_zero, Prod.mk.injEq, mem_closedBall_zero_iff]
  constructor
  · rintro ⟨b, hb, u, hu, rfl, rfl⟩
    rw [hn] at hb
    exact ⟨abs_le.mp hb, mul_nonneg hu.1 hv.le, by nlinarith [hu.2]⟩
  · rintro ⟨hx, hz⟩
    exact ⟨_, by rw [hn]; exact abs_le.mpr hx, z / v, ⟨div_nonneg hz.1 hv.le, (div_le_one hv).2 hz.2⟩, rfl,
      by rw [div_mul_cancel₀ _ hv.ne']⟩
/-- Predpostavka trditve `prerez_stebra` se da izpolniti (r = 0,2, v = 2,5). -/
example := prerez_stebra 0.2 2.5 (by norm_num)

/-- Primer 3: r = 40 : 2 = 20 cm = 0,2 m; V = π·0,2²·2,5 = π·0,1 ≈ 0,314 m³ (≈ 314 L); 0,314 : 0,012 ≈ 26,2;
navzgor ⌈π·0,1 : 0,012⌉ = 27 (26 vreč je premalo: 26·0,012 < π·0,1).
trditev: MAT-OS-9/mesane-naloge-npz#primer3
besedilo: »Odgovor: steber ima okoli $0{,}314\,\mathrm{m^3}$ ($314\,\mathrm{L}$) betona; potrebujejo $27$ vreč.« -/
theorem primer3 :
    (40:ℝ) / 2 = 20 ∧ (20:ℝ) / 100 = 0.2 ∧ π * 0.2 ^ 2 * 2.5 = π * 0.1 ∧ |π * 0.1 - 0.314| < 0.0005 ∧
    (0.314 : ℝ) * 1000 = 314 ∧ |(0.314 : ℝ) / 0.012 - 26.2| < 0.05 ∧ ⌈π * 0.1 / 0.012⌉ = 27 ∧
    26 * 0.012 < π * 0.1 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  refine ⟨by norm_num, by norm_num, by ring, ?_, by norm_num, by norm_num [abs_lt], ?_, by linarith⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [Int.ceil_eq_iff]
    constructor
    · rw [lt_div_iff₀ (by norm_num)]; push_cast; linarith
    · rw [div_le_iff₀ (by norm_num)]; push_cast; linarith

/-- Bolj natančno: s π ≈ 3 bi dobili 0,1·3 = 0,3 m³ in 0,3 : 0,012 = 25 vreč, kar je premalo
(25·0,012 = 0,3 < π·0,1).
trditev: MAT-OS-9/mesane-naloge-npz#zaokrozi-na-koncu
besedilo: »Če bi $\pi$ zaokrožil na $3$, bi dobil $0{,}3\,\mathrm{m^3}$ in le $25$ vreč, betona pa bi zmanjkalo.« -/
theorem zaokrozi_na_koncu :
    (0.1 : ℝ) * 3 = 0.3 ∧ (0.3 : ℝ) / 0.012 = 25 ∧ (25 : ℝ) * 0.012 < π * 0.1 := by
  have p1 := pi_gt_d6
  refine ⟨by norm_num, by norm_num, by linarith⟩

/-- Preveri se (2): sod d = 60 cm, v = 90 cm: r = 0,3 m, V = π·0,3²·0,9 ≈ 0,25 m³ ≈ 250 L; napačni: deljenje s
100 namesto 1000 (≈ 25 L), polmer 0,6 (4-krat več, ≈ 1000 L).
trditev: MAT-OS-9/mesane-naloge-npz#preveri2
besedilo: »$V = \pi \cdot 0{,}3^2 \cdot 0{,}9 \approx 0{,}25\,\mathrm{m^3}$, kar je približno $250\,\mathrm{L}$.« -/
theorem preveri2 :
    (60:ℝ) / 2 / 100 = 0.3 ∧ |π * 0.3 ^ 2 * 0.9 - 0.25| < 0.005 ∧ |π * 0.3 ^ 2 * 0.9 * 1000 - 250| < 5 ∧
    |π * 0.3 ^ 2 * 0.9 * 100 - 25| < 0.5 ∧ π * 0.6 ^ 2 * 0.9 = 4 * (π * 0.3 ^ 2 * 0.9) ∧
    |π * 0.6 ^ 2 * 0.9 * 1000 - 1000| < 50 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  refine ⟨by norm_num, ?_, ?_, ?_, by ring, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

end Evklid.Lekcije.MAT_OS_9.MesaneNalogeNpz
