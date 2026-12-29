/-
vir: content/lessons/MAT-SS-4/matematicna-indukcija.md
sha256: b0dfbc3623045cea14f748fcd81190704798f7f325c48654baeb5bcc9ce6593e
Model: P : ℕ → Prop, naravna števila lekcije so n ≥ 1; vsota 1 + 2 + … + n je ∑ k ∈ Icc 1 n (ali range n s členom k + 1).
  Hanojski stolpi: lega pove za vsako ploščico (0 = najmanjša), na katerem od treh kolov je; poteza prestavi eno ploščico, če
  manjših ni ne na začetnem ne na ciljnem kolu; H n je najmanjše število potez od lege »vse na kolu 0« do »vse na kolu 2«.
  Zaporedje iz Naloge 1 je vsak a z `Rekurzija a`; S n in T n sta realni vsoti iz Naloge 2.
Ni v Leanu: zgodovina (Maurolico, Pascal); simulaciji (domine, Hanojski stolpi); analogija s plezalno steno; besedili nalog
  (rekurzivni predpis a₁ = 2, aₙ₊₁ = 3aₙ − 2 in definicija Sₙ sta vzeta kot definiciji, ustno vprašanje 2 je dokazano pri
  odgovoru); navodila o zapisu dokaza (»baza: preverimo P(n₀)«, »korak: izpeljemo P(n + 1)«, »predpostavko res uporabi«);
  razlaga, zakaj dokaza ne začnemo s P(n + 1), je dokazana le s primeroma (1 = −1 ⇒ 1 = 1; neresnična P(n + 1) ⇒ 0 = 0);
  »sto naključnih primerov ni dokaz« je dokazan s protiprimerom n² + n + 41; vprašanja, ponujeni odgovori in točkovanje;
  korak ustnega vprašanja 3, (n + 1)! > (n + 1)·2ⁿ > 2ⁿ⁺¹, je le v dokazu izreka `ustno3`.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_4.MatematicnaIndukcija

open Finset Filter Topology

/-! ## Razlaga -/

/-- Uvod in razlaga: 1 + 3 + 5 + … + (2n − 1) = n² za vsak n (P(n)); n-to liho število je 2n − 1.
trditev: MAT-SS-4/matematicna-indukcija#liha-vsota
besedilo: »$$P(n):\quad 1 + 3 + 5 + \dots + (2n - 1) = n^2$$« -/
theorem liha_vsota (n : ℕ) : ∑ k ∈ range n, (2 * k + 1) = n ^ 2 := by
  induction n with
  | zero => simp
  | succ n ih => rw [sum_range_succ, ih]; ring

/-- Razlaga: začetna primera: n = 1 da 1 = 1², n = 4 da 1 + 3 + 5 + 7 = 16 = 4².
trditev: MAT-SS-4/matematicna-indukcija#liha-primeri
besedilo: »Za $n = 1$: leva stran je $1$, desna $1^2 = 1$. Za $n = 4$: $1 + 3 + 5 + 7 = 16 = 4^2$. Trditev velja za začetne primere.« -/
theorem liha_primeri : 1 = 1 ^ 2 ∧ 1 + 3 + 5 + 7 = 16 ∧ 16 = 4 ^ 2 := by norm_num

/-- Razlaga, korak: naslednje liho število je 2(n + 1) − 1 = 2n + 1 in n² + 2n + 1 = (n + 1)²;
stožci: kvadrat n × n dopolni pas n + n + 1 = 2n + 1 stožcev.
trditev: MAT-SS-4/matematicna-indukcija#liha-korak
besedilo: »Naslednje liho število je $2(n + 1) - 1 = 2n + 1$. Če ga prištejemo: $$1 + 3 + \dots + (2n - 1) + (2n + 1) = n^2 + 2n + 1$$ Desna stran je $(n + 1)^2$. Torej trditev velja tudi za $n + 1$. S stožci: kvadrat $n \times n$ dopolniš s pasom $2n + 1$ stožcev (vrstica in stolpec po $n$ ter vogal)« -/
theorem liha_korak (n : ℤ) :
    2 * (n + 1) - 1 = 2 * n + 1 ∧ n ^ 2 + (2 * n + 1) = n ^ 2 + 2 * n + 1 ∧
    n ^ 2 + 2 * n + 1 = (n + 1) ^ 2 ∧ n + n + 1 = 2 * n + 1 := by
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- Korak zgleda: za (2n − 1) je naslednje liho število 2(n + 1) − 1 = 2n + 1 (najmanjše liho število, večje od 2n − 1).
trditev: MAT-SS-4/matematicna-indukcija#naslednje-liho
besedilo: »Naslednje liho število je $2(n + 1) - 1 = 2n + 1$« -/
theorem naslednje_liho (n : ℕ) (hn : 1 ≤ n) : 2 * (n + 1) - 1 = 2 * n + 1 ∧
    IsLeast {m : ℕ | Odd m ∧ 2 * n - 1 < m} (2 * n + 1) := by
  refine ⟨by omega, ⟨⟨n, rfl⟩, by omega⟩, ?_⟩
  rintro m ⟨⟨k, rfl⟩, h⟩
  omega
/-- Predpostavka trditve `naslednje_liho` se da izpolniti (n = 4: za 7 pride 9). -/
example := naslednje_liho 4 (by norm_num)

/-- Korak zgleda: vsota prvih n lihih števil in naslednje liho število dasta n² + 2n + 1.
trditev: MAT-SS-4/matematicna-indukcija#liha-pristejemo
besedilo: »$$1 + 3 + \dots + (2n - 1) + (2n + 1) = n^2 + 2n + 1$$« -/
theorem liha_pristejemo (n : ℕ) :
    ∑ k ∈ Icc 1 n, (2 * (k : ℤ) - 1) + (2 * n + 1) = n ^ 2 + 2 * n + 1 := by
  induction n with
  | zero => simp
  | succ n ih => rw [sum_Icc_succ_top (by omega)]; push_cast at ih ⊢; linarith

/-- Bolj natančno: načelo matematične indukcije, dokazano kot v lekciji z najmanjšim protiprimerom
m: P(1) velja, zato je m > 1, P(m − 1) velja, po koraku tudi P(m), protislovje.
trditev: MAT-SS-4/matematicna-indukcija#nacelo
besedilo: »Če je $P(1)$ resnična in za vsak $n \in \mathbb{N}$ velja $P(n) \Rightarrow P(n + 1)$, je $P(n)$ resnična za vsa $n \in \mathbb{N}$.« -/
theorem nacelo (P : ℕ → Prop) (h1 : P 1) (hk : ∀ n, 1 ≤ n → P n → P (n + 1)) :
    ∀ n, 1 ≤ n → P n := by
  by_contra hc
  push Not at hc
  classical
  let m := Nat.find hc
  have hm : 1 ≤ m ∧ ¬ P m := Nat.find_spec hc
  have hmin : ∀ k < m, ¬ (1 ≤ k ∧ ¬ P k) := fun k hk => Nat.find_min hc hk
  have hm1 : m ≠ 1 := fun h => hm.2 (h ▸ h1)
  have hprev : P (m - 1) := by
    by_contra hp
    exact hmin (m - 1) (by omega) ⟨by omega, hp⟩
  have := hk (m - 1) (by omega) hprev
  rw [show m - 1 + 1 = m by omega] at this
  exact hm.2 this

/-- Bolj natančno, različice: indukcija z bazo pri n₀ (P(n₀) in korak za n ≥ n₀ ⇒ P(n) za vse n ≥ n₀).
trditev: MAT-SS-4/matematicna-indukcija#nacelo-n0
besedilo: »Baza je lahko pri $n_0$ namesto pri $1$; dokaz velja za $n \ge n_0$.« -/
theorem nacelo_n0 (P : ℕ → Prop) (n₀ : ℕ) (h0 : P n₀) (hk : ∀ n, n₀ ≤ n → P n → P (n + 1)) :
    ∀ n, n₀ ≤ n → P n := fun n hn => Nat.le_induction h0 hk n hn

/-- Ko trditev velja šele od n₀ naprej: P(n) velja za vse n ≥ n₀ natanko tedaj, ko veljata baza P(n₀) in korak za vse
n ≥ n₀. Taka trditev je n² < 2ⁿ: od 5 naprej velja, pri 4 še ne.
trditev: MAT-SS-4/matematicna-indukcija#od-n0
besedilo: »Nekatere trditve veljajo šele od nekega $n_0$ naprej. Takrat baza preveri $P(n_0)$, korak pa dokažemo za vse $n \ge n_0$.« -/
theorem od_n0 : (∀ (P : ℕ → Prop) (n₀ : ℕ),
      (∀ n, n₀ ≤ n → P n) ↔ P n₀ ∧ ∀ n, n₀ ≤ n → P n → P (n + 1)) ∧
    ¬ 4 ^ 2 < 2 ^ 4 ∧ ∀ n, 5 ≤ n → n ^ 2 < 2 ^ n := by
  refine ⟨fun P n₀ => ⟨fun h => ⟨h n₀ le_rfl, fun n hn _ => h _ (by omega)⟩, fun h => nacelo_n0 P n₀ h.1 h.2⟩,
    by norm_num, nacelo_n0 _ 5 (by norm_num) fun n hn ih => ?_⟩
  rw [pow_succ 2 n]; nlinarith
/-- Predpostavke trditve `od_n0` se dajo izpolniti (P(n): n ≥ 5 ⇒ n² < 2ⁿ, n₀ = 5). -/
example := (od_n0.1 (fun n => n ^ 2 < 2 ^ n) 5).1 od_n0.2.2 |>.2 5 le_rfl (by norm_num)
/-- Predpostavka trditve `od_n0` se da izpolniti (n = 5). -/
example := od_n0.2.2 5 le_rfl

/-- Zakaj načelo drži: če P(1) velja in množica protiprimerov (števil n ≥ 1, za katera P(n) ne velja) ni prazna, ima
najmanjši element m; zanj je m > 1, m − 1 je naravno število in P(m − 1) velja; korak bi dal P(m), zato korak ne more
veljati za vse n.
trditev: MAT-SS-4/matematicna-indukcija#najmanjsi-protiprimer
besedilo: »Vsaka neprazna množica naravnih števil ima najmanjši element; označimo ga z $m$. Ker $P(1)$ velja, je $m > 1$, zato je $m - 1$ naravno število in $P(m - 1)$ velja, ker je $m$ najmanjši protiprimer. Po koraku potem velja tudi $P(m)$, kar je protislovje.« -/
theorem najmanjsi_protiprimer (P : ℕ → Prop) (h1 : P 1) (h : {n | 1 ≤ n ∧ ¬ P n}.Nonempty) :
    (∀ s : Set ℕ, s.Nonempty → ∃ m, IsLeast s m) ∧ ∃ m, IsLeast {n | 1 ≤ n ∧ ¬ P n} m ∧ 1 < m ∧ 1 ≤ m - 1 ∧ P (m - 1) ∧
      ¬ ∀ n, 1 ≤ n → P n → P (n + 1) := by
  classical
  refine ⟨fun s h => ⟨sInf s, Nat.sInf_mem h, fun _ => Nat.sInf_le⟩, ?_⟩
  have hm := Nat.find_spec h
  have hl : ∀ x ∈ {n | 1 ≤ n ∧ ¬ P n}, Nat.find h ≤ x := fun x hx => Nat.find_min' h hx
  generalize Nat.find h = m at hm hl
  have m1 : m ≠ 1 := fun e => hm.2 (e ▸ h1)
  have mg : 1 < m := lt_of_le_of_ne hm.1 (Ne.symm m1)
  have p : P (m - 1) := by
    by_contra hp
    have := hl (m - 1) ⟨by omega, hp⟩
    omega
  refine ⟨m, ⟨hm, hl⟩, mg, by omega, p, fun k => hm.2 ?_⟩
  have := k (m - 1) (by omega) p
  rwa [Nat.sub_add_cancel hm.1] at this
/-- Predpostavki trditve `najmanjsi_protiprimer` se dasta izpolniti (P(n): n = 1; najmanjši protiprimer je 2). -/
example := najmanjsi_protiprimer (fun n => n = 1) rfl ⟨2, by norm_num, by norm_num⟩

/-- Povzetek: indukcija z bazo n₀ dokaže P(n) za vsa naravna števila n ≥ n₀ (vsa so v množici rešitev).
trditev: MAT-SS-4/matematicna-indukcija#povzetek-indukcija
besedilo: »**Matematična indukcija** dokaže trditev $P(n)$ za vsa naravna števila $n \ge n_0$.« -/
theorem povzetek_indukcija (P : ℕ → Prop) (n₀ : ℕ) (h0 : P n₀) (hk : ∀ n, n₀ ≤ n → P n → P (n + 1)) :
    Set.Ici n₀ ⊆ {n | P n} := fun n hn => nacelo_n0 P n₀ h0 hk n hn
/-- Predpostavke trditve `povzetek_indukcija` se dajo izpolniti (n² < 2ⁿ, n₀ = 5). -/
example := povzetek_indukcija (fun n => n ^ 2 < 2 ^ n) 5 (by norm_num) ((od_n0.1 _ 5).1 od_n0.2.2).2

/-- Ustno vprašanje 1: iz baze P(n₀) in koraka sledi P(n) za vse n ≥ n₀. Brez baze korak ne dokaže ničesar (2n + 1 je sodo:
korak velja, trditev za noben n), brez koraka pa trditev lahko velja le za preverjene primere 1, …, N.
trditev: MAT-SS-4/matematicna-indukcija#ustno1
besedilo: »Baza zagotovi začetek, korak pa prenos na naslednje število, zato trditev velja za $n_0$, $n_0 + 1$, $n_0 + 2$ in tako naprej. Brez baze korak ne dokaže ničesar, brez koraka pa trditev velja le za preverjene primere.« -/
theorem ustno1 :
    (∀ (P : ℕ → Prop) (n₀ : ℕ), P n₀ → (∀ n, n₀ ≤ n → P n → P (n + 1)) → ∀ n, n₀ ≤ n → P n) ∧
    (∃ P : ℕ → Prop, (∀ n, P n → P (n + 1)) ∧ ∀ n, ¬ P n) ∧
    ∀ N : ℕ, ∃ P : ℕ → Prop, (∀ n, 1 ≤ n → n ≤ N → P n) ∧ ∀ n, N < n → ¬ P n :=
  ⟨nacelo_n0, ⟨fun n => 2 ∣ 2 * n + 1, fun n h => by omega, fun n => by omega⟩,
    fun N => ⟨fun n => n ≤ N, fun _ _ h => h, fun _ h => not_le.2 h⟩⟩
/-- Predpostavke trditve `ustno1` se dajo izpolniti (P(n): n ≥ 1, n₀ = 1). -/
example := ustno1.1 (fun n => 1 ≤ n) 1 le_rfl (fun n _ _ => by simp) 3 (by norm_num)

/-- Pogoste napake: iz P(n + 1) lahko pridemo do resnične enakosti 0 = 0, čeprav je P(n + 1) napačna za vsak n. Tak P(n) je
»1 + 2 + … + n = (n² + n + 2)/2« (zapisano brez ulomka).
trditev: MAT-SS-4/matematicna-indukcija#krozen-dokaz
besedilo: »Krožen je dokaz, ki začne s $P(n + 1)$ in pride do $0 = 0$.« -/
theorem krozen_dokaz : ∃ P : ℕ → Prop, (∀ n, P n ↔ 2 * ∑ k ∈ Icc 1 n, k = n ^ 2 + n + 2) ∧
    ∀ n, (P (n + 1) → 0 = 0) ∧ ¬ P (n + 1) := by
  have s : ∀ n, 2 * ∑ k ∈ Icc 1 n, k = n ^ 2 + n := fun n => by
    induction n with
    | zero => simp
    | succ n ih => rw [sum_Icc_succ_top (by omega), mul_add, ih]; ring
  exact ⟨fun n => 2 * ∑ k ∈ Icc 1 n, k = n ^ 2 + n + 2, fun _ => Iff.rfl, fun n => ⟨fun _ => rfl, by show ¬ _ = _; rw [s]; omega⟩⟩

/-- Bolj natančno, krepka indukcija: če iz P(k) za vse k od n₀ do n sledi P(n + 1) in velja P(n₀),
velja P(n) za vse n ≥ n₀.
trditev: MAT-SS-4/matematicna-indukcija#krepka
besedilo: »Pri **krepki indukciji** v koraku predpostavimo, da $P(k)$ velja za vse $k$ od $n_0$ do $n$, ne le za $n$; to je priročno, ko je izraz za $n + 1$ odvisen od več prejšnjih.« -/
theorem krepka (P : ℕ → Prop) (n₀ : ℕ) (h0 : P n₀)
    (hk : ∀ n, n₀ ≤ n → (∀ k, n₀ ≤ k → k ≤ n → P k) → P (n + 1)) : ∀ n, n₀ ≤ n → P n := by
  have : ∀ n, n₀ ≤ n → ∀ k, n₀ ≤ k → k ≤ n → P k := by
    intro n hn
    induction n, hn using Nat.le_induction with
    | base => intro k hk1 hk2; rwa [show k = n₀ by omega]
    | succ n hn ih =>
      intro k hk1 hk2
      rcases Nat.lt_or_ge k (n + 1) with h | h
      · exact ih k hk1 (by omega)
      · rw [show k = n + 1 by omega]; exact hk n hn ih
  exact fun n hn => this n hn n hn le_rfl
/-- Predpostavke trditve `krepka` se dajo izpolniti (P(n) := 1 ≤ n, n₀ = 1). -/
example : (fun n : ℕ => 1 ≤ n) 1 ∧
    ∀ n, 1 ≤ n → (∀ k, 1 ≤ k → k ≤ n → (fun n : ℕ => 1 ≤ n) k) → (fun n : ℕ => 1 ≤ n) (n + 1) :=
  ⟨le_rfl, fun n _ _ => by show 1 ≤ n + 1; omega⟩
/-- Predpostavke trditve `krepka` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (fun n : ℕ => 1 ≤ n) 1 ∧ ∀ n, 1 ≤ n → (∀ k, 1 ≤ k → k ≤ n → (fun n : ℕ => 1 ≤ n) k) → (fun n : ℕ => 1 ≤ n) (n + 1) :=
    ⟨le_rfl, fun n _ _ => by show 1 ≤ n + 1; omega⟩
  krepka (h0 := w.1) (hk := w.2)

/-- Primeri za načela (predpostavke so izpolnljive): P(n) := 1 ≤ n. Trditve: `nacelo` in `nacelo_n0` (n₀ = 1). -/
example : (fun n : ℕ => 1 ≤ n) 1 ∧ ∀ n, 1 ≤ n → (fun n : ℕ => 1 ≤ n) n → (fun n : ℕ => 1 ≤ n) (n + 1) :=
  ⟨le_rfl, fun n _ h => by simp only at h ⊢; omega⟩
/-- Predpostavke trditve `nacelo_n0` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (fun n : ℕ => 1 ≤ n) 1 ∧ ∀ n, 1 ≤ n → (fun n : ℕ => 1 ≤ n) n → (fun n : ℕ => 1 ≤ n) (n + 1) :=
    ⟨le_rfl, fun n _ h => by simp only at h ⊢; omega⟩
  nacelo_n0 (h0 := w.1) (hk := w.2)
/-- Predpostavke trditve `nacelo` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (fun n : ℕ => 1 ≤ n) 1 ∧ ∀ n, 1 ≤ n → (fun n : ℕ => 1 ≤ n) n → (fun n : ℕ => 1 ≤ n) (n + 1) :=
    ⟨le_rfl, fun n _ h => by simp only at h ⊢; omega⟩
  nacelo (h1 := w.1) (hk := w.2)

/-- Razlaga, »Premisli« in pogoste napake: za »2n + 1 je deljivo z 2« korak velja (2n + 1 deljivo z 2 ⇒
2(n + 1) + 1 = (2n + 1) + 2 deljivo z 2), baza ne (3 ni sodo), trditev ne velja za noben n.
izpolnljivo: ročno – predpostavka »2 ∣ 2n + 1« je namenoma napačna za vsak n; ravno to izrek pove.
trditev: MAT-SS-4/matematicna-indukcija#brez-baze
besedilo: »Trditev »$2n + 1$ je deljivo z $2$« ima pravilen korak ($2(n + 1) + 1$ je za $2$ večje od $2n + 1$), baza pa ne drži: $3$ ni sodo. Trditev ne velja za noben $n$.« -/
theorem brez_baze :
    (∀ n : ℕ, 2 ∣ 2 * n + 1 → 2 ∣ 2 * (n + 1) + 1) ∧ ¬ 2 ∣ 2 * 1 + 1 ∧ ∀ n : ℕ, ¬ 2 ∣ 2 * n + 1 := by
  refine ⟨fun n h => ?_, by decide, fun n => by omega⟩
  rw [show 2 * (n + 1) + 1 = (2 * n + 1) + 2 by ring]
  exact dvd_add h (dvd_refl 2)

/-- Razlaga, »Premisli«: iz neresnične trditve 1 = −1 s kvadriranjem dobimo resnično 1 = 1.
izpolnljivo: ročno – predpostavka 1 = −1 je namenoma napačna; ravno to izrek pove.
trditev: MAT-SS-4/matematicna-indukcija#iz-napacne
besedilo: »Iz napačne trditve lahko izpeljemo tudi resnično: iz $1 = -1$ s kvadriranjem dobimo $1 = 1$.« -/
theorem iz_napacne : (1 : ℤ) ≠ -1 ∧ ((1 : ℤ) = -1 → (1 : ℤ) ^ 2 = (-1) ^ 2) ∧ (1 : ℤ) ^ 2 = (-1) ^ 2 :=
  ⟨by norm_num, fun _ => by norm_num, by norm_num⟩

/-! ## Rešeni primeri -/

/-- Primer 1: 1 + 2 + … + n = n(n + 1)/2 za vsak n (v ℝ), z bazo 1 = 1·2/2 in korakom
n(n + 1)/2 + (n + 1) = (n + 1)(n/2 + 1) = (n + 1)(n + 2)/2.
trditev: MAT-SS-4/matematicna-indukcija#primer1
besedilo: »Odgovor: vsota je vedno $\frac{n(n + 1)}{2}$« -/
theorem primer1 (n : ℕ) : ∑ k ∈ range n, ((k : ℝ) + 1) = n * (n + 1) / 2 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, ih]
    push_cast
    calc (n : ℝ) * (n + 1) / 2 + (n + 1) = (n + 1) * (n / 2 + 1) := by ring
      _ = (n + 1) * (n + 2) / 2 := by ring
      _ = (n + 1) * (n + 1 + 1) / 2 := by ring

/-- Vsota prvih n naravnih števil (od 1 do n) je n(n + 1)/2.
trditev: MAT-SS-4/matematicna-indukcija#primer1-formula
besedilo: »$P(n)$: $1 + 2 + \dots + n = \dfrac{n(n + 1)}{2}$« -/
theorem primer1_formula (n : ℕ) : ∑ k ∈ Icc 1 n, (k : ℝ) = n * (n + 1) / 2 := by
  induction n with
  | zero => simp
  | succ n ih => rw [sum_Icc_succ_top (by omega), ih]; push_cast; ring

/-- Primer 1, koraka 2 in 3: predpostavka 1 + 2 + … + n = n(n + 1)/2 velja pri n = 1 in za vsak n da trditev za n + 1.
trditev: MAT-SS-4/matematicna-indukcija#primer1-predpostavka
besedilo: »Predpostavka: za neki $n$ velja $1 + 2 + \dots + n = \frac{n(n + 1)}{2}$.« -/
theorem primer1_predpostavka : (∑ k ∈ Icc 1 1, ((k : ℕ) : ℝ) = 1 * (1 + 1) / 2) ∧
    ∀ n : ℕ, ∑ k ∈ Icc 1 n, (k : ℝ) = n * (n + 1) / 2 →
      ∑ k ∈ Icc 1 (n + 1), (k : ℝ) = (n + 1) * (n + 2) / 2 := by
  refine ⟨by simp, fun n h => ?_⟩
  rw [sum_Icc_succ_top (by omega), h]; push_cast; ring
/-- Predpostavka trditve `primer1_predpostavka` se da izpolniti (n = 1). -/
example := primer1_predpostavka.2 1 (by simp)

/-- Primer 1, cilj: 1 + 2 + … + n + (n + 1) = (n + 1)(n + 2)/2 za vsak n.
trditev: MAT-SS-4/matematicna-indukcija#primer1-cilj
besedilo: »Cilj: $1 + 2 + \dots + n + (n + 1) = \frac{(n + 1)(n + 2)}{2}$.« -/
theorem primer1_cilj (n : ℕ) : ∑ k ∈ Icc 1 n, (k : ℝ) + (n + 1) = (n + 1) * (n + 2) / 2 := by
  rw [primer1_formula]; ring

/-- Primer 1, korak 5: n(n + 1)/2 + (n + 1) = (n + 1)(n/2 + 1) = (n + 1)(n + 2)/2.
trditev: MAT-SS-4/matematicna-indukcija#primer1-izpostavimo
besedilo: »Izpostavimo $n + 1$: $\frac{n(n + 1)}{2} + (n + 1) = (n + 1)\left(\frac{n}{2} + 1\right) = \frac{(n + 1)(n + 2)}{2}$, kar je cilj.« -/
theorem primer1_izpostavimo (n : ℝ) : n * (n + 1) / 2 + (n + 1) = (n + 1) * (n / 2 + 1) ∧
    (n + 1) * (n / 2 + 1) = (n + 1) * (n + 2) / 2 := by constructor <;> ring

/-- Primer 1, baza: pri n = 1 je 1 = 1·2/2.
trditev: MAT-SS-4/matematicna-indukcija#primer1-baza
besedilo: »Baza, $n = 1$: leva stran je $1$, desna $\frac{1 \cdot 2}{2} = 1$.« -/
theorem primer1_baza : (1 : ℝ) = 1 * 2 / 2 := by norm_num

/-- Primer 1: pri n + 1 ekipah je tekem 1 + 2 + … + n = C(n + 1, 2) (vsak par ekip enkrat);
pri 11 ekipah je to 10·11/2 = 55.
trditev: MAT-SS-4/matematicna-indukcija#primer1-tekme
besedilo: »Za $11$ ekip: $\frac{10 \cdot 11}{2} = 55$.« -/
theorem primer1_tekme (n : ℕ) :
    ∑ k ∈ range (n + 1), k = (n + 1).choose 2 ∧ (10 * 11 / 2 : ℝ) = 55 ∧ (11).choose 2 = 55 := by
  refine ⟨?_, by norm_num, by decide⟩
  rw [sum_range_id, Nat.choose_two_right]

/-- Primer 2, obrazec: (n + 1)³ = n³ + 3n² + 3n + 1; vsota večkratnikov 3 je večkratnik 3.
trditev: MAT-SS-4/matematicna-indukcija#primer2-obrazec
besedilo: »$(n + 1)^3 = n^3 + 3n^2 + 3n + 1$; vsota večkratnikov $3$ je večkratnik $3$.« -/
theorem primer2_obrazec : (∀ n : ℤ, (n + 1) ^ 3 = n ^ 3 + 3 * n ^ 2 + 3 * n + 1) ∧
    ∀ a b : ℤ, 3 ∣ a → 3 ∣ b → 3 ∣ a + b := ⟨fun n => by ring, fun _ _ => dvd_add⟩
/-- Predpostavki trditve `primer2_obrazec` se dasta izpolniti (6 in 9). -/
example := primer2_obrazec.2 6 9 (by norm_num) (by norm_num)

/-- Primer 2, baza: 1³ + 2·1 = 3 je deljivo s 3.
trditev: MAT-SS-4/matematicna-indukcija#primer2-baza
besedilo: »Baza, $n = 1$: $1^3 + 2 \cdot 1 = 3$, deljivo s $3$.« -/
theorem primer2_baza : 1 ^ 3 + 2 * 1 = 3 ∧ 3 ∣ 1 ^ 3 + 2 * 1 := by norm_num

/-- Primer 2, predpostavka: za vsako naravno število n je n³ + 2n = 3k pri natanko enem celem k.
trditev: MAT-SS-4/matematicna-indukcija#primer2-predpostavka
besedilo: »Predpostavka: $n^3 + 2n = 3k$ za neko celo število $k$.« -/
theorem primer2_predpostavka (n : ℕ) : ∃! k : ℤ, (n : ℤ) ^ 3 + 2 * n = 3 * k := by
  have h : ∃ k : ℤ, (n : ℤ) ^ 3 + 2 * n = 3 * k := by
    induction n with
    | zero => exact ⟨0, by simp⟩
    | succ n ih => obtain ⟨k, hk⟩ := ih; exact ⟨k + n ^ 2 + n + 1, by push_cast; linear_combination hk⟩
  obtain ⟨k, hk⟩ := h
  exact ⟨k, hk, fun y hy => by simp only at hy; omega⟩

/-- Primer 2, korak 3: (n + 1)³ + 2(n + 1) = n³ + 3n² + 5n + 3.
trditev: MAT-SS-4/matematicna-indukcija#primer2-razvoj
besedilo: »Izraz za $n + 1$ razvijemo: $(n + 1)^3 + 2(n + 1) = n^3 + 3n^2 + 5n + 3$.« -/
theorem primer2_razvoj (n : ℤ) : (n + 1) ^ 3 + 2 * (n + 1) = n ^ 3 + 3 * n ^ 2 + 5 * n + 3 := by ring

/-- Primer 2, korak 4: n³ + 3n² + 5n + 3 = (n³ + 2n) + 3(n² + n + 1).
trditev: MAT-SS-4/matematicna-indukcija#primer2-preuredimo
besedilo: »Preuredimo, da se pojavi izraz iz predpostavke: $n^3 + 3n^2 + 5n + 3 = (n^3 + 2n) + 3(n^2 + n + 1)$.« -/
theorem primer2_preuredimo (n : ℤ) :
    n ^ 3 + 3 * n ^ 2 + 5 * n + 3 = (n ^ 3 + 2 * n) + 3 * (n ^ 2 + n + 1) := by ring

/-- Primer 2, korak 5: če je n³ + 2n = 3k, je izraz za n + 1 enak 3(k + n² + n + 1).
trditev: MAT-SS-4/matematicna-indukcija#primer2-korak
besedilo: »Prvi oklepaj je po predpostavki $3k$, drugi člen je očitno večkratnik $3$: skupaj $3(k + n^2 + n + 1)$.« -/
theorem primer2_korak (n k : ℤ) (h : n ^ 3 + 2 * n = 3 * k) :
    (n ^ 3 + 2 * n) + 3 * (n ^ 2 + n + 1) = 3 * (k + n ^ 2 + n + 1) := by rw [h]; ring
/-- Predpostavka trditve `primer2_korak` se da izpolniti (n = 4, k = 24). -/
example := primer2_korak 4 24 (by norm_num)

/-- Primer 2: n³ + 2n je deljivo s 3 za vsak n; korak: (n + 1)³ + 2(n + 1) = n³ + 3n² + 5n + 3
= (n³ + 2n) + 3(n² + n + 1), in iz n³ + 2n = 3k sledi 3(k + n² + n + 1); baza 1 + 2 = 3; preizkus
n = 4: 72 = 3·24.
trditev: MAT-SS-4/matematicna-indukcija#primer2
besedilo: »Odgovor: $n^3 + 2n$ je deljivo s $3$ za vsako naravno število« -/
theorem primer2 (n : ℕ) : 3 ∣ n ^ 3 + 2 * n := by
  induction n with
  | zero => simp
  | succ n ih =>
    obtain ⟨k, hk⟩ := ih
    refine ⟨k + n ^ 2 + n + 1, ?_⟩
    calc (n + 1) ^ 3 + 2 * (n + 1) = n ^ 3 + 3 * n ^ 2 + 5 * n + 3 := by ring
      _ = (n ^ 3 + 2 * n) + 3 * (n ^ 2 + n + 1) := by ring
      _ = 3 * k + 3 * (n ^ 2 + n + 1) := by rw [hk]
      _ = 3 * (k + n ^ 2 + n + 1) := by ring

/-- Primer 2: baza 1³ + 2·1 = 3 in preizkus n = 4: 4³ + 2·4 = 72 = 3·24.
trditev: MAT-SS-4/matematicna-indukcija#primer2-racuni
besedilo: »preizkus: $n = 4$ da $72 = 3 \cdot 24$« -/
theorem primer2_racuni : 1 ^ 3 + 2 * 1 = 3 ∧ 4 ^ 3 + 2 * 4 = 72 ∧ 72 = 3 * 24 := by norm_num

/-- Primer 3, tabela: 2ⁿ = 2, 4, 8, 16, 32 in n² = 1, 4, 9, 16, 25 za n = 1, …, 5.
trditev: MAT-SS-4/matematicna-indukcija#primer3-tabela
besedilo: »$n = 1, 2, 3, 4, 5$ da $2^n = 2, 4, 8, 16, 32$ in $n^2 = 1, 4, 9, 16, 25$.« -/
theorem primer3_tabela :
    (List.range 5).map (fun k => 2 ^ (k + 1)) = [2, 4, 8, 16, 32] ∧
    (List.range 5).map (fun k => (k + 1) ^ 2) = [1, 4, 9, 16, 25] := by decide

/-- Primer 3, koraka 5–6: 2n² − (n + 1)² = (n − 1)² − 2; za n ≥ 5 je (n − 1)² ≥ 16, razlika je pozitivna
že za n ≥ 3 ((n − 1)² ≥ 2² > 2).
trditev: MAT-SS-4/matematicna-indukcija#primer3-pomozna
besedilo: »Razlika je $2n^2 - (n + 1)^2 = (n - 1)^2 - 2$. 6. Za $n \ge 5$ je $(n - 1)^2 \ge 16$, zato je razlika pozitivna in $2^{n + 1} > (n + 1)^2$. (Razlika je pozitivna že od $n = 3$ naprej, saj je $2^2 - 2 > 0$; korak torej velja za $n \ge 3$.)« -/
theorem primer3_pomozna (n : ℤ) :
    2 * n ^ 2 - (n + 1) ^ 2 = (n - 1) ^ 2 - 2 ∧ (5 ≤ n → 16 ≤ (n - 1) ^ 2) ∧
    (3 ≤ n → 0 < (n - 1) ^ 2 - 2) := by
  refine ⟨by ring, fun h => by nlinarith, fun h => by nlinarith⟩

/-- Primer 3: 2ⁿ > n² za vsak n ≥ 5 (baza 32 > 25; korak 2ⁿ⁺¹ = 2·2ⁿ > 2n² ≥ (n + 1)²).
trditev: MAT-SS-4/matematicna-indukcija#primer3
besedilo: »Odgovor: od $5.$ kroga naprej podvajanje vedno prinese več točk.« -/
theorem primer3 : ∀ n : ℕ, 5 ≤ n → n ^ 2 < 2 ^ n := by
  intro n hn
  induction n, hn using Nat.le_induction with
  | base => norm_num
  | succ n hn ih =>
    have h2 : (n + 1) ^ 2 ≤ 2 * n ^ 2 := by nlinarith
    calc (n + 1) ^ 2 ≤ 2 * n ^ 2 := h2
      _ < 2 * 2 ^ n := by omega
      _ = 2 ^ (n + 1) := by ring
/-- Predpostavki trditve `primer3_pomozna` se dasta izpolniti (n = 5 oziroma n = 3). -/
example := And.intro ((primer3_pomozna 5).2.1 le_rfl) ((primer3_pomozna 3).2.2 le_rfl)

/-- Primer 3, obrazec: če velja P(n₀) in za vsak n ≥ n₀ iz P(n) sledi P(n + 1), nobeno število n ≥ n₀ ni izjema.
trditev: MAT-SS-4/matematicna-indukcija#primer3-obrazec
besedilo: »Indukcija z bazo pri $n_0$: preveri $P(n_0)$, nato korak $P(n) \Rightarrow P(n + 1)$ za $n \ge n_0$.« -/
theorem primer3_obrazec (P : ℕ → Prop) (n₀ : ℕ) (h0 : P n₀) (hk : ∀ n, n₀ ≤ n → P n → P (n + 1)) :
    ¬ ∃ n, n₀ ≤ n ∧ ¬ P n := fun ⟨n, hn, h⟩ => h (nacelo_n0 P n₀ h0 hk n hn)
/-- Predpostavke trditve `primer3_obrazec` se dajo izpolniti (n² < 2ⁿ, n₀ = 5). -/
example := primer3_obrazec (fun n => n ^ 2 < 2 ^ n) 5 (by norm_num) ((od_n0.1 _ 5).1 od_n0.2.2).2

/-- Primer 3, baza: 2⁵ = 32 > 25 = 5².
trditev: MAT-SS-4/matematicna-indukcija#primer3-baza
besedilo: »Baza, $n = 5$: $32 > 25$. Drži.« -/
theorem primer3_baza : 2 ^ 5 = 32 ∧ 5 ^ 2 = 25 ∧ 32 > 25 := by norm_num

/-- Primer 3, predpostavka: 2ⁿ > n² velja natanko za n = 0, n = 1 in vse n ≥ 5, torej jo pri n ≥ 5 smemo vzeti.
trditev: MAT-SS-4/matematicna-indukcija#primer3-predpostavka
besedilo: »Predpostavka: $2^n > n^2$ za neki $n \ge 5$.« -/
theorem primer3_predpostavka (n : ℕ) : 2 ^ n > n ^ 2 ↔ n = 0 ∨ n = 1 ∨ 5 ≤ n := by
  constructor
  · intro h
    by_contra hc
    have : n = 2 ∨ n = 3 ∨ n = 4 := by omega
    rcases this with rfl | rfl | rfl <;> norm_num at h
  · rintro (rfl | rfl | h)
    · norm_num
    · norm_num
    · exact primer3 n h

/-- Primer 3, korak 4: iz predpostavke 2ⁿ > n² sledi 2ⁿ⁺¹ = 2·2ⁿ > 2n².
trditev: MAT-SS-4/matematicna-indukcija#primer3-korak
besedilo: »Korak: $2^{n + 1} = 2 \cdot 2^n > 2n^2$ po predpostavki.« -/
theorem primer3_korak (n : ℕ) (h : 2 ^ n > n ^ 2) : 2 ^ (n + 1) = 2 * 2 ^ n ∧ 2 * 2 ^ n > 2 * n ^ 2 :=
  ⟨by ring, by omega⟩
/-- Predpostavka trditve `primer3_korak` se da izpolniti (n = 5). -/
example := primer3_korak 5 (by norm_num)

/-- Primer 3, korak 5: 2n² ≥ (n + 1)² pri n ≥ 5; razlika je 2n² − (n + 1)² = (n − 1)² − 2.
trditev: MAT-SS-4/matematicna-indukcija#primer3-razlika
besedilo: »Pokazati moramo še $2n^2 \ge (n + 1)^2$. Razlika je $2n^2 - (n + 1)^2 = (n - 1)^2 - 2$.« -/
theorem primer3_razlika (n : ℤ) (hn : 5 ≤ n) :
    2 * n ^ 2 ≥ (n + 1) ^ 2 ∧ 2 * n ^ 2 - (n + 1) ^ 2 = (n - 1) ^ 2 - 2 := ⟨by nlinarith, by ring⟩
/-- Predpostavka trditve `primer3_razlika` se da izpolniti (n = 5). -/
example := primer3_razlika 5 le_rfl

/-- Primer 3, korak 6: pri n ≥ 5 je (n − 1)² ≥ 16, razlika (n − 1)² − 2 je pozitivna in iz 2ⁿ > n² sledi 2ⁿ⁺¹ > (n + 1)²;
razlika je pozitivna in korak velja že od n = 3 naprej (2² − 2 > 0).
trditev: MAT-SS-4/matematicna-indukcija#primer3-sklep
besedilo: »Za $n \ge 5$ je $(n - 1)^2 \ge 16$, zato je razlika pozitivna in $2^{n + 1} > (n + 1)^2$. (Razlika je pozitivna že od $n = 3$ naprej, saj je $2^2 - 2 > 0$; korak torej velja za $n \ge 3$.)« -/
theorem primer3_sklep :
    (∀ n : ℕ, 5 ≤ n → ((n : ℤ) - 1) ^ 2 ≥ 16 ∧ ((n : ℤ) - 1) ^ 2 - 2 > 0 ∧
      (2 ^ n > n ^ 2 → 2 ^ (n + 1) > (n + 1) ^ 2)) ∧ (2 : ℤ) ^ 2 - 2 > 0 ∧
    ∀ n : ℕ, 3 ≤ n → ((n : ℤ) - 1) ^ 2 - 2 > 0 ∧ (2 ^ n > n ^ 2 → 2 ^ (n + 1) > (n + 1) ^ 2) := by
  have k : ∀ n : ℕ, 3 ≤ n → ((n : ℤ) - 1) ^ 2 - 2 > 0 ∧ (2 ^ n > n ^ 2 → 2 ^ (n + 1) > (n + 1) ^ 2) := by
    refine fun n hn => ⟨?_, fun h => ?_⟩
    · have : (3 : ℤ) ≤ n := by exact_mod_cast hn
      nlinarith
    · rw [pow_succ 2 n]; nlinarith
  refine ⟨fun n hn => ⟨?_, k n (by omega)⟩, by norm_num, k⟩
  have : (5 : ℤ) ≤ n := by exact_mod_cast hn
  nlinarith
/-- Predpostavke trditve `primer3_sklep` se dajo izpolniti (n = 5). -/
example := And.intro ((primer3_sklep.1 5 le_rfl).2.2 (by norm_num)) ((primer3_sklep.2.2 5 (by norm_num)).2 (by norm_num))

/-- Primer 3, odgovor: najmanjši n₀, od katerega naprej je vedno 2ⁿ > n², je 5: pri n = 4 trditev ne
velja (16 = 16), pri n = 3 tudi ne (8 < 9), pri 2 sta enaka (2² = 4 = 2²).
trditev: MAT-SS-4/matematicna-indukcija#primer3-n0
besedilo: »Pri $n = 3$ je kvadrat večji, pri $2$ in $4$ sta enaka, od $5$ naprej vodi podvajanje. Domneva: $n_0 = 5$.« -/
theorem primer3_n0 :
    (∀ n : ℕ, 5 ≤ n → n ^ 2 < 2 ^ n) ∧ ¬ (4 ^ 2 < 2 ^ 4) ∧ 2 ^ 3 < 3 ^ 2 ∧
    ((fun n : ℕ => 2 ^ n) 2 = 4 ∧ (fun n : ℕ => n ^ 2) 2 = 4) ∧
    ∀ n₀ : ℕ, (∀ n, n₀ ≤ n → n ^ 2 < 2 ^ n) → 5 ≤ n₀ := by
  refine ⟨primer3, by norm_num, by norm_num, ⟨rfl, rfl⟩, fun n₀ h => ?_⟩
  by_contra hc
  have := h 4 (by omega)
  norm_num at this

/-- Povzetek, baza: če P(n₀) drži in od n₀ naprej velja korak, velja P(n) za vse n ≥ n₀; pri 2ⁿ > n² je najmanjši tak n₀ enak 5
(pri n = 1 trditev drži, a korak iz 1 v 2 odpove; korak velja od 3 naprej, a trditev pri 3 in 4 ne drži).
trditev: MAT-SS-4/matematicna-indukcija#baza-najmanjsi-n0
besedilo: »Baza je pri najmanjšem $n_0$, pri katerem trditev drži in od katerega naprej velja korak.« -/
theorem baza_najmanjsi_n0 :
    (∀ (P : ℕ → Prop) (n₀ : ℕ), P n₀ → (∀ n, n₀ ≤ n → P n → P (n + 1)) → ∀ n, n₀ ≤ n → P n) ∧
    IsLeast {n₀ : ℕ | 1 ≤ n₀ ∧ 2 ^ n₀ > n₀ ^ 2 ∧ ∀ n, n₀ ≤ n → 2 ^ n > n ^ 2 → 2 ^ (n + 1) > (n + 1) ^ 2} 5 := by
  refine ⟨fun P n₀ => nacelo_n0 P n₀, ⟨by norm_num, by norm_num, fun n hn => (primer3_sklep.1 n hn).2.2⟩, ?_⟩
  rintro n ⟨h1, h2, h3⟩
  rcases (primer3_predpostavka n).1 h2 with rfl | rfl | h
  · omega
  · exact absurd (h3 1 le_rfl (by norm_num)) (by norm_num)
  · exact h
example := baza_najmanjsi_n0.1 (fun n => 2 ≤ n) 2 le_rfl (fun n _ h => Nat.le_succ_of_le h) 3 (by norm_num)

/-- Hanojski stolpi, poteza: natanko ena ploščica i zamenja kol; na začetnem in ciljnem kolu ni manjše ploščice j < i. -/
def Poteza {n : ℕ} (s t : Fin n → Fin 3) : Prop :=
  ∃ i, s i ≠ t i ∧ (∀ j, j ≠ i → s j = t j) ∧ ∀ j, j < i → s j ≠ s i ∧ s j ≠ t i

/-- Od lege s do lege t v k dovoljenih potezah. -/
inductive Pot {n : ℕ} : (Fin n → Fin 3) → (Fin n → Fin 3) → ℕ → Prop
  | nic (s) : Pot s s 0
  | korak {s t u k} : Poteza s t → Pot t u k → Pot s u (k + 1)

/-- Hₙ: najmanjše število potez, ki prestavi stolp iz n ploščic s kola 0 na kol 2. -/
noncomputable def H (n : ℕ) : ℕ := sInf {k | Pot (n := n) (fun _ => 0) (fun _ => 2) k}

/-- Poti se sestavljajo.
pomozno -/
theorem Pot.sestavi {n k l : ℕ} {s t u : Fin n → Fin 3} (h : Pot s t k) (g : Pot t u l) : Pot s u (k + l) := by
  induction h with
  | nic => simpa using g
  | korak p _ ih => rw [Nat.add_right_comm]; exact .korak p (ih g)

/-- Med tremi koli je poleg dveh različnih natanko eden še prost.
pomozno -/
theorem tretji : ∀ a c : Fin 3, a ≠ c → ∃ d, d ≠ a ∧ d ≠ c ∧ ∀ x, x ≠ a → x ≠ c → x = d := by decide

/-- Pot manjših ploščic je pot tudi, ko pod njimi leži še večja ploščica na kolu c.
pomozno -/
theorem Pot.dodaj {n k : ℕ} {s t : Fin n → Fin 3} (h : Pot s t k) (c : Fin 3) :
    Pot (Fin.snoc s c : Fin (n + 1) → Fin 3) (Fin.snoc t c) k := by
  induction h with
  | nic => exact .nic _
  | korak p _ ih =>
    refine .korak ?_ ih
    obtain ⟨i, h1, h2, h3⟩ := p
    refine ⟨i.castSucc, by simpa using h1, fun j => ?_, fun j => ?_⟩ <;> refine Fin.lastCases ?_ (fun j => ?_) j
    · simp
    · intro hj; simpa using h2 j (fun e => hj (e ▸ rfl))
    · intro hj; exact absurd hj (not_lt.2 (Fin.le_last _))
    · intro hj; simpa using h3 j (by simpa using hj)

/-- Stolp iz n ploščic prestavimo med poljubnima koloma v 2ⁿ − 1 potezah: n ploščic, največja, spet n ploščic.
pomozno -/
theorem hanoi_gor (n : ℕ) : ∀ a b : Fin 3, a ≠ b → Pot (n := n) (fun _ => a) (fun _ => b) (2 ^ n - 1) := by
  induction n with
  | zero => intro a b _; convert Pot.nic _ using 1
  | succ n ih =>
    intro a b hab
    obtain ⟨d, da, db, -⟩ := tretji a b hab
    have e : ∀ x : Fin 3, (fun _ => x : Fin (n + 1) → Fin 3) = Fin.snoc (fun _ => x) x := fun x => by
      funext i; refine Fin.lastCases ?_ (fun i => ?_) i <;> simp
    have m : Poteza (Fin.snoc (fun _ => d) a : Fin (n + 1) → Fin 3) (Fin.snoc (fun _ => d) b) := by
      refine ⟨Fin.last n, by simpa using hab, fun j => ?_, fun j => ?_⟩ <;> refine Fin.lastCases ?_ (fun j => ?_) j
      · simp
      · simp
      · simp
      · intro _; simpa using ⟨da, db⟩
    have := ((ih a d da.symm).dodaj a).sestavi (.korak m ((ih d b db).dodaj b))
    rw [e a, e b]
    convert this using 1
    have : 1 ≤ 2 ^ n := Nat.one_le_two_pow
    rw [pow_succ]; omega

/-- Če na pot gledamo brez največje ploščice, ostane pot z največ toliko potezami.
pomozno -/
theorem Pot.brez {n k : ℕ} {s t : Fin (n + 1) → Fin 3} (h : Pot s t k) :
    ∃ m ≤ k, Pot (fun i : Fin n => s i.castSucc) (fun i => t i.castSucc) m := by
  induction h with
  | nic => exact ⟨0, le_rfl, .nic _⟩
  | @korak s t u k p _ ih =>
    obtain ⟨m, hm, g⟩ := ih
    obtain ⟨i, h1, h2, h3⟩ := p
    revert h1 h2 h3
    refine Fin.lastCases ?_ (fun i => ?_) i
    · intro _ h2 _
      refine ⟨m, by omega, ?_⟩
      rwa [show (fun i : Fin n => s i.castSucc) = fun i => t i.castSucc from
        funext fun j => h2 _ (Fin.castSucc_lt_last j).ne]
    · intro h1 h2 h3
      exact ⟨m + 1, by omega, .korak ⟨i, h1, fun j hj => h2 _ (fun e => hj (Fin.castSucc_injective _ e)),
        fun j hj => h3 _ (by simpa using hj)⟩ g⟩

/-- Preden se največja ploščica prvič premakne, so vse manjše na nekem drugem kolu d; ko pride na cilj, tudi.
pomozno -/
theorem Pot.velika {n k : ℕ} {s t : Fin (n + 1) → Fin 3} (h : Pot s t k) (hst : s (Fin.last n) ≠ t (Fin.last n)) :
    ∃ m₁ m₂ d d', d ≠ s (Fin.last n) ∧ d' ≠ t (Fin.last n) ∧ m₁ + m₂ + 1 ≤ k ∧
      Pot (fun i : Fin n => s i.castSucc) (fun _ => d) m₁ ∧ Pot (fun _ => d') (fun i : Fin n => t i.castSucc) m₂ := by
  induction h with
  | nic => exact absurd rfl hst
  | @korak s t u k p g ih =>
    obtain ⟨i, h1, h2, h3⟩ := p
    revert h1 h2 h3
    refine Fin.lastCases ?_ (fun i => ?_) i
    · intro h1 h2 h3
      obtain ⟨d, d1, d2, d3⟩ := tretji _ _ h1
      have es : (fun i : Fin n => s i.castSucc) = fun _ => d :=
        funext fun j => d3 _ (h3 _ (Fin.castSucc_lt_last j)).1 (h3 _ (Fin.castSucc_lt_last j)).2
      have et : (fun i : Fin n => t i.castSucc) = fun _ => d :=
        es ▸ funext fun j => (h2 _ (Fin.castSucc_lt_last j).ne).symm
      by_cases hc : t (Fin.last n) = u (Fin.last n)
      · obtain ⟨m, hm, g'⟩ := g.brez
        exact ⟨0, m, d, d, d1, hc ▸ d2, by omega, es ▸ .nic _, et ▸ g'⟩
      · obtain ⟨_, m, _, d', _, hd', hm, _, g'⟩ := ih hc
        exact ⟨0, m, d, d', d1, hd', by omega, es ▸ .nic _, g'⟩
    · intro h1 h2 h3
      have el : s (Fin.last n) = t (Fin.last n) := h2 _ (Fin.castSucc_lt_last i).ne'
      obtain ⟨m₁, m₂, d, d', hd, hd', hm, g₁, g₂⟩ := ih (el ▸ hst)
      exact ⟨m₁ + 1, m₂, d, d', el ▸ hd, hd', by omega, .korak ⟨i, h1, fun j hj =>
        h2 _ (fun e => hj (Fin.castSucc_injective _ e)), fun j hj => h3 _ (by simpa using hj)⟩ g₁, g₂⟩

/-- Manj kot 2ⁿ − 1 potez ne zadošča.
pomozno -/
theorem hanoi_dol (n : ℕ) : ∀ (a b : Fin 3) (k : ℕ), a ≠ b → Pot (n := n) (fun _ => a) (fun _ => b) k → 2 ^ n - 1 ≤ k := by
  induction n with
  | zero => intro a b k _ _; simp
  | succ n ih =>
    intro a b k hab h
    obtain ⟨m₁, m₂, d, d', hd, hd', hm, g₁, g₂⟩ := h.velika hab
    have := ih a d m₁ hd.symm g₁
    have := ih d' b m₂ hd' g₂
    rw [pow_succ]; omega

/-- Primer 4: najmanjše število potez za stolp iz n ploščic je Hₙ = 2ⁿ − 1.
trditev: MAT-SS-4/matematicna-indukcija#hanoi-formula
besedilo: »$P(n)$: $H_n = 2^n - 1$« -/
theorem hanoi_formula (n : ℕ) : IsLeast {k | Pot (n := n) (fun _ => 0) (fun _ => 2) k} (H n) ∧ H n = 2 ^ n - 1 := by
  have h : IsLeast {k | Pot (n := n) (fun _ => 0) (fun _ => 2) k} (2 ^ n - 1) :=
    ⟨hanoi_gor n 0 2 (by decide), fun k hk => hanoi_dol n 0 2 k (by decide) hk⟩
  have e : H n = 2 ^ n - 1 := h.csInf_eq
  exact ⟨e ▸ h, e⟩

/-- Primer 4, zveza: najmanjše število potez Hₙ zadošča H₁ = 1 in Hₙ₊₁ = 2Hₙ + 1. Dokazano iz pravil igre, ne vzeto kot dano.
trditev: MAT-SS-4/matematicna-indukcija#hanoi-zveza
besedilo: »Najmanjše število potez $H_n$ zadošča zvezi $H_1 = 1$ in $H_{n + 1} = 2H_n + 1$« -/
theorem hanoi_zveza : (∀ n, IsLeast {k | Pot (n := n) (fun _ => 0) (fun _ => 2) k} (H n)) ∧ H 1 = 1 ∧
    ∀ n, H (n + 1) = 2 * H n + 1 := by
  refine ⟨fun n => (hanoi_formula n).1, by rw [(hanoi_formula 1).2]; norm_num, fun n => ?_⟩
  have : 1 ≤ 2 ^ n := Nat.one_le_two_pow
  rw [(hanoi_formula _).2, (hanoi_formula n).2, pow_succ]; omega

/-- Primer 4, baza: H₁ = 1 in 2¹ − 1 = 1.
trditev: MAT-SS-4/matematicna-indukcija#hanoi-baza
besedilo: »Baza: $H_1 = 1$ in $2^1 - 1 = 1$. Drži.« -/
theorem hanoi_baza : H 1 = 1 ∧ 2 ^ 1 - 1 = 1 := ⟨hanoi_zveza.2.1, rfl⟩

/-- Primer 4, predpostavka: Hₙ = 2ⁿ − 1 velja za vsak n in iz nje sledi Hₙ₊₁ = 2(2ⁿ − 1) + 1 = 2ⁿ⁺¹ − 1.
trditev: MAT-SS-4/matematicna-indukcija#hanoi-predpostavka
besedilo: »Predpostavka: $H_n = 2^n - 1$ za neki $n$.« -/
theorem hanoi_predpostavka (n : ℕ) : H n = 2 ^ n - 1 ∧ H (n + 1) = 2 * (2 ^ n - 1) + 1 ∧
    2 * (2 ^ n - 1) + 1 = 2 ^ (n + 1) - 1 := by
  have h := (hanoi_formula n).2
  have h' : H (n + 1) = 2 * (2 ^ n - 1) + 1 := by rw [hanoi_zveza.2.2, h]
  exact ⟨h, h', h' ▸ (hanoi_formula _).2⟩

/-- Primer 4: H₁ = 1, Hₙ₊₁ = 2Hₙ + 1 ⇒ Hₙ = 2ⁿ − 1 (korak 2(2ⁿ − 1) + 1 = 2ⁿ⁺¹ − 2 + 1 = 2ⁿ⁺¹ − 1),
H₆ = 2⁶ − 1 = 63; »Preveri se« 2: H₇ = 127 (ne 128, 49 ali 14).
trditev: MAT-SS-4/matematicna-indukcija#primer4
besedilo: »$H_{n + 1} = 2(2^n - 1) + 1 = 2^{n + 1} - 2 + 1 = 2^{n + 1} - 1$, kar je $P(n + 1)$. Za šest ploščic potrebuješ $H_6 = 2^6 - 1 = 63$ potez.« -/
theorem primer4 (H : ℕ → ℤ) (h1 : H 1 = 1) (h : ∀ n, 1 ≤ n → H (n + 1) = 2 * H n + 1) :
    (∀ n, 1 ≤ n → H n = 2 ^ n - 1) ∧ H 6 = 63 ∧ H 7 = 127 ∧
    ((2 : ℤ) ^ 7 = 128 ∧ (7 : ℤ) ^ 2 = 49 ∧ (2 : ℤ) * 7 = 14) := by
  have e : ∀ n, 1 ≤ n → H n = 2 ^ n - 1 := by
    intro n hn
    induction n, hn using Nat.le_induction with
    | base => rw [h1]; norm_num
    | succ n hn ih =>
      calc H (n + 1) = 2 * (2 ^ n - 1) + 1 := by rw [h n hn, ih]
        _ = 2 ^ (n + 1) - 2 + 1 := by ring
        _ = 2 ^ (n + 1) - 1 := by ring
  refine ⟨e, ?_, ?_, by norm_num⟩
  · rw [e 6 (by norm_num)]; norm_num
  · rw [e 7 (by norm_num)]; norm_num
/-- Predpostavke trditve `primer4` se dajo izpolniti. -/
example : ∃ H : ℕ → ℤ, H 1 = 1 ∧ ∀ n, 1 ≤ n → H (n + 1) = 2 * H n + 1 :=
  ⟨fun n => 2 ^ n - 1, by norm_num, fun n _ => by simp only [pow_succ]; ring⟩
/-- Predpostavke trditve `primer4` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : ∃ H : ℕ → ℤ, H 1 = 1 ∧ ∀ n, 1 ≤ n → H (n + 1) = 2 * H n + 1 :=
    ⟨fun n => 2 ^ n - 1, by norm_num, fun n _ => by simp only [pow_succ]; ring⟩
  (fun _ => trivial) (primer4 (H := w.choose) (h1 := w.choose_spec.1) (h := w.choose_spec.2))

/-! ## Pogoste napake -/

/-- Pogoste napake 1: n² + n + 41 je praštevilo za vse n od 1 do 39, pri n = 40 pa 1681 = 41².
trditev: MAT-SS-4/matematicna-indukcija#euler
besedilo: »Izraz $n^2 + n + 41$ da praštevilo za vse $n$ od $1$ do $39$, pri $n = 40$ pa $1681 = 41^2$.« -/
theorem euler :
    (∀ n ∈ Finset.Icc 1 39, Nat.Prime (n ^ 2 + n + 41)) ∧ 40 ^ 2 + 40 + 41 = 1681 ∧ 1681 = 41 ^ 2 ∧
    ¬ Nat.Prime (40 ^ 2 + 40 + 41) := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  intro n hn
  simp only [Finset.mem_Icc] at hn
  obtain ⟨h1, h2⟩ := hn
  interval_cases n <;> norm_num
/-- Predpostavka trditve `euler` se da izpolniti (n = 39: 1601 je praštevilo). -/
example := euler.1 39 (by simp)

/-- Pogoste napake 3: pri 2ⁿ > n² je baza n = 1 resnična (2 > 1), korak iz 1 v 2 odpove (4 > 4 ne
drži), n = 3 ni baza (8 < 9).
trditev: MAT-SS-4/matematicna-indukcija#baza-napacna
besedilo: »Pri $2^n > n^2$ je baza $n = 1$ resnična ($2 > 1$), vendar korak iz $1$ v $2$ odpove ($4 > 4$ ne drži), dokazali pa smo ga le za $n \ge 3$. Tudi $n = 3$ ni baza, ker je $8 < 9$.« -/
theorem baza_napacna : 1 ^ 2 < 2 ^ 1 ∧ ¬ (2 ^ 2 < 2 ^ 2) ∧ 2 ^ 3 < 3 ^ 2 := by norm_num

/-! ## Za maturo -/

/-- Naloga 1: zaporedje z a₁ = 2 in aₙ₊₁ = 3aₙ − 2 za vsak n ≥ 1. -/
def Rekurzija (a : ℕ → ℤ) : Prop := a 1 = 2 ∧ ∀ n, 1 ≤ n → a (n + 1) = 3 * a n - 2

/-- Zaporedje 3ⁿ⁻¹ + 1 zadošča rekurziji.
pomozno -/
theorem rekurzija_je : Rekurzija fun n => 3 ^ (n - 1) + 1 := by
  refine ⟨by norm_num, fun n hn => ?_⟩
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
  simp only [Nat.add_sub_cancel, pow_succ]; ring

/-- Rekurzija in splošni člen 3ⁿ⁻¹ + 1 določata isto zaporedje (od n = 1 naprej).
pomozno -/
theorem rekurzija_clen (a : ℕ → ℤ) (h : Rekurzija a) : ∀ n, 1 ≤ n → a n = 3 ^ (n - 1) + 1 := by
  intro n hn
  induction n, hn using Nat.le_induction with
  | base => rw [h.1]; norm_num
  | succ n hn ih => rw [h.2 n hn, ih, ← rekurzija_je.2 n hn]

/-- Naloga 1 a): prvih pet členov, zmanjšanih za 1, je 1, 3, 9, 27, 81 = 3⁰, 3¹, 3², 3³, 3⁴; domneva aₙ = 3ⁿ⁻¹ + 1 velja za
vsak n ≥ 1.
trditev: MAT-SS-4/matematicna-indukcija#matura1-domneva
besedilo: »a) Če od členov odštejemo $1$, dobimo $1, 3, 9, 27, 81$, to so potence števila $3$. Domneva: $a_n = 3^{n-1} + 1$.« -/
theorem matura1_domneva (a : ℕ → ℤ) (h : Rekurzija a) :
    (List.range 5).map (fun k => a (k + 1) - 1) = [1, 3, 9, 27, 81] ∧
    [1, 3, 9, 27, 81] = (List.range 5).map (fun k => (3 : ℤ) ^ k) ∧ ∀ n, 1 ≤ n → a n = 3 ^ (n - 1) + 1 := by
  have e := rekurzija_clen a h
  refine ⟨?_, by decide, e⟩
  simp [List.range_succ, e]
/-- Predpostavki trditve `matura1_domneva` se dasta izpolniti (n = 7). -/
example := (matura1_domneva _ rekurzija_je).2.2 7 (by norm_num)

/-- Naloga 1 b), baza: 3⁰ + 1 = 2 = a₁.
trditev: MAT-SS-4/matematicna-indukcija#matura1-baza
besedilo: »b) Baza, $n = 1$: $3^0 + 1 = 2 = a_1$. Drži.« -/
theorem matura1_baza (a : ℕ → ℤ) (h : Rekurzija a) : (3 : ℤ) ^ 0 + 1 = 2 ∧ 2 = a 1 := ⟨by norm_num, h.1.symm⟩
/-- Predpostavka trditve `matura1_baza` se da izpolniti. -/
example := matura1_baza _ rekurzija_je

/-- Naloga 1 b): iz predpostavke aₙ = 3ⁿ⁻¹ + 1 sledi cilj aₙ₊₁ = 3ⁿ + 1 (in obratno).
trditev: MAT-SS-4/matematicna-indukcija#matura1-cilj
besedilo: »b) Predpostavka: za neko naravno število $n$ velja $a_n = 3^{n-1} + 1$. Cilj: $a_{n+1} = 3^n + 1$.« -/
theorem matura1_cilj (a : ℕ → ℤ) (h : Rekurzija a) (n : ℕ) (hn : 1 ≤ n) :
    a n = 3 ^ (n - 1) + 1 ↔ a (n + 1) = 3 ^ n + 1 := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
  rw [h.2 _ hn, Nat.add_sub_cancel, pow_succ]
  constructor <;> intro e <;> linarith
/-- Predpostavki trditve `matura1_cilj` se dasta izpolniti (n = 1). -/
example := matura1_cilj _ rekurzija_je 1 le_rfl

/-- Naloga 1 b), korak: aₙ₊₁ = 3aₙ − 2 = 3(3ⁿ⁻¹ + 1) − 2 = 3ⁿ + 1; po indukciji domneva velja za vsa naravna števila.
trditev: MAT-SS-4/matematicna-indukcija#matura1-korak
besedilo: »b) Po rekurzivnem pravilu in predpostavki je $a_{n+1} = 3a_n - 2 = 3\left(3^{n-1} + 1\right) - 2 = 3^n + 1$, kar je cilj. Po načelu matematične indukcije domneva velja za vsa naravna števila.« -/
theorem matura1_korak (a : ℕ → ℤ) (h : Rekurzija a) :
    (∀ n, 1 ≤ n → a n = 3 ^ (n - 1) + 1 → a (n + 1) = 3 * a n - 2 ∧
      3 * a n - 2 = 3 * (3 ^ (n - 1) + 1) - 2 ∧ (3 : ℤ) * (3 ^ (n - 1) + 1) - 2 = 3 ^ n + 1) ∧
    ∀ n, 1 ≤ n → a n = 3 ^ (n - 1) + 1 :=
  ⟨fun n hn e => ⟨h.2 n hn, by rw [e], (rekurzija_je.2 n hn).symm⟩, rekurzija_clen a h⟩
/-- Predpostavke trditve `matura1_korak` se dajo izpolniti (n = 1 in n = 7). -/
example := And.intro ((matura1_korak _ rekurzija_je).1 1 le_rfl (by norm_num))
  ((matura1_korak _ rekurzija_je).2 7 (by norm_num))

/-- Naloga 1 c): 3ⁿ⁻¹ + 1 = 730 ⇔ 3ⁿ⁻¹ = 729 = 3⁶ ⇔ n − 1 = 6 ⇔ n = 7 (n ≥ 1).
trditev: MAT-SS-4/matematicna-indukcija#matura1-enacba
besedilo: »c) Rešimo enačbo $3^{n-1} + 1 = 730$: $3^{n-1} = 729 = 3^6$, torej $n - 1 = 6$ in $n = 7$.« -/
theorem matura1_enacba (n : ℕ) (hn : 1 ≤ n) : (3 ^ (n - 1) + 1 = 730 ↔ 3 ^ (n - 1) = 729) ∧ 729 = 3 ^ 6 ∧
    (3 ^ (n - 1) = 3 ^ 6 ↔ n - 1 = 6) ∧ (3 ^ (n - 1) + 1 = 730 ↔ n = 7) := by
  have i : 3 ^ (n - 1) = 3 ^ 6 ↔ n - 1 = 6 := Nat.pow_right_inj (by norm_num)
  refine ⟨by omega, by norm_num, i, ?_⟩
  rw [show 3 ^ (n - 1) + 1 = 730 ↔ 3 ^ (n - 1) = 3 ^ 6 by norm_num, i]; omega
/-- Predpostavka trditve `matura1_enacba` se da izpolniti (n = 7). -/
example := matura1_enacba 7 (by norm_num)

/-- Naloga 1: a₁ = 2, aₙ₊₁ = 3aₙ − 2 ⇒ a₂ = 4, a₃ = 10, a₄ = 28, a₅ = 82 (minus 1: 1, 3, 9, 27, 81);
aₙ = 3ⁿ⁻¹ + 1 (korak 3(3ⁿ⁻¹ + 1) − 2 = 3ⁿ + 1); aₙ = 730 ⇔ 3ⁿ⁻¹ = 729 = 3⁶ ⇔ n = 7.
trditev: MAT-SS-4/matematicna-indukcija#matura1
besedilo: »Odgovor: a) $a_2 = 4$, $a_3 = 10$, $a_4 = 28$, $a_5 = 82$, domneva $a_n = 3^{n-1} + 1$; b) domneva je dokazana; c) $730$ je sedmi člen.« -/
theorem matura1 (a : ℕ → ℤ) (h1 : a 1 = 2) (h : ∀ n, 1 ≤ n → a (n + 1) = 3 * a n - 2) :
    (a 2 = 4 ∧ a 3 = 10 ∧ a 4 = 28 ∧ a 5 = 82) ∧
    (a 1 - 1 = 1 ∧ a 2 - 1 = 3 ∧ a 3 - 1 = 9 ∧ a 4 - 1 = 27 ∧ a 5 - 1 = 81) ∧
    (∀ n, 1 ≤ n → a n = 3 ^ (n - 1) + 1) ∧ (∀ n, 1 ≤ n → (a n = 730 ↔ n = 7)) := by
  have a2 : a 2 = 4 := by rw [h 1 le_rfl, h1]; norm_num
  have a3 : a 3 = 10 := by rw [h 2 (by norm_num), a2]; norm_num
  have a4 : a 4 = 28 := by rw [h 3 (by norm_num), a3]; norm_num
  have a5 : a 5 = 82 := by rw [h 4 (by norm_num), a4]; norm_num
  have e : ∀ n, 1 ≤ n → a n = 3 ^ (n - 1) + 1 := by
    intro n hn
    induction n, hn using Nat.le_induction with
    | base => rw [h1]; norm_num
    | succ n hn ih =>
      obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
      calc a (k + 1 + 1) = 3 * (3 ^ k + 1) - 2 := by rw [h (k + 1) hn, ih]; simp
        _ = 3 ^ (k + 1) + 1 := by ring
        _ = 3 ^ (k + 1 + 1 - 1) + 1 := by simp
  refine ⟨⟨a2, a3, a4, a5⟩, ⟨by rw [h1]; norm_num, by rw [a2]; norm_num, by rw [a3]; norm_num,
    by rw [a4]; norm_num, by rw [a5]; norm_num⟩, e, fun n hn => ?_⟩
  rw [e n hn]
  constructor
  · intro hc
    have h729 : (3 : ℤ) ^ (n - 1) = 3 ^ 6 := by linarith
    have := Nat.pow_right_injective (by norm_num : 2 ≤ 3) (show 3 ^ (n - 1) = 3 ^ 6 by exact_mod_cast h729)
    omega
  · rintro rfl; norm_num
/-- Predpostavke trditve `matura1` se dajo izpolniti. -/
example : ∃ a : ℕ → ℤ, a 1 = 2 ∧ ∀ n, 1 ≤ n → a (n + 1) = 3 * a n - 2 := by
  refine ⟨fun n => 3 ^ (n - 1) + 1, by norm_num, fun n hn => ?_⟩
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
  simp only [show k + 1 + 1 - 1 = k + 1 by omega, Nat.add_sub_cancel, pow_succ]; ring

/-- Naloga 2: Sₙ = 1/(1·2) + … + 1/(n(n + 1)). -/
noncomputable def S (n : ℕ) : ℝ := ∑ k ∈ range n, 1 / (((k : ℝ) + 1) * (k + 2))
/-- Predpostavke trditve `matura1` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : ∃ a : ℕ → ℤ, a 1 = 2 ∧ ∀ n, 1 ≤ n → a (n + 1) = 3 * a n - 2 := by
    refine ⟨fun n => 3 ^ (n - 1) + 1, by norm_num, fun n hn => ?_⟩
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
    simp only [show k + 1 + 1 - 1 = k + 1 by omega, Nat.add_sub_cancel, pow_succ]; ring
  (fun _ => trivial) (matura1 (a := w.choose) (h1 := w.choose_spec.1) (h := w.choose_spec.2))

/-- Naloga 2 a): S₁ = 1/2, S₂ = 1/2 + 1/6 = 2/3, S₃ = 2/3 + 1/12 = 3/4.
trditev: MAT-SS-4/matematicna-indukcija#matura2a
besedilo: »a) $S_1 = \dfrac{1}{2}$, $S_2 = \dfrac{1}{2} + \dfrac{1}{6} = \dfrac{2}{3}$, $S_3 = \dfrac{2}{3} + \dfrac{1}{12} = \dfrac{3}{4}$.« -/
theorem matura2a : S 1 = 1 / 2 ∧ S 2 = 1 / 2 + 1 / 6 ∧ (1 / 2 + 1 / 6 : ℝ) = 2 / 3 ∧
    S 3 = 2 / 3 + 1 / 12 ∧ (2 / 3 + 1 / 12 : ℝ) = 3 / 4 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [S, sum_range_succ]

/-- Naloga 2 b): Sₙ = n/(n + 1); korak n/(n + 1) + 1/((n + 1)(n + 2)) = (n² + 2n + 1)/((n + 1)(n + 2))
= (n + 1)²/((n + 1)(n + 2)) = (n + 1)/(n + 2); baza S₁ = 1/2 = 1/(1 + 1).
trditev: MAT-SS-4/matematicna-indukcija#matura2b
besedilo: »Odgovor: a) $S_n = \dfrac{n}{n + 1}$; b) domneva je dokazana« -/
theorem matura2b (n : ℕ) : S n = n / (n + 1) := by
  induction n with
  | zero => simp [S]
  | succ n ih =>
    rw [S, sum_range_succ, ← S, ih]
    push_cast
    have h1 : (0 : ℝ) < n + 1 := by positivity
    have h2 : (0 : ℝ) < n + 2 := by positivity
    calc (n : ℝ) / (n + 1) + 1 / ((n + 1) * (n + 2))
        = (n ^ 2 + 2 * n + 1) / ((n + 1) * (n + 2)) := by field_simp
      _ = (n + 1) ^ 2 / ((n + 1) * (n + 2)) := by ring
      _ = (n + 1) / (n + 2) := by field_simp
      _ = (n + 1) / (n + 1 + 1) := by ring

/-- Naloga 2 b), baza: S₁ = 1/2 = 1/(1 + 1).
trditev: MAT-SS-4/matematicna-indukcija#matura2-baza
besedilo: »b) Baza, $n = 1$: $S_1 = \dfrac{1}{2} = \dfrac{1}{1 + 1}$. Drži.« -/
theorem matura2_baza : S 1 = 1 / 2 ∧ (1 / 2 : ℝ) = 1 / (1 + 1) := ⟨matura2a.1, by norm_num⟩

/-- Naslednja delna vsota: Sₙ₊₁ = Sₙ + 1/((n + 1)(n + 2)).
pomozno -/
theorem S_naslednja (n : ℕ) : S (n + 1) = S n + 1 / (((n : ℝ) + 1) * (n + 2)) := by rw [S, sum_range_succ, ← S]

/-- Naloga 2 b): predpostavka Sₙ = n/(n + 1) je enakovredna cilju Sₙ₊₁ = (n + 1)/(n + 2).
trditev: MAT-SS-4/matematicna-indukcija#matura2-cilj
besedilo: »b) Predpostavka: za neki $n$ velja $S_n = \dfrac{n}{n + 1}$. Cilj: $S_{n+1} = \dfrac{n + 1}{n + 2}$.« -/
theorem matura2_cilj (n : ℕ) : S n = n / (n + 1) ↔ S (n + 1) = (n + 1) / (n + 2) := by
  have k : (n : ℝ) / (n + 1) + 1 / ((n + 1) * (n + 2)) = (n + 1) / (n + 2) := by field_simp; ring
  rw [S_naslednja, ← k, add_left_inj]

/-- Naloga 2 b), korak: Sₙ₊₁ = Sₙ + 1/((n + 1)(n + 2)) = n/(n + 1) + 1/((n + 1)(n + 2)) = (n² + 2n + 1)/((n + 1)(n + 2))
= (n + 1)²/((n + 1)(n + 2)) = (n + 1)/(n + 2); zato Sₙ = n/(n + 1) za vsak n.
trditev: MAT-SS-4/matematicna-indukcija#matura2-korak
besedilo: »b) Vsoti prištejemo naslednji člen in uporabimo predpostavko: $S_{n+1} = S_n + \dfrac{1}{(n + 1)(n + 2)} = \dfrac{n}{n + 1} + \dfrac{1}{(n + 1)(n + 2)} = \dfrac{n^2 + 2n + 1}{(n + 1)(n + 2)} = \dfrac{(n + 1)^2}{(n + 1)(n + 2)} = \dfrac{n + 1}{n + 2}$. To je cilj, zato domneva po indukciji velja za vsak $n$.« -/
theorem matura2_korak (n : ℕ) :
    (S (n + 1) = S n + 1 / (((n : ℝ) + 1) * (n + 2)) ∧
      S n + 1 / (((n : ℝ) + 1) * (n + 2)) = n / (n + 1) + 1 / ((n + 1) * (n + 2)) ∧
      (n : ℝ) / (n + 1) + 1 / ((n + 1) * (n + 2)) = (n ^ 2 + 2 * n + 1) / ((n + 1) * (n + 2)) ∧
      ((n : ℝ) ^ 2 + 2 * n + 1) / ((n + 1) * (n + 2)) = (n + 1) ^ 2 / ((n + 1) * (n + 2)) ∧
      ((n : ℝ) + 1) ^ 2 / ((n + 1) * (n + 2)) = (n + 1) / (n + 2)) ∧ S n = n / (n + 1) := by
  refine ⟨⟨S_naslednja n, by rw [matura2b], by field_simp, by ring, by field_simp⟩, matura2b n⟩

/-- Naloga 2 c): vsota vrste je lim n/(n + 1) = lim 1/(1 + 1/n) = 1; 1 − Sₙ = 1/(n + 1);
1/(n + 1) < 0,01 ⇔ n > 99; najmanjši n je 100, pri n = 99 je razlika natanko 0,01.
trditev: MAT-SS-4/matematicna-indukcija#matura2c
besedilo: »c) vsota vrste je $1$, najmanjši $n$ je $100$« -/
theorem matura2c :
    Tendsto S atTop (𝓝 1) ∧ (∀ n : ℕ, 1 - (n : ℝ) / (n + 1) = 1 / (n + 1)) ∧
    (∀ n : ℕ, 1 - S n < 0.01 ↔ 99 < n) ∧ 1 - S 99 = 0.01 := by
  have d : ∀ n : ℕ, 1 - (n : ℝ) / (n + 1) = 1 / (n + 1) := fun n => by field_simp; ring
  have lt : ∀ n : ℕ, 1 - S n < 0.01 ↔ 99 < n := fun n => by
    rw [matura2b, d, div_lt_iff₀ (by positivity)]
    constructor
    · intro h; have : (99 : ℝ) < n := by linarith
      exact_mod_cast this
    · intro h; have : (99 : ℝ) < n := by exact_mod_cast h
      linarith
  refine ⟨?_, d, lt, by rw [matura2b]; norm_num⟩
  have : S = fun n : ℕ => 1 - 1 / ((n : ℝ) + 1) := by
    funext n; rw [matura2b, ← d]; ring
  rw [this]
  simpa using (tendsto_const_nhds (x := (1 : ℝ))).sub (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))

/-- Naloga 2 c): 1 − Sₙ = 1 − n/(n + 1) = 1/(n + 1); 1/(n + 1) < 0,01 ⇔ n + 1 > 100 ⇔ n > 99.
trditev: MAT-SS-4/matematicna-indukcija#matura2c-pogoj
besedilo: »c) Razlika do vsote je $1 - S_n = 1 - \dfrac{n}{n + 1} = \dfrac{1}{n + 1}$. Pogoj $\dfrac{1}{n + 1} < 0{,}01$ da $n + 1 > 100$, torej $n > 99$.« -/
theorem matura2c_pogoj (n : ℕ) : 1 - S n = 1 - n / (n + 1) ∧ (1 - n / (n + 1) : ℝ) = 1 / (n + 1) ∧
    ((1 / (n + 1) : ℝ) < 0.01 ↔ n + 1 > 100) ∧ (n + 1 > 100 ↔ n > 99) := by
  have h := matura2c.2.2.1 n
  rw [matura2b, matura2c.2.1 n] at h
  exact ⟨by rw [matura2b], matura2c.2.1 n, h.trans (by omega), by omega⟩

/-- Naloga 2 c): najmanjši n, pri katerem se Sₙ od vsote vrste 1 razlikuje za manj kot 0,01, je 100; pri n = 99 je razlika
natanko 0,01, kar ni manj kot 0,01.
trditev: MAT-SS-4/matematicna-indukcija#matura2c-najmanjsi
besedilo: »c) Najmanjši tak $n$ je $100$. Pri $n = 99$ je razlika natanko $0{,}01$, kar ni manj kot $0{,}01$.« -/
theorem matura2c_najmanjsi : IsLeast {n : ℕ | |1 - S n| < 0.01} 100 ∧ 1 - S 99 = 0.01 ∧ ¬ 1 - S 99 < 0.01 := by
  have p : ∀ n : ℕ, |1 - S n| = 1 - S n := fun n => abs_of_nonneg (by
    rw [(matura2c_pogoj n).1, (matura2c_pogoj n).2.1]; positivity)
  refine ⟨⟨?_, fun n hn => ?_⟩, matura2c.2.2.2, by rw [matura2c.2.2.2]; exact lt_irrefl _⟩
  · rw [Set.mem_ofPred_eq, p, matura2c.2.2.1]; norm_num
  · rw [Set.mem_ofPred_eq, p, matura2c.2.2.1] at hn; exact hn

/-- Naloga 2 c), korak 5: n/(n + 1) = 1/(1 + 1/n) za n ≥ 1.
trditev: MAT-SS-4/matematicna-indukcija#matura2c-deljenje
besedilo: »$S = \lim\limits_{n \to \infty} \dfrac{n}{n + 1} = \lim\limits_{n \to \infty} \dfrac{1}{1 + \frac{1}{n}} = 1$« -/
theorem matura2c_deljenje (n : ℕ) (hn : 1 ≤ n) : (n : ℝ) / (n + 1) = 1 / (1 + 1 / n) := by
  have : (0 : ℝ) < n := by exact_mod_cast hn
  field_simp
/-- Predpostavka trditve `matura2c_deljenje` se da izpolniti (n = 1). -/
example : 1 ≤ (1:ℕ) := le_rfl
/-- Predpostavke trditve `matura2c_deljenje` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : 1 ≤ (1:ℕ) := le_rfl
  matura2c_deljenje (hn := w)

/-- Naloga 2 d): T₁ = 1/3 = 1/(1 + 2), T₂ = 1/3 + 1/8 = 11/24, domneva Tₙ = n/(n + 2) pa da
T₂ = 2/(2 + 2) = 1/2 = 12/24 ≠ 11/24, torej je n = 2 protiprimer.
trditev: MAT-SS-4/matematicna-indukcija#matura2d
besedilo: »d) $T_2 = \dfrac{1}{3} + \dfrac{1}{8} = \dfrac{11}{24}$, domneva pa napove $T_2 = \dfrac{2}{2 + 2} = \dfrac{1}{2} = \dfrac{12}{24}$. 9. d) Ker je $\dfrac{11}{24} \ne \dfrac{1}{2}$, je $n = 2$ protiprimer in domneva ne drži.« -/
theorem matura2d :
    (1 / (1 * 3) : ℝ) = 1 / 3 ∧ (1 / 3 : ℝ) = 1 / (1 + 2) ∧
    (1 / (1 * 3) + 1 / (2 * 4) : ℝ) = 1 / 3 + 1 / 8 ∧ (1 / 3 + 1 / 8 : ℝ) = 11 / 24 ∧
    (2 / (2 + 2) : ℝ) = 1 / 2 ∧ (1 / 2 : ℝ) = 12 / 24 ∧ (11 / 24 : ℝ) ≠ 1 / 2 := by norm_num

/-! ## Ustna vprašanja -/

/-- Naloga 2 d): Tₙ = 1/(1·3) + 1/(2·4) + … + 1/(n(n + 2)). -/
noncomputable def T (n : ℕ) : ℝ := ∑ k ∈ range n, 1 / (((k : ℝ) + 1) * (k + 3))

/-- Naloga 2 d): T₁ = 1/3 = 1/(1 + 2).
trditev: MAT-SS-4/matematicna-indukcija#matura2d-t1
besedilo: »velja $T_1 = \dfrac{1}{3} = \dfrac{1}{1 + 2}$« -/
theorem matura2d_t1 : T 1 = 1 / 3 ∧ (1 / 3 : ℝ) = 1 / (1 + 2) := by norm_num [T]

/-- Naloga 2 d): T₂ = 1/3 + 1/8 = 11/24, domneva pa napove 2/(2 + 2) = 1/2 = 12/24.
trditev: MAT-SS-4/matematicna-indukcija#matura2d-t2
besedilo: »d) $T_2 = \dfrac{1}{3} + \dfrac{1}{8} = \dfrac{11}{24}$, domneva pa napove $T_2 = \dfrac{2}{2 + 2} = \dfrac{1}{2} = \dfrac{12}{24}$.« -/
theorem matura2d_t2 : T 2 = 1 / 3 + 1 / 8 ∧ (1 / 3 + 1 / 8 : ℝ) = 11 / 24 ∧
    (2 / (2 + 2) : ℝ) = 1 / 2 ∧ (1 / 2 : ℝ) = 12 / 24 := by norm_num [T, sum_range_succ]

/-- Naloga 2 d): 11/24 ≠ 1/2, zato je n = 2 protiprimer in domneva Tₙ = n/(n + 2) ne velja za vsak n ≥ 1, čeprav pri
n = 1 velja (to je le baza).
trditev: MAT-SS-4/matematicna-indukcija#matura2d-protiprimer
besedilo: »d) Ker je $\dfrac{11}{24} \ne \dfrac{1}{2}$, je $n = 2$ protiprimer in domneva ne drži. Veljavnost pri $n = 1$ je le baza, brez koraka pa ni dokaza.« -/
theorem matura2d_protiprimer : (11 / 24 : ℝ) ≠ 1 / 2 ∧ T 2 ≠ (2 : ℕ) / ((2 : ℕ) + 2) ∧
    (¬ ∀ n : ℕ, 1 ≤ n → T n = n / (n + 2)) ∧ T 1 = (1 : ℕ) / ((1 : ℕ) + 2) := by
  have h : T 2 ≠ (2 : ℕ) / ((2 : ℕ) + 2) := by rw [matura2d_t2.1]; norm_num
  exact ⟨by norm_num, h, fun a => h (a 2 (by norm_num)), by rw [matura2d_t1.1]; norm_num⟩

/-- Ustno vprašanje 2: 1 + 2 + 2² + … + 2ⁿ⁻¹ = 2ⁿ − 1; korak 2ⁿ − 1 + 2ⁿ = 2·2ⁿ − 1 = 2ⁿ⁺¹ − 1.
trditev: MAT-SS-4/matematicna-indukcija#ustno2
besedilo: »$2^n - 1 + 2^n = 2 \cdot 2^n - 1 = 2^{n+1} - 1$. To je trditev za $n + 1$, zato po načelu matematične indukcije velja za vsa naravna števila.« -/
theorem ustno2 (n : ℕ) : ∑ k ∈ range n, (2 : ℤ) ^ k = 2 ^ n - 1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, ih]
    calc (2 : ℤ) ^ n - 1 + 2 ^ n = 2 * 2 ^ n - 1 := by ring
      _ = 2 ^ (n + 1) - 1 := by ring

/-- Ustno vprašanje 3: n! > 2ⁿ za vse n ≥ 4 (baza 4! = 24 > 16 = 2⁴; korak (n + 1)! = (n + 1)·n!
> (n + 1)·2ⁿ > 2·2ⁿ = 2ⁿ⁺¹); za n = 3 ne velja (3! = 6 < 8).
trditev: MAT-SS-4/matematicna-indukcija#ustno3
besedilo: »Primer je neenakost $n! > 2^n$, ki velja za vse $n \ge 4$, za $n = 3$ pa ne, saj je $3! = 6 < 8$. Bazo preverimo pri $n = 4$, kjer je $4! = 24 > 16 = 2^4$.« -/
theorem ustno3 : (∀ n : ℕ, 4 ≤ n → 2 ^ n < n.factorial) ∧ (3).factorial = 6 ∧ 6 < 2 ^ 3 ∧
    (4).factorial = 24 ∧ 2 ^ 4 = 16 := by
  refine ⟨fun n hn => ?_, by decide, by norm_num, by decide, by norm_num⟩
  induction n, hn using Nat.le_induction with
  | base => decide
  | succ n hn ih =>
    rw [Nat.factorial_succ, pow_succ]
    have hp : 0 < 2 ^ n := by positivity
    calc 2 ^ n * 2 < 2 ^ n * (n + 1) := Nat.mul_lt_mul_of_pos_left (by omega) hp
      _ < (n + 1) * n.factorial := by nlinarith
/-- Predpostavka trditve `ustno3` se da izpolniti (n = 4). -/
example := ustno3.1 4 le_rfl

/-! ## Preveri se -/

/-- Preveri se 2: 128 = 2⁷ je za 1 preveč; pri eni ploščici je 2¹ = 2, potrebna pa je le 1 poteza.
trditev: MAT-SS-4/matematicna-indukcija#kviz2-128
besedilo: »To je $2^7$; pozabil si odšteti $1$. Za eno ploščico je $2^1 = 2$, potrebuješ pa le $1$ potezo.« -/
theorem kviz2_128 : 2 ^ 7 = 128 ∧ 128 = H 7 + 1 ∧ 2 ^ 1 = 2 ∧ H 1 = 1 := by
  rw [(hanoi_formula 7).2, hanoi_zveza.2.1]; norm_num

/-- Preveri se 2: 14 = 2·7 ni prav; velja Hₙ₊₁ = 2Hₙ + 1, H₇ pa je 127.
trditev: MAT-SS-4/matematicna-indukcija#kviz2-14
besedilo: »To je $2 \cdot 7$. Velja $H_{n + 1} = 2H_n + 1$, zato se število potez podvaja, ne prišteva.« -/
theorem kviz2_14 : 2 * 7 = 14 ∧ (∀ n, H (n + 1) = 2 * H n + 1) ∧ H 7 ≠ 14 := by
  refine ⟨rfl, hanoi_zveza.2.2, ?_⟩
  rw [(hanoi_formula 7).2]; norm_num

/-- Preveri se 2: H₇ = 2⁷ − 1 = 127 potez.
trditev: MAT-SS-4/matematicna-indukcija#kviz2
besedilo: »$H_7 = 2^7 - 1 = 127$.« -/
theorem kviz2 : H 7 = 2 ^ 7 - 1 ∧ 2 ^ 7 - 1 = 127 := ⟨(hanoi_formula 7).2, by norm_num⟩

/-- Preveri se 3: korak za 2ⁿ > n² velja od n = 3 naprej, trditev pri 3 pa ne (8 < 9); prva naslednja baza je šele 5.
trditev: MAT-SS-4/matematicna-indukcija#kviz3-korak
besedilo: »Korak brez baze pri $3$ ne pove ničesar: za $n = 3$ je $8 < 9$. Veriga začne pri bazi.« -/
theorem kviz3_korak : (∀ n : ℕ, 3 ≤ n → 2 ^ n > n ^ 2 → 2 ^ (n + 1) > (n + 1) ^ 2) ∧ 2 ^ 3 = 8 ∧ 3 ^ 2 = 9 ∧ 8 < 9 ∧
    IsLeast {n | 3 ≤ n ∧ 2 ^ n > n ^ 2} 5 := by
  refine ⟨fun n hn => (primer3_sklep.2.2 n hn).2, by norm_num, by norm_num, by norm_num, ⟨by norm_num, fun n hn => ?_⟩⟩
  have := (primer3_predpostavka n).1 hn.2
  have := hn.1
  omega
/-- Predpostavki trditve `kviz3_korak` se dasta izpolniti (n = 5). -/
example := kviz3_korak.1 5 (by norm_num) (by norm_num)

/-- Preveri se 3: baza je pri 5; pri n = 3 trditev 2ⁿ > n² ne drži, zato ne velja za vsa naravna števila.
trditev: MAT-SS-4/matematicna-indukcija#kviz3-vsa
besedilo: »Baza je šele pri $5$; za $n = 3$ trditev očitno ne drži.« -/
theorem kviz3_vsa : 2 ^ 5 > 5 ^ 2 ∧ ¬ 2 ^ 3 > 3 ^ 2 ∧ ¬ ∀ n : ℕ, 1 ≤ n → 2 ^ n > n ^ 2 :=
  ⟨by norm_num, by norm_num, fun h => absurd (h 3 (by norm_num)) (by norm_num)⟩

/-- Preveri se 4: korak sam ne dokaže ničesar (napačna formula velja za n natanko tedaj kot za n + 1, a ne velja za noben n ≥ 1); pravilna je
1 + 2 + … + n = n(n + 1)/2.
trditev: MAT-SS-4/matematicna-indukcija#kviz4-pravilna
besedilo: »Brez baze korak ne dokaže ničesar. Pravilna formula je $\frac{n(n + 1)}{2}$.« -/
theorem kviz4_pravilna : (∀ n : ℕ, ∑ k ∈ Icc 1 n, (k : ℝ) = (n ^ 2 + n + 2) / 2 ↔
      ∑ k ∈ Icc 1 (n + 1), (k : ℝ) = (((n + 1 : ℕ) : ℝ) ^ 2 + (n + 1 : ℕ) + 2) / 2) ∧
    (∀ n : ℕ, ∑ k ∈ Icc 1 n, (k : ℝ) ≠ (n ^ 2 + n + 2) / 2) ∧
    ∀ n : ℕ, ∑ k ∈ Icc 1 n, (k : ℝ) = n * (n + 1) / 2 := by
  refine ⟨fun n => ?_, fun n h => ?_, primer1_formula⟩
  · rw [sum_Icc_succ_top (by omega)]; push_cast
    constructor <;> intro h <;> linarith
  · rw [primer1_formula] at h; linarith

/-- Preveri se 3: baza pri 5 in korak za n ≥ 3 dasta veljavnost za vse n ≥ 5.
trditev: MAT-SS-4/matematicna-indukcija#kviz3
besedilo: »baza pri $5$ in korak za $n \ge 3$ (torej tudi za $n \ge 5$) dasta veljavnost za vse $n \ge 5$.« -/
theorem kviz3 (P : ℕ → Prop) (h5 : P 5) (hk : ∀ n, 3 ≤ n → P n → P (n + 1)) : ∀ n, 5 ≤ n → P n :=
  nacelo_n0 P 5 h5 (fun n hn => hk n (by omega))
/-- Predpostavke trditve `kviz3` se dajo izpolniti. -/
example : ∃ P : ℕ → Prop, P 5 ∧ ∀ n, 3 ≤ n → P n → P (n + 1) :=
  ⟨fun n => n ^ 2 < 2 ^ n ∨ n < 5, Or.inl (by norm_num), fun n hn h => by
    rcases Nat.lt_or_ge n 5 with h' | h'
    · by_cases h4 : n = 4
      · subst h4; left; norm_num
      · right; omega
    · left; exact primer3 (n + 1) (by omega)⟩
/-- Predpostavke trditve `kviz3` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : ∃ P : ℕ → Prop, P 5 ∧ ∀ n, 3 ≤ n → P n → P (n + 1) :=
    ⟨fun n => n ^ 2 < 2 ^ n ∨ n < 5, Or.inl (by norm_num), fun n hn h => by
      rcases Nat.lt_or_ge n 5 with h' | h'
      · by_cases h4 : n = 4
        · subst h4; left; norm_num
        · right; omega
      · left; exact primer3 (n + 1) (by omega)⟩
  (fun _ => trivial) (kviz3 (P := w.choose) (h5 := w.choose_spec.1) (hk := w.choose_spec.2))

/-- Preveri se 4: za napačno trditev 1 + … + n = (n² + n + 2)/2 je korak pravilen (obe strani sta
(n² + 3n + 4)/2), baza pa ne (pri n = 1 je leva stran 1, desna 2).
trditev: MAT-SS-4/matematicna-indukcija#kviz4
besedilo: »Korak je pravilen: obe strani sta $\frac{n^2 + 3n + 4}{2}$.« -/
theorem kviz4 (n : ℝ) :
    (n ^ 2 + n + 2) / 2 + (n + 1) = ((n + 1) ^ 2 + (n + 1) + 2) / 2 ∧
    (n ^ 2 + n + 2) / 2 + (n + 1) = (n ^ 2 + 3 * n + 4) / 2 ∧
    ((1 : ℝ) ^ 2 + 1 + 2) / 2 = 2 ∧ (1 : ℝ) ≠ 2 := by
  refine ⟨by ring, by ring, by norm_num, by norm_num⟩

/-- Preveri se 5: domine 1, …, 500; prva pade, korak velja pri vseh prehodih razen 120 → 121; padejo
vse domine od 1. do 120.
trditev: MAT-SS-4/matematicna-indukcija#kviz5
besedilo: »Padejo domine od $1.$ do $120.$ Indukcija potrebuje korak za vsak $n$; kjer manjka, se veriga ustavi.« -/
theorem kviz5 (P : ℕ → Prop) (h1 : P 1) (hk : ∀ n, 1 ≤ n → n < 500 → n ≠ 120 → P n → P (n + 1)) :
    ∀ n, 1 ≤ n → n ≤ 120 → P n := by
  intro n hn
  induction n, hn using Nat.le_induction with
  | base => intro _; exact h1
  | succ n hn ih => intro h; exact hk n hn (by omega) (by omega) (ih (by omega))

/-- Preveri se 5: predpostavke ne zahtevajo, da pade 121. domina: »padejo natanko domine 1–120«
(P(n) := n ≤ 120) jih izpolni, zato pade natanko 120 domin. Trditev: `kviz5`. -/
example : (fun n : ℕ => n ≤ 120) 1 ∧
    (∀ n, 1 ≤ n → n < 500 → n ≠ 120 → (fun n : ℕ => n ≤ 120) n → (fun n : ℕ => n ≤ 120) (n + 1)) ∧
    ¬ (fun n : ℕ => n ≤ 120) 121 :=
  ⟨by norm_num, fun n _ _ h1 h2 => by simp only at h2 ⊢; omega, by norm_num⟩

/-- RAČUN: 3·2 − 2 = 4, 3·4 − 2 = 10, 3·10 − 2 = 28, 3·28 − 2 = 82, 1/2 + 1/6 = 2/3,
1/2 + 1/6 + 1/12 = 3/4, 1/3 + 1/8 = 11/24, 2/(2 + 2) = 1/2, 4! = 24; 3(3ⁿ⁻¹ + 1) − 2 = 3ⁿ + 1 (n ≥ 1);
2ⁿ − 1 + 2ⁿ = 2ⁿ⁺¹ − 1; 1/(n + 1) = 1/100 ⇔ n = 99.
trditev: MAT-SS-4/matematicna-indukcija#racun
besedilo: »a) $a_2 = 3 \cdot 2 - 2 = 4$, $a_3 = 3 \cdot 4 - 2 = 10$, $a_4 = 3 \cdot 10 - 2 = 28$, $a_5 = 3 \cdot 28 - 2 = 82$.« -/
theorem racun :
    (3 * 2 - 2 : ℤ) = 4 ∧ (3 * 4 - 2 : ℤ) = 10 ∧ (3 * 10 - 2 : ℤ) = 28 ∧ (3 * 28 - 2 : ℤ) = 82 ∧
    (1 / 2 + 1 / 6 : ℝ) = 2 / 3 ∧ (1 / 2 + 1 / 6 + 1 / 12 : ℝ) = 3 / 4 ∧
    (1 / 3 + 1 / 8 : ℝ) = 11 / 24 ∧ (2 / (2 + 2) : ℝ) = 1 / 2 ∧ (4).factorial = 24 ∧
    (∀ n : ℕ, 1 ≤ n → 3 * ((3 : ℤ) ^ (n - 1) + 1) - 2 = 3 ^ n + 1) ∧
    (∀ n : ℕ, (2 : ℤ) ^ n - 1 + 2 ^ n = 2 ^ (n + 1) - 1) ∧
    (∀ x : ℝ, x ≠ -1 → (1 / (x + 1) = 1 / 100 ↔ x = 99)) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num, by decide, fun n hn => ?_, fun n => by ring, fun x hx => ?_⟩
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
    simp only [Nat.add_sub_cancel, pow_succ]; ring
  · have : x + 1 ≠ 0 := fun h => hx (by linarith)
    rw [div_eq_div_iff this (by norm_num)]
    constructor <;> intro h <;> linarith

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/
/-- Predpostavke trditve `kviz5` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (fun n : ℕ => n ≤ 120) 1 ∧ (∀ n, 1 ≤ n → n < 500 → n ≠ 120 → (fun n : ℕ => n ≤ 120) n → (fun n : ℕ => n ≤ 120) (n + 1)) ∧ ¬ (fun n : ℕ => n ≤ 120) 121 :=
    ⟨by norm_num, fun n _ _ h1 h2 => by simp only at h2 ⊢; omega, by norm_num⟩
  kviz5 (h1 := w.1) (hk := w.2.1)
/-- Predpostavke trditve `primer3_n0` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  primer3_n0.2.2.2.2 5 primer3_n0.1
/-- Predpostavki trditve `racun` se dasta izpolniti (n = 1 in x = 99). -/
example := And.intro (racun.2.2.2.2.2.2.2.2.2.1 1 le_rfl) (racun.2.2.2.2.2.2.2.2.2.2.2 99 (by norm_num))

end Evklid.Lekcije.MAT_SS_4.MatematicnaIndukcija
