/-
vir: content/lessons/KEM-SS-1/medmolekulske-sile.md
sha256: 97aeba30e378e025b4297861cd0232641fdd1909065fa27af72f5c4f1d21f74d
Model: molekula je seznam parov (število atomov, element), `Mr` je vsota število · A_r (A_r iz lekcije: H 1, C 12, N 14, O 16, P 31; za
S, F, Cl, Br, ki jih lekcija ne navede, zaokrožene vrednosti 32; 19; 35,5; 80). Temperature so števila v °C; tališča in vrelišča so
podatki lekcije. Snov s tališčem T_t in vreliščem T_v je pri T trdna (T < T_t), tekoča (T_t < T < T_v) ali plin (T_v < T). Prevladujoča
medmolekulska sila je po pravilu Primera 1 odvisna od atomov, na katere je vezan vodik, in od polarnosti molekule (polarnost je podatek).
Ni v Leanu: izmerjena tališča, vrelišča in energije ter vzroki zanje (sile, polarizabilnost, vodikove vezi, led, topnost): izkustvena
dejstva in razlage; zato tudi »dvajsetkrat šibkejša« v razlagi (dokazano je le razmerje 926 : 41 v kvizu); risba, simulacija, vsakdanji
primeri in vprašanja. Napoved vrelišča vode brez vodikovih vezi je dokazana samo kot račun s podaljšanim korakom.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.KEM_SS_1.MedmolekulskeSile

/-- Elementi iz lekcije. -/
inductive El | H | C | N | O | F | P | S | Cl | Br
  deriving DecidableEq

/-- Zaokrožene relativne atomske mase. -/
noncomputable def Ar : El → ℝ
  | .H => 1 | .C => 12 | .N => 14 | .O => 16 | .F => 19 | .P => 31 | .S => 32 | .Cl => 35.5 | .Br => 80

/-- Formula molekule. -/
abbrev Formula := List (ℕ × El)

/-- Relativna molekulska masa. -/
noncomputable def Mr (f : Formula) : ℝ := (f.map fun p => (p.1 : ℝ) * Ar p.2).sum

/-- Vsi atomi v molekuli. -/
def atomi (f : Formula) : List El := f.flatMap fun p => List.replicate p.1 p.2

/-- Voda. -/
def voda : Formula := [(2, .H), (1, .O)]
/-- Metan. -/
def metan : Formula := [(1, .C), (4, .H)]
/-- Propan. -/
def propan : Formula := [(3, .C), (8, .H)]
/-- Etanol C₂H₅OH. -/
def etanol : Formula := [(2, .C), (5, .H), (1, .O), (1, .H)]
/-- Amoniak. -/
def amoniak : Formula := [(1, .N), (3, .H)]
/-- Fosfin. -/
def fosfin : Formula := [(1, .P), (3, .H)]

/-- Agregatna stanja. -/
inductive Stanje | trdno | tekoce | plin

/-- Snov s tališčem Tt in vreliščem Tv je pri temperaturi T v danem stanju (zunaj mejnih temperatur). -/
def vStanju (Tt Tv T : ℝ) : Stanje → Prop
  | .trdno => T < Tt
  | .tekoce => Tt < T ∧ T < Tv
  | .plin => Tv < T

/-- Prevladujoče medmolekulske sile. -/
inductive Sila | disperzijske | dipolDipol | vodikova
  deriving DecidableEq

/-- Pravilo Primera 1: H na F, O ali N → vodikova vez; sicer polarna → dipol-dipol; sicer disperzijske. -/
def sila (vodikNa : List El) (polarna : Bool) : Sila :=
  if .F ∈ vodikNa ∨ .O ∈ vodikNa ∨ .N ∈ vodikNa then .vodikova else if polarna then .dipolDipol else .disperzijske

/-! ## Uvod in razlaga -/

/-- Uvod: M_r propana je 44, etanola 46, razlika 2; vrelišči −42 in 78 se razlikujeta za 120.
trditev: KEM-SS-1/medmolekulske-sile#uvod-par
besedilo: »Razlika je $120\,°\mathrm{C}$, čeprav se masi razlikujeta le za $2$.« -/
theorem uvod_par : (78 : ℝ) - (-42) = 120 ∧ Mr etanol - Mr propan = 2 := by
  norm_num [Mr, etanol, propan, Ar]

/-- Uvod: relativna molekulska masa metana CH₄ je 12 + 4·1 = 16.
trditev: KEM-SS-1/medmolekulske-sile#metan-16
besedilo: »metan iz plinske napeljave ($M_r = 16$)« -/
theorem metan_16 : Mr metan = 12 + 4 * 1 ∧ Mr metan = 16 := by
  constructor <;> norm_num [Mr, metan, Ar]

/-- Razlaga 2: M_r(F₂) = 38, M_r(Cl₂) = 71, M_r(Br₂) = 160; podani vrelišči −188 (F₂) in −34 (Cl₂) sta v istem vrstnem redu kot masi.
trditev: KEM-SS-1/medmolekulske-sile#halogeni
besedilo: »fluor ($M_r = 38$) vre pri $-188\,°\mathrm{C}$, klor ($M_r = 71$) pri $-34\,°\mathrm{C}$, brom ($M_r = 160$)« -/
theorem halogeni : Mr [(2, .F)] = 38 ∧ Mr [(2, .Cl)] = 71 ∧ Mr [(2, .Br)] = 160 ∧ (-188 : ℝ) < -34 ∧
    Mr [(2, .F)] < Mr [(2, .Cl)] ∧ Mr [(2, .Cl)] < Mr [(2, .Br)] := by
  norm_num [Mr, Ar]

/-- Razlaga 4: M_r(HF) = 20 in M_r(HCl) = 36,5.
trditev: KEM-SS-1/medmolekulske-sile#hf-hcl
besedilo: »Vodikov fluorid ($M_r = 20$) in vodikov klorid ($M_r = 36{,}5$)« -/
theorem hf_hcl : Mr [(1, .H), (1, .F)] = 20 ∧ Mr [(1, .H), (1, .Cl)] = 36.5 := by
  constructor <;> norm_num [Mr, Ar]

/-- Razlaga 4: HF je lažji od HCl, njegovo podano vrelišče 20 °C pa višje od −85 °C.
trditev: KEM-SS-1/medmolekulske-sile#hf-lazji
besedilo: »Vodikov fluorid, čeprav je lažji: vre pri $20\,°\mathrm{C}$, $\mathrm{HCl}$ pa pri $-85\,°\mathrm{C}$« -/
theorem hf_lazji : Mr [(1, .H), (1, .F)] < Mr [(1, .H), (1, .Cl)] ∧ (-85 : ℝ) < 20 := by
  rw [hf_hcl.1, hf_hcl.2]
  norm_num

/-! ## Primer 1 -/

/-- Primer 1, formula: pravilo da vodikovo vez natanko tedaj, ko je H vezan na F, O ali N, sicer pa odloča polarnost.
trditev: KEM-SS-1/medmolekulske-sile#pravilo-sil
besedilo: »Ali je $\mathrm{H}$ vezan na $\mathrm{F}$, $\mathrm{O}$ ali $\mathrm{N}$? → vodikova vez. Sicer: je molekula polarna? → dipol-dipol. Sicer → le disperzijske.« -/
theorem pravilo_sil (v : List El) (p : Bool) : (sila v p = .vodikova ↔ .F ∈ v ∨ .O ∈ v ∨ .N ∈ v) ∧
    (sila v p = .dipolDipol ↔ ¬(.F ∈ v ∨ .O ∈ v ∨ .N ∈ v) ∧ p = true) ∧
    (sila v p = .disperzijske ↔ ¬(.F ∈ v ∨ .O ∈ v ∨ .N ∈ v) ∧ p = false) := by
  unfold sila
  by_cases h : .F ∈ v ∨ .O ∈ v ∨ .N ∈ v
  · simp [h]
  · cases p <;> simp [h]

/-- Primer 1, odgovor: metan (H na C, nepolaren), vodikov klorid (H na Cl, polaren), amoniak (H na N, polaren).
trditev: KEM-SS-1/medmolekulske-sile#sile-odgovor
besedilo: »metan – disperzijske sile, vodikov klorid – dipol-dipol, amoniak – vodikove vezi.« -/
theorem sile_odgovor : sila [.C] false = .disperzijske ∧ sila [.Cl] true = .dipolDipol ∧ sila [.N] true = .vodikova := by
  decide

/-! ## Primer 2 -/

/-- Primer 2, formula: M_r je vsota A_r po vseh posameznih atomih molekule.
trditev: KEM-SS-1/medmolekulske-sile#formula-mr
besedilo: »$M_r = $ vsota $A_r$ vseh atomov v molekuli« -/
theorem formula_mr (f : Formula) : Mr f = ((atomi f).map Ar).sum := by
  rw [Mr]
  induction f with
  | nil => simp [atomi]
  | cons a f ih =>
    simp only [atomi, List.flatMap_cons, List.map_append, List.sum_append, List.map_replicate, List.sum_replicate,
      nsmul_eq_mul, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih]

/-- Primer 2, 1. korak: M_r(C₃H₈) = 3·12 + 8·1 = 44.
trditev: KEM-SS-1/medmolekulske-sile#propan-44
besedilo: »$M_r(\mathrm{C_3H_8}) = 3 \cdot 12 + 8 \cdot 1 = 44$.« -/
theorem propan_44 : Mr propan = 3 * 12 + 8 * 1 ∧ Mr propan = 44 := by
  constructor <;> norm_num [Mr, propan, Ar]

/-- Primer 2, 2. korak: v C₂H₅OH je 2 C, 6 H in 1 O, M_r = 2·12 + 6·1 + 16 = 46.
trditev: KEM-SS-1/medmolekulske-sile#etanol-46
besedilo: »$M_r(\mathrm{C_2H_5OH}) = 2 \cdot 12 + 6 \cdot 1 + 16 = 46$.« -/
theorem etanol_46 : (atomi etanol).count .H = 6 ∧ Mr etanol = 2 * 12 + 6 * 1 + 16 ∧ Mr etanol = 46 := by
  refine ⟨by decide, ?_, ?_⟩ <;> norm_num [Mr, etanol, Ar]

/-- Primer 2, 4. korak: razlika vrelišč 78 − (−42) = 120.
trditev: KEM-SS-1/medmolekulske-sile#razlika-vrelisc
besedilo: »Razlika vrelišč: $78 - (-42) = 120$, torej $120\,°\mathrm{C}$.« -/
theorem razlika_vrelisc (x : ℝ) : -42 + x = 78 ↔ x = 78 - (-42) ∧ x = 120 := by
  constructor
  · intro h
    constructor <;> linarith
  · rintro ⟨-, rfl⟩
    norm_num

/-- Primer 2, odgovor: masi 44 in 46 se razlikujeta za manj kot 5 %, vrelišči za 120.
trditev: KEM-SS-1/medmolekulske-sile#primer2-odgovor
besedilo: »molekuli sta podobno težki, a etanol vre za $120\,°\mathrm{C}$ višje« -/
theorem primer2_odgovor : (Mr etanol - Mr propan) / Mr propan < 0.05 ∧ (78 : ℝ) = -42 + 120 := by
  rw [etanol_46.2.2, propan_44.2]
  norm_num

/-! ## Primer 3 -/

/-- Primer 3, formula: pri T_t < T_v je snov pri vsaki temperaturi T (razen na meji) v natanko enem stanju; tekoča je natanko pri
T_t < T < T_v, torej ko ni ne trdna ne plin.
trditev: KEM-SS-1/medmolekulske-sile#formula-tekoce
besedilo: »Snov je tekoča, če velja $T_t < T < T_v$.« -/
theorem formula_tekoce (Tt Tv T : ℝ) (h : Tt < Tv) (h1 : T ≠ Tt) (h2 : T ≠ Tv) :
    (∃! s, vStanju Tt Tv T s) ∧
      (Tt < T ∧ T < Tv ↔ ¬vStanju Tt Tv T .trdno ∧ ¬vStanju Tt Tv T .plin) := by
  constructor
  · rcases lt_or_gt_of_ne h1 with a | a
    · refine ⟨.trdno, a, ?_⟩
      rintro (_ | _ | _) q
      · rfl
      · exact absurd q.1 (not_lt.mpr a.le)
      · exact absurd (h.trans q) (not_lt.mpr a.le)
    · rcases lt_or_gt_of_ne h2 with b | b
      · refine ⟨.tekoce, ⟨a, b⟩, ?_⟩
        rintro (_ | _ | _) q
        · exact absurd q (not_lt.mpr a.le)
        · rfl
        · exact absurd q (not_lt.mpr b.le)
      · refine ⟨.plin, b, ?_⟩
        rintro (_ | _ | _) q
        · exact absurd q (not_lt.mpr a.le)
        · exact absurd q.2 (not_lt.mpr b.le)
        · rfl
  · simp only [vStanju, not_lt]
    exact ⟨fun q => ⟨q.1.le, q.2.le⟩, fun q => ⟨lt_of_le_of_ne q.1 h1.symm, lt_of_le_of_ne q.2 h2⟩⟩

example := formula_tekoce (-182) (-162) (-179) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, 1. korak: −182 < −179 < −162, metan je pri −179 °C tekoč (in v nobenem drugem stanju).
trditev: KEM-SS-1/medmolekulske-sile#metan-tekoc
besedilo: »Metan: $-182\,°\mathrm{C} < -179\,°\mathrm{C} < -162\,°\mathrm{C}$, temperatura je med tališčem in vreliščem. Metan je tekoč.« -/
theorem metan_tekoc (s : Stanje) : ((-182 : ℝ) < -179 ∧ (-179 : ℝ) < -162) ∧ (vStanju (-182) (-162) (-179) s ↔ s = .tekoce) := by
  refine ⟨by norm_num, ?_⟩
  cases s <;> norm_num [vStanju]

/-- Primer 3, 2. korak: −179 je 179 stopinj pod 0; voda (T_t = 0, T_v = 100) je trdna.
trditev: KEM-SS-1/medmolekulske-sile#voda-led
besedilo: »Voda: $-179\,°\mathrm{C}$ je daleč pod $0\,°\mathrm{C}$. Voda je led.« -/
theorem voda_led (s : Stanje) : (0 : ℝ) - (-179) = 179 ∧ (vStanju 0 100 (-179) s ↔ s = .trdno) := by
  refine ⟨by norm_num, ?_⟩
  cases s <;> norm_num [vStanju]

/-- Primer 3, 3. korak: M_r(H₂O) = 18 in M_r(CH₄) = 16.
trditev: KEM-SS-1/medmolekulske-sile#masi-18-16
besedilo: »Masi sta skoraj enaki ($18$ in $16$)« -/
theorem masi_18_16 : Mr voda = 18 ∧ Mr metan = 16 := ⟨by norm_num [Mr, voda, Ar], metan_16.2⟩

/-! ## Primer 4 in pogoste napake -/

/-- Primer 4, 1. korak: M_r(NH₃) = 17, M_r(PH₃) = 34, fosfin je natanko dvakrat težji.
trditev: KEM-SS-1/medmolekulske-sile#fosfin
besedilo: »$M_r(\mathrm{NH_3}) = 14 + 3 \cdot 1 = 17$, $M_r(\mathrm{PH_3}) = 31 + 3 \cdot 1 = 34$. Fosfin je dvakrat težji.« -/
theorem fosfin_34 : Mr amoniak = 14 + 3 * 1 ∧ Mr amoniak = 17 ∧ Mr fosfin = 31 + 3 * 1 ∧ Mr fosfin = 34 ∧
    Mr fosfin = 2 * Mr amoniak := by
  norm_num [Mr, amoniak, fosfin, Ar]

/-- Primer 4: vrelišče fosfina (−88) je nižje od amoniakovega (−33), čeprav je njegova masa dvakrat večja; amoniak ima po pravilu
vodikove vezi, fosfin (H na P) ne.
trditev: KEM-SS-1/medmolekulske-sile#fosfin-vre
besedilo: »Fosfin vre pri $-88\,°\mathrm{C}$, kljub dvakrat večji masi« -/
theorem fosfin_vre : (-88 : ℝ) < -33 ∧ Mr fosfin = 2 * Mr amoniak ∧ sila [.N] true = .vodikova ∧
    ∀ p, sila [.P] p ≠ .vodikova :=
  ⟨by norm_num, fosfin_34.2.2.2.2, by decide, by decide⟩

/-- Pogosta napaka: M_r(H₂S) = 34 je skoraj dvakratnik 18 (1,9-krat), podano vrelišče vode 100 °C pa je višje od −60 °C.
trditev: KEM-SS-1/medmolekulske-sile#voda-h2s
besedilo: »Voda vre višje od skoraj dvakrat težjega $\mathrm{H_2S}$, amoniak višje od fosfina« -/
theorem voda_h2s : Mr [(2, .H), (1, .S)] = 34 ∧ |Mr [(2, .H), (1, .S)] / Mr voda - 1.9| < 0.05 ∧ (-60 : ℝ) < 100 ∧
    (-88 : ℝ) < -33 := by
  have e : Mr [(2, .H), (1, .S)] = 34 := by norm_num [Mr, Ar]
  refine ⟨e, ?_, by norm_num, by norm_num⟩
  rw [e, masi_18_16.1, abs_lt]
  norm_num

/-! ## Preveri se -/

/-- Kviz 1: metan disperzijske, HCl dipol-dipol, voda (H na O) vodikove vezi.
trditev: KEM-SS-1/medmolekulske-sile#kviz-sile
besedilo: »Metan je nepolaren (le disperzijske), $\mathrm{HCl}$ polaren (dipol-dipol), v vodi je vodik vezan na kisik (vodikove vezi).« -/
theorem kviz_sile : sila [.C] false = .disperzijske ∧ sila [.Cl] true = .dipolDipol ∧ sila [.O] true = .vodikova := by
  decide

/-- Kviz 2: padca vrelišč od H₂Te (−2) do H₂Se (−41) in H₂S (−60) sta 39 in 19; še en korak za 19 da −79, to je okoli −80.
trditev: KEM-SS-1/medmolekulske-sile#kviz-trend
besedilo: »Vrelišča padajo za $39$ in nato za $19$ stopinj. Še en korak navzdol da okoli $-80\,°\mathrm{C}$.« -/
theorem kviz_trend : (-2 : ℝ) - (-41) = 39 ∧ (-41 : ℝ) - (-60) = 19 ∧ (-60 : ℝ) - 19 = -79 ∧
    |(-60 : ℝ) - 19 - (-80)| ≤ 5 := by
  norm_num

/-- Kviz 6, napačen odgovor 885: razlika 926 − 41 namesto razmerja.
trditev: KEM-SS-1/medmolekulske-sile#kviz-razmerje-razlika
besedilo: »To je razlika energij. Vprašanje sprašuje, kolikokrat več, torej po razmerju.« -/
theorem kviz_razmerje_razlika : (926 : ℝ) - 41 = 885 ∧ |(926 : ℝ) / 41 - 885| > 800 := by
  refine ⟨by norm_num, ?_⟩
  rw [gt_iff_lt, lt_abs]
  right
  norm_num

/-- Kviz 6, napačen odgovor 0,04: obrnjen ulomek 41/926.
trditev: KEM-SS-1/medmolekulske-sile#kviz-razmerje-obrnjeno
besedilo: »Ulomek si obrnil: deli večjo energijo z manjšo.« -/
theorem kviz_razmerje_obrnjeno : |(41 : ℝ) / 926 - 0.04| < 0.005 ∧ (41 : ℝ) / 926 = 1 / (926 / 41) := by
  refine ⟨?_, by norm_num⟩
  rw [abs_lt]
  norm_num

/-- Kviz 6: 926/41 ≈ 23 (na celo število) in več kot 20.
trditev: KEM-SS-1/medmolekulske-sile#kviz-razmerje
besedilo: »$\dfrac{926\,\mathrm{kJ}}{41\,\mathrm{kJ}} \approx 23$. Kemijske vezi so več kot dvajsetkrat močnejše« -/
theorem kviz_razmerje (k : ℝ) (h : 926 = k * 41) : k = 926 / 41 ∧ |k - 23| < 0.5 ∧ 20 < k := by
  have e : k = 926 / 41 := by linarith
  refine ⟨e, ?_, ?_⟩
  · rw [e, abs_lt]
    norm_num
  · rw [e]
    norm_num

example := kviz_razmerje (926 / 41) (by norm_num)

/-- Kviz 7, napačen odgovor 369: 41 · 9 (masa namesto množine).
trditev: KEM-SS-1/medmolekulske-sile#kviz-izparevanje-masa
besedilo: »Energije ne množiš z maso. $41\,\mathrm{kJ}$ velja za $1\,\mathrm{mol}$, zato najprej izračunaj množino $n = \dfrac{m}{M}$.« -/
theorem kviz_izparevanje_masa : (41 : ℝ) * 9.0 = 369 ∧ (9.0 : ℝ) / 18 * 41 ≠ 369 ∧
    ∀ n : ℝ, 9.0 = n * 18 ↔ n = 9.0 / 18 := by
  refine ⟨by norm_num, by norm_num, fun n => ?_⟩
  constructor <;> intro h <;> linarith

/-- Kviz 7, napačen odgovor 82: obrnjena množina 18/9,0 = 2.
trditev: KEM-SS-1/medmolekulske-sile#kviz-izparevanje-obrnjeno
besedilo: »Množino si izračunal obratno: $n = \dfrac{m}{M} = \dfrac{9{,}0}{18}\,\mathrm{mol}$, ne $\dfrac{18}{9{,}0}$.« -/
theorem kviz_izparevanje_obrnjeno : (18 : ℝ) / 9.0 * 41 = 82 ∧ (9.0 : ℝ) / 18 ≠ 18 / 9.0 ∧ (9.0 : ℝ) / 18 * 41 ≠ 82 := by
  norm_num

/-- Kviz 7: 9,0 g vode (M = 18) je 0,50 mol; pri 41 kJ/mol je to 20,5 kJ.
trditev: KEM-SS-1/medmolekulske-sile#kviz-izparevanje
besedilo: »$n = \dfrac{9{,}0\,\mathrm{g}}{18\,\mathrm{g/mol}} = 0{,}50\,\mathrm{mol}$, $Q = 0{,}50\,\mathrm{mol} \cdot 41\,\mathrm{kJ/mol} = 20{,}5\,\mathrm{kJ}$« -/
theorem kviz_izparevanje (n Q : ℝ) (hm : 9.0 = n * 18) (hQ : Q = n * 41) :
    n = 9.0 / 18 ∧ n = 0.50 ∧ Q = 0.50 * 41 ∧ Q = 20.5 := by
  have e : n = 0.50 := by linarith
  subst e
  refine ⟨by norm_num, rfl, hQ, by rw [hQ]; norm_num⟩

example := kviz_izparevanje 0.5 20.5 (by norm_num) (by norm_num)

end Evklid.Lekcije.KEM_SS_1.MedmolekulskeSile
