/-
vir: content/lessons/KEM-OS-9/polimeri.md
sha256: eed336284b2a4221f98a36f0e8b3ac0e8eb84c77cbda71650b5baa915bac2c43
Model: molekula je preslikava elementov v število atomov, molska masa (g/mol, realno število) je vsota atomskih mas iz lekcije.
Adicija `n` monomerov: vsi atomi ostanejo v verigi. Kondenzacija `n` monomerov v ravno verigo: `n - 1` vezi, pri vsaki odide ena voda
(škrob je vzet kot nerazvejana veriga). To, katera polimerizacija je adicija, je predpostavka. Mase plastenk in dresov so v gramih.
Ni v Leanu: zgodovina, izvor in uporaba polimerov, zgradba verig, termoplasti in duroplasti, razgradnja v naravi, mikroplastika,
encimi, recikliranje in oznake, sežiganje, analogiji s kroglicami in špageti, da se dvojna vez pri adiciji odpre; to so izkustvena
dejstva ali opisi.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_9.Polimeri

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | C | O | Cl

/-- Formula snovi: koliko atomov vsakega elementa je v enem delcu (molekuli ali formulski enoti). -/
abbrev Snov := El → ℕ

/-- Vsi elementi lekcije. -/
def vsi : List El := [.H, .C, .O, .Cl]

/-- Relativne atomske mase, zaokrožene kot v lekciji. -/
noncomputable def Ar : El → ℝ
  | .H => 1
  | .C => 12
  | .O => 16
  | .Cl => 35.5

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

/-- Eten C₂H₄. -/
def C2H4 : Snov | .C => 2 | .H => 4 | _ => 0
/-- Vinilklorid C₂H₃Cl. -/
def C2H3Cl : Snov | .C => 2 | .H => 3 | .Cl => 1 | _ => 0
/-- Propen C₃H₆. -/
def C3H6 : Snov | .C => 3 | .H => 6 | _ => 0
/-- Glukoza C₆H₁₂O₆. -/
def glukoza : Snov | .C => 6 | .H => 12 | .O => 6 | _ => 0
/-- Voda H₂O. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mC2H4 : M C2H4 = 28 := by norm_num [M, vsi, Ar, C2H4]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mC2H3Cl : M C2H3Cl = 62.5 := by norm_num [M, vsi, Ar, C2H3Cl]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mC3H6 : M C3H6 = 42 := by norm_num [M, vsi, Ar, C3H6]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mglukoza : M glukoza = 180 := by norm_num [M, vsi, Ar, glukoza]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mH2O : M H2O = 18 := by norm_num [M, vsi, Ar, H2O]

/-- Adicija: iz `n` molekul monomera `m` nastane veriga `v`, noben atom ne odide. -/
def Adicija (n : ℕ) (m v : Snov) : Prop := Urejena [(n, m)] [(1, v)]

/-- Kondenzacija: iz `n` molekul monomera `m` nastane ravna veriga `v`, pri vsaki od `n - 1` vezi odide voda. -/
def Kondenzacija (n : ℕ) (m v : Snov) : Prop := Urejena [(n, m)] [(1, v), (n - 1, H2O)]

/-- Zgled verige pri adiciji: `n`-kratno število atomov monomera. -/
def veriga (n : ℕ) (m : Snov) : Snov := fun e => n * m e

/-- Zgled verige ustreza pogoju adicije.
pomozno -/
theorem veriga_adicija (n : ℕ) (m : Snov) : Adicija n m (veriga n m) := by
  intro e; simp [atomi, veriga]

/-- Molska masa verige pri adiciji.
pomozno -/
theorem adicija_masa (n : ℕ) (m v : Snov) (h : Adicija n m v) : M v = n * M m := by
  have := ohranitev_mase _ _ h
  simpa [masa] using this.symm

/-- Molska masa verige pri kondenzaciji.
pomozno -/
theorem kondenzacija_masa (n : ℕ) (m v : Snov) (hn : 1 ≤ n) (h : Kondenzacija n m v) : M v = n * M m - (n - 1) * M H2O := by
  have := ohranitev_mase _ _ h
  simp only [masa, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.cast_sub hn, Nat.cast_one] at this
  linarith

/-- Število členov iz molskih mas pri adiciji.
pomozno -/
theorem stevilo_clenov (n : ℕ) (m v : Snov) (hm : 0 < M m) (h : Adicija n m v) : (n : ℝ) = M v / M m := by
  rw [adicija_masa n m v h, mul_div_cancel_right₀ _ hm.ne']

/-- Veriga škroba iz 1000 glukoz. -/
def skrob : Snov | .C => 6000 | .H => 10002 | .O => 5001 | _ => 0

/-- Veriga iz 1000 glukoz ustreza pogoju kondenzacije.
pomozno -/
theorem skrob_kondenzacija : Kondenzacija 1000 glukoza skrob := by
  intro e; cases e <;> simp [atomi, glukoza, skrob, H2O]

/-- 1000 monomerov: veriga škroba je lažja od vseh glukoz skupaj, veriga polietena ima enako maso kot vsi eteni.
trditev: KEM-OS-9/polimeri#skrob-lazji
besedilo: »Pri škrobu. Škrob nastane s kondenzacijo, zato pri vsaki vezi odide voda in veriga je lažja. Pri polietenu je masa verige enaka: pri adiciji se odpre dvojna vez, noben atom ne odide.« -/
theorem skrob_lazji (s p : Snov) (hs : Kondenzacija 1000 glukoza s) (hp : Adicija 1000 C2H4 p) :
    M s < 1000 * M glukoza ∧ 1000 * M glukoza - M s = 999 * M H2O ∧ M p = 1000 * M C2H4 := by
  have h1 := kondenzacija_masa _ _ _ (by norm_num) hs
  have h2 := adicija_masa _ _ _ hp
  rw [mglukoza, mH2O] at h1
  rw [mglukoza, mH2O]
  norm_num at h1 h2
  exact ⟨by linarith, by linarith, h2⟩

example := skrob_lazji skrob (veriga 1000 C2H4) skrob_kondenzacija (veriga_adicija _ _)

/-- Pri adiciji noben atom ne odide, zato je molska masa verige zmnožek števila členov in molske mase monomera.
trditev: KEM-OS-9/polimeri#adicija-molska-masa
besedilo: »Pri adicijski polimerizaciji noben atom ne odide, zato je molska masa verige kar število členov $n$, pomnoženo z molsko maso monomera:« -/
theorem adicija_molska_masa (n : ℕ) (m v : Snov) (h : ∀ e, v e = n * m e) : M v = n * M m :=
  adicija_masa n m v (fun e => by simp [atomi, h e])

example := adicija_molska_masa 2 C2H4 (veriga 2 C2H4) (fun _ => rfl)

/-- Obrazec za molsko maso verige.
trditev: KEM-OS-9/polimeri#molska-masa-verige
besedilo: »$$M_\text{p} = n \cdot M_\text{m}$$« -/
theorem molska_masa_verige (n : ℕ) (m v : Snov) (h : Adicija n m v) : M v = n * M m := adicija_masa n m v h

example := molska_masa_verige 5000 C2H4 (veriga 5000 C2H4) (veriga_adicija _ _)

/-- Polieten s 5000 členi, molska masa.
trditev: KEM-OS-9/polimeri#trava-masa
besedilo: »$M_\text{p} = 5000 \cdot 28 = 140000$, torej $140000\,\text{g/mol}$.« -/
theorem trava_masa (v : Snov) (h : Adicija 5000 C2H4 v) : M v = 5000 * 28 ∧ M v = 140000 := by
  have := adicija_masa _ _ _ h
  rw [mC2H4] at this
  norm_num at this ⊢
  exact this

example := trava_masa (veriga 5000 C2H4) (veriga_adicija _ _)

/-- Polieten s 5000 členi, odgovor.
trditev: KEM-OS-9/polimeri#trava-odgovor
besedilo: »Odgovor: veriga ima molsko maso $140000\,\text{g/mol}$, kar je $5000$-krat več kot eten.« -/
theorem trava_odgovor (v : Snov) (h : Adicija 5000 C2H4 v) : M v = 140000 ∧ M v = 5000 * M C2H4 :=
  ⟨(trava_masa v h).2, by rw [mC2H4]; exact (trava_masa v h).1⟩

example := trava_odgovor (veriga 5000 C2H4) (veriga_adicija _ _)

/-- Obrazec za število členov.
trditev: KEM-OS-9/polimeri#stevilo-clenov
besedilo: »$n = \dfrac{M_\text{p}}{M_\text{m}}$« -/
theorem stevilo_clenov_obrazec (n : ℕ) (m v : Snov) (hm : 0 < M m) (h : Adicija n m v) : (n : ℝ) = M v / M m :=
  stevilo_clenov n m v hm h

example := stevilo_clenov_obrazec 2000 C2H3Cl (veriga 2000 C2H3Cl) (by rw [mC2H3Cl]; norm_num) (veriga_adicija _ _)

/-- Vinilklorid, molska masa.
trditev: KEM-OS-9/polimeri#pvc-monomer
besedilo: »$M_\text{m} = 2 \cdot 12 + 3 \cdot 1 + 35{,}5 = 62{,}5$, torej $62{,}5\,\text{g/mol}$.« -/
theorem pvc_monomer : M C2H3Cl = 2 * 12 + 3 * 1 + 35.5 ∧ M C2H3Cl = 62.5 := by rw [mC2H3Cl]; norm_num

/-- Veriga PVC z molsko maso 125000 ima 2000 členov.
trditev: KEM-OS-9/polimeri#pvc-stevilo
besedilo: »PVC nastane z adicijo, zato je masa verige vsota mas členov in delimo: $n = \dfrac{125000}{62{,}5} = 2000$.« -/
theorem pvc_stevilo (n : ℕ) (v : Snov) (h : Adicija n C2H3Cl v) (hv : M v = 125000) :
    M v = n * M C2H3Cl ∧ (n : ℝ) = 125000 / 62.5 ∧ n = 2000 := by
  have h1 := stevilo_clenov n _ v (by rw [mC2H3Cl]; norm_num) h
  rw [hv, mC2H3Cl] at h1
  refine ⟨adicija_masa _ _ _ h, h1, ?_⟩
  norm_num at h1
  exact_mod_cast h1

/-- Veriga s 2000 členi ima molsko maso 125000.
pomozno -/
theorem pvc_zgled : M (veriga 2000 C2H3Cl) = 125000 := by
  rw [adicija_masa _ _ _ (veriga_adicija 2000 C2H3Cl), mC2H3Cl]; norm_num

example := pvc_stevilo 2000 (veriga 2000 C2H3Cl) (veriga_adicija _ _) pvc_zgled

/-- PVC, odgovor: 2000 členov je natanko tedaj, ko je molska masa 125000.
trditev: KEM-OS-9/polimeri#pvc-odgovor
besedilo: »Odgovor: veriga PVC ima $2000$ členov vinilklorida.« -/
theorem pvc_odgovor (n : ℕ) (v : Snov) (h : Adicija n C2H3Cl v) : M v = 125000 ↔ n = 2000 := by
  constructor
  · exact fun hv => (pvc_stevilo n v h hv).2.2
  · rintro rfl
    rw [adicija_masa _ _ _ h, mC2H3Cl]; norm_num

example := pvc_odgovor 2000 (veriga 2000 C2H3Cl) (veriga_adicija _ _)

/-- Plastenke: masa vseh, reciklirana masa in število dresov, izraženi s podatki.
trditev: KEM-OS-9/polimeri#dresi-obrazec
besedilo: »$m = N \cdot m_1$, $m_\text{r} = 0{,}75 \cdot m$, $N_\text{d} = \dfrac{m_\text{r}}{m_\text{d}}$« -/
theorem dresi_obrazec (N m₁ m mr md Nd : ℝ) (hm : m = N * m₁) (hr : mr = 75 / 100 * m) (hd : 0 < md) (h : mr = Nd * md) :
    mr = 0.75 * m ∧ Nd = mr / md ∧ Nd = 0.75 * (N * m₁) / md := by
  have a : mr = 0.75 * m := by rw [hr]; norm_num
  have b : Nd = mr / md := by rw [h, mul_div_cancel_right₀ _ hd.ne']
  exact ⟨a, b, by rw [b, a, hm]⟩

example := dresi_obrazec 2400 25 60000 45000 150 300 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Masa vseh plastenk.
trditev: KEM-OS-9/polimeri#plastenke-masa
besedilo: »Masa vseh plastenk: $m = 2400 \cdot 25\,\text{g} = 60000\,\text{g}$, kar je $60\,\text{kg}$.« -/
theorem plastenke_masa (kg : ℝ) (h : kg = 1000) : (2400 * 25 : ℝ) = 60000 ∧ 60000 = 60 * kg := by rw [h]; norm_num

example := plastenke_masa 1000 rfl

/-- Reciklirana masa.
trditev: KEM-OS-9/polimeri#plastenke-reciklirano
besedilo: »Ne recikliramo vsega, zato vzamemo le delež: $m_\text{r} = 0{,}75 \cdot 60000\,\text{g} = 45000\,\text{g}$.« -/
theorem plastenke_reciklirano (m mr : ℝ) (hm : m = 2400 * 25) (hr : mr = 75 / 100 * m) : mr = 0.75 * 60000 ∧ mr = 45000 := by
  rw [hr, hm]; norm_num

example := plastenke_reciklirano 60000 45000 (by norm_num) (by norm_num)

/-- Število dresov.
trditev: KEM-OS-9/polimeri#dresi-stevilo
besedilo: »Vsak dres porabi $150\,\text{g}$, zato delimo: $N_\text{d} = \dfrac{45000}{150} = 300$.« -/
theorem dresi_stevilo (Nd : ℝ) (h : 75 / 100 * (2400 * 25) = Nd * 150) : Nd = 45000 / 150 ∧ Nd = 300 := by
  constructor <;> linarith

example := dresi_stevilo 300 (by norm_num)

/-- Dresi, odgovor: iz zbrane mase se da narediti največ 300 dresov.
trditev: KEM-OS-9/polimeri#dresi-odgovor
besedilo: »Odgovor: iz plastenk z maratona lahko naredijo $300$ dresov.« -/
theorem dresi_odgovor (k : ℕ) : (k : ℝ) * 150 ≤ 75 / 100 * (2400 * 25) ↔ k ≤ 300 := by
  have : (75 / 100 * (2400 * 25) : ℝ) = 300 * 150 := by norm_num
  rw [this, mul_le_mul_iff_of_pos_right (by norm_num)]
  norm_cast

/-- Propen, molska masa.
trditev: KEM-OS-9/polimeri#propen-masa
besedilo: »$M_\text{m} = 3 \cdot 12 + 6 \cdot 1 = 42$, torej $42\,\text{g/mol}$.« -/
theorem propen_masa : M C3H6 = 3 * 12 + 6 * 1 ∧ M C3H6 = 42 := by rw [mC3H6]; norm_num

/-- Veriga polipropilena z molsko maso 210000 ima 5000 členov.
trditev: KEM-OS-9/polimeri#propen-stevilo
besedilo: »$n = \dfrac{210000}{42} = 5000$. Veriga ima $5000$ členov propena.« -/
theorem propen_stevilo (n : ℕ) (v : Snov) (h : Adicija n C3H6 v) (hv : M v = 210000) : (n : ℝ) = 210000 / 42 ∧ n = 5000 := by
  have h1 := stevilo_clenov n _ v (by rw [mC3H6]; norm_num) h
  rw [hv, mC3H6] at h1
  refine ⟨h1, ?_⟩
  norm_num at h1
  exact_mod_cast h1

example := propen_stevilo 5000 (veriga 5000 C3H6) (veriga_adicija _ _)
  (by rw [adicija_masa _ _ _ (veriga_adicija 5000 C3H6), mC3H6]; norm_num)

/-- Pri adiciji noben atom ne odide in vode ne odštevamo; pri kondenzaciji jo odštejemo za vsako od `n - 1` vezi.
trditev: KEM-OS-9/polimeri#voda-samo-pri-kondenzaciji
besedilo: »Vodo odštevaš samo pri kondenzaciji.« -/
theorem voda_samo_pri_kondenzaciji (n : ℕ) (m v u : Snov) (hn : 2 ≤ n) (hv : Adicija n m v) (hu : Kondenzacija n m u) :
    M v = n * M m ∧ M u = n * M m - (n - 1) * M H2O ∧ M u < n * M m := by
  have h := kondenzacija_masa n m u (by omega) hu
  refine ⟨adicija_masa n m v hv, h, ?_⟩
  have h2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  rw [h, mH2O]; linarith

example := voda_samo_pri_kondenzaciji 1000 glukoza (veriga 1000 glukoza) skrob (by norm_num) (veriga_adicija _ _) skrob_kondenzacija

/-- Povzetek: pri adiciji nič ne odide, molska masa je zmnožek.
trditev: KEM-OS-9/polimeri#povzetek-adicija
besedilo: »nič ne odide, $M_\text{p} = n \cdot M_\text{m}$« -/
theorem povzetek_adicija (n : ℕ) (v : Snov) (h : Adicija n C2H4 v) : (∀ e, v e = n * C2H4 e) ∧ M v = n * M C2H4 := by
  refine ⟨fun e => ?_, adicija_masa _ _ _ h⟩
  have := h e
  simpa [atomi] using this.symm

example := povzetek_adicija 5000 (veriga 5000 C2H4) (veriga_adicija _ _)

/-- Masa verige iz členov (lahko različnih), ki obdržijo vse atome, je vsota mas členov.
trditev: KEM-OS-9/polimeri#vsota-mas
besedilo: »Zato je masa vrste vsota mas plesalcev.« -/
theorem vsota_mas (l : List Snov) : M (fun e => (l.map fun f => f e).sum) = (l.map M).sum := by
  induction l with
  | nil => simp [M, vsi]
  | cons f l ih =>
    rw [List.map_cons, List.sum_cons, ← ih]
    simp only [M, vsi, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    push_cast
    ring

/-- Polieten 56000: z odšteto vodo dobiš 5600, kar ni pravo število členov.
trditev: KEM-OS-9/polimeri#odsteta-voda
besedilo: »Tako dobiš, če od mase etena odšteješ vodo ($28 - 18 = 10$). Pri adiciji voda ne odide.« -/
theorem odsteta_voda (n : ℕ) (v : Snov) (h : Adicija n C2H4 v) (hv : M v = 56000) :
    M C2H4 - M H2O = 28 - 18 ∧ (28 - 18 : ℝ) = 10 ∧ (56000 / 10 : ℝ) = 5600 ∧ n ≠ 5600 := by
  refine ⟨by rw [mC2H4, mH2O], by norm_num, by norm_num, ?_⟩
  rintro rfl
  rw [adicija_masa _ _ _ h, mC2H4] at hv
  norm_num at hv

example := odsteta_voda 2000 (veriga 2000 C2H4) (veriga_adicija _ _)
  (by rw [adicija_masa _ _ _ (veriga_adicija 2000 C2H4), mC2H4]; norm_num)

/-- Polieten 56000: zmnožek ni število členov, količnik je.
trditev: KEM-OS-9/polimeri#zmnozek-mas
besedilo: »To je produkt $56000 \cdot 28$. Število členov dobiš z deljenjem mase verige z maso enega člena.« -/
theorem zmnozek_mas (n : ℕ) (v : Snov) (h : Adicija n C2H4 v) (hv : M v = 56000) :
    (56000 * 28 : ℝ) = 1568000 ∧ (n : ℝ) = M v / M C2H4 ∧ (n : ℝ) ≠ 56000 * 28 := by
  have h1 := stevilo_clenov n _ v (by rw [mC2H4]; norm_num) h
  refine ⟨by norm_num, h1, ?_⟩
  rw [h1, hv, mC2H4]; norm_num

example := zmnozek_mas 2000 (veriga 2000 C2H4) (veriga_adicija _ _)
  (by rw [adicija_masa _ _ _ (veriga_adicija 2000 C2H4), mC2H4]; norm_num)

/-- Polieten 56000: 2000 členov.
trditev: KEM-OS-9/polimeri#polieten-dva-tisoc
besedilo: »$n = \dfrac{M_\text{p}}{M_\text{m}} = \dfrac{56000}{28} = 2000$.« -/
theorem polieten_dva_tisoc (n : ℕ) (v : Snov) (h : Adicija n C2H4 v) (hv : M v = 56000) :
    (n : ℝ) = M v / M C2H4 ∧ (n : ℝ) = 56000 / 28 ∧ n = 2000 := by
  have h1 := stevilo_clenov n _ v (by rw [mC2H4]; norm_num) h
  have h2 : (n : ℝ) = 56000 / 28 := by rw [h1, hv, mC2H4]
  refine ⟨h1, h2, ?_⟩
  norm_num at h2
  exact_mod_cast h2

example := polieten_dva_tisoc 2000 (veriga 2000 C2H4) (veriga_adicija _ _)
  (by rw [adicija_masa _ _ _ (veriga_adicija 2000 C2H4), mC2H4]; norm_num)

/-- Eten ima molsko maso 28.
trditev: KEM-OS-9/polimeri#eten-masa
besedilo: »Eten $\mathrm{C_2H_4}$ ima res $28\,\text{g/mol}$.« -/
theorem eten_masa : M C2H4 = 2 * 12 + 4 * 1 ∧ M C2H4 = 28 := by rw [mC2H4]; norm_num

/-- Polieten 84000: deljenje z 10 je izvedeno pravilno, a masa člena je 28, ne 10.
trditev: KEM-OS-9/polimeri#deljenje-z-napacno-maso
besedilo: »Deljenje je pravilno izvedeno, a z napačno maso člena iz prejšnjega koraka.« -/
theorem deljenje_z_napacno_maso : (84000 / 10 : ℝ) = 8400 ∧ M C2H4 ≠ 10 := by rw [mC2H4]; norm_num

/-- Polieten 84000: pravilno število členov je 3000.
trditev: KEM-OS-9/polimeri#polieten-tri-tisoc
besedilo: »Pravilno: $n = 84000 : 28 = 3000$ členov.« -/
theorem polieten_tri_tisoc (n : ℕ) (v : Snov) (h : Adicija n C2H4 v) (hv : M v = 84000) :
    (n : ℝ) = 84000 / 28 ∧ n = 3000 := by
  have h2 := stevilo_clenov n _ v (by rw [mC2H4]; norm_num) h
  rw [hv, mC2H4] at h2
  refine ⟨h2, ?_⟩
  norm_num at h2
  exact_mod_cast h2

example := polieten_tri_tisoc 3000 (veriga 3000 C2H4) (veriga_adicija _ _)
  (by rw [adicija_masa _ _ _ (veriga_adicija 3000 C2H4), mC2H4]; norm_num)

end Evklid.Lekcije.KEM_OS_9.Polimeri
