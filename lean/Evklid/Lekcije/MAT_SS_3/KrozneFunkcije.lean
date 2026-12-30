/-
vir: content/lessons/MAT-SS-3/krozne-funkcije.md
sha256: cd65fbaf5b2ec6527d8cf0c72a888c54c03fc9ea899e506a8f3e74b3888005fb
Model: koti so v radianih (stopinja x° je xπ/180), čas v Primeru 3 v sekundah, v Nalogi 2 v milisekundah, enote so izpuščene.
Graf funkcije na množici je množica točk (x, f(x)), zrcaljenje čez y = x zamenja koordinati. Definicijsko območje arkusa je
množica u, za katere ima enačba sin y = u (cos y = u, tan y = u) rešitev na zoženem intervalu, zaloga vrednosti je slika tega
območja. Vodoravna asimptota y = c: območje sega poljubno daleč v desno (levo) in gre funkcija tam proti c. Čas nihaja je
najmanjša pozitivna perioda, čas zaznavanja v Nalogi 2 dolžina (mera) množice časov z višino vsaj 40 mm.
Ni v Leanu: zgodovina (Ptolemaj, tabele tetiv), besedilo zgodbe o osciloskopu; simulacija »Kot iz vrednosti sinusa« in risbe;
oznaka sin⁻¹ in delovanje kalkulatorja kot opis (dokazano je arcsin 0,5 = π/6 ≈ 0,5236 ≠ 1/sin(π/6) = 2 in da je napaka pri
stopinjah faktor 180/π ≈ 57); točke 2 do 5 Postopka v Ponovitvi (navodila), točkovanje, besedila nalog, vprašanja in
ponujeni odgovori; koraki naloge za razvrščanje v »Preveri se« (njihovo vsebino dokaže izrek `preveri5`).
Leanove konvencije: arcsin, arccos sta v Leanu definirana na vsem ℝ (zunaj [−1, 1] vrneta mejno vrednost), zato
imajo trditve o D pogoj −1 ≤ x ≤ 1 oziroma so zapisane kot »sin y = x nima rešitve«; tan x = sin x/cos x z
x/0 = 0, zato ima rešitev tan x = a pogoj cos x ≠ 0.
»≈ a« na k decimalk je a − ½·10⁻ᵏ < vrednost < a + ½·10⁻ᵏ. Meje za arcsin 0,4 in arcsin 0,8 so izračunane s
Taylorjevima ocenama za sin in cos ter šestkratnim podvajanjem kota (`zacetni`, `dvojno`).
-/
module

public import Mathlib

public section


namespace Evklid.Lekcije.MAT_SS_3.KrozneFunkcije

open Real Filter Topology Set

/-! ## Pomožne trditve -/
/-- Pomožna trditev: 1,7320 < √3 < 1,7321.
pomozno -/
theorem koren3 : (1.7320 : ℝ) < √3 ∧ √3 < 1.7321 := by
  constructor
  · rw [Real.lt_sqrt (by norm_num)]; norm_num
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num
/-- Pomožna trditev (računanje mej): za 0 < a ≤ 1 je a − a³/6 ≤ sin a ≤ a − a³/6 + a⁵/100 in 1 − a²/2 ≤ cos a ≤ 1 − a²/2 + 5a⁴/96
(Taylorjeve ocene iz Mathliba).
pomozno -/
theorem zacetni (a : ℝ) (h0 : 0 < a) (h1 : a ≤ 1) : a - a ^ 3 / 6 ≤ sin a ∧ sin a ≤ a - a ^ 3 / 6 + a ^ 5 / 100 ∧ 1 - a ^ 2 / 2 ≤ cos a ∧
    cos a ≤ 1 - a ^ 2 / 2 + a ^ 4 * (5 / 96) := by
  have hs := sin_bound (x := a) (by rw [abs_of_pos h0]; exact h1)
  have hc := cos_bound (x := a) (by rw [abs_of_pos h0]; exact h1)
  rw [abs_of_pos h0, abs_le] at hs hc
  exact ⟨sin_ge_sub_cube h0.le, by linarith, one_sub_sq_div_two_le_cos, by linarith⟩
/-- Pomožna trditev (računanje mej): ožje meje za sin in cos lahko oslabimo v širše.
pomozno -/
theorem oslabi {a sl sh cl ch sl' sh' cl' ch' : ℝ} (h : sl ≤ sin a ∧ sin a ≤ sh ∧ cl ≤ cos a ∧ cos a ≤ ch)
    (h1 : sl' ≤ sl) (h2 : sh ≤ sh') (h3 : cl' ≤ cl) (h4 : ch ≤ ch') : sl' ≤ sin a ∧ sin a ≤ sh' ∧ cl' ≤ cos a ∧ cos a ≤ ch' :=
  ⟨h1.trans h.1, h.2.1.trans h2, h3.trans h.2.2.1, h.2.2.2.trans h4⟩
/-- Pomožna trditev (računanje mej): iz mej za sin a, cos a (spodnji meji nenegativni) dobimo meje za kot 2a: sin 2a = 2 sin a cos a, cos 2a
= cos²a − sin²a.
pomozno -/
theorem dvojno {a a2 sl sh cl ch : ℝ} (h : sl ≤ sin a ∧ sin a ≤ sh ∧ cl ≤ cos a ∧ cos a ≤ ch)
    (hs : 0 ≤ sl) (hc : 0 ≤ cl) (he : 2 * a = a2) :
    2 * sl * cl ≤ sin a2 ∧ sin a2 ≤ 2 * sh * ch ∧ cl ^ 2 - sh ^ 2 ≤ cos a2 ∧ cos a2 ≤ ch ^ 2 - sl ^ 2 := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  subst he
  have e1 : sin (2 * a) = 2 * sin a * cos a := sin_two_mul a
  have e2 : cos (2 * a) = cos a ^ 2 - sin a ^ 2 := by rw [cos_two_mul]; linarith [sin_sq_add_cos_sq a]
  have ps : 0 ≤ sin a := hs.trans h1
  have pc : 0 ≤ cos a := hc.trans h3
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [e1]; nlinarith [mul_le_mul h1 h3 hc ps]
  · rw [e1]; nlinarith [mul_le_mul h2 h4 pc (ps.trans h2)]
  · rw [e2]; nlinarith [pow_le_pow_left₀ hc h3 2, pow_le_pow_left₀ ps h2 2]
  · rw [e2]; nlinarith [pow_le_pow_left₀ pc h4 2, pow_le_pow_left₀ hs h1 2]
/-- Pomožna trditev: meje za sin 0,411516 (šestkratno podvajanje kota 0,411516/64).
pomozno -/
theorem sin_a1 : (0.3999992227473455 : ℝ) ≤ sin 0.411516 ∧ sin 0.411516 ≤ 0.3999992250334502 := by
  have h0 : (0.0064298931933408 : ℝ) ≤ sin 0.0064299375 ∧ sin 0.0064299375 ≤ 0.0064298931934508 ∧ (0.999979327951873 : ℝ) ≤ cos 0.0064299375 ∧ cos 0.0064299375 ≤ 0.9999793280409009 :=
    oslabi (zacetni 0.0064299375 (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h1 : (0.0128595205485585 : ℝ) ≤ sin 0.012859875 ∧ sin 0.012859875 ≤ 0.0128595205499234 ∧ (0.9999173128046003 : ℝ) ≤ cos 0.012859875 ∧ cos 0.012859875 ≤ 0.999917312982654 :=
    oslabi (dvojno h0 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h2 : (0.0257169144617403 : ℝ) ≤ sin 0.02571975 ∧ sin 0.02571975 ≤ 0.0257169144690493 ∧ (0.9996692651775989 : ℝ) ≤ cos 0.02571975 ∧ cos 0.02571975 ≤ 0.9996692655337121 :=
    oslabi (dvojno h1 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h3 : (0.0514168179652061 : ℝ) ≤ sin 0.0514395 ∧ sin 0.0514395 ≤ 0.0514168179981357 ∧ (0.9986772800509121 : ℝ) ≤ cos 0.0514395 ∧ cos 0.0514395 ≤ 0.998677280763279 :=
    oslabi (dvojno h2 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h4 : (0.1026976158287298 : ℝ) ≤ sin 0.102879 ∧ sin 0.102879 ≤ 0.1026976159677572 ∧ (0.9947126205168345 : ℝ) ≤ cos 0.102879 ∧ cos 0.102879 ≤ 0.9947126219430701 :=
    oslabi (dvojno h3 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h5 : (0.2043092291236539 : ℝ) ≤ sin 0.205758 ∧ sin 0.205758 ≤ 0.2043092296931806 ∧ (0.978906397090007 : ℝ) ≤ cos 0.205758 ∧ cos 0.205758 ≤ 0.9789063999559518 :=
    oslabi (dvojno h4 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h6 : (0.3999992227473455 : ℝ) ≤ sin 0.411516 ∧ sin 0.411516 ≤ 0.3999992250334502 ∧ (0.9165154729259176 : ℝ) ≤ cos 0.411516 ∧ cos 0.411516 ≤ 0.9165154787696202 :=
    oslabi (dvojno h5 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨h6.1, h6.2.1⟩
/-- Pomožna trditev: meje za sin 0,4115176.
pomozno -/
theorem sin_a2 : (0.400000689171559 : ℝ) ≤ sin 0.4115176 ∧ sin 0.4115176 ≤ 0.4000006914577147 := by
  have h0 : (0.006429918192824 : ℝ) ≤ sin 0.0064299625 ∧ sin 0.0064299625 ≤ 0.006429918192934 ∧ (0.9999793277911242 : ℝ) ≤ cos 0.0064299625 ∧ cos 0.0064299625 ≤ 0.9999793278801536 :=
    oslabi (zacetni 0.0064299625 (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h1 : (0.0128595705444241 : ℝ) ≤ sin 0.012859925 ∧ sin 0.012859925 ≤ 0.0128595705457891 ∧ (0.9999173121616207 : ℝ) ≤ cos 0.012859925 ∧ cos 0.012859925 ≤ 0.9999173123396774 :=
    oslabi (dvojno h0 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h2 : (0.0257170144286665 : ℝ) ≤ sin 0.02571985 ∧ sin 0.02571985 ≤ 0.0257170144359759 ∧ (0.9996692626058978 : ℝ) ≤ cos 0.02571985 ∧ cos 0.02571985 ≤ 0.999669262962017 :=
    oslabi (dvojno h1 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h3 : (0.0514170177006605 : ℝ) ≤ sin 0.0514397 ∧ sin 0.0514397 ≤ 0.0514170177335912 ∧ (0.9986772697675192 : ℝ) ≤ cos 0.0514397 ∧ cos 0.0514397 ≤ 0.9986772704798981 :=
    oslabi (dvojno h2 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h4 : (0.1026980137137676 : ℝ) ≤ sin 0.1028794 ∧ sin 0.1028794 ≤ 0.1026980138527988 ∧ (0.9947125794376898 : ℝ) ≤ cos 0.1028794 ∧ cos 0.1028794 ≤ 0.9947125808639496 :=
    oslabi (dvojno h3 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h5 : (0.204310012248698 : ℝ) ≤ sin 0.2057588 ∧ sin 0.2057588 ≤ 0.2043100128182383 ∧ (0.9789062336422726 : ℝ) ≤ cos 0.2057588 ∧ cos 0.2057588 ≤ 0.9789062365082663 :=
    oslabi (dvojno h4 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h6 : (0.400000689171559 : ℝ) ≤ sin 0.4115176 ∧ sin 0.4115176 ≤ 0.4000006914577147 ∧ (0.9165148329259108 : ℝ) ≤ cos 0.4115176 ∧ cos 0.4115176 ≤ 0.9165148387697147 :=
    oslabi (dvojno h5 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨h6.1, h6.2.1⟩
/-- Pomožna trditev: meje za sin 0,927293.
pomozno -/
theorem sin_b1 : (0.7999985712170279 : ℝ) ≤ sin 0.927293 ∧ sin 0.927293 ≤ 0.7999986972727304 := by
  have h0 : (0.0144884461812515 : ℝ) ≤ sin 0.014488953125 ∧ sin 0.014488953125 ≤ 0.014488446187637 ∧ (0.9998950351186707 : ℝ) ≤ cos 0.014488953125 ∧ cos 0.014488953125 ≤ 0.9998950374140096 :=
    oslabi (zacetni 0.014488953125 (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h1 : (0.0289738508064348 : ℝ) ≤ sin 0.02897790625 ∧ sin 0.02897790625 ≤ 0.0289738508857164 ∧ (0.9995801661820356 : ℝ) ≤ cos 0.02897790625 ∧ cos 0.02897790625 ≤ 0.9995801707724167 :=
    oslabi (dvojno h0 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h2 : (0.0579233732080592 : ℝ) ≤ sin 0.0579558125 ∧ sin 0.0579558125 ≤ 0.0579233736325579 ∧ (0.9983210245893581 : ℝ) ≤ cos 0.0579558125 ∧ cos 0.0579558125 ≤ 0.9983210337708602 :=
    oslabi (dvojno h1 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h3 : (0.1156522425774828 : ℝ) ≤ sin 0.115911625 ∧ sin 0.115911625 ≤ 0.115652244488702 ∧ (0.9932897509241688 : ℝ) ≤ cos 0.115911625 ∧ cos 0.115911625 ≤ 0.9932897693055189 :=
    oslabi (dvojno h2 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h4 : (0.2297523744472188 : ℝ) ≤ sin 0.23182325 ∧ sin 0.23182325 ≤ 0.2297523824956966 ∧ (0.9732490876357227 : ℝ) ≤ cos 0.23182325 ∧ cos 0.23182325 ≤ 0.9732491245938101 :=
    oslabi (dvojno h3 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h5 : (0.4472125776257932 : ℝ) ≤ sin 0.4636465 ∧ sin 0.4636465 ≤ 0.4472126102745579 ∧ (0.8944276293213177 : ℝ) ≤ cos 0.4636465 ∧ cos 0.4636465 ≤ 0.8944277049584827 :=
    oslabi (dvojno h4 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h6 : (0.7999985712170279 : ℝ) ≤ sin 0.927293 ∧ sin 0.927293 ≤ 0.7999986972727304 ∧ (0.6000016653047688 : ℝ) ≤ cos 0.927293 ∧ cos 0.927293 ≤ 0.6000018298105925 :=
    oslabi (dvojno h5 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨h6.1, h6.2.1⟩
/-- Pomožna trditev: meje za sin 0,927297.
pomozno -/
theorem sin_b2 : (0.8000009712156945 : ℝ) ≤ sin 0.927297 ∧ sin 0.927297 ≤ 0.8000010972740424 := by
  have h0 : (0.0144885086746912 : ℝ) ≤ sin 0.014489015625 ∧ sin 0.014489015625 ≤ 0.0144885086810768 ∧ (0.9998950342131092 : ℝ) ≤ cos 0.014489015625 ∧ cos 0.014489015625 ≤ 0.9998950365084877 :=
    oslabi (zacetni 0.014489015625 (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h1 : (0.0289739757539545 : ℝ) ≤ sin 0.02897803125 ∧ sin 0.02897803125 ≤ 0.0289739758332377 ∧ (0.9995801625602331 : ℝ) ≤ cos 0.02897803125 ∧ cos 0.02897803125 ≤ 0.9995801671506934 :=
    oslabi (dvojno h0 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h2 : (0.0579236227883081 : ℝ) ≤ sin 0.0579560625 ∧ sin 0.0579560625 ≤ 0.0579236232128158 ∧ (0.9983210101083569 : ℝ) ≤ cos 0.0579560625 ∧ cos 0.0579560625 ≤ 0.9983210192900175 :=
    oslabi (dvojno h1 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h3 : (0.1156527392223183 : ℝ) ≤ sin 0.115912125 ∧ sin 0.115912125 ≤ 0.1156527411335784 ∧ (0.9932896930976697 : ℝ) ≤ cos 0.115912125 ∧ cos 0.115912125 ≤ 0.9932897114793373 :=
    oslabi (dvojno h2 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h4 : (0.2297533476960827 : ℝ) ≤ sin 0.23182425 ∧ sin 0.23182425 ≤ 0.2297533557447332 ∧ (0.9732488578823523 : ℝ) ≤ cos 0.23182425 ∧ cos 0.23182425 ≤ 0.9732488948410796 :=
    oslabi (dvojno h3 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h5 : (0.4472143664797189 : ℝ) ≤ sin 0.4636485 ∧ sin 0.4636485 ≤ 0.447214399129182 ∧ (0.8944267348933372 : ℝ) ≤ cos 0.4636485 ∧ cos 0.4636485 ≤ 0.8944268105318258 :=
    oslabi (dvojno h4 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h6 : (0.8000009712156945 : ℝ) ≤ sin 0.927297 ∧ sin 0.927297 ≤ 0.8000010972740424 ∧ (0.5999984653034808 : ℝ) ≤ cos 0.927297 ∧ cos 0.927297 ≤ 0.5999986298122783 :=
    oslabi (dvojno h5 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨h6.1, h6.2.1⟩
/-- Pomožna trditev: če je sin lo < v < sin hi za lo, hi ∈ [−π/2, π/2] in v ∈ [−1, 1], je lo < arcsin v < hi.
pomozno -/
theorem arcsin_med {v lo hi : ℝ} (hv : v ∈ Icc (-1 : ℝ) 1) (hlo : lo ∈ Icc (-(π / 2)) (π / 2))
    (hhi : hi ∈ Icc (-(π / 2)) (π / 2)) (h1 : sin lo < v) (h2 : v < sin hi) : lo < arcsin v ∧ arcsin v < hi :=
  ⟨(lt_arcsin_iff_sin_lt hlo hv).mpr h1, (arcsin_lt_iff_lt_sin hv hhi).mpr h2⟩
/-- Pomožna trditev: 0,411516 < arcsin 0,4 < 0,4115176.
pomozno -/
theorem arcsin04 : (0.411516 : ℝ) < arcsin 0.4 ∧ arcsin 0.4 < 0.4115176 := by
  have p := pi_gt_d6
  exact arcsin_med ⟨by norm_num, by norm_num⟩ ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩
    (by linarith [sin_a1.2]) (by linarith [sin_a2.1])
/-- Pomožna trditev: 0,927293 < arcsin 0,8 < 0,927297.
pomozno -/
theorem arcsin08 : (0.927293 : ℝ) < arcsin 0.8 ∧ arcsin 0.8 < 0.927297 := by
  have p := pi_gt_d6
  exact arcsin_med ⟨by norm_num, by norm_num⟩ ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩
    (by linarith [sin_b1.2]) (by linarith [sin_b2.1])
/-- Pomožna trditev: če je arccos y = c za 0 < c < π, je y = cos c (tudi brez pogoja na y, ker Lean zunaj [−1, 1] vrne 0 ali π).
pomozno -/
theorem iz_arccos {y c : ℝ} (h : arccos y = c) (h0 : 0 < c) (h1 : c < π) : y = cos c := by
  rcases le_or_gt 1 y with hy | hy
  · rw [arccos_of_one_le hy] at h; linarith
  rcases le_or_gt y (-1) with hy' | hy'
  · rw [arccos_of_le_neg_one hy'] at h; linarith
  rw [← h, cos_arccos hy'.le hy.le]
/-- Graf funkcije f na množici D: točke (x, f x) za x ∈ D. -/
def graf (f : ℝ → ℝ) (D : Set ℝ) : Set (ℝ × ℝ) := (fun x => (x, f x)) '' D
/-- Zrcaljenje čez premico y = x: točka (x, y) se preslika v (y, x). -/
def zrcali (p : ℝ × ℝ) : ℝ × ℝ := (p.2, p.1)
/-- Preslikava `zrcali` je res zrcaljenje čez premico y = x: razpolovišče točke in slike leži na premici, zveznica pa je pravokotna na njeno
smer (1, 1).
pomozno -/
theorem zrcali_je (p : ℝ × ℝ) : (p.1 + (zrcali p).1) / 2 = (p.2 + (zrcali p).2) / 2 ∧
    ((zrcali p).1 - p.1) * 1 + ((zrcali p).2 - p.2) * 1 = 0 := by simp only [zrcali]; constructor <;> ring
/-- Premica y = c je vodoravna asimptota funkcije f z definicijskim območjem D: D sega poljubno daleč v desno in gre f tam proti c, ali pa D
sega poljubno daleč v levo in gre f tam proti c. -/
def VodAs (D : Set ℝ) (f : ℝ → ℝ) (c : ℝ) : Prop :=
  (¬ BddAbove D ∧ Tendsto f (atTop ⊓ 𝓟 D) (𝓝 c)) ∨ (¬ BddBelow D ∧ Tendsto f (atBot ⊓ 𝓟 D) (𝓝 c))
/-- Arkus sinus: enačba sin y = u ima rešitev y ∈ [−π/2, π/2] natanko za u ∈ [−1, 1], vrednosti pa so natanko [−π/2, π/2].
pomozno -/
theorem dz_arcsin : {u : ℝ | ∃ y ∈ Icc (-(π / 2)) (π / 2), sin y = u} = Icc (-1) 1 ∧ arcsin '' Icc (-1) 1 = Icc (-(π / 2)) (π / 2) := by
  constructor
  · ext u; constructor
    · rintro ⟨y, -, rfl⟩; exact ⟨neg_one_le_sin y, sin_le_one y⟩
    · intro h; exact ⟨arcsin u, arcsin_mem_Icc u, sin_arcsin h.1 h.2⟩
  · ext y; constructor
    · rintro ⟨u, -, rfl⟩; exact arcsin_mem_Icc u
    · intro h; exact ⟨sin y, ⟨neg_one_le_sin y, sin_le_one y⟩, arcsin_sin h.1 h.2⟩
/-- Arkus kosinus: enačba cos y = u ima rešitev y ∈ [0, π] natanko za u ∈ [−1, 1], vrednosti pa so natanko [0, π].
pomozno -/
theorem dz_arccos : {u : ℝ | ∃ y ∈ Icc 0 π, cos y = u} = Icc (-1) 1 ∧ arccos '' Icc (-1) 1 = Icc 0 π := by
  constructor
  · ext u; constructor
    · rintro ⟨y, -, rfl⟩; exact ⟨neg_one_le_cos y, cos_le_one y⟩
    · intro h; exact ⟨arccos u, ⟨arccos_nonneg u, arccos_le_pi u⟩, cos_arccos h.1 h.2⟩
  · ext y; constructor
    · rintro ⟨u, -, rfl⟩; exact ⟨arccos_nonneg u, arccos_le_pi u⟩
    · intro h; exact ⟨cos y, ⟨neg_one_le_cos y, cos_le_one y⟩, arccos_cos h.1 h.2⟩
/-- Arkus tangens: enačba tan y = u ima rešitev y ∈ (−π/2, π/2) za vsak realni u, vrednosti pa so natanko (−π/2, π/2).
pomozno -/
theorem dz_arctan : {u : ℝ | ∃ y ∈ Ioo (-(π / 2)) (π / 2), tan y = u} = univ ∧ arctan '' univ = Ioo (-(π / 2)) (π / 2) := by
  constructor
  · ext u; exact ⟨fun _ => trivial, fun _ => ⟨arctan u, arctan_mem_Ioo u, tan_arctan u⟩⟩
  · rw [image_univ, range_arctan]
/-- Za 0 < c < π je arccos y = c natanko tedaj, ko je y = cos c.
pomozno -/
theorem arccos_iff {y c : ℝ} (h0 : 0 < c) (h1 : c < π) : arccos y = c ↔ y = cos c :=
  ⟨fun h => iz_arccos h h0 h1, fun h => by rw [h, arccos_cos h0.le h1.le]⟩

/-! ## Zakaj se tega učimo -/
/-- Zvočnik: za A ≠ 0 je odmik A sin(2πft) enak A/2 natanko tedaj, ko je sin(2πft) = 1/2; iz kota π/6 dobimo prvi čas t = 1/(12f) (za f >
0).
trditev: MAT-SS-3/krozne-funkcije#zakaj
besedilo: »Vrednost sinusa poznamo, to je $\frac12$. Iščemo kot in iz njega čas.« -/
theorem zakaj (A f : ℝ) (hA : A ≠ 0) (hf : 0 < f) : (∀ t : ℝ, A * sin (2 * π * f * t) = A / 2 ↔ sin (2 * π * f * t) = 1 / 2) ∧
    2 * π * f * (1 / (12 * f)) = π / 6 ∧ IsLeast {t : ℝ | 0 < t ∧ A * sin (2 * π * f * t) = A / 2} (1 / (12 * f)) := by
  have hp := pi_pos
  have e : ∀ t : ℝ, A * sin (2 * π * f * t) = A / 2 ↔ sin (2 * π * f * t) = 1 / 2 := fun t =>
    ⟨fun h => mul_left_cancel₀ hA (by linarith), fun h => by rw [h]; ring⟩
  have k : 2 * π * f * (1 / (12 * f)) = π / 6 := by field_simp; ring
  refine ⟨e, k, ⟨by positivity, (e _).2 (by rw [k, sin_pi_div_six])⟩, fun t ⟨h0, h⟩ => ?_⟩
  have h' := (e t).1 h
  have hθ : 0 < 2 * π * f * t := by positivity
  have : π / 6 ≤ 2 * π * f * t := by
    by_contra hc; push Not at hc
    have := sin_lt_sin_of_lt_of_le_pi_div_two (by linarith) (by linarith) hc
    rw [h', sin_pi_div_six] at this; exact lt_irrefl _ this
  rw [div_le_iff₀ (by positivity)]
  exact le_of_mul_le_mul_left (by linarith : π * 1 ≤ π * (t * (12 * f))) hp
example := zakaj 2 250 (by norm_num) (by norm_num)

/-! ## Razlaga -/
/-- Razlaga 1 in Pogoste napake: arcsin 0,5 = π/6 ≈ 0,5236 (kot, katerega sinus je 0,5), ulomek pa dá 1/sin(π/6) = 2 ≠ π/6.
trditev: MAT-SS-3/krozne-funkcije#razlaga1
besedilo: »Tipka $\sin^{-1}$ pri vrednosti $0{,}5$ vrne $0{,}5236$, kar je $\frac{\pi}{6}$: kot, katerega sinus je $0{,}5$. Ulomek bi pri tem kotu dal nekaj povsem drugega, $\frac{1}{\sin\frac{\pi}{6}} = 2$.« -/
theorem razlaga1 : arcsin 0.5 = π / 6 ∧ (0.52355 : ℝ) < π / 6 ∧ π / 6 < 0.52365 ∧ 1 / sin (π / 6) = 2 ∧ 1 / sin (π / 6) ≠ π / 6 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have e : arcsin 0.5 = π / 6 := by
    rw [show (0.5 : ℝ) = 1 / 2 by norm_num, ← sin_pi_div_six,
      arcsin_sin (by linarith [pi_pos]) (by linarith [pi_pos])]
  refine ⟨e, by linarith, by linarith, by rw [sin_pi_div_six]; norm_num, ?_⟩
  rw [sin_pi_div_six]; intro h; norm_num at h; linarith
/-- Razlaga 2: premica y = 1/2 seka sinus v neskončno mnogo točkah: sin(π/6 + 2kπ) = 1/2 za vsak celi k (med njimi π/6, 13π/6) in sin(5π/6)
= 1/2.
trditev: MAT-SS-3/krozne-funkcije#razlaga2
besedilo: »Premica $y = \frac12$ seka graf sinusa v neskončno mnogo točkah: pri $\frac{\pi}{6}$, $\frac{5\pi}{6}$, $\frac{13\pi}{6}$ in tako naprej.« -/
theorem razlaga2 : (∀ k : ℤ, sin (π / 6 + 2 * k * π) = 1 / 2) ∧ sin (5 * π / 6) = 1 / 2 ∧ sin (13 * π / 6) = 1 / 2 := by
  have a : ∀ k : ℤ, sin (π / 6 + 2 * k * π) = 1 / 2 := fun k => by
    rw [show 2 * (k : ℝ) * π = k * (2 * π) by ring, sin_add_int_mul_two_pi, sin_pi_div_six]
  refine ⟨a, ?_, ?_⟩
  · rw [show 5 * π / 6 = π - π / 6 by ring, sin_pi_sub, sin_pi_div_six]
  · have := a 1; push_cast at this; rw [← this]; congr 1; ring
/-- Razlaga 2, 3 in Ustno vprašanje 1: na [−π/2, π/2] sinus narašča in vsako vrednost x ∈ [−1, 1] doseže natanko enkrat, pri kotu arcsin x.
trditev: MAT-SS-3/krozne-funkcije#sinus-zozen
besedilo: »Na intervalu $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$ sinus narašča in vsako vrednost z $[-1, 1]$ doseže natanko enkrat.« -/
theorem sinus_zozen : StrictMonoOn sin (Icc (-(π / 2)) (π / 2)) ∧
    ∀ x ∈ Icc (-1 : ℝ) 1, arcsin x ∈ Icc (-(π / 2)) (π / 2) ∧ sin (arcsin x) = x ∧ ∀ y ∈ Icc (-(π / 2)) (π / 2), sin y = x → y = arcsin x :=
  ⟨strictMonoOn_sin, fun x hx => ⟨arcsin_mem_Icc x, sin_arcsin hx.1 hx.2, fun _ hy h => (arcsin_eq_of_sin_eq h hy).symm⟩⟩
/-- Razlaga 2 (simulacija): na [0, 2π) ima sin x = 1/2 natanko rešitvi π/6 in 5π/6 (v zoženem intervalu le prvo); sin x = −1/2 ima na [0,
2π) rešitvi 7π/6 in 11π/6, nobena ni v [−π/2, π/2]; arcsin(−1/2) = −π/6 = 11π/6 − 2π.
trditev: MAT-SS-3/krozne-funkcije#simulacija
besedilo: »Na $[0, 2\pi)$ dobiš dve rešitvi, $\frac{\pi}{6}$ in $\frac{5\pi}{6}$; v zoženem intervalu leži le prva. Nato nastavi $a = -0{,}5$. Opazi, da nobena prikazana rešitev ni med $-\frac{\pi}{2}$ in $\frac{\pi}{2}$: arkus sinus vrne $-\frac{\pi}{6}$, kar je kot $\frac{11\pi}{6}$, zmanjšan za $2\pi$.« -/
theorem simulacija (x : ℝ) (h0 : 0 ≤ x) (h1 : x < 2 * π) :
    (sin x = 1 / 2 ↔ x = π / 6 ∨ x = 5 * π / 6) ∧ (sin x = -(1 / 2) ↔ x = 7 * π / 6 ∨ x = 11 * π / 6) ∧
    π / 2 < 7 * π / 6 ∧ π / 2 < 11 * π / 6 ∧ arcsin (-(1 / 2)) = -(π / 6) ∧ -(π / 6) = 11 * π / 6 - 2 * π := by
  have hp := pi_pos
  have e1 : arcsin (-(1 / 2)) = -(π / 6) := by
    rw [arcsin_neg, show (1 / 2 : ℝ) = sin (π / 6) by rw [sin_pi_div_six],
      arcsin_sin (by linarith) (by linarith)]
  refine ⟨?_, ?_, by linarith, by linarith, e1, by ring⟩
  · rw [← sin_pi_div_six, eq_comm, sin_eq_sin_iff]
    constructor
    · rintro ⟨k, hk | hk⟩
      · have a : (-1 : ℝ) < k := by nlinarith
        have b : (k : ℝ) < 1 := by nlinarith
        have : k = 0 := by
          have a' : -1 < k := by exact_mod_cast a
          have b' : k < 1 := by exact_mod_cast b
          omega
        subst this; left; simp at hk; linarith
      · have a : (-1 : ℝ) < k := by nlinarith
        have b : (k : ℝ) < 1 := by nlinarith
        have : k = 0 := by
          have a' : -1 < k := by exact_mod_cast a
          have b' : k < 1 := by exact_mod_cast b
          omega
        subst this; right; simp at hk; linarith
    · rintro (rfl | rfl)
      · exact ⟨0, Or.inl (by simp)⟩
      · exact ⟨0, Or.inr (by push_cast; ring)⟩
  · rw [show -(1 / 2 : ℝ) = sin (-(π / 6)) by rw [sin_neg, sin_pi_div_six], eq_comm, sin_eq_sin_iff]
    constructor
    · rintro ⟨k, hk | hk⟩
      · have a : (0 : ℝ) < k := by nlinarith
        have b : (k : ℝ) < 2 := by nlinarith
        have : k = 1 := by
          have a' : 0 < k := by exact_mod_cast a
          have b' : k < 2 := by exact_mod_cast b
          omega
        subst this; right; push_cast at hk; linarith
      · have a : (-1 : ℝ) < k := by nlinarith
        have b : (k : ℝ) < 1 := by nlinarith
        have : k = 0 := by
          have a' : -1 < k := by exact_mod_cast a
          have b' : k < 1 := by exact_mod_cast b
          omega
        subst this; left; push_cast at hk; linarith
    · rintro (rfl | rfl)
      · exact ⟨0, Or.inr (by push_cast; ring)⟩
      · exact ⟨1, Or.inl (by push_cast; ring)⟩
example : (0 : ℝ) ≤ 0 ∧ (0 : ℝ) < 2 * π := ⟨le_rfl, by positivity⟩
example :=
  have w : (0 : ℝ) ≤ 0 ∧ (0 : ℝ) < 2 * π := ⟨le_rfl, by positivity⟩
  simulacija (h0 := w.1) (h1 := w.2)
/-- Razlaga 3: arcsin(1/2) = π/6, ker je sin(π/6) = 1/2 in π/6 ∈ [−π/2, π/2].
trditev: MAT-SS-3/krozne-funkcije#arcsin-pol
besedilo: »Primer: $\arcsin\frac12 = \frac{\pi}{6}$, ker je $\sin\frac{\pi}{6} = \frac12$ in $\frac{\pi}{6}$ leži v intervalu.« -/
theorem arcsin_pol : arcsin (1 / 2) = π / 6 := by
  have hp := pi_pos
  rw [← sin_pi_div_six, arcsin_sin (by linarith) (by linarith)]
/-- Razlaga 3 in Ustno vprašanje 1: graf arkus sinusa je zrcalna slika sinusa na [−π/2, π/2] čez premico y = x.
trditev: MAT-SS-3/krozne-funkcije#zrcalna-slika
besedilo: »Graf dobimo z zrcaljenjem. Del sinusa na $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$ prezrcalimo čez premico $y = x$, saj obratna funkcija zamenja vlogi $x$ in $y$.« -/
theorem zrcalna_slika : graf arcsin (Icc (-1) 1) = zrcali '' graf sin (Icc (-(π / 2)) (π / 2)) := by
  ext ⟨x, y⟩
  simp only [graf, zrcali, mem_image, Prod.mk.injEq, exists_exists_and_eq_and]
  constructor
  · rintro ⟨u, hu, rfl, rfl⟩; exact ⟨arcsin u, arcsin_mem_Icc u, sin_arcsin hu.1 hu.2, rfl⟩
  · rintro ⟨v, hv, rfl, rfl⟩; exact ⟨sin v, ⟨neg_one_le_sin v, sin_le_one v⟩, rfl, arcsin_sin hv.1 hv.2⟩
/-- Razlaga 3, 6 in Povzetek (lastnosti arkus sinusa): D = [−1, 1] (za |x| > 1 sin y = x nima rešitve), Z = [−π/2, π/2] (vsak kot z Z je
arcsin svojega sinusa), arcsin narašča in je lih, arcsin(−1/2) = −π/6.
trditev: MAT-SS-3/krozne-funkcije#lastnosti-arcsin
besedilo: »**Definicijsko območje** je $[-1, 1]$, ker sinus drugih vrednosti nima. **Zaloga vrednosti** je $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$. Funkcija narašča in je liha: $\arcsin(-x) = -\arcsin x$ za $-1 \le x \le 1$. Zato je $\arcsin\left(-\frac12\right) = -\frac{\pi}{6}$.« -/
theorem lastnosti_arcsin : (∀ x y : ℝ, 1 < |x| → sin y ≠ x) ∧ (∀ x ∈ Icc (-1 : ℝ) 1, arcsin x ∈ Icc (-(π / 2)) (π / 2)) ∧
    (∀ y ∈ Icc (-(π / 2)) (π / 2), ∃ x ∈ Icc (-1 : ℝ) 1, arcsin x = y) ∧
    StrictMonoOn arcsin (Icc (-1) 1) ∧ (∀ x ∈ Icc (-1 : ℝ) 1, arcsin (-x) = -arcsin x) ∧ arcsin (-(1 / 2)) = -(π / 6) := by
  refine ⟨fun x y hx h => ?_, fun x _ => arcsin_mem_Icc x, fun y hy => ⟨sin y, ⟨neg_one_le_sin y, sin_le_one y⟩,
    arcsin_sin hy.1 hy.2⟩, strictMonoOn_arcsin, fun x _ => arcsin_neg x, by rw [arcsin_neg, arcsin_pol]⟩
  have := abs_sin_le_one y; rw [h] at this; linarith
example := And.intro (lastnosti_arcsin.1 2 0 (by norm_num)) (And.intro (lastnosti_arcsin.2.1 0 (by norm_num))
  (lastnosti_arcsin.2.2.1 0 ⟨by linarith [pi_pos], by linarith [pi_pos]⟩))
/-- Razlaga 3, Premisli: na [0, π] sinus ni injektiven (sin(π/6) = sin(5π/6)) in nima negativnih vrednosti.
trditev: MAT-SS-3/krozne-funkcije#premisli-0-pi
besedilo: »Na $[0, \pi]$ sinus vsako vrednost med $0$ in $1$ doseže dvakrat, na primer $\sin\frac{\pi}{6} = \sin\frac{5\pi}{6}$. Negativnih vrednosti tam sploh nima.« -/
theorem premisli_0_pi : sin (π / 6) = sin (5 * π / 6) ∧ π / 6 ≠ 5 * π / 6 ∧ ∀ x ∈ Icc 0 π, 0 ≤ sin x := by
  have hp := pi_pos
  refine ⟨by rw [razlaga2.2.1, sin_pi_div_six], by intro h; linarith, fun x hx =>
    sin_nonneg_of_nonneg_of_le_pi hx.1 hx.2⟩
example := premisli_0_pi.2.2 0 ⟨le_rfl, pi_pos.le⟩
/-- Razlaga 4: cos(−π/3) = cos(π/3), zato [−π/2, π/2] za kosinus ne deluje; na [0, π] kosinus pada, arccos x je edini kot z [0, π] s
kosinusom x.
trditev: MAT-SS-3/krozne-funkcije#kosinus-zozen
besedilo: »Pri kosinusu interval $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$ ne deluje, ker je $\cos\left(-\frac{\pi}{3}\right) = \cos\frac{\pi}{3}$. Vzamemo $[0, \pi]$, kjer kosinus pada od $1$ do $-1$. $\arccos x$ je kot z intervala $[0, \pi]$, katerega kosinus je $x$.« -/
theorem kosinus_zozen : cos (-(π / 3)) = cos (π / 3) ∧ StrictAntiOn cos (Icc 0 π) ∧
    ∀ x ∈ Icc (-1 : ℝ) 1, arccos x ∈ Icc 0 π ∧ cos (arccos x) = x ∧ ∀ y ∈ Icc 0 π, cos y = x → y = arccos x := by
  refine ⟨cos_neg _, strictAntiOn_cos, fun x hx => ⟨⟨arccos_nonneg x, arccos_le_pi x⟩, cos_arccos hx.1 hx.2, fun y hy h => ?_⟩⟩
  rw [← h, arccos_cos hy.1 hy.2]
/-- Razlaga 4, 6, Povzetek in Ustno vprašanje 2 (lastnosti arkus kosinusa): Z = [0, π], arccos pada, ni ne sod ne lih (arccos(−1/2) = 2π/3
ni ne arccos(1/2) = π/3 ne −π/3), arccos(−x) = π − arccos x.
trditev: MAT-SS-3/krozne-funkcije#lastnosti-arccos
besedilo: »Definicijsko območje je $[-1, 1]$, zaloga vrednosti $[0, \pi]$. Funkcija pada in ni ne soda ne liha. Rezultat ni nikoli negativen: $\arccos\left(-\frac12\right) = \frac{2\pi}{3}$, ne $-\frac{\pi}{3}$. Velja zveza $\arccos(-x) = \pi - \arccos x$ za $-1 \le x \le 1$.« -/
theorem lastnosti_arccos : (∀ x ∈ Icc (-1 : ℝ) 1, arccos x ∈ Icc 0 π) ∧ (∀ y ∈ Icc 0 π, ∃ x ∈ Icc (-1 : ℝ) 1, arccos x = y) ∧
    StrictAntiOn arccos (Icc (-1) 1) ∧ arccos (-(1 / 2)) = 2 * π / 3 ∧ arccos (1 / 2) = π / 3 ∧
    arccos (-(1 / 2)) ≠ arccos (1 / 2) ∧ arccos (-(1 / 2)) ≠ -arccos (1 / 2) ∧ (∀ x ∈ Icc (-1 : ℝ) 1, arccos (-x) = π - arccos x) := by
  have hp := pi_pos
  have h1 : arccos (1 / 2) = π / 3 := by rw [← cos_pi_div_three, arccos_cos (by linarith) (by linarith)]
  have h2 : arccos (-(1 / 2)) = 2 * π / 3 := by rw [arccos_neg, h1]; ring
  refine ⟨fun x _ => ⟨arccos_nonneg x, arccos_le_pi x⟩, fun y hy => ⟨cos y, ⟨neg_one_le_cos y, cos_le_one y⟩,
    arccos_cos hy.1 hy.2⟩, strictAntiOn_arccos, h2, h1, by rw [h1, h2]; intro h; linarith,
    by rw [h1, h2]; intro h; linarith, fun x _ => arccos_neg x⟩
example := And.intro (lastnosti_arccos.1 0 (by norm_num)) (And.intro (lastnosti_arccos.2.1 0 ⟨le_rfl, pi_pos.le⟩)
  (lastnosti_arccos.2.2.2.2.2.2.2 0 (by norm_num)))
/-- Ustno vprašanje 2: dokaz arccos(−x) = π − arccos x po korakih: φ = arccos x ∈ [0, π], cos(π − φ) = −cos φ = −x in π − φ ∈ [0, π], zato
je π − φ edini kot s kosinusom −x.
trditev: MAT-SS-3/krozne-funkcije#ustno2
besedilo: »Ker je $\arccos(-x)$ edini kot z intervala $[0, \pi]$, katerega kosinus je $-x$, je $\arccos(-x) = \pi - \varphi = \pi - \arccos x$.« -/
theorem ustno2 (x : ℝ) (h0 : -1 ≤ x) (h1 : x ≤ 1) : arccos (-x) = π - arccos x := by
  have hφ0 := arccos_nonneg x
  have hφ1 := arccos_le_pi x
  have hc : cos (π - arccos x) = -x := by rw [cos_pi_sub, cos_arccos h0 h1]
  rw [← hc, arccos_cos (by linarith) (by linarith)]
example : (-1 : ℝ) ≤ 0 ∧ (0 : ℝ) ≤ 1 := by norm_num
example :=
  have w : (-1 : ℝ) ≤ 0 ∧ (0 : ℝ) ≤ 1 := by norm_num
  ustno2 (h0 := w.1) (h1 := w.2)
/-- Razlaga 5, 6 in Povzetek (arkus tangens): D = ℝ, Z = (−π/2, π/2), tan(arctan x) = x, arctan y je edini kot z (−π/2, π/2) s tangensom tan
y, narašča, je lih; arctan 1 = π/4, arctan(−√3) = −π/3.
trditev: MAT-SS-3/krozne-funkcije#lastnosti-arctan
besedilo: »Tangens na odprtem intervalu $\left(-\frac{\pi}{2}, \frac{\pi}{2}\right)$ narašča in zavzame vsa realna števila. $\arctan x$ je kot s tega intervala, katerega tangens je $x$. Definicijsko območje je $\mathbb{R}$, zaloga vrednosti $\left(-\frac{\pi}{2}, \frac{\pi}{2}\right)$. Funkcija narašča in je liha. Na primer $\arctan 1 = \frac{\pi}{4}$ in $\arctan(-\sqrt3) = -\frac{\pi}{3}$.« -/
theorem lastnosti_arctan : (∀ x, arctan x ∈ Ioo (-(π / 2)) (π / 2)) ∧ (∀ x, tan (arctan x) = x) ∧
    (∀ y ∈ Ioo (-(π / 2)) (π / 2), arctan (tan y) = y) ∧ StrictMono arctan ∧
    (∀ x, arctan (-x) = -arctan x) ∧ arctan 1 = π / 4 ∧ arctan (-√3) = -(π / 3) := by
  have hp := pi_pos
  refine ⟨arctan_mem_Ioo, tan_arctan, fun y hy => arctan_tan hy.1 hy.2, arctan_strictMono, arctan_neg, arctan_one, ?_⟩
  rw [arctan_neg, ← tan_pi_div_three, arctan_tan (by linarith) (by linarith)]
example := lastnosti_arctan.2.2.1 0 ⟨by linarith [pi_pos], by linarith [pi_pos]⟩
/-- Razlaga 5: tangens ima navpični asimptoti x = −π/2 in x = π/2: ob π/2 gre z leve proti ∞ in z desne proti −∞, enako ob −π/2.
trditev: MAT-SS-3/krozne-funkcije#navpicni-asimptoti
besedilo: »Tangens ima navpični asimptoti $x = -\frac{\pi}{2}$ in $x = \frac{\pi}{2}$« -/
theorem navpicni_asimptoti : Tendsto tan (𝓝[<] (π / 2)) atTop ∧ Tendsto tan (𝓝[>] (π / 2)) atBot ∧
    Tendsto tan (𝓝[<] (-(π / 2))) atTop ∧ Tendsto tan (𝓝[>] (-(π / 2))) atBot := by
  have a := tendsto_tan_pi_div_two
  have b := tendsto_tan_neg_pi_div_two
  refine ⟨a, ?_, ?_, b⟩
  · have h : Tendsto (fun x : ℝ => x - π) (𝓝[>] (π / 2)) (𝓝[>] (-(π / 2))) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, eventually_nhdsWithin_of_forall fun x hx => ?_⟩
      · have : Tendsto (fun x : ℝ => x - π) (𝓝 (π / 2)) (𝓝 (π / 2 - π)) := (continuous_id.sub continuous_const).tendsto _
        rw [show π / 2 - π = -(π / 2) by ring] at this
        exact this.mono_left nhdsWithin_le_nhds
      · have := mem_Ioi.1 hx; exact mem_Ioi.2 (by linarith)
    exact (b.comp h).congr fun x => tan_sub_pi x
  · have h : Tendsto (fun x : ℝ => x + π) (𝓝[<] (-(π / 2))) (𝓝[<] (π / 2)) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, eventually_nhdsWithin_of_forall fun x hx => ?_⟩
      · have : Tendsto (fun x : ℝ => x + π) (𝓝 (-(π / 2))) (𝓝 (-(π / 2) + π)) :=
          (continuous_id.add continuous_const).tendsto _
        rw [show -(π / 2) + π = π / 2 by ring] at this
        exact this.mono_left nhdsWithin_le_nhds
      · have := mem_Iio.1 hx; exact mem_Iio.2 (by linarith)
    exact (a.comp h).congr fun x => tan_add_pi x
/-- Razlaga 5, Premisli in Povzetek: arkus tangens ima vodoravni asimptoti y = π/2 (x → ∞) in y = −π/2 (x → −∞), ki ju ne doseže; zrcaljenje
čez y = x navpično premico x = c preslika v vodoravno y = c; tan(π/2) ne obstaja (cos(π/2) = 0, nobeno število t ne reši t·cos(π/2) =
sin(π/2)).
trditev: MAT-SS-3/krozne-funkcije#asimptoti
besedilo: »Vodoravni, $y = -\frac{\pi}{2}$ in $y = \frac{\pi}{2}$. Zrcaljenje čez $y = x$ navpično premico spremeni v vodoravno. Graf se jima približuje, doseže pa ju ne, ker $\tan\frac{\pi}{2}$ ne obstaja.« -/
theorem asimptoti : Tendsto arctan atTop (𝓝 (π / 2)) ∧ Tendsto arctan atBot (𝓝 (-(π / 2))) ∧
    (∀ x, -(π / 2) < arctan x ∧ arctan x < π / 2) ∧ (∀ c, zrcali '' {p | p.1 = c} = {p | p.2 = c}) ∧
    cos (π / 2) = 0 ∧ ¬ ∃ t : ℝ, t * cos (π / 2) = sin (π / 2) := by
  refine ⟨tendsto_nhds_of_tendsto_nhdsWithin tendsto_arctan_atTop, tendsto_nhds_of_tendsto_nhdsWithin tendsto_arctan_atBot,
    fun x => arctan_mem_Ioo x, fun c => ?_, cos_pi_div_two, by simp⟩
  ext ⟨x, y⟩
  simp only [zrcali, mem_image, mem_ofPred_eq, Prod.mk.injEq]
  exact ⟨fun ⟨q, h, _, h'⟩ => h'.symm.trans h, fun h => ⟨(y, x), h, rfl, rfl⟩⟩
/-- Arkus tangens ima natanko dve vodoravni asimptoti, y = π/2 in y = −π/2.
pomozno -/
theorem arctan_as (c : ℝ) : VodAs univ arctan c ↔ c = π / 2 ∨ c = -(π / 2) := by
  simp only [VodAs, principal_univ, inf_top_eq]
  constructor
  · rintro (⟨-, h⟩ | ⟨-, h⟩)
    · exact Or.inl (tendsto_nhds_unique h asimptoti.1)
    · exact Or.inr (tendsto_nhds_unique h asimptoti.2.1)
  · rintro (rfl | rfl)
    · exact Or.inl ⟨not_bddAbove_univ, asimptoti.1⟩
    · exact Or.inr ⟨not_bddBelow_univ, asimptoti.2.1⟩
/-- Funkcija z definicijskim območjem [a, b] nima vodoravne asimptote.
pomozno -/
theorem brez_as (a b : ℝ) (f : ℝ → ℝ) (c : ℝ) : ¬ VodAs (Icc a b) f c := by
  rintro (⟨h, -⟩ | ⟨h, -⟩)
  · exact h bddAbove_Icc
  · exact h bddBelow_Icc
/-- Razlaga 6: arcsin in arctan naraščata in sta lihi, arccos pada in ni ne sod ne lih; vodoravni asimptoti ima le arctan (natanko y =
±π/2), arcsin in arccos sta definirana le na [−1, 1] in je nimata.
trditev: MAT-SS-3/krozne-funkcije#pregled
besedilo: »Arkus sinus in arkus tangens naraščata in sta lihi funkciji. Arkus kosinus pada in ni ne sod ne lih. Asimptoti $y = \pm\frac{\pi}{2}$ ima le arkus tangens.« -/
theorem pregled : (StrictMonoOn arcsin (Icc (-1) 1) ∧ StrictMono arctan) ∧
    ((∀ x, arcsin (-x) = -arcsin x) ∧ ∀ x, arctan (-x) = -arctan x) ∧ StrictAntiOn arccos (Icc (-1) 1) ∧
    (∃ x ∈ Icc (-1 : ℝ) 1, arccos (-x) ≠ arccos x) ∧ (∃ x ∈ Icc (-1 : ℝ) 1, arccos (-x) ≠ -arccos x) ∧
    (∀ c, VodAs univ arctan c ↔ c = π / 2 ∨ c = -(π / 2)) ∧ (∀ c, ¬ VodAs (Icc (-1) 1) arcsin c) ∧ ∀ c, ¬ VodAs (Icc (-1) 1) arccos c := by
  have h := lastnosti_arccos
  exact ⟨⟨strictMonoOn_arcsin, arctan_strictMono⟩, ⟨arcsin_neg, arctan_neg⟩, strictAntiOn_arccos,
    ⟨1 / 2, by norm_num, h.2.2.2.2.2.1⟩, ⟨1 / 2, by norm_num, h.2.2.2.2.2.2.1⟩, arctan_as, brez_as _ _ _, brez_as _ _ _⟩
/-- Razlaga 7: sin(arcsin x) = x za −1 ≤ x ≤ 1.
trditev: MAT-SS-3/krozne-funkcije#sin-arcsin
besedilo: »$$\sin(\arcsin x) = x \quad \text{za } -1 \le x \le 1$$« -/
theorem sin_arcsin_x (x : ℝ) (h0 : -1 ≤ x) (h1 : x ≤ 1) : sin (arcsin x) = x := sin_arcsin h0 h1
example := sin_arcsin_x (1 / 2) (by norm_num) (by norm_num)
/-- Razlaga 7 in Povzetek: sin(arcsin x) = x za −1 ≤ x ≤ 1; arcsin(sin x) = x natanko za x ∈ [−π/2, π/2].
trditev: MAT-SS-3/krozne-funkcije#sestavljanje
besedilo: »$\sin(\arcsin x) = x$ za vse $x \in [-1, 1]$. - $\arcsin(\sin x) = x$ samo za $x \in \left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$.« -/
theorem sestavljanje : (∀ x ∈ Icc (-1 : ℝ) 1, sin (arcsin x) = x) ∧ ∀ x : ℝ, arcsin (sin x) = x ↔ x ∈ Icc (-(π / 2)) (π / 2) :=
  ⟨fun _ hx => sin_arcsin hx.1 hx.2, fun _ => ⟨fun h => h ▸ arcsin_mem_Icc _, fun h => arcsin_sin h.1 h.2⟩⟩
/-- Razlaga 7: arcsin(sin x) = x velja natanko za −π/2 ≤ x ≤ π/2.
trditev: MAT-SS-3/krozne-funkcije#arcsin-sin
besedilo: »$$\arcsin(\sin x) = x \quad \text{samo za } -\frac{\pi}{2} \le x \le \frac{\pi}{2}$$« -/
theorem arcsin_sin_x (x : ℝ) : arcsin (sin x) = x ↔ -(π / 2) ≤ x ∧ x ≤ π / 2 := sestavljanje.2 x
example := sestavljanje.1 (1 / 2) (by norm_num)
/-- Razlaga 7: arcsin(sin(5π/6)) = arcsin(1/2) = π/6, arctan(tan(3π/4)) = arctan(−1) = −π/4, arccos(cos(−π/3)) = π/3.
trditev: MAT-SS-3/krozne-funkcije#past
besedilo: »Iz $\sin\frac{5\pi}{6} = \frac12$ sledi $\arcsin\left(\sin\frac{5\pi}{6}\right) = \arcsin\frac12 = \frac{\pi}{6}$. Podobno velja $\arctan\left(\tan\frac{3\pi}{4}\right) = \arctan(-1) = -\frac{\pi}{4}$ in $\arccos\left(\cos\left(-\frac{\pi}{3}\right)\right) = \frac{\pi}{3}$.« -/
theorem past : arcsin (sin (5 * π / 6)) = arcsin (1 / 2) ∧ arcsin (1 / 2) = π / 6 ∧
    tan (3 * π / 4) = -1 ∧ arctan (tan (3 * π / 4)) = -(π / 4) ∧ arccos (cos (-(π / 3))) = π / 3 := by
  have hp := pi_pos
  have t : tan (3 * π / 4) = -1 := by
    rw [show 3 * π / 4 = -(π / 4) + (1 : ℤ) * π by push_cast; ring, tan_add_int_mul_pi, tan_neg,
      tan_pi_div_four]
  refine ⟨by rw [razlaga2.2.1], arcsin_pol, t, by rw [t, arctan_eq_neg_pi_div_four], ?_⟩
  rw [cos_neg, arccos_cos (by linarith) (by linarith)]
/-- Razlaga 8 in Ponovitev: za −1 ≤ a ≤ 1 so rešitve sin x = a natanko x = arcsin a + 2kπ ali x = π − arcsin a + 2kπ (k celo število).
trditev: MAT-SS-3/krozne-funkcije#resitve-sin
besedilo: »$\sin x = a$, $x_1 = \arcsin a$: $x = x_1 + 2k\pi$ ali $x = \pi - x_1 + 2k\pi$ (na pamet)« -/
theorem resitve_sin (a x : ℝ) (h0 : -1 ≤ a) (h1 : a ≤ 1) :
    sin x = a ↔ ∃ k : ℤ, x = arcsin a + 2 * k * π ∨ x = π - arcsin a + 2 * k * π := by
  conv_lhs => rw [← sin_arcsin h0 h1, eq_comm]
  rw [sin_eq_sin_iff]
  constructor
  · rintro ⟨k, h | h⟩
    · exact ⟨k, Or.inl (by rw [h]; ring)⟩
    · exact ⟨k, Or.inr (by rw [h]; ring)⟩
  · rintro ⟨k, h | h⟩
    · exact ⟨k, Or.inl (by rw [h]; ring)⟩
    · exact ⟨k, Or.inr (by rw [h]; ring)⟩
/-- Razlaga 8: za −1 ≤ a ≤ 1 so rešitve cos x = a natanko x = ±arccos a + 2kπ.
trditev: MAT-SS-3/krozne-funkcije#resitve-cos
besedilo: »Pri kosinusu je $x = \pm\arccos a + 2k\pi$« -/
theorem resitve_cos (a x : ℝ) (h0 : -1 ≤ a) (h1 : a ≤ 1) : cos x = a ↔ ∃ k : ℤ, x = arccos a + 2 * k * π ∨ x = -arccos a + 2 * k * π := by
  conv_lhs => rw [← cos_arccos h0 h1, eq_comm]
  rw [cos_eq_cos_iff]
  constructor
  · rintro ⟨k, h | h⟩
    · exact ⟨k, Or.inl (by rw [h]; ring)⟩
    · exact ⟨k, Or.inr (by rw [h]; ring)⟩
  · rintro ⟨k, h | h⟩
    · exact ⟨k, Or.inl (by rw [h]; ring)⟩
    · exact ⟨k, Or.inr (by rw [h]; ring)⟩
example : (-1 : ℝ) ≤ 0 ∧ (0 : ℝ) ≤ 1 := by norm_num
example :=
  have w : (-1 : ℝ) ≤ 0 ∧ (0 : ℝ) ≤ 1 := by norm_num
  resitve_cos (h0 := w.1) (h1 := w.2)
example :=
  have w : (-1 : ℝ) ≤ 0 ∧ (0 : ℝ) ≤ 1 := by norm_num
  resitve_sin (h0 := w.1) (h1 := w.2)
/-- Razlaga 8: rešitve tan x = a (kjer tangens obstaja, cos x ≠ 0) so natanko x = arctan a + kπ.
trditev: MAT-SS-3/krozne-funkcije#resitve-tan
besedilo: »pri tangensu $x = \arctan a + k\pi$.« -/
theorem resitve_tan (a x : ℝ) : (cos x ≠ 0 ∧ tan x = a) ↔ ∃ k : ℤ, x = arctan a + k * π := by
  have hp := pi_pos
  have ht := arctan_mem_Ioo a
  have hct : 0 < cos (arctan a) := cos_arctan_pos a
  constructor
  · rintro ⟨hc, h⟩
    have e : sin (x - arctan a) = 0 := by
      rw [sin_sub]
      have h' : sin x / cos x = sin (arctan a) / cos (arctan a) := by rw [← tan_eq_sin_div_cos, ← tan_eq_sin_div_cos, h, tan_arctan]
      rw [div_eq_div_iff hc hct.ne'] at h'
      linarith
    obtain ⟨n, hn⟩ := sin_eq_zero_iff.mp e
    exact ⟨n, by linarith⟩
  · rintro ⟨k, rfl⟩
    refine ⟨fun h0 => ?_, by rw [tan_add_int_mul_pi, tan_arctan]⟩
    obtain ⟨m, hm⟩ := cos_eq_zero_iff.mp h0
    have a1 : (-1 : ℝ) < 2 * m + 1 - 2 * k := by
      by_contra hc; push Not at hc
      have : (2 * (m : ℝ) + 1 - 2 * k) * π ≤ -π := by nlinarith
      linarith [ht.1]
    have a2 : (2 * m + 1 - 2 * k : ℝ) < 1 := by
      by_contra hc; push Not at hc
      have : π ≤ (2 * (m : ℝ) + 1 - 2 * k) * π := by nlinarith
      linarith [ht.2]
    have b1 : -1 < 2 * m + 1 - 2 * k := by exact_mod_cast a1
    have b2 : 2 * m + 1 - 2 * k < 1 := by exact_mod_cast a2
    omega

/-! ## Rešeni primeri -/
/-- Primer 1, korak 1: sin(π/3) = √3/2 in π/3 ∈ [−π/2, π/2], zato je arcsin(√3/2) = π/3.
trditev: MAT-SS-3/krozne-funkcije#primer1-k1
besedilo: »Velja $\sin\frac{\pi}{3} = \frac{\sqrt3}{2}$ in $\frac{\pi}{3}$ leži v $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$, zato je $\arcsin\frac{\sqrt3}{2} = \frac{\pi}{3}$.« -/
theorem primer1_k1 : sin (π / 3) = √3 / 2 ∧ π / 3 ∈ Icc (-(π / 2)) (π / 2) ∧ arcsin (√3 / 2) = π / 3 := by
  have hp := pi_pos
  exact ⟨sin_pi_div_three, ⟨by linarith, by linarith⟩, by rw [← sin_pi_div_three, arcsin_sin (by linarith) (by linarith)]⟩
/-- Primer 1, korak 2: cos(π/4) = √2/2; 3π/4 je v drugem kvadrantu, cos(3π/4) = −√2/2 in 3π/4 ∈ [0, π], zato je arccos(−√2/2) = 3π/4.
trditev: MAT-SS-3/krozne-funkcije#primer1-k2
besedilo: »Velja $\cos\frac{\pi}{4} = \frac{\sqrt2}{2}$. Negativen kosinus ima kot v drugem kvadrantu: $\cos\frac{3\pi}{4} = -\frac{\sqrt2}{2}$. Ker $\frac{3\pi}{4}$ leži v $[0, \pi]$, je $\arccos\left(-\frac{\sqrt2}{2}\right) = \frac{3\pi}{4}$.« -/
theorem primer1_k2 : cos (π / 4) = √2 / 2 ∧ (π / 2 < 3 * π / 4 ∧ 3 * π / 4 < π) ∧ cos (3 * π / 4) = -(√2 / 2) ∧
    3 * π / 4 ∈ Icc 0 π ∧ arccos (-(√2 / 2)) = 3 * π / 4 := by
  have hp := pi_pos
  have c : cos (3 * π / 4) = -(√2 / 2) := by rw [show 3 * π / 4 = π - π / 4 by ring, cos_pi_sub, cos_pi_div_four]
  exact ⟨cos_pi_div_four, ⟨by linarith, by linarith⟩, c, ⟨by linarith, by linarith⟩,
    by rw [← c, arccos_cos (by linarith) (by linarith)]⟩
/-- Primer 1, korak 3: arctan je lih, zato je arctan(−1) = −arctan 1 = −π/4.
trditev: MAT-SS-3/krozne-funkcije#primer1-k3
besedilo: »Arkus tangens je lih, zato je $\arctan(-1) = -\arctan 1 = -\frac{\pi}{4}$.« -/
theorem primer1_k3 : (∀ x, arctan (-x) = -arctan x) ∧ arctan (-1) = -arctan 1 ∧ -arctan 1 = -(π / 4) :=
  ⟨arctan_neg, arctan_neg 1, by rw [arctan_one]⟩
/-- Primer 1: arcsin(√3/2) = π/3 (sin(π/3) = √3/2, π/3 ∈ [−π/2, π/2]); cos(3π/4) = −√2/2 in 3π/4 ∈ [0, π], zato arccos(−√2/2) = 3π/4;
arctan(−1) = −arctan 1 = −π/4.
trditev: MAT-SS-3/krozne-funkcije#primer1
besedilo: »Velja $\sin\frac{\pi}{3} = \frac{\sqrt3}{2}$ in $\frac{\pi}{3}$ leži v $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$, zato je $\arcsin\frac{\sqrt3}{2} = \frac{\pi}{3}$. 2. Velja $\cos\frac{\pi}{4} = \frac{\sqrt2}{2}$. Negativen kosinus ima kot v drugem kvadrantu: $\cos\frac{3\pi}{4} = -\frac{\sqrt2}{2}$. Ker $\frac{3\pi}{4}$ leži v $[0, \pi]$, je $\arccos\left(-\frac{\sqrt2}{2}\right) = \frac{3\pi}{4}$. 3. Arkus tangens je lih, zato je $\arctan(-1) = -\arctan 1 = -\frac{\pi}{4}$.« -/
theorem primer1 : sin (π / 3) = √3 / 2 ∧ arcsin (√3 / 2) = π / 3 ∧ cos (3 * π / 4) = -(√2 / 2) ∧
    arccos (-(√2 / 2)) = 3 * π / 4 ∧ arctan (-1) = -arctan 1 ∧ -arctan 1 = -(π / 4) := by
  have hp := pi_pos
  have c : cos (3 * π / 4) = -(√2 / 2) := by rw [show 3 * π / 4 = π - π / 4 by ring, cos_pi_sub, cos_pi_div_four]
  refine ⟨sin_pi_div_three, by rw [← sin_pi_div_three, arcsin_sin (by linarith) (by linarith)], c,
    by rw [← c, arccos_cos (by linarith) (by linarith)], arctan_neg 1, by rw [arctan_one]⟩
/-- Graf funkcije x ↦ k·g(x − c) na območju, premaknjenem za c, je graf g, premaknjen za c v vodoravni smeri in raztegnjen s faktorjem k v
navpični.
pomozno -/
theorem premik_razteg (g : ℝ → ℝ) (c k : ℝ) (D : Set ℝ) :
    graf (fun x => k * g (x - c)) ((fun x => x + c) '' D) = (fun p : ℝ × ℝ => (p.1 + c, k * p.2)) '' graf g D := by
  simp only [graf, image_image, add_sub_cancel_right]
/-- Interval [−1, 1], premaknjen za 1, je [0, 2].
pomozno -/
theorem premik_D : (fun x : ℝ => x + 1) '' Icc (-1) 1 = Icc 0 2 := by rw [image_add_const_Icc]; norm_num
/-- Primer 2, obrazec: arcsin u obstaja (sin y = u ima rešitev na [−π/2, π/2]) natanko za −1 ≤ u ≤ 1 in ima vrednosti [−π/2, π/2]; graf x ↦
k·g(x − c) dobimo iz grafa g s premikom za c vodoravno in raztegom s k navpično.
trditev: MAT-SS-3/krozne-funkcije#primer2-obrazec
besedilo: »$\arcsin u$ obstaja za $-1 \le u \le 1$ in ima vrednosti v $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$. Odštevanje v argumentu graf premakne vodoravno, faktor pred funkcijo ga raztegne navpično.« -/
theorem primer2_obrazec : {u : ℝ | ∃ y ∈ Icc (-(π / 2)) (π / 2), sin y = u} = Icc (-1) 1 ∧
    arcsin '' Icc (-1) 1 = Icc (-(π / 2)) (π / 2) ∧ ∀ (g : ℝ → ℝ) (c k : ℝ) (D : Set ℝ),
    graf (fun x => k * g (x - c)) ((fun x => x + c) '' D) = (fun p : ℝ × ℝ => (p.1 + c, k * p.2)) '' graf g D :=
  ⟨dz_arcsin.1, dz_arcsin.2, premik_razteg⟩
/-- Primer 2, korak 1: −1 ≤ x − 1 ≤ 1 natanko za 0 ≤ x ≤ 2, torej D_f = [0, 2]; graf arcsin(x − 1) je graf arkus sinusa, premaknjen za 1 v
desno.
trditev: MAT-SS-3/krozne-funkcije#primer2-k1
besedilo: »Argument mora biti med $-1$ in $1$: iz $-1 \le x - 1 \le 1$ sledi $0 \le x \le 2$. Torej $D_f = [0, 2]$; graf arkus sinusa se premakne za $1$ v desno.« -/
theorem primer2_k1 : (∀ x : ℝ, (-1 ≤ x - 1 ∧ x - 1 ≤ 1) ↔ (0 ≤ x ∧ x ≤ 2)) ∧
    {x : ℝ | ∃ y ∈ Icc (-(π / 2)) (π / 2), sin y = x - 1} = Icc 0 2 ∧
    graf (fun x => arcsin (x - 1)) (Icc 0 2) = (fun p : ℝ × ℝ => (p.1 + 1, p.2)) '' graf arcsin (Icc (-1) 1) := by
  have a : ∀ x : ℝ, (-1 ≤ x - 1 ∧ x - 1 ≤ 1) ↔ (0 ≤ x ∧ x ≤ 2) := fun x =>
    ⟨fun h => ⟨by linarith, by linarith⟩, fun h => ⟨by linarith, by linarith⟩⟩
  refine ⟨a, ?_, ?_⟩
  · ext x; exact (Set.ext_iff.1 dz_arcsin.1 (x - 1)).trans (a x)
  · have := premik_razteg arcsin 1 1 (Icc (-1) 1); rw [premik_D] at this; simpa only [one_mul] using this
/-- Primer 2: f(x) = 2 arcsin(x − 1): −1 ≤ x − 1 ≤ 1 ⇔ 0 ≤ x ≤ 2 (D_f = [0, 2]); za x ∈ [0, 2] je f(x) ∈ [−π, π] in vsako vrednost z [−π, π]
f doseže (Z_f = [−π, π]); f(x) = 0 ⇔ x = 1 (RACUN, za vsak x); f(3/2) = 2·π/6 = π/3; f narašča na [0, 2], f(0) = −π, f(2) = π.
trditev: MAT-SS-3/krozne-funkcije#primer2
besedilo: »Faktor $2$ podvoji vse vrednosti: $Z_f = [-\pi, \pi]$. 3. Ničla: $\arcsin(x - 1) = 0$ velja pri $x - 1 = 0$, torej pri $x = 1$. 4. $f\left(\frac32\right) = 2\arcsin\frac12 = 2 \cdot \frac{\pi}{6} = \frac{\pi}{3}$. 5. Funkcija narašča, ker raztezek s pozitivnim faktorjem potek ohrani. Krajišči grafa sta $(0, -\pi)$ in $(2, \pi)$.« -/
theorem primer2 : (∀ x : ℝ, (-1 ≤ x - 1 ∧ x - 1 ≤ 1) ↔ (0 ≤ x ∧ x ≤ 2)) ∧ (∀ x ∈ Icc (0 : ℝ) 2, 2 * arcsin (x - 1) ∈ Icc (-π) π) ∧
    (∀ y ∈ Icc (-π) π, ∃ x ∈ Icc (0 : ℝ) 2, 2 * arcsin (x - 1) = y) ∧ (∀ x : ℝ, 2 * arcsin (x - 1) = 0 ↔ x = 1) ∧
    2 * arcsin (3 / 2 - 1) = 2 * (π / 6) ∧ 2 * (π / 6) = π / 3 ∧ StrictMonoOn (fun x => 2 * arcsin (x - 1)) (Icc 0 2) ∧
    2 * arcsin (0 - 1) = -π ∧ 2 * arcsin (2 - 1) = π := by
  have hp := pi_pos
  refine ⟨fun x => ⟨fun h => ⟨by linarith, by linarith⟩, fun h => ⟨by linarith, by linarith⟩⟩,
    fun x _ => ⟨by linarith [neg_pi_div_two_le_arcsin (x - 1)], by linarith [arcsin_le_pi_div_two (x - 1)]⟩,
    fun y hy => ⟨sin (y / 2) + 1, ⟨by linarith [neg_one_le_sin (y / 2)], by linarith [sin_le_one (y / 2)]⟩,
      by rw [add_sub_cancel_right, arcsin_sin (by linarith [hy.1]) (by linarith [hy.2])]; ring⟩,
    fun x => ⟨fun h => ?_, fun h => by rw [h]; simp⟩,
    by rw [show (3 / 2 - 1 : ℝ) = 1 / 2 by norm_num, arcsin_pol], by ring, ?_,
    by rw [zero_sub, arcsin_neg_one]; ring, by rw [show (2 - 1 : ℝ) = 1 by norm_num, arcsin_one]; ring⟩
  · have : arcsin (x - 1) = 0 := by linarith
    rw [arcsin_eq_zero_iff] at this; linarith
  · intro a ha b hb hab
    have := strictMonoOn_arcsin (a := a - 1) (b := b - 1) ⟨by linarith [ha.1], by linarith [ha.2]⟩
      ⟨by linarith [hb.1], by linarith [hb.2]⟩ (by linarith)
    simp only; linarith
example := And.intro (primer2.2.1 1 (by norm_num)) (primer2.2.2.1 0 ⟨by linarith [pi_pos], pi_pos.le⟩)
/-- Primer 2, korak 2: vrednosti arkus sinusa sestavljajo [−π/2, π/2], vrednosti f(x) = 2 arcsin(x − 1) na [0, 2] pa dvakrat večji interval
[−π, π].
trditev: MAT-SS-3/krozne-funkcije#primer2-k2
besedilo: »Faktor $2$ podvoji vse vrednosti: $Z_f = [-\pi, \pi]$.« -/
theorem primer2_k2 : (fun x => arcsin (x - 1)) '' Icc 0 2 = Icc (-(π / 2)) (π / 2) ∧
    (fun x => 2 * arcsin (x - 1)) '' Icc 0 2 = Icc (-π) π := by
  constructor
  · rw [← premik_D, image_image]; simp only [add_sub_cancel_right]; exact dz_arcsin.2
  · ext y; constructor
    · rintro ⟨x, hx, rfl⟩; exact primer2.2.1 x hx
    · intro h; exact primer2.2.2.1 y h
/-- Primer 2, korak 3: f(x) = 0 natanko pri arcsin(x − 1) = 0, to je pri x − 1 = 0 oziroma x = 1.
trditev: MAT-SS-3/krozne-funkcije#primer2-k3
besedilo: »Ničla: $\arcsin(x - 1) = 0$ velja pri $x - 1 = 0$, torej pri $x = 1$.« -/
theorem primer2_k3 (x : ℝ) : (2 * arcsin (x - 1) = 0 ↔ arcsin (x - 1) = 0) ∧ (arcsin (x - 1) = 0 ↔ x - 1 = 0) ∧
    (x - 1 = 0 ↔ x = 1) := ⟨by simp, arcsin_eq_zero_iff, sub_eq_zero⟩
/-- Primer 2, korak 4: za f(x) = 2 arcsin(x − 1) je f(3/2) = 2 arcsin(1/2) = 2·π/6 = π/3.
trditev: MAT-SS-3/krozne-funkcije#primer2-k4
besedilo: »$f\left(\frac32\right) = 2\arcsin\frac12 = 2 \cdot \frac{\pi}{6} = \frac{\pi}{3}$.« -/
theorem primer2_k4 (f : ℝ → ℝ) (hf : f = fun x => 2 * arcsin (x - 1)) :
    f (3 / 2) = 2 * arcsin (1 / 2) ∧ 2 * arcsin (1 / 2) = 2 * (π / 6) ∧ 2 * (π / 6) = π / 3 := by
  subst hf
  exact ⟨by norm_num, by rw [arcsin_pol], by ring⟩
example := primer2_k4 _ rfl
/-- Primer 2, odgovor: za f(x) = 2 arcsin(x − 1) je D_f = [0, 2], Z_f = [−π, π], edina ničla je x = 1 in f(3/2) = π/3.
trditev: MAT-SS-3/krozne-funkcije#primer2-odgovor
besedilo: »Odgovor: $D_f = [0, 2]$, $Z_f = [-\pi, \pi]$, ničla je $x = 1$ in $f\left(\frac32\right) = \frac{\pi}{3}$.« -/
theorem primer2_odgovor (f : ℝ → ℝ) (hf : f = fun x => 2 * arcsin (x - 1)) :
    {x : ℝ | ∃ y ∈ Icc (-(π / 2)) (π / 2), sin y = x - 1} = Icc 0 2 ∧ f '' Icc 0 2 = Icc (-π) π ∧
    (∀ x, f x = 0 ↔ x = 1) ∧ f (3 / 2) = π / 3 := by
  subst hf
  exact ⟨primer2_k1.2.1, primer2_k2.2, primer2.2.2.2.1, by simp only []; rw [primer2.2.2.2.2.1]; ring⟩
example := primer2_odgovor _ rfl
/-- Primer 3, obrazec: sin(2πft) = 1/2 natanko tedaj, ko je 2πft = arcsin(1/2) + 2kπ ali π − arcsin(1/2) + 2kπ (k ∈ ℤ).
trditev: MAT-SS-3/krozne-funkcije#primer3-obrazec
besedilo: »$\sin(2\pi f t) = \frac12$, rešitve: $2\pi f t = \arcsin\frac12 + 2k\pi$ ali $2\pi f t = \pi - \arcsin\frac12 + 2k\pi$« -/
theorem primer3_obrazec (f t : ℝ) : sin (2 * π * f * t) = 1 / 2 ↔
    ∃ k : ℤ, 2 * π * f * t = arcsin (1 / 2) + 2 * k * π ∨ 2 * π * f * t = π - arcsin (1 / 2) + 2 * k * π :=
  resitve_sin (1 / 2) _ (by norm_num) (by norm_num)
/-- Primer 3 (enačba): za A ≠ 0 je A/2 = A sin(2π·250·t) ⇔ sin(500πt) = 1/2; RACUN: 500πt = π/6 ⇔ t = 1/3000 in 500πt = 5π/6 ⇔ t = 1/600 (π
− π/6 = 5π/6).
trditev: MAT-SS-3/krozne-funkcije#primer3-enacba
besedilo: »Enačbo $\frac{A}{2} = A\sin(2\pi f t)$ delimo z $A$: $\sin(500\pi t) = \frac12$, ker je $2\pi \cdot 250 = 500\pi$.« -/
theorem primer3_enacba (A t : ℝ) (hA : A ≠ 0) : (A / 2 = A * sin (2 * π * 250 * t) ↔ sin (500 * π * t) = 1 / 2) ∧
    (500 * π * t = π / 6 ↔ t = 1 / 3000) ∧ π - π / 6 = 5 * π / 6 ∧ (500 * π * t = 5 * π / 6 ↔ t = 1 / 600) := by
  have hp := pi_pos.ne'
  refine ⟨?_, ?_, by ring, ?_⟩
  · rw [show 2 * π * 250 * t = 500 * π * t by ring]
    constructor
    · intro h
      have h' : A * sin (500 * π * t) = A * (1 / 2) := by linarith
      exact mul_left_cancel₀ hA h'
    · intro h; rw [h]; ring
  · constructor
    · intro h; field_simp at h; linarith
    · rintro rfl; field_simp; ring
  · constructor
    · intro h; field_simp at h; linarith
    · rintro rfl; field_simp; ring
example : (1 : ℝ) ≠ 0 := one_ne_zero
example :=
  have w : (1 : ℝ) ≠ 0 := one_ne_zero
  primer3_enacba (hA := w)
/-- Primer 3, korak 1: 2π·250 = 500π; za A ≠ 0 je A/2 = A sin(2πft) pri f = 250 enakovredno sin(500πt) = 1/2.
trditev: MAT-SS-3/krozne-funkcije#primer3-k1
besedilo: »Enačbo $\frac{A}{2} = A\sin(2\pi f t)$ delimo z $A$: $\sin(500\pi t) = \frac12$, ker je $2\pi \cdot 250 = 500\pi$.« -/
theorem primer3_k1 (A t f : ℝ) (hA : A ≠ 0) (hf : f = 250) : 2 * π * 250 = 500 * π ∧
    (A / 2 = A * sin (2 * π * f * t) ↔ sin (500 * π * t) = 1 / 2) := by subst hf; exact ⟨by ring, (primer3_enacba A t hA).1⟩
example := primer3_k1 2 1 250 (by norm_num) rfl
/-- Primer 3, korak 2: arcsin(1/2) = π/6, iz 500πt₁ = π/6 dobimo t₁ = 1/3000 s ≈ 0,333 ms.
trditev: MAT-SS-3/krozne-funkcije#primer3-k2
besedilo: »Arkus sinus da prvo rešitev: $500\pi t_1 = \frac{\pi}{6}$, torej $t_1 = \frac{1}{3000}\,\mathrm{s} \approx 0{,}333\,\mathrm{ms}$.« -/
theorem primer3_k2 (t : ℝ) : arcsin (1 / 2) = π / 6 ∧ (500 * π * t = π / 6 ↔ t = 1 / 3000) ∧ |(1 / 3000 : ℝ) * 1000 - 0.333| ≤ 0.0005 :=
  ⟨arcsin_pol, (primer3_enacba 1 t one_ne_zero).2.1, by rw [abs_le]; constructor <;> norm_num⟩
/-- Primer 3, korak 3: druga rešitev je π − π/6 = 5π/6 (ni arcsin(1/2), ker leži zunaj [−π/2, π/2], a ima isti sinus); iz 500πt₂ = 5π/6
dobimo t₂ = 1/600 s ≈ 1,67 ms.
trditev: MAT-SS-3/krozne-funkcije#primer3-k3
besedilo: »Arkus sinus druge rešitve ne pokaže. Dobimo jo iz $\pi - \frac{\pi}{6} = \frac{5\pi}{6}$: $500\pi t_2 = \frac{5\pi}{6}$, torej $t_2 = \frac{1}{600}\,\mathrm{s} \approx 1{,}67\,\mathrm{ms}$.« -/
theorem primer3_k3 (t : ℝ) : π - π / 6 = 5 * π / 6 ∧ sin (5 * π / 6) = 1 / 2 ∧ arcsin (1 / 2) ≠ 5 * π / 6 ∧
    (500 * π * t = 5 * π / 6 ↔ t = 1 / 600) ∧ |(1 / 600 : ℝ) * 1000 - 1.67| ≤ 0.005 :=
  ⟨by ring, razlaga2.2.1, by rw [arcsin_pol]; intro h; linarith [pi_pos], (primer3_enacba 1 t one_ne_zero).2.2.2,
    by rw [abs_le]; constructor <;> norm_num⟩
/-- Primer 3: v prvem nihaju (0 < t ≤ 1/250 s = 4 ms) membrana doseže odmik A/2 natanko ob t₁ = 1/3000 s ≈ 0,333 ms (prva četrtina nihaja)
in t₂ = 1/600 s ≈ 1,67 ms (druga četrtina).
trditev: MAT-SS-3/krozne-funkcije#primer3
besedilo: »Odgovor: odmik $\frac{A}{2}$ membrana doseže prvič po približno $0{,}333 \mathrm{ms}$, drugič po približno $1{,}67 \mathrm{ms}$.« -/
theorem primer3 (t : ℝ) (h0 : 0 < t) (h1 : t ≤ 1 / 250) : sin (500 * π * t) = 1 / 2 ↔ t = 1 / 3000 ∨ t = 1 / 600 := by
  have hp := pi_pos
  have hx0 : 0 < 500 * π * t := by positivity
  have hx1 : 500 * π * t ≤ 2 * π := by nlinarith
  rw [← sin_pi_div_six, eq_comm, sin_eq_sin_iff]
  constructor
  · rintro ⟨k, hk | hk⟩
    · have a : (-1 : ℝ) < k := by nlinarith
      have b : (k : ℝ) < 1 := by nlinarith
      have : k = 0 := by
        have a' : -1 < k := by exact_mod_cast a
        have b' : k < 1 := by exact_mod_cast b
        omega
      subst this; left; simp at hk; field_simp at hk; linarith
    · have a : (-1 : ℝ) < k := by nlinarith
      have b : (k : ℝ) < 1 := by nlinarith
      have : k = 0 := by
        have a' : -1 < k := by exact_mod_cast a
        have b' : k < 1 := by exact_mod_cast b
        omega
      subst this; right; simp at hk; field_simp at hk; linarith
  · rintro (rfl | rfl)
    · exact ⟨0, Or.inl (by simp; ring)⟩
    · exact ⟨0, Or.inr (by push_cast; ring)⟩
example : (0 : ℝ) < 1 / 3000 ∧ (1 / 3000 : ℝ) ≤ 1 / 250 := by norm_num
example :=
  have w : (0 : ℝ) < 1 / 3000 ∧ (1 / 3000 : ℝ) ≤ 1 / 250 := by norm_num
  primer3 (h0 := w.1) (h1 := w.2)
/-- Primer 3, korak 4 (smer gibanja): sin(500πt) na [0, 1/1000] narašča (signal gre navzgor skozi A/2 pri t₁ = 1/3000), na [1/1000, 1/500]
pa pada (signal gre navzdol skozi A/2 pri t₂ = 1/600).
trditev: MAT-SS-3/krozne-funkcije#primer3-smer
besedilo: »Prvi čas je v prvi četrtini nihaja, ko gre membrana navzgor. Drugi je v drugi četrtini, ko se že vrača.« -/
theorem primer3_smer : StrictMonoOn (fun t : ℝ => sin (500 * π * t)) (Icc 0 (1 / 1000)) ∧
    StrictAntiOn (fun t : ℝ => sin (500 * π * t)) (Icc (1 / 1000) (1 / 500)) := by
  have hp := pi_pos
  constructor
  · intro a ha b hb hab
    simp only
    apply strictMonoOn_sin
    · constructor <;> nlinarith [ha.1, ha.2]
    · constructor <;> nlinarith [hb.1, hb.2]
    · nlinarith
  · intro a ha b hb hab
    simp only
    rw [← cos_sub_pi_div_two, ← cos_sub_pi_div_two]
    apply strictAntiOn_cos
    · constructor <;> nlinarith [ha.1, ha.2]
    · constructor <;> nlinarith [hb.1, hb.2]
    · nlinarith
/-- Primer 3, smiselnost in zaokrožitve: nihajni čas 1/250 s = 4 ms, t₁ = 1/3000 s ≈ 0,333 ms leži v prvi četrtini (pred 1 ms), t₂ = 1/600 s
≈ 1,67 ms v drugi (med 1 ms in 2 ms).
trditev: MAT-SS-3/krozne-funkcije#primer3-casi
besedilo: »Smiselnost: nihajni čas je $\frac{1}{250} \mathrm{s} = 4 \mathrm{ms}$. Prvi čas je v prvi četrtini nihaja« -/
theorem primer3_casi : (1 / 250 : ℝ) * 1000 = 4 ∧ (0.3325 : ℝ) < 1 / 3000 * 1000 ∧ (1 / 3000 : ℝ) * 1000 < 0.3335 ∧
    (1.665 : ℝ) < 1 / 600 * 1000 ∧ (1 / 600 : ℝ) * 1000 < 1.675 ∧ (1 / 3000 : ℝ) < 1 / 1000 ∧
    (1 / 1000 : ℝ) < 1 / 600 ∧ (1 / 600 : ℝ) < 2 / 1000 := by norm_num
/-- Primer 4, obrazec: arccos(cos x) = x velja natanko za 0 ≤ x ≤ π.
trditev: MAT-SS-3/krozne-funkcije#primer4-obrazec
besedilo: »$\arccos(\cos x) = x$ velja samo za $0 \le x \le \pi$« -/
theorem primer4_obrazec (x : ℝ) : arccos (cos x) = x ↔ 0 ≤ x ∧ x ≤ π :=
  ⟨fun h => h ▸ ⟨arccos_nonneg _, arccos_le_pi _⟩, fun h => arccos_cos h.1 h.2⟩
/-- Primer 4, korak 2: 4π/3 je v tretjem kvadrantu (π < 4π/3 < 3π/2) in cos(4π/3) = −1/2.
trditev: MAT-SS-3/krozne-funkcije#primer4-k2
besedilo: »Kot je v tretjem kvadrantu: $\cos\frac{4\pi}{3} = -\frac12$.« -/
theorem primer4_k2 : (π < 4 * π / 3 ∧ 4 * π / 3 < 3 * π / 2) ∧ cos (4 * π / 3) = -(1 / 2) := by
  have hp := pi_pos
  exact ⟨⟨by linarith, by linarith⟩, by rw [show 4 * π / 3 = π / 3 + π by ring, cos_add_pi, cos_pi_div_three]⟩
/-- Primer 4: 4π/3 ∉ [0, π], cos(4π/3) = −1/2 in arccos(cos(4π/3)) = arccos(−1/2) = 2π/3 (cos(2π/3) = −1/2, 2π/3 ∈ [0, π]).
trditev: MAT-SS-3/krozne-funkcije#primer4
besedilo: »$\frac{2\pi}{3}$. Velja $\cos\frac{2\pi}{3} = -\frac12$ in $\frac{2\pi}{3}$ leži v $[0, \pi]$. Torej je $\arccos\left(\cos\frac{4\pi}{3}\right) = \frac{2\pi}{3}$.« -/
theorem primer4 : π < 4 * π / 3 ∧ cos (4 * π / 3) = -(1 / 2) ∧ arccos (cos (4 * π / 3)) = arccos (-(1 / 2)) ∧
    arccos (-(1 / 2)) = 2 * π / 3 ∧ cos (2 * π / 3) = -(1 / 2) := by
  have hp := pi_pos
  have c : cos (4 * π / 3) = -(1 / 2) := by rw [show 4 * π / 3 = π / 3 + π by ring, cos_add_pi, cos_pi_div_three]
  refine ⟨by linarith, c, by rw [c], lastnosti_arccos.2.2.2.1, ?_⟩
  rw [show 2 * π / 3 = π - π / 3 by ring, cos_pi_sub, cos_pi_div_three]

/-! ## Pogoste napake -/
/-- Pogoste napake: arcsin(sin(5π/4)) = −π/4 (sin(5π/4) = −√2/2), ne 5π/4; arccos(−1/2) = π − π/3 = 2π/3, ne −π/3 (ta dela navajata
`napaka_vedno_x` in `napaka_lih`); čas z arcsin a v stopinjah je
180/π-krat čas z arcsin a v radianih, 180/π ≈ 57 (na celo število).
trditev: MAT-SS-3/krozne-funkcije#pogoste
besedilo: »Če $\arcsin$ izračunaš v stopinjah in rezultat vstaviš v izraz z $2\pi$, je čas napačen za faktor približno $57$.« -/
theorem pogoste : sin (5 * π / 4) = -(√2 / 2) ∧ arcsin (sin (5 * π / 4)) = -(π / 4) ∧
    arcsin (sin (5 * π / 4)) ≠ 5 * π / 4 ∧ arccos (-(1 / 2)) = π - π / 3 ∧ arccos (-(1 / 2)) ≠ -(π / 3) ∧
    |180 / π - 57| < 0.5 ∧ (∀ a f : ℝ, 0 < f → arcsin a * 180 / π / (2 * π * f) = 180 / π * (arcsin a / (2 * π * f))) := by
  have hp := pi_pos
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have s : sin (5 * π / 4) = -(√2 / 2) := by rw [show 5 * π / 4 = π / 4 + π by ring, sin_add_pi, sin_pi_div_four]
  have e : arcsin (sin (5 * π / 4)) = -(π / 4) := by rw [s, arcsin_neg, ← sin_pi_div_four, arcsin_sin (by linarith) (by linarith)]
  refine ⟨s, e, by rw [e]; intro h; linarith, by rw [lastnosti_arccos.2.2.2.1]; ring,
    by rw [lastnosti_arccos.2.2.2.1]; intro h; linarith, ?_, fun a f _ => by ring⟩
  have h1 : 57 < 180 / π := by rw [lt_div_iff₀ hp]; linarith
  have h2 : 180 / π < 57.5 := by rw [div_lt_iff₀ hp]; linarith
  rw [abs_lt]; constructor <;> linarith
example := pogoste.2.2.2.2.2.2 (1 / 2) 250 (by norm_num)
/-- Pogoste napake: arcsin je obratna funkcija sinusa z [−π/2, π/2], ne obratna vrednost: arcsin 0,5 = π/6, 1/sin(π/6) = 2, enakost arcsin x
= 1/sin x pa ne drži na primer pri x = 0,5 (1/sin 0,5 > 2 > π/6).
trditev: MAT-SS-3/krozne-funkcije#napaka-ulomek
besedilo: »Oznaka $^{-1}$ tu pomeni obratno funkcijo, ne potence. $\sin^{-1} 0{,}5$ je kot $\frac{\pi}{6}$, ulomek $\frac{1}{\sin x}$ pa je obratna vrednost sinusa, pri tem kotu $2$.« -/
theorem napaka_ulomek : (∀ x, x ∈ Icc (-(π / 2)) (π / 2) ↔ arcsin (sin x) = x) ∧ arcsin 0.5 = π / 6 ∧
    1 / sin (π / 6) = 2 ∧ arcsin 0.5 ≠ 1 / sin 0.5 := by
  refine ⟨fun x => (sestavljanje.2 x).symm, razlaga1.1, razlaga1.2.2.2.1, fun h => ?_⟩
  have h1 : sin 0.5 < 0.5 := sin_lt (by norm_num)
  have h2 : 0 < sin 0.5 := sin_pos_of_pos_of_lt_pi (by norm_num) (by linarith [pi_gt_three])
  have h3 : (2 : ℝ) < 1 / sin 0.5 := by rw [lt_div_iff₀ h2]; linarith
  rw [← h, razlaga1.1] at h3; linarith [pi_lt_four]
/-- Pogoste napake: arcsin vrača le kote z [−π/2, π/2], zato arcsin(sin x) ni vedno x: arcsin(sin(5π/4)) = −π/4 ≠ 5π/4.
trditev: MAT-SS-3/krozne-funkcije#napaka-vedno-x
besedilo: »Arkus sinus vrača le kote z $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$, zato je na primer $\arcsin\left(\sin\frac{5\pi}{4}\right) = -\frac{\pi}{4}$.« -/
theorem napaka_vedno_x : (∀ x, arcsin x ∈ Icc (-(π / 2)) (π / 2)) ∧ arcsin (sin (5 * π / 4)) = -(π / 4) ∧ ¬ ∀ x, arcsin (sin x) = x :=
  ⟨arcsin_mem_Icc, pogoste.2.1, fun h => pogoste.2.2.1 (h _)⟩
/-- Pogoste napake: arccos ni lih; −π/3 ni v [0, π] in ni arccos(−1/2), prava vrednost je π − π/3 = 2π/3.
trditev: MAT-SS-3/krozne-funkcije#napaka-lih
besedilo: »**»Arkus kosinus je lih.«** Kdor misli tako, dobi $\arccos\left(-\frac12\right) = -\frac{\pi}{3}$. Negativni koti niso v $[0, \pi]$. Prav je $\pi - \frac{\pi}{3} = \frac{2\pi}{3}$.« -/
theorem napaka_lih : (¬ ∀ x ∈ Icc (-1 : ℝ) 1, arccos (-x) = -arccos x) ∧ -arccos (1 / 2) = -(π / 3) ∧
    arccos (-(1 / 2)) ≠ -(π / 3) ∧ (∀ y < 0, y ∉ Icc 0 π) ∧ arccos (-(1 / 2)) = π - π / 3 ∧ π - π / 3 = 2 * π / 3 :=
  ⟨fun h => lastnosti_arccos.2.2.2.2.2.2.1 (h (1 / 2) (by norm_num)), by rw [lastnosti_arccos.2.2.2.2.1],
    pogoste.2.2.2.2.1, fun y hy h => absurd h.1 (not_le.2 hy), pogoste.2.2.2.1, by ring⟩
example := napaka_lih.2.2.2.1 (-(π / 3)) (by linarith [pi_pos])
/-- Pogoste napake: za a ∈ [−1, 1] je x₁ = arcsin a rešitev enačbe sin x = a, a ne edina (na primer x₁ + 2π); vse rešitve so x₁ + 2kπ in
druga družina π − x₁ + 2kπ.
trditev: MAT-SS-3/krozne-funkcije#napaka-vse-resitve
besedilo: »$\arcsin a$ je samo ena rešitev enačbe $\sin x = a$. Drugo družino dobiš iz $\pi - x_1$, nato prišteješ $2k\pi$.« -/
theorem napaka_vse_resitve (a : ℝ) (h0 : -1 ≤ a) (h1 : a ≤ 1) : sin (arcsin a) = a ∧
    (∃ x, x ≠ arcsin a ∧ sin x = a) ∧ sin (π - arcsin a) = a ∧
    {x | sin x = a} = {x | ∃ k : ℤ, x = arcsin a + 2 * k * π} ∪ {x | ∃ k : ℤ, x = π - arcsin a + 2 * k * π} := by
  have e := sin_arcsin h0 h1
  refine ⟨e, ⟨arcsin a + 2 * π, by intro h; linarith [pi_pos], by rw [sin_add_two_pi, e]⟩, by rw [sin_pi_sub, e], ?_⟩
  ext x; exact (resitve_sin a x h0 h1).trans exists_or
example := napaka_vse_resitve (1 / 2) (by norm_num) (by norm_num)

/-! ## Povzetek in Ponovitev -/
/-- Povzetek: grafi arcsin, arccos in arctan so zrcalne slike sinusa na [−π/2, π/2], kosinusa na [0, π] in tangensa na (−π/2, π/2) čez
premico y = x.
trditev: MAT-SS-3/krozne-funkcije#povzetek-graf
besedilo: »Graf je zrcalna slika zoženega dela kotne funkcije čez $y = x$.« -/
theorem povzetek_graf : graf arcsin (Icc (-1) 1) = zrcali '' graf sin (Icc (-(π / 2)) (π / 2)) ∧
    graf arccos (Icc (-1) 1) = zrcali '' graf cos (Icc 0 π) ∧ graf arctan univ = zrcali '' graf tan (Ioo (-(π / 2)) (π / 2)) := by
  refine ⟨zrcalna_slika, ?_, ?_⟩ <;> ext ⟨x, y⟩ <;>
    simp only [graf, zrcali, mem_image, Prod.mk.injEq, exists_exists_and_eq_and]
  · constructor
    · rintro ⟨u, hu, rfl, rfl⟩; exact ⟨arccos u, ⟨arccos_nonneg u, arccos_le_pi u⟩, cos_arccos hu.1 hu.2, rfl⟩
    · rintro ⟨v, hv, rfl, rfl⟩; exact ⟨cos v, ⟨neg_one_le_cos v, cos_le_one v⟩, rfl, arccos_cos hv.1 hv.2⟩
  · constructor
    · rintro ⟨u, -, rfl, rfl⟩; exact ⟨arctan u, arctan_mem_Ioo u, tan_arctan u, rfl⟩
    · rintro ⟨v, hv, rfl, rfl⟩; exact ⟨tan v, mem_univ _, rfl, arctan_tan hv.1 hv.2⟩
/-- Povzetek: vodoravni asimptoti arkus tangensa sta natanko y = π/2 in y = −π/2.
trditev: MAT-SS-3/krozne-funkcije#povzetek-asimptoti
besedilo: »$\arctan$ ima vodoravni asimptoti $y = \pm\frac{\pi}{2}$.« -/
theorem povzetek_asimptoti : {c | VodAs univ arctan c} = {π / 2, -(π / 2)} := Set.ext arctan_as
/-- Povzetek: arccos(−x) = π − arccos x (za −1 ≤ x ≤ 1).
trditev: MAT-SS-3/krozne-funkcije#povzetek-arccos-minus
besedilo: »$$\arccos(-x) = \pi - \arccos x$$« -/
theorem povzetek_arccos_minus : EqOn (fun x => arccos (-x)) (fun x => π - arccos x) (Icc (-1) 1) := lastnosti_arccos.2.2.2.2.2.2.2
/-- Povzetek: sin(arcsin x) = x za vse x ∈ [−1, 1]; za drug x noben kot nima sinusa x.
trditev: MAT-SS-3/krozne-funkcije#povzetek-sin-arcsin
besedilo: »$\sin(\arcsin x) = x$ za vse $x \in [-1, 1]$.« -/
theorem povzetek_sin_arcsin : EqOn (fun x => sin (arcsin x)) id (Icc (-1) 1) ∧ range sin = Icc (-1) 1 := ⟨sestavljanje.1, range_sin⟩
/-- Povzetek: množica vseh x, za katere je arcsin(sin x) = x, je [−π/2, π/2].
trditev: MAT-SS-3/krozne-funkcije#povzetek-arcsin-sin
besedilo: »$\arcsin(\sin x) = x$ samo za $x \in \left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$.« -/
theorem povzetek_arcsin_sin : {x | arcsin (sin x) = x} = Icc (-(π / 2)) (π / 2) := Set.ext sestavljanje.2
/-- Ponovitev: arcsin ima D = [−1, 1] (enačba sin y = u je na [−π/2, π/2] rešljiva natanko tam) in Z = [−π/2, π/2].
trditev: MAT-SS-3/krozne-funkcije#ponovitev-arcsin
besedilo: »$\arcsin$: $D = [-1, 1]$, $Z = \left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$ (na pamet)« -/
theorem ponovitev_arcsin : {u : ℝ | ∃ y ∈ Icc (-(π / 2)) (π / 2), sin y = u} = Icc (-1) 1 ∧
    arcsin '' Icc (-1) 1 = Icc (-(π / 2)) (π / 2) := dz_arcsin
/-- Ponovitev: arccos ima D = [−1, 1] (enačba cos y = u je na [0, π] rešljiva natanko tam) in Z = [0, π].
trditev: MAT-SS-3/krozne-funkcije#ponovitev-arccos
besedilo: »$\arccos$: $D = [-1, 1]$, $Z = [0, \pi]$ (na pamet)« -/
theorem ponovitev_arccos : {u : ℝ | ∃ y ∈ Icc 0 π, cos y = u} = Icc (-1) 1 ∧ arccos '' Icc (-1) 1 = Icc 0 π := dz_arccos
/-- Ponovitev: arctan ima D = ℝ (enačba tan y = u je na (−π/2, π/2) vedno rešljiva) in Z = (−π/2, π/2).
trditev: MAT-SS-3/krozne-funkcije#ponovitev-arctan
besedilo: »$\arctan$: $D = \mathbb{R}$, $Z = \left(-\frac{\pi}{2}, \frac{\pi}{2}\right)$ (na pamet)« -/
theorem ponovitev_arctan : {u : ℝ | ∃ y ∈ Ioo (-(π / 2)) (π / 2), tan y = u} = univ ∧ arctan '' univ = Ioo (-(π / 2)) (π / 2) := dz_arctan
/-- Ponovitev: arccos(−x) = π − arccos x za x ∈ [−1, 1], zato je vsota arccos x + arccos(−x) vedno π.
trditev: MAT-SS-3/krozne-funkcije#ponovitev-arccos-minus
besedilo: »$\arccos(-x) = \pi - \arccos x$ (na pamet)« -/
theorem ponovitev_arccos_minus (x : ℝ) (h0 : -1 ≤ x) (h1 : x ≤ 1) : arccos (-x) = π - arccos x ∧ arccos x + arccos (-x) = π := by
  have := ustno2 x h0 h1
  exact ⟨this, by rw [this]; ring⟩
example := ponovitev_arccos_minus (1 / 2) (by norm_num) (by norm_num)
/-- Ponovitev, Postopek 1: arcsin(u(x)) in arccos(u(x)) obstajata natanko za tiste x, za katere je −1 ≤ u(x) ≤ 1.
trditev: MAT-SS-3/krozne-funkcije#ponovitev-postopek
besedilo: »Za argument $u$ zahtevaj $-1 \le u \le 1$ in dobiš $D_f$.« -/
theorem ponovitev_postopek (u : ℝ → ℝ) : {x | ∃ y ∈ Icc (-(π / 2)) (π / 2), sin y = u x} = {x | -1 ≤ u x ∧ u x ≤ 1} ∧
    {x | ∃ y ∈ Icc 0 π, cos y = u x} = {x | -1 ≤ u x ∧ u x ≤ 1} :=
  ⟨Set.ext fun x => Set.ext_iff.1 dz_arcsin.1 (u x), Set.ext fun x => Set.ext_iff.1 dz_arccos.1 (u x)⟩
/-- Ponovitev: arccos(−1/2) = 2π/3, ne −π/3.
trditev: MAT-SS-3/krozne-funkcije#ponovitev-ne-lih
besedilo: »$\arccos\left(-\frac12\right) = \frac{2\pi}{3}$, ne $-\frac{\pi}{3}$.« -/
theorem ponovitev_ne_lih : arccos (-(1 / 2)) = 2 * π / 3 ∧ arccos (-(1 / 2)) ≠ -(π / 3) := ⟨lastnosti_arccos.2.2.2.1, pogoste.2.2.2.2.1⟩
/-- Ponovitev: za a ∈ [−1, 1] in x₁ = arcsin a je sin x = a natanko za x = x₁ + 2kπ ali x = π − x₁ + 2kπ; x₁ ni edina rešitev.
trditev: MAT-SS-3/krozne-funkcije#ponovitev-ena-resitev
besedilo: »$\arcsin a$ je le ena rešitev $\sin x = a$; dodaj $\pi - x_1$ in $2k\pi$.« -/
theorem ponovitev_ena_resitev (a x₁ : ℝ) (h0 : -1 ≤ a) (h1 : a ≤ 1) (hx : x₁ = arcsin a) :
    (∀ x, sin x = a ↔ ∃ k : ℤ, x = x₁ + 2 * k * π ∨ x = π - x₁ + 2 * k * π) ∧ ∃ x, x ≠ x₁ ∧ sin x = a := by
  subst hx; exact ⟨fun x => resitve_sin a x h0 h1, (napaka_vse_resitve a h0 h1).2.1⟩
example := ponovitev_ena_resitev (1 / 2) (π / 6) (by norm_num) (by norm_num) arcsin_pol.symm

/-! ## Za maturo -/
/-- Naloga 1 (f(x) = 2 arccos(x/2) − π): a) −1 ≤ x/2 ≤ 1 ⇔ −2 ≤ x ≤ 2, za x ∈ [−2, 2] je f(x) ∈ [−π, π] in f doseže vsako vrednost z [−π,
π]; b) f(x) = 0 ⇔ x = 0 in f(x) = π/3 ⇔ x = −1 (za vsak realni x; arccos(x/2) = π/2 oz. 2π/3, x/2 = cos(π/2) = 0 oz. cos(2π/3) = −1/2);
c) f pada na [−2, 2], f(−2) = π, f(2) = −π, f(−1) = π/3, f(0) = 0.
trditev: MAT-SS-3/krozne-funkcije#matura1
besedilo: »Odgovor: a) $D_f = [-2, 2]$, $Z_f = [-\pi, \pi]$; b) ničla je $x = 0$, enačba $f(x) = \frac{\pi}{3}$ ima rešitev $x = -1$; c) graf pada od $(-2, \pi)$ do $(2, -\pi)$.« -/
theorem matura1 : (∀ x : ℝ, (-1 ≤ x / 2 ∧ x / 2 ≤ 1) ↔ (-2 ≤ x ∧ x ≤ 2)) ∧ (∀ x ∈ Icc (-2 : ℝ) 2, 2 * arccos (x / 2) - π ∈ Icc (-π) π) ∧
    (∀ y ∈ Icc (-π) π, ∃ x ∈ Icc (-2 : ℝ) 2, 2 * arccos (x / 2) - π = y) ∧ (∀ x : ℝ, 2 * arccos (x / 2) - π = 0 ↔ x = 0) ∧
    (∀ x : ℝ, 2 * arccos (x / 2) - π = π / 3 ↔ x = -1) ∧ StrictAntiOn (fun x => 2 * arccos (x / 2) - π) (Icc (-2) 2) ∧
    2 * arccos (-2 / 2) - π = π ∧ 2 * arccos (2 / 2) - π = -π ∧ 2 * arccos (-1 / 2) - π = π / 3 ∧ 2 * arccos (0 / 2) - π = 0 := by
  have hp := pi_pos
  have c23 : arccos (-1 / 2) = 2 * π / 3 := by rw [neg_div, lastnosti_arccos.2.2.2.1]
  refine ⟨fun x => ⟨fun h => ⟨by linarith, by linarith⟩, fun h => ⟨by linarith, by linarith⟩⟩,
    fun x _ => ⟨by linarith [arccos_nonneg (x / 2)], by linarith [arccos_le_pi (x / 2)]⟩,
    fun y hy => ⟨2 * cos ((y + π) / 2), ⟨by linarith [neg_one_le_cos ((y + π) / 2)],
      by linarith [cos_le_one ((y + π) / 2)]⟩, ?_⟩,
    fun x => ⟨fun h => ?_, fun h => by rw [h]; simp; ring⟩,
    fun x => ⟨fun h => ?_, fun h => by rw [h, c23]; ring⟩, ?_,
    by rw [show (-2 / 2 : ℝ) = -1 by norm_num, arccos_neg_one]; ring,
    by rw [show (2 / 2 : ℝ) = 1 by norm_num, arccos_one]; ring, by rw [c23]; ring,
    by rw [zero_div, arccos_zero]; ring⟩
  · rw [mul_div_cancel_left₀ _ (two_ne_zero), arccos_cos (by linarith [hy.1]) (by linarith [hy.2])]; ring
  · have := iz_arccos (show arccos (x / 2) = π / 2 by linarith) (by positivity) (by linarith)
    rw [cos_pi_div_two] at this; linarith
  · have := iz_arccos (show arccos (x / 2) = 2 * π / 3 by linarith) (by positivity) (by linarith)
    rw [show 2 * π / 3 = π - π / 3 by ring, cos_pi_sub, cos_pi_div_three] at this; linarith
  · intro a ha b hb hab
    have := strictAntiOn_arccos (a := a / 2) (b := b / 2) ⟨by linarith [ha.1], by linarith [ha.2]⟩
      ⟨by linarith [hb.1], by linarith [hb.2]⟩ (by linarith)
    simp only; linarith
example := And.intro (matura1.2.1 0 (by norm_num)) (matura1.2.2.1 0 ⟨by linarith [pi_pos], pi_pos.le⟩)
/-- Naloga 1 a): arccos u obstaja za u ∈ [−1, 1]; −1 ≤ x/2 ≤ 1 natanko za −2 ≤ x ≤ 2, torej D_f = [−2, 2].
trditev: MAT-SS-3/krozne-funkcije#matura1-k1
besedilo: »a) Arkus kosinus je definiran za argumente od $-1$ do $1$: iz $-1 \le \frac{x}{2} \le 1$ sledi $-2 \le x \le 2$, torej $D_f = [-2, 2]$.« -/
theorem matura1_k1 : {u : ℝ | ∃ y ∈ Icc 0 π, cos y = u} = Icc (-1) 1 ∧ (∀ x : ℝ, (-1 ≤ x / 2 ∧ x / 2 ≤ 1) ↔ (-2 ≤ x ∧ x ≤ 2)) ∧
    {x : ℝ | ∃ y ∈ Icc 0 π, cos y = x / 2} = Icc (-2) 2 :=
  ⟨dz_arccos.1, matura1.1, Set.ext fun x => (Set.ext_iff.1 dz_arccos.1 (x / 2)).trans (matura1.1 x)⟩
/-- Naloga 1 a): 0 ≤ arccos(x/2) ≤ π, 0 ≤ 2 arccos(x/2) ≤ 2π, −π ≤ f(x) ≤ π in vsaka vrednost z [−π, π] je dosežena: Z_f = [−π, π].
trditev: MAT-SS-3/krozne-funkcije#matura1-k2
besedilo: »a) Velja $0 \le \arccos\frac{x}{2} \le \pi$, zato je $0 \le 2\arccos\frac{x}{2} \le 2\pi$ in $-\pi \le f(x) \le \pi$. Torej $Z_f = [-\pi, \pi]$.« -/
theorem matura1_k2 : (∀ x : ℝ, (0 ≤ arccos (x / 2) ∧ arccos (x / 2) ≤ π) ∧ (0 ≤ 2 * arccos (x / 2) ∧ 2 * arccos (x / 2) ≤ 2 * π) ∧
      -π ≤ 2 * arccos (x / 2) - π ∧ 2 * arccos (x / 2) - π ≤ π) ∧ (fun x => 2 * arccos (x / 2) - π) '' Icc (-2) 2 = Icc (-π) π := by
  refine ⟨fun x => ?_, ?_⟩
  · have h0 := arccos_nonneg (x / 2); have h1 := arccos_le_pi (x / 2)
    exact ⟨⟨h0, h1⟩, ⟨by linarith, by linarith⟩, by linarith, by linarith⟩
  · ext y; constructor
    · rintro ⟨x, hx, rfl⟩; exact matura1.2.1 x hx
    · intro h; exact matura1.2.2.1 y h
/-- Naloga 1 b): f(x) = 0 ⇔ arccos(x/2) = π/2 ⇔ x/2 = cos(π/2) = 0; ničla je x = 0.
trditev: MAT-SS-3/krozne-funkcije#matura1-k3
besedilo: »b) Iz $f(x) = 0$ sledi $\arccos\frac{x}{2} = \frac{\pi}{2}$, zato je $\frac{x}{2} = \cos\frac{\pi}{2} = 0$. Ničla je $x = 0$.« -/
theorem matura1_k3 (x : ℝ) : (2 * arccos (x / 2) - π = 0 ↔ arccos (x / 2) = π / 2) ∧
    (arccos (x / 2) = π / 2 ↔ x / 2 = cos (π / 2)) ∧ cos (π / 2) = 0 ∧ (2 * arccos (x / 2) - π = 0 ↔ x = 0) :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, arccos_iff (by positivity) (by linarith [pi_pos]), cos_pi_div_two,
    matura1.2.2.2.1 x⟩
/-- Naloga 1 b): f(x) = π/3 ⇔ 2 arccos(x/2) = 4π/3 ⇔ arccos(x/2) = 2π/3 (2π/3 ∈ [0, π]) ⇔ x/2 = cos(2π/3) = −1/2 ⇔ x = −1.
trditev: MAT-SS-3/krozne-funkcije#matura1-k4
besedilo: »b) Iz $f(x) = \frac{\pi}{3}$ sledi $2\arccos\frac{x}{2} = \frac{4\pi}{3}$ in $\arccos\frac{x}{2} = \frac{2\pi}{3}$. Kot $\frac{2\pi}{3}$ leži v $[0, \pi]$, zato je $\frac{x}{2} = \cos\frac{2\pi}{3} = -\frac12$ in $x = -1$.« -/
theorem matura1_k4 (x : ℝ) : (2 * arccos (x / 2) - π = π / 3 ↔ 2 * arccos (x / 2) = 4 * π / 3) ∧
    (2 * arccos (x / 2) = 4 * π / 3 ↔ arccos (x / 2) = 2 * π / 3) ∧ 2 * π / 3 ∈ Icc 0 π ∧
    (arccos (x / 2) = 2 * π / 3 ↔ x / 2 = cos (2 * π / 3)) ∧ cos (2 * π / 3) = -(1 / 2) ∧ (2 * arccos (x / 2) - π = π / 3 ↔ x = -1) := by
  have hp := pi_pos
  exact ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨by positivity, by linarith⟩, arccos_iff (by positivity) (by linarith), primer4.2.2.2.2, matura1.2.2.2.2.1 x⟩
/-- Naloga 1 c): arccos pada; k·g(x) − c pri k > 0 potek ohrani, zato f pada na [−2, 2]; f(−2) = 2 arccos(−1) − π = π, f(2) = 2 arccos 1 − π
= −π.
trditev: MAT-SS-3/krozne-funkcije#matura1-k5
besedilo: »c) Arkus kosinus pada; raztezek s pozitivnim faktorjem $2$ in premik za $\pi$ navzdol potek ohranita, zato tudi $f$ pada. Krajišči grafa sta $f(-2) = 2\arccos(-1) - \pi = \pi$ in $f(2) = 2\arccos 1 - \pi = -\pi$.« -/
theorem matura1_k5 : StrictAntiOn arccos (Icc (-1) 1) ∧
    (∀ (g : ℝ → ℝ) (D : Set ℝ), StrictAntiOn g D → StrictAntiOn (fun x => 2 * g x - π) D) ∧
    StrictAntiOn (fun x => 2 * arccos (x / 2) - π) (Icc (-2) 2) ∧ 2 * arccos (-2 / 2) - π = 2 * arccos (-1) - π ∧ 2 * arccos (-1) - π = π ∧
    2 * arccos (2 / 2) - π = 2 * arccos 1 - π ∧ 2 * arccos 1 - π = -π := by
  refine ⟨strictAntiOn_arccos, fun g D h a ha b hb hab => ?_, matura1.2.2.2.2.2.1, by norm_num,
    by rw [arccos_neg_one]; ring, by norm_num, by rw [arccos_one]; ring⟩
  have := h ha hb hab; simp only; linarith
example := matura1_k5.2.1 arccos (Icc (-1) 1) strictAntiOn_arccos
/-- Pomožna trditev: za θ ∈ [0, 2π] in A ∈ [0, π] je cos θ ≤ cos A natanko za A ≤ θ ≤ 2π − A.
pomozno -/
theorem cos_le_iff {θ A : ℝ} (h0 : 0 ≤ θ) (h1 : θ ≤ 2 * π) (hA0 : 0 ≤ A) (hA1 : A ≤ π) : cos θ ≤ cos A ↔ A ≤ θ ∧ θ ≤ 2 * π - A := by
  rcases le_total θ π with hθ | hθ
  · constructor
    · intro h
      refine ⟨?_, by linarith⟩
      by_contra hc; push Not at hc
      have := strictAntiOn_cos ⟨h0, hθ⟩ ⟨hA0, hA1⟩ hc
      linarith
    · rintro ⟨h, -⟩; exact cos_le_cos_of_nonneg_of_le_pi hA0 hθ h
  · have e : cos θ = cos (2 * π - θ) := by rw [cos_two_pi_sub]
    rw [e]
    constructor
    · intro h
      refine ⟨by linarith, ?_⟩
      by_contra hc; push Not at hc
      have := strictAntiOn_cos ⟨by linarith, by linarith⟩ ⟨hA0, hA1⟩ (show 2 * π - θ < A by linarith)
      linarith
    · rintro ⟨-, h⟩; exact cos_le_cos_of_nonneg_of_le_pi hA0 (by linarith) (by linarith)
/-- Za θ ∈ [0, 2π] in A ∈ [0, π] je cos θ = cos A natanko za θ = A ali θ = 2π − A, cos θ < cos A pa za A < θ < 2π − A.
pomozno -/
theorem cos_eq_lt_iff {θ A : ℝ} (h0 : 0 ≤ θ) (h1 : θ ≤ 2 * π) (hA0 : 0 ≤ A) (hA1 : A ≤ π) :
    (cos θ = cos A ↔ θ = A ∨ θ = 2 * π - A) ∧ (cos θ < cos A ↔ A < θ ∧ θ < 2 * π - A) := by
  have e : cos θ = cos A ↔ θ = A ∨ θ = 2 * π - A := by
    constructor
    · intro h
      rcases le_total θ π with hθ | hθ
      · exact Or.inl (injOn_cos ⟨h0, hθ⟩ ⟨hA0, hA1⟩ h)
      · have := injOn_cos (x₁ := 2 * π - θ) ⟨by linarith, by linarith⟩ ⟨hA0, hA1⟩ (by rw [cos_two_pi_sub, h])
        exact Or.inr (by linarith)
    · rintro (rfl | rfl)
      · rfl
      · rw [cos_two_pi_sub]
  refine ⟨e, ?_⟩
  rw [lt_iff_le_and_ne, cos_le_iff h0 h1 hA0 hA1, Ne, e]
  push Not
  constructor
  · rintro ⟨⟨a, b⟩, c, d⟩; exact ⟨lt_of_le_of_ne a (Ne.symm c), lt_of_le_of_ne b d⟩
  · rintro ⟨a, b⟩; exact ⟨⟨a.le, b.le⟩, a.ne', b.ne⟩
/-- Pomožna trditev: arccos(−0,4) = π/2 + arcsin 0,4 in 1,982305 < arccos(−0,4) < 1,982315 (≈ 1,98231).
pomozno -/
theorem arccos04 : arccos (-0.4) = π / 2 + arcsin 0.4 ∧ (1.982305 : ℝ) < arccos (-0.4) ∧ arccos (-0.4) < 1.982315 := by
  have e : arccos (-0.4) = π / 2 + arcsin 0.4 := by rw [arccos_neg, arccos_eq_pi_div_two_sub_arcsin]; ring
  have p1 := pi_gt_d20; have p2 := pi_lt_d20
  have a := arcsin04
  exact ⟨e, by rw [e]; linarith, by rw [e]; linarith⟩
/-- Naloga 2: višina uteži nad mizo (v mm) t milisekund po začetku merjenja, h(t) = 30 − 25 cos(πt/300). -/
noncomputable def visina (t : ℝ) : ℝ := 30 - 25 * cos (π * t / 300)
/-- Naloga 2: ob t = 0 je utež v najnižji legi (5 mm nad mizo).
trditev: MAT-SS-3/krozne-funkcije#matura2-najnizja
besedilo: »Ob $t = 0$ je utež v najnižji legi.« -/
theorem matura2_najnizja : visina 0 = 5 ∧ ∀ t, visina 0 ≤ visina t := by
  have h : visina 0 = 5 := by simp only [visina, mul_zero, zero_div, cos_zero]; norm_num
  refine ⟨h, fun t => ?_⟩
  rw [h, visina]; linarith [cos_le_one (π * t / 300)]
/-- Naloga 2 (h(t) = 30 − 25 cos(πt/300) mm): a) ob t = 0 je utež v najnižji legi (h(0) = 5 ≤ h(t)), h(100) = 30 − 25·cos(π/3) = 30 − 12,5 =
17,5 mm, h(t + 600) = h(t) in 2π/(π/300) = 600 ms; najvišja lega h(300) = 55 mm.
trditev: MAT-SS-3/krozne-funkcije#matura2a
besedilo: »a) $h(100) = 30 - 25\cos\frac{\pi}{3} = 30 - 12{,}5 = 17{,}5$, utež je $17{,}5\,\text{mm}$ nad mizo. 2. a) Perioda funkcije je $\dfrac{2\pi}{\pi/300} = 600$, en nihaj traja $600\,\text{ms}$ ($0{,}6\,\text{s}$).« -/
theorem matura2a : (30 - 25 * cos (π * 0 / 300) = 5) ∧ (∀ t : ℝ, 5 ≤ 30 - 25 * cos (π * t / 300)) ∧
    30 - 25 * cos (π * 100 / 300) = 30 - 25 * (1 / 2) ∧ (30 : ℝ) - 25 * (1 / 2) = 30 - 12.5 ∧ (30 : ℝ) - 12.5 = 17.5 ∧
    (∀ t : ℝ, 30 - 25 * cos (π * (t + 600) / 300) = 30 - 25 * cos (π * t / 300)) ∧
    2 * π / (π / 300) = 600 ∧ 30 - 25 * cos (π * 300 / 300) = 55 ∧ (∀ t : ℝ, 30 - 25 * cos (π * t / 300) ≤ 55) := by
  have hp := pi_pos
  refine ⟨by simp; norm_num, fun t => by linarith [cos_le_one (π * t / 300)],
    by rw [show π * 100 / 300 = π / 3 by ring, cos_pi_div_three], by norm_num, by norm_num, fun t => ?_,
    by field_simp; ring, by rw [show π * 300 / 300 = π by ring, cos_pi]; norm_num,
    fun t => by linarith [neg_one_le_cos (π * t / 300)]⟩
  rw [show π * (t + 600) / 300 = π * t / 300 + (1 : ℤ) * (2 * π) by push_cast; ring,
    cos_add_int_mul_two_pi]
/-- Naloga 2 c): v prvi polovici nihaja (0 ≤ t ≤ 300) se utež dviga: višina strogo narašča.
trditev: MAT-SS-3/krozne-funkcije#matura2-dviga
besedilo: »V prvi polovici nihaja ($0 \le t \le 300$) se utež dviga.« -/
theorem matura2_dviga : StrictMonoOn visina (Icc 0 300) := by
  intro a ha b hb hab
  have hp := pi_pos
  have := strictAntiOn_cos (a := π * a / 300) (b := π * b / 300)
    ⟨by have := ha.1; positivity, by nlinarith [ha.2]⟩ ⟨by have := hb.1; positivity, by nlinarith [hb.2]⟩ (by nlinarith)
  simp only [visina]; linarith
/-- Naloga 2 a): h(100) = 30 − 25 cos(π/3) = 30 − 12,5 = 17,5 mm.
trditev: MAT-SS-3/krozne-funkcije#matura2-k1
besedilo: »a) $h(100) = 30 - 25\cos\frac{\pi}{3} = 30 - 12{,}5 = 17{,}5$, utež je $17{,}5\,\text{mm}$ nad mizo.« -/
theorem matura2_k1 : visina 100 = 30 - 25 * cos (π / 3) ∧ 30 - 25 * cos (π / 3) = 30 - 12.5 ∧ (30 - 12.5 : ℝ) = 17.5 := by
  refine ⟨by rw [visina, show π * 100 / 300 = π / 3 by ring], by rw [cos_pi_div_three]; norm_num, by norm_num⟩
/-- Naloga 2 a): 2π/(π/300) = 600; 600 ms (0,6 s) je najmanjša pozitivna perioda višine, torej trajanje enega nihaja.
trditev: MAT-SS-3/krozne-funkcije#matura2-k2
besedilo: »a) Perioda funkcije je $\dfrac{2\pi}{\pi/300} = 600$, en nihaj traja $600\,\text{ms}$ ($0{,}6\,\text{s}$).« -/
theorem matura2_k2 : 2 * π / (π / 300) = 600 ∧ IsLeast {T : ℝ | 0 < T ∧ Function.Periodic visina T} 600 ∧ (600 / 1000 : ℝ) = 0.6 := by
  have hp := pi_pos
  refine ⟨by field_simp; norm_num, ⟨⟨by norm_num, matura2a.2.2.2.2.2.1⟩, fun T ⟨h0, h⟩ => ?_⟩, by norm_num⟩
  have h1 := h 0
  simp only [visina, zero_add, mul_zero, zero_div, cos_zero] at h1
  obtain ⟨n, hn⟩ := (cos_eq_one_iff _).1 (by linarith : cos (π * T / 300) = 1)
  have h2 : (n : ℝ) * 600 = T := by
    have : π * (n * 600) = π * T := by linarith
    exact mul_left_cancel₀ hp.ne' this
  have h3 : 0 < n := by
    have : (0 : ℝ) < n := by linarith
    exact_mod_cast this
  have h4 : (1 : ℝ) ≤ n := by exact_mod_cast h3
  linarith
/-- Naloga 2 b): 30 − 25 cos(πt/300) = 40 natanko tedaj, ko je cos(πt/300) = −10/25 = −0,4.
trditev: MAT-SS-3/krozne-funkcije#matura2-k3
besedilo: »b) Iz $30 - 25\cos\frac{\pi t}{300} = 40$ sledi $\cos\frac{\pi t}{300} = -\frac{10}{25} = -0{,}4$.« -/
theorem matura2_k3 (t : ℝ) : (30 - 25 * cos (π * t / 300) = 40 ↔ cos (π * t / 300) = -(10 / 25)) ∧
    -(10 / 25 : ℝ) = -0.4 := ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num⟩
/-- Naloga 2 b): h(t) = 40 ⇔ cos(πt/300) = −10/25 = −0,4; t₁ = 300·arccos(−0,4)/π ≈ 189,297 ms in t₂ = 600 − t₁ ≈ 410,703 ms sta rešitvi, v
nihaju (t ∈ [0, 600]) je utež vsaj 40 mm visoko natanko za t₁ ≤ t ≤ t₂, in to traja t₂ − t₁ = 600 − 2t₁ ≈ 221,406 ms ≈ 221 ms.
trditev: MAT-SS-3/krozne-funkcije#matura2b
besedilo: »b) Senzor zaznava utež $t_2 - t_1 = 600 - 2t_1 \approx 221{,}406\,\text{ms} \approx 221\,\text{ms}$.« -/
theorem matura2b : (∀ t : ℝ, 30 - 25 * cos (π * t / 300) = 40 ↔ cos (π * t / 300) = -10 / 25) ∧ (-10 / 25 : ℝ) = -0.4 ∧
    30 - 25 * cos (π * (300 * arccos (-0.4) / π) / 300) = 40 ∧ 30 - 25 * cos (π * (600 - 300 * arccos (-0.4) / π) / 300) = 40 ∧
    (∀ t ∈ Icc (0 : ℝ) 600, 40 ≤ 30 - 25 * cos (π * t / 300) ↔ 300 * arccos (-0.4) / π ≤ t ∧ t ≤ 600 - 300 * arccos (-0.4) / π) ∧
    (189.2965 : ℝ) < 300 * arccos (-0.4) / π ∧ 300 * arccos (-0.4) / π < 189.2975 ∧
    (189.25 : ℝ) < 300 * arccos (-0.4) / π ∧ 300 * arccos (-0.4) / π < 189.35 ∧
    (410.7025 : ℝ) < 600 - 300 * arccos (-0.4) / π ∧ 600 - 300 * arccos (-0.4) / π < 410.7035 ∧
    (600 - 300 * arccos (-0.4) / π) - 300 * arccos (-0.4) / π = 600 - 600 * arccos (-0.4) / π ∧
    (221.4055 : ℝ) < 600 - 600 * arccos (-0.4) / π ∧ 600 - 600 * arccos (-0.4) / π < 221.4065 ∧
    (220.5 : ℝ) < 600 - 600 * arccos (-0.4) / π ∧ 600 - 600 * arccos (-0.4) / π < 221.5 := by
  have hp := pi_pos
  have p1 := pi_gt_d20; have p2 := pi_lt_d20
  obtain ⟨e, -, -⟩ := arccos04
  have a := arcsin04
  have hA0 := arccos_nonneg (-0.4 : ℝ)
  have hA1 := arccos_le_pi (-0.4 : ℝ)
  have cA : cos (arccos (-0.4 : ℝ)) = -0.4 := cos_arccos (by norm_num) (by norm_num)
  -- t₁ = 150 + 300·arcsin 0,4/π
  have t1 : 300 * arccos (-0.4) / π = 150 + 300 * arcsin 0.4 / π := by rw [e]; field_simp; ring
  have b1 : (39.2965 : ℝ) < 300 * arcsin 0.4 / π := by rw [lt_div_iff₀ hp]; nlinarith
  have b2 : 300 * arcsin 0.4 / π < (39.2975 : ℝ) := by rw [div_lt_iff₀ hp]; nlinarith
  have b3 : (78.5935 : ℝ) < 600 * arcsin 0.4 / π := by rw [lt_div_iff₀ hp]; nlinarith
  have b4 : 600 * arcsin 0.4 / π < (78.5945 : ℝ) := by rw [div_lt_iff₀ hp]; nlinarith
  have t2 : 600 * arccos (-0.4) / π = 300 + 600 * arcsin 0.4 / π := by rw [e]; field_simp; ring
  refine ⟨fun t => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, ?_, ?_, ?_,
    by rw [t1]; linarith, by rw [t1]; linarith, by rw [t1]; linarith, by rw [t1]; linarith,
    by rw [t1]; linarith, by rw [t1]; linarith, by ring, by rw [t2]; linarith, by rw [t2]; linarith,
    by rw [t2]; linarith, by rw [t2]; linarith⟩
  · rw [show π * (300 * arccos (-0.4) / π) / 300 = arccos (-0.4) by field_simp, cA]; norm_num
  · rw [show π * (600 - 300 * arccos (-0.4) / π) / 300 = 2 * π - arccos (-0.4) by field_simp; ring,
      cos_two_pi_sub, cA]; norm_num
  · intro t ht
    have hθ0 : 0 ≤ π * t / 300 := by have := ht.1; positivity
    have hθ1 : π * t / 300 ≤ 2 * π := by nlinarith [ht.2]
    have k := cos_le_iff hθ0 hθ1 hA0 hA1
    rw [cA] at k
    have i1 : arccos (-0.4) ≤ π * t / 300 ↔ 300 * arccos (-0.4) / π ≤ t := by
      rw [div_le_iff₀ hp, le_div_iff₀ (by norm_num : (0:ℝ) < 300)]; constructor <;> intro h <;> linarith
    have i2 : π * t / 300 ≤ 2 * π - arccos (-0.4) ↔ t ≤ 600 - 300 * arccos (-0.4) / π := by
      rw [show 600 - 300 * arccos (-0.4) / π = (600 * π - 300 * arccos (-0.4)) / π by field_simp,
        le_div_iff₀ hp, div_le_iff₀ (by norm_num : (0:ℝ) < 300)]
      constructor <;> intro h <;> linarith
    rw [← i1, ← i2, ← k]
    constructor <;> intro h <;> linarith
example := matura2b.2.2.2.2.1 300 (by norm_num)
/-- Naloga 2 b): prvi čas t₁ s πt₁/300 = arccos(−0,4) ≈ 1,98231 je t₁ = 300·arccos(−0,4)/π; 300·1,98231/π ≈ 189,297 ms.
trditev: MAT-SS-3/krozne-funkcije#matura2-k4
besedilo: »b) Arkus kosinus da prvo rešitev: $\frac{\pi t_1}{300} = \arccos(-0{,}4) \approx 1{,}98231$, torej $t_1 = \frac{300 \cdot 1{,}98231}{\pi} \approx 189{,}297\,\text{ms}$.« -/
theorem matura2_k4 (t₁ : ℝ) (h : π * t₁ / 300 = arccos (-0.4)) : visina t₁ = 40 ∧
    |arccos (-0.4) - 1.98231| < 0.000005 ∧ t₁ = 300 * arccos (-0.4) / π ∧ |t₁ - 189.297| < 0.0005 ∧
    |300 * 1.98231 / π - 189.297| < 0.0005 := by
  have hp := pi_pos; have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have e : t₁ = 300 * arccos (-0.4) / π := by rw [← h]; field_simp
  refine ⟨by rw [visina, h, cos_arccos (by norm_num) (by norm_num)]; norm_num, ?_, e, ?_, ?_⟩
  · have := arccos04.2; rw [abs_lt]; constructor <;> linarith
  · rw [e, abs_lt]; constructor <;> linarith [matura2b.2.2.2.2.2.1, matura2b.2.2.2.2.2.2.1]
  · have a : (189.2965 : ℝ) < 300 * 1.98231 / π := by rw [lt_div_iff₀ hp]; linarith
    have b : 300 * 1.98231 / π < (189.2975 : ℝ) := by rw [div_lt_iff₀ hp]; linarith
    rw [abs_lt]; constructor <;> linarith
example := matura2_k4 (300 * arccos (-0.4) / π) (by field_simp)
/-- Naloga 2 b): kosinus je −0,4 tudi pri kotu 2π − arccos(−0,4); v nihaju 0 ≤ t ≤ 600 je višina 40 mm natanko ob t₁ in t₂ = 600 − t₁ ≈
410,703 ms; vmes (tudi pri t = 300, najvišja lega 55 mm) je utež ves čas višje od 40 mm.
trditev: MAT-SS-3/krozne-funkcije#matura2-k5
besedilo: »b) Kosinus ima enako vrednost tudi pri kotu $2\pi - \arccos(-0{,}4)$, zato je v istem nihaju druga rešitev $t_2 = 600 - t_1 \approx 410{,}703\,\text{ms}$. Med $t_1$ in $t_2$ gre utež skozi najvišjo lego ($55\,\text{mm}$ pri $t = 300$), zato je ves ta čas višje od $40\,\text{mm}$.« -/
theorem matura2_k5 (t₁ t₂ : ℝ) (h₁ : t₁ = 300 * arccos (-0.4) / π) (h₂ : t₂ = 600 - t₁) :
    cos (2 * π - arccos (-0.4)) = -0.4 ∧ (∀ t ∈ Icc (0 : ℝ) 600, visina t = 40 ↔ t = t₁ ∨ t = t₂) ∧
    |t₂ - 410.703| < 0.0005 ∧ (t₁ < 300 ∧ 300 < t₂) ∧ visina 300 = 55 ∧ (∀ t, visina t ≤ 55) ∧ ∀ t, t₁ < t → t < t₂ → 40 < visina t := by
  have hp := pi_pos
  have b := matura2b.2.2.2.2.2
  have cA : cos (arccos (-0.4 : ℝ)) = -0.4 := cos_arccos (by norm_num) (by norm_num)
  have e1 : arccos (-0.4) = π * t₁ / 300 := by rw [h₁]; field_simp
  have key : ∀ t ∈ Icc (0 : ℝ) 600, (visina t = 40 ↔ t = t₁ ∨ t = t₂) ∧ (40 < visina t ↔ t₁ < t ∧ t < t₂) := by
    intro t ht
    have k := cos_eq_lt_iff (θ := π * t / 300) (A := arccos (-0.4)) (by have := ht.1; positivity) (by nlinarith [ht.2])
      (arccos_nonneg _) (arccos_le_pi _)
    rw [cA] at k
    have s : ∀ a b : ℝ, (π * a / 300 = π * b / 300 ↔ a = b) ∧ (π * a / 300 < π * b / 300 ↔ a < b) := fun a b =>
      ⟨⟨fun h => mul_left_cancel₀ hp.ne' (by linarith), fun h => by rw [h]⟩,
        ⟨fun h => lt_of_mul_lt_mul_left (by linarith : π * a < π * b) hp.le, fun h => by nlinarith⟩⟩
    have e2 : 2 * π - arccos (-0.4) = π * t₂ / 300 := by rw [e1, h₂]; ring
    rw [e2, e1, (s _ _).1, (s _ _).1, (s _ _).2, (s _ _).2] at k
    exact ⟨by rw [← k.1, visina]; constructor <;> intro h <;> linarith,
      by rw [← k.2, visina]; constructor <;> intro h <;> linarith⟩
  refine ⟨by rw [cos_two_pi_sub, cA], fun t ht => (key t ht).1, ?_, ?_, matura2a.2.2.2.2.2.2.2.1, matura2a.2.2.2.2.2.2.2.2,
    fun t h h' => (key t ⟨?_, ?_⟩).2.2 ⟨h, h'⟩⟩
  · rw [h₂, h₁, abs_lt]; constructor <;> linarith [b.2.2.2.2.1, b.2.2.2.2.2.1]
  · rw [h₂, h₁]; constructor <;> linarith [b.1, b.2.1]
  · rw [h₁] at h; linarith [b.1]
  · rw [h₂, h₁] at h'; linarith [b.1]
example := And.intro ((matura2_k5 _ _ rfl rfl).2.1 300 (by norm_num)) ((matura2_k5 _ _ rfl rfl).2.2.2.2.2.2 300
  (matura2_k5 _ _ rfl rfl).2.2.2.1.1 (matura2_k5 _ _ rfl rfl).2.2.2.1.2)
/-- Naloga 2 b): v nihaju 0 ≤ t ≤ 600 je višina vsaj 40 mm natanko za t₁ ≤ t ≤ t₂; dolžina tega intervala je t₂ − t₁ = 600 − 2t₁ ≈ 221,406
ms ≈ 221 ms.
trditev: MAT-SS-3/krozne-funkcije#matura2-k6
besedilo: »b) Senzor zaznava utež $t_2 - t_1 = 600 - 2t_1 \approx 221{,}406\,\text{ms} \approx 221\,\text{ms}$.« -/
theorem matura2_k6 (t₁ t₂ : ℝ) (h₁ : t₁ = 300 * arccos (-0.4) / π) (h₂ : t₂ = 600 - t₁) :
    {t ∈ Icc (0 : ℝ) 600 | 40 ≤ visina t} = Icc t₁ t₂ ∧
    MeasureTheory.volume {t ∈ Icc (0 : ℝ) 600 | 40 ≤ visina t} = ENNReal.ofReal (t₂ - t₁) ∧
    t₂ - t₁ = 600 - 2 * t₁ ∧ |t₂ - t₁ - 221.406| < 0.0005 ∧ |t₂ - t₁ - 221| < 0.5 := by
  have b := matura2b.2.2.2.2.2
  have e : {t ∈ Icc (0 : ℝ) 600 | 40 ≤ visina t} = Icc t₁ t₂ := by
    ext t; constructor
    · rintro ⟨ht, h⟩; have := (matura2b.2.2.2.2.1 t ht).1 h; rwa [h₂, h₁]
    · intro h
      rw [h₂, h₁] at h
      have ht : t ∈ Icc (0 : ℝ) 600 := ⟨by linarith [h.1, b.1], by linarith [h.2, b.1]⟩
      exact ⟨ht, (matura2b.2.2.2.2.1 t ht).2 h⟩
  have r : t₂ - t₁ = 600 - 600 * arccos (-0.4) / π := by rw [h₂, h₁]; ring
  refine ⟨e, by rw [e, Real.volume_Icc], by rw [h₂]; ring, ?_, ?_⟩ <;> rw [r, abs_lt] <;> constructor <;>
    linarith [b.2.2.2.2.2.2.2.1, b.2.2.2.2.2.2.2.2.1, b.2.2.2.2.2.2.2.2.2.1, b.2.2.2.2.2.2.2.2.2.2]
example := matura2_k6 _ _ rfl rfl
/-- Naloga 2 c): za 0 ≤ t ≤ 300 je cos(πt/300) = (30 − h)/25 in t = 300/π·arccos((30 − h)/25) (ker je πt/300 ∈ [0, π]); −1 ≤ (30 − h)/25 ≤ 1
⇔ 5 ≤ h ≤ 55 (D = [5, 55]); za h ∈ [5, 55] je čas v [0, 300] in višina ob tem času je h (Z = [0, 300]); RACUN: čas pri h = 5 je 0, pri h
= 55 je 300.
trditev: MAT-SS-3/krozne-funkcije#matura2c
besedilo: »c) Iz $h = 30 - 25\cos\frac{\pi t}{300}$ izrazimo $\cos\frac{\pi t}{300} = \frac{30 - h}{25}$. 8. c) Za $0 \le t \le 300$ je $0 \le \frac{\pi t}{300} \le \pi$, kar je ravno zaloga vrednosti arkus kosinusa. Zato je $\frac{\pi t}{300} = \arccos\frac{30 - h}{25}$ in $t = \frac{300}{\pi}\arccos\frac{30 - h}{25}$. 9. c) Argument arkus kosinusa mora biti med $-1$ in $1$: iz $-1 \le \frac{30 - h}{25} \le 1$ sledi $5 \le h \le 55$. Definicijsko območje je $[5, 55]$, zaloga vrednosti pa $[0, 300]$.« -/
theorem matura2c : (∀ t ∈ Icc (0 : ℝ) 300, cos (π * t / 300) = (30 - (30 - 25 * cos (π * t / 300))) / 25 ∧
      t = 300 / π * arccos ((30 - (30 - 25 * cos (π * t / 300))) / 25)) ∧
    (∀ h : ℝ, (-1 ≤ (30 - h) / 25 ∧ (30 - h) / 25 ≤ 1) ↔ (5 ≤ h ∧ h ≤ 55)) ∧
    (∀ h ∈ Icc (5 : ℝ) 55, 300 / π * arccos ((30 - h) / 25) ∈ Icc (0 : ℝ) 300 ∧
      30 - 25 * cos (π * (300 / π * arccos ((30 - h) / 25)) / 300) = h) ∧
    300 / π * arccos ((30 - 5) / 25) = 0 ∧ 300 / π * arccos ((30 - 55) / 25) = 300 := by
  have hp := pi_pos
  refine ⟨fun t ht => ⟨by ring, ?_⟩, fun h => ⟨fun k => ⟨by
      have := k.2; rw [div_le_iff₀ (by norm_num)] at this; linarith, by
      have := k.1; rw [le_div_iff₀ (by norm_num)] at this; linarith⟩,
    fun k => ⟨by rw [le_div_iff₀ (by norm_num)]; linarith, by rw [div_le_iff₀ (by norm_num)]; linarith⟩⟩,
    fun h hh => ⟨⟨by have := arccos_nonneg ((30 - h) / 25); positivity, ?_⟩, ?_⟩, ?_, ?_⟩
  · rw [show (30 - (30 - 25 * cos (π * t / 300))) / 25 = cos (π * t / 300) by ring,
      arccos_cos (by have := ht.1; positivity) (by nlinarith [ht.2])]
    field_simp
  · have := arccos_le_pi ((30 - h) / 25)
    rw [div_mul_eq_mul_div, div_le_iff₀ hp]; nlinarith
  · rw [show π * (300 / π * arccos ((30 - h) / 25)) / 300 = arccos ((30 - h) / 25) by field_simp,
      cos_arccos (by rw [le_div_iff₀ (by norm_num)]; linarith [hh.2])
        (by rw [div_le_iff₀ (by norm_num)]; linarith [hh.1])]
    ring
  · rw [show ((30 : ℝ) - 5) / 25 = 1 by norm_num, arccos_one]; ring
  · rw [show ((30 : ℝ) - 55) / 25 = -1 by norm_num, arccos_neg_one]; field_simp
example := And.intro (matura2c.1 100 (by norm_num)) (matura2c.2.2.1 30 (by norm_num))
/-- Naloga 2 c): h = 30 − 25 cos(πt/300) natanko tedaj, ko je cos(πt/300) = (30 − h)/25.
trditev: MAT-SS-3/krozne-funkcije#matura2-k7
besedilo: »c) Iz $h = 30 - 25\cos\frac{\pi t}{300}$ izrazimo $\cos\frac{\pi t}{300} = \frac{30 - h}{25}$.« -/
theorem matura2_k7 (h t : ℝ) : h = 30 - 25 * cos (π * t / 300) ↔ cos (π * t / 300) = (30 - h) / 25 :=
  ⟨fun e => by rw [e]; ring, fun e => by rw [e]; ring⟩
/-- Naloga 2 c): za 0 ≤ t ≤ 300 je πt/300 ∈ [0, π] (Z arkus kosinusa); če je h višina ob času t, je πt/300 = arccos((30 − h)/25) in t =
300/π·arccos((30 − h)/25).
trditev: MAT-SS-3/krozne-funkcije#matura2-k8
besedilo: »c) Za $0 \le t \le 300$ je $0 \le \frac{\pi t}{300} \le \pi$, kar je ravno zaloga vrednosti arkus kosinusa. Zato je $\frac{\pi t}{300} = \arccos\frac{30 - h}{25}$ in $t = \frac{300}{\pi}\arccos\frac{30 - h}{25}$.« -/
theorem matura2_k8 (t h : ℝ) (h0 : 0 ≤ t) (h1 : t ≤ 300) (hh : h = visina t) : (0 ≤ π * t / 300 ∧ π * t / 300 ≤ π) ∧
    arccos '' Icc (-1) 1 = Icc 0 π ∧ π * t / 300 = arccos ((30 - h) / 25) ∧ t = 300 / π * arccos ((30 - h) / 25) := by
  have hp := pi_pos
  have b : 0 ≤ π * t / 300 ∧ π * t / 300 ≤ π := ⟨by positivity, by nlinarith⟩
  have c := (matura2_k7 h t).1 hh
  exact ⟨b, dz_arccos.2, by rw [← c, arccos_cos b.1 b.2], by rw [← c, arccos_cos b.1 b.2]; field_simp⟩
example := matura2_k8 100 17.5 (by norm_num) (by norm_num) (by rw [matura2_k1.1, matura2_k1.2.1]; norm_num)
/-- Naloga 2 c): −1 ≤ (30 − h)/25 ≤ 1 natanko za 5 ≤ h ≤ 55; funkcija h ↦ 300/π·arccos((30 − h)/25) ima D = [5, 55] in Z = [0, 300].
trditev: MAT-SS-3/krozne-funkcije#matura2-k9
besedilo: »c) Argument arkus kosinusa mora biti med $-1$ in $1$: iz $-1 \le \frac{30 - h}{25} \le 1$ sledi $5 \le h \le 55$. Definicijsko območje je $[5, 55]$, zaloga vrednosti pa $[0, 300]$.« -/
theorem matura2_k9 : (∀ h : ℝ, (-1 ≤ (30 - h) / 25 ∧ (30 - h) / 25 ≤ 1) ↔ (5 ≤ h ∧ h ≤ 55)) ∧
    {h : ℝ | ∃ y ∈ Icc 0 π, cos y = (30 - h) / 25} = Icc 5 55 ∧ (fun h => 300 / π * arccos ((30 - h) / 25)) '' Icc 5 55 = Icc 0 300 := by
  have c := matura2c
  refine ⟨c.2.1, Set.ext fun h => (Set.ext_iff.1 dz_arccos.1 ((30 - h) / 25)).trans (c.2.1 h), ?_⟩
  ext t; constructor
  · rintro ⟨h, hh, rfl⟩; exact (c.2.2.1 h hh).1
  · intro ht
    exact ⟨visina t, ⟨matura2a.2.1 t, matura2a.2.2.2.2.2.2.2.2 t⟩, (c.1 t ht).2.symm⟩
/-- Naloga 2, odgovor: h(100) = 17,5 mm, nihaj (najmanjša perioda) traja 600 ms, v nihaju je višina vsaj 40 mm približno 221 ms, na 0 ≤ t ≤
300 pa je h višina ob času t natanko tedaj, ko je h ∈ [5, 55] in t = 300/π·arccos((30 − h)/25); vrednosti časa so [0, 300].
trditev: MAT-SS-3/krozne-funkcije#matura2-odgovor
besedilo: »Odgovor: a) $17{,}5\,\text{mm}$, en nihaj traja $600\,\text{ms}$; b) senzor zaznava utež približno $221\,\text{ms}$; c) $t = \frac{300}{\pi}\arccos\frac{30 - h}{25}$, $D = [5, 55]$, $Z = [0, 300]$.« -/
theorem matura2_odgovor : visina 100 = 17.5 ∧ IsLeast {T : ℝ | 0 < T ∧ Function.Periodic visina T} 600 ∧
    |(MeasureTheory.volume {t ∈ Icc (0 : ℝ) 600 | 40 ≤ visina t}).toReal - 221| < 0.5 ∧
    {p : ℝ × ℝ | p.2 ∈ Icc 0 300 ∧ p.1 = visina p.2} = graf (fun h => 300 / π * arccos ((30 - h) / 25)) (Icc 5 55) ∧
    (fun h => 300 / π * arccos ((30 - h) / 25)) '' Icc 5 55 = Icc 0 300 := by
  have k6 := matura2_k6 _ _ rfl rfl
  refine ⟨by rw [matura2_k1.1, matura2_k1.2.1]; norm_num, matura2_k2.2.1, ?_, ?_, matura2_k9.2.2⟩
  · rw [k6.2.1, ENNReal.toReal_ofReal (by linarith [(abs_lt.1 k6.2.2.2.2).1])]; exact k6.2.2.2.2
  · ext ⟨h, t⟩
    simp only [graf, mem_image, Prod.mk.injEq]
    constructor
    · rintro ⟨ht, hh⟩
      have hh : h = visina t := hh
      subst hh
      exact ⟨visina t, ⟨matura2a.2.1 t, matura2a.2.2.2.2.2.2.2.2 t⟩, rfl, (matura2c.1 t ht).2.symm⟩
    · rintro ⟨u, hu, rfl, rfl⟩
      exact ⟨(matura2c.2.2.1 u hu).1, (matura2c.2.2.1 u hu).2.symm⟩
/-- Ustno vprašanje 2: za vsak x ∈ [−1, 1] je arccos(−x) = π − arccos x.
trditev: MAT-SS-3/krozne-funkcije#ustno2-trditev
besedilo: »za vsako število $x \in [-1, 1]$ velja $\arccos(-x) = \pi - \arccos x$.« -/
theorem ustno2_trditev : ∀ x ∈ Icc (-1 : ℝ) 1, arccos (-x) = π - arccos x := fun x hx => ustno2 x hx.1 hx.2
example := ustno2_trditev (1 / 2) (by norm_num)
/-- Ustno vprašanje 3: arcsin(sin x) = x ne velja za vsak x: sin(2π/3) = √3/2 in arcsin(√3/2) = π/3 ≠ 2π/3.
trditev: MAT-SS-3/krozne-funkcije#ustno3
besedilo: »Za $x = \frac{2\pi}{3}$ je $\sin\frac{2\pi}{3} = \frac{\sqrt3}{2}$, $\arcsin\frac{\sqrt3}{2}$ pa je $\frac{\pi}{3}$, kar ni enako $\frac{2\pi}{3}$.« -/
theorem ustno3 : sin (2 * π / 3) = √3 / 2 ∧ arcsin (sin (2 * π / 3)) = π / 3 ∧ π / 3 ≠ 2 * π / 3 := by
  have hp := pi_pos
  have s : sin (2 * π / 3) = √3 / 2 := by rw [show 2 * π / 3 = π - π / 3 by ring, sin_pi_sub, sin_pi_div_three]
  exact ⟨s, by rw [s, primer1.2.1], by intro h; linarith⟩

/-! ## Drugače -/
/-- Drugače, kot zgodba: sin 30° = sin 150° = sin 390° = 1/2, osciloskop pokaže arcsin(1/2) = 30° (= π/6), in 180° − 30° = 150°.
trditev: MAT-SS-3/krozne-funkcije#zgodba
besedilo: »Nina reče $30°$. Tim reče $150°$. Eva doda $390°$. Vsi imajo prav, saj ima sinus pri vseh teh kotih vrednost $\frac12$. Proizvajalec osciloskopa pa je moral izbrati. Zaslon lahko pokaže le eno število, zato je sklenil: »Pokazal bom kot med $-90°$ in $90°$.« Na zaslonu se izpiše $30°$. Ko profesorica sliko ustavi pri valu, ki pada, se izpiše spet $30°$, čeprav je pravi kot $150°$. Naprava ne laže, samo drži se dogovora. Tak dogovor je arkus sinus. Kdor ve za dogovor, iz $30°$ sam izračuna $180° - 30° = 150°$« -/
theorem zgodba : sin (π / 6) = 1 / 2 ∧ sin (5 * π / 6) = 1 / 2 ∧ sin (13 * π / 6) = 1 / 2 ∧
    arcsin (1 / 2) = π / 6 ∧ π - π / 6 = 5 * π / 6 := ⟨sin_pi_div_six, razlaga2.2.1, razlaga2.2.2, arcsin_pol, by ring⟩
/-- Drugače, kot zgodba (koti v stopinjah, x° je xπ/180): 180 − 30 = 150 in sinus kota x° je 1/2 natanko pri kotih, ki se od 30° ali 150°
razlikujejo za večkratnik 360°.
trditev: MAT-SS-3/krozne-funkcije#zgodba-vsi-koti
besedilo: »Kdor ve za dogovor, iz $30°$ sam izračuna $180° - 30° = 150°$ in vse kote, ki se od teh dveh razlikujejo za $360°$.« -/
theorem zgodba_vsi_koti : (180 - 30 : ℝ) = 150 ∧ arcsin (1 / 2) = 30 * π / 180 ∧
    ∀ x : ℝ, sin (x * π / 180) = 1 / 2 ↔ ∃ k : ℤ, x = 30 + 360 * k ∨ x = 150 + 360 * k := by
  have hp := pi_pos
  refine ⟨by norm_num, by rw [arcsin_pol]; ring, fun x => ?_⟩
  rw [resitve_sin (1 / 2) _ (by norm_num) (by norm_num), arcsin_pol]
  refine exists_congr fun k => or_congr ⟨fun h => ?_, fun h => by rw [h]; ring⟩ ⟨fun h => ?_, fun h => by rw [h]; ring⟩
  · exact mul_left_cancel₀ hp.ne' (by linarith)
  · exact mul_left_cancel₀ hp.ne' (by linarith)
/-- Drugače, korak za korakom (tabela in primeri): vrednosti arcsin in arccos pri −1, −1/2, 0, 1/2, √2/2, √3/2, 1; arcsin(−√2/2) = −π/4,
arctan(−√3) = −π/3, arccos(−√3/2) = π − π/6 = 5π/6; v vsaki vrstici je arcsin x + arccos x = π/2.
trditev: MAT-SS-3/krozne-funkcije#tabela
besedilo: »$\arcsin\left(-\frac{\sqrt2}{2}\right) = -\frac{\pi}{4}$, $\arctan(-\sqrt3) = -\frac{\pi}{3}$. - $\arccos$ negativnega števila: odštej od $\pi$. $\arccos\left(-\frac{\sqrt3}{2}\right) = \pi - \frac{\pi}{6} = \frac{5\pi}{6}$. Tabela znanih vrednosti v radianih: | $x$ | $\arcsin x$ | $\arccos x$ | |---|---|---| | $-1$ | $-\frac{\pi}{2}$ | $\pi$ | | $-\frac12$ | $-\frac{\pi}{6}$ | $\frac{2\pi}{3}$ | | $0$ | $0$ | $\frac{\pi}{2}$ | | $\frac12$ | $\frac{\pi}{6}$ | $\frac{\pi}{3}$ | | $\frac{\sqrt2}{2}$ | $\frac{\pi}{4}$ | $\frac{\pi}{4}$ | | $\frac{\sqrt3}{2}$ | $\frac{\pi}{3}$ | $\frac{\pi}{6}$ | | $1$ | $\frac{\pi}{2}$ | $0$ | Preizkus: v vsaki vrstici je vsota $\frac{\pi}{2}$. Velja $\arcsin x + \arccos x = \frac{\pi}{2}$ za $-1 \le x \le 1$.« -/
theorem tabela : (arcsin (-1) = -(π / 2) ∧ arccos (-1) = π) ∧ (arcsin (-(1 / 2)) = -(π / 6) ∧ arccos (-(1 / 2)) = 2 * π / 3) ∧
    (arcsin 0 = 0 ∧ arccos 0 = π / 2) ∧ (arcsin (1 / 2) = π / 6 ∧ arccos (1 / 2) = π / 3) ∧
    (arcsin (√2 / 2) = π / 4 ∧ arccos (√2 / 2) = π / 4) ∧ (arcsin (√3 / 2) = π / 3 ∧ arccos (√3 / 2) = π / 6) ∧
    (arcsin 1 = π / 2 ∧ arccos 1 = 0) ∧ arcsin (-(√2 / 2)) = -(π / 4) ∧ arctan (-√3) = -(π / 3) ∧ arccos (-(√3 / 2)) = π - π / 6 ∧
    π - π / 6 = 5 * π / 6 ∧ (∀ x ∈ Icc (-1 : ℝ) 1, arcsin x + arccos x = π / 2) := by
  have hp := pi_pos
  have s2 : arcsin (√2 / 2) = π / 4 := by rw [← sin_pi_div_four, arcsin_sin (by linarith) (by linarith)]
  have c2 : arccos (√2 / 2) = π / 4 := by rw [← cos_pi_div_four, arccos_cos (by linarith) (by linarith)]
  have c3 : arccos (√3 / 2) = π / 6 := by rw [← cos_pi_div_six, arccos_cos (by linarith) (by linarith)]
  refine ⟨⟨arcsin_neg_one, arccos_neg_one⟩, ⟨by rw [arcsin_neg, arcsin_pol], lastnosti_arccos.2.2.2.1⟩,
    ⟨arcsin_zero, arccos_zero⟩, ⟨arcsin_pol, lastnosti_arccos.2.2.2.2.1⟩, ⟨s2, c2⟩, ⟨primer1.2.1, c3⟩,
    ⟨arcsin_one, arccos_one⟩, by rw [arcsin_neg, s2], lastnosti_arctan.2.2.2.2.2.2,
    by rw [arccos_neg, c3], by ring, fun x _ => by rw [arccos_eq_pi_div_two_sub_arcsin]; ring⟩
example := tabela.2.2.2.2.2.2.2.2.2.2.2 (1 / 2) (by norm_num)
/-- Drugače, korak 3: arcsin(−x) = −arcsin x in arctan(−x) = −arctan x (negativni ostri kot, saj sta za 0 < x < 1 oz. x > 0 kota arcsin x in
arctan x med 0 in π/2); arcsin(−√2/2) = −π/4, arctan(−√3) = −π/3.
trditev: MAT-SS-3/krozne-funkcije#negativni-ostri
besedilo: »$\arcsin$ in $\arctan$ negativnega števila: vzemi negativni ostri kot. $\arcsin\left(-\frac{\sqrt2}{2}\right) = -\frac{\pi}{4}$, $\arctan(-\sqrt3) = -\frac{\pi}{3}$.« -/
theorem negativni_ostri : (∀ x ∈ Ioo (0 : ℝ) 1, arcsin x ∈ Ioo 0 (π / 2) ∧ arcsin (-x) = -arcsin x) ∧
    (∀ x : ℝ, 0 < x → arctan x ∈ Ioo 0 (π / 2) ∧ arctan (-x) = -arctan x) ∧ arcsin (-(√2 / 2)) = -(π / 4) ∧ arctan (-√3) = -(π / 3) :=
  ⟨fun x hx => ⟨⟨arcsin_pos.2 hx.1, arcsin_lt_pi_div_two.2 hx.2⟩, arcsin_neg x⟩,
    fun x hx => ⟨⟨arctan_pos.2 hx, arctan_lt_pi_div_two x⟩, arctan_neg x⟩,
    tabela.2.2.2.2.2.2.2.1, tabela.2.2.2.2.2.2.2.2.1⟩
example := And.intro (negativni_ostri.1 (1 / 2) (by norm_num)) (negativni_ostri.2.1 1 one_pos)
/-- Drugače, korak 3: arccos(−x) = π − arccos x (za −1 ≤ x ≤ 1), arccos(−√3/2) = π − π/6 = 5π/6.
trditev: MAT-SS-3/krozne-funkcije#odstej-od-pi
besedilo: »$\arccos$ negativnega števila: odštej od $\pi$. $\arccos\left(-\frac{\sqrt3}{2}\right) = \pi - \frac{\pi}{6} = \frac{5\pi}{6}$.« -/
theorem odstej_od_pi : EqOn (fun x => arccos (-x)) (fun x => π - arccos x) (Icc (-1) 1) ∧
    arccos (-(√3 / 2)) = π - π / 6 ∧ π - π / 6 = 5 * π / 6 := ⟨povzetek_arccos_minus, tabela.2.2.2.2.2.2.2.2.2.1, by ring⟩
/-- Drugače, preizkus: v vsaki vrstici tabele (x = −1, −1/2, 0, 1/2, √2/2, √3/2, 1) in splošno za −1 ≤ x ≤ 1 je arcsin x + arccos x = π/2.
trditev: MAT-SS-3/krozne-funkcije#preizkus-vsota
besedilo: »Preizkus: v vsaki vrstici je vsota $\frac{\pi}{2}$. Velja $\arcsin x + \arccos x = \frac{\pi}{2}$ za $-1 \le x \le 1$.« -/
theorem preizkus_vsota : ({-1, -(1 / 2), 0, 1 / 2, √2 / 2, √3 / 2, 1} : Set ℝ) ⊆ Icc (-1) 1 ∧
    ∀ x : ℝ, -1 ≤ x → x ≤ 1 → arcsin x + arccos x = π / 2 := by
  refine ⟨?_, fun x h0 h1 => tabela.2.2.2.2.2.2.2.2.2.2.2 x ⟨h0, h1⟩⟩
  have a := sin_pi_div_four; have b := sin_pi_div_three
  rintro x (rfl | rfl | rfl | rfl | rfl | rfl | rfl)
  · norm_num
  · norm_num
  · norm_num
  · norm_num
  · rw [← a]; exact ⟨neg_one_le_sin _, sin_le_one _⟩
  · rw [← b]; exact ⟨neg_one_le_sin _, sin_le_one _⟩
  · norm_num
example := preizkus_vsota.2 (1 / 2) (by norm_num) (by norm_num)

/-! ## Preveri se -/
/-- Preveri se 1: arcsin(1/2) = arccos(√3/2) = arctan(√3/3) = π/6 = 30°, izstopa arccos(1/2) = π/3 = 60° (RACUN: arccos(1/2)·180/π = 60);
napačni odgovor 1,05 je π/3 v radianih.
trditev: MAT-SS-3/krozne-funkcije#preveri1
besedilo: »Prve tri so $\frac{\pi}{6} = 30°$. Izstopa $\arccos\frac12 = \frac{\pi}{3} = 60°$, ker je $\cos 60° = \frac12$.« -/
theorem preveri1 : arcsin (1 / 2) = π / 6 ∧ arccos (√3 / 2) = π / 6 ∧ arctan (√3 / 3) = π / 6 ∧
    arccos (1 / 2) = π / 3 ∧ π / 6 * 180 / π = 30 ∧ arccos (1 / 2) * 180 / π = 60 ∧ (1.045 : ℝ) < π / 3 ∧ π / 3 < 1.055 := by
  have hp := pi_pos
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have t : tan (π / 6) = √3 / 3 := by
    rw [tan_pi_div_six]; have h3 : 0 < √3 := by positivity
    field_simp; rw [Real.sq_sqrt (by norm_num)]
  refine ⟨arcsin_pol, tabela.2.2.2.2.2.1.2, by rw [← t, arctan_tan (by linarith) (by linarith)],
    lastnosti_arccos.2.2.2.2.1, by field_simp; ring, by rw [lastnosti_arccos.2.2.2.2.1]; field_simp; ring,
    by linarith, by linarith⟩
/-- Preveri se 2 in RACUN `limita`: y = 2 arctan x ima vodoravni asimptoti y = π (x → ∞) in y = −π (x → −∞), zaloga vrednosti je (−π, π).
trditev: MAT-SS-3/krozne-funkcije#preveri2
besedilo: »Arkus tangens ima vodoravni asimptoti $y = \pm\frac{\pi}{2}$. Faktor $2$ graf raztegne v smeri osi $y$, zato se asimptoti premakneta na $y = \pm\pi$.« -/
theorem preveri2 : Tendsto (fun x => 2 * arctan x) atTop (𝓝 π) ∧
    Tendsto (fun x => 2 * arctan x) atBot (𝓝 (-π)) ∧ ∀ x, -π < 2 * arctan x ∧ 2 * arctan x < π := by
  have a := asimptoti
  refine ⟨?_, ?_, fun x => ⟨by linarith [(a.2.2.1 x).1], by linarith [(a.2.2.1 x).2]⟩⟩
  · have := a.1.const_mul 2; rwa [show 2 * (π / 2) = π by ring] at this
  · have := a.2.1.const_mul 2; rwa [show 2 * -(π / 2) = -π by ring] at this
/-- Preveri se 3 (Maja): korak A je pravilen (sin(5π/4) = −√2/2), korak B ne: arcsin(−√2/2) = −π/4 ≠ 5π/4.
trditev: MAT-SS-3/krozne-funkcije#preveri3
besedilo: »V koraku B mora Maja izbrati kot z $\left[-\frac{\pi}{2}, \frac{\pi}{2}\right]$: $\arcsin\left(-\frac{\sqrt2}{2}\right) = -\frac{\pi}{4}$. Rezultat je $-\frac{\pi}{4}$.« -/
theorem preveri3 : sin (5 * π / 4) = -(√2 / 2) ∧ arcsin (-(√2 / 2)) = -(π / 4) ∧ arcsin (-(√2 / 2)) ≠ 5 * π / 4 := by
  have hp := pi_pos
  refine ⟨pogoste.1, tabela.2.2.2.2.2.2.2.1, by rw [tabela.2.2.2.2.2.2.2.1]; intro h; linarith⟩
/-- Preveri se 4: sin(400πt) = 0,8 velja ob t₁ = arcsin 0,8/(400π) s in nikoli prej (za t > 0); t₁ ≈ 0,738 ms (RACUN); napačni odgovori:
arcsin 0,8 ≈ 53,13° in 53,13/(400π)·1000 ≈ 42,28, arcsin 0,8/200·1000 ≈ 4,636 ter drugi čas (π − arcsin 0,8)/(400π)·1000 ≈ 1,762 ms.
trditev: MAT-SS-3/krozne-funkcije#preveri4
besedilo: »$\sin(400\pi t) = 0{,}8$; $400\pi t_1 = \arcsin 0{,}8 \approx 0{,}9273$; $t_1 \approx 0{,}000738\,\mathrm{s} = 0{,}738\,\mathrm{ms}$.« -/
theorem preveri4 : sin (400 * π * (arcsin 0.8 / (400 * π))) = 0.8 ∧
    (∀ t : ℝ, 0 < t → sin (400 * π * t) = 0.8 → arcsin 0.8 / (400 * π) ≤ t) ∧
    (0.7375 : ℝ) < arcsin 0.8 / (400 * π) * 1000 ∧ arcsin 0.8 / (400 * π) * 1000 < 0.7385 ∧
    (53.125 : ℝ) < arcsin 0.8 * 180 / π ∧ arcsin 0.8 * 180 / π < 53.135 ∧ (42.275 : ℝ) < arcsin 0.8 * 180 / π / (400 * π) * 1000 ∧
    arcsin 0.8 * 180 / π / (400 * π) * 1000 < 42.285 ∧ (4.6355 : ℝ) < arcsin 0.8 / 200 * 1000 ∧ arcsin 0.8 / 200 * 1000 < 4.6365 ∧
    (1.7615 : ℝ) < (π - arcsin 0.8) / (400 * π) * 1000 ∧ (π - arcsin 0.8) / (400 * π) * 1000 < 1.7625 := by
  have hp := pi_pos
  have p1 := pi_gt_d20; have p2 := pi_lt_d20
  have a := arcsin08
  have hπ2 : 0 < π ^ 2 := by positivity
  refine ⟨?_, fun t ht h => ?_, ?_, ?_, ?_, ?_, ?_, ?_, by linarith, by linarith, ?_, ?_⟩
  · rw [show 400 * π * (arcsin 0.8 / (400 * π)) = arcsin 0.8 by field_simp,
      sin_arcsin (by norm_num) (by norm_num)]
  · obtain ⟨k, hk | hk⟩ := (resitve_sin 0.8 (400 * π * t) (by norm_num) (by norm_num)).mp h
    · have : (0 : ℝ) ≤ k := by
        by_contra hc; push Not at hc
        have hk1 : (k : ℝ) ≤ -1 := by
          have : k < 0 := by exact_mod_cast hc
          exact_mod_cast (show k ≤ -1 by omega)
        have : 0 < 400 * π * t := by positivity
        nlinarith [arcsin_le_pi_div_two (0.8 : ℝ)]
      rw [div_le_iff₀ (by positivity)]; nlinarith
    · have : (0 : ℝ) ≤ k := by
        by_contra hc; push Not at hc
        have hk1 : (k : ℝ) ≤ -1 := by
          have : k < 0 := by exact_mod_cast hc
          exact_mod_cast (show k ≤ -1 by omega)
        have : 0 < 400 * π * t := by positivity
        nlinarith [neg_pi_div_two_le_arcsin (0.8 : ℝ)]
      rw [div_le_iff₀ (by positivity)]; nlinarith [arcsin_le_pi_div_two (0.8 : ℝ)]
  · rw [div_mul_eq_mul_div, lt_div_iff₀ (by positivity)]; nlinarith
  · rw [div_mul_eq_mul_div, div_lt_iff₀ (by positivity)]; nlinarith
  · rw [lt_div_iff₀ hp]; nlinarith
  · rw [div_lt_iff₀ hp]; nlinarith
  · rw [div_div, div_mul_eq_mul_div, lt_div_iff₀ (by positivity)]; nlinarith
  · rw [div_div, div_mul_eq_mul_div, div_lt_iff₀ (by positivity)]; nlinarith
  · rw [div_mul_eq_mul_div, lt_div_iff₀ (by positivity)]; nlinarith
  · rw [div_mul_eq_mul_div, div_lt_iff₀ (by positivity)]; nlinarith
example := preveri4.2.1 (arcsin 0.8 / (400 * π)) (div_pos (by linarith [arcsin08.1]) (by positivity)) preveri4.1
/-- Preveri se 4, napačna pot: kot je 2π·200·t = 400πt; deljenje samo z 200 dá (v ms) ≈ 4,636, kar ni prvi čas, ta je arcsin 0,8/(400π)
(deljenje s 400π).
trditev: MAT-SS-3/krozne-funkcije#preveri4-delil
besedilo: »Delil si samo z $200$. Kot je $2\pi \cdot 200\, t = 400\pi t$, deliti moraš s $400\pi$.« -/
theorem preveri4_delil : (∀ t : ℝ, 2 * π * 200 * t = 400 * π * t) ∧ |arcsin 0.8 / 200 * 1000 - 4.636| < 0.0005 ∧
    sin (2 * π * 200 * (arcsin 0.8 / 200)) ≠ 0.8 ∧ sin (2 * π * 200 * (arcsin 0.8 / (400 * π))) = 0.8 := by
  have a := arcsin08
  have e : ∀ t : ℝ, 2 * π * 200 * t = 400 * π * t := fun t => by ring
  refine ⟨e, by rw [abs_lt]; constructor <;> linarith, fun h => ?_, by rw [e]; exact preveri4.1⟩
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have h1 : 2 * π * 200 * (arcsin 0.8 / 200) = 2 * π * arcsin 0.8 := by ring
  rw [h1, ← sin_sub_two_pi] at h
  have hn : sin (2 * π * arcsin 0.8 - 2 * π) < 0 :=
    sin_neg_of_neg_of_neg_pi_lt (by nlinarith) (by nlinarith)
  rw [h] at hn; norm_num at hn
/-- Preveri se 5 in RACUN `resi`: 2 sin x = −1 ⇔ sin x = −1/2 ⇔ x = −π/6 + 2kπ ali x = 7π/6 + 2kπ (x₁ = arcsin(−1/2) = −π/6, π − x₁ = 7π/6);
na [0, 2π) sta rešitvi 7π/6 in 11π/6 = −π/6 + 2π.
trditev: MAT-SS-3/krozne-funkcije#preveri5
besedilo: »Arkus sinus da le $-\frac{\pi}{6}$, ki ni v $[0, 2\pi)$. Druga družina je $\pi - x_1 = \frac{7\pi}{6}$; iz prve pri $k = 1$ dobiš $\frac{11\pi}{6}$.« -/
theorem preveri5 : (∀ x : ℝ, 2 * sin x = -1 ↔ ∃ k : ℤ, x = -(π / 6) + 2 * k * π ∨ x = 7 * π / 6 + 2 * k * π) ∧
    π - -(π / 6) = 7 * π / 6 ∧ -(π / 6) + 2 * (1 : ℤ) * π = 11 * π / 6 ∧
    (∀ x : ℝ, 0 ≤ x → x < 2 * π → (2 * sin x = -1 ↔ x = 7 * π / 6 ∨ x = 11 * π / 6)) := by
  refine ⟨fun x => ?_, by ring, by push_cast; ring, fun x h0 h1 => ?_⟩
  · rw [show 2 * sin x = -1 ↔ sin x = -(1 / 2) from ⟨fun h => by linarith, fun h => by rw [h]; ring⟩,
      resitve_sin _ _ (by norm_num) (by norm_num), simulacija 0 le_rfl (by positivity) |>.2.2.2.2.1]
    constructor
    · rintro ⟨k, h | h⟩
      · exact ⟨k, Or.inl h⟩
      · exact ⟨k, Or.inr (by rw [h]; ring)⟩
    · rintro ⟨k, h | h⟩
      · exact ⟨k, Or.inl h⟩
      · exact ⟨k, Or.inr (by rw [h]; ring)⟩
  · rw [show 2 * sin x = -1 ↔ sin x = -(1 / 2) from ⟨fun h => by linarith, fun h => by rw [h]; ring⟩]
    exact (simulacija x h0 h1).2.1

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/
example :=
  (sinus_zozen.2 0 (by norm_num)).2.2 0 ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩
    Real.sin_zero
example := (kosinus_zozen.2.2 1 (by norm_num)).2.2 0 ⟨le_rfl, Real.pi_pos.le⟩ Real.cos_zero
example := preveri5.2.2.2 0 le_rfl (by positivity)

end Evklid.Lekcije.MAT_SS_3.KrozneFunkcije
