/-
vir: content/lessons/UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje.md
sha256: 193a2d9ff231f783cde791a16c12611886c233478bac066252d243865e8158b4
Model: cena P in količina Q sta realni števili, funkciji povpraševanja in ponudbe sta preslikavi ℝ → ℝ (linearni `povp a b` = a − bP in `pon c d` = c + dP, v splošnih izrekih
poljubna strogo padajoča oziroma strogo naraščajoča). Ravnovesje (`Ravn`) je točka na obeh krivuljah. Dvig ponudbe za t (`dvig`) pomeni: pri ceni P ponudijo toliko kot prej pri P − t.
Enote (€/m², m² na teden, €/t, t) so izpuščene. Premik krivulje desno je večja količina pri vsaki ceni. Prodana količina zunaj ravnovesja je manjša izmed obeh količin (tako kot v lekciji).
Izreki o smeri premikov predpostavijo, da ravnovesji pred premikom in po njem obstajata.
Ni v Leanu: zakon povpraševanja in naraščanje ponudbe kot izkustveni dejstvi, dejavniki premikov in primeri z resničnih trgov, prilagajanje cene v času (»cena začne rasti«), čakalne vrste, razlaga
napak v sklepanju, stvarni trg elektrike, okus in dohodek pri kavi, zgodba, risba, besedila nalog.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFMF_NMIKROEK.PonudbaInPovprasevanje

open Filter Topology

/-! ## Orodje -/

/-- Linearno povpraševanje Q_D = a − bP. -/
def povp (a b P : ℝ) : ℝ := a - b * P
/-- Linearna ponudba Q_S = c + dP. -/
def pon (c d P : ℝ) : ℝ := c + d * P
/-- (Q, P) je tržno ravnovesje: pri ceni P sta povpraševana in ponujena količina obe enaki Q. -/
def Ravn (D S : ℝ → ℝ) (P Q : ℝ) : Prop := D P = Q ∧ S P = Q
/-- Dvig ponudbe za t: pri ceni P se prodajalci odločajo kot prej pri P − t. -/
def dvig (t : ℝ) (S : ℝ → ℝ) : ℝ → ℝ := fun P => S (P - t)

/-- pomozno -/
theorem rav {a b c d : ℝ} (h : 0 < b + d) (P Q : ℝ) : Ravn (povp a b) (pon c d) P Q ↔ P = (a - c) / (b + d) ∧ Q = (a * d + b * c) / (b + d) := by
  unfold Ravn povp pon
  rw [eq_div_iff h.ne', eq_div_iff h.ne']
  constructor
  · rintro ⟨h1, h2⟩; constructor
    · linarith
    · linear_combination (-d) * h1 - b * h2
  · rintro ⟨h1, h2⟩
    constructor <;> refine mul_right_cancel₀ h.ne' ?_
    · linear_combination (-b) * h1 - h2
    · linear_combination d * h1 - h2

/-- pomozno -/
theorem dvig_pon (t c d : ℝ) : dvig t (pon c d) = pon (c - d * t) d := by funext P; unfold dvig pon; ring

/-- pomozno -/
theorem povp_pada {a b : ℝ} (hb : 0 < b) : StrictAnti (povp a b) := fun x y h => by unfold povp; nlinarith
/-- pomozno -/
theorem pon_raste {c d : ℝ} (hd : 0 < d) : StrictMono (pon c d) := fun x y h => by unfold pon; nlinarith

/-- Pri strogo padajočem povpraševanju in strogo naraščajoči ponudbi je ravnovesje najvišje eno; nad ravnovesno ceno je presežek ponudbe, pod njo presežno povpraševanje.
pomozno -/
theorem zunaj {D S : ℝ → ℝ} (hD : StrictAnti D) (hS : StrictMono S) {P Q : ℝ} (h : Ravn D S P Q) (p : ℝ) :
    (D p = S p ↔ p = P) ∧ (D p < S p ↔ P < p) ∧ (S p < D p ↔ p < P) := by
  have e : D P = S P := h.1.trans h.2.symm
  have a : P < p → D p < S p := fun k => ((hD k).trans_eq e).trans (hS k)
  have b : p < P → S p < D p := fun k => ((hS k).trans_eq e.symm).trans (hD k)
  rcases lt_trichotomy p P with k | k | k
  · exact ⟨⟨fun q => absurd q (b k).ne', fun q => absurd q k.ne⟩, ⟨fun q => absurd q (b k).not_gt, fun q => absurd q k.not_gt⟩, fun _ => k, b⟩
  · subst k; simp [e]
  · exact ⟨⟨fun q => absurd q (a k).ne, fun q => absurd q k.ne'⟩, ⟨fun _ => k, a⟩, fun q => absurd q (a k).not_gt, fun q => absurd q k.not_gt⟩

/-- Večje povpraševanje pri vsaki ceni zviša ravnovesno ceno in količino.
pomozno -/
theorem povp_desno {D D' S : ℝ → ℝ} (hD : StrictAnti D) (hS : StrictMono S) (hp : ∀ p, D p < D' p) {P Q P' Q' : ℝ} (h : Ravn D S P Q) (h' : Ravn D' S P' Q') :
    P < P' ∧ Q < Q' := by
  have k : P < P' := by
    by_contra q; push Not at q
    have a := hD.antitone q
    have b := hS.monotone q
    have c := hp P'
    linarith [h.1, h.2, h'.1, h'.2]
  exact ⟨k, by rw [← h.2, ← h'.2]; exact hS k⟩

/-- Večja ponudba pri vsaki ceni zniža ravnovesno ceno in poveča količino.
pomozno -/
theorem pon_desno {D S S' : ℝ → ℝ} (hD : StrictAnti D) (hS : StrictMono S) (hp : ∀ p, S p < S' p) {P Q P' Q' : ℝ} (h : Ravn D S P Q) (h' : Ravn D S' P' Q') :
    P' < P ∧ Q < Q' := by
  have k : P' < P := by
    by_contra q; push Not at q
    have a := hD.antitone q
    have b := hS.monotone q
    have c := hp P'
    linarith [h.1, h.2, h'.1, h'.2]
  exact ⟨k, by rw [← h.1, ← h'.1]; exact hD k⟩

/-- Trg desk.
pomozno -/
theorem trg : Ravn (povp 1200 20) (pon (-300) 30) 30 600 := by constructor <;> norm_num [povp, pon]
/-- pomozno -/
theorem trg_sub : Ravn (povp 1450 20) (pon (-300) 30) 35 750 := by constructor <;> norm_num [povp, pon]
/-- pomozno -/
theorem trg_les : Ravn (povp 1200 20) (pon (-450) 30) 33 540 := by constructor <;> norm_num [povp, pon]

/-! ## Razlaga -/

/-- Zunaj ravnovesja: za trg desk je razlika Q_D − Q_S pozitivna (primanjkljaj) natanko pri cenah pod 30, negativna (presežek) nad 30 in nič pri 30.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#trg-desk
besedilo: »Za naš trg velja $Q_D = 1200 - 20P$ in $Q_S = -300 + 30P$« -/
theorem trg_desk (P : ℝ) : povp 1200 20 P = 1200 - 20 * P ∧ pon (-300) 30 P = -300 + 30 * P ∧ (0 < povp 1200 20 P - pon (-300) 30 P ↔ P < 30) ∧
    (povp 1200 20 P - pon (-300) 30 P < 0 ↔ 30 < P) ∧ (povp 1200 20 P - pon (-300) 30 P = 0 ↔ P = 30) := by
  unfold povp pon
  refine ⟨rfl, rfl, ?_, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Preglednica pri ceni 20.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#tabela-20
besedilo: »| 20 | 800 | 300 | 500 (primanjkljaj) |« -/
theorem tabela_20 : povp 1200 20 20 = 800 ∧ pon (-300) 30 20 = 300 ∧ povp 1200 20 20 - pon (-300) 30 20 = 500 := by norm_num [povp, pon]
/-- Preglednica pri ceni 25.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#tabela-25
besedilo: »| 25 | 700 | 450 | 250 (primanjkljaj) |« -/
theorem tabela_25 : povp 1200 20 25 = 700 ∧ pon (-300) 30 25 = 450 ∧ povp 1200 20 25 - pon (-300) 30 25 = 250 := by norm_num [povp, pon]
/-- Preglednica pri ceni 30: razlika je 0.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#tabela-30
besedilo: »| 30 | 600 | 600 | 0 |« -/
theorem tabela_30 : povp 1200 20 30 = 600 ∧ pon (-300) 30 30 = 600 ∧ povp 1200 20 30 - pon (-300) 30 30 = 0 := by norm_num [povp, pon]
/-- Preglednica pri ceni 35: negativna razlika je presežek ponudbe.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#tabela-35
besedilo: »| 35 | 500 | 750 | −250 (presežek) |« -/
theorem tabela_35 : povp 1200 20 35 = 500 ∧ pon (-300) 30 35 = 750 ∧ povp 1200 20 35 - pon (-300) 30 35 = -250 := by norm_num [povp, pon]

/-- Omejitev cene na 25: proda se manjša od obeh količin, manj kot v ravnovesju.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#omejitev-cene
besedilo: »Pri $25$ €/m² kupci želijo $700$ m², mizarji pa ponudijo le $450$ m². Prodalo se bo $450$ m², manj kot v ravnovesju. Nastanejo čakalne vrste in primanjkljaj $250$ m²« -/
theorem omejitev_cene : povp 1200 20 25 = 700 ∧ pon (-300) 30 25 = 450 ∧ min (povp 1200 20 25) (pon (-300) 30 25) = 450 ∧
    (∀ P Q, Ravn (povp 1200 20) (pon (-300) 30) P Q → min (povp 1200 20 25) (pon (-300) 30 25) < Q) ∧ povp 1200 20 25 - pon (-300) 30 25 = 250 := by
  refine ⟨by norm_num [povp], by norm_num [pon], by norm_num [povp, pon], fun P Q h => ?_, by norm_num [povp, pon]⟩
  rw [rav (by norm_num)] at h; rw [h.2]; norm_num [povp, pon]
example := omejitev_cene.2.2.2.1 30 600 trg

/-- Premik ponudbe levo (manj pri vsaki ceni) je na grafu tudi premik navzgor: za isto količino Q je potrebna višja cena.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#levo-je-navzgor
besedilo: »Pri ponudbi se premik levo na grafu vidi tudi kot premik **navzgor**: za isto količino prodajalci zahtevajo višjo ceno.« -/
theorem levo_je_navzgor {S S' : ℝ → ℝ} (hS : StrictMono S) (h : ∀ p, S' p < S p) (P P' Q : ℝ) (h1 : S P = Q) (h2 : S' P' = Q) : P < P' :=
  hS.lt_iff_lt.1 (by linarith [h P'])
example := levo_je_navzgor (S := pon (-300) 30) (S' := pon (-450) 30) (pon_raste (by norm_num)) (fun p => by unfold pon; linarith) 30 35 600 (by norm_num [pon]) (by norm_num [pon])

/-- Uganka: ob istih drugih krivuljah premik povpraševanja desno zviša ceno in količino, premik ponudbe desno pa zniža ceno in zviša količino. Velja za vsako strogo padajoče povpraševanje in
strogo naraščajočo ponudbo.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#uganka
besedilo: »Toča premakne *povpraševanje* po strešnikih desno. Novo ravnovesje drsi navzgor po isti krivulji ponudbe: cena in količina zraste« -/
theorem uganka {D D' S S' : ℝ → ℝ} (hD : StrictAnti D) (hS : StrictMono S) (h1 : ∀ p, D p < D' p) (h2 : ∀ p, S p < S' p) {P Q P₁ Q₁ P₂ Q₂ : ℝ}
    (h : Ravn D S P Q) (k1 : Ravn D' S P₁ Q₁) (k2 : Ravn D S' P₂ Q₂) : (P < P₁ ∧ Q < Q₁ ∧ S P₁ = Q₁) ∧ P₂ < P ∧ Q < Q₂ ∧ D P₂ = Q₂ :=
  ⟨⟨(povp_desno hD hS h1 h k1).1, (povp_desno hD hS h1 h k1).2, k1.2⟩, (pon_desno hD hS h2 h k2).1, (pon_desno hD hS h2 h k2).2, k2.1⟩
/-- pomozno -/
theorem trg_zaga : Ravn (povp 1200 20) (pon 0 30) 24 720 := by constructor <;> norm_num [povp, pon]
example := uganka (povp_pada (a := 1200) (b := 20) (by norm_num)) (pon_raste (c := -300) (d := 30) (by norm_num)) (D' := povp 1450 20) (S' := pon 0 30)
  (fun p => by unfold povp; linarith) (fun p => by unfold pon; linarith) trg trg_sub trg_zaga

/-- Oba premika desno: količina zagotovo zraste, cena pa lahko zraste, pade ali ostane enaka (trije zgledi premikov trga desk).
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#oba-premika-desno
besedilo: »Količina zagotovo zraste, ker oba premika vlečeta desno. O ceni ne veš ničesar: povpraševanje jo dviga, ponudba spušča« -/
theorem oba_premika_desno {D D' S S' : ℝ → ℝ} (hD : StrictAnti D) (hS : StrictMono S) (h1 : ∀ p, D p < D' p) (h2 : ∀ p, S p < S' p)
    {P Q P₁ Q₁ : ℝ} (h : Ravn D S P Q) (k : Ravn D' S' P₁ Q₁) :
    Q < Q₁ ∧ ∀ s : ℝ, s ∈ ({31, 30, 29} : Set ℝ) → ∃ a c q, 1200 < a ∧ -300 < c ∧ Ravn (povp a 20) (pon c 30) s q := by
  refine ⟨?_, ?_⟩
  · rcases le_total P P₁ with q | q
    · rw [← h.2, ← k.2]; exact (hS.monotone q).trans_lt (h2 P₁)
    · rw [← h.1, ← k.1]; exact (hD.antitone q).trans_lt (h1 P₁)
  · rintro s (rfl | rfl | rfl)
    · exact ⟨1260, -290, 640, by norm_num, by norm_num, by constructor <;> norm_num [povp, pon]⟩
    · exact ⟨1210, -290, 610, by norm_num, by norm_num, by constructor <;> norm_num [povp, pon]⟩
    · exact ⟨1210, -240, 630, by norm_num, by norm_num, by constructor <;> norm_num [povp, pon]⟩
example := (oba_premika_desno (povp_pada (a := 1200) (b := 20) (by norm_num)) (pon_raste (c := -300) (d := 30) (by norm_num)) (D' := povp (1200 + 100) 20) (S' := pon (-300 + 50) 30)
  (fun p => by unfold povp; linarith) (fun p => by unfold pon; linarith) trg (P₁ := 31) (Q₁ := 680) (by constructor <;> norm_num [povp, pon])).2 31 (by simp)

/-! ## Rešeni primeri -/

/-- Ravnovesni pogoj: cena, pri kateri sta količini enaki, je pri padajočem povpraševanju in naraščajoči ponudbi največ ena; pri linearnih krivuljah z b, d > 0 je natanko ena.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#ravnovesni-pogoj
besedilo: »$Q_D(P^*) = Q_S(P^*)$« -/
theorem ravnovesni_pogoj : (∀ D S : ℝ → ℝ, StrictAnti D → StrictMono S → ∀ P P', D P = S P → D P' = S P' → P = P') ∧
    ∀ a b c d : ℝ, 0 < b → 0 < d → ∃! P, povp a b P = pon c d P := by
  refine ⟨fun D S hD hS P P' h h' => (((zunaj hD hS ⟨rfl, h.symm⟩) P').1.1 h').symm, fun a b c d hb hd => ?_⟩
  have e := (rav (a := a) (c := c) (add_pos hb hd) _ _).2 ⟨rfl, rfl⟩
  exact ⟨_, e.1.trans e.2.symm, fun p hp => (((zunaj (povp_pada hb) (pon_raste hd) e) p).1).1 hp⟩
example := ravnovesni_pogoj.1 (povp 1200 20) (pon (-300) 30) (povp_pada (by norm_num)) (pon_raste (by norm_num)) 30 30 (by norm_num [povp, pon]) (by norm_num [povp, pon])
example := ravnovesni_pogoj.2 1200 20 (-300) 30 (by norm_num) (by norm_num)

/-- Primer 1, korak 1: P je ravnovesna cena natanko tedaj, ko velja enačba.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#primer1-enacba
besedilo: »Izenačimo: $1200 - 20P = -300 + 30P$.« -/
theorem primer1_enacba (P : ℝ) : (∃ Q, Ravn (povp 1200 20) (pon (-300) 30) P Q) ↔ 1200 - 20 * P = -300 + 30 * P :=
  ⟨fun ⟨_, h1, h2⟩ => h1.trans h2.symm, fun h => ⟨_, rfl, h.symm⟩⟩

/-- Primer 1, korak 2.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#primer1-cena
besedilo: »Člene s $P$ zberemo na eni strani: $1500 = 50P$, torej $P^* = 30$ €/m².« -/
theorem primer1_cena (P : ℝ) : (1200 - 20 * P = -300 + 30 * P ↔ 1500 = 50 * P) ∧ (1500 = 50 * P ↔ P = 30) := by
  refine ⟨?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Primer 1, korak 3: količina iz povpraševanja pri ravnovesni ceni.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#primer1-kolicina
besedilo: »Vstavimo v povpraševanje: $Q^* = 1200 - 20 \cdot 30 = 600$ m².« -/
theorem primer1_kolicina (P Q : ℝ) (h : Ravn (povp 1200 20) (pon (-300) 30) P Q) : Q = 1200 - 20 * 30 ∧ Q = 600 := by
  rw [rav (by norm_num)] at h; rw [h.2]; norm_num
example := primer1_kolicina 30 600 trg

/-- Primer 1, korak 4: ponudba da isto količino, zato je (600, 30) edino ravnovesje.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#primer1-preverba
besedilo: »Preverimo s ponudbo: $-300 + 30 \cdot 30 = 600$. Ujema se.« -/
theorem primer1_preverba (P Q : ℝ) : pon (-300) 30 30 = -300 + 30 * 30 ∧ pon (-300) 30 30 = 600 ∧ pon (-300) 30 30 = povp 1200 20 30 ∧
    (Ravn (povp 1200 20) (pon (-300) 30) P Q ↔ P = 30 ∧ Q = 600) := by
  refine ⟨rfl, by norm_num [pon], by norm_num [povp, pon], ?_⟩
  rw [rav (by norm_num)]; norm_num

/-- Primanjkljaj pri ceni p (povpraševana minus ponujena količina) je pozitiven natanko pri cenah pod ravnovesno.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#primanjkljaj
besedilo: »$Q_D(P^*) = Q_S(P^*)$; primanjkljaj $= Q_D - Q_S$ pri stari ceni« -/
theorem primanjkljaj {D S : ℝ → ℝ} (hD : StrictAnti D) (hS : StrictMono S) {P Q : ℝ} (h : Ravn D S P Q) (p : ℝ) : D P = S P ∧ (0 < D p - S p ↔ p < P) := by
  refine ⟨h.1.trans h.2.symm, ?_⟩
  rw [sub_pos]; exact (zunaj hD hS h p).2.2
example := primanjkljaj (povp_pada (by norm_num)) (pon_raste (by norm_num)) trg_sub 30

/-- Primer 2, korak 1: subvencija doda 250 pri vsaki ceni; pri stari ceni nastane primanjkljaj.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#primer2-primanjkljaj
besedilo: »Pri stari ceni: $Q_D = 1450 - 20 \cdot 30 = 850$, $Q_S = 600$. Primanjkljaj je $850 - 600 = 250$ m²« -/
theorem primer2_primanjkljaj : (∀ P, povp 1450 20 P = povp 1200 20 P + 250) ∧ povp 1450 20 30 = 850 ∧ pon (-300) 30 30 = 600 ∧ povp 1450 20 30 - pon (-300) 30 30 = 250 :=
  ⟨fun P => by unfold povp; ring, by norm_num [povp], by norm_num [pon], by norm_num [povp, pon]⟩

/-- Primer 2, korak 2.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#primer2-cena
besedilo: »Novo ravnovesje: $1450 - 20P = -300 + 30P$, torej $1750 = 50P$ in $P^* = 35$ €/m².« -/
theorem primer2_cena (P : ℝ) : (povp 1450 20 P = pon (-300) 30 P ↔ 1450 - 20 * P = -300 + 30 * P) ∧ (1450 - 20 * P = -300 + 30 * P ↔ 1750 = 50 * P) ∧ (1750 = 50 * P ↔ P = 35) := by
  refine ⟨Iff.rfl, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Primer 2, korak 3.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#primer2-kolicina
besedilo: »$Q^* = 1450 - 20 \cdot 35 = 750$ m².« -/
theorem primer2_kolicina (P Q : ℝ) (h : Ravn (povp 1450 20) (pon (-300) 30) P Q) : Q = 1450 - 20 * 35 ∧ Q = 750 := by
  rw [rav (by norm_num)] at h; rw [h.2]; norm_num
example := primer2_kolicina 35 750 trg_sub

/-- Primer 2, odgovor: novo ravnovesje leži na nespremenjeni krivulji ponudbe, a ne na starem povpraševanju.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#primer2-odgovor
besedilo: »Odgovor: cena zraste na $35$ €/m², količina na $750$ m². Povpraševanje se je premaknilo, ponudba ne« -/
theorem primer2_odgovor (P Q : ℝ) (h : Ravn (povp 1450 20) (pon (-300) 30) P Q) : P = 35 ∧ Q = 750 ∧ pon (-300) 30 P = Q ∧ povp 1200 20 P ≠ Q := by
  have k := h.2
  rw [rav (by norm_num)] at h
  obtain ⟨rfl, rfl⟩ := h
  exact ⟨by norm_num, by norm_num, k, by norm_num [povp]⟩
example := primer2_odgovor 35 750 trg_sub

/-- Zamenjava P → P − 5 v ponudbi pomeni, da za vsako količino zahtevajo 5 več; novo ravnovesje je rešitev z isto krivuljo povpraševanja.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#dvig-za-pet
besedilo: »Dvig ponudbe za $5$: v $Q_S$ zamenjamo $P$ s $P - 5$. Nato $Q_D(P^*) = Q_S(P^*)$« -/
theorem dvig_za_pet (S D : ℝ → ℝ) (P Q : ℝ) : (dvig 5 S (P + 5) = Q ↔ S P = Q) ∧ ((∃ q, Ravn D (dvig 5 S) P q) ↔ D P = S (P - 5)) :=
  ⟨by unfold dvig; rw [add_sub_cancel_right], fun ⟨_, h1, h2⟩ => h1.trans h2.symm, fun h => ⟨_, rfl, h.symm⟩⟩

/-- Primer 3, korak 1: nova ponudba pri ceni P je stara ponudba pri P − 5.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#primer3-ponudba
besedilo: »Prodajalec, ki prejme $P$, se odloča tako, kot bi se prej pri ceni $P - 5$. Zato je $Q_S = -300 + 30(P - 5) = -450 + 30P$.« -/
theorem primer3_ponudba (P : ℝ) : dvig 5 (pon (-300) 30) P = -300 + 30 * (P - 5) ∧ dvig 5 (pon (-300) 30) P = -450 + 30 * P :=
  ⟨rfl, by unfold dvig pon; ring⟩

/-- pomozno -/
theorem les : dvig 5 (pon (-300) 30) = pon (-450) 30 := by rw [dvig_pon]; norm_num

/-- Primer 3, korak 2.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#primer3-cena
besedilo: »Izenačimo: $1200 - 20P = -450 + 30P$, torej $1650 = 50P$ in $P^* = 33$ €/m².« -/
theorem primer3_cena (P : ℝ) : (povp 1200 20 P = dvig 5 (pon (-300) 30) P ↔ 1200 - 20 * P = -450 + 30 * P) ∧ (1200 - 20 * P = -450 + 30 * P ↔ 1650 = 50 * P) ∧
    (1650 = 50 * P ↔ P = 33) := by
  refine ⟨by rw [les]; rfl, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- pomozno -/
theorem les_rav (P Q : ℝ) : Ravn (povp 1200 20) (dvig 5 (pon (-300) 30)) P Q ↔ P = 33 ∧ Q = 540 := by rw [les, rav (by norm_num)]; norm_num

/-- Primer 3, korak 3.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#primer3-kolicina
besedilo: »$Q^* = 1200 - 20 \cdot 33 = 540$ m².« -/
theorem primer3_kolicina (P Q : ℝ) (h : Ravn (povp 1200 20) (dvig 5 (pon (-300) 30)) P Q) : Q = 1200 - 20 * 33 ∧ Q = 540 := by
  rw [((les_rav P Q).1 h).2]; norm_num
example := primer3_kolicina 33 540 ((les_rav _ _).2 ⟨rfl, rfl⟩)

/-- Primer 3, korak 4: razlika med novo in staro ravnovesno ceno.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#primer3-sprememba
besedilo: »Sprememba cene: $33 - 30 = 3$ €/m².« -/
theorem primer3_sprememba (P Q P₀ Q₀ : ℝ) (h0 : Ravn (povp 1200 20) (pon (-300) 30) P₀ Q₀) (h : Ravn (povp 1200 20) (dvig 5 (pon (-300) 30)) P Q) :
    P - P₀ = 33 - 30 ∧ P - P₀ = 3 := by
  rw [((les_rav P Q).1 h).1, ((primer1_preverba P₀ Q₀).2.2.2.1 h0).1]; norm_num
example := primer3_sprememba 33 540 30 600 trg ((les_rav _ _).2 ⟨rfl, rfl⟩)

/-- Primer 3, odgovor: kupci plačajo 3 več, mizarjem po odbitku 5 ostane P − 5, to je 2 manj kot prej; prodaja pade s 600 na 540. Razlog (izguba kupcev) ni del izreka.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#primer3-odgovor
besedilo: »cena zraste le za $3$ €/m², ne za $5$. Preostala $2$ € nosijo mizarji« -/
theorem primer3_odgovor (P Q P₀ Q₀ : ℝ) (h0 : Ravn (povp 1200 20) (pon (-300) 30) P₀ Q₀) (h : Ravn (povp 1200 20) (dvig 5 (pon (-300) 30)) P Q) :
    P - P₀ = 3 ∧ P - P₀ ≠ 5 ∧ P₀ - (P - 5) = 2 ∧ Q₀ = 600 ∧ Q = 540 := by
  obtain ⟨a, b⟩ := (les_rav P Q).1 h
  obtain ⟨c, e⟩ := (primer1_preverba P₀ Q₀).2.2.2.1 h0
  rw [a, b, c, e]; norm_num
example := primer3_odgovor 33 540 30 600 trg ((les_rav _ _).2 ⟨rfl, rfl⟩)

/-- Primer 4, korak 1.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#primer4-enacba
besedilo: »Izenačimo: $1450 - 20P = -450 + 30P$, torej $1900 = 50P$.« -/
theorem primer4_enacba (P : ℝ) : (povp 1450 20 P = dvig 5 (pon (-300) 30) P ↔ 1450 - 20 * P = -450 + 30 * P) ∧ (1450 - 20 * P = -450 + 30 * P ↔ 1900 = 50 * P) := by
  refine ⟨by rw [les]; rfl, ?_⟩
  constructor <;> intro h <;> linarith

/-- pomozno -/
theorem oba_rav (P Q : ℝ) : Ravn (povp 1450 20) (dvig 5 (pon (-300) 30)) P Q ↔ P = 38 ∧ Q = 690 := by rw [les, rav (by norm_num)]; norm_num

/-- Primer 4, izid: vsak premik sam zviša ceno (na 35 oziroma 33); količino povpraševanje samo zviša za 150, ponudba sama pa zniža za 60, zato je večja kot prej.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#primer4-izid
besedilo: »$P^* = 38$ €/m² in $Q^* = 1450 - 20 \cdot 38 = 690$ m². Oba premika dvigujeta ceno, zato je ta zrasla izrazito. Količina je zrasla, ker jo je premik povpraševanja povečal bolj, kot jo je premik ponudbe zmanjšal.« -/
theorem primer4_izid (P Q : ℝ) (h : Ravn (povp 1450 20) (dvig 5 (pon (-300) 30)) P Q) : P = 38 ∧ Q = 1450 - 20 * 38 ∧ Q = 690 ∧
    ∀ P₀ Q₀ P₁ Q₁ P₂ Q₂, Ravn (povp 1200 20) (pon (-300) 30) P₀ Q₀ → Ravn (povp 1450 20) (pon (-300) 30) P₁ Q₁ → Ravn (povp 1200 20) (dvig 5 (pon (-300) 30)) P₂ Q₂ →
      P₀ < P₁ ∧ P₀ < P₂ ∧ P₀ < P ∧ Q₀ < Q ∧ Q₂ < Q₀ ∧ Q₀ - Q₂ < Q₁ - Q₀ := by
  obtain ⟨rfl, rfl⟩ := (oba_rav P Q).1 h
  refine ⟨rfl, by norm_num, rfl, fun P₀ Q₀ P₁ Q₁ P₂ Q₂ h0 h1 h2 => ?_⟩
  obtain ⟨rfl, rfl⟩ := (les_rav P₂ Q₂).1 h2
  rw [rav (by norm_num)] at h0 h1
  rw [h0.1, h0.2, h1.1, h1.2]; norm_num
example := (primer4_izid 38 690 ((oba_rav _ _).2 ⟨rfl, rfl⟩)).2.2.2 30 600 35 750 33 540 trg trg_sub ((les_rav _ _).2 ⟨rfl, rfl⟩)

/-! ## Pogoste napake in povzetek -/

/-- Dvig ponudbe na grafu pomeni pri vsaki ceni manj ponujenega.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#napaka-dvig
besedilo: »Ko se ponudba na grafu dvigne, je pri vsaki ceni ponujeno *manj*« -/
theorem napaka_dvig {S : ℝ → ℝ} (hS : StrictMono S) (t : ℝ) (ht : 0 < t) (P : ℝ) : dvig t S P < S P := hS (by linarith)
example := napaka_dvig (pon_raste (c := -300) (d := 30) (by norm_num)) 5 (by norm_num) 33

/-- Splošno (ne le v primeru 3): ob naraščajoči ponudbi in padajočem povpraševanju se cena pri dvigu ponudbe za t zviša za več kot 0 in za manj kot t.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#napaka-ves-strosek
besedilo: »cena dvigne le za del stroška« -/
theorem napaka_ves_strosek {D S : ℝ → ℝ} (hD : StrictAnti D) (hS : StrictMono S) (t : ℝ) (ht : 0 < t) {P Q P' Q' : ℝ} (h : Ravn D S P Q) (h' : Ravn D (dvig t S) P' Q') :
    0 < P' - P ∧ P' - P < t := by
  have e : S (P' - t) = D P' := h'.2.trans h'.1.symm
  have a : D P = S P := h.1.trans h.2.symm
  constructor <;> by_contra q <;> push Not at q
  · have := hD.antitone (show P' ≤ P by linarith); have := hS (show P' - t < P by linarith); linarith
  · have := hS.monotone (show P ≤ P' - t by linarith); have := hD (show P < P' by linarith); linarith
example := napaka_ves_strosek (povp_pada (by norm_num)) (pon_raste (by norm_num)) 5 (by norm_num) trg ((les_rav _ _).2 ⟨rfl, rfl⟩)

/-- Povzetek: predznak razlike nad ravnovesno ceno in pod njo.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#povzetek-ravnovesje
besedilo: »Tržno ravnovesje je cena $P^*$, pri kateri je $Q_D(P^*) = Q_S(P^*)$. Nad njo je presežek ponudbe, pod njo presežno povpraševanje.« -/
theorem povzetek_ravnovesje {D S : ℝ → ℝ} (hD : StrictAnti D) (hS : StrictMono S) {P Q : ℝ} (h : Ravn D S P Q) :
    (∀ p, D p = S p ↔ p = P) ∧ (∀ p, P < p → D p < S p) ∧ ∀ p, p < P → S p < D p :=
  ⟨fun p => (zunaj hD hS h p).1, fun p => (zunaj hD hS h p).2.1.2, fun p => (zunaj hD hS h p).2.2.2⟩
example := (povzetek_ravnovesje (povp_pada (by norm_num)) (pon_raste (by norm_num)) trg).2.1 35 (by norm_num)
example := (povzetek_ravnovesje (povp_pada (by norm_num)) (pon_raste (by norm_num)) trg).2.2 25 (by norm_num)

/-- Povzetek: smer spremembe pri premiku ene krivulje v desno.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#povzetek-premiki
besedilo: »Povpraševanje desno: $P$ in $Q$ zrasteta. Ponudba desno: $P$ pade, $Q$ zraste.« -/
theorem povzetek_premiki {D D' S S' : ℝ → ℝ} (hD : StrictAnti D) (hS : StrictMono S) (h1 : ∀ p, D p < D' p) (h2 : ∀ p, S p < S' p) {P Q P₁ Q₁ P₂ Q₂ : ℝ}
    (h : Ravn D S P Q) (k1 : Ravn D' S P₁ Q₁) (k2 : Ravn D S' P₂ Q₂) : (P < P₁ ∧ Q < Q₁) ∧ P₂ < P ∧ Q < Q₂ := ⟨povp_desno hD hS h1 h k1, pon_desno hD hS h2 h k2⟩
example := povzetek_premiki (povp_pada (a := 1200) (b := 20) (by norm_num)) (pon_raste (c := -300) (d := 30) (by norm_num)) (D' := povp 1450 20) (S' := pon 0 30)
  (fun p => by unfold povp; linarith) (fun p => by unfold pon; linarith) trg trg_sub trg_zaga

/-- Povzetek: izenačenje linearnih krivulj in zamenjava P → P − t.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#povzetek-dvig
besedilo: »dvig ponudbe za $t$ pomeni zamenjavo $P \to P - t$ v $Q_S$.« -/
theorem povzetek_dvig (t c d : ℝ) : dvig t (pon c d) = fun P => c + d * (P - t) := rfl

/-- Za izpit: potisk cene se bere iz predznaka: nad ravnovesjem je ponudba večja, pod njim povpraševanje; ravnovesje je definirano z enakostjo količin.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#izpit-definicija
besedilo: »definicijo tržnega ravnovesja $Q_D(P^*) = Q_S(P^*)$ ter kaj sta presežek ponudbe in presežno povpraševanje« -/
theorem izpit_definicija {D S : ℝ → ℝ} (hD : StrictAnti D) (hS : StrictMono S) (P : ℝ) (h : D P = S P) :
    Ravn D S P (D P) ∧ (∀ p, 0 < S p - D p ↔ P < p) ∧ ∀ p, 0 < D p - S p ↔ p < P := by
  have k : Ravn D S P (D P) := ⟨rfl, h.symm⟩
  exact ⟨k, fun p => by rw [sub_pos]; exact (zunaj hD hS k p).2.1, fun p => by rw [sub_pos]; exact (zunaj hD hS k p).2.2⟩
example := izpit_definicija (D := povp 1200 20) (S := pon (-300) 30) (povp_pada (by norm_num)) (pon_raste (by norm_num)) 30 (by norm_num [povp, pon])

/-! ## Splošni linearni krivulji (naloga 2) -/

/-- Delitev stroška t: nova cena, sprememba cene kupcev, prodajalcev in količine.
pomozno -/
theorem delitev {a b c d t P Q P₁ Q₁ : ℝ} (hb : 0 < b) (hd : 0 < d) (h : Ravn (povp a b) (pon c d) P Q) (h1 : Ravn (povp a b) (dvig t (pon c d)) P₁ Q₁) :
    P₁ = (a - c + d * t) / (b + d) ∧ P₁ - P = d / (b + d) * t ∧ (P₁ - t) - P = -(b / (b + d)) * t ∧ Q₁ - Q = -(b * d / (b + d)) * t := by
  have p : 0 < b + d := add_pos hb hd
  rw [dvig_pon, rav p] at h1
  rw [rav p] at h
  rw [h.1, h.2, h1.1, h1.2]
  refine ⟨by ring, ?_, ?_, ?_⟩ <;> field_simp <;> ring

/-- pomozno -/
theorem les_z : Ravn (povp 1200 20) (dvig 5 (pon (-300) 30)) 33 540 := (les_rav _ _).2 ⟨rfl, rfl⟩

/-- Za izpit: ravnovesje linearnih krivulj in deleža stroška (kupci d/(b+d), prodajalci b/(b+d)).
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#izpit-linearni
besedilo: »izpeljavo $P^* = \dfrac{a - c}{b + d}$ in $Q^* = \dfrac{ad + bc}{b + d}$ za linearni krivulji ter delitev stroška $t$ med kupce in prodajalce.« -/
theorem izpit_linearni {a b c d t P Q P₁ Q₁ : ℝ} (hb : 0 < b) (hd : 0 < d) (h : Ravn (povp a b) (pon c d) P Q) (h1 : Ravn (povp a b) (dvig t (pon c d)) P₁ Q₁) :
    P = (a - c) / (b + d) ∧ Q = (a * d + b * c) / (b + d) ∧ P₁ - P = d / (b + d) * t ∧ P - (P₁ - t) = b / (b + d) * t := by
  have k := delitev hb hd h h1
  have r := (rav (add_pos hb hd) P Q).1 h
  exact ⟨r.1, r.2, k.2.1, by linarith [k.2.2.1]⟩
example := izpit_linearni (by norm_num) (by norm_num) trg les_z

/-- Naloga 2, korak 1.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga2-cena
besedilo: »Ravnovesni pogoj: $a - bP^* = c + dP^*$. Člene s $P^*$ zberemo: $a - c = (b + d)P^*$, torej $P^* = \dfrac{a - c}{b + d}$.« -/
theorem naloga2_cena (a b c d P : ℝ) (hb : 0 < b) (hd : 0 < d) : (povp a b P = pon c d P ↔ a - b * P = c + d * P) ∧ (a - b * P = c + d * P ↔ a - c = (b + d) * P) ∧
    (a - c = (b + d) * P ↔ P = (a - c) / (b + d)) := by
  refine ⟨Iff.rfl, ⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩
  rw [eq_div_iff (add_pos hb hd).ne']; constructor <;> intro h <;> linarith
example := naloga2_cena 1200 20 (-300) 30 30 (by norm_num) (by norm_num)

/-- Naloga 2, korak 2.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga2-kolicina
besedilo: »Vstavimo v povpraševanje: $Q^* = a - b\,\dfrac{a - c}{b + d} = \dfrac{a(b + d) - b(a - c)}{b + d} = \dfrac{ad + bc}{b + d}$.« -/
theorem naloga2_kolicina (a b c d P Q : ℝ) (hb : 0 < b) (hd : 0 < d) (h : Ravn (povp a b) (pon c d) P Q) : Q = a - b * ((a - c) / (b + d)) ∧
    Q = (a * (b + d) - b * (a - c)) / (b + d) ∧ Q = (a * d + b * c) / (b + d) := by
  have p := (add_pos hb hd).ne'
  rw [((rav (add_pos hb hd) P Q).1 h).2]
  exact ⟨by field_simp; ring, by ring, rfl⟩
example := naloga2_kolicina 1200 20 (-300) 30 30 600 (by norm_num) (by norm_num) trg

/-- Naloga 2, korak 3; pri c ≥ 0 in a > c drugi pogoj sledi iz prvega (b, d > 0), pri c < 0 ne vedno (zgled a = 1, b = 5, c = −1, d = 1).
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga2-predznaka
besedilo: »Ker je $b + d > 0$, je $P^* > 0$ natanko tedaj, ko je $a > c$, in $Q^* > 0$ natanko tedaj, ko je $ad + bc > 0$. Drugi pogoj je pomemben, kadar je $c < 0$.« -/
theorem naloga2_predznaka (b d : ℝ) (hb : 0 < b) (hd : 0 < d) : 0 < b + d ∧ (∀ a c P Q : ℝ, Ravn (povp a b) (pon c d) P Q → (0 < P ↔ c < a) ∧ (0 < Q ↔ 0 < a * d + b * c)) ∧
    (∀ a c : ℝ, 0 ≤ c → c < a → 0 < a * d + b * c) ∧ ((-1 : ℝ) < 1 ∧ ¬ (0 : ℝ) < 1 * 1 + 5 * (-1)) := by
  have p := add_pos hb hd
  refine ⟨p, fun a c P Q h => ?_, fun a c hc h => ?_, by norm_num⟩
  · rw [((rav p P Q).1 h).1, ((rav p P Q).1 h).2, div_pos_iff_of_pos_right p, div_pos_iff_of_pos_right p, sub_pos]; exact ⟨Iff.rfl, Iff.rfl⟩
  · have := mul_pos (hc.trans_lt h) hd; have := mul_nonneg hb.le hc; linarith
example := (naloga2_predznaka 20 30 (by norm_num) (by norm_num)).2.1 1200 (-300) 30 600 trg
example := (naloga2_predznaka 20 30 (by norm_num) (by norm_num)).2.2.1 1200 5 (by norm_num) (by norm_num)

/-- Naloga 2, korak 4.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga2-dvig
besedilo: »Dvig ponudbe za $t$: prodajalec se pri ceni $P$ odloča kot prej pri $P - t$, zato $Q_S = c + d(P - t)$, kar pomeni $c \to c - dt$.« -/
theorem naloga2_dvig (c d t : ℝ) : (∀ P, dvig t (pon c d) P = pon c d (P - t) ∧ dvig t (pon c d) P = c + d * (P - t)) ∧ dvig t (pon c d) = pon (c - d * t) d :=
  ⟨fun _ => ⟨rfl, rfl⟩, dvig_pon t c d⟩

/-- Naloga 2, korak 5.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga2-kupci
besedilo: »Nova cena: $P_1 = \dfrac{a - c + dt}{b + d}$. Kupci plačajo za $\Delta P = P_1 - P^* = \dfrac{d}{b + d}\,t$ več.« -/
theorem naloga2_kupci {a b c d t P Q P₁ Q₁ : ℝ} (hb : 0 < b) (hd : 0 < d) (h : Ravn (povp a b) (pon c d) P Q) (h1 : Ravn (povp a b) (dvig t (pon c d)) P₁ Q₁) :
    P₁ = (a - c + d * t) / (b + d) ∧ P₁ - P = d / (b + d) * t := ⟨(delitev hb hd h h1).1, (delitev hb hd h h1).2.1⟩
example := naloga2_kupci (by norm_num) (by norm_num) trg les_z

/-- Naloga 2, korak 6: prodajalcem ostane P₁ − t.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga2-prodajalci
besedilo: »Prodajalci obdržijo $P_1 - t$. Sprememba je $\Delta P - t = \dfrac{d - (b + d)}{b + d}\,t = -\dfrac{b}{b + d}\,t$.« -/
theorem naloga2_prodajalci {a b c d t P Q P₁ Q₁ : ℝ} (hb : 0 < b) (hd : 0 < d) (h : Ravn (povp a b) (pon c d) P Q) (h1 : Ravn (povp a b) (dvig t (pon c d)) P₁ Q₁) :
    (P₁ - t) - P = (P₁ - P) - t ∧ (P₁ - P) - t = (d - (b + d)) / (b + d) * t ∧ (P₁ - P) - t = -(b / (b + d)) * t := by
  have k := (delitev hb hd h h1).2.2.1
  have e : (P₁ - P) - t = -(b / (b + d)) * t := by linarith
  exact ⟨by ring, by rw [e]; ring, e⟩
example := naloga2_prodajalci (by norm_num) (by norm_num) trg les_z

/-- Naloga 2, korak 7: obe točki ležita na isti krivulji povpraševanja.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga2-sprememba-kolicine
besedilo: »Količina se giblje po krivulji povpraševanja: $\Delta Q = -b\,\Delta P = -\dfrac{bd}{b + d}\,t$.« -/
theorem naloga2_sprememba_kolicine {a b c d t P Q P₁ Q₁ : ℝ} (hb : 0 < b) (hd : 0 < d) (h : Ravn (povp a b) (pon c d) P Q)
    (h1 : Ravn (povp a b) (dvig t (pon c d)) P₁ Q₁) : povp a b P = Q ∧ povp a b P₁ = Q₁ ∧ Q₁ - Q = -b * (P₁ - P) ∧ Q₁ - Q = -(b * d / (b + d)) * t := by
  refine ⟨h.1, h1.1, ?_, (delitev hb hd h h1).2.2.2⟩
  rw [← h.1, ← h1.1]; unfold povp; ring
example := naloga2_sprememba_kolicine (by norm_num) (by norm_num) trg les_z

/-- Naloga 2, korak 8: deleža sta med 0 in 1, njuna vsota je 1; vse štiri mejne vrednosti deležev (b → 0⁺ in d → ∞: kupci vse; b → ∞ in d → 0⁺: prodajalci vse).
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga2-meje
besedilo: »Deleža $\dfrac{d}{b + d}$ in $\dfrac{b}{b + d}$ sta med $0$ in $1$ in se seštejeta v $1$. Kupci nosijo ves strošek, ko gre $b \to 0$ (povpraševana količina se na ceno ne odziva) ali ko gre $d \to \infty$ (prodajalci pri isti ceni ponudijo poljubno količino). Prodajalci nosijo ves strošek, ko gre $b \to \infty$ ali $d \to 0$.« -/
theorem naloga2_meje {b d : ℝ} (hb : 0 < b) (hd : 0 < d) : (0 < d / (b + d) ∧ d / (b + d) < 1) ∧ (0 < b / (b + d) ∧ b / (b + d) < 1) ∧ d / (b + d) + b / (b + d) = 1 ∧
    Tendsto (fun x => d / (x + d)) (𝓝[>] 0) (𝓝 1) ∧ Tendsto (fun y => y / (b + y)) atTop (𝓝 1) ∧
    Tendsto (fun x => x / (x + d)) atTop (𝓝 1) ∧ Tendsto (fun y => b / (b + y)) (𝓝[>] 0) (𝓝 1) := by
  have p := add_pos hb hd
  have k : ∀ u : ℝ, 0 < u → Tendsto (fun x : ℝ => u / (x + u)) (𝓝[>] 0) (𝓝 1) := fun u hu => by
    have : ContinuousAt (fun x : ℝ => u / (x + u)) 0 := by
      refine continuousAt_const.div (by fun_prop) (by rw [zero_add]; exact hu.ne')
    have := this.tendsto
    rw [zero_add, div_self hu.ne'] at this
    exact this.mono_left nhdsWithin_le_nhds
  have l : ∀ u : ℝ, 0 < u → Tendsto (fun x : ℝ => x / (x + u)) atTop (𝓝 1) := fun u hu => by
    have a : Tendsto (fun x : ℝ => 1 - u / (x + u)) atTop (𝓝 (1 - 0)) := tendsto_const_nhds.sub (tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_right _ _ tendsto_id))
    rw [sub_zero] at a
    refine a.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with x hx
    field_simp; ring
  refine ⟨⟨by positivity, by rw [div_lt_one p]; linarith⟩, ⟨by positivity, by rw [div_lt_one p]; linarith⟩, by field_simp; ring, k d hd, ?_, l d hd, ?_⟩
  · simpa only [add_comm] using l b hb
  · simpa only [add_comm] using k b hb
example := naloga2_meje (b := 20) (d := 30) (by norm_num) (by norm_num)

/-- Naloga 2, korak 9: splošna obrazca na podatkih primera 3 data isto kot neposredni račun (33 in 540).
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga2-preizkus
besedilo: »$\Delta P = \frac{30}{50} \cdot 5 = 3$ in $\Delta Q = -\frac{20 \cdot 30}{50} \cdot 5 = -60$, kar se ujema s $33$ €/m² in $540$ m².« -/
theorem naloga2_preizkus (P Q P₁ Q₁ : ℝ) (h : Ravn (povp 1200 20) (pon (-300) 30) P Q) (h1 : Ravn (povp 1200 20) (dvig 5 (pon (-300) 30)) P₁ Q₁) :
    P₁ - P = 30 / 50 * 5 ∧ P₁ - P = 3 ∧ Q₁ - Q = -(20 * 30 / 50) * 5 ∧ Q₁ - Q = -60 ∧ P₁ = 33 ∧ Q₁ = 540 := by
  obtain ⟨-, a, -, b⟩ := delitev (by norm_num) (by norm_num) h h1
  obtain ⟨e, f⟩ := (les_rav P₁ Q₁).1 h1
  exact ⟨by rw [a]; norm_num, by rw [a]; norm_num, by rw [b]; norm_num, by rw [b]; norm_num, e, f⟩
example := naloga2_preizkus 30 600 33 540 trg les_z

/-! ## Naloga 1 (peleti) -/

/-- Naloga 1, korak 1.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga1-cena
besedilo: »Izenačimo: $2400 - 8P = -600 + 12P$, torej $3000 = 20P$ in $P^* = 150$ €/t.« -/
theorem naloga1_cena (P : ℝ) : (povp 2400 8 P = pon (-600) 12 P ↔ 2400 - 8 * P = -600 + 12 * P) ∧ (2400 - 8 * P = -600 + 12 * P ↔ 3000 = 20 * P) ∧ (3000 = 20 * P ↔ P = 150) := by
  refine ⟨Iff.rfl, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- pomozno -/
theorem pa (P Q : ℝ) : Ravn (povp 2400 8) (pon (-600) 12) P Q ↔ P = 150 ∧ Q = 1200 := by rw [rav (by norm_num)]; norm_num
/-- pomozno -/
theorem pel : dvig 25 (pon (-600) 12) = pon (-900) 12 := by rw [dvig_pon]; norm_num
/-- pomozno -/
theorem pb (P Q : ℝ) : Ravn (povp 2400 8) (dvig 25 (pon (-600) 12)) P Q ↔ P = 165 ∧ Q = 1080 := by rw [pel, rav (by norm_num)]; norm_num

/-- Naloga 1, korak 2.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga1-kolicina
besedilo: »Količina: $Q^* = 2400 - 8 \cdot 150 = 1200$ t.« -/
theorem naloga1_kolicina (P Q : ℝ) (h : Ravn (povp 2400 8) (pon (-600) 12) P Q) : Q = 2400 - 8 * 150 ∧ Q = 1200 := by rw [((pa P Q).1 h).2]; norm_num
example := naloga1_kolicina 150 1200 ((pa _ _).2 ⟨rfl, rfl⟩)

/-- Naloga 1, korak 3: ponudba po dajatvi.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga1-dajatev
besedilo: »Dajatev dvigne ponudbo za $25$: $Q_S = -600 + 12(P - 25) = -900 + 12P$.« -/
theorem naloga1_dajatev (P : ℝ) : dvig 25 (pon (-600) 12) P = -600 + 12 * (P - 25) ∧ dvig 25 (pon (-600) 12) P = -900 + 12 * P := ⟨rfl, by rw [pel]; rfl⟩

/-- Naloga 1, korak 4.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga1-nova-cena
besedilo: »Za novo ravnovesje izenačimo: $2400 - 8P = -900 + 12P$, torej $3300 = 20P$ in $P^* = 165$ €/t.« -/
theorem naloga1_nova_cena (P : ℝ) : (povp 2400 8 P = dvig 25 (pon (-600) 12) P ↔ 2400 - 8 * P = -900 + 12 * P) ∧ (2400 - 8 * P = -900 + 12 * P ↔ 3300 = 20 * P) ∧
    (3300 = 20 * P ↔ P = 165) := by
  refine ⟨by rw [pel]; rfl, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Naloga 1, korak 5.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga1-nova-kolicina
besedilo: »Količina: $Q^* = 2400 - 8 \cdot 165 = 1080$ t.« -/
theorem naloga1_nova_kolicina (P Q : ℝ) (h : Ravn (povp 2400 8) (dvig 25 (pon (-600) 12)) P Q) : Q = 2400 - 8 * 165 ∧ Q = 1080 := by rw [((pb P Q).1 h).2]; norm_num
example := naloga1_nova_kolicina 165 1080 ((pb _ _).2 ⟨rfl, rfl⟩)

/-- Naloga 1, korak 6: delitev dajatve iz obeh ravnovesij; delež kupcev je enak d/(b + d) za b = 8, d = 12.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga1-delitev
besedilo: »Proizvajalci obdržijo $165 - 25 = 140$ €/t. Kupci plačajo $165 - 150 = 15$ €/t več, proizvajalci dobijo $150 - 140 = 10$ €/t manj. Kupci nosijo $\frac{15}{25} = 0{,}6$ dajatve, kar je ravno $\frac{d}{b + d} = \frac{12}{20}$.« -/
theorem naloga1_delitev (P Q P₁ Q₁ : ℝ) (h : Ravn (povp 2400 8) (pon (-600) 12) P Q) (h1 : Ravn (povp 2400 8) (dvig 25 (pon (-600) 12)) P₁ Q₁) :
    P₁ - 25 = 140 ∧ P₁ - P = 15 ∧ P - (P₁ - 25) = 10 ∧ (P₁ - P) / 25 = 0.6 ∧ (P₁ - P) / 25 = 12 / (8 + 12) ∧ (12 / (8 + 12) : ℝ) = 12 / 20 := by
  rw [((pa P Q).1 h).1, ((pb P₁ Q₁).1 h1).1]; norm_num
example := naloga1_delitev 150 1200 165 1080 ((pa _ _).2 ⟨rfl, rfl⟩) ((pb _ _).2 ⟨rfl, rfl⟩)

/-- Naloga 1, korak 7: 25 € na vsako prodano tono.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga1-prihodek
besedilo: »Prihodek države: $25 \cdot 1080 = 27000$ € na teden.« -/
theorem naloga1_prihodek (P Q : ℝ) (h : Ravn (povp 2400 8) (dvig 25 (pon (-600) 12)) P Q) : 25 * Q = 25 * 1080 ∧ 25 * Q = 27000 := by rw [((pb P Q).1 h).2]; norm_num
example := naloga1_prihodek 165 1080 ((pb _ _).2 ⟨rfl, rfl⟩)

/-- Naloga 1, korak 8.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga1-c-cena
besedilo: »Za (c) mora ponudba dati $1200$ t: $-900 + 12P = 1200$, torej $12P = 2100$ in $P = 175$ €/t.« -/
theorem naloga1_c_cena (P : ℝ) : (dvig 25 (pon (-600) 12) P = 1200 ↔ -900 + 12 * P = 1200) ∧ (-900 + 12 * P = 1200 ↔ 12 * P = 2100) ∧ (12 * P = 2100 ↔ P = 175) := by
  refine ⟨by rw [pel]; rfl, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Naloga 1, korak 9: za povpraševanje, večje za Δa pri vsaki ceni, je ravnovesna količina 1200 natanko pri Δa = 200 in ceni 175.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga1-c-premik
besedilo: »Pri tej ceni mora biti tudi povpraševana količina $1200$: $2400 + \Delta a - 8 \cdot 175 = 1200$, torej $\Delta a = 1200 - 2400 + 1400 = 200$ t.« -/
theorem naloga1_c_premik (P A : ℝ) : (povp (2400 + A) 8 175 = 1200 ↔ 2400 + A - 8 * 175 = 1200) ∧ (2400 + A - 8 * 175 = 1200 ↔ A = 1200 - 2400 + 1400) ∧ (1200 - 2400 + 1400 : ℝ) = 200 ∧
    (Ravn (fun p => povp 2400 8 p + A) (dvig 25 (pon (-600) 12)) P 1200 ↔ P = 175 ∧ A = 200) := by
  refine ⟨Iff.rfl, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, ?_⟩
  rw [pel]; unfold Ravn povp pon
  constructor
  · rintro ⟨h1, h2⟩; have : P = 175 := by linarith
    subst this; exact ⟨rfl, by linarith⟩
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Naloga 1, korak 10.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga1-d-kolicini
besedilo: »Za (d) je povpraševanje $Q_D = 2600 - 8P$. Pri $P = 150$: $Q_D = 2600 - 8 \cdot 150 = 1400$ t, $Q_S = -900 + 12 \cdot 150 = 900$ t.« -/
theorem naloga1_d_kolicini : (∀ P, povp 2400 8 P + 200 = 2600 - 8 * P) ∧ povp 2400 8 150 + 200 = 1400 ∧ dvig 25 (pon (-600) 12) 150 = -900 + 12 * 150 ∧ dvig 25 (pon (-600) 12) 150 = 900 := by
  rw [pel]; exact ⟨fun P => by unfold povp; ring, by norm_num [povp], rfl, by norm_num [pon]⟩

/-- Naloga 1, korak 11.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga1-d-prodaja
besedilo: »Proda se manjša izmed obeh količin, torej $900$ t. Primanjkljaj je $1400 - 900 = 500$ t.« -/
theorem naloga1_d_prodaja : min (povp 2400 8 150 + 200) (dvig 25 (pon (-600) 12) 150) = 900 ∧ povp 2400 8 150 + 200 - dvig 25 (pon (-600) 12) 150 = 500 := by
  rw [naloga1_d_kolicini.2.1, naloga1_d_kolicini.2.2.2]; norm_num

/-- Naloga 1, odgovor: vsi izidi iz podatkov (povpraševanje 2400 − 8P, ponudba −600 + 12P, dajatev 25, premik A, omejitev cene na ravnovesno ceno P iz (a)).
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga1-odgovor
besedilo: »Odgovor: (a) $150$ €/t in $1200$ t; (b) $165$ €/t in $1080$ t, proizvajalci obdržijo $140$ €/t, kupci nosijo $15$ € in proizvajalci $10$ € dajatve, država dobi $27000$ € na teden; (c) $\Delta a = 200$ t, cena je $175$ €/t; (d) proda se $900$ t, primanjkljaj je $500$ t.« -/
theorem naloga1_odgovor (P Q P₁ Q₁ P₂ A : ℝ) (h : Ravn (povp 2400 8) (pon (-600) 12) P Q) (h1 : Ravn (povp 2400 8) (dvig 25 (pon (-600) 12)) P₁ Q₁)
    (h2 : Ravn (fun p => povp 2400 8 p + A) (dvig 25 (pon (-600) 12)) P₂ Q) : (P = 150 ∧ Q = 1200) ∧ (P₁ = 165 ∧ Q₁ = 1080 ∧ P₁ - 25 = 140 ∧ P₁ - P = 15 ∧ P - (P₁ - 25) = 10 ∧ 25 * Q₁ = 27000) ∧
    (A = 200 ∧ P₂ = 175) ∧ min (povp 2400 8 P + A) (dvig 25 (pon (-600) 12) P) = 900 ∧ povp 2400 8 P + A - dvig 25 (pon (-600) 12) P = 500 := by
  obtain ⟨rfl, rfl⟩ := (pa P Q).1 h
  obtain ⟨rfl, rfl⟩ := (pb P₁ Q₁).1 h1
  obtain ⟨rfl, rfl⟩ := (naloga1_c_premik P₂ A).2.2.2.1 h2
  exact ⟨⟨rfl, rfl⟩, by norm_num, ⟨rfl, rfl⟩, naloga1_d_prodaja⟩
example := naloga1_odgovor 150 1200 165 1080 175 200 ((pa _ _).2 ⟨rfl, rfl⟩) ((pb _ _).2 ⟨rfl, rfl⟩) ((naloga1_c_premik _ _).2.2.2.2 ⟨rfl, rfl⟩)

/-! ## Naloga 3 (kombinacije premikov pri linearnih krivuljah) -/

/-- Premika povpraševanja za A in ponudbe za C (dodana količina pri vsaki ceni).
pomozno -/
theorem premika {a b c d A C P Q P₁ Q₁ : ℝ} (hb : 0 < b) (hd : 0 < d) (h : Ravn (povp a b) (pon c d) P Q) (h1 : Ravn (povp (a + A) b) (pon (c + C) d) P₁ Q₁) :
    P₁ - P = (A - C) / (b + d) ∧ Q₁ - Q = (d * A + b * C) / (b + d) := by
  have p : 0 < b + d := add_pos hb hd
  rw [rav p] at h h1
  rw [h.1, h.2, h1.1, h1.2]; constructor <;> ring

/-- pomozno -/
theorem premika_zn {a b c d A C P Q P₁ Q₁ : ℝ} (hb : 0 < b) (hd : 0 < d) (h : Ravn (povp a b) (pon c d) P Q) (h1 : Ravn (povp (a + A) b) (pon (c + C) d) P₁ Q₁) :
    (P < P₁ ↔ C < A) ∧ (P₁ = P ↔ A = C) ∧ (Q < Q₁ ↔ 0 < d * A + b * C) ∧ (Q₁ < Q ↔ d * A + b * C < 0) := by
  have p : 0 < b + d := add_pos hb hd
  obtain ⟨e, f⟩ := premika hb hd h h1
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [← sub_pos, e, div_pos_iff_of_pos_right p, sub_pos]
  · rw [← sub_eq_zero, e, div_eq_zero_iff, or_iff_left p.ne', sub_eq_zero]
  · rw [← sub_pos, f, div_pos_iff_of_pos_right p]
  · rw [← sub_neg, f, div_lt_iff₀ p, zero_mul]

/-- pomozno -/
theorem trg_oba : Ravn (povp (1200 + 100) 20) (pon (-300 + 50) 30) 31 680 := by constructor <;> norm_num [povp, pon]

/-- Naloga 3 (a), linearni krivulji: cena in količina zrasteta natanko tedaj, ko je premik povpraševanja A večji od premika ponudbe C in d·A > −b·C. Povpraševanje se pri tem vedno premakne desno;
pri mirujoči ponudbi (C = 0) zadošča A > 0.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga3-a
besedilo: »Višja cena in večja količina: povpraševanje desno pri mirujoči ponudbi; ali oba premika hkrati, če premik povpraševanja desno prevlada nad premikom ponudbe (desno ali levo)« -/
theorem naloga3_a {a b c d A C P Q P₁ Q₁ : ℝ} (hb : 0 < b) (hd : 0 < d) (h : Ravn (povp a b) (pon c d) P Q) (h1 : Ravn (povp (a + A) b) (pon (c + C) d) P₁ Q₁) :
    (P < P₁ ∧ Q < Q₁ ↔ C < A ∧ -(b * C) < d * A) ∧ (P < P₁ ∧ Q < Q₁ → 0 < A) ∧ (C = 0 → (P < P₁ ∧ Q < Q₁ ↔ 0 < A)) := by
  obtain ⟨e, -, f, -⟩ := premika_zn hb hd h h1
  rw [e, f]
  refine ⟨⟨fun k => ⟨k.1, by linarith [k.2]⟩, fun k => ⟨k.1, by linarith [k.2]⟩⟩, fun k => ?_, ?_⟩
  · by_contra q; push Not at q; nlinarith [k.1, k.2]
  · rintro rfl; rw [mul_zero, add_zero]; exact ⟨fun k => k.1, fun k => ⟨k, mul_pos hd k⟩⟩
example := (naloga3_a (by norm_num) (by norm_num) trg trg_oba).2.1 (by norm_num)
example := (naloga3_a (A := 250) (C := 0) (P₁ := 35) (Q₁ := 750) (by norm_num) (by norm_num) trg (by constructor <;> norm_num [povp, pon])).2.2 rfl

/-- Naloga 3 (b), linearni krivulji: višja cena in manjša količina zahtevata premik ponudbe levo (C < 0); pri vsakem takem premiku zadošča dovolj majhen premik povpraševanja v katerokoli smer
(tudi A = 0).
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga3-b
besedilo: »Višja cena in manjša količina: ponudba levo pri mirujočem povpraševanju; ali ponudba levo in dovolj majhen premik povpraševanja v katerokoli smer.« -/
theorem naloga3_b {a b c d C P Q : ℝ} (hb : 0 < b) (hd : 0 < d) (h : Ravn (povp a b) (pon c d) P Q) :
    (∀ A P₁ Q₁, Ravn (povp (a + A) b) (pon (c + C) d) P₁ Q₁ → P < P₁ ∧ Q₁ < Q → C < 0) ∧
      (C < 0 → ∃ e > 0, ∀ A P₁ Q₁, |A| < e → Ravn (povp (a + A) b) (pon (c + C) d) P₁ Q₁ → P < P₁ ∧ Q₁ < Q) := by
  refine ⟨fun A P₁ Q₁ h1 k => ?_, fun hC => ⟨min (-C) (b * -C / d), lt_min (by linarith) (div_pos (mul_pos hb (by linarith)) hd), fun A P₁ Q₁ hA h1 => ?_⟩⟩
  · obtain ⟨e, -, -, f⟩ := premika_zn hb hd h h1
    rw [e, f] at k
    by_contra q; push Not at q; nlinarith [k.1, k.2]
  · obtain ⟨e, -, -, f⟩ := premika_zn hb hd h h1
    rw [e, f]
    obtain ⟨x, y⟩ := lt_min_iff.1 hA
    rw [lt_div_iff₀ hd] at y
    have := abs_lt.1 x
    refine ⟨by linarith, ?_⟩
    have := mul_le_mul_of_nonneg_right (le_abs_self A) hd.le
    linarith
example := (naloga3_b (C := -150) (by norm_num) (by norm_num) trg).1 0 33 540 (by constructor <;> norm_num [povp, pon]) (by norm_num)
example := (naloga3_b (C := -150) (by norm_num) (by norm_num) trg).2 (by norm_num)

/-- pomozno -/
theorem premik_obeh {D' S' D S : ℝ → ℝ} (hD : StrictAnti D') (hS : StrictMono S') {P Q P₁ Q₁ : ℝ} (h : Ravn D S P Q) (h1 : Ravn D' S' P₁ Q₁) :
    (P₁ = P ∧ Q < Q₁) ↔ (D' P - D P = S' P - S P ∧ 0 < D' P - D P) := by
  obtain ⟨a, b⟩ := h; obtain ⟨a', b'⟩ := h1
  constructor
  · rintro ⟨rfl, k⟩; constructor <;> linarith
  · rintro ⟨k, l⟩
    have : P₁ = P := by
      rcases lt_trichotomy P₁ P with q | q | q
      · have := hD q; have := hS q; linarith
      · exact q
      · have := hD q; have := hS q; linarith
    subst this; exact ⟨rfl, by linarith⟩

/-- Naloga 3 (c): pri linearnih krivuljah nespremenjena cena in večja količina natanko pri enakih premikih obeh krivulj desno (ΔA = ΔC > 0). Splošno, za strogo padajoče novo povpraševanje
in strogo naraščajočo novo ponudbo: natanko tedaj, ko sta pri stari ceni obe količini večji za enako pozitivno število.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#naloga3-c
besedilo: »(c) Nespremenjena cena in večja količina: obe krivulji desno, in to za enako količino pri stari ceni. Pri linearnih krivuljah to pomeni $\Delta a = \Delta c$, saj je $P^* = \dfrac{a - c}{b + d}$ odvisna le od razlike $a - c$.« -/
theorem naloga3_c {a b c d A C P Q P₁ Q₁ : ℝ} (hb : 0 < b) (hd : 0 < d) (h : Ravn (povp a b) (pon c d) P Q) (h1 : Ravn (povp (a + A) b) (pon (c + C) d) P₁ Q₁) :
    (P₁ = P ∧ Q < Q₁ ↔ A = C ∧ 0 < A ∧ 0 < C) ∧ P = (a - c) / (b + d) ∧ P₁ = ((a + A) - (c + C)) / (b + d) ∧
      ∀ D S D' S' : ℝ → ℝ, StrictAnti D' → StrictMono S' → ∀ P Q P₁ Q₁, Ravn D S P Q → Ravn D' S' P₁ Q₁ →
        (P₁ = P ∧ Q < Q₁ ↔ D' P - D P = S' P - S P ∧ 0 < D' P - D P) := by
  obtain ⟨-, e, f, -⟩ := premika_zn hb hd h h1
  refine ⟨?_, ((rav (add_pos hb hd) _ _).1 h).1, ((rav (add_pos hb hd) _ _).1 h1).1, fun D S D' S' hD hS P Q P₁ Q₁ h h1 => premik_obeh hD hS h h1⟩
  rw [e, f]
  constructor
  · rintro ⟨rfl, k⟩; rw [← add_mul] at k
    have : 0 < A := by by_contra q; push Not at q; nlinarith
    exact ⟨rfl, this, this⟩
  · rintro ⟨rfl, k, -⟩; exact ⟨rfl, by positivity⟩
example := naloga3_c (by norm_num) (by norm_num) trg trg_oba
example := ((naloga3_c (by norm_num) (by norm_num) trg trg_oba).2.2.2 (povp 1200 20) (pon (-300) 30) (povp 1350 20) (pon (-150) 30) (fun x y h => by simp only [povp]; linarith)
  (fun x y h => by simp only [pon]; linarith) 30 600 30 750 trg (by constructor <;> norm_num [povp, pon])).2 (by norm_num [povp, pon])

/-! ## Drugače in Preveri se -/

/-- Na sliki: premik D vzporedno v desno da novo presečišče (750, 35), višje in bolj desno.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#slika-subvencija
besedilo: »premakneš D vzporedno v desno. Novo presečišče leži više in bolj desno: $(750, 35)$.« -/
theorem slika_subvencija (P Q : ℝ) (h : Ravn (fun p => povp 1200 20 p + 250) (pon (-300) 30) P Q) : Q = 750 ∧ P = 35 ∧ 30 < P ∧ 600 < Q := by
  have e : (fun p => povp 1200 20 p + 250) = povp 1450 20 := by funext p; unfold povp; ring
  rw [e, rav (by norm_num)] at h; rw [h.1, h.2]; norm_num
example := slika_subvencija 35 750 (by constructor <;> norm_num [povp, pon])

/-- Na sliki: premik S navzgor za 5 da presečišče (540, 33); pri količini 600 bi nova ponudba zahtevala 35.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#slika-les
besedilo: »premakneš S navzgor za $5$. Novo presečišče leži više in bolj levo: $(540, 33)$. Pri stari količini $600$ bi prodajalci zdaj zahtevali $35$ €/m², a nova cena te višine ne doseže, zato je dvig manjši od $5$.« -/
theorem slika_les (P Q : ℝ) (h : Ravn (povp 1200 20) (dvig 5 (pon (-300) 30)) P Q) :
    Q = 540 ∧ P = 33 ∧ 30 < P ∧ Q < 600 ∧ (∀ p, dvig 5 (pon (-300) 30) p = 600 ↔ p = 35) ∧ P < 35 ∧ P - 30 < 5 := by
  obtain ⟨rfl, rfl⟩ := (les_rav P Q).1 h
  refine ⟨rfl, rfl, by norm_num, by norm_num, fun p => ?_, by norm_num, by norm_num⟩
  rw [les]; unfold pon; constructor <;> intro h <;> linarith
example := slika_les 33 540 les_z

/-- Moč (MW), ki jo pri ceni p ponudijo elektrarne s seznama (moč, najnižja cena). -/
noncomputable def moc (s : List (ℝ × ℝ)) (p : ℝ) : ℝ := (s.map fun e => if e.2 ≤ p then e.1 else 0).sum

/-- pomozno -/
theorem borza : IsLeast {p | 1500 ≤ moc [(900, 10), (400, 70), (500, 110)] p} 110 := by
  refine ⟨by norm_num [moc], fun p hp => ?_⟩
  by_contra q; push Not at q
  have : moc [(900, 10), (400, 70), (500, 110)] p ≤ 1300 := by
    unfold moc; simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, ite_eq_right (not_le.2 q)]
    split_ifs <;> norm_num
  have : (1500 : ℝ) ≤ _ := hp
  linarith

/-- Borza elektrike: prvi dve skupini dasta 1300 MW; najnižja cena, pri kateri ponudba doseže 1500 MW, je 110 €/MWh.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#borza-cena
besedilo: »Hidroelektrarne in jedrska ponudijo $900$ MW po $10$ €/MWh, premog $400$ MW po $70$ €/MWh, plin $500$ MW po $110$ €/MWh. Prvi dve skupini dasta le $1300$ MW, zato je potreben še plin. Ravnovesna cena je $110$ €/MWh in velja za vse« -/
theorem borza_cena : moc [(900, 10), (400, 70), (500, 110)] 70 = 1300 ∧ IsLeast {p | 1500 ≤ moc [(900, 10), (400, 70), (500, 110)] p} 110 :=
  ⟨by norm_num [moc], borza⟩

/-- Pri ceni 70 €/MWh manjka 200 MW.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#borza-primanjkljaj
besedilo: »Pri ceni $70$ €/MWh bi manjkalo $200$ MW. To je presežno povpraševanje« -/
theorem borza_primanjkljaj : 1500 - moc [(900, 10), (400, 70), (500, 110)] 70 = 200 := by rw [borza_cena.1]; norm_num

/-- Vetrnice ponudijo 300 MW po ceni w (skoraj zastonj, 0 ≤ w ≤ 10): do cene 70 je na voljo 1600 MW, najnižja zadostna cena je 70 €/MWh.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#borza-veter
besedilo: »vetrnice ponudijo še $300$ MW skoraj zastonj. Ponudba se premakne desno. Brez plina je na voljo $1600$ MW, kar zadošča. Cena pade na $70$ €/MWh« -/
theorem borza_veter (w : ℝ) (hw : w ≤ 10) : moc [(300, w), (900, 10), (400, 70), (500, 110)] 70 = 1600 ∧
    IsLeast {p | 1500 ≤ moc [(300, w), (900, 10), (400, 70), (500, 110)] p} 70 := by
  have e : moc [(300, w), (900, 10), (400, 70), (500, 110)] 70 = 1600 := by
    unfold moc; simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, ite_eq_left (show w ≤ 70 by linarith)]; norm_num
  refine ⟨e, by show (1500 : ℝ) ≤ _; rw [e]; norm_num, fun p hp => ?_⟩
  by_contra q; push Not at q
  have : moc [(300, w), (900, 10), (400, 70), (500, 110)] p ≤ 1200 := by
    unfold moc; simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, ite_eq_right (not_le.2 q), ite_eq_right (not_le.2 (q.trans (by norm_num : (70 : ℝ) < 110)))]
    split_ifs <;> norm_num
  have : (1500 : ℝ) ≤ _ := hp
  linarith
example := borza_veter 1 (by norm_num)

/-- Bolj natančno: ravnovesje splošnih linearnih krivulj.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#splosno-ravnovesje
besedilo: »$$P^* = \frac{a - c}{b + d}, \qquad Q^* = \frac{ad + bc}{b + d}.$$« -/
theorem splosno_ravnovesje (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (P Q : ℝ) : Ravn (povp a b) (pon c d) P Q ↔ P = (a - c) / (b + d) ∧ Q = (a * d + b * c) / (b + d) :=
  rav (add_pos hb hd) P Q
example := splosno_ravnovesje 1200 20 (-300) 30 (by norm_num) (by norm_num) 30 600

/-- Bolj natančno: sprememba cene pri premiku povpraševanja za A in pri dvigu ponudbe za t; delež kupcev d/(b + d) pada z b.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#splosni-premiki
besedilo: »Premik povpraševanja za $\Delta a$ spremeni ceno za $\dfrac{\Delta a}{b + d}$. Dvig ponudbe za $t$ (torej $c \to c - dt$) spremeni ceno za $\dfrac{d}{b + d}\,t$. Pri $b = 20$ in $d = 30$ je to $\dfrac{30}{50} \cdot 5 = 3$, kot v primeru 3. Kupci nosijo delež $\dfrac{d}{b+d}$ stroška. Ta je večji, kadar je povpraševanje manj občutljivo na ceno (majhen $b$)« -/
theorem splosni_premiki {a b c d A t P Q P₁ Q₁ P₂ Q₂ : ℝ} (hb : 0 < b) (hd : 0 < d) (h : Ravn (povp a b) (pon c d) P Q) (h1 : Ravn (povp (a + A) b) (pon c d) P₁ Q₁)
    (h2 : Ravn (povp a b) (dvig t (pon c d)) P₂ Q₂) : P₁ - P = A / (b + d) ∧ dvig t (pon c d) = pon (c - d * t) d ∧ P₂ - P = d / (b + d) * t ∧
    (30 / (20 + 30) * 5 : ℝ) = 3 ∧ StrictAntiOn (fun x => d / (x + d)) (Set.Ioi 0) := by
  refine ⟨?_, dvig_pon t c d, (delitev hb hd h h2).2.1, by norm_num, fun x hx y hy hxy => ?_⟩
  · have h1' : Ravn (povp (a + A) b) (pon (c + 0) d) P₁ Q₁ := by rwa [add_zero]
    rw [(premika hb hd h h1').1, sub_zero]
  · exact div_lt_div_of_pos_left hd (add_pos (Set.mem_Ioi.1 hx) hd) (by linarith)
example := splosni_premiki (A := 250) (t := 5) (P₁ := 35) (Q₁ := 750) (by norm_num) (by norm_num) trg (by constructor <;> norm_num [povp, pon]) les_z

/-- Preveri se 1: pri ravnovesni ceni ni presežka ne primanjkljaja, pri vsaki drugi ceni pa je.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#kviz1
besedilo: »Ravnovesje je definirano z $Q_D(P^*) = Q_S(P^*)$; pri tej ceni ni ne presežka ne primanjkljaja.« -/
theorem kviz1 {D S : ℝ → ℝ} (hD : StrictAnti D) (hS : StrictMono S) {P Q : ℝ} (h : Ravn D S P Q) : D P = S P ∧ D P - S P = 0 ∧ ∀ p, p ≠ P → D p - S p ≠ 0 := by
  have e : D P = S P := h.1.trans h.2.symm
  exact ⟨e, sub_eq_zero.2 e, fun p hp k => hp ((zunaj hD hS h p).1.1 (sub_eq_zero.1 k))⟩
example := (kviz1 (povp_pada (by norm_num)) (pon_raste (by norm_num)) trg).2.2 25 (by norm_num)

/-- Preveri se 2: 500/20 = 25 ni ravnovesna cena, ker manjka člen 100.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#kviz2-pozabljen-clen
besedilo: »To je $500 / 20$: pozabljeno je, da je treba $100$ prenesti na levo stran.« -/
theorem kviz2_pozabljen_clen : (500 / 20 : ℝ) = 25 ∧ povp 500 10 25 ≠ pon 100 10 25 ∧ ∀ P, povp 500 10 P = pon 100 10 P ↔ P = (500 - 100) / 20 := by
  refine ⟨by norm_num, by norm_num [povp, pon], fun P => ?_⟩
  unfold povp pon; constructor <;> intro h <;> linarith

/-- Preveri se 2: 600/20 = 30 (prišteti namesto odšteti 100) ni ravnovesna cena.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#kviz2-pristet-clen
besedilo: »To je $600 / 20$: člen $100$ je bil prištet namesto odštet.« -/
theorem kviz2_pristet_clen : ((500 + 100) / 20 : ℝ) = 600 / 20 ∧ (600 / 20 : ℝ) = 30 ∧ povp 500 10 30 ≠ pon 100 10 30 := by norm_num [povp, pon]

/-- Preveri se 2, izid.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#kviz2-izid
besedilo: »$500 - 10P = 100 + 10P$ da $400 = 20P$, torej $P^* = 20$ in $Q^* = 300$.« -/
theorem kviz2_izid (P Q : ℝ) : (500 - 10 * P = 100 + 10 * P ↔ 400 = 20 * P) ∧ (Ravn (povp 500 10) (pon 100 10) P Q ↔ P = 20 ∧ Q = 300) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩
  rw [rav (by norm_num)]; norm_num

/-- Preveri se 5: več ponudbe pri vsaki ceni pri istem padajočem povpraševanju; novo ravnovesje leži na isti krivulji povpraševanja.
trditev: UNI-ULFMF-NMIKROEK/ponudba-in-povprasevanje#kviz5-tehnologija
besedilo: »Ravnovesje drsi navzdol po krivulji povpraševanja: nižja cena, večja količina.« -/
theorem kviz5_tehnologija {D S S' : ℝ → ℝ} (hD : StrictAnti D) (hS : StrictMono S) (hp : ∀ p, S p < S' p) {P Q P' Q' : ℝ} (h : Ravn D S P Q) (h' : Ravn D S' P' Q') :
    D P = Q ∧ D P' = Q' ∧ P' < P ∧ Q < Q' := ⟨h.1, h'.1, (pon_desno hD hS hp h h').1, (pon_desno hD hS hp h h').2⟩
example := kviz5_tehnologija (povp_pada (a := 1200) (b := 20) (by norm_num)) (pon_raste (c := -300) (d := 30) (by norm_num)) (S' := pon 0 30) (fun p => by unfold pon; linarith) trg trg_zaga

end Evklid.Lekcije.UNI_ULFMF_NMIKROEK.PonudbaInPovprasevanje
