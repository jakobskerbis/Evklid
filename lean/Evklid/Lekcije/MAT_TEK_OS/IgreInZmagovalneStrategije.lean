/-
vir: content/lessons/MAT-TEK-OS/igre-in-zmagovalne-strategije.md
sha256: 46244cb5bce780eb692b7c642b5e2326bb480c0789e71b0289dc7584d4a075b7
Model: igra je relacija `r a b` (iz položaja a gre ena poteza v b); `zadnjiIzgubi` pove, ali tisti, ki naredi zadnjo potezo,
izgubi (`True`) ali zmaga (`False`). `Dobi r z a` (položaj Z) pomeni, da igralec na potezi zmago izsili v končno mnogo
potezah ne glede na odgovore: ali je igre konec in je zadnjo (izgubljeno) potezo naredil nasprotnik ali pa ima potezo, po
kateri iz vsakega nasprotnikovega odgovora spet izsili zmago. `Izgubi r z a` (položaj P) pomeni, da to isto velja za
nasprotnika, kar koli igralec na potezi naredi. Obe oznaki sta za igralca na potezi. Igra je končna, če vsaka poteza
zmanjša neko naravno število m. Igra z udarci/žetoni je `Jem k` (položaj je, koliko jih je še ostalo, poteza vzame 1 do k),
dva kupčka sta par števil (`Kup`), tipke so množica še prostih tipk (`Tipka`).
Ni v Leanu: zgodovina (Bouton, Zermelo), simulacija, risba premice, analogiji z dobami in odmevom, šah in igre z remijem,
splošno Boutonovo pravilo z dvojiškim zapisom (dokazan je primer dveh kupčkov), simetrija na plošči (Povzetek jo omenja;
dokazana je vrsta tipk), nasveti; vprašanja in ponujeni odgovori.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_OS.IgreInZmagovalneStrategije

open Finset

/-- Položaj Z: igralec na potezi zna izsiliti zmago. -/
inductive Dobi {α : Type} (r : α → α → Prop) (zadnjiIzgubi : Prop) : α → Prop
  | konec (a : α) (hz : zadnjiIzgubi) (h : ∀ b, ¬ r a b) : Dobi r zadnjiIzgubi a
  | poteza (a b : α) (hab : r a b) (hn : zadnjiIzgubi → ∃ c, r b c) (h : ∀ c, r b c → Dobi r zadnjiIzgubi c) :
      Dobi r zadnjiIzgubi a

/-- Položaj P: kar koli naredi igralec na potezi, nasprotnik izsili zmago (če poteze ni, je zadnjo naredil nasprotnik in
ta zmaga le, kadar zadnja poteza zmaga). -/
def Izgubi {α : Type} (r : α → α → Prop) (zadnjiIzgubi : Prop) (a : α) : Prop :=
  (zadnjiIzgubi → ∃ c, r a c) ∧ ∀ c, r a c → Dobi r zadnjiIzgubi c

/-- Poteza v igri z udarci ali žetoni: z n na m, vzame se od 1 do k. -/
def Jem (k n m : ℕ) : Prop := ∃ j, 1 ≤ j ∧ j ≤ k ∧ m + j = n

/-- Poteza z dvema kupčkoma: z enega kupčka se vzame vsaj eden. -/
def Kup (a b : ℕ × ℕ) : Prop := (b.1 < a.1 ∧ b.2 = a.2) ∨ (b.1 = a.1 ∧ b.2 < a.2)

/-- Poteza s tipkami: pritisne se ena prosta tipka ali dve sosednji prosti tipki. -/
def Tipka (A B : Finset ℕ) : Prop :=
  (∃ t ∈ A, B = A.erase t) ∨ ∃ t, t ∈ A ∧ t + 1 ∈ A ∧ B = (A.erase t).erase (t + 1)

/-- Prosti del vrste tipk 1, …, n je simetričen (t ↔ n + 1 − t) in brez srednje tipke oziroma srednjega para. -/
def Simetricno (n : ℕ) (A : Finset ℕ) : Prop :=
  (∀ t ∈ A, t ≤ n ∧ n + 1 - t ∈ A) ∧ (∀ t ∈ A, 2 * t ≠ n + 1) ∧ ∀ t ∈ A, t + 1 ∈ A → 2 * t ≠ n

/-! ## Splošna orodja -/

/-- Pomožno: položaj ne more biti hkrati Z in P.
pomozno -/
theorem ne_oboje {α : Type} {r : α → α → Prop} {z : Prop} {a : α} (h : Dobi r z a) : ¬ Izgubi r z a := by
  induction h with
  | konec a hz h => rintro ⟨h1, -⟩; obtain ⟨c, hc⟩ := h1 hz; exact h c hc
  | poteza a b hab hn h ih =>
    rintro ⟨-, h2⟩
    cases h2 b hab with
    | konec _ hz h' => obtain ⟨c, hc⟩ := hn hz; exact h' c hc
    | poteza _ c hbc hn' h' => exact ih c hbc ⟨hn', h'⟩

/-- Pomožno: če množica S loči položaje (iz S gredo vse poteze ven, od zunaj gre ena poteza v S), je S natanko množica P.
pomozno -/
theorem kriterij {α : Type} (r : α → α → Prop) (z : Prop) (m : α → ℕ) (hm : ∀ a b, r a b → m b < m a) (S : α → Prop)
    (h1 : ∀ a, S a → (z → ∃ c, r a c) ∧ ∀ b, r a b → ¬ S b)
    (h2 : ∀ a, ¬ S a → (z ∧ ∀ b, ¬ r a b) ∨ ∃ b, r a b ∧ S b) (a : α) :
    (Izgubi r z a ↔ S a) ∧ (Dobi r z a ↔ ¬ S a) := by
  have key : ∀ N a, m a = N → (S a → Izgubi r z a) ∧ (¬ S a → Dobi r z a) := by
    intro N
    induction N using Nat.strong_induction_on with
    | _ N ih =>
      rintro a rfl
      refine ⟨fun hs => ⟨(h1 a hs).1, fun c hc => (ih _ (hm a c hc) c rfl).2 ((h1 a hs).2 c hc)⟩, fun hs => ?_⟩
      rcases h2 a hs with ⟨hz, h⟩ | ⟨b, hab, hb⟩
      · exact .konec a hz h
      · have hI := (ih _ (hm a b hab) b rfl).1 hb
        exact .poteza a b hab hI.1 hI.2
  have k := key _ a rfl
  refine ⟨⟨fun hI => ?_, k.1⟩, ⟨fun hD hs => ne_oboje hD (k.1 hs), k.2⟩⟩
  by_contra hs
  exact ne_oboje (k.2 hs) hI

/-- Pomožno: če ima na vsako potezo iz S nasprotnik odgovor nazaj v S, je vsak položaj iz S izgubljen (zadnji zmaga).
pomozno -/
theorem odgovori {α : Type} (r : α → α → Prop) (m : α → ℕ) (hm : ∀ a b, r a b → m b < m a) (S : α → Prop)
    (h : ∀ a b, S a → r a b → ∃ c, r b c ∧ S c) (a : α) (ha : S a) : Izgubi r False a := by
  have key : ∀ N a, m a = N → S a → Izgubi r False a := by
    intro N
    induction N using Nat.strong_induction_on with
    | _ N ih =>
      rintro a rfl hs
      refine ⟨False.elim, fun b hab => ?_⟩
      obtain ⟨c, hbc, hc⟩ := h a b hs hab
      exact .poteza b c hbc False.elim (ih _ ((hm b c hbc).trans (hm a b hab)) c rfl hc).2
  exact key _ a rfl ha

/-- Pomožno: poteza v P da Z.
pomozno -/
theorem dobi_iz {α : Type} {r : α → α → Prop} {z : Prop} {a b : α} (hab : r a b) (hb : Izgubi r z b) : Dobi r z a :=
  .poteza a b hab hb.1 hb.2

/-- Pomožno: v končni igri je vsak položaj Z ali P.
pomozno -/
theorem dobi_ali_izgubi {α : Type} (r : α → α → Prop) (z : Prop) (m : α → ℕ) (hm : ∀ a b, r a b → m b < m a) (a : α) :
    Dobi r z a ∨ Izgubi r z a := by
  have key : ∀ N a, m a = N → Dobi r z a ∨ Izgubi r z a := by
    intro N
    induction N using Nat.strong_induction_on with
    | _ N ih =>
      rintro a rfl
      by_cases H : ∃ b, r a b ∧ Izgubi r z b
      · obtain ⟨b, hab, hb⟩ := H; exact Or.inl (dobi_iz hab hb)
      · by_cases hz : z → ∃ c, r a c
        · exact Or.inr ⟨hz, fun c hc => (ih _ (hm a c hc) c rfl).resolve_right fun hI => H ⟨c, hc, hI⟩⟩
        · push Not at hz
          exact Or.inl (.konec a hz.1 hz.2)
  exact key _ a rfl

/-- Pomožno: vsaka poteza zmanjša število žetonov.
pomozno -/
theorem jem_manj (k a b : ℕ) (h : Jem k a b) : b < a := by obtain ⟨j, h1, -, h3⟩ := h; omega

/-- Pomožno: zadnji zmaga: P so natanko večkratniki k + 1.
pomozno -/
theorem jem_zmaga (k n : ℕ) : (Izgubi (Jem k) False n ↔ (k + 1) ∣ n) ∧ (Dobi (Jem k) False n ↔ ¬ (k + 1) ∣ n) := by
  refine kriterij (Jem k) False id (jem_manj k) (fun n => (k + 1) ∣ n) ?_ ?_ n
  · refine fun a ha => ⟨False.elim, ?_⟩
    rintro b ⟨j, h1, h2, rfl⟩ hb
    have := Nat.le_of_dvd (by omega) ((Nat.dvd_add_right hb).mp ha)
    omega
  · intro a ha
    have h0 : a % (k + 1) ≠ 0 := fun h => ha (Nat.dvd_of_mod_eq_zero h)
    have h1 : a % (k + 1) < k + 1 := Nat.mod_lt _ (by omega)
    have h2 := Nat.mod_le a (k + 1)
    exact Or.inr ⟨a - a % (k + 1), ⟨a % (k + 1), by omega, by omega, by omega⟩, Nat.dvd_sub_mod a⟩

/-- Pomožno: zadnji izgubi (k ≥ 1): P so natanko števila z ostankom 1 pri deljenju s k + 1.
pomozno -/
theorem jem_poraz (k n : ℕ) (hk : 1 ≤ k) :
    (Izgubi (Jem k) True n ↔ n % (k + 1) = 1) ∧ (Dobi (Jem k) True n ↔ n % (k + 1) ≠ 1) := by
  refine kriterij (Jem k) True id (jem_manj k) (fun n => n % (k + 1) = 1) ?_ ?_ n
  · intro a ha
    have ha1 : 1 ≤ a := by
      rcases Nat.eq_zero_or_pos a with rfl | h
      · simp at ha
      · exact h
    refine ⟨fun _ => ⟨a - 1, 1, le_rfl, hk, by omega⟩, ?_⟩
    rintro b ⟨j, h1, h2, rfl⟩ hb
    have h : (b + j) ≡ b + 0 [MOD (k + 1)] := by unfold Nat.ModEq; rw [ha, add_zero, hb]
    have h3 := Nat.ModEq.add_left_cancel' b h
    unfold Nat.ModEq at h3
    rw [Nat.mod_eq_of_lt (by omega), Nat.zero_mod] at h3
    omega
  · intro a ha
    rcases Nat.eq_zero_or_pos a with rfl | hpos
    · exact Or.inl ⟨trivial, fun b hb => by have := jem_manj k 0 b hb; omega⟩
    · right
      have h1 := Nat.mod_lt a (Nat.succ_pos k)
      have h2 := Nat.div_add_mod a (k + 1)
      generalize hq : a / (k + 1) = q at h2
      generalize hr : a % (k + 1) = s at ha h1 h2
      rcases Nat.eq_zero_or_pos s with rfl | hs
      · obtain ⟨p, rfl⟩ : ∃ p, q = p + 1 := by
          rcases q with _ | p
          · simp at h2; omega
          · exact ⟨p, rfl⟩
        have e : a = (k + 1) * p + 1 + k := by rw [← h2]; ring
        refine ⟨(k + 1) * p + 1, ⟨k, hk, le_rfl, e.symm⟩, ?_⟩
        rw [Nat.mul_add_mod, Nat.mod_eq_of_lt (by omega)]
      · refine ⟨(k + 1) * q + 1, ⟨s - 1, by omega, by omega, by omega⟩, ?_⟩
        rw [Nat.mul_add_mod, Nat.mod_eq_of_lt (by omega)]

/-- Pomožno: poteza zmanjša skupno število na kupčkih.
pomozno -/
theorem kup_manj (a b : ℕ × ℕ) (h : Kup a b) : b.1 + b.2 < a.1 + a.2 := by
  rcases h with h | h <;> omega

/-- Pomožno: dva kupčka: P natanko takrat, ko sta enaka.
pomozno -/
theorem kup_enaka (a : ℕ × ℕ) : (Izgubi Kup False a ↔ a.1 = a.2) ∧ (Dobi Kup False a ↔ a.1 ≠ a.2) := by
  refine kriterij Kup False (fun a => a.1 + a.2) kup_manj (fun a => a.1 = a.2) ?_ ?_ a
  · refine fun a ha => ⟨False.elim, fun b hb he => ?_⟩
    rcases hb with h | h <;> omega
  · intro a ha
    rcases Nat.lt_or_gt_of_ne ha with h | h
    · exact Or.inr ⟨(a.1, a.1), Or.inr ⟨rfl, h⟩, rfl⟩
    · exact Or.inr ⟨(a.2, a.2), Or.inl ⟨h, rfl⟩, rfl⟩

/-- Pomožno: vsaka poteza zmanjša število prostih tipk.
pomozno -/
theorem tipka_manj (A B : Finset ℕ) (h : Tipka A B) : #B < #A := by
  rcases h with ⟨t, ht, rfl⟩ | ⟨t, ht, -, rfl⟩
  · exact card_erase_lt_of_mem ht
  · exact (card_le_card (erase_subset _ _)).trans_lt (card_erase_lt_of_mem ht)

/-- Pomožno: zrcalni odgovor na eno tipko.
pomozno -/
theorem zrcalo_ena (n t : ℕ) (A : Finset ℕ) (hA : Simetricno n A) (ht : t ∈ A) :
    n + 1 - t ∈ A.erase t ∧ Simetricno n ((A.erase t).erase (n + 1 - t)) := by
  obtain ⟨h1, h2, h3⟩ := hA
  have a1 := h1 t ht
  have a2 := h2 t ht
  refine ⟨mem_erase.mpr ⟨by omega, a1.2⟩, fun s hs => ?_, fun s hs => ?_, fun s hs hs' => ?_⟩
  · simp only [mem_erase] at hs ⊢
    have := h1 s hs.2.2
    exact ⟨this.1, by omega, by omega, this.2⟩
  · simp only [mem_erase] at hs; exact h2 s hs.2.2
  · simp only [mem_erase] at hs hs'; exact h3 s hs.2.2 hs'.2.2

/-- Pomožno: zrcalni odgovor na dve sosednji tipki.
pomozno -/
theorem zrcalo_dve (n t : ℕ) (A : Finset ℕ) (hA : Simetricno n A) (ht : t ∈ A) (ht' : t + 1 ∈ A) :
    n - t ∈ (A.erase t).erase (t + 1) ∧ n + 1 - t ∈ (A.erase t).erase (t + 1) ∧ n - t + 1 = n + 1 - t ∧
      Simetricno n ((((A.erase t).erase (t + 1)).erase (n - t)).erase (n + 1 - t)) := by
  obtain ⟨h1, h2, h3⟩ := hA
  have a1 := h1 t ht
  have a2 := h2 t ht
  have b1 := h1 _ ht'
  have b2 := h2 _ ht'
  have c := h3 t ht ht'
  have e : n + 1 - (t + 1) = n - t := by omega
  rw [e] at b1
  refine ⟨by simp only [mem_erase]; exact ⟨by omega, by omega, b1.2⟩,
    by simp only [mem_erase]; exact ⟨by omega, by omega, a1.2⟩, by omega,
    fun s hs => ?_, fun s hs => ?_, fun s hs hs' => ?_⟩
  · simp only [mem_erase] at hs ⊢
    have := h1 s hs.2.2.2.2
    exact ⟨this.1, by omega, by omega, by omega, by omega, this.2⟩
  · simp only [mem_erase] at hs; exact h2 s hs.2.2.2.2
  · simp only [mem_erase] at hs hs'; exact h3 s hs.2.2.2.2 hs'.2.2.2.2

/-- Pomožno: simetričen položaj brez sredine je izgubljen za igralca na potezi.
pomozno -/
theorem simetricno_izgubi (n : ℕ) (A : Finset ℕ) (hA : Simetricno n A) : Izgubi Tipka False A := by
  refine odgovori Tipka card tipka_manj (Simetricno n) ?_ A hA
  rintro A B hA (⟨t, ht, rfl⟩ | ⟨t, ht, ht', rfl⟩)
  · have h := zrcalo_ena n t A hA ht
    exact ⟨_, Or.inl ⟨_, h.1, rfl⟩, h.2⟩
  · have h := zrcalo_dve n t A hA ht ht'
    exact ⟨_, Or.inr ⟨n - t, h.1, by rw [h.2.2.1]; exact h.2.1, by rw [h.2.2.1]⟩, h.2.2.2⟩

/-- Pomožno: po prvi potezi v sredino je položaj simetričen brez sredine (n = 2k + 1: tipka k + 1; n = 2k: tipki k, k + 1).
pomozno -/
theorem sredina (k : ℕ) : Simetricno (2 * k + 1) ((Icc 1 (2 * k + 1)).erase (k + 1)) ∧
    Simetricno (2 * k) (((Icc 1 (2 * k)).erase k).erase (k + 1)) := by
  refine ⟨⟨fun t ht => ?_, fun t ht => ?_, fun t ht ht' => ?_⟩, ⟨fun t ht => ?_, fun t ht => ?_, fun t ht ht' => ?_⟩⟩ <;>
    simp only [mem_erase, mem_Icc] at * <;> omega

/-! ## Razlaga 1: igra z bobnom (največ 2, zadnji zmaga) -/

/-- Ostanek 0: poteze ni, igralec na potezi je izgubil.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#ostanek-0
besedilo: »Ostalo je $0$: nasprotnik je pravkar zaigral deseti udarec. Igralec na potezi je izgubil.« -/
theorem ostanek_0 : (∀ m, ¬ Jem 2 0 m) ∧ Izgubi (Jem 2) False 0 :=
  ⟨fun m h => by have := jem_manj 2 0 m h; omega, (jem_zmaga 2 0).1.mpr (by norm_num)⟩

/-- Ostanek 1 ali 2: z eno potezo pride na 0 in zmaga.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#ostanek-1-2
besedilo: »Ostal je $1$ ali $2$: igralec na potezi zaigra vse in zmaga.« -/
theorem ostanek_1_2 : Jem 2 1 0 ∧ Jem 2 2 0 ∧ Dobi (Jem 2) False 1 ∧ Dobi (Jem 2) False 2 :=
  ⟨⟨1, by norm_num⟩, ⟨2, by norm_num⟩, (jem_zmaga 2 1).2.mpr (by norm_num), (jem_zmaga 2 2).2.mpr (by norm_num)⟩

/-- Ostanek 3: edini potezi pustita 2 ali 1, obe sta Z za nasprotnika.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#ostanek-3
besedilo: »Ostali so $3$: zaigraš $1$ in pustiš $2$, ali zaigraš $2$ in pustiš $1$. Obakrat nasprotnik zmaga. Izgubil si.« -/
theorem ostanek_3 : (∀ m, Jem 2 3 m ↔ m = 2 ∨ m = 1) ∧ Dobi (Jem 2) False 2 ∧ Dobi (Jem 2) False 1 ∧
    Izgubi (Jem 2) False 3 := by
  refine ⟨fun m => ⟨?_, ?_⟩, ostanek_1_2.2.2.2, ostanek_1_2.2.2.1, (jem_zmaga 2 3).1.mpr (by norm_num)⟩
  · rintro ⟨j, h1, h2, h3⟩; omega
  · rintro (rfl | rfl)
    · exact ⟨1, by norm_num⟩
    · exact ⟨2, by norm_num⟩

/-- Ostanek 4 ali 5: poteza na 3, ki je P za nasprotnika.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#ostanek-4-5
besedilo: »Ostali so $4$ ali $5$: zaigraš toliko, da ostanejo $3$. Zdaj je v slabem položaju nasprotnik.« -/
theorem ostanek_4_5 : Jem 2 4 3 ∧ Jem 2 5 3 ∧ Izgubi (Jem 2) False 3 :=
  ⟨⟨1, by norm_num⟩, ⟨2, by norm_num⟩, ostanek_3.2.2.2⟩

/-- Razlaga: 10 je Z; Ana zaigra 1 in pusti 9; na vsako Borovo potezo dopolni do 3, ostanki 9, 6, 3, 0.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#deset-udarcev
besedilo: »Na začetku ostane $10$, to je **Z**. Ana zaigra $1$ udarec in Boru pusti $9$. Nato vsakič dopolni Borovo potezo do $3$: če Bor zaigra $1$, Ana $2$; če Bor zaigra $2$, Ana $1$. Ostanki gredo $9, 6, 3, 0$, in deseti udarec je Anin.« -/
theorem deset_udarcev : Dobi (Jem 2) False 10 ∧ 9 + 1 = 10 ∧ Izgubi (Jem 2) False 9 ∧
    (∀ j, 1 ≤ j → j ≤ 2 → (j = 1 ∧ 3 - j = 2) ∨ (j = 2 ∧ 3 - j = 1)) ∧
    ∀ a ∈ ({9, 6, 3} : Finset ℕ), (∀ b, Jem 2 a b → Jem 2 b (a - 3)) ∧ (a - 3 = 6 ∨ a - 3 = 3 ∨ a - 3 = 0) := by
  refine ⟨(jem_zmaga 2 10).2.mpr (by norm_num), rfl, (jem_zmaga 2 9).1.mpr (by norm_num), by omega, fun a ha => ⟨?_, ?_⟩⟩
  · rintro b ⟨j, h1, h2, h3⟩
    simp only [mem_insert, mem_singleton] at ha
    exact ⟨3 - j, by omega, by omega, by omega⟩
  · simp only [mem_insert, mem_singleton] at ha; omega

example := deset_udarcev.2.2.2.1 1 (by norm_num) (by norm_num)

/-- Razlaga (premisli): 12 je P za Ano, Bor po vsaki njeni potezi spet pusti večkratnik števila 3.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#dvanajst-udarcev
besedilo: »Bor. Število $12$ je večkratnik števila $3$, zato je to položaj **P** za Ano. Kar koli zaigra, Bor dopolni do $3$ in ji spet pusti večkratnik števila $3$.« -/
theorem dvanajst_udarcev : 3 ∣ 12 ∧ Izgubi (Jem 2) False 12 ∧
    ∀ a b, 3 ∣ a → Jem 2 a b → Jem 2 b (a - 3) ∧ 3 ∣ a - 3 := by
  refine ⟨by norm_num, (jem_zmaga 2 12).1.mpr (by norm_num), ?_⟩
  rintro a b ha ⟨j, h1, h2, h3⟩
  exact ⟨⟨3 - j, by omega, by omega, by omega⟩, by omega⟩

example := dvanajst_udarcev.2.2 12 11 (by norm_num) ⟨1, by norm_num⟩

/-! ## Razlaga 2 do 5: splošna pravila -/

/-- Pravilo za Z (z pove, ali zadnja poteza izgubi): poteza v P vedno da Z; če poteza obstaja ali če zadnja poteza zmaga, velja
tudi obratno. (Kadar zadnja poteza izgubi, je položaj brez poteze Z, čeprav poteze v P ni.)
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#pravilo-z
besedilo: »Položaj je **zmagovalni (Z)**, če obstaja *vsaj ena* poteza, ki nasprotniku pusti položaj **P**.« -/
theorem pravilo_Z {α : Type} (r : α → α → Prop) (z : Prop) (a : α) :
    ((∃ b, r a b ∧ Izgubi r z b) → Dobi r z a) ∧
      (((∃ b, r a b) ∨ ¬ z) → (Dobi r z a ↔ ∃ b, r a b ∧ Izgubi r z b)) := by
  refine ⟨fun ⟨b, h, hb⟩ => dobi_iz h hb, fun hb => ⟨fun h => ?_, fun ⟨b, h, hb⟩ => dobi_iz h hb⟩⟩
  cases h with
  | konec _ hz h => exact hb.elim (fun ⟨b, hb⟩ => (h b hb).elim) fun hn => (hn hz).elim
  | poteza _ b hab hn h => exact ⟨b, hab, hn, h⟩

example := (pravilo_Z (Jem 2) True 4).2 (Or.inl ⟨3, 1, by norm_num⟩)

/-- Pravilo za P (z pove, ali zadnja poteza izgubi): če poteza obstaja ali če zadnja poteza zmaga, je P natanko tedaj, ko vse
poteze vodijo v Z; položaj brez poteze je P natanko tedaj, ko zadnja poteza zmaga.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#pravilo-p
besedilo: »Položaj je **izgubljen (P)**, če *vse* poteze vodijo v položaje **Z**. Tudi položaj brez poteze je **P**, kadar zmaga tisti, ki naredi zadnjo potezo.« -/
theorem pravilo_P {α : Type} (r : α → α → Prop) (z : Prop) (a : α) :
    (((∃ b, r a b) ∨ ¬ z) → (Izgubi r z a ↔ ∀ b, r a b → Dobi r z b)) ∧
      ((∀ b, ¬ r a b) → (Izgubi r z a ↔ ¬ z)) :=
  ⟨fun hb => ⟨fun h => h.2, fun h => ⟨fun hz => hb.elim id fun hn => (hn hz).elim, h⟩⟩,
    fun h => ⟨fun hI hz => let ⟨c, hc⟩ := hI.1 hz; h c hc, fun hn => ⟨fun hz => (hn hz).elim, fun c hc => (h c hc).elim⟩⟩⟩

example := (pravilo_P (Jem 2) False 0).2 ostanek_0.1

/-- Razlaga: obstaja navodilo s, ki v vsakem položaju Z naredi potezo v položaj P; po vsakem nasprotnikovem odgovoru je
igralec spet v Z. (Da se igra konča, ta izrek ne trdi; v igri, ki se lahko vrača, tako navodilo še ne zagotovi zmage.)
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#strategija
besedilo: »**Strategija** je navodilo, kaj narediti v vsakem položaju. Zmagovalna strategija pomeni: nasprotniku vedno puščaj položaje **P**.« -/
theorem strategija {α : Type} (r : α → α → Prop) : ∃ s : α → α, ∀ a, Dobi r False a →
    r a (s a) ∧ Izgubi r False (s a) ∧ ∀ c, r (s a) c → Dobi r False c := by
  classical
  refine ⟨fun a => if h : ∃ b, r a b ∧ Izgubi r False b then h.choose else a, fun a ha => ?_⟩
  have h := ((pravilo_Z r False a).2 (Or.inr id)).mp ha
  simp only [dite_eq_left h]
  exact ⟨h.choose_spec.1, h.choose_spec.2, h.choose_spec.2.2⟩

example := (strategija (Jem 2)).choose_spec 10 deset_udarcev.1

/-- Razlaga 3: vzameš 1 do k, zadnji zmaga: P so natanko večkratniki k + 1; na vsako potezo j je dovoljen odgovor
k + 1 − j, ki pusti za k + 1 manj.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#veckratniki
besedilo: »Če smeš vzeti od $1$ do $k$ žetonov in zmaga, kdor vzame zadnjega, so položaji **P** natanko večkratniki števila $k + 1$. Kar koli vzame nasprotnik, ti dopolniš do $k + 1$.« -/
theorem veckratniki (k : ℕ) : (∀ n, Izgubi (Jem k) False n ↔ (k + 1) ∣ n) ∧
    ∀ a b, (k + 1) ∣ a → Jem k a b → Jem k b (a - (k + 1)) ∧ (k + 1) ∣ a - (k + 1) := by
  refine ⟨fun n => (jem_zmaga k n).1, ?_⟩
  rintro a b ha ⟨j, h1, h2, h3⟩
  have := Nat.le_of_dvd (by omega) ha
  exact ⟨⟨k + 1 - j, by omega, by omega, by omega⟩, Nat.dvd_sub ha (dvd_refl _)⟩

example := (veckratniki 3).2 16 14 (by norm_num) ⟨2, by norm_num⟩

/-- Razlaga 3 (simulacija, 16 žetonov, največ 3): izgubljeni položaji so 0, 4, 8, 12, 16, razmaknjeni za 4.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#razmak-stiri
besedilo: »Opazi, da so izgubljeni položaji razmaknjeni za $4$.« -/
theorem razmak_stiri : (∀ n ≤ 16, Izgubi (Jem 3) False n ↔ n ∈ ({0, 4, 8, 12, 16} : Finset ℕ)) ∧
    ∀ n, Izgubi (Jem 3) False n ↔ Izgubi (Jem 3) False (n + 4) := by
  refine ⟨fun n hn => ?_, fun n => ?_⟩
  · rw [(jem_zmaga 3 n).1]; simp only [mem_insert, mem_singleton]; omega
  · rw [(jem_zmaga 3 n).1, (jem_zmaga 3 (n + 4)).1]; omega

example := razmak_stiri.1 8 (by norm_num)

/-- Razlaga 4 (zrcalna strategija): iz enakih kupčkov ima drugi na vsako potezo odgovor, ki kupčka spet izenači, zato
zadnji žeton vzame drugi: enaka kupčka sta izgubljena za prvega.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#zrcalna
besedilo: »Drugi igralec vsakič vzame enako število z drugega kupčka. Tako sta kupčka po njegovi potezi spet enaka. Če ima prvi še potezo, jo ima tudi drugi; zadnji žeton zato vzame drugi.« -/
theorem zrcalna (n : ℕ) : (∀ j, 1 ≤ j → j ≤ n → Kup (n - j, n) (n - j, n - j) ∧ Kup (n, n - j) (n - j, n - j)) ∧
    (∀ b, Kup (n, n) b → ∃ c, Kup b c ∧ c.1 = c.2) ∧ Izgubi Kup False (n, n) := by
  refine ⟨fun j h1 h2 => ⟨Or.inr ⟨rfl, by simp only; omega⟩, Or.inl ⟨by simp only; omega, rfl⟩⟩, ?_,
    (kup_enaka (n, n)).1.mpr rfl⟩
  rintro ⟨x, y⟩ (⟨h1, h2⟩ | ⟨h1, h2⟩) <;> simp only at h1 h2
  · exact ⟨(x, x), Or.inr ⟨rfl, by simp only; omega⟩, rfl⟩
  · exact ⟨(y, y), Or.inl ⟨by simp only; omega, rfl⟩, rfl⟩

example := (zrcalna 5).1 2 (by norm_num) (by norm_num)

/-- Razlaga 4 (premisli): pri 5 in 3 prvi vzame 2 in naredi 3 in 3, kar je P za drugega.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#pet-in-tri
besedilo: »Pri $5$ in $3$ prvi vzame $2$ z večjega kupčka, naredi $3$ in $3$ in od tedaj zrcali sam. Zrcalna strategija tu pripada prvemu igralcu.« -/
theorem pet_in_tri : 5 - 2 = 3 ∧ Kup (5, 3) (3, 3) ∧ Izgubi Kup False (3, 3) ∧ Dobi Kup False (5, 3) :=
  ⟨rfl, Or.inl ⟨by norm_num, rfl⟩, (zrcalna 3).2.2, (kup_enaka (5, 3)).2.mpr (by norm_num)⟩

/-! ## Primer 1: 21 udarcev, največ 3 -/

/-- Primer 1 (pravilo) za k = 3.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#primer-1-pravilo
besedilo: »Položaji **P** so večkratniki števila $k + 1$; tu je $k = 3$, torej večkratniki števila $4$.« -/
theorem primer1_pravilo : (∀ k n, Izgubi (Jem k) False n ↔ (k + 1) ∣ n) ∧ ∀ n, Izgubi (Jem 3) False n ↔ 4 ∣ n :=
  ⟨fun k n => (jem_zmaga k n).1, fun n => (jem_zmaga 3 n).1⟩

/-- Primer 1, korak 1: izgubljeni ostanki do 21.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#primer-1-polozaji
besedilo: »Izgubljeni položaji (ostanek udarcev): $0, 4, 8, 12, 16, 20$.« -/
theorem primer1_polozaji (n : ℕ) (hn : n ≤ 21) :
    Izgubi (Jem 3) False n ↔ n ∈ ({0, 4, 8, 12, 16, 20} : Finset ℕ) := by
  rw [(jem_zmaga 3 n).1]; simp only [mem_insert, mem_singleton]; omega

example := primer1_polozaji 20 (by norm_num)

/-- Primer 1, korak 2.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#primer-1-zacetek
besedilo: »Na začetku ostane $21$, to ni večkratnik števila $4$, zato je položaj **Z** za prvega.« -/
theorem primer1_zacetek : ¬ 4 ∣ 21 ∧ Dobi (Jem 3) False 21 := ⟨by norm_num, (jem_zmaga 3 21).2.mpr (by norm_num)⟩

/-- Primer 1, korak 3.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#primer-1-poteza
besedilo: »Prvi zaigra $21 - 20 = 1$ udarec in nasprotniku pusti $20$.« -/
theorem primer1_poteza : 21 - 20 = 1 ∧ Jem 3 21 20 ∧ Izgubi (Jem 3) False 20 :=
  ⟨rfl, ⟨1, by norm_num⟩, (jem_zmaga 3 20).1.mpr (by norm_num)⟩

/-- Primer 1, korak 4: po t krogih (nasprotnik x t, prvi 4 − x t) ostane 20 − 4t: 16, 12, 8, 4, 0.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#primer-1-dopolnjevanje
besedilo: »Nato vedno dopolni nasprotnikovo potezo do $4$: ostanki so $16, 12, 8, 4, 0$.« -/
theorem primer1_dopolnjevanje (x : ℕ → ℕ) (hx : ∀ i, 1 ≤ x i ∧ x i ≤ 3) :
    (∀ i, 1 ≤ 4 - x i ∧ 4 - x i ≤ 3) ∧ (∀ t, 20 - ∑ i ∈ range t, (x i + (4 - x i)) = 20 - 4 * t) ∧
      (List.range 5).map (fun t => 20 - 4 * (t + 1)) = [16, 12, 8, 4, 0] := by
  refine ⟨fun i => by have := hx i; omega, fun t => ?_, by decide⟩
  have : ∀ i ∈ range t, x i + (4 - x i) = 4 := fun i _ => by have := hx i; omega
  rw [sum_congr rfl this, sum_const, card_range, smul_eq_mul, mul_comm]

example := primer1_dopolnjevanje (fun _ => 2) (fun _ => by norm_num)

/-- Primer 1, odgovor: prvi zmaga; edina poteza, ki pusti P, je en udarec; nato je v krogu skupaj 4.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#primer-1-odgovor
besedilo: »Odgovor: zmaga prvi bobnar; najprej zaigra $1$ udarec, nato vsakič toliko, da je v krogu skupaj $4$.« -/
theorem primer1_odgovor : Dobi (Jem 3) False 21 ∧ (∀ m, Jem 3 21 m ∧ Izgubi (Jem 3) False m ↔ m = 21 - 1) ∧
    ∀ a b, 4 ∣ a → Jem 3 a b → Jem 3 b (a - 4) ∧ Izgubi (Jem 3) False (a - 4) := by
  refine ⟨primer1_zacetek.2, fun m => ?_, ?_⟩
  · rw [(jem_zmaga 3 m).1]
    constructor
    · rintro ⟨⟨j, h1, h2, h3⟩, h⟩; omega
    · rintro rfl; exact ⟨⟨1, by norm_num⟩, by norm_num⟩
  · intro a b ha h
    have := (veckratniki 3).2 a b ha h
    exact ⟨this.1, (jem_zmaga 3 _).1.mpr this.2⟩

example := primer1_odgovor.2.2 20 18 (by norm_num) ⟨2, by norm_num⟩

/-! ## Primer 2: kupčka 9 in 6 -/

/-- Primer 2 (pravilo).
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#primer-2-pravilo
besedilo: »Dva enaka kupčka sta položaj **P** za igralca na potezi (zrcalna strategija nasprotnika).« -/
theorem primer2_pravilo (n : ℕ) : Izgubi Kup False (n, n) := (kup_enaka (n, n)).1.mpr rfl

/-- Primer 2, korak 1.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#primer-2-izenaci
besedilo: »Kupčka nista enaka, zato prvi lahko naredi enaka: z večjega kupčka vzame $9 - 6 = 3$ liste.« -/
theorem primer2_izenaci : 9 ≠ 6 ∧ 9 - 6 = 3 ∧ Kup (9, 6) (9 - 3, 6) ∧ 9 - 3 = 6 :=
  ⟨by norm_num, rfl, Or.inl ⟨by norm_num, rfl⟩, rfl⟩

/-- Primer 2, korak 2.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#primer-2-sest-sest
besedilo: »Drugi zdaj dobi $6$ in $6$, to je položaj **P**.« -/
theorem primer2_sest_sest : Izgubi Kup False (6, 6) := primer2_pravilo 6

/-- Primer 2, korak 3: iz (n, n) po odvzemu j z enega in j z drugega kupčka nastane (n − j, n − j).
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#primer-2-zrcali
besedilo: »Kar drugi vzame z enega kupčka, prvi vzame enako z drugega. Po vsaki potezi prvega sta kupčka enaka.« -/
theorem primer2_zrcali (n : ℕ) (b : ℕ × ℕ) (h : Kup (n, n) b) :
    ∃ j, 1 ≤ j ∧ j ≤ n ∧ (b = (n - j, n) ∨ b = (n, n - j)) ∧ Kup b (n - j, n - j) := by
  obtain ⟨x, y⟩ := b
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> simp only at h1 h2 <;> subst_vars
  · exact ⟨y - x, by omega, by omega, Or.inl (by ext <;> simp only; omega),
      Or.inr ⟨by simp only; omega, by simp only; omega⟩⟩
  · exact ⟨x - y, by omega, by omega, Or.inr (by ext <;> simp only; omega),
      Or.inl ⟨by simp only; omega, by simp only; omega⟩⟩

example := primer2_zrcali 6 (4, 6) (Or.inl ⟨by norm_num, rfl⟩)

/-- Primer 2, korak 4: ko drugi izprazni en kupček, prvi izprazni drugega; iz (0, 0) ni več poteze.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#primer-2-zadnji-list
besedilo: »Ko drugi izprazni en kupček, prvi izprazni drugega in vzame zadnji list.« -/
theorem primer2_zadnji_list (n : ℕ) (hn : 0 < n) : Kup (0, n) (0, 0) ∧ Kup (n, 0) (0, 0) ∧ ∀ b, ¬ Kup (0, 0) b := by
  refine ⟨Or.inr ⟨rfl, hn⟩, Or.inl ⟨hn, rfl⟩, ?_⟩
  rintro b (h | h) <;> simp only at h <;> omega

example := primer2_zadnji_list 6 (by norm_num)

/-- Primer 2, odgovor: prvi zmaga, poteza v P je ena sama: 3 z večjega kupčka.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#primer-2-odgovor
besedilo: »Odgovor: zmaga prvi igralec; najprej vzame $3$ liste z večjega kupčka, nato zrcali.« -/
theorem primer2_odgovor : Dobi Kup False (9, 6) ∧
    ∀ b, Kup (9, 6) b ∧ Izgubi Kup False b ↔ b = (9 - 3, 6) := by
  refine ⟨(kup_enaka (9, 6)).2.mpr (by norm_num), ?_⟩
  rintro ⟨x, y⟩
  rw [(kup_enaka (x, y)).1, Prod.mk.injEq]
  constructor
  · rintro ⟨h | h, he⟩ <;> simp only at h he <;> omega
  · rintro ⟨rfl, rfl⟩; exact ⟨Or.inl ⟨by norm_num, rfl⟩, rfl⟩

/-! ## Primer 3: 15 tipk -/

/-- Primer 3 (pravilo): t ↦ 16 − t zamenja skupini 1 do 7 in 9 do 15 in je sama sebi obratna.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#primer-3-simetrija
besedilo: »Simetrija: prvi ustvari dve enaki skupini, nato tipko $t$ zrcali na tipko $16 - t$.« -/
theorem primer3_simetrija : (Icc 1 7).image (fun t => 16 - t) = Icc 9 15 ∧
    (Icc 9 15).image (fun t => 16 - t) = Icc 1 7 ∧ ∀ t ∈ Icc 1 15, 16 - (16 - t) = t := by decide

example := primer3_simetrija.2.2 3 (by decide)

/-- Primer 3, korak 2.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#primer-3-osem
besedilo: »Prvi pritisne tipko $8$. Ostaneta dve ločeni skupini: tipke $1$ do $7$ in $9$ do $15$, po $7$ tipk.« -/
theorem primer3_osem : Tipka (Icc 1 15) ((Icc 1 15).erase 8) ∧ (Icc 1 15).erase 8 = Icc 1 7 ∪ Icc 9 15 ∧
    Disjoint (Icc 1 7) (Icc 9 15) ∧ #(Icc 1 7) = 7 ∧ #(Icc 9 15) = 7 :=
  ⟨Or.inl ⟨8, by decide, rfl⟩, by decide, by decide, by decide, by decide⟩

/-- Primer 3, korak 3: če je položaj pred potezo drugega simetričen (brez sredine), sta zrcalni tipki še prosti.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#primer-3-odgovor-na-potezo
besedilo: »Če drugi pritisne tipko $t$, prvi pritisne $16 - t$. Če drugi pritisne sosednji $t$ in $t + 1$, prvi pritisne $15 - t$ in $16 - t$. Te tipke so na drugi strani in še proste, ker je položaj pred potezo drugega simetričen.« -/
theorem primer3_odgovor_na_potezo (A : Finset ℕ) (hA : Simetricno 15 A) :
    (∀ t ∈ A, 16 - t ∈ A.erase t ∧ (t < 8 ↔ 8 < 16 - t)) ∧
      ∀ t ∈ A, t + 1 ∈ A → 15 - t ∈ (A.erase t).erase (t + 1) ∧ 16 - t ∈ (A.erase t).erase (t + 1) ∧
        15 - t + 1 = 16 - t ∧ (t + 1 < 8 ↔ 8 < 15 - t) := by
  refine ⟨fun t ht => ⟨(zrcalo_ena 15 t A hA ht).1, by omega⟩, fun t ht ht' => ?_⟩
  have h := zrcalo_dve 15 t A hA ht ht'
  exact ⟨h.1, h.2.1, h.2.2.1, by omega⟩

example := primer3_odgovor_na_potezo ((Icc 1 15).erase 8) (sredina 7).1

/-- Primer 3, korak 4: po odgovoru prvega je položaj spet simetričen, zato izgubi drugi.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#primer-3-spet-simetricno
besedilo: »Po vsaki potezi prvega je položaj spet simetričen, zato ima prvi vedno odgovor. Brez poteze ostane drugi.« -/
theorem primer3_spet_simetricno : Simetricno 15 ((Icc 1 15).erase 8) ∧
    (∀ A B, Simetricno 15 A → Tipka A B → ∃ C, Tipka B C ∧ Simetricno 15 C) ∧
    ∀ A, Simetricno 15 A → Izgubi Tipka False A := by
  refine ⟨(sredina 7).1, ?_, simetricno_izgubi 15⟩
  rintro A B hA (⟨t, ht, rfl⟩ | ⟨t, ht, ht', rfl⟩)
  · have h := zrcalo_ena 15 t A hA ht
    exact ⟨_, Or.inl ⟨_, h.1, rfl⟩, h.2⟩
  · have h := zrcalo_dve 15 t A hA ht ht'
    exact ⟨_, Or.inr ⟨15 - t, h.1, by rw [h.2.2.1]; exact h.2.1, by rw [h.2.2.1]⟩, h.2.2.2⟩

example := primer3_spet_simetricno.2.2 ((Icc 1 15).erase 8) (sredina 7).1

/-- Primer 3, odgovor: pri 15 tipkah prvi zmaga z 8, pri 14 s parom 7 in 8.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#primer-3-odgovor
besedilo: »Odgovor: zmaga prvi igralec; začne s srednjo tipko in nato zrcali. (Pri $14$ tipkah bi prvi pritisnil srednji sosednji tipki $7$ in $8$.)« -/
theorem primer3_odgovor : Dobi Tipka False (Icc 1 15) ∧ Izgubi Tipka False ((Icc 1 15).erase 8) ∧
    Dobi Tipka False (Icc 1 14) ∧ Tipka (Icc 1 14) (((Icc 1 14).erase 7).erase 8) ∧
    Izgubi Tipka False (((Icc 1 14).erase 7).erase 8) := by
  have h15 := simetricno_izgubi 15 _ (sredina 7).1
  have h14 := simetricno_izgubi 14 _ (sredina 7).2
  have t14 : Tipka (Icc 1 14) (((Icc 1 14).erase 7).erase 8) := Or.inr ⟨7, by decide, by decide, rfl⟩
  exact ⟨dobi_iz primer3_osem.1 h15, h15, dobi_iz t14 h14, t14, h14⟩

/-! ## Primer 4: zadnji udarec izgubi -/

/-- Primer 4 (pravilo): cilj je pustiti 1; izgubljeni položaji so za 4 narazen.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#primer-4-pravilo
besedilo: »Cilj: nasprotniku pustiti natanko $1$ udarec. Izgubljeni položaji so za $4$ narazen.« -/
theorem primer4_pravilo : Izgubi (Jem 3) True 1 ∧ ∀ n, Izgubi (Jem 3) True n ↔ ∃ t, n = 1 + 4 * t := by
  refine ⟨(jem_poraz 3 1 (by norm_num)).1.mpr (by norm_num), fun n => ?_⟩
  rw [(jem_poraz 3 n (by norm_num)).1]
  constructor
  · intro h; exact ⟨n / 4, by omega⟩
  · rintro ⟨t, rfl⟩; omega

/-- Primer 4, korak 1: z ostankom 1 je edina poteza zadnji udarec, ki izgubi.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#primer-4-ena
besedilo: »Če nasprotniku pustiš $1$ udarec, ga mora zaigrati in izgubi. Torej je ostanek $1$ položaj **P**.« -/
theorem primer4_ena : (∀ m, Jem 3 1 m ↔ m = 0) ∧ Izgubi (Jem 3) True 1 := by
  refine ⟨fun m => ⟨?_, ?_⟩, primer4_pravilo.1⟩
  · rintro ⟨j, h1, h2, h3⟩; omega
  · rintro rfl; exact ⟨1, by norm_num⟩

/-- Primer 4, korak 2: izgubljeni položaji do 22.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#primer-4-polozaji
besedilo: »Ker dopolnjuješ do $4$, so položaji **P**: $1, 5, 9, 13, 17, 21$.« -/
theorem primer4_polozaji (n : ℕ) (hn : n ≤ 22) :
    Izgubi (Jem 3) True n ↔ n ∈ ({1, 5, 9, 13, 17, 21} : Finset ℕ) := by
  rw [(jem_poraz 3 n (by norm_num)).1]; simp only [mem_insert, mem_singleton]; omega

example := primer4_polozaji 21 (by norm_num)

/-- Primer 4, rešitev: prvi zmaga z enim udarcem; iz položaja P (razen 1) po dopolnitvi do 4 spet P, po petih krogih ostane 1.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#primer-4-resitev
besedilo: »Da. Iz $22$ zaigra $22 - 21 = 1$ udarec in nasprotniku pusti $21$, ki je položaj **P**. Nato vsakič dopolni do $4$; nasprotniku na koncu ostane en sam udarec.« -/
theorem primer4_resitev : Dobi (Jem 3) True 22 ∧ 22 - 21 = 1 ∧ Jem 3 22 21 ∧ Izgubi (Jem 3) True 21 ∧
    (∀ a b, 4 < a → Jem 3 a b → Jem 3 b (a - 4) ∧ (Izgubi (Jem 3) True a → Izgubi (Jem 3) True (a - 4))) ∧
    21 - 4 * 5 = 1 := by
  refine ⟨(jem_poraz 3 22 (by norm_num)).2.mpr (by norm_num), rfl, ⟨1, by norm_num⟩,
    (jem_poraz 3 21 (by norm_num)).1.mpr (by norm_num), ?_, rfl⟩
  rintro a b ha ⟨j, h1, h2, h3⟩
  rw [(jem_poraz 3 a (by norm_num)).1, (jem_poraz 3 (a - 4) (by norm_num)).1]
  exact ⟨⟨4 - j, by omega, by omega, by omega⟩, by omega⟩

example := primer4_resitev.2.2.2.2.1 21 19 (by norm_num) ⟨2, by norm_num⟩

/-! ## Pogoste napake -/

/-- Pogoste napake 1: pri 10 z 2 udarcema ostane 8, ki je Z za Bora (z enim pa 9, ki je P).
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#pohlepna
besedilo: »Pri $10$ udarcih in potezah $1$ ali $2$ Ana z $2$ udarcema pusti $8$, kar je **Z** za Bora.« -/
theorem pohlepna : 10 - 2 = 8 ∧ Dobi (Jem 2) False 8 ∧ Izgubi (Jem 2) False 9 :=
  ⟨rfl, (jem_zmaga 2 8).2.mpr (by norm_num), (jem_zmaga 2 9).1.mpr (by norm_num)⟩

/-- Pogoste napake 2: pri največ 3 je 3 že Z, zato večkratniki števila 3 niso P; na 1 do 3 dopolniš do 4 z 1 do 3.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#veckratniki-k
besedilo: »Kdor sme vzeti do $3$, misli, da so izgubljeni večkratniki števila $3$. Dopolnjuješ pa do $k + 1 = 4$, ker nasprotnik vzame $1$ do $3$, ti pa ostanek do $4$.« -/
theorem veckratniki_k : Dobi (Jem 3) False 3 ∧ 3 + 1 = 4 ∧ Izgubi (Jem 3) False 4 ∧
    (∀ j ∈ Icc 1 3, 4 - j ∈ Icc 1 3 ∧ j + (4 - j) = 4) ∧ (∃ j ∈ Icc 1 3, 3 - j ∉ Icc 1 3) :=
  ⟨(jem_zmaga 3 3).2.mpr (by norm_num), rfl, (jem_zmaga 3 4).1.mpr (by norm_num), by decide, by decide⟩

example := veckratniki_k.2.2.2.1 2 (by decide)

/-- Pogoste napake 3: iz 3 (največ 2) lahko greš v Z, a 3 ni Z; pravilni pravili kot ↔, najsi zadnja poteza zmaga ali izgubi
(če izgubi, za položaje, v katerih je še kaka poteza).
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#obrnjeni-pravili
besedilo: »Položaj ni zmagovalni, če lahko greš v **Z**. Zmagovalni je, če lahko greš v **P**; izgubljen je šele, če *vse* poteze vodijo v **Z**.« -/
theorem obrnjeni_pravili : (Jem 2 3 2 ∧ Dobi (Jem 2) False 2 ∧ ¬ Dobi (Jem 2) False 3) ∧
    ∀ (α : Type) (r : α → α → Prop) (z : Prop) (a : α), ((∃ b, r a b) ∨ ¬ z) →
      (Dobi r z a ↔ ∃ b, r a b ∧ Izgubi r z b) ∧ (Izgubi r z a ↔ ∀ b, r a b → Dobi r z b) :=
  ⟨⟨⟨1, by norm_num⟩, ostanek_1_2.2.2.2, fun h => ne_oboje h ostanek_3.2.2.2⟩,
    fun _ r z a h => ⟨(pravilo_Z r z a).2 h, (pravilo_P r z a).1 h⟩⟩

example := obrnjeni_pravili.2 ℕ (Jem 2) True 3 (Or.inl ⟨2, 1, by norm_num⟩)

/-! ## Povzetek -/

/-- Povzetek: pravili za Z in P, najsi zadnja poteza zmaga ali izgubi (z); položaj brez poteze je P natanko tedaj, ko zadnja
poteza zmaga.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#povzetek-pravili
besedilo: »**Z**: obstaja poteza v **P**. **P**: vse poteze vodijo v **Z** (ali poteze ni, če zadnja poteza zmaga).« -/
theorem povzetek_pravili {α : Type} (r : α → α → Prop) (z : Prop) (a : α) :
    (((∃ b, r a b) ∨ ¬ z) → (Dobi r z a ↔ ∃ b, r a b ∧ Izgubi r z b) ∧ (Izgubi r z a ↔ ∀ b, r a b → Dobi r z b)) ∧
      ((∀ b, ¬ r a b) → (Izgubi r z a ↔ ¬ z)) :=
  ⟨fun h => ⟨(pravilo_Z r z a).2 h, (pravilo_P r z a).1 h⟩, (pravilo_P r z a).2⟩

example := ((povzetek_pravili (Jem 2) False 3).1 (Or.inr id)).2.mp ostanek_3.2.2.2 2 ⟨1, by norm_num⟩

/-- Povzetek: jemanje 1 do k, zadnji zmaga.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#povzetek-zmaga
besedilo: »Jemanje $1$ do $k$, zadnji zmaga: **P** so večkratniki $k + 1$; dopolnjuješ do $k + 1$.« -/
theorem povzetek_zmaga (k : ℕ) : (∀ n, Izgubi (Jem k) False n ↔ (k + 1) ∣ n) ∧
    ∀ j ∈ Icc 1 k, k + 1 - j ∈ Icc 1 k ∧ j + (k + 1 - j) = k + 1 := by
  refine ⟨fun n => (jem_zmaga k n).1, fun j hj => ?_⟩
  rw [mem_Icc] at *; omega

example := (povzetek_zmaga 3).2 2 (by decide)

/-- Povzetek: zadnji izgubi (k ≥ 1): P so 1, k + 2, 2(k + 1) + 1, …, to so ostanki 1 pri deljenju s k + 1.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#povzetek-poraz
besedilo: »Zadnji izgubi: **P** so $1, k + 2, 2(k + 1) + 1, \dots$ (ostanek $1$ pri deljenju s $k + 1$).« -/
theorem povzetek_poraz (k : ℕ) (hk : 1 ≤ k) (n : ℕ) : (Izgubi (Jem k) True n ↔ n % (k + 1) = 1) ∧
    (Izgubi (Jem k) True n ↔ ∃ t, n = t * (k + 1) + 1) ∧ 0 * (k + 1) + 1 = 1 ∧ 1 * (k + 1) + 1 = k + 2 := by
  refine ⟨(jem_poraz k n hk).1, ?_, by ring, by ring⟩
  rw [(jem_poraz k n hk).1]
  constructor
  · intro h; exact ⟨n / (k + 1), by have := Nat.div_add_mod n (k + 1); rw [h] at this; rw [mul_comm]; exact this.symm⟩
  · rintro ⟨t, rfl⟩; rw [mul_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt (by omega)]

example := povzetek_poraz 3 (by norm_num) 21

/-- Povzetek: enaka kupčka sta P, različna lahko izenačiš.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#povzetek-kupcka
besedilo: »Dva enaka kupčka sta **P**: nasprotnik zrcali. Pri različnih kupčkih ju izenači.« -/
theorem povzetek_kupcka (a b : ℕ) : Izgubi Kup False (a, a) ∧
    (a ≠ b → Kup (a, b) (min a b, min a b) ∧ Dobi Kup False (a, b)) := by
  refine ⟨primer2_pravilo a, fun h => ⟨?_, (kup_enaka (a, b)).2.mpr h⟩⟩
  unfold Kup; simp only; omega

example := (povzetek_kupcka 9 6).2 (by norm_num)

/-- Povzetek: v vrsti n ≥ 1 tipk prvi vedno zmaga. Poteza B v sredino (srednja tipka ali srednji par) pusti simetričen položaj,
ki je P za drugega; na vsako potezo iz simetričnega položaja obstaja (zrcalna) poteza nazaj v simetričen položaj.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#povzetek-sredina
besedilo: »zasedi sredino, nato zrcali.« -/
theorem povzetek_sredina (n : ℕ) (hn : 1 ≤ n) : Dobi Tipka False (Icc 1 n) ∧
    ∃ B, Tipka (Icc 1 n) B ∧ (B = (Icc 1 n).erase ((n + 1) / 2) ∨ B = ((Icc 1 n).erase (n / 2)).erase (n / 2 + 1)) ∧
      Simetricno n B ∧ Izgubi Tipka False B ∧ ∀ A C, Simetricno n A → Tipka A C → ∃ D, Tipka C D ∧ Simetricno n D := by
  have odg : ∀ A C, Simetricno n A → Tipka A C → ∃ D, Tipka C D ∧ Simetricno n D := by
    rintro A C hA (⟨t, ht, rfl⟩ | ⟨t, ht, ht', rfl⟩)
    · exact ⟨_, Or.inl ⟨_, (zrcalo_ena n t A hA ht).1, rfl⟩, (zrcalo_ena n t A hA ht).2⟩
    · obtain ⟨h1, h2, h3, h4⟩ := zrcalo_dve n t A hA ht ht'
      exact ⟨_, Or.inr ⟨n - t, h1, h3 ▸ h2, rfl⟩, h3 ▸ h4⟩
  rcases Nat.even_or_odd' n with ⟨k, rfl | rfl⟩
  · have hB : Tipka (Icc 1 (2 * k)) (((Icc 1 (2 * k)).erase k).erase (k + 1)) :=
      Or.inr ⟨k, by rw [mem_Icc]; omega, by rw [mem_Icc]; omega, rfl⟩
    have hP := simetricno_izgubi _ _ (sredina k).2
    exact ⟨dobi_iz hB hP, _, hB, Or.inr (by rw [show 2 * k / 2 = k by omega]), (sredina k).2, hP, odg⟩
  · have hB : Tipka (Icc 1 (2 * k + 1)) ((Icc 1 (2 * k + 1)).erase (k + 1)) :=
      Or.inl ⟨k + 1, by rw [mem_Icc]; omega, rfl⟩
    have hP := simetricno_izgubi _ _ (sredina k).1
    exact ⟨dobi_iz hB hP, _, hB, Or.inl (by rw [show (2 * k + 1 + 1) / 2 = k + 1 by omega]), (sredina k).1, hP, odg⟩

example := povzetek_sredina 15 (by norm_num)

/-! ## Bolj natančno -/

/-- Bolj natančno: v končni igri (vsaka poteza zmanjša m) ima vsak položaj natanko eno oznako; Z natanko tedaj, ko je med
naslednjimi vsaj en P, sicer P (zadnja poteza zmaga).
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#natanko-ena-oznaka
besedilo: »Vsakemu drugemu položaju določimo oznako, ko so označeni vsi položaji, v katere lahko gremo: če je med njimi vsaj en **P**, je **Z**, sicer **P**.« -/
theorem natanko_ena_oznaka {α : Type} (r : α → α → Prop) (m : α → ℕ) (hm : ∀ a b, r a b → m b < m a) (a : α) :
    (Dobi r False a ↔ ¬ Izgubi r False a) ∧ (Dobi r False a ↔ ∃ b, r a b ∧ Izgubi r False b) ∧
      (Izgubi r False a ↔ ¬ ∃ b, r a b ∧ Izgubi r False b) := by
  have h : Dobi r False a ↔ ¬ Izgubi r False a :=
    ⟨ne_oboje, fun h => (dobi_ali_izgubi r False m hm a).resolve_right h⟩
  have hZ := (pravilo_Z r False a).2 (Or.inr id)
  exact ⟨h, hZ, by rw [← hZ, h, not_not]⟩

example := natanko_ena_oznaka (Jem 2) id (jem_manj 2) 10

/-- Bolj natančno (Zermelo): v končni igri brez sreče in brez remija ima zmago v rokah natanko eden od igralcev, najsi
zadnja poteza zmaga ali izgubi.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#zermelo
besedilo: »v končni igri brez sreče in brez remija ima eden od igralcev zmagovalno strategijo.« -/
theorem zermelo {α : Type} (r : α → α → Prop) (z : Prop) (m : α → ℕ) (hm : ∀ a b, r a b → m b < m a) (a : α) :
    (Dobi r z a ∧ ¬ Izgubi r z a) ∨ (Izgubi r z a ∧ ¬ Dobi r z a) := by
  rcases dobi_ali_izgubi r z m hm a with h | h
  · exact Or.inl ⟨h, ne_oboje h⟩
  · exact Or.inr ⟨h, fun h' => ne_oboje h' h⟩

example := zermelo Kup False (fun a => a.1 + a.2) kup_manj (9, 6)

/-- Bolj natančno: za dva kupčka je P natanko tedaj, ko sta enaka.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#dva-kupcka
besedilo: »položaj je **P** natanko tedaj, ko sta kupčka enaka.« -/
theorem dva_kupcka (a b : ℕ) : Izgubi Kup False (a, b) ↔ a = b := (kup_enaka (a, b)).1

/-! ## Preveri se -/

/-- Kviz 1: 6.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#kviz-sest
besedilo: »$6$ je večkratnik števila $3$, zato je izgubljen kot ostali trije.« -/
theorem kviz_sest : 3 ∣ 6 ∧ Izgubi (Jem 2) False 6 := ⟨by norm_num, (jem_zmaga 2 6).1.mpr (by norm_num)⟩

/-- Kviz 1: 9.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#kviz-devet
besedilo: »$9$ je večkratnik števila $3$, zato je izgubljen kot ostali trije.« -/
theorem kviz_devet : 3 ∣ 9 ∧ Izgubi (Jem 2) False 9 := ⟨by norm_num, (jem_zmaga 2 9).1.mpr (by norm_num)⟩

/-- Kviz 1: 12.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#kviz-dvanajst
besedilo: »$12$ je večkratnik števila $3$, zato je izgubljen kot ostali trije.« -/
theorem kviz_dvanajst : 3 ∣ 12 ∧ Izgubi (Jem 2) False 12 := ⟨by norm_num, (jem_zmaga 2 12).1.mpr (by norm_num)⟩

/-- Kviz 1 (razlaga): P so 6, 9, 12; iz 8 vzameš 2 in pustiš 6, zato je 8 položaj Z.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#kviz-osem
besedilo: »Položaji **P** so večkratniki števila $1 + 2 = 3$: $6$, $9$ in $12$. Pri $8$ vzameš $2$ in nasprotniku pustiš $6$, zato je $8$ položaj **Z**.« -/
theorem kviz_osem : 1 + 2 = 3 ∧ (∀ n, Izgubi (Jem 2) False n ↔ 3 ∣ n) ∧ Izgubi (Jem 2) False 6 ∧ Izgubi (Jem 2) False 9 ∧
    Izgubi (Jem 2) False 12 ∧ 8 - 2 = 6 ∧ Jem 2 8 6 ∧ Dobi (Jem 2) False 8 :=
  ⟨rfl, fun n => (jem_zmaga 2 n).1, kviz_sest.2, kviz_devet.2, kviz_dvanajst.2, rfl, ⟨2, by norm_num⟩, pohlepna.2.1⟩

/-- Kviz 2 (napaka): pri največ 4 niso P večkratniki števila 4 (32 je Z), dopolnjuje se do 5.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#kviz-pet
besedilo: »Tako sklepaš, če misliš, da so izgubljeni večkratniki števila $4$. Dopolnjuješ do $k + 1 = 5$.« -/
theorem kviz_pet : 4 ∣ 32 ∧ Dobi (Jem 4) False 32 ∧ 4 + 1 = 5 ∧ ∀ j ∈ Icc 1 4, 5 - j ∈ Icc 1 4 ∧ j + (5 - j) = 5 :=
  ⟨by norm_num, (jem_zmaga 4 32).2.mpr (by norm_num), rfl, by decide⟩

example := kviz_pet.2.2.2 4 (by decide)

/-- Kviz 2 (napaka): s 4 pustiš 28, nasprotnik vzame 3 in pusti 25, ki je P.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#kviz-pohlepna
besedilo: »Pustila bi $28$, kar ni večkratnik števila $5$, zato bi nasprotnik vzel $3$ in ti pustil $25$.« -/
theorem kviz_pohlepna : 32 - 4 = 28 ∧ ¬ 5 ∣ 28 ∧ 28 - 3 = 25 ∧ Jem 4 28 25 ∧ Izgubi (Jem 4) False 25 :=
  ⟨rfl, by norm_num, rfl, ⟨3, by norm_num⟩, (jem_zmaga 4 25).1.mpr (by norm_num)⟩

/-- Kviz 2 (napaka): z 1 pustiš 31, nasprotnik vzame 1 in pusti 30, ki je P.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#kviz-ena
besedilo: »Pustila bi $31$, kar ni večkratnik števila $5$; nasprotnik vzame $1$ in pusti $30$.« -/
theorem kviz_ena : 32 - 1 = 31 ∧ ¬ 5 ∣ 31 ∧ 31 - 1 = 30 ∧ Jem 4 31 30 ∧ Izgubi (Jem 4) False 30 :=
  ⟨rfl, by norm_num, rfl, ⟨1, by norm_num⟩, (jem_zmaga 4 30).1.mpr (by norm_num)⟩

/-- Kviz 2 (razlaga): edina zmagovalna prva poteza iz 32 je vzeti 2 in pustiti 30.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#kviz-dva
besedilo: »Izgubljeni so večkratniki števila $5$. Ker $32 = 30 + 2$, prvi vzame $2$ in pusti $30$, nato vsakič dopolni do $5$.« -/
theorem kviz_dva : (∀ n, Izgubi (Jem 4) False n ↔ 5 ∣ n) ∧ 32 = 30 + 2 ∧
    (∀ m, Jem 4 32 m ∧ Izgubi (Jem 4) False m ↔ m = 30) ∧ ∀ a b, 5 ∣ a → Jem 4 a b → Jem 4 b (a - 5) := by
  refine ⟨fun n => (jem_zmaga 4 n).1, rfl, fun m => ?_, fun a b ha h => ((veckratniki 4).2 a b ha h).1⟩
  rw [(jem_zmaga 4 m).1]
  constructor
  · rintro ⟨⟨j, h1, h2, h3⟩, h⟩; omega
  · rintro rfl; exact ⟨⟨2, by norm_num⟩, by norm_num⟩

example := kviz_dva.2.2.2 30 27 (by norm_num) ⟨3, by norm_num⟩

/-- Kviz 3 (napaka): na vsak odvzem j z enega kupčka je dovoljen enak odvzem z drugega.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#kviz-enako
besedilo: »Kar koli vzame, Bor vzame enako z drugega kupčka.« -/
theorem kviz_enako (j : ℕ) (h1 : 1 ≤ j) (h5 : j ≤ 5) :
    Kup (5, 5) (5 - j, 5) ∧ Kup (5 - j, 5) (5 - j, 5 - j) ∧ Kup (5, 5) (5, 5 - j) ∧ Kup (5, 5 - j) (5 - j, 5 - j) := by
  exact ⟨Or.inl ⟨by simp only; omega, rfl⟩, Or.inr ⟨rfl, by simp only; omega⟩, Or.inr ⟨rfl, by simp only; omega⟩,
    Or.inl ⟨by simp only; omega, rfl⟩⟩

example := kviz_enako 2 (by norm_num) (by norm_num)

/-- Kviz 3 (razlaga): (5, 5) je P za Ano, Bor vsakič spet izenači.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#kviz-enaka-kupcka
besedilo: »Enaka kupčka sta položaj **P** za Ano. Bor zrcali, zato je po njegovi potezi položaj spet simetričen in zadnji žeton vzame on.« -/
theorem kviz_enaka_kupcka : Izgubi Kup False (5, 5) ∧ ∀ n b, Kup (n, n) b → ∃ c, Kup b c ∧ c.1 = c.2 :=
  ⟨primer2_pravilo 5, fun n => (zrcalna n).2.1⟩

example := kviz_enaka_kupcka.2 5 (3, 5) (Or.inl ⟨by norm_num, rfl⟩)

/-- Kviz 4, korak 2: iz 1 in 2 z eno potezo pustiš 0, ki je P.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#kviz-korak-2
besedilo: »Ta korak je pravilen: z eno potezo pustiš $0$, ki je **P**.« -/
theorem kviz_korak2 : Jem 2 1 0 ∧ Jem 2 2 0 ∧ Izgubi (Jem 2) False 0 := ⟨ostanek_1_2.1, ostanek_1_2.2.1, ostanek_0.2⟩

/-- Kviz 4, korak 3: iz 3 greš le v 2 ali 1, oba sta Z.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#kviz-korak-3
besedilo: »Ta korak je pravilen: iz $3$ greš le v $2$ ali $1$, oba sta **Z**.« -/
theorem kviz_korak3 : (∀ m, Jem 2 3 m ↔ m = 2 ∨ m = 1) ∧ Dobi (Jem 2) False 2 ∧ Dobi (Jem 2) False 1 :=
  ⟨ostanek_3.1, ostanek_3.2.1, ostanek_3.2.2.1⟩

/-- Kviz 4 (razlaga): poteza v P da Z; iz 4 vzameš 1 in pustiš 3, zato je 4 Z.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#kviz-korak-4
besedilo: »Če obstaja poteza v **P**, je položaj **Z**. Iz $4$ vzameš $1$, nasprotniku pustiš $3$ in zmagaš.« -/
theorem kviz_korak4 : (∀ a b, Jem 2 a b → Izgubi (Jem 2) False b → Dobi (Jem 2) False a) ∧ 4 - 1 = 3 ∧ Jem 2 4 3 ∧
    Izgubi (Jem 2) False 3 ∧ Dobi (Jem 2) False 4 :=
  ⟨fun _ _ => dobi_iz, rfl, ostanek_4_5.1, ostanek_4_5.2.2, dobi_iz ostanek_4_5.1 ostanek_4_5.2.2⟩

example := kviz_korak4.1 4 3 ostanek_4_5.1 ostanek_4_5.2.2

/-- Kviz 5 (napaka): če bi 21 zmagalo, bi prvi zmagal; ker 21 izgubi, prvi zmage ne more izsiliti.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#kviz-enaindvajset-napaka
besedilo: »Tako bi bilo, če bi $21$ zmagalo. Ker $21$ izgubi, ciljaš na $20$, in tega prvi ne more vsiliti.« -/
theorem kviz_enaindvajset_napaka : Dobi (Jem 3) False 21 ∧ ¬ Dobi (Jem 3) True 21 ∧ ¬ Dobi (Jem 3) False 20 :=
  ⟨primer1_zacetek.2, fun h => ne_oboje h primer4_resitev.2.2.2.1, fun h => ne_oboje h primer1_poteza.2.2⟩

/-- Kviz 5 (razlaga): če je izrečenih že s števil, jih do 21 ostane 21 − s; za naslednjega je izgubljeno natanko pri
s = 0, 4, 8, 12, 16, 20. Prvi pride največ do 3, drugi lahko od tam do 4 in vsakič dopolni do 4.
trditev: MAT-TEK-OS/igre-in-zmagovalne-strategije#kviz-enaindvajset
besedilo: »Kdor reče $20$, zmaga. Ciljna števila so $4, 8, 12, 16, 20$. Prvi lahko reče največ do $3$, zato drugi reče do $4$ in nato vsakič dopolni do $4$.« -/
theorem kviz_enaindvajset : Izgubi (Jem 3) True (21 - 20) ∧
    (∀ s ≤ 21, Izgubi (Jem 3) True (21 - s) ↔ s = 0 ∨ s ∈ ({4, 8, 12, 16, 20} : Finset ℕ)) ∧
    (∀ m, Jem 3 21 m → 21 - 3 ≤ m ∧ Jem 3 m (21 - 4)) ∧
    ∀ a b, 4 ≤ a → Jem 3 a b → Jem 3 b (a - 4) := by
  refine ⟨primer4_ena.2, fun s hs => ?_, ?_, ?_⟩
  · rw [(jem_poraz 3 (21 - s) (by norm_num)).1]; simp only [mem_insert, mem_singleton]; omega
  · rintro m ⟨j, h1, h2, h3⟩; exact ⟨by omega, 4 - j, by omega, by omega, by omega⟩
  · rintro a b ha ⟨j, h1, h2, h3⟩; exact ⟨4 - j, by omega, by omega, by omega⟩

example := kviz_enaindvajset.2.2.2 21 20 (by norm_num) ⟨1, by norm_num⟩

end Evklid.Lekcije.MAT_TEK_OS.IgreInZmagovalneStrategije
