/-
vir: content/lessons/KEM-SS-1/zgradba-atoma.md
sha256: 62cbb25ceff0f4f86272b94346c7f8f6a75c1bc9bf9b97b3ba76024efc7be920
Model: delec (atom ali ion) je trojica števil protonov `p`, nevtronov `n` in elektronov `e`; `Z = p`, `masno = p + n`, naboj je
`p - e` (celo število, enota je naboj protona), nevtralni atom ima `e = p`. Konfiguracija je seznam podlupin (lupina, vrsta, število
elektronov); `osnovno k` razporedi `k` elektronov po vrstnem redu polnjenja iz lekcije (1s 2s 2p 3s 3p 4s 3d 4p), v vsako podlupino
največ `2 · število orbital`. Vrstni red in število orbital sta podatka lekcije; izjemi Cr (24) in Cu (29) nista zajeti. Valenčni elektroni so elektroni v lupini z največjim
`n`. Masa izotopa je enaka masnemu številu, relativna atomska masa je povprečna masa atoma v vzorcu.
Ni v Leanu: barve plamena in spektri, masa in lega delcev, vrstni red energij podlupin (3d in 4s), Paulijevo in Hundovo pravilo kot
zakona, kemijska podobnost izotopov in kalija z natrijem, zgodba o Soncu in heliju, risbe, imena elementov (ime je določeno z `Z`).
-/
module

public import Mathlib

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_1.ZgradbaAtoma

/-- Atom ali ion: število protonov, nevtronov in elektronov. -/
structure Delec where
  /-- protoni -/
  p : ℕ
  /-- nevtroni -/
  n : ℕ
  /-- elektroni -/
  e : ℕ
  deriving DecidableEq

/-- Masno število: protoni in nevtroni skupaj. -/
def Delec.masno (a : Delec) : ℕ := a.p + a.n

/-- Naboj: protoni prispevajo +1, nevtroni 0, elektroni −1. -/
def Delec.naboj (a : Delec) : ℤ := a.p * 1 + a.n * 0 + a.e * (-1)

/-- Vrste podlupin. -/
inductive Pod | s | p | d
  deriving DecidableEq

/-- Število orbital v podlupini. -/
def orbital : Pod → ℕ | .s => 1 | .p => 3 | .d => 5

/-- Največ elektronov v podlupini: po dva na orbitalo. -/
def kap (x : Pod) : ℕ := 2 * orbital x

/-- Konfiguracija: seznam (lupina, podlupina, število elektronov). -/
abbrev Konf := List (ℕ × Pod × ℕ)

/-- Vrstni red polnjenja iz lekcije. -/
def vrstniRed : List (ℕ × Pod) := [(1, .s), (2, .s), (2, .p), (3, .s), (3, .p), (4, .s), (3, .d), (4, .p)]

/-- Polnjenje: vsaka podlupina po vrsti dobi, kolikor sprejme. -/
def polni : List (ℕ × Pod) → ℕ → Konf
  | [], _ => []
  | x :: l, k => if k = 0 then [] else (x.1, x.2, min k (kap x.2)) :: polni l (k - kap x.2)

/-- Razporeditev `k` elektronov po vrstnem redu polnjenja (do 36); izjemi Cr (24) in Cu (29) nista zajeti. -/
def osnovno (k : ℕ) : Konf := polni vrstniRed k

/-- Število vseh elektronov v konfiguraciji. -/
def elektroni (c : Konf) : ℕ := (c.map fun x => x.2.2).sum

/-- Število elektronov v lupini `n`. -/
def vLupini (n : ℕ) (c : Konf) : ℕ := ((c.filter fun x => x.1 = n).map fun x => x.2.2).sum

/-- Zunanja lupina: največji `n`. -/
def zunanja (c : Konf) : ℕ := (c.map fun x => x.1).foldr max 0

/-- Valenčni elektroni: elektroni v zunanji lupini. -/
def valencni (c : Konf) : ℕ := vLupini (zunanja c) c

/-- Nevtralnost pomeni enako število elektronov in protonov.
pomozno -/
theorem naboj_iff (a : Delec) (q : ℤ) : a.naboj = q ↔ (a.e : ℤ) = a.p - q := by unfold Delec.naboj; omega

/-! ## Razlaga -/

/-- Kocka 2: masno število je `A = Z + N` natanko tedaj, ko je `N = A - Z` (in `Z ≤ A`).
trditev: KEM-SS-1/zgradba-atoma#masno-stevilo
besedilo: »Če je $N$ število nevtronov, velja $A = Z + N$, torej $N = A - Z$« -/
theorem masno_stevilo (a : Delec) (A : ℕ) :
    a.masno = a.p + a.n ∧ (a.masno = A ↔ a.p ≤ A ∧ a.n = A - a.p) := by
  unfold Delec.masno; omega

/-- Ogljik z masnim številom 12 in 6 protoni ima 6 nevtronov.
trditev: KEM-SS-1/zgradba-atoma#ogljik-nevtroni
besedilo: »*Preveri:* koliko nevtronov ima $^{12}_{6}\mathrm{C}$? ($12 - 6 = 6$.)« -/
theorem ogljik_nevtroni (a : Delec) (hZ : a.p = 6) (hA : a.masno = 12) : a.n = 12 - 6 ∧ a.n = 6 := by
  unfold Delec.masno at hA; omega

example := ogljik_nevtroni ⟨6, 6, 6⟩ rfl rfl

/-- Kocka 3: nevtralen natanko tedaj, ko `e = p`; z oddajo elektronov je naboj pozitiven, s sprejemom negativen, `p` ostane.
trditev: KEM-SS-1/zgradba-atoma#atom-in-ion
besedilo: »Atom je navzven nevtralen, zato ima toliko elektronov kot protonov, torej $Z$. Če elektrone odda, postane pozitivni **ion** (kation). Če jih sprejme, postane negativni ion (anion). Število protonov se pri tem ne spremeni.« -/
theorem atom_in_ion (a : Delec) : (a.naboj = 0 ↔ a.e = a.p) ∧
    (a.naboj = 0 → ∀ k, 0 < k → k ≤ a.e → 0 < ({ a with e := a.e - k } : Delec).naboj) ∧
    (a.naboj = 0 → ∀ k, 0 < k → ({ a with e := a.e + k } : Delec).naboj < 0) ∧
    ∀ k, ({ a with e := k } : Delec).p = a.p := by
  unfold Delec.naboj
  refine ⟨by omega, fun h k hk hk' => ?_, fun h k hk => ?_, fun _ => rfl⟩
  · dsimp only; push_cast [hk']; omega
  · dsimp only; push_cast; omega

example := (atom_in_ion ⟨11, 12, 11⟩).2.1 (by decide) 1 (by decide) (by decide)
example := (atom_in_ion ⟨8, 8, 8⟩).2.2.1 (by decide) 2 (by decide)

/-- Na⁺ (naboj +1, 11 protonov) ima 10 elektronov.
trditev: KEM-SS-1/zgradba-atoma#natrijev-ion
besedilo: »$\mathrm{Na^+}$ ima $11$ protonov in $10$ elektronov.« -/
theorem natrijev_ion (a : Delec) (hZ : a.p = 11) (hq : a.naboj = 1) : a.p = 11 ∧ a.e = 10 := by
  rw [naboj_iff] at hq; omega

example := natrijev_ion ⟨11, 12, 10⟩ rfl (by decide)

/-- O²⁻ (8 protonov, naboj −2) ima 8 + 2 = 10 elektronov.
trditev: KEM-SS-1/zgradba-atoma#oksidni-ion
besedilo: »*Preveri:* koliko elektronov ima $\mathrm{O^{2-}}$, če je za kisik $Z = 8$? ($8 + 2 = 10$.)« -/
theorem oksidni_ion (a : Delec) (hZ : a.p = 8) (hq : a.naboj = -2) : a.e = 8 + 2 ∧ a.e = 10 := by
  rw [naboj_iff] at hq; omega

example := oksidni_ion ⟨8, 8, 10⟩ rfl (by decide)

/-- Izotopi vodika (en proton) z masnimi števili 1, 2, 3 imajo 0, 1 in 2 nevtrona.
trditev: KEM-SS-1/zgradba-atoma#izotopi-vodika
besedilo: »Vodik ima tri: $^{1}_{1}\mathrm{H}$ brez nevtrona, devterij $^{2}_{1}\mathrm{H}$ z enim in tritij $^{3}_{1}\mathrm{H}$ z dvema.« -/
theorem izotopi_vodika (a : Delec) (hZ : a.p = 1) :
    (a.masno = 1 ↔ a.n = 0) ∧ (a.masno = 2 ↔ a.n = 1) ∧ (a.masno = 3 ↔ a.n = 2) := by
  unfold Delec.masno; omega

example := izotopi_vodika ⟨1, 0, 1⟩ rfl

/-- Klor: povprečje pri trikrat več lažjega izotopa je 35,5 (bliže 35); pri enakih količinah (`k` in `k` atomov) bi bilo 36.
trditev: KEM-SS-1/zgradba-atoma#povprecje-klora
besedilo: »Bliže $35$, ker lažji izotop »vleče« povprečje k sebi. $36$ bi dobil, če bi bilo obeh enako, kot pri navadnem povprečju. Izračun je v Primeru 2: $35{,}5$.« -/
theorem povprecje_klora (k : ℝ) (hk : 0 < k) : (3 * k * 35 + k * 37) / (3 * k + k) = 35.5 ∧
    |(35.5 : ℝ) - 35| < |(35.5 : ℝ) - 37| ∧ (k * 35 + k * 37) / (k + k) = 36 := by
  refine ⟨?_, by norm_num [abs_of_neg, abs_of_pos], ?_⟩ <;> rw [div_eq_iff (by positivity)] <;> ring_nf

example := povprecje_klora 1 (by norm_num)

/-- Natrij: 11 protonov; v lupinah 1, 2, 3 je 2, 8 in 1 elektron.
trditev: KEM-SS-1/zgradba-atoma#natrij-lupine
besedilo: »jedro ($11\,p^+$) → lupina $n = 1$: $2\,e^-$ → $n = 2$: $8\,e^-$ → $n = 3$: $1\,e^-$« -/
theorem natrij_lupine : elektroni (osnovno 11) = 11 ∧ vLupini 1 (osnovno 11) = 2 ∧ vLupini 2 (osnovno 11) = 8 ∧
    vLupini 3 (osnovno 11) = 1 := by decide

/-- Podlupina s: 1 orbitala, največ 2 elektrona.
trditev: KEM-SS-1/zgradba-atoma#podlupina-s
besedilo: »| $s$ | $1$ | $2$ |«
besedilo-kratko: vrstica preglednice -/
theorem podlupina_s : orbital .s = 1 ∧ kap .s = 2 * 1 ∧ kap .s = 2 := by decide

/-- Podlupina p: 3 orbitale po največ 2 elektrona, skupaj 6.
trditev: KEM-SS-1/zgradba-atoma#podlupina-p
besedilo: »| $p$ | $3$ | $6$ |«
besedilo-kratko: vrstica preglednice -/
theorem podlupina_p : orbital .p = 3 ∧ kap .p = 3 * 2 ∧ kap .p = 6 := by decide

/-- Podlupina d: 5 orbital po največ 2 elektrona, skupaj 10.
trditev: KEM-SS-1/zgradba-atoma#podlupina-d
besedilo: »| $d$ | $5$ | $10$ |«
besedilo-kratko: vrstica preglednice -/
theorem podlupina_d : orbital .d = 5 ∧ kap .d = 5 * 2 ∧ kap .d = 10 := by decide

/-- Lupina `n` ima podlupine z `1, 3, …, 2n - 1` orbitalami; skupaj `n²` orbital in `2n²` elektronov.
pomozno -/
theorem orbitale_lupine (n : ℕ) : ∑ l ∈ Finset.range n, (2 * l + 1) = n ^ 2 := by
  induction n with
  | zero => rfl
  | succ k ih => rw [Finset.sum_range_succ, ih]; ring

/-- Kapaciteta lupine `n` je `2n²`, za `n = 1, 2, 3` je to 2, 8, 18.
trditev: KEM-SS-1/zgradba-atoma#kapaciteta-lupine
besedilo: »Lupina $n$ sprejme največ $2n^2$ elektronov: $2$, $8$, $18$.« -/
theorem kapaciteta_lupine (n : ℕ) : ∑ l ∈ Finset.range n, 2 * (2 * l + 1) = 2 * n ^ 2 ∧ 2 * 1 ^ 2 = 2 ∧ 2 * 2 ^ 2 = 8 ∧
    2 * 3 ^ 2 = 18 := by
  refine ⟨by rw [← Finset.mul_sum, orbitale_lupine], rfl, rfl, rfl⟩

/-- Natrij z 11 elektroni: 1s² 2s² 2p⁶ 3s¹.
trditev: KEM-SS-1/zgradba-atoma#natrij-konfiguracija
besedilo: »Natrij ima zato $1s^2\,2s^2\,2p^6\,3s^1$.« -/
theorem natrij_konfiguracija : osnovno 11 = [(1, .s, 2), (2, .s, 2), (2, .p, 6), (3, .s, 1)] := by decide

/-- Krajši zapisi: Ne, Na = [Ne] 3s¹, Cl = [Ne] 3s² 3p⁵, Cl⁻ (17 + 1 = 18 elektronov) = [Ne] 3s² 3p⁶ = [Ar]; Na ima zunaj [Ne] 1 elektron.
trditev: KEM-SS-1/zgradba-atoma#krajsi-zapis
besedilo: »Neon ima $1s^2\,2s^2\,2p^6$, zato je natrij v krajšem zapisu $[\mathrm{Ne}]\,3s^1$. Klor ($Z = 17$) je $[\mathrm{Ne}]\,3s^2\,3p^5$. Kloridni ion $\mathrm{Cl^-}$ ima en elektron več, skupaj $18$: $[\mathrm{Ne}]\,3s^2\,3p^6$. To je enaka konfiguracija kot pri argonu, zato jo lahko zapišeš tudi kot $[\mathrm{Ar}]$. Krajši zapis takoj pokaže valenčne elektrone: pri natriju je zunaj oklepaja le en elektron.« -/
theorem krajsi_zapis : osnovno 10 = [(1, .s, 2), (2, .s, 2), (2, .p, 6)] ∧ osnovno 11 = osnovno 10 ++ [(3, .s, 1)] ∧
    osnovno 17 = osnovno 10 ++ [(3, .s, 2), (3, .p, 5)] ∧ 17 + 1 = 18 ∧
    osnovno (17 + 1) = osnovno 10 ++ [(3, .s, 2), (3, .p, 6)] ∧ valencni (osnovno 11) = 1 := by decide

/-- Osnovno [Ne] 3s¹ in vzbujeno [Ne] 3p¹ imata po 11 elektronov, različno razporejenih.
trditev: KEM-SS-1/zgradba-atoma#vzbujeno-stanje
besedilo: »Elektronov je v obeh stanjih enako, $11$; razlikuje se le njihova razporeditev.« -/
theorem vzbujeno_stanje : osnovno 11 = osnovno 10 ++ [(3, .s, 1)] ∧ elektroni (osnovno 10 ++ [(3, .s, 1)]) = 11 ∧
    elektroni (osnovno 10 ++ [(3, .p, 1)]) = 11 ∧ osnovno 10 ++ [(3, .p, 1)] ≠ osnovno 11 := by decide

/-- Kalij: do 3p je 18 mest, devetnajsti elektron je v 4s (3d je po vrstnem redu za 4s); v zunanji lupini je en sam, kot pri Na.
trditev: KEM-SS-1/zgradba-atoma#kalij
besedilo: »$1s^2\,2s^2\,2p^6\,3s^2\,3p^6\,4s^1$. Tako kot natrij ima en sam elektron v zunanji lupini.« -/
theorem kalij : osnovno 19 = [(1, .s, 2), (2, .s, 2), (2, .p, 6), (3, .s, 2), (3, .p, 6), (4, .s, 1)] ∧
    elektroni (osnovno 18) = 18 ∧ valencni (osnovno 19) = 1 ∧ valencni (osnovno 11) = 1 := by decide

/-- Skupina elementa z vrstnim številom `Z` v prvih štirih periodah (elementi glavnih skupin; drugod 0). -/
def skupina : ℕ → ℕ
  | 1 | 3 | 11 | 19 => 1
  | 4 | 12 | 20 => 2
  | 5 | 13 | 31 => 13
  | 6 | 14 | 32 => 14
  | 7 | 15 | 33 => 15
  | 8 | 16 | 34 => 16
  | 9 | 17 | 35 => 17
  | 2 | 10 | 18 | 36 => 18
  | _ => 0

/-- Natrij (skupina 1) ima en valenčni elektron, helij (skupina 18) le dva; pri vseh drugih elementih glavnih skupin prvih štirih
period je valenčnih elektronov toliko kot zadnja števka številke skupine.
trditev: KEM-SS-1/zgradba-atoma#valencni-in-skupina
besedilo: »natrij: skupina 1, en valenčni elektron; izjema je helij v skupini 18, ki ima le dva« -/
theorem valencni_in_skupina : skupina 11 = 1 ∧ valencni (osnovno 11) = 1 ∧ skupina 2 = 18 ∧ valencni (osnovno 2) = 2 ∧
    ∀ Z ∈ List.range 37, skupina Z ≠ 0 → Z ≠ 2 → valencni (osnovno Z) = skupina Z % 10 := by decide

example := valencni_in_skupina.2.2.2.2 17 (by decide) (by decide) (by decide)

/-- 1s² 2s² 2p³ ima v zunanji lupini 2 + 3 = 5 elektronov.
trditev: KEM-SS-1/zgradba-atoma#dusik-valencni
besedilo: »*Preveri:* koliko valenčnih elektronov ima $1s^2\,2s^2\,2p^3$? ($2 + 3 = 5$.)« -/
theorem dusik_valencni : zunanja [(1, .s, 2), (2, .s, 2), (2, .p, 3)] = 2 ∧
    valencni [(1, .s, 2), (2, .s, 2), (2, .p, 3)] = 2 + 3 ∧ 2 + 3 = 5 := by decide

/-- Dodajanje nevtronov: vrstno število 6 in naboj ostaneta, masno število se poveča za `k`; brez enega elektrona je naboj +1.
trditev: KEM-SS-1/zgradba-atoma#dodajanje-nevtronov
besedilo: »ime elementa ostane ogljik, spreminja se le masno število. Potem odvzemi elektron in opazuj naboj.« -/
theorem dodajanje_nevtronov (n k : ℕ) : (⟨6, n + k, 6⟩ : Delec).p = (⟨6, n, 6⟩ : Delec).p ∧
    (⟨6, n + k, 6⟩ : Delec).naboj = (⟨6, n, 6⟩ : Delec).naboj ∧ (⟨6, n + k, 6⟩ : Delec).masno = (⟨6, n, 6⟩ : Delec).masno + k ∧
    (⟨6, n, 5⟩ : Delec).naboj = 1 := by
  refine ⟨rfl, ?_, (Nat.add_assoc _ _ _).symm, ?_⟩ <;> simp [Delec.naboj]

/-! ## Primer 1 -/

/-- Primer 1, obrazec: `N = A - Z`, v nevtralnem atomu `e = Z`.
trditev: KEM-SS-1/zgradba-atoma#primer1-obrazec
besedilo: »$N = A - Z$; v nevtralnem atomu je elektronov toliko kot protonov ($Z$).« -/
theorem primer1_obrazec (a : Delec) (h : a.naboj = 0) : a.n = a.masno - a.p ∧ a.e = a.p := by
  unfold Delec.naboj at h; unfold Delec.masno; omega

example := primer1_obrazec ⟨11, 12, 11⟩ (by decide)

/-- Primer 1, korak 2: nevtralni atom z 11 protoni ima 11 elektronov.
trditev: KEM-SS-1/zgradba-atoma#primer1-elektroni
besedilo: »Atom je nevtralen, zato ima tudi $11$ elektronov.« -/
theorem primer1_elektroni (a : Delec) (hZ : a.p = 11) (h : a.naboj = 0) : a.e = 11 := by
  unfold Delec.naboj at h; omega

example := primer1_elektroni ⟨11, 12, 11⟩ rfl (by decide)

/-- Primer 1, korak 3: 23 - 11 = 12 nevtronov.
trditev: KEM-SS-1/zgradba-atoma#primer1-nevtroni
besedilo: »Nevtroni so razlika: $N = 23 - 11 = 12$.« -/
theorem primer1_nevtroni (a : Delec) (hZ : a.p = 11) (hA : a.masno = 23) : a.n = 23 - 11 ∧ a.n = 12 := by
  unfold Delec.masno at hA; omega

example := primer1_nevtroni ⟨11, 12, 11⟩ rfl rfl

/-- Primer 1, korak 4: 11 protonov in 12 nevtronov da masno število 23.
trditev: KEM-SS-1/zgradba-atoma#primer1-preizkus
besedilo: »Preverimo: $11 + 12 = 23$, kar je masno število.« -/
theorem primer1_preizkus (e : ℕ) : 11 + 12 = 23 ∧ (⟨11, 12, e⟩ : Delec).masno = 23 := ⟨rfl, rfl⟩

/-- Primer 1, odgovor: nevtralni atom z `Z = 11`, `A = 23` ima natanko 11 protonov, 12 nevtronov in 11 elektronov.
trditev: KEM-SS-1/zgradba-atoma#primer1-odgovor
besedilo: »Atom natrija ima $11$ protonov, $12$ nevtronov in $11$ elektronov.« -/
theorem primer1_odgovor (a : Delec) : (a.p = 11 ∧ a.masno = 23 ∧ a.naboj = 0) ↔ a = ⟨11, 12, 11⟩ := by
  obtain ⟨p, n, e⟩ := a
  simp only [Delec.masno, Delec.naboj, Delec.mk.injEq]; omega

/-! ## Primer 2 -/

/-- Vzorec z `N₁` atomi mase `A₁` in `N₂` atomi mase `A₂`: povprečna masa atoma je `x₁ A₁ + x₂ A₂`, kjer sta `x` deleža.
trditev: KEM-SS-1/zgradba-atoma#primer2-obrazec
besedilo: »$N = A - Z$ in $A_r = x_1 \cdot A_1 + x_2 \cdot A_2$« -/
theorem primer2_obrazec (a : Delec) (N₁ N₂ A₁ A₂ x₁ x₂ : ℝ) (h : 0 < N₁ + N₂) (h₁ : x₁ = N₁ / (N₁ + N₂))
    (h₂ : x₂ = N₂ / (N₁ + N₂)) : a.n = a.masno - a.p ∧ (N₁ * A₁ + N₂ * A₂) / (N₁ + N₂) = x₁ * A₁ + x₂ * A₂ := by
  refine ⟨by unfold Delec.masno; omega, ?_⟩
  rw [h₁, h₂]; field_simp

example := primer2_obrazec ⟨17, 18, 17⟩ 3 1 35 37 0.75 0.25 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 1: izotopa klora imata 18 in 20 nevtronov, protonov oba 17.
trditev: KEM-SS-1/zgradba-atoma#primer2-nevtroni
besedilo: »$^{35}\mathrm{Cl}$: $N_1 = 35 - 17 = 18$. $^{37}\mathrm{Cl}$: $N_2 = 37 - 17 = 20$. Protonov imata oba $17$, zato sta izotopa istega elementa.« -/
theorem primer2_nevtroni (a b : Delec) (ha : a.p = 17) (hb : b.p = 17) (hA : a.masno = 35) (hB : b.masno = 37) :
    a.n = 35 - 17 ∧ a.n = 18 ∧ b.n = 37 - 17 ∧ b.n = 20 ∧ a.p = b.p ∧ a.n ≠ b.n := by
  unfold Delec.masno at hA hB; omega

example := primer2_nevtroni ⟨17, 18, 17⟩ ⟨17, 20, 17⟩ rfl rfl rfl rfl

/-- Primer 2, korak 2: prispevka izotopov z deležema 75 % in 25 %.
trditev: KEM-SS-1/zgradba-atoma#primer2-prispevka
besedilo: »Uteženo povprečje, ker je izotopov različno veliko: $0{,}75 \cdot 35 = 26{,}25$ in $0{,}25 \cdot 37 = 9{,}25$.« -/
theorem primer2_prispevka : (75 / 100 * 35 : ℝ) = 0.75 * 35 ∧ (0.75 * 35 : ℝ) = 26.25 ∧ (0.25 * 37 : ℝ) = 9.25 := by norm_num

/-- Primer 2, korak 3: `A_r = 0,75 · 35 + 0,25 · 37 = 35,5`.
trditev: KEM-SS-1/zgradba-atoma#primer2-masa
besedilo: »$A_r = 26{,}25 + 9{,}25 = 35{,}5$.« -/
theorem primer2_masa (Ar : ℝ) (h : Ar = 0.75 * 35 + 0.25 * 37) : Ar = 26.25 + 9.25 ∧ Ar = 35.5 := by rw [h]; norm_num

example := primer2_masa 35.5 (by norm_num)

/-- Primer 2, korak 4: 35,5 je med 35 in 37 in bliže 35.
trditev: KEM-SS-1/zgradba-atoma#primer2-preizkus
besedilo: »Preverimo: $35{,}5$ je med $35$ in $37$ ter bliže $35$, kot smo napovedali.« -/
theorem primer2_preizkus : (35 : ℝ) < 0.75 * 35 + 0.25 * 37 ∧ (0.75 * 35 + 0.25 * 37 : ℝ) < 37 ∧
    (0.75 * 35 + 0.25 * 37 : ℝ) - 35 < 37 - (0.75 * 35 + 0.25 * 37) := by norm_num

/-- Primer 2, odgovor: 18 in 20 nevtronov, relativna atomska masa 35,5.
trditev: KEM-SS-1/zgradba-atoma#primer2-odgovor
besedilo: »Izotopa imata $18$ in $20$ nevtronov, relativna atomska masa klora je $35{,}5$.« -/
theorem primer2_odgovor (a b : Delec) (x₁ x₂ : ℝ) (ha : a.p = 17) (hb : b.p = 17) (hA : a.masno = 35) (hB : b.masno = 37)
    (h₁ : x₁ = 75 / 100) (h₂ : x₂ = 25 / 100) : a.n = 18 ∧ b.n = 20 ∧ x₁ * a.masno + x₂ * b.masno = 35.5 := by
  have h := primer2_nevtroni a b ha hb hA hB
  exact ⟨h.2.1, h.2.2.2.1, by rw [hA, hB, h₁, h₂]; norm_num⟩

example := primer2_odgovor ⟨17, 18, 17⟩ ⟨17, 20, 17⟩ 0.75 0.25 rfl rfl rfl rfl (by norm_num) (by norm_num)

/-! ## Primer 3 -/

/-- Primer 3, obrazec: število elektronov iona je `Z` minus naboj.
trditev: KEM-SS-1/zgradba-atoma#primer3-obrazec
besedilo: »Število elektronov iona $= Z -$ naboj.« -/
theorem primer3_obrazec (a : Delec) : (a.e : ℤ) = a.p - a.naboj := (naboj_iff a _).1 rfl

/-- Primer 3, korak 1: nevtralni atom z `Z = 20` ima 20 elektronov; do 3p jih gre 18.
trditev: KEM-SS-1/zgradba-atoma#primer3-do-3p
besedilo: »Atom ima $20$ elektronov. Do $3p$ jih gre $2 + 2 + 6 + 2 + 6 = 18$.« -/
theorem primer3_do_3p (a : Delec) (hZ : a.p = 20) (h : a.naboj = 0) : a.e = 20 ∧
    kap .s + kap .s + kap .p + kap .s + kap .p = 2 + 2 + 6 + 2 + 6 ∧ 2 + 2 + 6 + 2 + 6 = 18 := by
  unfold Delec.naboj at h; exact ⟨by omega, rfl, rfl⟩

example := primer3_do_3p ⟨20, 20, 20⟩ rfl (by decide)

/-- Primer 3, korak 2: konfiguracija kalcija se konča s 4s² (zadnja 2 elektrona).
trditev: KEM-SS-1/zgradba-atoma#primer3-kalcij
besedilo: »Zadnja $2$ gresta v $4s$, ker ima nižjo energijo kot $3d$: $1s^2\,2s^2\,2p^6\,3s^2\,3p^6\,4s^2$.« -/
theorem primer3_kalcij : osnovno 20 = [(1, .s, 2), (2, .s, 2), (2, .p, 6), (3, .s, 2), (3, .p, 6), (4, .s, 2)] ∧
    20 - 18 = 2 := by decide

/-- Primer 3, korak 3: ion z nabojem +1 ima 20 - 1 = 19 elektronov; zunanja lupina atoma je četrta.
trditev: KEM-SS-1/zgradba-atoma#primer3-ion
besedilo: »Ion $\mathrm{Ca^+}$ ima $20 - 1 = 19$ elektronov. Odide elektron iz zunanje lupine, ker je najdlje od jedra in najšibkeje vezan.« -/
theorem primer3_ion (a : Delec) (hZ : a.p = 20) (h : a.naboj = 1) : a.e = 20 - 1 ∧ a.e = 19 ∧ zunanja (osnovno 20) = 4 := by
  unfold Delec.naboj at h; exact ⟨by omega, by omega, by decide⟩

example := primer3_ion ⟨20, 20, 19⟩ rfl (by decide)

/-- Primer 3, rešitev: konfiguracija Ca⁺ (kalcijeva brez enega 4s elektrona), vsota 19, en valenčni elektron, enako kot pri kaliju.
trditev: KEM-SS-1/zgradba-atoma#primer3-ion-konfiguracija
besedilo: »$1s^2\,2s^2\,2p^6\,3s^2\,3p^6\,4s^1$, vsota $2 + 2 + 6 + 2 + 6 + 1 = 19$. V zunanji lupini $n = 4$ je $1$ elektron, zato ima ion $1$ valenčni elektron, tako kot atom kalija, ki ima prav tako $19$ elektronov.« -/
theorem primer3_ion_konfiguracija :
    let ion : Konf := [(1, .s, 2), (2, .s, 2), (2, .p, 6), (3, .s, 2), (3, .p, 6), (4, .s, 1)]
    ion = (osnovno 20).dropLast ++ [(4, .s, 2 - 1)] ∧ 2 + 2 + 6 + 2 + 6 + 1 = 19 ∧ elektroni ion = 19 ∧ zunanja ion = 4 ∧
      valencni ion = 1 ∧ ion = osnovno 19 ∧ valencni (osnovno 19) = 1 := by decide

/-! ## Pogoste napake -/

/-- Nevtroni so `A - Z`; masno število je večje od števila protonov, brž ko je v jedru kakšen nevtron.
trditev: KEM-SS-1/zgradba-atoma#napaka-z-in-a
besedilo: »Zgornje število je masno, protonov je $Z$ (spodaj). Nevtrone dobiš kot $A - Z$.« -/
theorem napaka_z_in_a (a : Delec) : a.n = a.masno - a.p ∧ (a.masno = a.p ↔ a.n = 0) := by unfold Delec.masno; omega

/-- Izotopa (enak `Z`) z različnima masnima številoma se razlikujeta v številu nevtronov, in obratno.
trditev: KEM-SS-1/zgradba-atoma#napaka-izotopi
besedilo: »Izotopi istega elementa se razlikujejo le po nevtronih.« -/
theorem napaka_izotopi (a b : Delec) (h : a.p = b.p) : a.masno ≠ b.masno ↔ a.n ≠ b.n := by unfold Delec.masno; omega

example := napaka_izotopi ⟨6, 6, 6⟩ ⟨6, 8, 6⟩ rfl

/-- Pozitiven naboj natanko tedaj, ko je elektronov manj kot protonov.
trditev: KEM-SS-1/zgradba-atoma#napaka-naboj
besedilo: »Plus pomeni, da elektron *manjka*: elektroni so negativni, zato jih ima kation manj kot protonov.« -/
theorem napaka_naboj (a : Delec) : 0 < a.naboj ↔ a.e < a.p := by unfold Delec.naboj; omega

/-- Navadno povprečje (35 + 37) : 2 = 36 je enako uteženemu (deleža `x`, `1 - x`) natanko pri `x = 1/2`.
trditev: KEM-SS-1/zgradba-atoma#napaka-povprecje
besedilo: »**Navadno povprečje.** »Klor: $(35 + 37) : 2 = 36$.« To velja le, če je obeh izotopov enako. Povprečje uteži z deleži.« -/
theorem napaka_povprecje (x : ℝ) : ((35 + 37) / 2 : ℝ) = 36 ∧ (x * 35 + (1 - x) * 37 = (35 + 37) / 2 ↔ x = 1 - x) := by
  refine ⟨by norm_num, ?_⟩
  constructor <;> intro h <;> linarith

/-- V osnovnem stanju kalija in kalcija ni elektrona v 3d, 4s je zaseden; v 2p gre največ 6 elektronov (ne 8).
trditev: KEM-SS-1/zgradba-atoma#napaka-polnjenje
besedilo: »Po $3p$ pride $4s$, šele nato $3d$, podlupina $p$ pa sprejme največ $6$ elektronov.« -/
theorem napaka_polnjenje : vrstniRed.idxOf (3, .p) + 1 = vrstniRed.idxOf (4, .s) ∧
    vrstniRed.idxOf (4, .s) + 1 = vrstniRed.idxOf (3, .d) ∧ kap .p = 6 ∧ ¬ 8 ≤ kap .p := by decide

/-! ## Povzetek in drugače -/

/-- `A = Z + N`; nevtralni atom ima `Z` elektronov, pozitivni ion manj, negativni več.
trditev: KEM-SS-1/zgradba-atoma#povzetek-stevila
besedilo: »$Z$ je število protonov in določa element; $A = Z + N$; nevtralni atom ima $Z$ elektronov, kation manj, anion več.« -/
theorem povzetek_stevila (a : Delec) : a.masno = a.p + a.n ∧ (a.naboj = 0 ↔ a.e = a.p) ∧ (0 < a.naboj ↔ a.e < a.p) ∧
    (a.naboj < 0 ↔ a.p < a.e) := by
  unfold Delec.naboj Delec.masno; omega

/-- Lupine 1, 2, 3 sprejmejo `2n²` elektronov (vsota po podlupinah), podlupine 2, 6, 10.
trditev: KEM-SS-1/zgradba-atoma#povzetek-lupine
besedilo: »Lupine $n = 1, 2, 3$ sprejmejo $2n^2$ elektronov; podlupine $s$, $p$, $d$ sprejmejo $2$, $6$, $10$.« -/
theorem povzetek_lupine : kap .s = 2 * 1 ^ 2 ∧ kap .s + kap .p = 2 * 2 ^ 2 ∧ kap .s + kap .p + kap .d = 2 * 3 ^ 2 ∧
    kap .s = 2 ∧ kap .p = 6 ∧ kap .d = 10 := by decide

/-- Na = [Ne] 3s¹, Cl⁻ (18 elektronov) = [Ne] 3s² 3p⁶.
trditev: KEM-SS-1/zgradba-atoma#povzetek-krajsi
besedilo: »**Krajši zapis**: žlahtni plin v oklepaju in zunanji elektroni, npr. Na $[\mathrm{Ne}]\,3s^1$, $\mathrm{Cl^-}$ $[\mathrm{Ne}]\,3s^2\,3p^6$.« -/
theorem povzetek_krajsi : osnovno 11 = osnovno 10 ++ [(3, .s, 1)] ∧ osnovno 18 = osnovno 10 ++ [(3, .s, 2), (3, .p, 6)] := by
  decide

/-- Jedra vodikovih izotopov: 0, 1, 2 nevtrona, nevtralni atom ima en elektron.
trditev: KEM-SS-1/zgradba-atoma#jedra-vodika
besedilo: »Izotope vodika si predstavljaj kot tri jedra: jedro $^{1}\mathrm{H}$ je en sam proton, jedro $^{2}\mathrm{H}$ (devterij) ima proton in en nevtron, jedro $^{3}\mathrm{H}$ (tritij) pa proton in dva nevtrona. Okoli vsakega jedra kroži en elektron.« -/
theorem jedra_vodika (a : Delec) (hZ : a.p = 1) (h0 : a.naboj = 0) : a.e = 1 ∧ (a.masno = 1 → a.n = 0) ∧
    (a.masno = 2 → a.n = 1) ∧ (a.masno = 3 → a.n = 2) := by
  unfold Delec.naboj at h0; unfold Delec.masno; omega

example := (jedra_vodika ⟨1, 2, 1⟩ rfl (by decide)).2.2.2 rfl

/-- 2p ima tri orbitale po največ dva elektrona; dušik ima v 2p tri in v 2s dva valenčna elektrona, skupaj pet.
trditev: KEM-SS-1/zgradba-atoma#dusik-predalcki
besedilo: »Predalčkov $2p$ so trije, ker ima $p$ tri orbitale. V vsakem sta lahko največ dve puščici. Dušik ima tri valenčne elektrone v $2p$ in dva v $2s$, skupaj pet.« -/
theorem dusik_predalcki : orbital .p = 3 ∧ kap .p = orbital .p * 2 ∧ osnovno 7 = [(1, .s, 2), (2, .s, 2), (2, .p, 3)] ∧
    valencni (osnovno 7) = 5 := by decide

/-- Obroči natrija: 2, 8, 1; brez zunanjega elektrona ostane ion z nabojem +1.
trditev: KEM-SS-1/zgradba-atoma#obroci-natrija
besedilo: »Lupine natrija kot obroči okoli jedra: notranji obroč $2$ elektrona, srednji $8$, zunanji $1$. Ta osamljeni zunanji elektron natrij zlahka odda, zato nastane $\mathrm{Na^+}$.« -/
theorem obroci_natrija (n : ℕ) : vLupini 1 (osnovno 11) = 2 ∧ vLupini 2 (osnovno 11) = 8 ∧ vLupini 3 (osnovno 11) = 1 ∧
    (⟨11, n, 11 - 1⟩ : Delec).naboj = 1 := by
  refine ⟨by decide, by decide, by decide, by simp [Delec.naboj]⟩

/-- `1 + 3 + 5 + … ` (`n` členov) `= n²` orbital, po 2 elektrona: `2n²`; za `n = 3` je 9 orbital in 18 elektronov.
trditev: KEM-SS-1/zgradba-atoma#zakaj-dva-n-kvadrat
besedilo: »Lupina $n$ ima $n$ podlupin ($s$, $p$, $d$, …) z $1, 3, 5, \dots$ orbitalami, skupaj $n^2$ orbital. V vsaki orbitali sta največ $2$ elektrona (Paulijevo izključitveno načelo). Za $n = 3$: $1 + 3 + 5 = 9$ orbital, torej $18$ elektronov.« -/
theorem zakaj_dva_n_kvadrat (n : ℕ) : ∑ l ∈ Finset.range n, (2 * l + 1) = n ^ 2 ∧
    2 * ∑ l ∈ Finset.range n, (2 * l + 1) = 2 * n ^ 2 ∧ 1 + 3 + 5 = 9 ∧ orbital .s + orbital .p + orbital .d = 9 ∧
      2 * 9 = 18 := by
  refine ⟨orbitale_lupine n, by rw [orbitale_lupine], rfl, rfl, rfl⟩

/-- Vzorec z `N i` atomi izotopa `i` mase `m i`: deleži `x i = N i / ΣN` imajo vsoto 1, povprečna masa atoma je `Σ x i · m i`.
trditev: KEM-SS-1/zgradba-atoma#utezeno-povprecje
besedilo: »$$A_r = \sum_i x_i\, m_i$$« -/
theorem utezeno_povprecje {ι : Type} (s : Finset ι) (N m x : ι → ℝ) (h : 0 < ∑ i ∈ s, N i)
    (hx : ∀ i, x i = N i / ∑ j ∈ s, N j) :
    ∑ i ∈ s, x i = 1 ∧ (∑ i ∈ s, N i * m i) / ∑ i ∈ s, N i = ∑ i ∈ s, x i * m i := by
  constructor
  · simp only [hx]; rw [← Finset.sum_div, div_self h.ne']
  · rw [Finset.sum_div]
    exact Finset.sum_congr rfl fun i _ => by rw [hx]; ring

example := utezeno_povprecje (Finset.univ : Finset (Fin 2)) (fun _ => 1) (fun _ => 35) (fun _ => 1 / 2) (by simp)
  (fun _ => by simp)

/-! ## Preveri se -/

/-- Nevtralni ⁴₂He: 2 protona (ne 4), 2 nevtrona, 2 elektrona.
trditev: KEM-SS-1/zgradba-atoma#kviz-helij-protoni
besedilo: »Število protonov je spodnje število $Z = 2$, ne zgornje.« -/
theorem kviz_helij_protoni (a : Delec) (hZ : a.p = 2) (hA : a.masno = 4) : a.p ≠ a.masno ∧ a.p ≠ 4 := by omega

example := kviz_helij_protoni ⟨2, 2, 2⟩ rfl rfl

/-- 4 je vsota protonov in nevtronov; nevtronov je 4 - 2 = 2.
trditev: KEM-SS-1/zgradba-atoma#kviz-helij-nevtroni
besedilo: »$4$ je masno število, torej protoni in nevtroni skupaj. Nevtronov je $4 - 2 = 2$.« -/
theorem kviz_helij_nevtroni (a : Delec) (hZ : a.p = 2) (hA : a.masno = 4) : a.p + a.n = 4 ∧ a.n = 4 - 2 ∧ a.n = 2 := by
  unfold Delec.masno at hA; omega

example := kviz_helij_nevtroni ⟨2, 2, 2⟩ rfl rfl

/-- Delec z 2 protonoma in 0 elektroni ima naboj 2+; nevtralni atom ima `e = p`.
trditev: KEM-SS-1/zgradba-atoma#kviz-helij-ion
besedilo: »Tak je ion $\mathrm{He^{2+}}$. Nevtralni atom ima toliko elektronov kot protonov.« -/
theorem kviz_helij_ion (a : Delec) (hZ : a.p = 2) : (a.naboj = 2 ↔ a.e = 0) ∧ (a.naboj = 0 ↔ a.e = a.p) := by
  unfold Delec.naboj; omega

example := kviz_helij_ion ⟨2, 2, 0⟩ rfl

/-- Nevtralni ⁴₂He ima 2 protona, 4 - 2 = 2 nevtrona in 2 elektrona.
trditev: KEM-SS-1/zgradba-atoma#kviz-helij
besedilo: »$Z = 2$ protona, $N = 4 - 2 = 2$ nevtrona, nevtralni atom ima $2$ elektrona.« -/
theorem kviz_helij (a : Delec) : (a.p = 2 ∧ a.masno = 4 ∧ a.naboj = 0) ↔ a = ⟨2, 4 - 2, 2⟩ := by
  obtain ⟨p, n, e⟩ := a
  simp only [Delec.masno, Delec.naboj, Delec.mk.injEq]; omega

/-- 20 % je delež lažjega izotopa bora; 10,8 je bliže 11 kot 10 in težjega je več.
trditev: KEM-SS-1/zgradba-atoma#kviz-bor-lazji
besedilo: »To je delež lažjega izotopa. Povprečje je bliže $11$, zato prevladuje težji.« -/
theorem kviz_bor_lazji (x y : ℝ) (h : x + y = 1) (hA : x * 10 + y * 11 = 10.8) :
    x = 20 / 100 ∧ x < y ∧ |(10.8 : ℝ) - 11| < |(10.8 : ℝ) - 10| := by
  refine ⟨by linarith, by linarith, by norm_num [abs_of_neg, abs_of_pos]⟩

example := kviz_bor_lazji 0.2 0.8 (by norm_num) (by norm_num)

/-- Pri enakih deležih je povprečje 10,5 in ne 10,8.
trditev: KEM-SS-1/zgradba-atoma#kviz-bor-enaka
besedilo: »Pri enakih deležih bi bilo povprečje $10{,}5$, ne $10{,}8$.« -/
theorem kviz_bor_enaka (x : ℝ) (h : x + x = 1) : x * 10 + x * 11 = 10.5 ∧ x * 10 + x * 11 ≠ 10.8 := by
  have : x = 1 / 2 := by linarith
  subst this; norm_num

example := kviz_bor_enaka 0.5 (by norm_num)

/-- Če je delež težjega vsaj 95 %, je masa na desetinko 11,0.
trditev: KEM-SS-1/zgradba-atoma#kviz-bor-skoraj
besedilo: »Potem bi bila relativna atomska masa skoraj $11{,}0$.« -/
theorem kviz_bor_skoraj (y : ℝ) (h : 0.95 ≤ y) (h1 : y ≤ 1) : |(1 - y) * 10 + y * 11 - 11.0| ≤ 0.05 := by
  rw [abs_le]; constructor <;> linarith

example := kviz_bor_skoraj 0.99 (by norm_num) (by norm_num)

/-- 10,8 je 0,8 poti od 10 do 11; delež težjega izotopa je natanko 0,8 = 80 %.
trditev: KEM-SS-1/zgradba-atoma#kviz-bor
besedilo: »$10{,}8$ je $0{,}8$ poti od $10$ do $11$, zato je težjega izotopa okoli $80\,\%$. Preverba: $0{,}2 \cdot 10 + 0{,}8 \cdot 11 = 10{,}8$.« -/
theorem kviz_bor (y : ℝ) : (10 + 0.8 * (11 - 10) : ℝ) = 10.8 ∧ ((1 - y) * 10 + y * 11 = 10.8 ↔ y = 80 / 100) ∧
    (0.2 * 10 + 0.8 * 11 : ℝ) = 10.8 := by
  refine ⟨by norm_num, ?_, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Izotopa z masnima številoma 12 in 14 (`Z = 6`) nimata enake mase: razlikujeta se za 2 nevtrona.
trditev: KEM-SS-1/zgradba-atoma#kviz-ogljik-masa
besedilo: »Nimata: $12$ in $14$. Po masi se razlikujeta.« -/
theorem kviz_ogljik_masa (a b : Delec) (ha : a.p = 6) (hb : b.p = 6) (hA : a.masno = 12) (hB : b.masno = 14) :
    a.masno ≠ b.masno ∧ b.n = a.n + 2 := by unfold Delec.masno at *; omega

example := kviz_ogljik_masa ⟨6, 6, 6⟩ ⟨6, 8, 6⟩ rfl rfl rfl rfl

/-- Nevtralna atoma z enakim `Z` imata enako število elektronov in enako konfiguracijo osnovnega stanja, ne glede na nevtrone.
trditev: KEM-SS-1/zgradba-atoma#kviz-ogljik-ovojnica
besedilo: »Izotopa imata enak $Z$, zato enako ovojnico« -/
theorem kviz_ogljik_ovojnica (a b : Delec) (h : a.p = b.p) (ha : a.naboj = 0) (hb : b.naboj = 0) :
    a.e = b.e ∧ osnovno a.e = osnovno b.e := by
  have : a.e = b.e := by unfold Delec.naboj at ha hb; omega
  exact ⟨this, by rw [this]⟩

example := kviz_ogljik_ovojnica ⟨6, 6, 6⟩ ⟨6, 8, 6⟩ rfl (by decide) (by decide)

/-- Konfiguracija 1s² 2s² 2p⁶ 3s² 3p⁴ iz vprašanja. -/
def zveplo : Konf := [(1, .s, 2), (2, .s, 2), (2, .p, 6), (3, .s, 2), (3, .p, 4)]

/-- 2 + 4 = 6 so le valenčni elektroni, vseh je več.
trditev: KEM-SS-1/zgradba-atoma#kviz-zveplo-valencni
besedilo: »Sešteti $2 + 4$ da le valenčne elektrone, ne vseh. Šteti moraš vse eksponente.« -/
theorem kviz_zveplo_valencni : valencni zveplo = 2 + 4 ∧ elektroni zveplo ≠ 2 + 4 := by decide

/-- Kisik (`Z = 8`) ima 1s² 2s² 2p⁴ in prav tako 6 valenčnih elektronov, a v drugi lupini.
trditev: KEM-SS-1/zgradba-atoma#kviz-zveplo-kisik
besedilo: »Kisik ima prav tako $6$ valenčnih elektronov, a v lupini $n = 2$: $1s^2\,2s^2\,2p^4$.« -/
theorem kviz_zveplo_kisik : osnovno 8 = [(1, .s, 2), (2, .s, 2), (2, .p, 4)] ∧ valencni (osnovno 8) = 6 ∧
    valencni zveplo = 6 ∧ zunanja (osnovno 8) = 2 ∧ zunanja zveplo = 3 := by decide

/-- Zadnji eksponent 4 je število elektronov v 3p, ne vseh.
trditev: KEM-SS-1/zgradba-atoma#kviz-zveplo-eksponent
besedilo: »Zadnji eksponent pove le, koliko elektronov je v $3p$, ne koliko jih ima atom.« -/
theorem kviz_zveplo_eksponent : zveplo.getLast? = some (3, .p, 4) ∧ elektroni zveplo ≠ 4 := by decide

/-- Vsota eksponentov je 16, to je osnovno stanje nevtralnega atoma z `Z = 16`.
trditev: KEM-SS-1/zgradba-atoma#kviz-zveplo
besedilo: »$2 + 2 + 6 + 2 + 4 = 16$ elektronov; nevtralni atom ima $Z = 16$, to je žveplo.« -/
theorem kviz_zveplo : 2 + 2 + 6 + 2 + 4 = 16 ∧ elektroni zveplo = 16 ∧ zveplo = osnovno 16 := by decide

/-- Ion ³₂He²⁺ je izgubil oba elektrona.
trditev: KEM-SS-1/zgradba-atoma#kviz-helij3-naboj
besedilo: »Naboj ni upoštevan. $2+$ pomeni, da sta oba elektrona odšla.« -/
theorem kviz_helij3_naboj (a : Delec) (hZ : a.p = 2) (hq : a.naboj = 2) : a.p - a.e = 2 ∧ a.e = 0 := by
  unfold Delec.naboj at hq; omega

example := kviz_helij3_naboj ⟨2, 1, 0⟩ rfl (by decide)

/-- 3 je masno število; nevtronov je 3 - 2 = 1.
trditev: KEM-SS-1/zgradba-atoma#kviz-helij3-masno
besedilo: »$3$ je masno število. Nevtronov je $3 - 2 = 1$.« -/
theorem kviz_helij3_masno (a : Delec) (hZ : a.p = 2) (hA : a.masno = 3) : a.n = 3 - 2 ∧ a.n = 1 := by
  unfold Delec.masno at hA; omega

example := kviz_helij3_masno ⟨2, 1, 0⟩ rfl rfl

/-- Pozitivno nabit delec ima manj elektronov kot nevtralni atom z istim številom protonov.
trditev: KEM-SS-1/zgradba-atoma#kviz-helij3-plus
besedilo: »Plus pomeni manj elektronov, ne več.« -/
theorem kviz_helij3_plus (a b : Delec) (h : a.p = b.p) (ha : 0 < a.naboj) (hb : b.naboj = 0) : a.e < b.e := by
  unfold Delec.naboj at ha hb; omega

example := kviz_helij3_plus ⟨2, 1, 0⟩ ⟨2, 1, 2⟩ rfl (by decide) (by decide)

/-- ³₂He²⁺ ima natanko 1 nevtron in 0 elektronov.
trditev: KEM-SS-1/zgradba-atoma#kviz-helij3
besedilo: »$N = 3 - 2 = 1$. Nevtralni helij ima $2$ elektrona, naboj $2+$ pomeni dva manj, torej $0$.« -/
theorem kviz_helij3 (a : Delec) : (a.p = 2 ∧ a.masno = 3 ∧ a.naboj = 2) ↔ a = ⟨2, 3 - 2, 2 - 2⟩ := by
  obtain ⟨p, n, e⟩ := a
  simp only [Delec.masno, Delec.naboj, Delec.mk.injEq]; omega

/-- 70,0 je navadno povprečje mas 69 in 71, uteženo z 60 % in 40 % je drugačno.
trditev: KEM-SS-1/zgradba-atoma#kviz-galij-navadno
besedilo: »To je navadno povprečje. Izotopa nista enako pogosta: vsako maso pomnoži z njenim deležem.« -/
theorem kviz_galij_navadno : ((69 + 71) / 2 : ℝ) = 70.0 ∧ (60 / 100 * 69 + 40 / 100 * 71 : ℝ) ≠ 70.0 := by norm_num

/-- 70,2 dobimo z zamenjanima deležema; pogostejši je izotop z maso 69.
trditev: KEM-SS-1/zgradba-atoma#kviz-galij-zamenjana
besedilo: »Deleža si zamenjal. Pogostejši je lažji izotop $^{69}\mathrm{Ga}$.« -/
theorem kviz_galij_zamenjana : (0.40 * 69 + 0.60 * 71 : ℝ) = 70.2 ∧ (0.60 * 69 + 0.40 * 71 : ℝ) ≠ 70.2 ∧
    (0.40 : ℝ) < 0.60 := by norm_num

/-- Galij: 41,4 + 28,4 = 69,8, bliže 69 kot 71.
trditev: KEM-SS-1/zgradba-atoma#kviz-galij
besedilo: »$A_r = 0{,}60 \cdot 69 + 0{,}40 \cdot 71 = 41{,}4 + 28{,}4 = 69{,}8$. Rezultat je bližje $69$, ker je tega izotopa več.« -/
theorem kviz_galij (Ar : ℝ) (h : Ar = 60 / 100 * 69 + 40 / 100 * 71) : Ar = 0.60 * 69 + 0.40 * 71 ∧
    (0.60 * 69 : ℝ) = 41.4 ∧ (0.40 * 71 : ℝ) = 28.4 ∧ Ar = 69.8 ∧ |Ar - 69| < |Ar - 71| := by
  have : Ar = 69.8 := by rw [h]; norm_num
  subst this; norm_num [abs_of_neg, abs_of_pos]

example := kviz_galij 69.8 (by norm_num)

/-- Ion s pozitivnim nabojem ima manj elektronov kot protonov, zato ne 29 (= 26 + 3).
trditev: KEM-SS-1/zgradba-atoma#kviz-zelezo-plus
besedilo: »Pozitiven naboj pomeni, da je atom elektrone oddal, zato jih ima manj kot protonov.« -/
theorem kviz_zelezo_plus (a : Delec) (hZ : a.p = 26) (hq : a.naboj = 3) : a.e < a.p ∧ a.e ≠ 29 ∧ 26 + 3 = 29 := by
  unfold Delec.naboj at hq; omega

example := kviz_zelezo_plus ⟨26, 30, 23⟩ rfl (by decide)

/-- 30 je število nevtronov, 56 - 26.
trditev: KEM-SS-1/zgradba-atoma#kviz-zelezo-nevtroni
besedilo: »To je število nevtronov, $56 - 26$.« -/
theorem kviz_zelezo_nevtroni (a : Delec) (hZ : a.p = 26) (hA : a.masno = 56) : a.n = 56 - 26 ∧ a.n = 30 := by
  unfold Delec.masno at hA; omega

example := kviz_zelezo_nevtroni ⟨26, 30, 23⟩ rfl rfl

/-- Fe³⁺: 26 - 3 = 23 elektronov (nevtralni atom 26).
trditev: KEM-SS-1/zgradba-atoma#kviz-zelezo
besedilo: »Nevtralni atom železa ima $Z = 26$ elektronov. Naboj $3+$ pomeni tri elektrone manj: $26 - 3 = 23$.« -/
theorem kviz_zelezo (a : Delec) (hZ : a.p = 26) : (a.naboj = 0 ↔ a.e = 26) ∧ (a.naboj = 3 ↔ a.e = 26 - 3) ∧ 26 - 3 = 23 := by
  unfold Delec.naboj; omega

example := kviz_zelezo ⟨26, 30, 23⟩ rfl

/-- [Ne] 3s² 3p⁵ ima 17 elektronov (atom klora), anion enega več.
trditev: KEM-SS-1/zgradba-atoma#kviz-klorid-atom
besedilo: »To je atom klora s $17$ elektroni. Anion $\mathrm{Cl^-}$ ima en elektron več.« -/
theorem kviz_klorid_atom (a : Delec) (hZ : a.p = 17) (hq : a.naboj = -1) :
    elektroni (osnovno 10 ++ [(3, .s, 2), (3, .p, 5)]) = 17 ∧ a.e = 17 + 1 := by
  unfold Delec.naboj at hq; exact ⟨by decide, by omega⟩

example := kviz_klorid_atom ⟨17, 18, 18⟩ rfl (by decide)

/-- [Ne] 3s² 3p⁴ ima 16 elektronov, eden manj kot atom; ion z nabojem 1− jih ima 18.
trditev: KEM-SS-1/zgradba-atoma#kviz-klorid-odvzet
besedilo: »Elektron si odvzel. Minus pomeni, da je ion elektron sprejel, zato ima $18$ elektronov.« -/
theorem kviz_klorid_odvzet (a : Delec) (hZ : a.p = 17) (hq : a.naboj = -1) :
    elektroni (osnovno 10 ++ [(3, .s, 2), (3, .p, 4)]) = 17 - 1 ∧ a.e = 18 := by
  unfold Delec.naboj at hq; exact ⟨by decide, by omega⟩

example := kviz_klorid_odvzet ⟨17, 18, 18⟩ rfl (by decide)

/-- Argon že vsebuje 3s² 3p⁶; [Ar] 3s² 3p⁶ bi pomenilo 26 elektronov.
trditev: KEM-SS-1/zgradba-atoma#kviz-klorid-argon
besedilo: »Argon že vsebuje $3s^2\,3p^6$. Te elektrone bi štel dvakrat, skupaj $26$.« -/
theorem kviz_klorid_argon : (3, .s, 2) ∈ osnovno 18 ∧ (3, .p, 6) ∈ osnovno 18 ∧
    elektroni (osnovno 18 ++ [(3, .s, 2), (3, .p, 6)]) = 26 := by decide

/-- Cl⁻: 17 + 1 = 18 elektronov, 10 v [Ne] in še 3s² 3p⁶; to je argonova konfiguracija.
trditev: KEM-SS-1/zgradba-atoma#kviz-klorid
besedilo: »$\mathrm{Cl^-}$ ima $17 + 1 = 18$ elektronov: $10$ v delu, ki ga nadomesti $[\mathrm{Ne}]$, in še $3s^2\,3p^6$. Ta konfiguracija je enaka argonovi, zato jo lahko zapišeš tudi kot $[\mathrm{Ar}]$.« -/
theorem kviz_klorid (a : Delec) (hZ : a.p = 17) (hq : a.naboj = -1) : a.e = 17 + 1 ∧ a.e = 18 ∧ elektroni (osnovno 10) = 10 ∧
    osnovno a.e = osnovno 10 ++ [(3, .s, 2), (3, .p, 6)] ∧ osnovno a.e = osnovno 18 := by
  have : a.e = 18 := by unfold Delec.naboj at hq; omega
  rw [this]; decide

example := kviz_klorid ⟨17, 18, 18⟩ rfl (by decide)

/-- [Ne] ima 10 elektronov, torej enega manj kot atom natrija (naboj 1+); vzbujeni [Ne] 3p¹ jih ima še vedno 11.
trditev: KEM-SS-1/zgradba-atoma#kviz-natrij-ion
besedilo: »Tako zapišemo ion $\mathrm{Na^+}$, ki je elektron oddal. Pri vzbujanju elektron ostane v atomu.« -/
theorem kviz_natrij_ion (n : ℕ) : (⟨11, n, elektroni (osnovno 10)⟩ : Delec).naboj = 1 ∧
    elektroni (osnovno 10 ++ [(3, .p, 1)]) = 11 := by
  refine ⟨?_, by decide⟩
  rw [show elektroni (osnovno 10) = 10 by decide]
  simp [Delec.naboj]

/-- [Ne] 3s² ima 12 elektronov (osnovno stanje za `Z = 12`); število elektronov v vzbujenem atomu natrija je 11.
trditev: KEM-SS-1/zgradba-atoma#kviz-natrij-magnezij
besedilo: »Ta zapis ima $12$ elektronov, to je magnezij. Pri vzbujanju se število elektronov ne spremeni.« -/
theorem kviz_natrij_magnezij : elektroni (osnovno 10 ++ [(3, .s, 2)]) = 12 ∧ osnovno 12 = osnovno 10 ++ [(3, .s, 2)] ∧
    elektroni (osnovno 10 ++ [(3, .p, 1)]) = elektroni (osnovno 11) := by decide

end Evklid.Lekcije.KEM_SS_1.ZgradbaAtoma
