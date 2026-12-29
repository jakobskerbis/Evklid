/-
vir: content/lessons/MAT-OS-9/tocke-premice-in-ravnine-v-prostoru.md
sha256: 831ab72f2f4e266cb1122d6910f63b8c9478d326dc05456e7b564e4507922bf3
Model (koordinate): točke so trojice ℝ × ℝ × ℝ, `sk` je skalarni produkt, premica PQ je {P + t(Q − P)},
ravnina je {X | n·X = c} z n ≠ 0. »Ležita v isti ravnini« pomeni, da obstaja ravnina, ki vsebuje obe
premici; sekajoči = v isti ravnini z natanko eno skupno točko; vzporedni = v isti ravnini in brez skupne
točke (ali sovpadata); mimobežni = nista v isti ravnini in nimata skupne točke. Pravokotnost je
pravokotnost smeri (skalarni produkt 0). Nožišče točke T na ravnini n·X = c je T − ((n·T − c)/(n·n))·n,
razdalja je dolžina TT'. Kocka ABCDEFGH v kvalitativnih trditvah ima rob 1: A(0,0,0), B(1,0,0), C(1,1,0),
D(0,1,0), E(0,0,1), F(1,0,1), G(1,1,1), H(0,1,1) (lege robov so pri vsakem robu enake); v Primerih 3, 4, Korak
za korakom in Preveri se 2 so koordinate z robovi iz lekcije, v Primeru 2 kvader s poljubnimi robovi
a, c > 0 (in poljubnim b). `Ravnina E` pove, da je množica E ravnina; splošna pravila (kaj določa ravnino, lege dveh premic,
premice in ravnine, dveh ravnin, pravokotnost) so dokazana za poljubne točke in normale. Zaokrožene vrednosti so
dokazane kot |točna − približek| < pol enote zadnjega mesta.
Ni v Leanu: risbe, simulacija in »križanje na risbi je le videz« kot trditev o risbi (dokazano je, da DC in
BF nimata skupne točke in nista v isti ravnini); Žanov rob stropa in črta na tleh ter pajkova nit in rob
v zgodbi kot opisa brez koordinat (isti položaj kot AB in FG oziroma EF in CG v kocki je dokazan); vrtenje »kot vrata« v
premisli je opis (dokazano
je, da je pri eni pravokotnici smeri več, pri dveh pa le navpična); fizika (teža, napeta nit, majanje
stojala) in poimenovanja; Preveri se (3) in (5) sta dokazani kot pravili, ne kot besedilo odgovorov; besedila nalog in
vprašanj, ponujeni odgovori ter besedilo napačnih odgovorov v Preveri se (dokazano je, da so napačne vrednosti take, kot
pravi razlaga).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_9.TockePremiceInRavnineVProstoru

open Real

/-- Točka (ali smer) v prostoru. -/
abbrev V3 := ℝ × ℝ × ℝ

/-- Skalarni produkt. -/
def sk (u v : V3) : ℝ := u.1 * v.1 + u.2.1 * v.2.1 + u.2.2 * v.2.2

/-- Premica skozi P in Q. -/
def premica (P Q : V3) : Set V3 := {X | ∃ t : ℝ, X = P + t • (Q - P)}

/-- Ravnina n·X = c. -/
def ravnina (n : V3) (c : ℝ) : Set V3 := {X | sk n X = c}

/-- Množici ležita v isti ravnini. -/
def vIstiRavnini (S T : Set V3) : Prop := ∃ n c, n ≠ 0 ∧ S ⊆ ravnina n c ∧ T ⊆ ravnina n c

/-- Sekajoči: v isti ravnini, natanko ena skupna točka. -/
def sekajoci (S T : Set V3) : Prop := vIstiRavnini S T ∧ ∃! X, X ∈ S ∧ X ∈ T

/-- Vzporedni: v isti ravnini in brez skupne točke ali sovpadata. -/
def vzporedni (S T : Set V3) : Prop := vIstiRavnini S T ∧ (Disjoint S T ∨ S = T)

/-- Mimobežni: nista v isti ravnini in nimata skupne točke. -/
def mimobezni (S T : Set V3) : Prop := ¬ vIstiRavnini S T ∧ Disjoint S T

/-- Oglišča kocke z robom 1. -/
def kA : V3 := (0, 0, 0)
def kB : V3 := (1, 0, 0)
def kC : V3 := (1, 1, 0)
def kD : V3 := (0, 1, 0)
def kE : V3 := (0, 0, 1)
def kF : V3 := (1, 0, 1)
def kG : V3 := (1, 1, 1)
def kH : V3 := (0, 1, 1)

/-- Razvije definicije in koordinate. -/
macro "razvij" : tactic => `(tactic| simp only [sk, ravnina, premica, kA, kB, kC, kD, kE, kF, kG, kH,
  Set.mem_ofPred_eq, Prod.ext_iff, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, Prod.fst_sub,
  Prod.snd_sub, smul_eq_mul, Prod.fst_zero, Prod.snd_zero, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.smul_mk,
  Prod.mk.injEq] at *)

/-! ## Splošna orodja -/

/-- Orodje: P leži na premici PQ (t = 0).
pomozno – orodje za druge dokaze (vektorski zapis premice/ravnine), lekcija ga ne izreče -/
theorem levo (P Q : V3) : P ∈ premica P Q := ⟨0, by simp⟩
/-- Orodje: Q leži na premici PQ (t = 1).
pomozno – orodje za druge dokaze (vektorski zapis premice/ravnine), lekcija ga ne izreče -/
theorem desno (P Q : V3) : Q ∈ premica P Q := ⟨1, by simp⟩

/-- Orodje: n·(P + t·d) = n·P + t·(n·d).
pomozno – orodje za druge dokaze (vektorski zapis premice/ravnine), lekcija ga ne izreče -/
theorem sk_premica (n P d : V3) (t : ℝ) : sk n (P + t • d) = sk n P + t * sk n d := by
  simp only [sk, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

/-- Kvadrat dolžine neničelnega vektorja je pozitiven.
pomozno – orodje za druge dokaze (vektorski zapis premice/ravnine), lekcija ga ne izreče -/
theorem sk_pos (w : V3) (hw : w ≠ 0) : 0 < sk w w := by
  obtain ⟨a, b, d⟩ := w
  simp only [sk]
  by_contra h
  apply hw
  have ha : a = 0 := by nlinarith [sq_nonneg a, sq_nonneg b, sq_nonneg d]
  have hb : b = 0 := by nlinarith [sq_nonneg a, sq_nonneg b, sq_nonneg d]
  have hd : d = 0 := by nlinarith [sq_nonneg a, sq_nonneg b, sq_nonneg d]
  simp [ha, hb, hd]
/-- Predpostavka trditve `sk_pos` se da izpolniti. -/
example : (kA + kB) ≠ 0 := by simp [kA, kB, Prod.ext_iff]

/-- Orodje: kvadrat dolžine vektorja ni negativen.
pomozno – orodje za druge dokaze (vektorski zapis premice/ravnine), lekcija ga ne izreče -/
theorem sk_nonneg (w : V3) : 0 ≤ sk w w := by
  simp only [sk]; nlinarith [mul_self_nonneg w.1, mul_self_nonneg w.2.1, mul_self_nonneg w.2.2]

/-- Orodje: vektor z ničelnimi koordinatami je ničelni vektor.
pomozno – orodje za druge dokaze (vektorski zapis premice/ravnine), lekcija ga ne izreče -/
theorem nic {a b c : ℝ} (h1 : a = 0) (h2 : b = 0) (h3 : c = 0) : ((a, b, c) : V3) = 0 := by
  subst h1 h2 h3; rfl

/-- Razlaga (premica in ravnina): premica leži v ravnini, če ležita v njej dve njeni točki.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#lezi
besedilo: »premica **leži** v ravnini, če ležita v njej dve njeni točki« -/
theorem lezi (P Q n : V3) (c : ℝ) (hP : P ∈ ravnina n c) (hQ : Q ∈ ravnina n c) :
    premica P Q ⊆ ravnina n c := by
  rintro X ⟨t, rfl⟩
  simp only [ravnina, Set.mem_ofPred_eq] at *
  rw [sk_premica]
  have : sk n (Q - P) = sk n Q - sk n P := by
    simp only [sk, Prod.fst_sub, Prod.snd_sub]; ring
  rw [this, hP, hQ]; ring
/-- Predpostavke trditve `lezi` se dajo izpolniti. -/
example := lezi kE kF (0, 0, 1) 1 (by norm_num [ravnina, sk, kE]) (by norm_num [ravnina, sk, kF])

/-- Razlaga, Povzetek: premica in ravnina imajo tri možne lege: velja vsaj ena od: premica leži v ravnini,
je z njo vzporedna (nimata skupne točke) ali jo prebada v natanko eni točki (prebodišču); da je pri P ≠ Q leg
natanko ena, dokaže `tri_lege`.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#premica-ravnina
besedilo: »Premica in ravnina: premica leži v ravnini, je z njo vzporedna ali jo prebada v prebodišču.« -/
theorem premica_ravnina (P Q n : V3) (c : ℝ) :
    premica P Q ⊆ ravnina n c ∨ Disjoint (premica P Q) (ravnina n c) ∨
      ∃! X, X ∈ premica P Q ∧ X ∈ ravnina n c := by
  by_cases ha : sk n (Q - P) = 0
  · by_cases hb : sk n P = c
    · left; rintro X ⟨t, rfl⟩
      simp only [ravnina, Set.mem_ofPred_eq]; rw [sk_premica, ha, hb]; ring
    · right; left
      rw [Set.disjoint_left]
      rintro X ⟨t, rfl⟩ hX
      simp only [ravnina, Set.mem_ofPred_eq] at hX; rw [sk_premica, ha] at hX
      exact hb (by linarith)
  · right; right
    refine ⟨P + ((c - sk n P) / sk n (Q - P)) • (Q - P), ⟨⟨_, rfl⟩, ?_⟩, ?_⟩
    · simp only [ravnina, Set.mem_ofPred_eq]; rw [sk_premica]; field_simp; ring
    · rintro Y ⟨⟨t, rfl⟩, hY⟩
      simp only [ravnina, Set.mem_ofPred_eq] at hY; rw [sk_premica] at hY
      have : t = (c - sk n P) / sk n (Q - P) := by field_simp; linarith
      rw [this]

/-- Razlaga (pravokotnost na ravnino): smer d, pravokotna na dve smeri u in v ravnine, je pravokotna na
vsako smer αu + βv.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#pravokotna-na-dve
besedilo: »Tedaj je pravokotna na vsako premico ravnine skozi prebodišče.« -/
theorem pravokotna_na_dve (d u v : V3) (hu : sk d u = 0) (hv : sk d v = 0) (α β : ℝ) :
    sk d (α • u + β • v) = 0 := by
  have : sk d (α • u + β • v) = α * sk d u + β * sk d v := by
    simp only [sk, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring
  rw [this, hu, hv]; ring
/-- Predpostavke trditve `pravokotna_na_dve` se dajo izpolniti. -/
example := pravokotna_na_dve (kE - kA) (kB - kA) (kD - kA) (by norm_num [sk, kA, kB, kE]) (by norm_num [sk, kA, kD, kE]) 2 3

/-! ## Razdalja točke od ravnine -/

/-- Nožišče (pravokotna projekcija) točke T na ravnino n·X = c. -/
noncomputable def nozisce (T n : V3) (c : ℝ) : V3 := T - ((sk n T - c) / sk n n) • n

/-- Razdalja točke T od ravnine: dolžina TT'. -/
noncomputable def razdalja (T n : V3) (c : ℝ) : ℝ :=
  √(sk (T - nozisce T n c) (T - nozisce T n c))

/-- Razlaga (razdalja), Pogoste napake (tretja), Povzetek, Kot zgodba: nožišče T' leži v ravnini; TT' je
pravokotna na vsako smer ravnine; za vsako točko X ravnine je TX² = TT'² + T'X² (Pitagorov izrek), zato
je vsaka druga daljica TX (X ≠ T') daljša od TT': razdalja je najkrajša daljica, nožišče pa edino.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#nozisce-lastnosti
besedilo: »Vsaka druga daljica od $T$ do ravnine je poševna in daljša, ker je hipotenuza pravokotnega trikotnika s kateto $TT'$.« -/
theorem nozisce_lastnosti (T n : V3) (c : ℝ) (hn : n ≠ 0) :
    nozisce T n c ∈ ravnina n c ∧
    (∀ X ∈ ravnina n c, ∀ Y ∈ ravnina n c, sk (T - nozisce T n c) (X - Y) = 0) ∧
    (∀ X ∈ ravnina n c, sk (T - X) (T - X) =
      sk (T - nozisce T n c) (T - nozisce T n c) + sk (nozisce T n c - X) (nozisce T n c - X)) ∧
    ∀ X ∈ ravnina n c, X ≠ nozisce T n c → razdalja T n c < √(sk (T - X) (T - X)) := by
  have hnn := sk_pos n hn
  set k := (sk n T - c) / sk n n with hkdef
  have hk : k * sk n n = sk n T - c := by rw [hkdef]; field_simp
  obtain ⟨n1, n2, n3⟩ := n
  obtain ⟨t1, t2, t3⟩ := T
  have pit : ∀ X ∈ ravnina (n1, n2, n3) c, sk ((t1, t2, t3) - X) ((t1, t2, t3) - X) =
      sk ((t1, t2, t3) - nozisce (t1, t2, t3) (n1, n2, n3) c)
        ((t1, t2, t3) - nozisce (t1, t2, t3) (n1, n2, n3) c) +
      sk (nozisce (t1, t2, t3) (n1, n2, n3) c - X) (nozisce (t1, t2, t3) (n1, n2, n3) c - X) := by
    rintro ⟨x1, x2, x3⟩ hX
    simp only [nozisce, ← hkdef]
    simp only [sk, ravnina, Set.mem_ofPred_eq, smul_eq_mul, Prod.mk_sub_mk, Prod.smul_mk] at hX hk ⊢
    linear_combination (-2 * k) * hk + (-2 * k) * hX
  refine ⟨?_, ?_, pit, ?_⟩
  · simp only [nozisce, ← hkdef]
    simp only [sk, ravnina, Set.mem_ofPred_eq, smul_eq_mul, Prod.mk_sub_mk, Prod.smul_mk] at hk ⊢
    linear_combination -hk
  · rintro ⟨x1, x2, x3⟩ hX ⟨y1, y2, y3⟩ hY
    simp only [nozisce, ← hkdef]
    simp only [sk, ravnina, Set.mem_ofPred_eq, smul_eq_mul, Prod.mk_sub_mk, Prod.smul_mk] at hX hY ⊢
    linear_combination k * hX - k * hY
  · intro X hX hne
    rw [razdalja, pit X hX]
    have h0 : 0 ≤ sk ((t1, t2, t3) - nozisce (t1, t2, t3) (n1, n2, n3) c)
        ((t1, t2, t3) - nozisce (t1, t2, t3) (n1, n2, n3) c) := by
      exact sk_nonneg _
    have h1 := sk_pos (nozisce (t1, t2, t3) (n1, n2, n3) c - X) (sub_ne_zero.mpr hne.symm)
    exact Real.sqrt_lt_sqrt h0 (by linarith)
/-- Predpostavke trditve `nozisce_lastnosti` se dajo izpolniti. -/
example := ((nozisce_lastnosti kG (0, 0, 1) 0 (by simp [Prod.ext_iff])).2.2.2) kB (by norm_num [ravnina, sk, kB])
  (by norm_num [nozisce, sk, kG, kB, Prod.ext_iff])

/-- Orodje za račun razdalje: če je nožišče T' in TT'² = d² z d ≥ 0, je razdalja d.
pomozno – orodje za račun razdalje iz nožišča, lekcija ga ne izreče -/
theorem razdalja_eq {T n T' : V3} {c d : ℝ} (h : nozisce T n c = T') (hd : sk (T - T') (T - T') = d ^ 2)
    (hd0 : 0 ≤ d) : razdalja T n c = d := by
  rw [razdalja, h, hd, Real.sqrt_sq hd0]
/-- Predpostavke trditve `razdalja_eq` se dajo izpolniti (T v ravnini, d = 0). -/
example : nozisce kA (0, 0, 1) 0 = kA ∧ sk (kA - kA) (kA - kA) = 0 ^ 2 := by
  refine ⟨?_, by norm_num [sk, kA]⟩
  simp [nozisce, sk, kA]

/-! ## Splošno o premicah in ravninah -/

/-- Množica E je ravnina. -/
def Ravnina (E : Set V3) : Prop := ∃ n c, n ≠ 0 ∧ E = ravnina n c

/-- Vektorski produkt. -/
def kriz (u v : V3) : V3 := (u.2.1 * v.2.2 - u.2.2 * v.2.1, u.2.2 * v.1 - u.1 * v.2.2, u.1 * v.2.1 - u.2.1 * v.1)

/-- Računska pravila za skalarni produkt.
pomozno – orodje -/
theorem sk_pravila (u v w : V3) (k : ℝ) : sk u (v - w) = sk u v - sk u w ∧ sk (k • u) v = k * sk u v ∧
    sk u (k • v) = k * sk u v ∧ sk u v = sk v u ∧ sk u (v + w) = sk u v + sk u w := by
  simp only [sk, Prod.fst_sub, Prod.snd_sub, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> ring

/-- Vektor, pravokoten na u in v z u × v ≠ 0, je večkratnik u × v; u × v je pravokoten na oba.
pomozno – orodje (normala ravnine je do faktorja ena sama) -/
theorem na_obe {n u v : V3} (hu : sk n u = 0) (hv : sk n v = 0) (hw : kriz u v ≠ 0) : ∃ k : ℝ, n = k • kriz u v := by
  have hp := sk_pos _ hw
  refine ⟨sk n (kriz u v) / sk (kriz u v) (kriz u v), ?_⟩
  have e : ∀ x y : ℝ, x * sk (kriz u v) (kriz u v) = sk n (kriz u v) * y →
      x = sk n (kriz u v) / sk (kriz u v) (kriz u v) * y := fun x y h => by field_simp; linarith
  obtain ⟨n1, n2, n3⟩ := n
  obtain ⟨u1, u2, u3⟩ := u
  obtain ⟨v1, v2, v3⟩ := v
  refine Prod.ext (e _ _ ?_) (Prod.ext (e _ _ ?_) (e _ _ ?_)) <;> simp only [sk, kriz] at hu hv ⊢
  · linear_combination ((u3 * v1 - u1 * v3) * u3 - (u1 * v2 - u2 * v1) * u2) * hv -
      ((u3 * v1 - u1 * v3) * v3 - (u1 * v2 - u2 * v1) * v2) * hu
  · linear_combination ((u1 * v2 - u2 * v1) * u1 - (u2 * v3 - u3 * v2) * u3) * hv -
      ((u1 * v2 - u2 * v1) * v1 - (u2 * v3 - u3 * v2) * v3) * hu
  · linear_combination ((u2 * v3 - u3 * v2) * u2 - (u3 * v1 - u1 * v3) * u1) * hv -
      ((u2 * v3 - u3 * v2) * v2 - (u3 * v1 - u1 * v3) * v1) * hu

/-- Vektorski produkt je pravokoten na oba vektorja.
pomozno – orodje -/
theorem kriz_na_obe (u v : V3) : sk (kriz u v) u = 0 ∧ sk (kriz u v) v = 0 := by
  constructor <;> simp only [sk, kriz] <;> ring

/-- Če je u ≠ 0 in u × v = 0, je v večkratnik u.
pomozno – orodje (vzporedna vektorja) -/
theorem kriz_nic {u v : V3} (hu : u ≠ 0) (hw : kriz u v = 0) : ∃ k : ℝ, v = k • u := by
  have hp := sk_pos _ hu
  refine ⟨sk u v / sk u u, ?_⟩
  have e : ∀ x y : ℝ, x * sk u u = sk u v * y → x = sk u v / sk u u * y := fun x y h => by field_simp; linarith
  obtain ⟨u1, u2, u3⟩ := u
  obtain ⟨v1, v2, v3⟩ := v
  simp only [kriz, Prod.ext_iff, Prod.fst_zero, Prod.snd_zero] at hw
  obtain ⟨w1, w2, w3⟩ := hw
  refine Prod.ext (e _ _ ?_) (Prod.ext (e _ _ ?_) (e _ _ ?_)) <;> simp only [sk]
  · linear_combination u3 * w2 - u2 * w3
  · linear_combination u1 * w3 - u3 * w1
  · linear_combination u2 * w1 - u1 * w2

/-- Točka zunaj premice PQ da neničelno normalo (Q − P) × (R − P).
pomozno – orodje -/
theorem normala {P Q R : V3} (hPQ : P ≠ Q) (hR : R ∉ premica P Q) : kriz (Q - P) (R - P) ≠ 0 := fun h => by
  obtain ⟨k, hk⟩ := kriz_nic (sub_ne_zero.mpr hPQ.symm) h
  exact hR ⟨k, by rw [← hk]; abel⟩

/-- Vsaka ravnina skozi P, Q, R (R zunaj premice PQ) je ravnina z normalo (Q − P) × (R − P) skozi P.
pomozno – orodje (enoličnost ravnine) -/
theorem ravnina_je {P Q R n : V3} {c : ℝ} (hPQ : P ≠ Q) (hR : R ∉ premica P Q) (hn : n ≠ 0) (h1 : P ∈ ravnina n c)
    (h2 : Q ∈ ravnina n c) (h3 : R ∈ ravnina n c) :
    ravnina n c = ravnina (kriz (Q - P) (R - P)) (sk (kriz (Q - P) (R - P)) P) := by
  simp only [ravnina, Set.mem_ofPred_eq] at h1 h2 h3
  obtain ⟨k, hk⟩ := na_obe (n := n) (by rw [(sk_pravila n Q P 1).1, h2, h1, sub_self])
    (by rw [(sk_pravila n R P 1).1, h3, h1, sub_self]) (normala hPQ hR)
  have k0 : k ≠ 0 := fun h => hn (by rw [hk, h, zero_smul])
  ext X
  simp only [ravnina, Set.mem_ofPred_eq]
  rw [← h1, hk, (sk_pravila _ X 0 k).2.1, (sk_pravila _ P 0 k).2.1]
  exact mul_right_inj' k0

/-- Razlaga (kako določimo ravnino): skozi tri točke, ki ne ležijo na isti premici, gre natanko ena ravnina.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#tri-tocke-ravnina
besedilo: »Ravnino natanko določajo tri točke, ki ne ležijo na isti premici.« -/
theorem tri_tocke_ravnina (P Q R : V3) (hPQ : P ≠ Q) (hR : R ∉ premica P Q) :
    ∃! E : Set V3, Ravnina E ∧ P ∈ E ∧ Q ∈ E ∧ R ∈ E := by
  have q := kriz_na_obe (Q - P) (R - P)
  rw [(sk_pravila _ Q P 1).1, (sk_pravila _ R P 1).1] at q
  refine ⟨ravnina (kriz (Q - P) (R - P)) (sk (kriz (Q - P) (R - P)) P), ⟨⟨_, _, normala hPQ hR, rfl⟩, rfl, ?_, ?_⟩, ?_⟩
  · exact sub_eq_zero.mp q.1
  · exact sub_eq_zero.mp q.2
  · rintro E ⟨⟨n, c, hn, rfl⟩, h1, h2, h3⟩
    exact ravnina_je hPQ hR hn h1 h2 h3
example := tri_tocke_ravnina kA kB kC (by simp [kA, kB, Prod.ext_iff]) (by rintro ⟨t, h⟩; razvij; linarith [h.2.1])

/-- Premica je določena s poljubnima različnima svojima točkama X, Y.
pomozno – orodje -/
theorem premica_iz {P Q X Y : V3} (hX : X ∈ premica P Q) (hY : Y ∈ premica P Q) (hXY : X ≠ Y) :
    premica P Q = premica X Y := by
  obtain ⟨a, rfl⟩ := hX
  obtain ⟨b, rfl⟩ := hY
  have hab : b - a ≠ 0 := fun h => hXY (by rw [sub_eq_zero.mp h])
  ext Z
  constructor
  · rintro ⟨t, rfl⟩
    refine ⟨(t - a) / (b - a), ?_⟩
    have e : (t - a) / (b - a) * (b - a) = t - a := div_mul_cancel₀ _ hab
    linear_combination (norm := module) (-e) • (Q - P)
  · rintro ⟨t, rfl⟩
    exact ⟨a + t * (b - a), by module⟩

/-- Skozi dve različni premici, ki ležita v isti ravnini, gre natanko ena ravnina.
pomozno – orodje (skupno za sekajoči in vzporedni premici) -/
theorem ena_ravnina {P Q R S : V3} (hPQ : P ≠ Q) (hRS : R ≠ S) (h : vIstiRavnini (premica P Q) (premica R S))
    (hne : premica P Q ≠ premica R S) : ∃! E : Set V3, Ravnina E ∧ premica P Q ⊆ E ∧ premica R S ⊆ E := by
  obtain ⟨n, c, hn, h1, h2⟩ := h
  refine ⟨ravnina n c, ⟨⟨n, c, hn, rfl⟩, h1, h2⟩, ?_⟩
  rintro E ⟨⟨m, d, hm, rfl⟩, g1, g2⟩
  have key : ∀ T, T ∈ premica R S → T ∉ premica P Q → ravnina m d = ravnina n c := fun T hT hT' => by
    rw [ravnina_je hPQ hT' hm (g1 (levo _ _)) (g1 (desno _ _)) (g2 hT),
      ravnina_je hPQ hT' hn (h1 (levo _ _)) (h1 (desno _ _)) (h2 hT)]
  by_cases hR : R ∈ premica P Q
  · by_cases hS : S ∈ premica P Q
    · exact absurd (premica_iz hR hS hRS) hne
    · exact key S (desno _ _) hS
  · exact key R (levo _ _) hR

/-- Sekajoči premici (P ≠ Q) in vzporedni premici brez skupne točke sta različni.
pomozno – orodje -/
theorem razlicni {P Q R S : V3} (hPQ : P ≠ Q) (h : sekajoci (premica P Q) (premica R S) ∨
    Disjoint (premica P Q) (premica R S)) : premica P Q ≠ premica R S := fun e => by
  rcases h with ⟨-, X, -, hu⟩ | h
  · exact hPQ ((hu P ⟨levo _ _, e ▸ levo _ _⟩).trans (hu Q ⟨desno _ _, e ▸ desno _ _⟩).symm)
  · exact Set.disjoint_left.mp h (levo P Q) (e ▸ levo P Q)

/-- Razlaga (kako določimo ravnino): natanko ena ravnina gre skozi premico in točko zunaj nje, skozi dve sekajoči premici in
skozi dve različni vzporedni premici.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#enako-dobro
besedilo: »Enako dobro jo določijo premica in točka zunaj nje, dve sekajoči premici ali dve različni vzporedni premici.« -/
theorem enako_dobro (P Q R S : V3) (hPQ : P ≠ Q) (hRS : R ≠ S) :
    (R ∉ premica P Q → ∃! E : Set V3, Ravnina E ∧ premica P Q ⊆ E ∧ R ∈ E) ∧
    (sekajoci (premica P Q) (premica R S) → ∃! E : Set V3, Ravnina E ∧ premica P Q ⊆ E ∧ premica R S ⊆ E) ∧
    (vzporedni (premica P Q) (premica R S) → premica P Q ≠ premica R S →
      ∃! E : Set V3, Ravnina E ∧ premica P Q ⊆ E ∧ premica R S ⊆ E) := by
  refine ⟨fun hR => ?_, fun h => ena_ravnina hPQ hRS h.1 (razlicni hPQ (Or.inl h)), fun h hne => ena_ravnina hPQ hRS h.1 hne⟩
  obtain ⟨E, ⟨hE, h1, h2, h3⟩, hu⟩ := tri_tocke_ravnina P Q R hPQ hR
  refine ⟨E, ⟨hE, ?_, h3⟩, fun F hF => hu F ⟨hF.1, hF.2.1 (levo _ _), hF.2.1 (desno _ _), hF.2.2⟩⟩
  obtain ⟨n, c, -, rfl⟩ := hE
  exact lezi P Q n c h1 h2
example := ((enako_dobro kA kB kD kC (by simp [kA, kB, Prod.ext_iff]) (by simp [kD, kC, Prod.ext_iff])).1)
  (by rintro ⟨t, h⟩; razvij; linarith [h.2.1])

/-- Povzetek (kaj določa ravnino): tri točke, ki niso na isti premici; premica in točka zunaj nje; dve sekajoči ali dve
različni vzporedni premici: vsakič natanko ena ravnina.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#povzetek-ravnina
besedilo: »Ravnino določajo: tri točke, ki niso na isti premici, premica in točka zunaj nje, dve sekajoči ali dve različni vzporedni premici.« -/
theorem povzetek_ravnina (P Q R S : V3) (hPQ : P ≠ Q) (hRS : R ≠ S) :
    (R ∉ premica P Q → (∃! E : Set V3, Ravnina E ∧ P ∈ E ∧ Q ∈ E ∧ R ∈ E) ∧
      ∃! E : Set V3, Ravnina E ∧ premica P Q ⊆ E ∧ R ∈ E) ∧
    (sekajoci (premica P Q) (premica R S) ∨ (vzporedni (premica P Q) (premica R S) ∧ premica P Q ≠ premica R S) →
      ∃! E : Set V3, Ravnina E ∧ premica P Q ⊆ E ∧ premica R S ⊆ E) := by
  obtain ⟨h1, h2, h3⟩ := enako_dobro P Q R S hPQ hRS
  exact ⟨fun hR => ⟨tri_tocke_ravnina P Q R hPQ hR, h1 hR⟩, fun h => h.elim h2 fun h => h3 h.1 h.2⟩
example := ((povzetek_ravnina kA kB kD kC (by simp [kA, kB, Prod.ext_iff]) (by simp [kD, kC, Prod.ext_iff])).1)
  (by rintro ⟨t, h⟩; razvij; linarith [h.2.1])

/-- Obstaja neničelna smer, pravokotna na dani smeri.
pomozno – orodje (skupna normala) -/
theorem skupna_normala (u v : V3) : ∃ n : V3, n ≠ 0 ∧ sk n u = 0 ∧ sk n v = 0 := by
  let f : V3 →ₗ[ℝ] ℝ × ℝ :=
    { toFun := fun n => (sk n u, sk n v)
      map_add' := fun x y => by simp only [sk, Prod.mk_add_mk, Prod.fst_add, Prod.snd_add]; ext <;> ring
      map_smul' := fun k x => by simp only [sk, Prod.smul_mk, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, RingHom.id_apply]; ext <;> ring }
  obtain ⟨n, hn, h0⟩ := (Submodule.ne_bot_iff _).mp (LinearMap.ker_ne_bot_of_finrank_lt (f := f) (by simp))
  have h := LinearMap.mem_ker.mp hn
  exact ⟨n, h0, congrArg Prod.fst h, congrArg Prod.snd h⟩

/-- Premici s skupno točko ležita v isti ravnini.
pomozno – orodje -/
theorem skupna_ista {P Q R S X : V3} (h1 : X ∈ premica P Q) (h2 : X ∈ premica R S) :
    vIstiRavnini (premica P Q) (premica R S) := by
  obtain ⟨n, hn, hu, hv⟩ := skupna_normala (Q - P) (S - R)
  obtain ⟨t, rfl⟩ := h1
  obtain ⟨s, hs⟩ := h2
  have e := congrArg (sk n) hs
  rw [sk_premica, sk_premica, hu, hv] at e
  refine ⟨n, sk n P, hn, ?_, ?_⟩
  · rintro Y ⟨r, rfl⟩
    simp only [ravnina, Set.mem_ofPred_eq]; rw [sk_premica, hu]; ring
  · rintro Y ⟨r, rfl⟩
    simp only [ravnina, Set.mem_ofPred_eq]; rw [sk_premica, hv]; linarith

/-- Primer 1 (obrazec), za različni premici PQ in RS: sekajoči sta natanko tedaj, ko imata natanko eno skupno točko
(dovolj je že, da skupna točka obstaja, saj je pri različnih premicah ena sama); vzporedni natanko tedaj, ko sta brez
skupne točke in v isti ravnini; mimobežni natanko tedaj, ko sta brez skupne točke in ne v isti ravnini.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#primer1-obrazec
besedilo: »Natanko ena skupna točka $\Rightarrow$ sekajoči. Brez skupne točke in v isti ravnini $\Rightarrow$ vzporedni. Brez skupne točke in ne v isti ravnini $\Rightarrow$ mimobežni.« -/
theorem primer1_obrazec (P Q R S : V3) (hne : premica P Q ≠ premica R S) :
    ((sekajoci (premica P Q) (premica R S) ↔ ∃! X, X ∈ premica P Q ∧ X ∈ premica R S) ∧
      (sekajoci (premica P Q) (premica R S) ↔ ∃ X, X ∈ premica P Q ∧ X ∈ premica R S)) ∧
    (vzporedni (premica P Q) (premica R S) ↔
      (¬ ∃ X, X ∈ premica P Q ∧ X ∈ premica R S) ∧ vIstiRavnini (premica P Q) (premica R S)) ∧
    (mimobezni (premica P Q) (premica R S) ↔
      (¬ ∃ X, X ∈ premica P Q ∧ X ∈ premica R S) ∧ ¬ vIstiRavnini (premica P Q) (premica R S)) := by
  have hd : Disjoint (premica P Q) (premica R S) ↔ ¬ ∃ X, X ∈ premica P Q ∧ X ∈ premica R S := by
    rw [Set.disjoint_left]; push Not; rfl
  have hs : (∃ X, X ∈ premica P Q ∧ X ∈ premica R S) → sekajoci (premica P Q) (premica R S) := by
    rintro ⟨X, h1, h2⟩
    refine ⟨skupna_ista h1 h2, X, ⟨h1, h2⟩, fun Y hY => ?_⟩
    by_contra h
    exact hne ((premica_iz hY.1 h1 h).trans (premica_iz hY.2 h2 h).symm)
  refine ⟨⟨⟨fun h => h.2, fun h => hs h.exists⟩, fun h => h.2.exists, hs⟩, ?_, ?_⟩
  · rw [vzporedni, hd]; exact ⟨fun h => ⟨h.2.resolve_right hne, h.1⟩, fun h => ⟨h.2, Or.inl h.1⟩⟩
  · rw [mimobezni, hd]; exact and_comm
example := primer1_obrazec kA kB kC kG (razlicni (by simp [kA, kB, Prod.ext_iff]) (Or.inr (by
  rw [Set.disjoint_left]; rintro X ⟨t, rfl⟩ ⟨s, hs⟩; razvij; linarith [hs.2.1])))

/-- Povzetek (dve premici v prostoru): za premici PQ in RS (P ≠ Q) velja natanko ena od leg: sekajoči, vzporedni (tudi
sovpadata), mimobežni.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#povzetek-premici
besedilo: »Dve premici v prostoru: sekajoči (ena skupna točka), vzporedni (ista ravnina, brez skupne točke ali sovpadata), mimobežni (ne v isti ravnini, brez skupne točke).« -/
theorem povzetek_premici (P Q R S : V3) (hPQ : P ≠ Q) :
    (sekajoci (premica P Q) (premica R S) ∨ vzporedni (premica P Q) (premica R S) ∨ mimobezni (premica P Q) (premica R S)) ∧
    ¬ (sekajoci (premica P Q) (premica R S) ∧ vzporedni (premica P Q) (premica R S)) ∧
    ¬ (sekajoci (premica P Q) (premica R S) ∧ mimobezni (premica P Q) (premica R S)) ∧
    ¬ (vzporedni (premica P Q) (premica R S) ∧ mimobezni (premica P Q) (premica R S)) := by
  refine ⟨?_, fun h => ?_, fun h => h.2.1 h.1.1, fun h => h.2.1 h.1.1⟩
  · by_cases e : premica P Q = premica R S
    · exact Or.inr (Or.inl ⟨skupna_ista (levo P Q) (e ▸ levo P Q), Or.inr e⟩)
    · obtain ⟨⟨-, h1⟩, h2, h3⟩ := primer1_obrazec P Q R S e
      rw [h1, h2, h3]; tauto
  · obtain ⟨X, hX, -⟩ := h.1.2
    rcases h.2.2 with d | e
    · exact Set.disjoint_left.mp d hX.1 hX.2
    · exact razlicni hPQ (Or.inl h.1) e
example := povzetek_premici kA kB kC kG (by simp [kA, kB, Prod.ext_iff])

/-- Razlaga (mamljiva zamisel): premici, ki ležita v isti ravnini, se sekata ali pa sta vzporedni.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#v-ravnini
besedilo: »V ravnini velja: dve premici se sekata ali pa sta vzporedni.« -/
theorem v_ravnini (P Q R S : V3) (hPQ : P ≠ Q) (h : vIstiRavnini (premica P Q) (premica R S)) :
    sekajoci (premica P Q) (premica R S) ∨ vzporedni (premica P Q) (premica R S) := by
  rcases (povzetek_premici P Q R S hPQ).1 with a | a | a
  · exact Or.inl a
  · exact Or.inr a
  · exact absurd h a.1
example := v_ravnini kA kB kB kC (by simp [kA, kB, Prod.ext_iff]) (skupna_ista (desno kA kB) (levo kB kC))

/-- Razlaga (premica in ravnina): premica PQ (P ≠ Q) in ravnina imata natanko eno od treh leg: leži v njej, brez skupne točke,
prebada jo v natanko eni točki.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#tri-lege
besedilo: »**Premica in ravnina** imata tri možne lege:« -/
theorem tri_lege (P Q n : V3) (c : ℝ) (hPQ : P ≠ Q) :
    (premica P Q ⊆ ravnina n c ∨ Disjoint (premica P Q) (ravnina n c) ∨ ∃! X, X ∈ premica P Q ∧ X ∈ ravnina n c) ∧
    ¬ (premica P Q ⊆ ravnina n c ∧ Disjoint (premica P Q) (ravnina n c)) ∧
    ¬ (premica P Q ⊆ ravnina n c ∧ ∃! X, X ∈ premica P Q ∧ X ∈ ravnina n c) ∧
    ¬ (Disjoint (premica P Q) (ravnina n c) ∧ ∃! X, X ∈ premica P Q ∧ X ∈ ravnina n c) := by
  refine ⟨premica_ravnina P Q n c, fun h => ?_, fun h => ?_, fun h => ?_⟩
  · exact Set.disjoint_left.mp h.2 (levo P Q) (h.1 (levo P Q))
  · exact hPQ (h.2.unique ⟨levo _ _, h.1 (levo _ _)⟩ ⟨desno _ _, h.1 (desno _ _)⟩)
  · obtain ⟨X, hX, -⟩ := h.2
    exact Set.disjoint_left.mp h.1 hX.1 hX.2
example := tri_lege kA kE (0, 0, 1) 0 (by simp [kA, kE, Prod.ext_iff])

/-- Presek ravnin z nevzporednima normalama je premica s smerjo n × n'.
pomozno – orodje (presečnica) -/
theorem presecnica {n n' : V3} (c c' : ℝ) (hw : kriz n n' ≠ 0) :
    ∃ X Y : V3, X ≠ Y ∧ ravnina n c ∩ ravnina n' c' = premica X Y := by
  have hD := sk_pos _ hw
  have lag : sk (kriz n n') (kriz n n') = sk n n * sk n' n' - sk n n' * sk n n' := by simp only [sk, kriz]; ring
  set D := sk (kriz n n') (kriz n n') with hDd
  set X := ((c * sk n' n' - c' * sk n n') / D) • n + ((c' * sk n n - c * sk n n') / D) • n' with hX
  have p : ∀ m : V3, sk m X = (c * sk n' n' - c' * sk n n') / D * sk m n + (c' * sk n n - c * sk n n') / D * sk m n' := fun m => by
    rw [hX, (sk_pravila _ _ _ 1).2.2.2.2, (sk_pravila _ _ 0 _).2.2.1, (sk_pravila _ _ 0 _).2.2.1]
  have x1 : sk n X = c := by
    rw [p, div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_iff hD.ne', lag]; ring
  have x2 : sk n' X = c' := by
    rw [p, (sk_pravila n' n 0 1).2.2.2.1, div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_iff hD.ne', lag]; ring
  clear_value X
  refine ⟨X, X + kriz n n', fun h => hw (by simpa using h.symm), ?_⟩
  obtain ⟨k1, k2⟩ := kriz_na_obe n n'
  ext Y
  simp only [ravnina, Set.mem_inter_iff, Set.mem_ofPred_eq, premica, add_sub_cancel_left]
  constructor
  · rintro ⟨h1, h2⟩
    obtain ⟨k, hk⟩ := na_obe (n := Y - X) (u := n) (v := n')
      (by rw [(sk_pravila _ n 0 1).2.2.2.1, (sk_pravila n Y X 1).1, h1, x1, sub_self])
      (by rw [(sk_pravila _ n' 0 1).2.2.2.1, (sk_pravila n' Y X 1).1, h2, x2, sub_self]) hw
    exact ⟨k, by rw [← hk]; abel⟩
  · rintro ⟨t, rfl⟩
    rw [sk_premica, sk_premica, x1, x2, (sk_pravila n _ 0 1).2.2.2.1, (sk_pravila n' _ 0 1).2.2.2.1, k1, k2]
    simp

/-- Razlaga (dve ravnini): različni ravnini sta vzporedni (nimata skupne točke) ali pa je njun presek premica (presečnica).
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#dve-ravnini-splosno
besedilo: »**Dve ravnini** sta vzporedni ali pa se sekata v premici, ki ji pravimo **presečnica**.« -/
theorem dve_ravnini_splosno (n n' : V3) (c c' : ℝ) (hn : n ≠ 0) (hn' : n' ≠ 0) (hne : ravnina n c ≠ ravnina n' c') :
    (Disjoint (ravnina n c) (ravnina n' c') ∨ ∃ X Y : V3, X ≠ Y ∧ ravnina n c ∩ ravnina n' c' = premica X Y) ∧
    ¬ (Disjoint (ravnina n c) (ravnina n' c') ∧ ∃ X Y : V3, X ≠ Y ∧ ravnina n c ∩ ravnina n' c' = premica X Y) := by
  constructor
  · by_cases hw : kriz n n' = 0
    · left
      obtain ⟨k, rfl⟩ := kriz_nic hn hw
      have k0 : k ≠ 0 := fun h => hn' (by rw [h, zero_smul])
      rw [Set.disjoint_left]
      intro X h1 h2
      simp only [ravnina, Set.mem_ofPred_eq] at h1 h2
      rw [(sk_pravila n X 0 k).2.1, h1] at h2
      apply hne
      ext Y
      simp only [ravnina, Set.mem_ofPred_eq]
      rw [(sk_pravila n Y 0 k).2.1, ← h2]
      exact (mul_right_inj' k0).symm
    · exact Or.inr (presecnica c c' hw)
  · rintro ⟨hd, X, Y, -, h⟩
    have : X ∈ ravnina n c ∩ ravnina n' c' := h ▸ levo X Y
    exact Set.disjoint_left.mp hd this.1 this.2
example := dve_ravnini_splosno (0, 0, 1) (1, 0, 0) 0 1 (by simp [Prod.ext_iff]) (by simp [Prod.ext_iff]) (fun h => by
  have : kA ∈ ravnina (1, 0, 0) 1 := h ▸ (by norm_num [ravnina, sk, kA] : kA ∈ ravnina (0, 0, 1) 0)
  norm_num [ravnina, sk, kA] at this)

/-- Povzetek (dve ravnini): poljubni ravnini sta vzporedni (brez skupne točke ali sovpadata) ali se sekata v presečnici.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#povzetek-ravnini
besedilo: »Dve ravnini: vzporedni ali se sekata v presečnici.« -/
theorem povzetek_ravnini (n n' : V3) (c c' : ℝ) (hn : n ≠ 0) (hn' : n' ≠ 0) :
    (Disjoint (ravnina n c) (ravnina n' c') ∨ ravnina n c = ravnina n' c') ∨
      ∃ X Y : V3, X ≠ Y ∧ ravnina n c ∩ ravnina n' c' = premica X Y := by
  by_cases h : ravnina n c = ravnina n' c'
  · exact Or.inl (Or.inr h)
  · exact (dve_ravnini_splosno n n' c c' hn hn' h).1.imp_left Or.inl
example := povzetek_ravnini (0, 0, 1) (1, 0, 0) 0 1 (by simp [Prod.ext_iff]) (by simp [Prod.ext_iff])

/-- Smer d, pravokotna na dve premici PQ, PR ravnine (R zunaj PQ), je večkratnik normale, zato pravokotna na vse smeri ravnine.
pomozno – orodje (skupno za pravilo o pravokotnosti) -/
theorem na_ravnino {P Q R n d : V3} {c : ℝ} (hn : n ≠ 0) (hP : P ∈ ravnina n c) (hQ : Q ∈ ravnina n c)
    (hR : R ∈ ravnina n c) (hPQ : P ≠ Q) (hR' : R ∉ premica P Q) (h1 : sk d (Q - P) = 0) (h2 : sk d (R - P) = 0) :
    ∀ X ∈ ravnina n c, ∀ Y ∈ ravnina n c, sk d (X - Y) = 0 := by
  simp only [ravnina, Set.mem_ofPred_eq] at hP hQ hR
  have hw := normala hPQ hR'
  obtain ⟨k, hk⟩ := na_obe h1 h2 hw
  obtain ⟨m, hm⟩ := na_obe (n := n) (by rw [(sk_pravila n Q P 1).1, hP, hQ, sub_self])
    (by rw [(sk_pravila n R P 1).1, hR, hP, sub_self]) hw
  have m0 : m ≠ 0 := fun h => hn (by rw [hm, h, zero_smul])
  intro X hX Y hY
  simp only [ravnina, Set.mem_ofPred_eq] at hX hY
  have e : sk n (X - Y) = 0 := by rw [(sk_pravila n X Y 1).1, hX, hY, sub_self]
  rw [hm, (sk_pravila _ _ 0 m).2.1] at e
  rw [hk, (sk_pravila _ _ 0 k).2.1, (mul_eq_zero.mp e).resolve_left m0, mul_zero]

/-- Razlaga (pravilo): premica TP prebada ravnino v P; če je pravokotna na dve različni premici PQ in PR ravnine skozi
prebodišče, je pravokotna na ravnino, to je na vsako premico PX ravnine skozi P (in na vsako smer ravnine).
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#pravilo-pravokotnosti
besedilo: »Pravilo: premica, ki prebada ravnino, je **pravokotna na ravnino**, če je pravokotna na **dve različni premici** te ravnine skozi prebodišče.« -/
theorem pravilo_pravokotnosti (T P Q R n : V3) (c : ℝ) (hn : n ≠ 0) (hP : P ∈ ravnina n c) (hQ : Q ∈ ravnina n c)
    (hR : R ∈ ravnina n c) (hPQ : P ≠ Q) (hR' : R ∉ premica P Q) (h1 : sk (T - P) (Q - P) = 0)
    (h2 : sk (T - P) (R - P) = 0) : (∀ X ∈ ravnina n c, sk (T - P) (X - P) = 0) ∧
      ∀ X ∈ ravnina n c, ∀ Y ∈ ravnina n c, sk (T - P) (X - Y) = 0 := by
  have h := na_ravnino hn hP hQ hR hPQ hR' h1 h2
  exact ⟨fun X hX => h X hX P hP, h⟩
example := pravilo_pravokotnosti kE kA kB kD (0, 0, 1) 0 (by simp [Prod.ext_iff]) (by norm_num [ravnina, sk, kA])
  (by norm_num [ravnina, sk, kB]) (by norm_num [ravnina, sk, kD]) (by simp [kA, kB, Prod.ext_iff])
  (by rintro ⟨t, h⟩; razvij; linarith [h.2.1]) (by norm_num [sk, kA, kB, kE]) (by norm_num [sk, kA, kD, kE])

/-- Povzetek (pravokotnost na ravnino): premica s smerjo d ≠ 0 skozi P je pravokotna na ravnino (na vse njene smeri) natanko
tedaj, ko je pravokotna na dve različni premici PQ, PR ravnine skozi prebodišče P.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#povzetek-pravokotnost
besedilo: »Premica je pravokotna na ravnino, če je pravokotna na dve različni premici ravnine skozi prebodišče.« -/
theorem povzetek_pravokotnost (d P Q R n : V3) (c : ℝ) (hn : n ≠ 0) (hP : P ∈ ravnina n c) (hQ : Q ∈ ravnina n c)
    (hR : R ∈ ravnina n c) (hPQ : P ≠ Q) (hR' : R ∉ premica P Q) :
    (∀ X ∈ ravnina n c, ∀ Y ∈ ravnina n c, sk d (X - Y) = 0) ↔ sk d (Q - P) = 0 ∧ sk d (R - P) = 0 :=
  ⟨fun h => ⟨h Q hQ P hP, h R hR P hP⟩, fun h => na_ravnino hn hP hQ hR hPQ hR' h.1 h.2⟩
example := povzetek_pravokotnost (kE - kA) kA kB kD (0, 0, 1) 0 (by simp [Prod.ext_iff]) (by norm_num [ravnina, sk, kA])
  (by norm_num [ravnina, sk, kB]) (by norm_num [ravnina, sk, kD]) (by simp [kA, kB, Prod.ext_iff])
  (by rintro ⟨t, h⟩; razvij; linarith [h.2.1])

/-! ## Dve premici v prostoru (tabela, premisli) -/

/-- Razlaga (tabela): AB in BC sta sekajoči (skupna točka B, ravnina ABCD).
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#ab-bc
besedilo: »| $AB$, $BC$ | $B$ | da | sekajoči |« -/
theorem AB_BC : sekajoci (premica kA kB) (premica kB kC) := by
  refine ⟨⟨(0, 0, 1), 0, by simp [Prod.ext_iff], lezi _ _ _ _ (by norm_num [ravnina, sk, kA])
    (by norm_num [ravnina, sk, kB]), lezi _ _ _ _ (by norm_num [ravnina, sk, kB])
    (by norm_num [ravnina, sk, kC])⟩, kB, ⟨desno _ _, levo _ _⟩, ?_⟩
  rintro Y ⟨⟨t, rfl⟩, ⟨s, hs⟩⟩
  razvij
  obtain ⟨h1, h2, h3⟩ := hs
  refine ⟨by linarith, by linarith, by linarith⟩

/-- Razlaga (tabela), Preveri se (1): AB in DC sta vzporedni (ravnina ABCD, brez skupne točke).
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#ab-dc
besedilo: »| $AB$, $DC$ | ni | da | vzporedni |« -/
theorem AB_DC : vzporedni (premica kA kB) (premica kD kC) := by
  refine ⟨⟨(0, 0, 1), 0, by simp [Prod.ext_iff], lezi _ _ _ _ (by norm_num [ravnina, sk, kA])
    (by norm_num [ravnina, sk, kB]), lezi _ _ _ _ (by norm_num [ravnina, sk, kD])
    (by norm_num [ravnina, sk, kC])⟩, Or.inl ?_⟩
  rw [Set.disjoint_left]
  rintro X ⟨t, rfl⟩ ⟨s, hs⟩
  razvij
  obtain ⟨h1, h2, h3⟩ := hs
  linarith

/-- Iz ravnine, ki vsebuje premici PQ in RS, dobimo enačbe za vse štiri točke.
pomozno – orodje: enačbe ravnine za štiri točke dveh premic v isti ravnini -/
theorem stiri_tocke {P Q R S : V3} (h : vIstiRavnini (premica P Q) (premica R S)) :
    ∃ n : V3, ∃ c : ℝ, n ≠ 0 ∧ sk n P = c ∧ sk n Q = c ∧ sk n R = c ∧ sk n S = c := by
  obtain ⟨n, c, hn, h1, h2⟩ := h
  exact ⟨n, c, hn, h1 (levo P Q), h1 (desno P Q), h2 (levo R S), h2 (desno R S)⟩

/-- Razlaga (mamljiva zamisel, tabela), Pogoste napake (prva), Preveri se (1): AB in CG sta mimobežni.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#ab-cg
besedilo: »$AB$ in $CG$ nimata skupne točke in ne ležita v isti ravnini, zato sta mimobežna.« -/
theorem AB_CG : mimobezni (premica kA kB) (premica kC kG) := by
  refine ⟨fun h => ?_, ?_⟩
  · obtain ⟨⟨n1, n2, n3⟩, c, hn, h1, h2, h3, h4⟩ := stiri_tocke h
    razvij
    exact hn (nic (by linarith) (by linarith) (by linarith))
  · rw [Set.disjoint_left]
    rintro X ⟨t, rfl⟩ ⟨s, hs⟩
    razvij
    obtain ⟨h1, h2, h3⟩ := hs
    linarith

/-- Razlaga (premisli): BG in CF (diagonali ploskve BCGF) sta sekajoči, sekata se v središču (1, ½, ½).
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#bg-cf
besedilo: »Obe sta diagonali stranske ploskve $BCGF$, torej ležita v isti ravnini in se sekata« -/
theorem BG_CF : sekajoci (premica kB kG) (premica kC kF) := by
  refine ⟨⟨(1, 0, 0), 1, by simp [Prod.ext_iff], lezi _ _ _ _ (by norm_num [ravnina, sk, kB])
    (by norm_num [ravnina, sk, kG]), lezi _ _ _ _ (by norm_num [ravnina, sk, kC])
    (by norm_num [ravnina, sk, kF])⟩, (1, 1 / 2, 1 / 2), ⟨⟨1 / 2, ?_⟩, ⟨1 / 2, ?_⟩⟩, ?_⟩
  · razvij; norm_num
  · razvij; norm_num
  · rintro Y ⟨⟨t, rfl⟩, ⟨s, hs⟩⟩
    razvij
    obtain ⟨h1, h2, h3⟩ := hs
    refine ⟨by linarith, by linarith, by linarith⟩

/-- Razlaga (premisli): DC in BF nimata skupne točke in ne ležita v isti ravnini (mimobežni).
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#dc-bf
besedilo: »Pri $DC$ in $BF$ pa je križanje na risbi le videz, ker ne ležita v isti ravnini.« -/
theorem DC_BF : mimobezni (premica kD kC) (premica kB kF) := by
  refine ⟨fun h => ?_, ?_⟩
  · obtain ⟨⟨n1, n2, n3⟩, c, hn, h1, h2, h3, h4⟩ := stiri_tocke h
    razvij
    exact hn (nic (by linarith) (by linarith) (by linarith))
  · rw [Set.disjoint_left]
    rintro X ⟨t, rfl⟩ ⟨s, hs⟩
    razvij
    obtain ⟨h1, h2, h3⟩ := hs
    linarith

/-! ## Primer 1 in Preveri se (1), (4) -/

/-- Primer 1 (1): EH in HG sta sekajoči (skupna točka H).
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#eh-hg
besedilo: »$EH$ in $HG$ imata skupno točko $H$: sekajoči.« -/
theorem EH_HG : sekajoci (premica kE kH) (premica kH kG) := by
  refine ⟨⟨(0, 0, 1), 1, by simp [Prod.ext_iff], lezi _ _ _ _ (by norm_num [ravnina, sk, kE])
    (by norm_num [ravnina, sk, kH]), lezi _ _ _ _ (by norm_num [ravnina, sk, kH])
    (by norm_num [ravnina, sk, kG])⟩, kH, ⟨desno _ _, levo _ _⟩, ?_⟩
  rintro Y ⟨⟨t, rfl⟩, ⟨s, hs⟩⟩
  razvij
  obtain ⟨h1, h2, h3⟩ := hs
  refine ⟨by linarith, by linarith, by linarith⟩

/-- Vzporednost dveh premic iz ravnine n·X = c skozi vse štiri točke in iz tega, da nimata skupne
točke.
pomozno – orodje: vzporednost iz skupne ravnine in disjunktnosti, lekcija ga ne izreče kot trditev -/
theorem vzporedni_iz {P Q R S n : V3} {c : ℝ} (hn : n ≠ 0) (hP : P ∈ ravnina n c) (hQ : Q ∈ ravnina n c)
    (hR : R ∈ ravnina n c) (hS : S ∈ ravnina n c) (hd : Disjoint (premica P Q) (premica R S)) :
    vzporedni (premica P Q) (premica R S) :=
  ⟨⟨n, c, hn, lezi P Q n c hP hQ, lezi R S n c hR hS⟩, Or.inl hd⟩
/-- Predpostavke trditve `vzporedni_iz` se dajo izpolniti (`AB_DC`). -/
example : ∃ n : V3, ∃ c : ℝ, n ≠ 0 ∧ kA ∈ ravnina n c ∧ kB ∈ ravnina n c ∧ kD ∈ ravnina n c ∧
    kC ∈ ravnina n c ∧ Disjoint (premica kA kB) (premica kD kC) := by
  refine ⟨(0, 0, 1), 0, by simp [Prod.ext_iff], by norm_num [ravnina, sk, kA], by norm_num [ravnina, sk, kB],
    by norm_num [ravnina, sk, kD], by norm_num [ravnina, sk, kC], ?_⟩
  rw [Set.disjoint_left]
  rintro X ⟨t, rfl⟩ ⟨s, hs⟩
  razvij
  obtain ⟨h1, h2, h3⟩ := hs
  linarith

/-- Primer 1 (2): EF in DC sta vzporedni (ravnina EFCD: y + z = 1).
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#ef-dc
besedilo: »$EF$ in $DC$ ležita v ravnini $EFCD$, ki kocko prereže poševno, in nimata skupne točke: vzporedni.« -/
theorem EF_DC : vzporedni (premica kE kF) (premica kD kC) := by
  refine vzporedni_iz (n := (0, 1, 1)) (c := 1) (by simp [Prod.ext_iff]) (by norm_num [ravnina, sk, kE])
    (by norm_num [ravnina, sk, kF]) (by norm_num [ravnina, sk, kD]) (by norm_num [ravnina, sk, kC]) ?_
  rw [Set.disjoint_left]
  rintro X ⟨t, rfl⟩ ⟨s, hs⟩
  razvij
  obtain ⟨h1, h2, h3⟩ := hs
  linarith

/-- Primer 1 (3): BF in DH sta vzporedni (ravnina BDHF: x + y = 1).
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#bf-dh
besedilo: »$BF$ in $DH$ sta navpična robova, ležita v ravnini $BDHF$: vzporedni.« -/
theorem BF_DH : vzporedni (premica kB kF) (premica kD kH) := by
  refine vzporedni_iz (n := (1, 1, 0)) (c := 1) (by simp [Prod.ext_iff]) (by norm_num [ravnina, sk, kB])
    (by norm_num [ravnina, sk, kF]) (by norm_num [ravnina, sk, kD]) (by norm_num [ravnina, sk, kH]) ?_
  rw [Set.disjoint_left]
  rintro X ⟨t, rfl⟩ ⟨s, hs⟩
  razvij
  obtain ⟨h1, h2, h3⟩ := hs
  linarith

/-- Primer 1 (4): AD in FG sta vzporedni (ravnina ADGF: x − z = 0).
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#ad-fg
besedilo: »$AD$ in $FG$ ležita v ravnini $ADGF$ in kažeta v isto smer: vzporedni.« -/
theorem AD_FG : vzporedni (premica kA kD) (premica kF kG) := by
  refine vzporedni_iz (n := (1, 0, -1)) (c := 0) (by simp [Prod.ext_iff]) (by norm_num [ravnina, sk, kA])
    (by norm_num [ravnina, sk, kD]) (by norm_num [ravnina, sk, kF]) (by norm_num [ravnina, sk, kG]) ?_
  rw [Set.disjoint_left]
  rintro X ⟨t, rfl⟩ ⟨s, hs⟩
  razvij
  obtain ⟨h1, h2, h3⟩ := hs
  linarith

/-- Primer 1 (5): EF in CG sta mimobežni.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#ef-cg
besedilo: »Skupne točke nimata, v nobeni ravnini nista skupaj: mimobežni.« -/
theorem EF_CG : mimobezni (premica kE kF) (premica kC kG) := by
  refine ⟨fun h => ?_, ?_⟩
  · obtain ⟨⟨n1, n2, n3⟩, c, hn, h1, h2, h3, h4⟩ := stiri_tocke h
    razvij
    exact hn (nic (by linarith) (by linarith) (by linarith))
  · rw [Set.disjoint_left]
    rintro X ⟨t, rfl⟩ ⟨s, hs⟩
    razvij
    obtain ⟨h1, h2, h3⟩ := hs
    linarith

/-- Preveri se (1): EF in HG sta vzporedni (ploskev EFGH).
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#ef-hg
besedilo: »Ležita v ploskvi $EFGH$ in nimata skupne točke: vzporedna.« -/
theorem EF_HG : vzporedni (premica kE kF) (premica kH kG) := by
  refine vzporedni_iz (n := (0, 0, 1)) (c := 1) (by simp [Prod.ext_iff]) (by norm_num [ravnina, sk, kE])
    (by norm_num [ravnina, sk, kF]) (by norm_num [ravnina, sk, kH]) (by norm_num [ravnina, sk, kG]) ?_
  rw [Set.disjoint_left]
  rintro X ⟨t, rfl⟩ ⟨s, hs⟩
  razvij
  obtain ⟨h1, h2, h3⟩ := hs
  linarith

/-- Preveri se (1): AE in CG sta vzporedni (ravnina ACGE: x − y = 0).
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#ae-cg
besedilo: »Oba sta navpična in ležita v ravnini $ACGE$: vzporedna.« -/
theorem AE_CG : vzporedni (premica kA kE) (premica kC kG) := by
  refine vzporedni_iz (n := (1, -1, 0)) (c := 0) (by simp [Prod.ext_iff]) (by norm_num [ravnina, sk, kA])
    (by norm_num [ravnina, sk, kE]) (by norm_num [ravnina, sk, kC]) (by norm_num [ravnina, sk, kG]) ?_
  rw [Set.disjoint_left]
  rintro X ⟨t, rfl⟩ ⟨s, hs⟩
  razvij
  obtain ⟨h1, h2, h3⟩ := hs
  linarith

/-- Preveri se (4): BC in EH sta vzporedni (ravnina BCHE: x + z = 1), koraka (1) in (2) sta pravilna.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#bc-eh
besedilo: »Pri $BC$ in $EH$ je ravnina $BCHE$, zato sta vzporedna.« -/
theorem BC_EH : vzporedni (premica kB kC) (premica kE kH) := by
  refine vzporedni_iz (n := (1, 0, 1)) (c := 1) (by simp [Prod.ext_iff]) (by norm_num [ravnina, sk, kB])
    (by norm_num [ravnina, sk, kC]) (by norm_num [ravnina, sk, kE]) (by norm_num [ravnina, sk, kH]) ?_
  rw [Set.disjoint_left]
  rintro X ⟨t, rfl⟩ ⟨s, hs⟩
  razvij
  obtain ⟨h1, h2, h3⟩ := hs
  linarith

/-- Preveri se (4): AB in FG nimata skupne točke (korak 3 je pravilen), a sta mimobežni, ne vzporedni
(korak 4 je napačen).
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#ab-fg
besedilo: »$AB$ in $FG$ nimata skupne točke in ne ležita v isti ravnini, zato sta mimobežna.« -/
theorem AB_FG : mimobezni (premica kA kB) (premica kF kG) ∧ ¬ vzporedni (premica kA kB) (premica kF kG) := by
  have m : mimobezni (premica kA kB) (premica kF kG) := by
    refine ⟨fun h => ?_, ?_⟩
    · obtain ⟨⟨n1, n2, n3⟩, c, hn, h1, h2, h3, h4⟩ := stiri_tocke h
      razvij
      exact hn (nic (by linarith) (by linarith) (by linarith))
    · rw [Set.disjoint_left]
      rintro X ⟨t, rfl⟩ ⟨s, hs⟩
      razvij
      obtain ⟨h1, h2, h3⟩ := hs
      linarith
  exact ⟨m, fun h => m.1 h.1⟩

/-! ## Točka, premica in ravnina; dve ravnini -/

/-- Razlaga: E leži v ravnini EFGH (z = 1), A ne.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#e-a
besedilo: »Točka $E$ leži v ravnini $EFGH$, točka $A$ pa ne.« -/
theorem E_A : kE ∈ ravnina (0, 0, 1) 1 ∧ kA ∉ ravnina (0, 0, 1) 1 := by
  constructor <;> norm_num [ravnina, sk, kE, kA]

/-- Razlaga (premica in ravnina): EF leži v EFGH, EF je vzporedna z ABCD (z = 0), AE prebada ABCD
natanko v točki A.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#premica-ravnina-kocka
besedilo: »$AE$ prebada $ABCD$ v točki $A$« -/
theorem premica_ravnina_kocka :
    premica kE kF ⊆ ravnina (0, 0, 1) 1 ∧ Disjoint (premica kE kF) (ravnina (0, 0, 1) 0) ∧
    ∀ X, X ∈ premica kA kE ∧ X ∈ ravnina (0, 0, 1) 0 ↔ X = kA := by
  refine ⟨lezi _ _ _ _ (by norm_num [ravnina, sk, kE]) (by norm_num [ravnina, sk, kF]), ?_, fun X => ?_⟩
  · rw [Set.disjoint_left]
    rintro X ⟨t, rfl⟩ hX
    razvij
    linarith
  · constructor
    · rintro ⟨⟨t, rfl⟩, hX⟩
      razvij
      refine ⟨by linarith, by linarith, by linarith⟩
    · rintro rfl
      exact ⟨levo _ _, by norm_num [ravnina, sk, kA]⟩

/-- Razlaga (dve ravnini): ABCD (z = 0) in EFGH (z = 1) sta vzporedni (nimata skupne točke); ABCD in BCGF
(x = 1) se sekata v presečnici BC.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#dve-ravnini
besedilo: »Ravnini $ABCD$ in $EFGH$ sta vzporedni, ravnini $ABCD$ in $BCGF$ se sekata v premici $BC$.« -/
theorem dve_ravnini :
    Disjoint (ravnina (0, 0, 1) 0) (ravnina (0, 0, 1) 1) ∧
    ravnina (0, 0, 1) 0 ∩ ravnina (1, 0, 0) 1 = premica kB kC := by
  refine ⟨?_, ?_⟩
  · rw [Set.disjoint_left]
    intro X h1 h2
    razvij
    linarith
  · ext ⟨x, y, z⟩
    simp only [Set.mem_inter_iff]
    constructor
    · rintro ⟨h1, h2⟩
      refine ⟨y, ?_⟩
      razvij
      refine ⟨by linarith, by linarith, by linarith⟩
    · rintro ⟨t, ht⟩
      razvij
      obtain ⟨h1, h2, h3⟩ := ht
      constructor <;> linarith

/-- Preveri se (5): skozi A, B, C kocke gre ena sama ravnina (z = 0): vsaka ravnina skozi A, B, C je
ravnina z = 0; G v njej ne leži (četrta točka ne leži nujno v ravnini prvih treh).
pomozno – kviz 5: razlaga (~) govori le o nogah trinožnika, splošno pravilo o treh točkah pa izrek dokaže le za A, B, C kocke -/
theorem tri_tocke (n : V3) (c : ℝ) (hn : n ≠ 0) (hA : kA ∈ ravnina n c) (hB : kB ∈ ravnina n c)
    (hC : kC ∈ ravnina n c) : ravnina n c = ravnina (0, 0, 1) 0 ∧ kG ∉ ravnina n c := by
  obtain ⟨n1, n2, n3⟩ := n
  simp only [ravnina, sk, kA, kB, kC, Set.mem_ofPred_eq] at hA hB hC
  have e1 : n1 = 0 := by linarith
  have e2 : n2 = 0 := by linarith
  have e3 : n3 ≠ 0 := fun h => hn (nic e1 e2 h)
  have ec : c = 0 := by linarith
  subst e1 e2 ec
  refine ⟨?_, ?_⟩
  · ext ⟨x, y, z⟩
    simp only [ravnina, sk, Set.mem_ofPred_eq]
    constructor
    · intro h
      have : n3 * z = 0 := by linarith
      rcases mul_eq_zero.mp this with h' | h'
      · exact absurd h' e3
      · rw [h']; ring
    · intro h
      have : z = 0 := by linarith
      rw [this]; ring
  · intro h
    simp only [ravnina, sk, kG, Set.mem_ofPred_eq] at h
    exact e3 (by linarith)
/-- Predpostavke trditve `tri_tocke` se dajo izpolniti (n = (0, 0, 1), c = 0). -/
example : ((0:ℝ), (0:ℝ), (1:ℝ)) ≠ 0 ∧ kA ∈ ravnina (0, 0, 1) 0 ∧ kB ∈ ravnina (0, 0, 1) 0 ∧
    kC ∈ ravnina (0, 0, 1) 0 := by
  refine ⟨by simp [Prod.ext_iff], ?_, ?_, ?_⟩ <;> norm_num [ravnina, sk, kA, kB, kC]

/-- Preveri se (5): skozi poljubne tri točke (konice treh nog) gre ravnina, za štiri točke to ne velja vedno (A, B, D in E
kocke ne ležijo v isti ravnini).
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#kviz5-tri-noge
besedilo: »Konice treh nog vedno ležijo v eni ravnini.« -/
theorem kviz5_tri_noge (P Q R : V3) : (∃ E : Set V3, Ravnina E ∧ P ∈ E ∧ Q ∈ E ∧ R ∈ E) ∧
    ¬ ∃ E : Set V3, Ravnina E ∧ kA ∈ E ∧ kB ∈ E ∧ kD ∈ E ∧ kE ∈ E := by
  constructor
  · obtain ⟨n, hn, h1, h2⟩ := skupna_normala (Q - P) (R - P)
    rw [(sk_pravila _ _ _ 1).1] at h1 h2
    exact ⟨ravnina n (sk n P), ⟨n, _, hn, rfl⟩, rfl, sub_eq_zero.mp h1, sub_eq_zero.mp h2⟩
  · rintro ⟨E, ⟨⟨n1, n2, n3⟩, c, hn, rfl⟩, h1, h2, h3, h4⟩
    razvij
    exact hn (nic (by linarith) (by linarith) (by linarith))

/-- Pogoste napake (zadnja): skozi tri točke na eni premici (A, B in razpolovišče AB) gre neskončno
ravnin: ravnine y = k·z jih vse vsebujejo in so za različne k različne.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#kolinearne
besedilo: »Skozi tri točke na eni premici gre neskončno ravnin.« -/
theorem kolinearne (k k' : ℝ) :
    (kA ∈ ravnina (0, 1, -k) 0 ∧ kB ∈ ravnina (0, 1, -k) 0 ∧ ((1:ℝ) / 2, (0:ℝ), (0:ℝ)) ∈ ravnina (0, 1, -k) 0) ∧
    (k ≠ k' → ravnina (0, 1, -k) 0 ≠ ravnina (0, 1, -k') 0) := by
  refine ⟨⟨by norm_num [ravnina, sk, kA], by norm_num [ravnina, sk, kB], by norm_num [ravnina, sk]⟩, ?_⟩
  intro hk h
  have hm : ((0:ℝ), k, (1:ℝ)) ∈ ravnina (0, 1, -k) 0 := by norm_num [ravnina, sk]
  rw [h] at hm
  simp only [ravnina, sk, Set.mem_ofPred_eq] at hm
  exact hk (by linarith)
/-- Predpostavke trditve `kolinearne` se dajo izpolniti. -/
example := ((kolinearne 0 1).2) (by norm_num)

/-! ## Pravokotnost -/

/-- Druga mamljiva zamisel, Pogoste napake (druga): AF je pravokotna na AD, a ne na AB: z AB oklepa 45°,
zato ni pravokotna na tla; AE je pravokotna na AB in AD.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#af-ni-pravokotna
besedilo: »Ne: z robom $AB$ oklepa kot $45^\circ$, torej je nagnjena.« -/
theorem AF_ni_pravokotna :
    sk (kF - kA) (kD - kA) = 0 ∧ sk (kF - kA) (kB - kA) = 1 ∧
    arccos (sk (kF - kA) (kB - kA) / (√(sk (kF - kA) (kF - kA)) * √(sk (kB - kA) (kB - kA)))) * 180 / π
      = 45 ∧ sk (kE - kA) (kB - kA) = 0 ∧ sk (kE - kA) (kD - kA) = 0 := by
  refine ⟨by norm_num [sk, kF, kA, kD], by norm_num [sk, kF, kA, kB], ?_, by norm_num [sk, kE, kA, kB],
    by norm_num [sk, kE, kA, kD]⟩
  have e : sk (kF - kA) (kB - kA) / (√(sk (kF - kA) (kF - kA)) * √(sk (kB - kA) (kB - kA))) = √2 / 2 := by
    norm_num [sk, kF, kA, kB]
    field_simp
    rw [Real.sq_sqrt (by norm_num)]
  rw [e, ← cos_pi_div_four, arccos_cos (by linarith [pi_pos]) (by linarith [pi_pos])]
  field_simp; ring

/-- Razlaga (pravilo, premisli): smer d je pravokotna na AB in AD natanko tedaj, ko je navpična (d = l·AE):
dve pravokotnici določita smer; pri eni sami (AD) ostane več smeri, npr. navpična AE in nagnjena AF.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#dve-dolocita
besedilo: »Druga pravokotna premica v drugi smeri to vrtenje ustavi, zato ostane le ena lega.« -/
theorem dve_dolocita (d : V3) :
    (sk d (kB - kA) = 0 ∧ sk d (kD - kA) = 0 ↔ ∃ l : ℝ, d = l • (kE - kA)) ∧
    sk (kE - kA) (kD - kA) = 0 ∧ sk (kF - kA) (kD - kA) = 0 ∧ sk (kF - kA) (kB - kA) ≠ 0 := by
  obtain ⟨d1, d2, d3⟩ := d
  refine ⟨⟨fun ⟨h1, h2⟩ => ⟨d3, ?_⟩, ?_⟩, by norm_num [sk, kE, kA, kD], by norm_num [sk, kF, kA, kD],
    by norm_num [sk, kF, kA, kB]⟩
  · razvij
    refine ⟨by linarith, by linarith, by ring⟩
  · rintro ⟨l, h⟩
    razvij
    obtain ⟨h1, h2, h3⟩ := h
    subst h1 h2
    constructor <;> ring

/-- Razlaga (pravilo za tla): rob AE je pravokoten na vsako premico tal ABCD skozi prebodišče A (na vsako
smer X − A z X v tleh).
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#ae-na-tla
besedilo: »Rob $AE$ je pravokoten na $AB$ in na $AD$, zato je pravokoten na ravnino $ABCD$.« -/
theorem AE_na_tla (X : V3) (hX : X ∈ ravnina (0, 0, 1) 0) : sk (kE - kA) (X - kA) = 0 := by
  obtain ⟨x, y, z⟩ := X
  razvij
  linarith
/-- Predpostavke trditve `AE_na_tla` se dajo izpolniti. -/
example := AE_na_tla kB (by norm_num [ravnina, sk, kB])

/-- Razlaga (simulacija): nožišče točke G kocke z robom a > 0 na ravnini ABCD je C(a, a, 0), razdalja je a.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#g-na-abcd
besedilo: »Simulacija pokaže nožišče $C$ in razdaljo, enako robu kocke.« -/
theorem G_na_ABCD (a : ℝ) (ha : 0 < a) :
    nozisce (a, a, a) (0, 0, 1) 0 = (a, a, 0) ∧ razdalja (a, a, a) (0, 0, 1) 0 = a := by
  have h : nozisce (a, a, a) (0, 0, 1) 0 = (a, a, 0) := by simp [nozisce, sk]
  exact ⟨h, razdalja_eq h (by simp [sk]; ring) ha.le⟩
/-- Predpostavke trditve `G_na_ABCD` se dajo izpolniti. -/
example := G_na_ABCD 2 (by norm_num)

/-! ## Primer 2: telovadnica kot kvader -/

/-- Primer 2 (kvader z robovi a, b, c, a > 0, c > 0; tla z = 0, strop z = c, stena ABFE y = 0): (a) navpična vrv iz
V(p, q, c) je vzporedna z AE, AE je pravokoten na AB in AD, vrv prebada tla natanko v (p, q, 0) in je
pravokotna na vsako smer v tleh; (b) EF je vzporeden s tlemi; (c) AB leži v tleh; (d) strop in tla sta
vzporedna; (e) tla in stena se sekata v AB.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#primer2
besedilo: »Odgovor: vrv prebada tla pravokotno, $EF$ je vzporeden s tlemi, $AB$ leži v tleh, strop in tla sta vzporedna, tla in stena se sekata v $AB$.« -/
theorem primer2 (a b c p q : ℝ) (ha : 0 < a) (hc : 0 < c) :
    ((p, q, (0:ℝ)) - (p, q, c) = (-1 : ℝ) • (((0:ℝ), (0:ℝ), c) - (0, 0, 0)) ∧
      sk (((0:ℝ), (0:ℝ), c) - (0, 0, 0)) ((a, 0, 0) - (0, 0, 0)) = 0 ∧
      sk (((0:ℝ), (0:ℝ), c) - (0, 0, 0)) ((0, b, 0) - (0, 0, 0)) = 0 ∧
      (∀ X, X ∈ premica (p, q, c) (p, q, 0) ∧ X ∈ ravnina (0, 0, 1) 0 ↔ X = (p, q, 0)) ∧
      ∀ X ∈ ravnina (0, 0, 1) 0, ∀ Y ∈ ravnina (0, 0, 1) 0, sk ((p, q, 0) - (p, q, c)) (X - Y) = 0) ∧
    Disjoint (premica (0, 0, c) (a, 0, c)) (ravnina (0, 0, 1) 0) ∧
    premica (0, 0, 0) (a, 0, 0) ⊆ ravnina (0, 0, 1) 0 ∧
    Disjoint (ravnina (0, 0, 1) c) (ravnina (0, 0, 1) 0) ∧
    ravnina (0, 0, 1) 0 ∩ ravnina (0, 1, 0) 0 = premica (0, 0, 0) (a, 0, 0) := by
  have hc' : c ≠ 0 := hc.ne'
  have ha' : a ≠ 0 := ha.ne'
  refine ⟨⟨?_, by simp [sk], by simp [sk], fun X => ⟨?_, ?_⟩, ?_⟩, ?_, ?_, ?_, ?_⟩
  · simp
  · rintro ⟨⟨t, rfl⟩, hX⟩
    razvij
    have ht : t = 1 := by field_simp at hX ⊢; nlinarith
    subst ht
    refine ⟨by ring, by ring, by ring⟩
  · rintro rfl
    exact ⟨desno _ _, by simp [ravnina, sk]⟩
  · rintro ⟨x1, x2, x3⟩ hX ⟨y1, y2, y3⟩ hY
    razvij
    nlinarith
  · rw [Set.disjoint_left]
    rintro X ⟨t, rfl⟩ hX
    razvij
    exact hc' (by linarith)
  · exact lezi _ _ _ _ (by simp [ravnina, sk]) (by simp [ravnina, sk])
  · rw [Set.disjoint_left]
    intro X h1 h2
    razvij
    exact hc' (by linarith)
  · ext ⟨x, y, z⟩
    simp only [Set.mem_inter_iff]
    constructor
    · rintro ⟨h1, h2⟩
      refine ⟨x / a, ?_⟩
      razvij
      refine ⟨by field_simp; ring, by linarith, by linarith⟩
    · rintro ⟨t, ht⟩
      razvij
      obtain ⟨h1, h2, h3⟩ := ht
      constructor <;> linarith
/-- Predpostavke trditve `primer2` se dajo izpolniti. -/
example := primer2 30 18 7 5 6 (by norm_num) (by norm_num)

/-! ## Primer 3: razdalja oglišča od diagonalne ravnine -/

/-- Primer 3 (obrazec), kocka z robom a > 0 (A = (0, 0, 0), B = (a, 0, 0), D = (0, a, 0), ravnina ACGE: x − y = 0): diagonala
|BD| je e = a√2; nožišče točke B je središče S = (a/2, a/2, 0) kvadrata, razdalja d = |BS| = e/2.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#primer3-obrazec
besedilo: »Diagonala kvadrata (Pitagorov izrek): $e = a\sqrt{2}$. Razdalja je dolžina pravokotnice od oglišča do središča kvadrata, to je polovica diagonale: $d = \dfrac{e}{2}$.« -/
theorem primer3_obrazec (a : ℝ) (ha : 0 < a) :
    √(sk ((0, a, 0) - (a, 0, 0)) ((0, a, 0) - (a, 0, 0))) = a * √2 ∧
    nozisce (a, 0, 0) (1, -1, 0) 0 = (a / 2, a / 2, 0) ∧ ((a / 2, a / 2, 0) : V3) = (a, 0, 0) + (1 / 2 : ℝ) • ((0, a, 0) - (a, 0, 0)) ∧
    razdalja (a, 0, 0) (1, -1, 0) 0 = √(sk ((0, a, 0) - (a, 0, 0)) ((0, a, 0) - (a, 0, 0))) / 2 := by
  have e : √(sk ((0, a, 0) - (a, 0, 0)) ((0, a, 0) - (a, 0, 0))) = a * √2 := by
    rw [show sk ((0, a, 0) - (a, 0, 0)) ((0, a, 0) - (a, 0, 0)) = a ^ 2 * 2 by simp only [sk, Prod.mk_sub_mk]; ring,
      Real.sqrt_mul (by positivity), Real.sqrt_sq ha.le]
  have h : nozisce (a, 0, 0) (1, -1, 0) 0 = ((a / 2, a / 2, 0) : V3) := by
    simp only [nozisce, sk, Prod.smul_mk, Prod.mk_sub_mk, smul_eq_mul, Prod.mk.injEq]
    refine ⟨by ring, by ring, by ring⟩
  refine ⟨e, h, ?_, razdalja_eq h ?_ (by rw [e]; positivity)⟩
  · simp only [Prod.smul_mk, Prod.mk_sub_mk, Prod.mk_add_mk, smul_eq_mul, Prod.mk.injEq]
    refine ⟨by ring, by ring, by ring⟩
  · rw [e, div_pow, mul_pow, Real.sq_sqrt (by norm_num)]
    simp only [sk, Prod.mk_sub_mk]; ring
example := primer3_obrazec 2 (by norm_num)

/-- Primer 3, korak 4: pri robu 2 je diagonala |BD| kvadrata ABCD e = 2√2 ≈ 2,83 (napaka < 0,005).
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#primer3-diagonala
besedilo: »$$e = 2\sqrt{2} \approx 2{,}83\,\text{cm}$$« -/
theorem primer3_diagonala : √(sk ((0, 2, 0) - (2, 0, 0)) ((0, 2, 0) - (2, 0, 0))) = 2 * √2 ∧ |2 * √2 - 2.83| < 0.005 := by
  refine ⟨(primer3_obrazec 2 (by norm_num)).1, ?_⟩
  have s1 : (1.4142 : ℝ) < √2 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have s2 : √2 < (1.4143 : ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  rw [abs_lt]; constructor <;> linarith

/-- Primer 3, korak 5: razdalja oglišča B od ravnine ACGE je d = |BS| (S = (1, 1, 0)) = polovica diagonale |BD|.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#primer3-polovica
besedilo: »Razdalja $d = BS$ je polovica diagonale:« -/
theorem primer3_polovica : razdalja (2, 0, 0) (1, -1, 0) 0 = √(sk ((2, 0, 0) - (1, 1, 0)) ((2, 0, 0) - (1, 1, 0))) ∧
    razdalja (2, 0, 0) (1, -1, 0) 0 = √(sk ((0, 2, 0) - (2, 0, 0)) ((0, 2, 0) - (2, 0, 0))) / 2 := by
  obtain ⟨-, h, -, h4⟩ := primer3_obrazec 2 (by norm_num)
  exact ⟨by rw [razdalja, h]; norm_num, h4⟩

/-- Primer 3, korak 5: razdalja oglišča B od ravnine ACGE pri robu 2 je d = √2 ≈ 1,41 (napaka < 0,005).
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#primer3-razdalja
besedilo: »$$d = \sqrt{2} \approx 1{,}41\,\text{cm}$$« -/
theorem primer3_razdalja : razdalja (2, 0, 0) (1, -1, 0) 0 = √2 ∧ |√2 - 1.41| < 0.005 := by
  refine ⟨by rw [(primer3_obrazec 2 (by norm_num)).2.2.2, primer3_diagonala.1]; ring, ?_⟩
  have s1 : (1.4142 : ℝ) < √2 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have s2 : √2 < (1.4143 : ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  rw [abs_lt]; constructor <;> linarith

/-- Primer 3 (kocka z robom 2: A(0,0,0), B(2,0,0), C(2,2,0), D(0,2,0), E(0,0,2), G(2,2,2); ravnina ACGE:
x − y = 0; S(1, 1, 0)): (1) diagonali se sekata v S (razpolovišče obeh) in BS ⊥ AC; (2) navpična premica
skozi S leži v ACGE in je pravokotna na BS; (3) S je nožišče točke B; (4) e = |BD| = √8 = 2√2 ≈ 2,83;
(5) d = |BS| = √2 = e/2 ≈ 1,41.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#primer3
besedilo: »Odgovor: oglišče $B$ je od ravnine prereza oddaljeno približno $1{,}41\,\text{cm}$.« -/
theorem primer3 :
    ((1:ℝ), (1:ℝ), (0:ℝ)) = (0, 0, 0) + (1 / 2 : ℝ) • (((2:ℝ), (2:ℝ), (0:ℝ)) - (0, 0, 0)) ∧
    ((1:ℝ), (1:ℝ), (0:ℝ)) = (2, 0, 0) + (1 / 2 : ℝ) • (((0:ℝ), (2:ℝ), (0:ℝ)) - (2, 0, 0)) ∧
    sk ((1, 1, 0) - (2, 0, 0)) ((2, 2, 0) - (0, 0, 0)) = 0 ∧
    premica (1, 1, 0) (1, 1, 2) ⊆ ravnina (1, -1, 0) 0 ∧ sk ((1, 1, 0) - (2, 0, 0)) ((1, 1, 2) - (1, 1, 0)) = 0 ∧
    (((0:ℝ), (0:ℝ), (0:ℝ)) ∈ ravnina (1, -1, 0) 0 ∧ ((2:ℝ), (2:ℝ), (0:ℝ)) ∈ ravnina (1, -1, 0) 0 ∧
      ((2:ℝ), (2:ℝ), (2:ℝ)) ∈ ravnina (1, -1, 0) 0 ∧ ((0:ℝ), (0:ℝ), (2:ℝ)) ∈ ravnina (1, -1, 0) 0) ∧
    nozisce (2, 0, 0) (1, -1, 0) 0 = (1, 1, 0) ∧
    √(sk ((0, 2, 0) - (2, 0, 0)) ((0, 2, 0) - (2, 0, 0))) = √8 ∧ √(8:ℝ) = 2 * √2 ∧
    |2 * √2 - 2.83| < 0.005 ∧
    razdalja (2, 0, 0) (1, -1, 0) 0 = √2 ∧ √2 = 2 * √2 / 2 ∧ |√2 - 1.41| < 0.005 := by
  have s1 : (1.41421356 : ℝ) < √2 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have s2 : √2 < (1.41421357 : ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have hn : nozisce (2, 0, 0) (1, -1, 0) 0 = ((1:ℝ), (1:ℝ), (0:ℝ)) := by
    norm_num [nozisce, sk, Prod.ext_iff]
  refine ⟨by norm_num [Prod.ext_iff], by norm_num [Prod.ext_iff], by norm_num [sk],
    lezi _ _ _ _ (by norm_num [ravnina, sk]) (by norm_num [ravnina, sk]), by norm_num [sk],
    ⟨by norm_num [ravnina, sk], by norm_num [ravnina, sk], by norm_num [ravnina, sk],
      by norm_num [ravnina, sk]⟩, hn, by norm_num [sk], ?_, ?_, ?_, by ring, ?_⟩
  · rw [show (8:ℝ) = 2 ^ 2 * 2 by norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  · rw [abs_lt]; constructor <;> linarith
  · rw [razdalja, hn]
    norm_num [sk]
  · rw [abs_lt]; constructor <;> linarith

/-! ## Primer 4, Korak za korakom, Preveri se (2) -/

/-- Primer 4, korak 1 (tla z = 0, C = (30, 18, 0), G = (30, 18, 7), A = (0, 0, 0), E = (0, 0, 7)): GC je vzporeden z AE in
pravokoten na vse smeri tal, nožišče je C, razdalja G do tal je |GC| = |AE| = 7.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#primer4-tla
besedilo: »Rob $GC$ je navpičen, zato je pravokoten na tla. Nožišče je $C$, razdalja do tal je $GC = AE = 7\,\text{m}$.« -/
theorem primer4_tla : ((30, 18, 7) : V3) - (30, 18, 0) = (0, 0, 7) - (0, 0, 0) ∧
    (∀ X ∈ ravnina (0, 0, 1) 0, ∀ Y ∈ ravnina (0, 0, 1) 0, sk ((30, 18, 7) - (30, 18, 0)) (X - Y) = 0) ∧
    nozisce (30, 18, 7) (0, 0, 1) 0 = (30, 18, 0) ∧
    razdalja (30, 18, 7) (0, 0, 1) 0 = √(sk ((30, 18, 7) - (30, 18, 0)) ((30, 18, 7) - (30, 18, 0))) ∧
    √(sk ((30, 18, 7) - (30, 18, 0)) ((30, 18, 7) - (30, 18, 0))) = √(sk ((0, 0, 7) - (0, 0, 0)) ((0, 0, 7) - (0, 0, 0))) ∧
    razdalja (30, 18, 7) (0, 0, 1) 0 = 7 := by
  have h : nozisce (30, 18, 7) (0, 0, 1) 0 = ((30, 18, 0) : V3) := by norm_num [nozisce, sk, Prod.ext_iff]
  refine ⟨by norm_num [Prod.ext_iff], ?_, h, by rw [razdalja, h], by norm_num [sk],
    razdalja_eq h (by norm_num [sk]) (by norm_num)⟩
  rintro ⟨x1, x2, x3⟩ hX ⟨y1, y2, y3⟩ hY
  razvij
  linarith
example := (primer4_tla.2.1) kB (by norm_num [ravnina, sk, kB]) kC (by norm_num [ravnina, sk, kC])

/-- Primer 4 (A(0,0,0), B(30,0,0), C(30,18,0), F(30,0,7), G(30,18,7)): nožišče G na tleh je C, razdalja
GC = AE = 7 m; nožišče na steni ABFE (y = 0) je F, razdalja GF = BC = 18 m; GF je vzporeden z BC, ta pa
pravokoten na AB in BF.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#primer4
besedilo: »Rob $GF$: vzporeden je z $BC$, ki je pravokoten na $AB$ in na $BF$. Nožišče je $F$, razdalja je $GF = BC = 18\,\text{m}$.« -/
theorem primer4 :
    nozisce (30, 18, 7) (0, 0, 1) 0 = (30, 18, 0) ∧ razdalja (30, 18, 7) (0, 0, 1) 0 = 7 ∧
    nozisce (30, 18, 7) (0, 1, 0) 0 = (30, 0, 7) ∧ razdalja (30, 18, 7) (0, 1, 0) 0 = 18 ∧
    ((30:ℝ), (0:ℝ), (7:ℝ)) - (30, 18, 7) = (-1 : ℝ) • (((30:ℝ), (18:ℝ), (0:ℝ)) - (30, 0, 0)) ∧
    sk ((30, 18, 0) - (30, 0, 0)) ((30, 0, 0) - (0, 0, 0)) = 0 ∧
    sk ((30, 18, 0) - (30, 0, 0)) ((30, 0, 7) - (30, 0, 0)) = 0 := by
  have h1 : nozisce (30, 18, 7) (0, 0, 1) 0 = ((30:ℝ), (18:ℝ), (0:ℝ)) := by
    norm_num [nozisce, sk, Prod.ext_iff]
  have h2 : nozisce (30, 18, 7) (0, 1, 0) 0 = ((30:ℝ), (0:ℝ), (7:ℝ)) := by
    norm_num [nozisce, sk, Prod.ext_iff]
  exact ⟨h1, razdalja_eq h1 (by norm_num [sk]) (by norm_num), h2,
    razdalja_eq h2 (by norm_num [sk]) (by norm_num), by norm_num [Prod.ext_iff], by norm_num [sk],
    by norm_num [sk]⟩

/-- Pravokotnica na ravnino n·X = c: če je T − T' = k·n in je T' v ravnini, je T' nožišče, TT' pravokotna na vse smeri ravnine
in razdalja |TT'|.
pomozno – orodje (razdalja z robom kvadra) -/
theorem rob_razdalja {T T' n : V3} {c k d : ℝ} (hn : n ≠ 0) (h : T - T' = k • n) (hT : T' ∈ ravnina n c)
    (hd : sk (T - T') (T - T') = d ^ 2) (hd0 : 0 ≤ d) :
    (∀ X ∈ ravnina n c, ∀ Y ∈ ravnina n c, sk (T - T') (X - Y) = 0) ∧ nozisce T n c = T' ∧ razdalja T n c = d := by
  simp only [ravnina, Set.mem_ofPred_eq] at hT
  have hp := sk_pos n hn
  have e : nozisce T n c = T' := by
    have e1 : sk n T = c + k * sk n n := by
      have := (sk_pravila n T T' 1).1
      rw [h, (sk_pravila n n 0 k).2.2.1, hT] at this; linarith
    rw [nozisce, e1, add_sub_cancel_left, mul_div_cancel_right₀ _ hp.ne', ← h]; abel
  refine ⟨fun X hX Y hY => ?_, e, razdalja_eq e hd hd0⟩
  simp only [ravnina, Set.mem_ofPred_eq] at hX hY
  rw [h, (sk_pravila n _ 0 k).2.1, (sk_pravila n X Y 1).1, hX, hY]; ring

/-- Korak za korakom 1 (kvader 4 × 3 × 2, A = (0, 0, 0), D = (0, 3, 0), H = (0, 3, 2)): rob HD je pravokoten na tla z = 0,
razdalja H do tal je |HD| = 2.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#korak1
besedilo: »Ravnina $ABCD$: iz $H$ gre navzdol rob $HD$, pravokoten na tla. Razdalja je $HD = 2\,\text{cm}$.« -/
theorem korak1 : (∀ X ∈ ravnina (0, 0, 1) 0, ∀ Y ∈ ravnina (0, 0, 1) 0, sk ((0, 3, 2) - (0, 3, 0)) (X - Y) = 0) ∧
    nozisce (0, 3, 2) (0, 0, 1) 0 = (0, 3, 0) ∧ razdalja (0, 3, 2) (0, 0, 1) 0 = 2 :=
  rob_razdalja (k := 2) (by simp [Prod.ext_iff]) (by norm_num [Prod.ext_iff]) (by norm_num [ravnina, sk])
    (by norm_num [sk]) (by norm_num)
example := (korak1.1) kB (by norm_num [ravnina, sk, kB]) kC (by norm_num [ravnina, sk, kC])

/-- Korak za korakom 2: rob HG (G = (4, 3, 2)) je vzporeden z AB (G − H = B − A, različni premici brez skupne točke v isti
ravnini) in pravokoten na desno steno x = 4; razdalja je |HG| = 4.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#korak2
besedilo: »Ravnina $BCGF$ (desna stena): iz $H$ gre proti njej rob $HG$, vzporeden z $AB$. Razdalja je $HG = 4\,\text{cm}$.« -/
theorem korak2 : vzporedni (premica (0, 3, 2) (4, 3, 2)) (premica (0, 0, 0) (4, 0, 0)) ∧
    (∀ X ∈ ravnina (1, 0, 0) 4, ∀ Y ∈ ravnina (1, 0, 0) 4, sk ((0, 3, 2) - (4, 3, 2)) (X - Y) = 0) ∧
    nozisce (0, 3, 2) (1, 0, 0) 4 = (4, 3, 2) ∧ razdalja (0, 3, 2) (1, 0, 0) 4 = 4 := by
  refine ⟨vzporedni_iz (n := (0, 2, -3)) (c := 0) (by simp [Prod.ext_iff]) (by norm_num [ravnina, sk])
    (by norm_num [ravnina, sk]) (by norm_num [ravnina, sk]) (by norm_num [ravnina, sk]) ?_,
    rob_razdalja (k := -4) (by simp [Prod.ext_iff]) (by norm_num [Prod.ext_iff]) (by norm_num [ravnina, sk])
    (by norm_num [sk]) (by norm_num)⟩
  rw [Set.disjoint_left]
  rintro X ⟨t, rfl⟩ ⟨s, hs⟩
  razvij
  linarith [hs.2.1]
example := (korak2.2.1) (4, 0, 0) (by norm_num [ravnina, sk]) (4, 1, 0) (by norm_num [ravnina, sk])

/-- Korak za korakom 3: rob HE (E = (0, 0, 2)) je vzporeden z BC (B = (4, 0, 0), C = (4, 3, 0)) in pravokoten na sprednjo steno
y = 0; razdalja je |HE| = 3.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#korak3
besedilo: »Ravnina $ABFE$ (sprednja stena): iz $H$ gre proti njej rob $HE$, vzporeden z $BC$. Razdalja je $HE = 3\,\text{cm}$.« -/
theorem korak3 : vzporedni (premica (0, 3, 2) (0, 0, 2)) (premica (4, 0, 0) (4, 3, 0)) ∧
    (∀ X ∈ ravnina (0, 1, 0) 0, ∀ Y ∈ ravnina (0, 1, 0) 0, sk ((0, 3, 2) - (0, 0, 2)) (X - Y) = 0) ∧
    nozisce (0, 3, 2) (0, 1, 0) 0 = (0, 0, 2) ∧ razdalja (0, 3, 2) (0, 1, 0) 0 = 3 := by
  refine ⟨vzporedni_iz (n := (1, 0, 2)) (c := 4) (by simp [Prod.ext_iff]) (by norm_num [ravnina, sk])
    (by norm_num [ravnina, sk]) (by norm_num [ravnina, sk]) (by norm_num [ravnina, sk]) ?_,
    rob_razdalja (k := 3) (by simp [Prod.ext_iff]) (by norm_num [Prod.ext_iff]) (by norm_num [ravnina, sk])
    (by norm_num [sk]) (by norm_num)⟩
  rw [Set.disjoint_left]
  rintro X ⟨t, rfl⟩ ⟨s, hs⟩
  razvij
  linarith [hs.1]
example := (korak3.2.1) kB (by norm_num [ravnina, sk, kB]) kF (by norm_num [ravnina, sk, kF])

/-- Korak za korakom (kvader 4 × 3 × 2, H(0, 3, 2)): razdalja do ABCD (z = 0) je 2 (nožišče D), do BCGF
(x = 4) je 4 (nožišče G), do ABFE (y = 0) je 3 (nožišče E); ADHE (x = 0), DCGH (y = 3) in EFGH (z = 2)
vsebujejo H, razdalja je 0.
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#korak-za-korakom
besedilo: »Ravnine $ADHE$, $DCGH$ in $EFGH$ vsebujejo točko $H$, zato je razdalja do njih $0\,\text{cm}$.« -/
theorem korak_za_korakom :
    nozisce (0, 3, 2) (0, 0, 1) 0 = (0, 3, 0) ∧ razdalja (0, 3, 2) (0, 0, 1) 0 = 2 ∧
    nozisce (0, 3, 2) (1, 0, 0) 4 = (4, 3, 2) ∧ razdalja (0, 3, 2) (1, 0, 0) 4 = 4 ∧
    nozisce (0, 3, 2) (0, 1, 0) 0 = (0, 0, 2) ∧ razdalja (0, 3, 2) (0, 1, 0) 0 = 3 ∧
    razdalja (0, 3, 2) (1, 0, 0) 0 = 0 ∧ razdalja (0, 3, 2) (0, 1, 0) 3 = 0 ∧
    razdalja (0, 3, 2) (0, 0, 1) 2 = 0 := by
  have h1 : nozisce (0, 3, 2) (0, 0, 1) 0 = ((0:ℝ), (3:ℝ), (0:ℝ)) := by
    norm_num [nozisce, sk, Prod.ext_iff]
  have h2 : nozisce (0, 3, 2) (1, 0, 0) 4 = ((4:ℝ), (3:ℝ), (2:ℝ)) := by
    norm_num [nozisce, sk, Prod.ext_iff]
  have h3 : nozisce (0, 3, 2) (0, 1, 0) 0 = ((0:ℝ), (0:ℝ), (2:ℝ)) := by
    norm_num [nozisce, sk, Prod.ext_iff]
  have h4 : nozisce (0, 3, 2) (1, 0, 0) 0 = ((0:ℝ), (3:ℝ), (2:ℝ)) := by
    norm_num [nozisce, sk, Prod.ext_iff]
  have h5 : nozisce (0, 3, 2) (0, 1, 0) 3 = ((0:ℝ), (3:ℝ), (2:ℝ)) := by
    norm_num [nozisce, sk, Prod.ext_iff]
  have h6 : nozisce (0, 3, 2) (0, 0, 1) 2 = ((0:ℝ), (3:ℝ), (2:ℝ)) := by
    norm_num [nozisce, sk, Prod.ext_iff]
  exact ⟨h1, razdalja_eq h1 (by norm_num [sk]) (by norm_num), h2,
    razdalja_eq h2 (by norm_num [sk]) (by norm_num), h3, razdalja_eq h3 (by norm_num [sk]) (by norm_num),
    razdalja_eq h4 (by norm_num [sk]) le_rfl, razdalja_eq h5 (by norm_num [sk]) le_rfl,
    razdalja_eq h6 (by norm_num [sk]) le_rfl⟩

/-- Preveri se (2): kocka z robom 5, H(0, 5, 5), ravnina BCGF (x = 5): nožišče je G(5, 5, 5), razdalja 5;
napačni: |HC| = √50 ≈ 7,07 (poševna daljica, daljša), 5/2 = 2,5 ≠ 5 (to je razdalja središča kocke
(2,5; 2,5; 2,5) od BCGF).
trditev: MAT-OS-9/tocke-premice-in-ravnine-v-prostoru#preveri2
besedilo: »Rob $HG$ je pravokoten na ploskev $BCGF$, nožišče je $G$. Razdalja je enaka robu, $5\,\text{cm}$.« -/
theorem preveri2 :
    nozisce (0, 5, 5) (1, 0, 0) 5 = (5, 5, 5) ∧ razdalja (0, 5, 5) (1, 0, 0) 5 = 5 ∧
    sk ((0, 5, 5) - (5, 5, 0)) ((0, 5, 5) - (5, 5, 0)) = 50 ∧ |√(50:ℝ) - 7.07| < 0.005 ∧
    (5:ℝ) < √50 ∧ (5:ℝ) / 2 = 2.5 ∧ razdalja (2.5, 2.5, 2.5) (1, 0, 0) 5 = 2.5 := by
  have h1 : nozisce (0, 5, 5) (1, 0, 0) 5 = ((5:ℝ), (5:ℝ), (5:ℝ)) := by
    norm_num [nozisce, sk, Prod.ext_iff]
  have a1 : (7.065 : ℝ) < √50 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have a2 : √50 < (7.075 : ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have h2 : nozisce (2.5, 2.5, 2.5) (1, 0, 0) 5 = ((5:ℝ), (2.5:ℝ), (2.5:ℝ)) := by
    norm_num [nozisce, sk, Prod.ext_iff]
  refine ⟨h1, razdalja_eq h1 (by norm_num [sk]) (by norm_num), by norm_num [sk], ?_, by linarith,
    by norm_num, razdalja_eq h2 (by norm_num [sk]) (by norm_num)⟩
  rw [abs_lt]; constructor <;> linarith

end Evklid.Lekcije.MAT_OS_9.TockePremiceInRavnineVProstoru
