/-
vir: content/lessons/MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb.md
sha256: 9c30dbf8b237a8c355311187878f58c42ada6edb9d4a73ef9b5415aa0a6b12f3
Model: neznanke in koeficienti so realna števila (števila košev in pladnjev so števila elementov seznama), enote (ure)
so izpuščene. »Vrstica 0 = c« je enačba 0x + 0y + 0z = c. `stopnicasti` je sistem po eliminaciji: x nastopa v prvi
enačbi (a₁ ≠ 0), druga ima le y in z in ni protislovna, tretja je 0 = c; pravilo »0 = 0 brez vrstice 0 = c ⇒
neskončno rešitev« je dokazano za to obliko, da koraki do nje rešitev ne spremenijo, povedo `zamenjaj`, `pomnozi` in
`odstej_veckratnik`. Polravnina (`odprta`, `zaprta`) so točke, do katerih pridemo z roba (premica skozi p₀, pravokotna
na n) v smeri n; polna črta pomeni, da točke roba so rešitve, črtkana, da niso. Trikotnik in štirikotnik sta konveksni
ovojnici oglišč. Simulacija »B od« je dokazana za B = [b, ∞).
Ni v Leanu: risbe in simulacija; geometrijska razlaga z ravninami v prostoru (Ustno 2, Bolj natančno; dokazani so le
primeri: ena rešitev, nobena, enoparametrična družina, tri sovpadajoče ravnine z dvema parametroma) in »če sta taki
vrstici dve, sta parametra dva«; splošni potek eliminacije (vsak sistem lahko pripeljemo do trikotne oziroma
stopničaste oblike) in postopki v korakih (Razlaga 2, Ponovitev, Ustno 1, razvrščanje v Preveri se 2); nasveti
(»najraje koeficient 1«, »uporabi novo drugo enačbo«, »vedno uporabi testno točko«); analogiji (stopnice, sita);
besedila nalog z začetnimi sistemi, vprašanja, ponujeni odgovori in razlagi, zakaj ponujeni sistemi niso v trikotni obliki
(Preveri se 1); točkovanje maturitetnih nalog.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.GaussovaMetodaInSistemiLinearnihNeenacb

/-! ## Razlaga 1: tekma -/

/-- Pomožno: vrsta zadetega koša. -/
inductive Kos | trojka | dvojka | prosti
  deriving DecidableEq

/-- Pomožno: točke, ki jih prinese koš. -/
def tocke : Kos → ℕ
  | .trojka => 3
  | .dvojka => 2
  | .prosti => 1

/-- Razlaga 1: za seznam zadetih košev (x trojk, y košev za dve točki, z prostih metov) podatki 30 košev,
58 točk in dvakrat toliko dvojk kot prostih metov pomenijo natanko sistem (1), (2), (3).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#r1-model
besedilo: »$$\begin{cases} x + y + z = 30 & (1)\\ 3x + 2y + z = 58 & (2)\\ y - 2z = 0 & (3) \end{cases}$$« -/
theorem r1_model (L : List Kos) (x y z : ℤ) (hx : x = L.count .trojka) (hy : y = L.count .dvojka)
    (hz : z = L.count .prosti) :
    (L.length = 30 ∧ (L.map tocke).sum = 58 ∧ L.count .dvojka = 2 * L.count .prosti) ↔
      (x + y + z = 30 ∧ 3 * x + 2 * y + z = 58 ∧ y - 2 * z = 0) := by
  have h1 : L.length = L.count .trojka + L.count .dvojka + L.count .prosti := by
    clear hx hy hz
    induction L with
    | nil => rfl
    | cons a L ih => cases a <;> simp at ih ⊢ <;> omega
  have h2 : (L.map tocke).sum = 3 * L.count .trojka + 2 * L.count .dvojka + L.count .prosti := by
    clear hx hy hz h1
    induction L with
    | nil => rfl
    | cons a L ih => cases a <;> simp [tocke] at ih ⊢ <;> omega
  rw [h1, h2, hx, hy, hz]; omega

/-- Predpostavke `r1_model` se dajo izpolniti (podatki naloge: 6 trojk, 16 dvojk in 8 prostih metov). -/
example := r1_model (List.replicate 6 .trojka ++ List.replicate 16 .dvojka ++ List.replicate 8 .prosti) 6 16 8
  (by decide) (by decide) (by decide)

/-- Razlaga 1: (2) − 3·(1) da −y − 2z = −32, po množenju z −1 y + 2z = 32; (3) − nova (2) da −4z = −32.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#r1-koraki
besedilo: »Dobimo $-y - 2z = -32$, po množenju z $-1$ pa $y + 2z = 32$.« -/
theorem r1_koraki (x y z : ℝ) (h1 : x + y + z = 30) (h2 : 3 * x + 2 * y + z = 58) (h3 : y - 2 * z = 0) :
    -y - 2 * z = -32 ∧ y + 2 * z = 32 ∧ -4 * z = -32 :=
  ⟨by linarith, by linarith, by linarith⟩

/-- Predpostavke `r1_koraki` se dajo izpolniti (6, 16, 8). -/
example := r1_koraki 6 16 8 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 1: enačba (3) y − 2z = 0 nima x; (3) − nova (2): (y − 2z) − (y + 2z) = −4z in 0 − 32 = −32, sistem
(nova 2), (3) pa je enakovreden trikotnemu (nova 2), −4z = −32.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#r1-tretja
besedilo: »Enačba (3) $x$ že nima. Odstranimo še $y$: od (3) odštejemo novo (2). Dobimo $-4z = -32$.« -/
theorem r1_tretja (x y z : ℝ) : y - 2 * z = 0 * x + y - 2 * z ∧ (y - 2 * z) - (y + 2 * z) = -4 * z ∧
    (0:ℝ) - 32 = -32 ∧
    ((y + 2 * z = 32 ∧ y - 2 * z = 0) ↔ (y + 2 * z = 32 ∧ -4 * z = -32)) := by
  refine ⟨by ring, by ring, by norm_num, ?_⟩
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Razlaga 1: vstavljanje nazaj z = 8, y = 32 − 2·8 = 16, x = 30 − 16 − 8 = 6; preizkus 6 + 16 + 8 = 30,
3·6 + 2·16 + 8 = 58, 16 − 2·8 = 0.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#r1-nazaj
besedilo: »Preizkus v prvotnih enačbah: $6 + 16 + 8 = 30$, $3 \cdot 6 + 2 \cdot 16 + 8 = 58$, $16 - 2 \cdot 8 = 0$.« -/
theorem r1_nazaj : (32:ℝ) - 2 * 8 = 16 ∧ (30:ℝ) - 16 - 8 = 6 ∧ (6:ℝ) + 16 + 8 = 30 ∧
    (3:ℝ) * 6 + 2 * 16 + 8 = 58 ∧ (16:ℝ) - 2 * 8 = 0 := by norm_num

/-- Razlaga 1, RACUN: sistem tekme ima natanko rešitev (6, 16, 8) – 6 trojk.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#r1-sistem
besedilo: »Ekipa je zadela $6$ trojk.« -/
theorem r1_sistem (x y z : ℝ) :
    (x + y + z = 30 ∧ 3 * x + 2 * y + z = 58 ∧ y - 2 * z = 0) ↔ (x = 6 ∧ y = 16 ∧ z = 8) := by
  constructor
  · rintro ⟨h1, h2, h3⟩; refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-- Razlaga 1 (trikotna oblika): sistem iz sheme x + y + z = 30, y + 2z = 32, −4z = −32 ima isto rešitev.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#r1-trikotna
besedilo: »$z = 8$, nato $y = 32 - 2 \cdot 8 = 16$, nato $x = 30 - 16 - 8 = 6$« -/
theorem r1_trikotna (x y z : ℝ) :
    (x + y + z = 30 ∧ y + 2 * z = 32 ∧ -4 * z = -32) ↔ (x = 6 ∧ y = 16 ∧ z = 8) := by
  constructor
  · rintro ⟨h1, h2, h3⟩; refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-! ## Razlaga 2: ekvivalentne preoblike -/

/-- Razlaga 2 (zamenjava vrstnega reda): vrstni red enačb ne spremeni rešitev.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#zamenjaj
besedilo: »Dovoljeni koraki so: zamenjava vrstnega reda enačb« -/
theorem zamenjaj (P Q : Prop) : (P ∧ Q) ↔ (Q ∧ P) := and_comm

/-- Razlaga 2 (množenje s številom l ≠ 0): enačba ax + by + cz = d je enakovredna
(la)x + (lb)y + (lc)z = ld.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#pomnozi
besedilo: »množenje cele enačbe s številom, različnim od $0$« -/
theorem pomnozi (a b c d l x y z : ℝ) (hl : l ≠ 0) :
    a * x + b * y + c * z = d ↔ (l * a) * x + (l * b) * y + (l * c) * z = l * d := by
  constructor
  · intro h; linear_combination l * h
  · intro h
    have : l * (a * x + b * y + c * z - d) = 0 := by linear_combination h
    rcases mul_eq_zero.mp this with h0 | h0
    · exact absurd h0 hl
    · linarith

/-- Predpostavka `pomnozi` se da izpolniti (l = −1). -/
example := pomnozi 0 (-1) (-2) (-32) (-1) 6 16 8 (by norm_num)

/-- Razlaga 2 in Bolj natančno (prištevanje večkratnika): sistem (1), (2) ima iste rešitve kot (1),
(2) − k·(1); nazaj dobimo staro (2) = nova (2) + k·(1).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#odstej-veckratnik
besedilo: »Stari in novi sistem imata zato isto množico rešitev.« -/
theorem odstej_veckratnik (a₁ b₁ c₁ d₁ a₂ b₂ c₂ d₂ k x y z : ℝ) :
    (a₁ * x + b₁ * y + c₁ * z = d₁ ∧ a₂ * x + b₂ * y + c₂ * z = d₂) ↔
      (a₁ * x + b₁ * y + c₁ * z = d₁ ∧
        (a₂ - k * a₁) * x + (b₂ - k * b₁) * y + (c₂ - k * c₁) * z = d₂ - k * d₁) := by
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨h1, by linear_combination h2 - k * h1⟩
  · rintro ⟨h1, h2⟩; exact ⟨h1, by linear_combination h2 + k * h1⟩

/-- Razlaga 2, Premisli in Povzetek: vrstica 0 = c s c ≠ 0 nima rešitve (nobena trojka je ne izpolni).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#vrstica-protislovje
besedilo: »Če med eliminacijo dobimo vrstico $0 = c$ s $c \ne 0$, sistem nima rešitve, ker te enakosti ne izpolni nobena trojka.« -/
theorem vrstica_protislovje (c : ℝ) (hc : c ≠ 0) : ∀ x y z : ℝ, ¬ (0 * x + 0 * y + 0 * z = c) := by
  intro x y z h
  exact hc (by linarith)

/-- Predpostavka `vrstica_protislovje` se da izpolniti (c = 7). -/
example := vrstica_protislovje 7 (by norm_num)

/-- Pogoste napake 3 in Povzetek: vrstica 0 = 0 velja za vsako trojko (ne pove, da je rešitev 0).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#vrstica-nic
besedilo: »Ta vrstica vedno velja, torej ne določa ničesar.« -/
theorem vrstica_nic (x y z : ℝ) : 0 * x + 0 * y + 0 * z = (0:ℝ) := by ring

/-- Formula, Pogoste napake 3, Povzetek: vrstica 0 = 0 da neskončno rešitev le, če ni vrstice 0 = c s c ≠ 0;
sistem z vrsticama 0 = 0 in 0 = 5 nima nobene rešitve.
pomozno – lekcija trdi splošno za vrstico 0 = c s c ≠ 0; izrek le za vrstici 0 = 0 in 0 = 5, ki ju lekcija ne navede -/
theorem nic_in_protislovje (x y z : ℝ) :
    ¬ (0 * x + 0 * y + 0 * z = (0:ℝ) ∧ 0 * x + 0 * y + 0 * z = (5:ℝ)) := by
  rintro ⟨-, h⟩; norm_num at h

/-- Razlaga 2, Premisli: nobena trojka ne naredi 0 enako 7; če kombinacija tretje enačbe s prvima dvema da
0 = 7, tudi prvotni sistem nima rešitve. Vzporedni premici: x + y = 3, 2x + 2y = 8 da 0 = 2.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#premisli-protislovje
besedilo: »Sistem nima rešitve. Nobena trojka $(x, y, z)$ ne naredi $0$ enako $7$, ekvivalentne preoblike pa rešitev ne izgubljajo. Isto si videl pri dveh vzporednih premicah ($0 = 2$).« -/
theorem premisli_protislovje (a₁ b₁ c₁ d₁ a₂ b₂ c₂ d₂ a₃ b₃ c₃ d₃ k l : ℝ) (ha : a₃ + k * a₁ + l * a₂ = 0)
    (hb : b₃ + k * b₁ + l * b₂ = 0) (hc : c₃ + k * c₁ + l * c₂ = 0) (hd : d₃ + k * d₁ + l * d₂ = 7) :
    (∀ x y z : ℝ, ¬ (0 * x + 0 * y + 0 * z = (7:ℝ))) ∧
    (∀ x y z : ℝ, ¬ (a₁ * x + b₁ * y + c₁ * z = d₁ ∧ a₂ * x + b₂ * y + c₂ * z = d₂ ∧
      a₃ * x + b₃ * y + c₃ * z = d₃)) ∧
    ((∀ x y : ℝ, -2 * (x + y) + (2 * x + 2 * y) = 0) ∧ (-2:ℝ) * 3 + 8 = 2 ∧
      ∀ x y : ℝ, ¬ (x + y = 3 ∧ 2 * x + 2 * y = 8)) := by
  refine ⟨vrstica_protislovje 7 (by norm_num), ?_, fun x y => by ring, by norm_num, ?_⟩
  · rintro x y z ⟨h1, h2, h3⟩
    have : (0:ℝ) = 7 := by linear_combination hd + h3 + k * h1 + l * h2 - x * ha - y * hb - z * hc
    norm_num at this
  · rintro x y ⟨h1, h2⟩; linarith

/-- Predpostavke `premisli_protislovje` se dajo izpolniti (x + y + z = 3, x + 2y + 3z = 5, 2x + 3y + 4z = 15). -/
example := premisli_protislovje 1 1 1 3 1 2 3 5 2 3 4 15 (-1) (-1) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Pomožno: rešitve sistema v stopničasti obliki a₁x + b₁y + c₁z = d₁, b₂y + c₂z = d₂, 0 = c. -/
def stopnicasti (a₁ b₁ c₁ d₁ b₂ c₂ d₂ c : ℝ) : Set (ℝ × ℝ × ℝ) :=
  {p | a₁ * p.1 + b₁ * p.2.1 + c₁ * p.2.2 = d₁ ∧ b₂ * p.2.1 + c₂ * p.2.2 = d₂ ∧
    0 * p.1 + 0 * p.2.1 + 0 * p.2.2 = c}

/-- Povzetek: vrstica 0 = c s c ≠ 0 – sistem nima rešitve, kakršni koli sta že drugi enačbi.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#povzetek-protislovje
besedilo: »Vrstica $0 = c$ ($c \neq 0$): sistem **nima rešitve**.« -/
theorem povzetek_protislovje (a₁ b₁ c₁ d₁ a₂ b₂ c₂ d₂ c : ℝ) (hc : c ≠ 0) :
    {p : ℝ × ℝ × ℝ | a₁ * p.1 + b₁ * p.2.1 + c₁ * p.2.2 = d₁ ∧ a₂ * p.1 + b₂ * p.2.1 + c₂ * p.2.2 = d₂ ∧
      0 * p.1 + 0 * p.2.1 + 0 * p.2.2 = c} = ∅ :=
  Set.eq_empty_of_forall_notMem fun _ hp => vrstica_protislovje c hc _ _ _ hp.2.2

/-- Predpostavka `povzetek_protislovje` se da izpolniti (c = 1). -/
example := povzetek_protislovje 1 1 1 3 0 1 2 2 1 (by norm_num)

/-- Povzetek: vrstica 0 = 0 in nobene vrstice 0 = c, c ≠ 0 (druga vrstica ima še neznanko): neskončno rešitev;
rešitve opiše en parameter t, ki je ena od neznank (z ali y).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#povzetek-parameter
besedilo: »Vrstica $0 = 0$ (in ni nobene vrstice $0 = c$ s $c \neq 0$): **neskončno rešitev**; eno neznanko izberemo kot parameter $t$.« -/
theorem povzetek_parameter (a₁ b₁ c₁ d₁ b₂ c₂ d₂ : ℝ) (ha : a₁ ≠ 0) (h : b₂ ≠ 0 ∨ c₂ ≠ 0) :
    (stopnicasti a₁ b₁ c₁ d₁ b₂ c₂ d₂ 0).Infinite ∧ ∃ f : ℝ → ℝ × ℝ × ℝ,
      stopnicasti a₁ b₁ c₁ d₁ b₂ c₂ d₂ 0 = Set.range f ∧ ((∀ t, (f t).2.2 = t) ∨ (∀ t, (f t).2.1 = t)) := by
  have key : ∃ f : ℝ → ℝ × ℝ × ℝ,
      stopnicasti a₁ b₁ c₁ d₁ b₂ c₂ d₂ 0 = Set.range f ∧ ((∀ t, (f t).2.2 = t) ∨ (∀ t, (f t).2.1 = t)) := by
    by_cases hb : b₂ = 0
    · have hc : c₂ ≠ 0 := h.resolve_left fun h' => h' hb
      refine ⟨fun t => ((d₁ - b₁ * t - c₁ * (d₂ / c₂)) / a₁, t, d₂ / c₂), ?_, Or.inr fun t => rfl⟩
      ext ⟨x, y, z⟩
      constructor
      · rintro ⟨h1, h2, -⟩
        simp only [hb] at h1 h2
        have hz : z = d₂ / c₂ := by rw [eq_div_iff hc]; linarith
        refine ⟨y, Prod.ext ?_ (Prod.ext rfl hz.symm)⟩
        show (d₁ - b₁ * y - c₁ * (d₂ / c₂)) / a₁ = x
        rw [← hz, div_eq_iff ha]; linarith
      · rintro ⟨t, ht⟩
        obtain ⟨rfl, rfl, rfl⟩ : (d₁ - b₁ * t - c₁ * (d₂ / c₂)) / a₁ = x ∧ t = y ∧ d₂ / c₂ = z :=
          ⟨congrArg Prod.fst ht, congrArg (fun q => q.2.1) ht, congrArg (fun q => q.2.2) ht⟩
        refine ⟨?_, ?_, by ring⟩
        · simp only; rw [mul_div_cancel₀ _ ha]; ring
        · simp only; rw [hb, mul_div_cancel₀ _ hc]; ring
    · refine ⟨fun t => ((d₁ - b₁ * ((d₂ - c₂ * t) / b₂) - c₁ * t) / a₁, (d₂ - c₂ * t) / b₂, t), ?_,
        Or.inl fun t => rfl⟩
      ext ⟨x, y, z⟩
      constructor
      · rintro ⟨h1, h2, -⟩
        simp only at h1 h2
        have hy : y = (d₂ - c₂ * z) / b₂ := by rw [eq_div_iff hb]; linarith
        refine ⟨z, Prod.ext ?_ (Prod.ext hy.symm rfl)⟩
        show (d₁ - b₁ * ((d₂ - c₂ * z) / b₂) - c₁ * z) / a₁ = x
        rw [← hy, div_eq_iff ha]; linarith
      · rintro ⟨t, ht⟩
        obtain ⟨rfl, rfl, rfl⟩ : (d₁ - b₁ * ((d₂ - c₂ * t) / b₂) - c₁ * t) / a₁ = x ∧
            (d₂ - c₂ * t) / b₂ = y ∧ t = z :=
          ⟨congrArg Prod.fst ht, congrArg (fun q => q.2.1) ht, congrArg (fun q => q.2.2) ht⟩
        refine ⟨?_, ?_, by ring⟩
        · simp only; rw [mul_div_cancel₀ _ ha]; ring
        · simp only; rw [mul_div_cancel₀ _ hb]; ring
  refine ⟨?_, key⟩
  obtain ⟨f, hf, h | h⟩ := key
  · rw [hf]; exact Set.infinite_range_of_injective fun s t e => by rw [← h s, ← h t, e]
  · rw [hf]; exact Set.infinite_range_of_injective fun s t e => by rw [← h s, ← h t, e]

/-- Predpostavke `povzetek_parameter` se dajo izpolniti (x + y + z = 3, y + 2z = 2, 0 = 0). -/
example := povzetek_parameter 1 1 1 3 1 2 2 (by norm_num) (by norm_num)

/-- Primer 4 (formula): v sistemu po eliminaciji (x nastopa v prvi vrstici) vrstica 0 = c s c ≠ 0 pomeni, da
rešitve ni; vrstica 0 = 0, če tudi druga vrstica ni oblike 0 = d₂ z d₂ ≠ 0, pa neskončno rešitev.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#vrstica-nic-neskoncno
besedilo: »Gaussova metoda; vrstica $0 = c$ s $c \neq 0$ pomeni, da rešitve ni; vrstica $0 = 0$ brez take vrstice pomeni neskončno rešitev.« -/
theorem vrstica_nic_neskoncno (a₁ b₁ c₁ d₁ b₂ c₂ d₂ : ℝ) (ha : a₁ ≠ 0) (h : b₂ = 0 ∧ c₂ = 0 → d₂ = 0) :
    (∀ c, c ≠ 0 → stopnicasti a₁ b₁ c₁ d₁ b₂ c₂ d₂ c = ∅) ∧ (stopnicasti a₁ b₁ c₁ d₁ b₂ c₂ d₂ 0).Infinite := by
  refine ⟨fun c hc => Set.eq_empty_of_forall_notMem fun _ hp => vrstica_protislovje c hc _ _ _ hp.2.2, ?_⟩
  by_cases h' : b₂ ≠ 0 ∨ c₂ ≠ 0
  · exact (povzetek_parameter a₁ b₁ c₁ d₁ b₂ c₂ d₂ ha h').1
  · rw [not_or, not_not, not_not] at h'
    refine Set.infinite_of_injective_forall_mem (f := fun t : ℝ => ((d₁ - b₁ * t) / a₁, t, (0:ℝ)))
      (fun s t e => congrArg (fun q => q.2.1) e) fun t => ⟨?_, ?_, by ring⟩
    · simp only; rw [mul_div_cancel₀ _ ha]; ring
    · simp only; rw [h'.1, h'.2, h h']; ring

/-- Predpostavke `vrstica_nic_neskoncno` se dajo izpolniti (2. vrstica y + 2z = 2 oziroma 0 = 0; c = 1). -/
example := (vrstica_nic_neskoncno 1 1 1 3 1 2 2 (by norm_num) (by norm_num)).1 1 (by norm_num)
example := (vrstica_nic_neskoncno 1 1 1 3 0 0 0 (by norm_num) (by norm_num)).2

/-- Pogoste napake 3: vrstica 0 = 0 velja za vsako trojko (o neznankah ne pove ničesar), ob nej je brez
protislovne vrstice rešitev neskončno, tudi neničelnih; pri 0 = c, c ≠ 0, rešitve ni.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#napaka-nic
besedilo: »Vrstica $0 = 0$ ne pove ničesar o neznankah; če ni nobene vrstice $0 = c$ s $c \neq 0$, pomeni neskončno rešitev. Rešitve ni pri $0 = c$, kjer je $c \neq 0$.« -/
theorem napaka_nic (a₁ b₁ c₁ d₁ b₂ c₂ d₂ : ℝ) (ha : a₁ ≠ 0) (h : b₂ = 0 ∧ c₂ = 0 → d₂ = 0) :
    (∀ x y z : ℝ, 0 * x + 0 * y + 0 * z = (0:ℝ)) ∧ (stopnicasti a₁ b₁ c₁ d₁ b₂ c₂ d₂ 0).Infinite ∧
    (∃ p ∈ stopnicasti a₁ b₁ c₁ d₁ b₂ c₂ d₂ 0, p ≠ 0) ∧
    (∀ c, c ≠ 0 → stopnicasti a₁ b₁ c₁ d₁ b₂ c₂ d₂ c = ∅) := by
  obtain ⟨h1, h2⟩ := vrstica_nic_neskoncno a₁ b₁ c₁ d₁ b₂ c₂ d₂ ha h
  refine ⟨vrstica_nic, h2, ?_, h1⟩
  obtain ⟨p, hp, hn⟩ := h2.exists_notMem_finset {0}
  exact ⟨p, hp, fun e => hn (by rw [e]; exact Finset.mem_singleton_self 0)⟩

/-- Predpostavke `napaka_nic` se dajo izpolniti (x + y + z = 3, y + 2z = 2; c = 1). -/
example := (napaka_nic 1 1 1 3 1 2 2 (by norm_num) (by norm_num)).2.2.2 1 (by norm_num)

/-- Ponovitev: v sistemu po eliminaciji (druga vrstica ni protislovna) z zadnjo vrstico 0 = c rešitve ni
natanko pri c ≠ 0, neskončno jih je natanko pri c = 0.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#formula-vrstica
besedilo: »$0 = c$, $c \ne 0$: ni rešitve; sicer $0 = 0$: neskončno rešitev (na pamet)« -/
theorem formula_vrstica (a₁ b₁ c₁ d₁ b₂ c₂ d₂ c : ℝ) (ha : a₁ ≠ 0) (h : b₂ = 0 ∧ c₂ = 0 → d₂ = 0) :
    (stopnicasti a₁ b₁ c₁ d₁ b₂ c₂ d₂ c = ∅ ↔ c ≠ 0) ∧
    ((stopnicasti a₁ b₁ c₁ d₁ b₂ c₂ d₂ c).Infinite ↔ c = 0) := by
  obtain ⟨h1, h2⟩ := vrstica_nic_neskoncno a₁ b₁ c₁ d₁ b₂ c₂ d₂ ha h
  refine ⟨⟨?_, h1 c⟩, ⟨fun hi => ?_, fun hc => hc ▸ h2⟩⟩
  · rintro he rfl; rw [he] at h2; exact h2 Set.finite_empty
  · by_contra hc; rw [h1 c hc] at hi; exact hi Set.finite_empty

/-- Predpostavke `formula_vrstica` se dajo izpolniti (x + y + z = 3, y + 2z = 2, 0 = 1). -/
example := formula_vrstica 1 1 1 3 1 2 2 1 (by norm_num) (by norm_num)

/-- Bolj natančno: če vse tri ravnine sovpadajo (x + y + z = 1, 2x + 2y + 2z = 2, 3x + 3y + 3z = 3),
so rešitve vsa ravnina, z dvema parametroma: (1 − s − t, s, t), s, t ∈ ℝ.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#sovpadajoce-ravnine
besedilo: »če vse tri sovpadajo, je skupna kar vsa ravnina (dva parametra)« -/
theorem sovpadajoce_ravnine (x y z : ℝ) :
    (x + y + z = 1 ∧ 2 * x + 2 * y + 2 * z = 2 ∧ 3 * x + 3 * y + 3 * z = 3) ↔
      ∃ s t : ℝ, x = 1 - s - t ∧ y = s ∧ z = t := by
  constructor
  · rintro ⟨h1, -, -⟩; exact ⟨y, z, by linarith, rfl, rfl⟩
  · rintro ⟨s, t, rfl, rfl, rfl⟩; refine ⟨?_, ?_, ?_⟩ <;> ring

/-! ## Razlaga 3: ko izgine zadnja neznanka -/

/-- Razlaga 3, RACUN: druga − prva in tretja − 2·prva dasta y + 2z = 2 in y + 2z = 3; sistem nima rešitve.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#r3-nobene
besedilo: »Iz druge odštejemo prvo, iz tretje dvakratnik prve: dobimo $y + 2z = 2$ in $y + 2z = 3$. Razlika teh dveh je $0 = 1$, kar ne velja. **Sistem nima rešitve.**« -/
theorem r3_nobene (x y z : ℝ) :
    ((x + 2 * y + 3 * z) - (x + y + z) = y + 2 * z ∧ (5:ℝ) - 3 = 2) ∧
    ((2 * x + 3 * y + 4 * z) - 2 * (x + y + z) = y + 2 * z ∧ (9:ℝ) - 2 * 3 = 3) ∧
    ((x + y + z = 3 ∧ x + 2 * y + 3 * z = 5 ∧ 2 * x + 3 * y + 4 * z = 9) ↔
      (x + y + z = 3 ∧ y + 2 * z = 2 ∧ y + 2 * z = 3)) ∧
    ((y + 2 * z) - (y + 2 * z) = 0 ∧ (3:ℝ) - 2 = 1 ∧ (0:ℝ) ≠ 1) ∧
    ¬ (x + y + z = 3 ∧ x + 2 * y + 3 * z = 5 ∧ 2 * x + 3 * y + 4 * z = 9) := by
  refine ⟨⟨by ring, by norm_num⟩, ⟨by ring, by norm_num⟩, ?_, ⟨by ring, by norm_num, by norm_num⟩, ?_⟩
  · constructor <;> rintro ⟨h1, h2, h3⟩ <;> refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3⟩; linarith

/-- Razlaga 3, RACUN: z desno stranjo 8 so rešitve natanko (1 + t, 2 − 2t, t); za t = 0 je to (1, 2, 0),
za t = 1 (2, 0, 1); 2(1 + t) + 3(2 − 2t) + 4t = 8.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#r3-neskoncno
besedilo: »Eno neznanko izberemo prosto, $z = t$, in izrazimo ostali: $y = 2 - 2t$, $x = 3 - y - z = 1 + t$.« -/
theorem r3_neskoncno (x y z : ℝ) :
    (x + y + z = 3 ∧ x + 2 * y + 3 * z = 5 ∧ 2 * x + 3 * y + 4 * z = 8) ↔
      ∃ t : ℝ, x = 1 + t ∧ y = 2 - 2 * t ∧ z = t := by
  constructor
  · rintro ⟨h1, h2, h3⟩; exact ⟨z, by linarith, by linarith, rfl⟩
  · rintro ⟨t, rfl, rfl, rfl⟩; refine ⟨?_, ?_, ?_⟩ <;> ring

/-- Razlaga 3: x = 3 − y − z = 1 + t pri y = 2 − 2t, z = t; trojki (1, 2, 0) in (2, 0, 1) prestaneta preizkus.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#r3-trojki
besedilo: »Za $t = 0$ dobimo $(1, 2, 0)$, za $t = 1$ pa $(2, 0, 1)$; obe trojki prestaneta preizkus.« -/
theorem r3_trojki (t : ℝ) : 3 - (2 - 2 * t) - t = 1 + t ∧ 2 * (1 + t) + 3 * (2 - 2 * t) + 4 * t = 8 ∧
    ((1:ℝ) + 2 + 0 = 3 ∧ (1:ℝ) + 2 * 2 + 3 * 0 = 5 ∧ (2:ℝ) * 1 + 3 * 2 + 4 * 0 = 8) ∧
    ((2:ℝ) + 0 + 1 = 3 ∧ (2:ℝ) + 2 * 0 + 3 * 1 = 5 ∧ (2:ℝ) * 2 + 3 * 0 + 4 * 1 = 8) :=
  ⟨by ring, by ring, by norm_num, by norm_num⟩

/-! ## Razlaga 4: sistem neenačb z eno neznanko -/

/-- Razlaga 4: rešitev sistema x ≥ −1, x < 3 je presek, interval [−1, 3).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#r4-presek
besedilo: »Za $x \ge -1$ in $x < 3$ je to $[-1, 3)$« -/
theorem r4_presek (x : ℝ) : (x ≥ -1 ∧ x < 3) ↔ x ∈ Set.Ico (-1:ℝ) 3 := by
  rw [Set.mem_Ico]

/-- Razlaga 4: sistem z rešitvama, ki sta intervala A in B, nima rešitve natanko tedaj, ko se ne prekrivata, torej
ko eden v celoti leži levo od drugega.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#ne-prekrivata
besedilo: »Če se intervala ne prekrivata, sistem nima rešitve.« -/
theorem ne_prekrivata (A B : Set ℝ) (hA : A.OrdConnected) (hB : B.OrdConnected) :
    ((∀ a ∈ A, ∀ b ∈ B, a < b) ∨ (∀ a ∈ A, ∀ b ∈ B, b < a)) ↔ ∀ x, ¬ (x ∈ A ∧ x ∈ B) := by
  constructor
  · rintro (h | h) x ⟨ha, hb⟩
    · exact lt_irrefl _ (h x ha x hb)
    · exact lt_irrefl _ (h x ha x hb)
  · intro h
    by_contra hn
    push Not at hn
    obtain ⟨⟨a, ha, b, hb, hab⟩, ⟨c, hc, d, hd, hcd⟩⟩ := hn
    rcases le_total c b with hcb | hcb
    · exact h b ⟨hA.out hc ha ⟨hcb, hab⟩, hb⟩
    · exact h c ⟨hc, hB.out hb hd ⟨hcb, hcd⟩⟩

/-- Predpostavka `ne_prekrivata` se da izpolniti ([−1, 3) in [3, ∞)). -/
example := (ne_prekrivata (Set.Ico (-1) 3) (Set.Ici 3) Set.ordConnected_Ico Set.ordConnected_Ici).mp
  (Or.inl fun _ ha _ hb => lt_of_lt_of_le ha.2 hb)

/-- Razlaga 4 (simulacija): presek [−1, 3) z B = [b, ∞) je prazen natanko pri b ≥ 3 (3 ni v A).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#simulacija
besedilo: »$3$ ne spada v $A$, ker desno krajišče ni vključeno.« -/
theorem simulacija (b : ℝ) : Set.Ico (-1:ℝ) 3 ∩ Set.Ici b = ∅ ↔ 3 ≤ b := by
  constructor
  · intro h
    by_contra hb
    rw [not_le] at hb
    have hm : max b (-1) ∈ Set.Ico (-1:ℝ) 3 ∩ Set.Ici b :=
      ⟨⟨le_max_right _ _, max_lt hb (by norm_num)⟩, le_max_left _ _⟩
    rw [h] at hm
    exact hm
  · intro hb
    ext x
    simp only [Set.mem_inter_iff, Set.mem_Ico, Set.mem_Ici, Set.mem_empty_iff_false, iff_false]
    rintro ⟨⟨_, h2⟩, h3⟩
    linarith

/-! ## Razlaga 5 in 6: polravnine -/

/-- Pomožno: točka, ki jo dosežemo iz p₀ za t v smeri (−n₂, n₁) in za s v smeri n = (n₁, n₂), pravokotno. -/
def tocka (p₀ n : ℝ × ℝ) (t s : ℝ) : ℝ × ℝ := (p₀.1 + t * -n.2 + s * n.1, p₀.2 + t * n.1 + s * n.2)

/-- Pomožno: premica skozi p₀, pravokotna na n. -/
def premica (p₀ n : ℝ × ℝ) : Set (ℝ × ℝ) := {p | ∃ t, p = tocka p₀ n t 0}

/-- Pomožno: odprta polravnina – vse točke strogo na tisti strani premice, kamor kaže n (brez roba). -/
def odprta (p₀ n : ℝ × ℝ) : Set (ℝ × ℝ) := {p | ∃ t s, 0 < s ∧ p = tocka p₀ n t s}

/-- Pomožno: zaprta polravnina – ista stran skupaj z robom. -/
def zaprta (p₀ n : ℝ × ℝ) : Set (ℝ × ℝ) := {p | ∃ t s, 0 ≤ s ∧ p = tocka p₀ n t s}

/-- Povzetek: pri a, b ne oba 0 so rešitve ax + by < c, ≤, >, ≥ polravnine z istim robom, premico
ax + by = c: stroga odprta (brez roba), nestroga zaprta (z robom), > in ≥ na nasprotni strani.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#polravnina-vse
besedilo: »**Neenačba z dvema neznankama:** rešitev je polravnina z robom $ax + by = c$ ($a$ in $b$ nista oba $0$).« -/
theorem polravnina_vse (a b c : ℝ) (h : a ≠ 0 ∨ b ≠ 0) : ∃ p₀ n : ℝ × ℝ, n ≠ 0 ∧
    {p : ℝ × ℝ | a * p.1 + b * p.2 = c} = premica p₀ n ∧
    {p : ℝ × ℝ | a * p.1 + b * p.2 < c} = odprta p₀ n ∧ {p : ℝ × ℝ | a * p.1 + b * p.2 ≤ c} = zaprta p₀ n ∧
    {p : ℝ × ℝ | a * p.1 + b * p.2 > c} = odprta p₀ (-n) ∧
    {p : ℝ × ℝ | a * p.1 + b * p.2 ≥ c} = zaprta p₀ (-n) := by
  have hS : 0 < a ^ 2 + b ^ 2 := by rcases h with h | h <;> positivity
  have hS' := hS.ne'
  obtain ⟨p₀, hp₀⟩ : ∃ p₀ : ℝ × ℝ, p₀ = (a * c / (a ^ 2 + b ^ 2), b * c / (a ^ 2 + b ^ 2)) := ⟨_, rfl⟩
  have raz : ∀ p : ℝ × ℝ, p = tocka p₀ (-a, -b) ((b * p.1 - a * p.2) / (a ^ 2 + b ^ 2))
      ((c - (a * p.1 + b * p.2)) / (a ^ 2 + b ^ 2)) := by
    intro p
    refine Prod.ext ?_ ?_
    · simp only [tocka, hp₀]; field_simp; ring
    · simp only [tocka, hp₀]; field_simp; ring
  have vr : ∀ t s, a * (tocka p₀ (-a, -b) t s).1 + b * (tocka p₀ (-a, -b) t s).2 = c - s * (a ^ 2 + b ^ 2) := by
    intro t s; simp only [tocka, hp₀]; field_simp; ring
  have neg : ∀ t s, tocka p₀ (-(-a, -b)) t s = tocka p₀ (-a, -b) (-t) (-s) := by
    intro t s; refine Prod.ext ?_ ?_ <;> simp [tocka]
  refine ⟨p₀, (-a, -b), ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h0
    have e1 : -a = 0 := congrArg Prod.fst h0
    have e2 : -b = 0 := congrArg Prod.snd h0
    rcases h with h | h
    · exact h (by linarith)
    · exact h (by linarith)
  · ext p
    constructor
    · intro hp
      have hp' : a * p.1 + b * p.2 = c := hp
      have := raz p
      rw [hp', sub_self, zero_div] at this
      exact ⟨_, this⟩
    · rintro ⟨t, rfl⟩
      show _ = _
      rw [vr]; ring
  · ext p
    constructor
    · exact fun hp => ⟨_, _, div_pos (sub_pos.mpr hp) hS, raz p⟩
    · rintro ⟨t, s, hs, rfl⟩
      show _ < _
      rw [vr]; linarith [mul_pos hs hS]
  · ext p
    constructor
    · exact fun hp => ⟨_, _, div_nonneg (sub_nonneg.mpr hp) hS.le, raz p⟩
    · rintro ⟨t, s, hs, rfl⟩
      show _ ≤ _
      rw [vr]; linarith [mul_nonneg hs hS.le]
  · ext p
    constructor
    · intro hp
      refine ⟨-((b * p.1 - a * p.2) / (a ^ 2 + b ^ 2)), -((c - (a * p.1 + b * p.2)) / (a ^ 2 + b ^ 2)),
        neg_pos.mpr (div_neg_of_neg_of_pos (sub_neg.mpr hp) hS), ?_⟩
      rw [neg, neg_neg, neg_neg]; exact raz p
    · rintro ⟨t, s, hs, rfl⟩
      show _ > _
      rw [neg, vr]; linarith [mul_pos hs hS]
  · ext p
    constructor
    · intro hp
      refine ⟨-((b * p.1 - a * p.2) / (a ^ 2 + b ^ 2)), -((c - (a * p.1 + b * p.2)) / (a ^ 2 + b ^ 2)),
        neg_nonneg.mpr (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hp) hS.le), ?_⟩
      rw [neg, neg_neg, neg_neg]; exact raz p
    · rintro ⟨t, s, hs, rfl⟩
      show _ ≥ _
      rw [neg, vr]; linarith [mul_nonneg hs hS.le]

/-- Predpostavka `polravnina_vse` se da izpolniti (2x + 3y = 6). -/
example := polravnina_vse 2 3 6 (by norm_num)

/-- Razlaga 5: rešitev ax + by < c (a, b ne oba 0) je polravnina, ki jo omejuje premica ax + by = c.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#polravnina
besedilo: »rešitev neenačbe $ax + by < c$ ($a$ in $b$ nista oba $0$) je polravnina, ki jo omejuje premica $ax + by = c$.« -/
theorem polravnina (a b c : ℝ) (h : a ≠ 0 ∨ b ≠ 0) : ∃ p₀ n : ℝ × ℝ, n ≠ 0 ∧
    {p : ℝ × ℝ | a * p.1 + b * p.2 < c} = odprta p₀ n ∧ {p : ℝ × ℝ | a * p.1 + b * p.2 = c} = premica p₀ n := by
  obtain ⟨p₀, n, hn, h1, h2, -⟩ := polravnina_vse a b c h
  exact ⟨p₀, n, hn, h2, h1⟩

/-- Predpostavka `polravnina` se da izpolniti (2x + 3y < 6). -/
example := polravnina 2 3 6 (by norm_num)

/-- Razlaga 5: pri b > 0 je ax + by < c ⇔ y < (c − ax)/b (polravnina pod premico ax + by = c).
pomozno – lekcija trdi splošno, da je rešitev polravnina z robom ax + by = c; izrek le algebrsko ax + by < c ⇔ y < (c − ax)/b pri b > 0 -/
theorem polravnina_pod (a b c x y : ℝ) (hb : 0 < b) : a * x + b * y < c ↔ y < (c - a * x) / b := by
  rw [lt_div_iff₀ hb]
  constructor <;> intro h <;> linarith

/-- Predpostavka `polravnina_pod` se da izpolniti (b = 3). -/
example := polravnina_pod 2 3 6 0 0 (by norm_num)

/-- Razlaga 5 in Pogoste napake 5: pri b < 0 se znak obrne: ax + by < c ⇔ y > (c − ax)/b.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#polravnina-obrne
besedilo: »izrazi $y$ in znak se obrne« -/
theorem polravnina_obrne (a b c x y : ℝ) (hb : b < 0) : a * x + b * y < c ↔ (c - a * x) / b < y := by
  rw [div_lt_iff_of_neg hb]
  constructor <;> intro h <;> linarith

/-- Predpostavka `polravnina_obrne` se da izpolniti (b = −1). -/
example := polravnina_obrne (-2) (-1) (-4) 3 1 (by norm_num)

/-- Razlaga 5: točke z y > 2 so nad premico y = 2, z y < 2 pod njo, točke premice niso v nobeni
(vsaka točka je natanko v eni od treh možnosti).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#r5-y2
besedilo: »Točke z $y > 2$ so nad njo, točke z $y < 2$ pod njo.« -/
theorem r5_y2 (y : ℝ) : (y > 2 ∨ y < 2 ∨ y = 2) ∧ ¬ (y > 2 ∧ y < 2) ∧ (y = 2 → ¬ (y > 2) ∧ ¬ (y < 2)) := by
  refine ⟨?_, fun ⟨h1, h2⟩ => by linarith, fun h => ⟨by linarith, by linarith⟩⟩
  rcases lt_trichotomy y 2 with h | h | h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr h)
  · exact Or.inl h

/-- Predpostavke `r5_y2` se dajo izpolniti. -/
example := (r5_y2 2).2.2 rfl

/-- Razlaga 5: točke roba ax + by = c so rešitve ax + by ≤ c, niso pa rešitve ax + by < c (polno/črtkano).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#rob
besedilo: »Rob rišemo **polno**, če velja $\le$ ali $\ge$ (točke na robu so rešitve), in **črtkano** pri $<$ ali $>$ (niso rešitve).« -/
theorem rob (a b c x y : ℝ) (h : a * x + b * y = c) : a * x + b * y ≤ c ∧ ¬ (a * x + b * y < c) :=
  ⟨h.le, fun h' => absurd h (ne_of_lt h')⟩

/-- Predpostavka `rob` se da izpolniti (točka (3, 0) na 2x + 3y = 6). -/
example := rob 2 3 6 3 0 (by norm_num)

/-- Razlaga 5 in Ustno 3, Bolj natančno (testna točka): če je ax + by − c v točki P negativen in v Q pozitiven,
daljica PQ seka premico ax + by = c (predznak se zamenja le na premici).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#testna-tocka
besedilo: »Če bi ga zamenjal, bi moral vmes doseči $0$, to pa se zgodi le na premici.« -/
theorem testna_tocka (a b c x₁ y₁ x₂ y₂ : ℝ) (h1 : a * x₁ + b * y₁ - c < 0) (h2 : 0 < a * x₂ + b * y₂ - c) :
    ∃ t : ℝ, 0 < t ∧ t < 1 ∧
      a * (x₁ + t * (x₂ - x₁)) + b * (y₁ + t * (y₂ - y₁)) = c := by
  set u := a * x₁ + b * y₁ - c with hu
  set v := a * x₂ + b * y₂ - c with hv
  have hd : 0 < v - u := by linarith
  refine ⟨-u / (v - u), div_pos (by linarith) hd, (div_lt_one hd).mpr (by linarith), ?_⟩
  have hc : -u / (v - u) * (v - u) = -u := div_mul_cancel₀ _ hd.ne'
  linear_combination hc

/-- Predpostavke `testna_tocka` se dajo izpolniti (2x + 3y − 6 v (0, 0) in (3, 3)). -/
example := testna_tocka 2 3 6 0 0 3 3 (by norm_num) (by norm_num)

/-- Povzetek (polna in črtkana črta): vsaka točka roba ax + by = c reši neenačbi ≤ in ≥, neenačb < in > pa ne.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#rob-vsi
besedilo: »Rob rišemo polno pri $\le$, $\ge$ in črtkano pri $<$, $>$.« -/
theorem rob_vsi (a b c x y : ℝ) (h : a * x + b * y = c) :
    (a * x + b * y ≤ c ∧ a * x + b * y ≥ c) ∧ ¬ (a * x + b * y < c) ∧ ¬ (a * x + b * y > c) :=
  ⟨⟨h.le, h.ge⟩, not_lt.mpr h.ge, not_lt.mpr h.le⟩

/-- Predpostavka `rob_vsi` se da izpolniti (točka (3, 0) na 2x + 3y = 6). -/
example := rob_vsi 2 3 6 3 0 (by norm_num)

/-- Ponovitev: ax + by = c je premica in rob rešitev; ≤ in ≥ dasta polravnino skupaj z njo (polno), < in > brez
nje (črtkano).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#formula-rob
besedilo: »$ax + by = c$ je rob; $\le$, $\ge$ polno, $<$, $>$ črtkano (na pamet)« -/
theorem formula_rob (a b c : ℝ) (h : a ≠ 0 ∨ b ≠ 0) : ∃ p₀ n : ℝ × ℝ, n ≠ 0 ∧
    {p : ℝ × ℝ | a * p.1 + b * p.2 = c} = premica p₀ n ∧
    {p : ℝ × ℝ | a * p.1 + b * p.2 ≤ c} = odprta p₀ n ∪ premica p₀ n ∧
    {p : ℝ × ℝ | a * p.1 + b * p.2 ≥ c} = odprta p₀ (-n) ∪ premica p₀ n ∧
    {p : ℝ × ℝ | a * p.1 + b * p.2 < c} ∩ premica p₀ n = ∅ ∧
    {p : ℝ × ℝ | a * p.1 + b * p.2 > c} ∩ premica p₀ n = ∅ := by
  obtain ⟨p₀, n, hn, h1, h2, -, h4, -⟩ := polravnina_vse a b c h
  refine ⟨p₀, n, hn, h1, ?_, ?_, ?_, ?_⟩
  · rw [← h1, ← h2]; ext p; exact (le_iff_lt_or_eq (a := a * p.1 + b * p.2) (b := c))
  · rw [← h1, ← h4]; ext p
    exact (le_iff_lt_or_eq (a := c) (b := a * p.1 + b * p.2)).trans (or_congr Iff.rfl eq_comm)
  · rw [← h1]; exact Set.eq_empty_of_forall_notMem fun _ hp => (ne_of_lt hp.1) hp.2
  · rw [← h1]; exact Set.eq_empty_of_forall_notMem fun _ hp => (ne_of_gt hp.1) hp.2

/-- Predpostavka `formula_rob` se da izpolniti (2x + 3y = 6). -/
example := formula_rob 2 3 6 (by norm_num)

/-- Ustno vprašanje 3: rešitev ax + by < c je polravnina z robom ax + by = c; točke roba so rešitve le pri
nestrogi neenačbi; testna točka q, ki ni na premici, pove stran (rešitev je polravnina s q natanko tedaj, ko q
ustreza); izraz ax + by − c je na eni strani povsod negativen, na drugi pozitiven, predznak se zamenja le na premici.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#ustno-polravnina
besedilo: »Vsaka neenačba $ax + by < c$, v kateri $a$ in $b$ nista oba $0$, ima za rešitev polravnino, ki jo omejuje premica $ax + by = c$. Rob narišemo polno pri $\le$ ali $\ge$ in črtkano pri $<$ ali $>$, ker so točke na robu rešitve le pri nestrogi neenačbi. Stran polravnine izberemo s testno točko, ki ni na premici. Izraz $ax + by - c$ ima na vsej polravnini isti predznak, saj bi ga lahko zamenjal le na premici.« -/
theorem ustno_polravnina (a b c : ℝ) (h : a ≠ 0 ∨ b ≠ 0) : ∃ p₀ n : ℝ × ℝ, n ≠ 0 ∧
    {p : ℝ × ℝ | a * p.1 + b * p.2 < c} = odprta p₀ n ∧ {p : ℝ × ℝ | a * p.1 + b * p.2 = c} = premica p₀ n ∧
    (∀ p ∈ premica p₀ n, (a * p.1 + b * p.2 ≤ c ∧ a * p.1 + b * p.2 ≥ c) ∧
      ¬ (a * p.1 + b * p.2 < c) ∧ ¬ (a * p.1 + b * p.2 > c)) ∧
    (∀ q ∉ premica p₀ n, (a * q.1 + b * q.2 < c ∧ q ∈ odprta p₀ n) ∨
      (¬ (a * q.1 + b * q.2 < c) ∧ q ∈ odprta p₀ (-n))) ∧
    (∀ p ∈ odprta p₀ n, a * p.1 + b * p.2 - c < 0) ∧ (∀ p ∈ odprta p₀ (-n), 0 < a * p.1 + b * p.2 - c) ∧
    (∀ p q : ℝ × ℝ, a * p.1 + b * p.2 - c < 0 ∧ 0 < a * q.1 + b * q.2 - c → ∃ t : ℝ, 0 < t ∧ t < 1 ∧
      (p.1 + t * (q.1 - p.1), p.2 + t * (q.2 - p.2)) ∈ premica p₀ n) := by
  obtain ⟨p₀, n, hn, h1, h2, -, h4, -⟩ := polravnina_vse a b c h
  refine ⟨p₀, n, hn, h2, h1, ?_, ?_, ?_, ?_, ?_⟩
  · rw [← h1]; exact fun p hp => rob_vsi a b c p.1 p.2 hp
  · rw [← h1, ← h2, ← h4]
    intro q hq
    rcases lt_trichotomy (a * q.1 + b * q.2) c with h | h | h
    · exact Or.inl ⟨h, h⟩
    · exact absurd h hq
    · exact Or.inr ⟨not_lt.mpr h.le, h⟩
  · rw [← h2]; exact fun p hp => sub_neg.mpr hp
  · rw [← h4]; exact fun p hp => sub_pos.mpr hp
  · rintro p q ⟨hp, hq⟩
    rw [← h1]
    exact testna_tocka a b c p.1 p.2 q.1 q.2 hp hq

/-- Predpostavka `ustno_polravnina` se da izpolniti (2x + 3y = 6). -/
example := ustno_polravnina 2 3 6 (by norm_num)

/-- Razlaga 5, Premisli: (0, 0) ne leži v 2x + 3y > 6 (0 > 6 ne velja); rešitev je polravnina nad premico
(2x + 3y > 6 ⇔ y > (6 − 2x)/3), rob ni rešitev.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#r5-premisli
besedilo: »Ne leži: $0 > 6$ ne velja. Rešitev je polravnina, ki izhodišča ne vsebuje, torej tista nad premico $2x + 3y = 6$. Rob je črtkan, ker je neenačba stroga.« -/
theorem r5_premisli (x y : ℝ) : ¬ ((2:ℝ) * 0 + 3 * 0 > 6) ∧ (2 * x + 3 * y > 6 ↔ y > (6 - 2 * x) / 3) ∧
    (2 * x + 3 * y = 6 → ¬ (2 * x + 3 * y > 6)) := by
  refine ⟨by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩, fun h h' => by linarith⟩

/-- Predpostavke `r5_premisli` se dajo izpolniti. -/
example := (r5_premisli 3 0).2.2 (by norm_num)

/-! ## Primer 1 -/

/-- Primer 1, korak 1: 3x − 2 ≤ 10 ⇔ 3x ≤ 12 ⇔ x ≤ 4 (RACUN: (−∞, 4]).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p1-prva
besedilo: »Prva: $3x \le 12$, torej $x \le 4$« -/
theorem p1_prva (x : ℝ) : 3 * x - 2 ≤ 10 ↔ x ≤ 4 := by
  calc 3 * x - 2 ≤ 10 ↔ 3 * x ≤ 12 := by constructor <;> intro h <;> linarith
    _ ↔ x ≤ 4 := by constructor <;> intro h <;> linarith

/-- Primer 1, korak 2: 5 − 2x < 9 ⇔ −2x < 4 ⇔ x > −2 (deljenje z −2 obrne znak; RACUN: (−2, ∞)).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p1-druga
besedilo: »Delimo z $-2$, zato se znak obrne: $x > -2$.« -/
theorem p1_druga (x : ℝ) : 5 - 2 * x < 9 ↔ x > -2 := by
  calc 5 - 2 * x < 9 ↔ -2 * x < 4 := by constructor <;> intro h <;> linarith
    _ ↔ x > -2 := by constructor <;> intro h <;> linarith

/-- Primer 1, koraka 3 in 5, Pogoste napake 4: rešitev sistema je presek (−2, 4] (ne unija, ne vsa števila).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p1-sistem
besedilo: »Odgovor: rešitev je interval $(-2, 4]$.« -/
theorem p1_sistem (x : ℝ) : (3 * x - 2 ≤ 10 ∧ 5 - 2 * x < 9) ↔ x ∈ Set.Ioc (-2:ℝ) 4 := by
  rw [p1_prva, p1_druga, Set.mem_Ioc, and_comm]

/-- Primer 1, korak 4 in Pogoste napake 4: x = 0 ustreza obema (−2 ≤ 10, 5 < 9); x = 5 ni rešitev, čeprav
ustreza x > −2 (rešitev ni »vsa števila«).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p1-preizkus
besedilo: »Preizkus z $x = 0$: $-2 \le 10$ in $5 < 9$, obe veljata.« -/
theorem p1_preizkus : ((3:ℝ) * 0 - 2 = -2 ∧ (-2:ℝ) ≤ 10 ∧ (5:ℝ) - 2 * 0 = 5 ∧ (5:ℝ) < 9) ∧
    ((5:ℝ) > -2 ∧ ¬ ((3:ℝ) * 5 - 2 ≤ 10)) := by norm_num

/-! ## Primer 2 -/

/-- Primer 2, koraki 1–4: (2) − 2·(1): −3y − z = −9; (3) − (1): y − 2z = −4; druga + 3·prva: −7z = −21, z = 3.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p2-koraki
besedilo: »Drugi prištejemo trikratnik prve: $-7z = -21$, torej $z = 3$.« -/
theorem p2_koraki (x y z : ℝ) (h1 : x + y + z = 6) (h2 : 2 * x - y + z = 3) (h3 : x + 2 * y - z = 2) :
    -3 * y - z = -9 ∧ y - 2 * z = -4 ∧ -7 * z = -21 ∧ z = 3 :=
  ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- Predpostavke `p2_koraki` se dajo izpolniti (1, 2, 3). -/
example := p2_koraki 1 2 3 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 1: (2) − 2 · (1) da −3y − z in 3 − 2 · 6 = −9; ob (1) je (2) enakovredna −3y − z = −9.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p2-prvi
besedilo: »(2) $- 2 \cdot$ (1): $-3y - z = -9$« -/
theorem p2_prvi (x y z : ℝ) : (2 * x - y + z) - 2 * (x + y + z) = -3 * y - z ∧ (3:ℝ) - 2 * 6 = -9 ∧
    ((x + y + z = 6 ∧ 2 * x - y + z = 3) ↔ (x + y + z = 6 ∧ -3 * y - z = -9)) := by
  refine ⟨by ring, by norm_num, ?_⟩
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Primer 2, korak 2: (3) − (1) da y − 2z in 2 − 6 = −4; ob (1) je (3) enakovredna y − 2z = −4.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p2-drugi
besedilo: »(3) $-$ (1): $y - 2z = -4$.« -/
theorem p2_drugi (x y z : ℝ) : (x + 2 * y - z) - (x + y + z) = y - 2 * z ∧ (2:ℝ) - 6 = -4 ∧
    ((x + y + z = 6 ∧ x + 2 * y - z = 2) ↔ (x + y + z = 6 ∧ y - 2 * z = -4)) := by
  refine ⟨by ring, by norm_num, ?_⟩
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Primer 2, korak 3: prvotni sistem je enakovreden sistemu z zamenjanima novima enačbama y − 2z = −4 (pri y
je koeficient 1) in −3y − z = −9.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p2-zamenjava
besedilo: »Novi enačbi zamenjamo, da je pri $y$ koeficient $1$: $y - 2z = -4$ in $-3y - z = -9$.« -/
theorem p2_zamenjava (x y z : ℝ) : (x + y + z = 6 ∧ 2 * x - y + z = 3 ∧ x + 2 * y - z = 2) ↔
    (x + y + z = 6 ∧ 1 * y - 2 * z = -4 ∧ -3 * y - z = -9) := by
  constructor <;> rintro ⟨h1, h2, h3⟩ <;> refine ⟨?_, ?_, ?_⟩ <;> linarith

/-- Primer 2, koraka 5–6: y = −4 + 2·3 = 2, x = 6 − 2 − 3 = 1; preizkus 1 + 2 + 3 = 6, 2·1 − 2 + 3 = 3,
1 + 2·2 − 3 = 2.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p2-nazaj
besedilo: »Nazaj: $y = -4 + 2 \cdot 3 = 2$, $x = 6 - 2 - 3 = 1$.« -/
theorem p2_nazaj : (-4:ℝ) + 2 * 3 = 2 ∧ (6:ℝ) - 2 - 3 = 1 ∧ (1:ℝ) + 2 + 3 = 6 ∧ (2:ℝ) * 1 - 2 + 3 = 3 ∧
    (1:ℝ) + 2 * 2 - 3 = 2 := by norm_num

/-- Primer 2, korak 6: (1, 2, 3) ustreza vsem trem prvotnim enačbam.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p2-preizkus
besedilo: »Preizkus: $1 + 2 + 3 = 6$, $2 \cdot 1 - 2 + 3 = 3$, $1 + 2 \cdot 2 - 3 = 2$.« -/
theorem p2_preizkus : ((1:ℝ), (2:ℝ), (3:ℝ)) ∈ {p : ℝ × ℝ × ℝ | p.1 + p.2.1 + p.2.2 = 6 ∧
    2 * p.1 - p.2.1 + p.2.2 = 3 ∧ p.1 + 2 * p.2.1 - p.2.2 = 2} := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num

/-- Primer 2, korak 7, RACUN: sistem ima natanko rešitev (1, 2, 3).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p2-sistem
besedilo: »Odgovor: rešitev je $(x, y, z) = (1, 2, 3)$.« -/
theorem p2_sistem (x y z : ℝ) :
    (x + y + z = 6 ∧ 2 * x - y + z = 3 ∧ x + 2 * y - z = 2) ↔ (x = 1 ∧ y = 2 ∧ z = 3) := by
  constructor
  · rintro ⟨h1, h2, h3⟩; refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-! ## Primer 3 -/

/-- Pomožno: trenerkin načrt x + y ≤ 10, y < x, y ≥ 2. -/
def nacrt (x y : ℝ) : Prop := x + y ≤ 10 ∧ y < x ∧ y ≥ 2

/-- Primer 3 (formula): vse tri neenačbe načrta so polravnine – x + y ≤ 10 in y ≥ 2 z robom (polno), y < x brez
roba (črtkano) – in možni načrti so njihov presek.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p3-formula
besedilo: »Vsaka neenačba je polravnina; rob polno pri $\le$, $\ge$ in črtkano pri $<$, $>$. Rešitev je presek.« -/
theorem p3_formula : ∃ p₁ n₁ p₂ n₂ p₃ n₃ : ℝ × ℝ, (n₁ ≠ 0 ∧ n₂ ≠ 0 ∧ n₃ ≠ 0) ∧
    ({p : ℝ × ℝ | p.1 + p.2 = 10} = premica p₁ n₁ ∧ {p : ℝ × ℝ | p.2 = p.1} = premica p₂ n₂ ∧
      {p : ℝ × ℝ | p.2 = 2} = premica p₃ n₃) ∧
    ({p : ℝ × ℝ | p.1 + p.2 ≤ 10} = zaprta p₁ n₁ ∧ {p : ℝ × ℝ | p.2 < p.1} = odprta p₂ n₂ ∧
      {p : ℝ × ℝ | p.2 ≥ 2} = zaprta p₃ n₃) ∧
    {p : ℝ × ℝ | nacrt p.1 p.2} = zaprta p₁ n₁ ∩ odprta p₂ n₂ ∩ zaprta p₃ n₃ := by
  obtain ⟨p₁, n₁, h1, e1, -, f1, -⟩ := polravnina_vse 1 1 10 (by norm_num)
  obtain ⟨p₂, n₂, h2, e2, f2, -⟩ := polravnina_vse (-1) 1 0 (by norm_num)
  obtain ⟨p₃, n₃, h3, e3, -, f3, -⟩ := polravnina_vse 0 (-1) (-2) (by norm_num)
  have g1 : {p : ℝ × ℝ | p.1 + p.2 ≤ 10} = zaprta p₁ n₁ := by
    rw [← f1]; ext p; show p.1 + p.2 ≤ 10 ↔ 1 * p.1 + 1 * p.2 ≤ 10; rw [one_mul, one_mul]
  have g2 : {p : ℝ × ℝ | p.2 < p.1} = odprta p₂ n₂ := by
    rw [← f2]; ext p; show p.2 < p.1 ↔ -1 * p.1 + 1 * p.2 < 0; constructor <;> intro h <;> linarith
  have g3 : {p : ℝ × ℝ | p.2 ≥ 2} = zaprta p₃ n₃ := by
    rw [← f3]; ext p; show p.2 ≥ 2 ↔ 0 * p.1 + -1 * p.2 ≤ -2; constructor <;> intro h <;> linarith
  refine ⟨p₁, n₁, p₂, n₂, p₃, n₃, ⟨h1, h2, h3⟩, ⟨?_, ?_, ?_⟩, ⟨g1, g2, g3⟩, ?_⟩
  · rw [← e1]; ext p; show p.1 + p.2 = 10 ↔ 1 * p.1 + 1 * p.2 = 10; rw [one_mul, one_mul]
  · rw [← e2]; ext p; show p.2 = p.1 ↔ -1 * p.1 + 1 * p.2 = 0; constructor <;> intro h <;> linarith
  · rw [← e3]; ext p; show p.2 = 2 ↔ 0 * p.1 + -1 * p.2 = -2; constructor <;> intro h <;> linarith
  · rw [← g1, ← g2, ← g3]; ext p; exact ⟨fun ⟨a, b, c⟩ => ⟨⟨a, b⟩, c⟩, fun ⟨⟨a, b⟩, c⟩ => ⟨a, b, c⟩⟩

/-- Primer 3, korak 1: na robu y = 2 območju pripadajo natanko točke z 2 < x ≤ 8, na robu x + y = 10 natanko
točke s 5 < x ≤ 8 (polna robova), na robu y = x nobena (črtkan rob).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p3-robovi
besedilo: »Robovi: $y = 2$ (polno), $y = x$ (črtkano), $x + y = 10$ (polno).« -/
theorem p3_robovi (x y : ℝ) : ((nacrt x y ∧ y = 2) ↔ (y = 2 ∧ 2 < x ∧ x ≤ 8)) ∧ ¬ (nacrt x y ∧ y = x) ∧
    ((nacrt x y ∧ x + y = 10) ↔ (x + y = 10 ∧ 5 < x ∧ x ≤ 8)) := by
  unfold nacrt
  refine ⟨⟨?_, ?_⟩, ?_, ⟨?_, ?_⟩⟩
  · rintro ⟨⟨h1, h2, h3⟩, h4⟩; exact ⟨h4, by linarith, by linarith⟩
  · rintro ⟨h1, h2, h3⟩; exact ⟨⟨by linarith, by linarith, by linarith⟩, h1⟩
  · rintro ⟨⟨h1, h2, h3⟩, h4⟩; linarith
  · rintro ⟨⟨h1, h2, h3⟩, h4⟩; exact ⟨h4, by linarith, by linarith⟩
  · rintro ⟨h1, h2, h3⟩; exact ⟨⟨by linarith, by linarith, by linarith⟩, h1⟩

/-- Primer 3, korak 2: testni točki (0, 0) za x + y ≤ 10 (0 ≤ 10) in (1, 0) za y < x (0 < 1).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p3-testni
besedilo: »Testne točke: $(0, 0)$ da $0 \le 10$« -/
theorem p3_testni : (0:ℝ) + 0 ≤ 10 ∧ (0:ℝ) < 1 := by norm_num

/-- Primer 3, korak 3, RACUN: oglišča: y = 2, x + y = 10 v (8, 2); y = x, x + y = 10 v (5, 5); y = 2, y = x
v (2, 2); (8, 2) je rešitev, oglišči na črtkanem robu (5, 5), (2, 2) nista.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p3-oglisca
besedilo: »Oglišča: $y = 2$ in $x + y = 10$ se sekata v $(8, 2)$; $y = x$ in $x + y = 10$ v $(5, 5)$; $y = 2$ in $y = x$ v $(2, 2)$. Oglišči na črtkanem robu nista rešitvi.« -/
theorem p3_oglisca (x y : ℝ) : ((y = 2 ∧ x + y = 10) ↔ (x = 8 ∧ y = 2)) ∧
    ((y = x ∧ x + y = 10) ↔ (x = 5 ∧ y = 5)) ∧ ((y = 2 ∧ y = x) ↔ (x = 2 ∧ y = 2)) ∧
    nacrt 8 2 ∧ ¬ nacrt 5 5 ∧ ¬ nacrt 2 2 := by
  refine ⟨⟨fun ⟨h1, h2⟩ => ⟨by linarith, h1⟩, fun ⟨h1, h2⟩ => ⟨h2, by linarith⟩⟩,
    ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩⟩,
    ⟨fun ⟨h1, h2⟩ => ⟨by linarith, h1⟩, fun ⟨h1, h2⟩ => ⟨h2, by linarith⟩⟩, ?_, ?_, ?_⟩ <;>
    norm_num [nacrt]

/-- Primer 3, koraka 4–5: T(5, 3) je rešitev (5 + 3 = 8 ≤ 10, 3 < 5, 3 ≥ 2), (4, 4) ni (4 < 4 ne velja).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p3-tocki
besedilo: »Načrt $(4, 4)$: $4 < 4$ ne velja, točka je na črtkanem robu. Ne ustreza.« -/
theorem p3_tocki : ((5:ℝ) + 3 = 8 ∧ nacrt 5 3) ∧ ¬ nacrt 4 4 := by
  norm_num [nacrt]

/-- Primer 3, korak 4: (5, 3) ustreza vsem trem neenačbam: 5 + 3 = 8 ≤ 10, 3 < 5, 3 ≥ 2.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p3-preizkus
besedilo: »Preizkus s $T(5, 3)$: $5 + 3 = 8 \le 10$, $3 < 5$, $3 \ge 2$. Vse velja« -/
theorem p3_preizkus : nacrt 5 3 ∧ (5:ℝ) + 3 = 8 ∧ (8:ℝ) ≤ 10 ∧ (3:ℝ) < 5 ∧ (3:ℝ) ≥ 2 := by
  norm_num [nacrt]

/-- Primer 3, korak 6: pri y = 5 je pogoj x > 5 in x ≤ 5, kar je nemogoče; v vsakem načrtu je y < 5. Pri y = 4 (celi x)
ustrezata natanko x = 5 in x = 6, zato je 4 največji celi y med načrti s celima x in y.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p3-najvecji-y
besedilo: »Največji $y$: pri $y = 5$ bi moralo veljati $x > 5$ in $x \le 5$, kar ni mogoče. Pri $y = 4$ ustrezata $x = 5$ in $x = 6$.« -/
theorem p3_najvecji_y : (∀ x : ℝ, nacrt x 5 ↔ (x > 5 ∧ x ≤ 5)) ∧ (∀ x y : ℝ, nacrt x y → y < 5) ∧
    (∀ x : ℤ, nacrt x 4 ↔ (x = 5 ∨ x = 6)) ∧ IsGreatest {y : ℤ | ∃ x : ℤ, nacrt x y} 4 := by
  have h5 : ∀ x y : ℝ, nacrt x y → y < 5 := by rintro x y ⟨h1, h2, -⟩; linarith
  refine ⟨fun x => ?_, h5, fun x => ?_, ⟨5, by norm_num [nacrt]⟩, ?_⟩
  · unfold nacrt
    exact ⟨fun ⟨h1, h2, _⟩ => ⟨h2, by linarith⟩, fun ⟨h1, h2⟩ => ⟨by linarith, h1, by norm_num⟩⟩
  · unfold nacrt
    constructor
    · rintro ⟨h1, h2, -⟩
      have h1' : x + 4 ≤ 10 := by exact_mod_cast h1
      have h2' : 4 < x := by exact_mod_cast h2
      omega
    · rintro (rfl | rfl) <;> norm_num
  · rintro y ⟨x, h⟩
    have hy : y < 5 := by exact_mod_cast h5 _ _ h
    omega
/-- Predpostavka trditve `p3_najvecji_y` se da izpolniti (načrt (5, 3)). -/
example := p3_najvecji_y.2.1 5 3 (by norm_num [nacrt])

/-- Konveksna množica vsebuje vsako točko daljice med svojima točkama.
pomozno -/
theorem na_daljici {C : Set (ℝ × ℝ)} (hC : Convex ℝ C) {x₁ y₁ x₂ y₂ : ℝ} (h1 : (x₁, y₁) ∈ C) (h2 : (x₂, y₂) ∈ C)
    (t x y : ℝ) (h0 : 0 ≤ t) (ht : t ≤ 1) (hx : x = (1 - t) * x₁ + t * x₂) (hy : y = (1 - t) * y₁ + t * y₂) :
    (x, y) ∈ C := by
  have := hC h1 h2 (sub_nonneg.mpr ht) h0 (by ring)
  rw [hx, hy]; simpa using this

/-- Vodoravna daljica med točkama konveksne množice leži v njej.
pomozno -/
theorem vodoravno {C : Set (ℝ × ℝ)} (hC : Convex ℝ C) {l r x y : ℝ} (h1 : (l, y) ∈ C) (h2 : (r, y) ∈ C)
    (hl : l ≤ x) (hr : x ≤ r) : (x, y) ∈ C := by
  rcases eq_or_lt_of_le (hl.trans hr) with h | h
  · have : x = l := by linarith
    rw [this]; exact h1
  · have hd : 0 < r - l := by linarith
    have hc : (x - l) / (r - l) * (r - l) = x - l := div_mul_cancel₀ _ hd.ne'
    exact na_daljici hC h1 h2 ((x - l) / (r - l)) x y (div_nonneg (by linarith) hd.le)
      ((div_le_one hd).mpr (by linarith)) (by linear_combination -hc) (by ring)

/-- Primer 3, odgovor: možni načrti so natanko točke trikotnika z oglišči (2, 2), (8, 2), (5, 5) brez stranice na
premici y = x.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p3-trikotnik
besedilo: »območje je trikotnik na risbi brez črtkane stranice« -/
theorem p3_trikotnik : {p : ℝ × ℝ | nacrt p.1 p.2} =
    convexHull ℝ {((2:ℝ), (2:ℝ)), (8, 2), (5, 5)} \ {p | p.2 = p.1} := by
  have hK : Convex ℝ {p : ℝ × ℝ | p.1 + p.2 ≤ 10 ∧ p.2 ≤ p.1 ∧ 2 ≤ p.2} := by
    rintro ⟨x, y⟩ ⟨h1, h2, h3⟩ ⟨u, v⟩ ⟨g1, g2, g3⟩ a b ha hb hab
    simp only at h1 h2 h3 g1 g2 g3
    simp only [Set.mem_ofPred_eq, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    refine ⟨?_, ?_, ?_⟩ <;> nlinarith
  have hH := convex_convexHull ℝ {((2:ℝ), (2:ℝ)), (8, 2), (5, 5)}
  have v1 : ((2:ℝ), (2:ℝ)) ∈ convexHull ℝ {((2:ℝ), (2:ℝ)), (8, 2), (5, 5)} := subset_convexHull ℝ _ (by simp)
  have v2 : ((8:ℝ), (2:ℝ)) ∈ convexHull ℝ {((2:ℝ), (2:ℝ)), (8, 2), (5, 5)} := subset_convexHull ℝ _ (by simp)
  have v3 : ((5:ℝ), (5:ℝ)) ∈ convexHull ℝ {((2:ℝ), (2:ℝ)), (8, 2), (5, 5)} := subset_convexHull ℝ _ (by simp)
  ext ⟨x, y⟩
  constructor
  · rintro ⟨h1, h2, h3⟩
    simp only at h1 h2 h3
    refine ⟨vodoravno hH (l := y) (r := 10 - y) ?_ ?_ h2.le (by linarith), ne_of_lt h2⟩
    · exact na_daljici hH v1 v3 ((y - 2) / 3) y y (by linarith) (by linarith) (by ring) (by ring)
    · exact na_daljici hH v2 v3 ((y - 2) / 3) (10 - y) y (by linarith) (by linarith) (by ring) (by ring)
  · rintro ⟨h, hn⟩
    obtain ⟨h1, h2, h3⟩ := convexHull_min (t := {p : ℝ × ℝ | p.1 + p.2 ≤ 10 ∧ p.2 ≤ p.1 ∧ 2 ≤ p.2}) (by
      rintro p (rfl | rfl | rfl) <;> norm_num) hK h
    exact ⟨h1, lt_of_le_of_ne h2 hn, h3⟩

/-- Primer 3, koraka 6–7: največje celo število ur moči je 4 (pri y ≥ 5 bi moralo biti x > 5 in x ≤ 5);
pri y = 4 ustrezata x = 5 in x = 6.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p3-najvec
besedilo: »največ so $4$ ure moči (na primer s $5$ ali $6$ urami teka)« -/
theorem p3_najvec : IsGreatest {y : ℤ | ∃ x : ℝ, nacrt x y} 4 ∧ nacrt 5 4 ∧ nacrt 6 4 := by
  refine ⟨⟨⟨5, by norm_num [nacrt]⟩, ?_⟩, by norm_num [nacrt], by norm_num [nacrt]⟩
  rintro y ⟨x, h1, h2, h3⟩
  by_contra hy
  have h5 : (5:ℤ) ≤ y := by omega
  have : (5:ℝ) ≤ y := by exact_mod_cast h5
  linarith

/-! ## Primer 4 -/

/-- Primer 4, koraka 1–2: druga − 2·prva in tretja − 4·prva dasta 3y − 3z = 3, torej y − z = 1 (dvakrat);
razlika je 0 = 0.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p4-koraki
besedilo: »Druga minus dvakratnik prve: $3y - 3z = 3$, torej $y - z = 1$.« -/
theorem p4_koraki (x y z : ℝ) (h1 : x - y + z = 1) (h2 : 2 * x + y - z = 5) (h3 : 4 * x - y + z = 7) :
    3 * y - 3 * z = 3 ∧ y - z = 1 ∧ (4 * x - y + z) - 4 * (x - y + z) = 3 ∧
      (4 * x - y + z - 4 * (x - y + z)) - (2 * x + y - z - 2 * (x - y + z)) = 0 :=
  ⟨by linarith, by linarith, by rw [h3, h1]; norm_num, by ring⟩

/-- Predpostavke `p4_koraki` se dajo izpolniti (2, 1, 0). -/
example := p4_koraki 2 1 0 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, korak 2: tretja − 4 · prva da 3y − 3z in 7 − 4 · 1 = 3; ob prvi enačbi je tretja enakovredna
3y − 3z = 3, ta pa y − z = 1.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p4-tretja
besedilo: »Tretja minus štirikratnik prve: $3y - 3z = 3$, torej spet $y - z = 1$.« -/
theorem p4_tretja (x y z : ℝ) : (4 * x - y + z) - 4 * (x - y + z) = 3 * y - 3 * z ∧ (7:ℝ) - 4 * 1 = 3 ∧
    ((x - y + z = 1 ∧ 4 * x - y + z = 7) ↔ (x - y + z = 1 ∧ 3 * y - 3 * z = 3)) ∧
    (3 * y - 3 * z = 3 ↔ y - z = 1) := by
  refine ⟨by ring, by norm_num, ?_, fun h => by linarith, fun h => by linarith⟩
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Primer 4, Premisli, RACUN: rešitve so natanko (2, 1 + t, t), t ∈ ℝ (x = 1 + y − z = 2);
2 − (1 + t) + t = 1, 2·2 + (1 + t) − t = 5, 4·2 − (1 + t) + t = 7.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p4-sistem
besedilo: »Rešitve so $(2, 1 + t, t)$ za vsak realni $t$« -/
theorem p4_sistem (x y z : ℝ) :
    (x - y + z = 1 ∧ 2 * x + y - z = 5 ∧ 4 * x - y + z = 7) ↔ ∃ t : ℝ, x = 2 ∧ y = 1 + t ∧ z = t := by
  constructor
  · rintro ⟨h1, h2, h3⟩; exact ⟨z, by linarith, by linarith, rfl⟩
  · rintro ⟨t, rfl, rfl, rfl⟩; refine ⟨?_, ?_, ?_⟩ <;> ring

/-- Primer 4, Premisli: (2, 1, 0) in (2, 2, 1) sta rešitvi; preizkus 2 − 1 + 0 = 1, 4 + 1 − 0 = 5,
8 − 1 + 0 = 7.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#p4-preizkus
besedilo: »Preizkus z $(2, 1, 0)$: $2 - 1 + 0 = 1$, $4 + 1 - 0 = 5$, $8 - 1 + 0 = 7$.« -/
theorem p4_preizkus : ((2:ℝ) - 1 + 0 = 1 ∧ (4:ℝ) + 1 - 0 = 5 ∧ (8:ℝ) - 1 + 0 = 7) ∧
    ((2:ℝ) - 2 + 1 = 1 ∧ (2:ℝ) * 2 + 2 - 1 = 5 ∧ (4:ℝ) * 2 - 2 + 1 = 7) := by norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake 1: trikratnik prve enačbe x + y + z = 30 je 3x + 3y + 3z = 90 (tudi desna stran).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#napaka-desna
besedilo: »trikratnik prve je $3x + 3y + 3z = 90$« -/
theorem napaka_desna (x y z : ℝ) : 3 * (x + y + z) = 3 * x + 3 * y + 3 * z ∧ (3:ℝ) * 30 = 90 :=
  ⟨by ring, by norm_num⟩

/-- Pogoste napake 2: odstranjevanje y iz (3) tekme s pomočjo prve enačbe vrne x: (3) − (1) = −x − 3z.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#napaka-prva
besedilo: »nekdo $y$ iz tretje odstrani s pomočjo prve enačbe. Tako se $x$ vrne.« -/
theorem napaka_prva (x y z : ℝ) : (y - 2 * z) - (x + y + z) = -x - 3 * z := by ring

/-- Pogoste napake 4: sistem x > −2 in x ≤ 4 zahteva oboje, rešitev je presek (−2, 4]; unija bi bila vsa realna
števila, presek pa ni.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#napaka-unija
besedilo: »Pri $x > -2$ in $x \le 4$ ni rešitev »vsa števila«. Sistem zahteva oba pogoja hkrati, zato vzamemo presek $(-2, 4]$.« -/
theorem napaka_unija : {x : ℝ | x > -2 ∧ x ≤ 4} = {x : ℝ | x > -2} ∩ {x | x ≤ 4} ∧
    {x : ℝ | x > -2} ∩ {x | x ≤ 4} = Set.Ioc (-2) 4 ∧ {x : ℝ | x > -2} ∪ {x | x ≤ 4} = Set.univ ∧
    {x : ℝ | x > -2 ∧ x ≤ 4} ≠ Set.univ := by
  refine ⟨rfl, rfl, ?_, ?_⟩
  · ext x
    refine ⟨fun _ => trivial, fun _ => ?_⟩
    rcases le_or_gt x 4 with h | h
    · exact Or.inr h
    · exact Or.inl (show x > -2 by linarith)
  · intro h
    have h5 : (5:ℝ) ∈ {x : ℝ | x > -2 ∧ x ≤ 4} := by rw [h]; trivial
    have : (5:ℝ) ≤ 4 := h5.2
    norm_num at this

/-- Pogoste napake 5: 2x − y > 4 ⇔ y < 2x − 4 (pod premico, čeprav je znak >).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#napaka-polravnina
besedilo: »Pri $2x - y > 4$ znak $>$ ne pomeni »nad premico«« -/
theorem napaka_polravnina (x y : ℝ) : 2 * x - y > 4 ↔ y < 2 * x - 4 :=
  ⟨fun h => by linarith, fun h => by linarith⟩

/-! ## Za maturo -/

/-- Naloga 1 a), koraki 1–3: (2) − 2·(1): −3y − 3z = −3, y + z = 1; (3) − 3·(1): −y − 7z = −13, y + 7z = 13;
razlika 6z = 12.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m1-koraki
besedilo: »Od druge nove enačbe odštejemo prvo: $6z = 12$.« -/
theorem m1_koraki (x y z : ℝ) (h1 : x + y + 2 * z = 6) (h2 : 2 * x - y + z = 9) (h3 : 3 * x + 2 * y - z = 5) :
    -3 * y - 3 * z = -3 ∧ y + z = 1 ∧ -y - 7 * z = -13 ∧ y + 7 * z = 13 ∧ 6 * z = 12 :=
  ⟨by linarith, by linarith, by linarith, by linarith, by linarith⟩

/-- Predpostavke `m1_koraki` se dajo izpolniti (3, −1, 2). -/
example := m1_koraki 3 (-1) 2 (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 1 a), korak 1: (2) − 2 · (1): −3y − 3z = −3 (9 − 2 · 6 = −3), kar je y + z = 1.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m1-prvi
besedilo: »a) (2) $- 2 \cdot$ (1): $-3y - 3z = -3$, torej $y + z = 1$.« -/
theorem m1_prvi (x y z : ℝ) : (2 * x - y + z) - 2 * (x + y + 2 * z) = -3 * y - 3 * z ∧ (9:ℝ) - 2 * 6 = -3 ∧
    ((x + y + 2 * z = 6 ∧ 2 * x - y + z = 9) ↔ (x + y + 2 * z = 6 ∧ -3 * y - 3 * z = -3)) ∧
    (-3 * y - 3 * z = -3 ↔ y + z = 1) := by
  refine ⟨by ring, by norm_num, ?_, fun h => by linarith, fun h => by linarith⟩
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Naloga 1 a), korak 2: (3) − 3 · (1): −y − 7z = −13 (5 − 3 · 6 = −13), kar je y + 7z = 13.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m1-drugi
besedilo: »a) (3) $- 3 \cdot$ (1): $-y - 7z = -13$, torej $y + 7z = 13$.« -/
theorem m1_drugi (x y z : ℝ) : (3 * x + 2 * y - z) - 3 * (x + y + 2 * z) = -y - 7 * z ∧ (5:ℝ) - 3 * 6 = -13 ∧
    ((x + y + 2 * z = 6 ∧ 3 * x + 2 * y - z = 5) ↔ (x + y + 2 * z = 6 ∧ -y - 7 * z = -13)) ∧
    (-y - 7 * z = -13 ↔ y + 7 * z = 13) := by
  refine ⟨by ring, by norm_num, ?_, fun h => by linarith, fun h => by linarith⟩
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Naloga 1 a), RACUN: y + z = 1, y + 7z = 13 ⇔ y = −1, z = 2.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m1-dve
besedilo: »Vstavljanje nazaj: $z = 2$, $y = 1 - 2 = -1$« -/
theorem m1_dve (y z : ℝ) : (y + z = 1 ∧ y + 7 * z = 13) ↔ (y = -1 ∧ z = 2) := by
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Naloga 1 a), koraki 4–5: z = 2, y = 1 − 2 = −1, x = 6 − (−1) − 2·2 = 3; preizkus 3 − 1 + 4 = 6,
6 + 1 + 2 = 9, 9 − 2 − 2 = 5.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m1-nazaj
besedilo: »Preizkus: $3 - 1 + 4 = 6$, $6 + 1 + 2 = 9$, $9 - 2 - 2 = 5$.« -/
theorem m1_nazaj : (1:ℝ) - 2 = -1 ∧ (6:ℝ) - (-1) - 2 * 2 = 3 ∧ (3:ℝ) - 1 + 4 = 6 ∧ (6:ℝ) + 1 + 2 = 9 ∧
    (9:ℝ) - 2 - 2 = 5 := by norm_num

/-- Naloga 1 a), RACUN: sistem ima natanko rešitev (3, −1, 2).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m1-sistem
besedilo: »a) $(x, y, z) = (3, -1, 2)$« -/
theorem m1_sistem (x y z : ℝ) :
    (x + y + 2 * z = 6 ∧ 2 * x - y + z = 9 ∧ 3 * x + 2 * y - z = 5) ↔ (x = 3 ∧ y = -1 ∧ z = 2) := by
  constructor
  · rintro ⟨h1, h2, h3⟩; refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-- Naloga 1 b), korak 6: (1) in (2) ostaneta, zato ob (1) enačba (2) spet pomeni y + z = 1.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m1-b-prvi
besedilo: »b) Prvi korak ostane enak: (2) $- 2 \cdot$ (1) da $y + z = 1$.« -/
theorem m1_b_prvi (x y z : ℝ) (h1 : x + y + 2 * z = 6) :
    (2 * x - y + z = 9 ↔ y + z = 1) ∧ (2 * x - y + z) - 2 * (x + y + 2 * z) = -3 * (y + z) ∧
      (9:ℝ) - 2 * 6 = -3 * 1 :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, by ring, by norm_num⟩

/-- Predpostavka `m1_b_prvi` se da izpolniti (5, 1, 0). -/
example := m1_b_prvi 5 1 0 (by norm_num)

/-- Naloga 1 b), korak 7: nova tretja − 3·(1): 3x + 3z − 3x − 3y − 6z = −3y − 3z, 15 − 18 = −3.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m1-b-korak
besedilo: »$3x + 3z - 3x - 3y - 6z = 15 - 18$, torej $-3y - 3z = -3$« -/
theorem m1_b_korak (x y z : ℝ) : 3 * x + 3 * z - 3 * x - 3 * y - 6 * z = -3 * y - 3 * z ∧ (15:ℝ) - 18 = -3 :=
  ⟨by ring, by norm_num⟩

/-- Naloga 1 b), RACUN: novi sistem ima natanko rešitve (5 − t, 1 − t, t), t ∈ ℝ
(x = 6 − (1 − t) − 2t = 5 − t); pri t = 2 dobimo (3, −1, 2).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m1-b
besedilo: »rešitve so $(5 - t, 1 - t, t)$ za vsak realni $t$« -/
theorem m1_b (x y z : ℝ) :
    (x + y + 2 * z = 6 ∧ 2 * x - y + z = 9 ∧ 3 * x + 3 * z = 15) ↔
      ∃ t : ℝ, x = 5 - t ∧ y = 1 - t ∧ z = t := by
  constructor
  · rintro ⟨h1, h2, h3⟩; exact ⟨z, by linarith, by linarith, rfl⟩
  · rintro ⟨t, rfl, rfl, rfl⟩; refine ⟨?_, ?_, ?_⟩ <;> ring

/-- Naloga 1 b), RACUN: 6 − (1 − t) − 2t = 5 − t; (5 − t) + (1 − t) + 2t = 6; 2(5 − t) − (1 − t) + t = 9;
3(5 − t) + 3t = 15; pri t = 2 je trojka (3, −1, 2).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m1-b-preizkus
besedilo: »Preizkus v novi tretji enačbi: $3(5 - t) + 3t = 15$.« -/
theorem m1_b_preizkus (t : ℝ) : 6 - (1 - t) - 2 * t = 5 - t ∧ (5 - t) + (1 - t) + 2 * t = 6 ∧
    2 * (5 - t) - (1 - t) + t = 9 ∧ 3 * (5 - t) + 3 * t = 15 ∧
    ((5:ℝ) - 2 = 3 ∧ (1:ℝ) - 2 = -1) :=
  ⟨by ring, by ring, by ring, by ring, by norm_num⟩

/-- Naloga 1 b), korak 9: z z = t enačbi y + z = 1 in x + y + 2z = 6 dasta natanko y = 1 − t in
x = 6 − y − 2z = 6 − (1 − t) − 2t = 5 − t.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m1-b-parameter
besedilo: »b) Izberemo $z = t$: $y = 1 - t$ in $x = 6 - y - 2z = 6 - (1 - t) - 2t = 5 - t$.« -/
theorem m1_b_parameter (x y z t : ℝ) (hz : z = t) : ((y + z = 1 ∧ x + y + 2 * z = 6) ↔
      (y = 1 - t ∧ x = 6 - y - 2 * z)) ∧
    ((y = 1 - t ∧ x = 6 - y - 2 * z) ↔ (y = 1 - t ∧ x = 6 - (1 - t) - 2 * t)) ∧
    6 - (1 - t) - 2 * t = 5 - t := by
  subst hz
  refine ⟨?_, ?_, by ring⟩ <;> constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Predpostavka `m1_b_parameter` se da izpolniti (t = 2). -/
example := m1_b_parameter 3 (-1) 2 2 rfl

/-- Naloga 1 b), korak 8: novi sistem ima neskončno mnogo rešitev.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m1-b-neskoncno
besedilo: »zato ima sistem neskončno mnogo rešitev« -/
theorem m1_b_neskoncno :
    Set.Infinite {p : ℝ × ℝ × ℝ | p.1 + p.2.1 + 2 * p.2.2 = 6 ∧ 2 * p.1 - p.2.1 + p.2.2 = 9 ∧
      3 * p.1 + 3 * p.2.2 = 15} := by
  refine Set.infinite_of_injective_forall_mem (f := fun t : ℝ => (5 - t, 1 - t, t)) ?_ ?_
  · intro a b h
    exact (Prod.ext_iff.mp (Prod.ext_iff.mp h).2).2
  · intro t
    exact (m1_b _ _ _).mpr ⟨t, rfl, rfl, rfl⟩

/-- Pomožno: pogoji stojnice x + y ≤ 9, 2x + y ≤ 14, y ≥ 2, x > 0. -/
def stojnica (x y : ℝ) : Prop := x + y ≤ 9 ∧ 2 * x + y ≤ 14 ∧ y ≥ 2 ∧ x > 0

/-- Pomožno: vrsta pladnja. -/
inductive Pladenj | pecivo | sendvici
  deriving DecidableEq

/-- Pomožno: ure dela za pladenj. -/
def ure : Pladenj → ℕ
  | .pecivo => 2
  | .sendvici => 1

/-- Naloga 2 a), 1. korak: za seznam pladnjev z x pladnji peciva in y sendvičev je največ 9 pladnjev isto kot
x + y ≤ 9, največ 14 ur dela isto kot 2x + y ≤ 14.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m2-a-pladnji
besedilo: »a) Pladnji: $x + y \le 9$. Ure dela: $2x + y \le 14$.« -/
theorem m2_a_pladnji (L : List Pladenj) :
    (L.length ≤ 9 ↔ L.count .pecivo + L.count .sendvici ≤ 9) ∧
    ((L.map ure).sum ≤ 14 ↔ 2 * L.count .pecivo + L.count .sendvici ≤ 14) := by
  have h1 : L.length = L.count .pecivo + L.count .sendvici := by
    induction L with
    | nil => rfl
    | cons a L ih => cases a <;> simp at ih ⊢ <;> omega
  have h2 : (L.map ure).sum = 2 * L.count .pecivo + L.count .sendvici := by
    clear h1
    induction L with
    | nil => rfl
    | cons a L ih => cases a <;> simp [ure] at ih ⊢ <;> omega
  rw [h1, h2]; exact ⟨Iff.rfl, Iff.rfl⟩

/-- Naloga 2 a), 2. korak: vsaj 2 pladnja sendvičev je y ≥ 2, »peciva več kot nič« (vsaj en pladenj je s pecivom) je
x > 0; z omejitvama pladnjev in ur so to natanko pogoji stojnice.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m2-a-sendvici
besedilo: »a) Sendviči: $y \ge 2$. Pecivo: $x > 0$.« -/
theorem m2_a_sendvici (L : List Pladenj) : (Pladenj.pecivo ∈ L ↔ L.count .pecivo > 0) ∧
    ((L.length ≤ 9 ∧ (L.map ure).sum ≤ 14 ∧ L.count .sendvici ≥ 2 ∧ Pladenj.pecivo ∈ L) ↔
      stojnica (L.count .pecivo) (L.count .sendvici)) := by
  refine ⟨List.count_pos_iff.symm, ?_⟩
  rw [(m2_a_pladnji L).1, (m2_a_pladnji L).2, ← List.count_pos_iff]
  unfold stojnica
  constructor
  · rintro ⟨h1, h2, h3, h4⟩; exact ⟨by exact_mod_cast h1, by exact_mod_cast h2, by exact_mod_cast h3,
      by exact_mod_cast h4⟩
  · rintro ⟨h1, h2, h3, h4⟩; exact ⟨by exact_mod_cast h1, by exact_mod_cast h2, by exact_mod_cast h3,
      by exact_mod_cast h4⟩

/-- Naloga 2 b): točke na robovih: (0, 9), (9, 0) na x + y = 9; (7, 0), (6, 2) na 2x + y = 14; (0, 0) ustreza
x + y ≤ 9 in 2x + y ≤ 14; točke roba x = 0 niso rešitve (črtkano), točke na ostalih robovih so lahko.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m2-b
besedilo: »Robovi so premice $x + y = 9$ (skozi $(0, 9)$ in $(9, 0)$), $2x + y = 14$ (skozi $(7, 0)$ in $(6, 2)$)« -/
theorem m2_b (y : ℝ) : ((0:ℝ) + 9 = 9 ∧ (9:ℝ) + 0 = 9 ∧ (2:ℝ) * 7 + 0 = 14 ∧ (2:ℝ) * 6 + 2 = 14) ∧
    ((0:ℝ) + 0 ≤ 9 ∧ (2:ℝ) * 0 + 0 ≤ 14) ∧ ¬ stojnica 0 y ∧ stojnica 6 2 ∧ stojnica 5 4 := by
  refine ⟨by norm_num, by norm_num, fun h => absurd h.2.2.2 (lt_irrefl 0), ?_, ?_⟩ <;>
    norm_num [stojnica]

/-- Naloga 2 b), korak 4: (0, 0) ustreza x + y ≤ 9 in 2x + y ≤ 14; ti polravnini ležita navpično pod (in na)
premicama, y ≥ 2 nad (in na) premico y = 2, x > 0 pa desno od osi y.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m2-b-strani
besedilo: »b) Testna točka $(0, 0)$ ustreza neenačbama $x + y \le 9$ in $2x + y \le 14$, zato sta to polravnini pod premicama. Neenačbi $y \ge 2$ ustrezajo točke nad premico $y = 2$, neenačbi $x > 0$ pa točke desno od osi $y$.« -/
theorem m2_b_strani (x y : ℝ) : ((0:ℝ) + 0 ≤ 9 ∧ (2:ℝ) * 0 + 0 ≤ 14) ∧
    (x + y ≤ 9 ↔ ∃ v, x + v = 9 ∧ y ≤ v) ∧ (2 * x + y ≤ 14 ↔ ∃ v, 2 * x + v = 14 ∧ y ≤ v) ∧
    (y ≥ 2 ↔ ∃ s, 0 ≤ s ∧ (x, y) = (x, 2 + s)) ∧ (x > 0 ↔ ∃ s, 0 < s ∧ (x, y) = (0 + s, y)) := by
  refine ⟨by norm_num, ⟨fun h => ⟨9 - x, by ring, by linarith⟩, fun ⟨v, h1, h2⟩ => by linarith⟩,
    ⟨fun h => ⟨14 - 2 * x, by ring, by linarith⟩, fun ⟨v, h1, h2⟩ => by linarith⟩,
    ⟨fun h => ⟨y - 2, by linarith, by rw [add_sub_cancel]⟩, ?_⟩,
    ⟨fun h => ⟨x, h, by rw [zero_add]⟩, ?_⟩⟩
  · rintro ⟨s, hs, h⟩
    have : y = 2 + s := congrArg Prod.snd h
    linarith
  · rintro ⟨s, hs, h⟩
    have : x = 0 + s := congrArg Prod.fst h
    linarith

/-- Naloga 2 b), korak 5: območje rešitev je presek štirih polravnin in je natanko štirikotnik z oglišči (0, 2),
(6, 2), (5, 4), (0, 9) brez stranice na osi y (tam rob ni rešitev).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m2-b-presek
besedilo: »b) Območje rešitev je presek: štirikotnik med osjo $y$, premico $y = 2$ in premicama $2x + y = 14$ ter $x + y = 9$.« -/
theorem m2_b_presek : {p : ℝ × ℝ | stojnica p.1 p.2} =
      {p | p.1 + p.2 ≤ 9} ∩ {p | 2 * p.1 + p.2 ≤ 14} ∩ {p | p.2 ≥ 2} ∩ {p | p.1 > 0} ∧
    {p : ℝ × ℝ | stojnica p.1 p.2} =
      convexHull ℝ {((0:ℝ), (2:ℝ)), (6, 2), (5, 4), (0, 9)} \ {p | p.1 = 0} := by
  constructor
  · ext p; exact ⟨fun ⟨a, b, c, d⟩ => ⟨⟨⟨a, b⟩, c⟩, d⟩, fun ⟨⟨⟨a, b⟩, c⟩, d⟩ => ⟨a, b, c, d⟩⟩
  have hK : Convex ℝ {p : ℝ × ℝ | p.1 + p.2 ≤ 9 ∧ 2 * p.1 + p.2 ≤ 14 ∧ 2 ≤ p.2 ∧ 0 ≤ p.1} := by
    rintro ⟨x, y⟩ ⟨h1, h2, h3, h4⟩ ⟨u, v⟩ ⟨g1, g2, g3, g4⟩ a b ha hb hab
    simp only at h1 h2 h3 h4 g1 g2 g3 g4
    simp only [Set.mem_ofPred_eq, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    refine ⟨?_, ?_, ?_, ?_⟩ <;> nlinarith
  have hH := convex_convexHull ℝ {((0:ℝ), (2:ℝ)), (6, 2), (5, 4), (0, 9)}
  have hv : ∀ p ∈ ({((0:ℝ), (2:ℝ)), (6, 2), (5, 4), (0, 9)} : Set (ℝ × ℝ)),
      p ∈ convexHull ℝ {((0:ℝ), (2:ℝ)), (6, 2), (5, 4), (0, 9)} := fun p hp => subset_convexHull ℝ _ hp
  have v1 := hv (0, 2) (by simp)
  have v2 := hv (6, 2) (by simp)
  have v3 := hv (5, 4) (by simp)
  have v4 := hv (0, 9) (by simp)
  ext ⟨x, y⟩
  constructor
  · rintro ⟨h1, h2, h3, h4⟩
    simp only at h1 h2 h3 h4
    have hl := na_daljici hH v1 v4 ((y - 2) / 7) 0 y (by linarith) (by linarith) (by ring) (by ring)
    refine ⟨?_, ne_of_gt h4⟩
    rcases le_total y 4 with h | h
    · exact vodoravno hH hl (na_daljici hH v2 v3 ((y - 2) / 2) (7 - y / 2) y (by linarith) (by linarith)
        (by ring) (by ring)) h4.le (by linarith)
    · exact vodoravno hH hl (na_daljici hH v3 v4 ((y - 4) / 5) (9 - y) y (by linarith) (by linarith)
        (by ring) (by ring)) h4.le (by linarith)
  · rintro ⟨h, hn⟩
    obtain ⟨h1, h2, h3, h4⟩ := convexHull_min
      (t := {p : ℝ × ℝ | p.1 + p.2 ≤ 9 ∧ 2 * p.1 + p.2 ≤ 14 ∧ 2 ≤ p.2 ∧ 0 ≤ p.1}) (by
      rintro p (rfl | rfl | rfl | rfl) <;> norm_num) hK h
    exact ⟨h1, h2, h3, lt_of_le_of_ne h4 (Ne.symm hn)⟩

/-- Naloga 2 c), RACUN: oglišča: x + y = 9, 2x + y = 14 ⇔ (5, 4); 2x + y = 14, y = 2 ⇔ (6, 2); y = 2, x = 0
da (0, 2); x + y = 9, x = 0 da (0, 9); (0, 2) in (0, 9) nista rešitvi.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m2-c
besedilo: »Odgovor: oglišča so $(0, 2)$, $(6, 2)$, $(5, 4)$ in $(0, 9)$, pri čemer $(0, 2)$ in $(0, 9)$ nista rešitvi« -/
theorem m2_c (x y : ℝ) : ((x + y = 9 ∧ 2 * x + y = 14) ↔ (x = 5 ∧ y = 4)) ∧
    ((2 * x + y = 14 ∧ y = 2) ↔ (x = 6 ∧ y = 2)) ∧ ((y = 2 ∧ x = 0) ↔ (x = 0 ∧ y = 2)) ∧
    ((x + y = 9 ∧ x = 0) ↔ (x = 0 ∧ y = 9)) ∧ ¬ stojnica 0 2 ∧ ¬ stojnica 0 9 := by
  refine ⟨⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩⟩,
    ⟨fun ⟨h1, h2⟩ => ⟨by linarith, h2⟩, fun ⟨h1, h2⟩ => ⟨by linarith, h2⟩⟩,
    ⟨fun ⟨h1, h2⟩ => ⟨h2, h1⟩, fun ⟨h1, h2⟩ => ⟨h2, h1⟩⟩,
    ⟨fun ⟨h1, h2⟩ => ⟨h2, by linarith⟩, fun ⟨h1, h2⟩ => ⟨by linarith, h1⟩⟩,
    fun h => absurd h.2.2.2 (lt_irrefl 0), fun h => absurd h.2.2.2 (lt_irrefl 0)⟩

/-- Naloga 2 c), korak 6: razlika enačb je x = 5 (14 − 9 = 5), nato y = 4; robova se sekata natanko v (5, 4).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m2-c-prvo
besedilo: »c) $x + y = 9$ in $2x + y = 14$: odštejemo, $x = 5$, $y = 4$; oglišče $(5, 4)$.« -/
theorem m2_c_prvo (x y : ℝ) : (2 * x + y) - (x + y) = x ∧ (14:ℝ) - 9 = 5 ∧ (5 + y = 9 ↔ y = 4) ∧
    {p : ℝ × ℝ | p.1 + p.2 = 9 ∧ 2 * p.1 + p.2 = 14} = {(5, 4)} := by
  refine ⟨by ring, by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩
  ext ⟨u, v⟩
  rw [Set.mem_singleton_iff, Prod.mk.injEq]
  exact (m2_c u v).1

/-- Naloga 2 c), korak 7: preostala presečišča robov so natanko (6, 2), (0, 2) in (0, 9).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m2-c-ostala
besedilo: »c) $2x + y = 14$ in $y = 2$ da $(6, 2)$; $y = 2$ in $x = 0$ da $(0, 2)$; $x + y = 9$ in $x = 0$ da $(0, 9)$.« -/
theorem m2_c_ostala : {p : ℝ × ℝ | 2 * p.1 + p.2 = 14 ∧ p.2 = 2} = {(6, 2)} ∧
    {p : ℝ × ℝ | p.2 = 2 ∧ p.1 = 0} = {(0, 2)} ∧ {p : ℝ × ℝ | p.1 + p.2 = 9 ∧ p.1 = 0} = {(0, 9)} := by
  refine ⟨?_, ?_, ?_⟩ <;> ext ⟨u, v⟩ <;> rw [Set.mem_singleton_iff, Prod.mk.injEq]
  · exact (m2_c u v).2.1
  · exact (m2_c u v).2.2.1
  · exact (m2_c u v).2.2.2.1

/-- Naloga 2 c), korak 8: (0, 2) in (0, 9) ležita na robu x = 0, ki ne pripada območju (nobena točka z x = 0 ni
rešitev), zato nista rešitvi; (6, 2) in (5, 4) sta.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m2-c-crtkan
besedilo: »c) Oglišči $(0, 2)$ in $(0, 9)$ ležita na črtkanem robu $x = 0$, zato nista rešitvi.« -/
theorem m2_c_crtkan : (∀ y, ¬ stojnica 0 y) ∧ ((0:ℝ), (2:ℝ)) ∈ {p : ℝ × ℝ | p.1 = 0} ∧
    ((0:ℝ), (9:ℝ)) ∈ {p : ℝ × ℝ | p.1 = 0} ∧ ¬ stojnica 0 2 ∧ ¬ stojnica 0 9 ∧ stojnica 6 2 ∧ stojnica 5 4 := by
  have h : ∀ y, ¬ stojnica 0 y := fun y h => lt_irrefl _ h.2.2.2
  refine ⟨h, rfl, rfl, h 2, h 9, ?_, ?_⟩ <;> norm_num [stojnica]

/-- Naloga 2 d): (5, 3) je rešitev (5 + 3 = 8 ≤ 9, 10 + 3 = 13 ≤ 14, 3 ≥ 2, 5 > 0).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m2-d-tocka
besedilo: »Točka $(5, 3)$: $5 + 3 = 8 \le 9$, $10 + 3 = 13 \le 14$, $3 \ge 2$, $5 > 0$. Vse velja, tak načrt je mogoč.« -/
theorem m2_d_tocka : (5:ℝ) + 3 = 8 ∧ (2:ℝ) * 5 + 3 = 10 + 3 ∧ (10:ℝ) + 3 = 13 ∧ stojnica 5 3 := by
  norm_num [stojnica]

/-- Naloga 2 d), korak 10: pri x = 4 je 4 + y ≤ 9 ⇔ y ≤ 5, 8 + y ≤ 14 ⇔ y ≤ 6; oboje hkrati je y ≤ 5. Vsi pogoji
skupaj dajo 2 ≤ y ≤ 5, y = 5 pogoj y ≥ 2 izpolni.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m2-d-pogoja
besedilo: »d) Pri $x = 4$: $4 + y \le 9$ da $y \le 5$, $8 + y \le 14$ da $y \le 6$. Obe hkrati veljata za $y \le 5$; pogoj $y \ge 2$ je izpolnjen.« -/
theorem m2_d_pogoja (y : ℝ) : (4 + y ≤ 9 ↔ y ≤ 5) ∧ (8 + y ≤ 14 ↔ y ≤ 6) ∧
    ((4 + y ≤ 9 ∧ 8 + y ≤ 14) ↔ y ≤ 5) ∧ (stojnica 4 y ↔ (2 ≤ y ∧ y ≤ 5)) ∧ (5:ℝ) ≥ 2 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith [h.1], fun h => ⟨by linarith, by linarith⟩⟩, ?_, by norm_num⟩
  unfold stojnica
  exact ⟨fun ⟨h1, _, h3, _⟩ => ⟨h3, by linarith⟩, fun ⟨h1, h2⟩ => ⟨by linarith, by linarith, h1, by norm_num⟩⟩

/-- Naloga 2 d), RACUN: pri x = 4: 4 + y ≤ 9 ⇔ y ≤ 5, 8 + y ≤ 14 ⇔ y ≤ 6; največ y je 5.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#m2-d-najvec
besedilo: »pri $4$ pladnjih peciva lahko pripravijo največ $5$ pladnjev sendvičev« -/
theorem m2_d_najvec : (∀ y : ℝ, (4 + y ≤ 9 ↔ y ≤ 5) ∧ (8 + y ≤ 14 ↔ y ≤ 6)) ∧
    IsGreatest {y : ℝ | stojnica 4 y} 5 := by
  refine ⟨fun y => ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩⟩,
    ⟨by norm_num [stojnica], ?_⟩⟩
  rintro y ⟨h1, _, _, _⟩
  linarith

/-! ## Preveri se -/

/-- Preveri se 1: trikotni sistem x + y + z = 4, y − z = 1, 2z = 6 ima natanko rešitev z = 3 (nato y = 4,
x = −3).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#preveri-1
besedilo: »Iz $2z = 6$ takoj sledi $z = 3$.« -/
theorem preveri_1 (x y z : ℝ) : (x + y + z = 4 ∧ y - z = 1 ∧ 2 * z = 6) ↔ (x = -3 ∧ y = 4 ∧ z = 3) := by
  constructor
  · rintro ⟨h1, h2, h3⟩; refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-- Preveri se 3: pri y ≤ x namesto y < x se stran ne spremeni (testna točka (3, 1) ustreza obema), (3, 3)
pa postane rešitev; vsaka rešitev starega sistema je rešitev novega.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#preveri-3
besedilo: »pri $\le$ je točka $(3, 3)$ rešitev, pri $<$ ni« -/
theorem preveri_3 : ((1:ℝ) ≥ 1 ∧ (1:ℝ) < 3 ∧ (3:ℝ) ≤ 5) ∧ ((1:ℝ) ≥ 1 ∧ (1:ℝ) ≤ 3 ∧ (3:ℝ) ≤ 5) ∧
    ((3:ℝ) ≥ 1 ∧ (3:ℝ) ≤ 3 ∧ (3:ℝ) ≤ 5) ∧ ¬ ((3:ℝ) < 3) ∧
    (∀ x y : ℝ, (y ≥ 1 ∧ y < x ∧ x ≤ 5) → (y ≥ 1 ∧ y ≤ x ∧ x ≤ 5)) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun x y ⟨h1, h2, h3⟩ => ⟨h1, h2.le, h3⟩⟩

/-- Predpostavke `preveri_3` se dajo izpolniti. -/
example := preveri_3.2.2.2.2 3 1 (by norm_num)

/-- Preveri se 3, napačen odgovor »cela polravnina y ≤ x«: rešitev je presek vseh treh pogojev; (0, 0) in (6, 2)
ustrezata y ≤ x, rešitvi pa nista, ker kršita y ≥ 1 oziroma x ≤ 5.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#preveri-3-polravnina
besedilo: »Ostala dva pogoja še vedno veljata; rešitev je presek vseh treh.« -/
theorem preveri_3_polravnina : {p : ℝ × ℝ | p.2 ≥ 1 ∧ p.2 ≤ p.1 ∧ p.1 ≤ 5} =
      {p | p.2 ≥ 1} ∩ {p | p.2 ≤ p.1} ∩ {p | p.1 ≤ 5} ∧
    ((0:ℝ) ≤ 0 ∧ ¬ ((0:ℝ) ≥ 1)) ∧ ((2:ℝ) ≤ 6 ∧ ¬ ((6:ℝ) ≤ 5)) := by
  refine ⟨?_, by norm_num, by norm_num⟩
  ext p; exact ⟨fun ⟨a, b, c⟩ => ⟨⟨a, b⟩, c⟩, fun ⟨⟨a, b⟩, c⟩ => ⟨a, b, c⟩⟩

/-- Preveri se 3: rešitve sistema z y ≤ x so stare rešitve skupaj s točkami (t, t), 1 ≤ t ≤ 5, premice y = x (rob je
zdaj poln); točke z y ≠ x so rešitve natanko tedaj kot prej (stran je ista).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#preveri-3-rob
besedilo: »Pri $\le$ so točke na premici $y = x$ rešitve, zato rob rišemo polno. Stran polravnine ostane enaka.« -/
theorem preveri_3_rob : {p : ℝ × ℝ | p.2 ≥ 1 ∧ p.2 ≤ p.1 ∧ p.1 ≤ 5} =
      {p | p.2 ≥ 1 ∧ p.2 < p.1 ∧ p.1 ≤ 5} ∪ {p | ∃ t, 1 ≤ t ∧ t ≤ 5 ∧ p = (t, t)} ∧
    (∀ x y : ℝ, y = x → y ≤ x ∧ ¬ (y < x)) ∧ (∀ x y : ℝ, y ≠ x → (y ≤ x ↔ y < x)) := by
  refine ⟨?_, fun x y h => ⟨h.le, not_lt.mpr h.ge⟩, fun x y h => ⟨fun h' => lt_of_le_of_ne h' h, le_of_lt⟩⟩
  ext ⟨x, y⟩
  constructor
  · rintro ⟨h1, h2, h3⟩
    simp only at h1 h2 h3
    rcases eq_or_lt_of_le h2 with h | h
    · exact Or.inr ⟨x, by linarith, h3, by rw [h]⟩
    · exact Or.inl ⟨h1, h, h3⟩
  · rintro (⟨h1, h2, h3⟩ | ⟨t, h1, h2, h⟩)
    · exact ⟨h1, le_of_lt h2, h3⟩
    · rw [h]; exact ⟨h1, le_refl t, h2⟩

/-- Predpostavke v `preveri_3_rob` se dajo izpolniti ((3, 3) in (3, 1)). -/
example := preveri_3_rob.2.1 3 3 rfl
example := preveri_3_rob.2.2 3 1 (by norm_num)

/-- Preveri se 4, RACUN: druga − prva: y + 2z = 5; tretja − prva: −2y + z = 0; 5z = 10; rešitev natanko
(1, 1, 2), z = 2 (ne 3,6, 2,8 ali 1).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#preveri-4
besedilo: »Novi tretji prištejemo dvakratnik nove druge: $5z = 10$, $z = 2$; nato $y = 1$, $x = 1$.« -/
theorem preveri_4 (x y z : ℝ) :
    ((x + y + z = 4 ∧ x + 2 * y + 3 * z = 9 ∧ x - y + 2 * z = 4) →
      y + 2 * z = 5 ∧ -2 * y + z = 0 ∧ 5 * z = 10) ∧
    ((x + y + z = 4 ∧ x + 2 * y + 3 * z = 9 ∧ x - y + 2 * z = 4) ↔ (x = 1 ∧ y = 1 ∧ z = 2)) ∧
    (2:ℝ) ≠ 3.6 ∧ (2:ℝ) ≠ 2.8 ∧ (2:ℝ) ≠ 1 := by
  refine ⟨fun ⟨h1, h2, h3⟩ => ⟨by linarith, by linarith, by linarith⟩, ⟨?_, ?_⟩, by norm_num, by norm_num,
    by norm_num⟩
  · rintro ⟨h1, h2, h3⟩; refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-- Predpostavke `preveri_4` se dajo izpolniti. -/
example := (preveri_4 1 1 2).1 (by norm_num)

/-- Preveri se 4, napačen odgovor 3,6: če pri drugi minus prva na desni pozabimo odšteti (9 namesto 9 − 4 = 5),
da sistem y + 2z = 9, −2y + z = 0 vrednost z = 3,6; prava vrednost z v sistemu ni 3,6.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#preveri-4-leva
besedilo: »Pri drugi minus prva si odštel le levi strani; desno je $9 - 4 = 5$.« -/
theorem preveri_4_leva (x y z : ℝ) : (x + 2 * y + 3 * z) - (x + y + z) = y + 2 * z ∧ (9:ℝ) - 4 = 5 ∧
    ((y + 2 * z = 9 ∧ -2 * y + z = 0) ↔ (y = 1.8 ∧ z = 3.6)) ∧
    ¬ (x + y + 3.6 = 4 ∧ x + 2 * y + 3 * 3.6 = 9 ∧ x - y + 2 * 3.6 = 4) := by
  refine ⟨by ring, by norm_num, ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, ?_⟩, ?_⟩
  · rintro ⟨rfl, rfl⟩; norm_num
  · rintro ⟨h1, h2, h3⟩; linarith

/-- Preveri se 4, napačen odgovor 2,8: če pri tretji minus prva na desni pozabimo odšteti (4 namesto 4 − 4 = 0),
da sistem y + 2z = 5, −2y + z = 4 vrednost z = 2,8; prava vrednost z v sistemu ni 2,8.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#preveri-4-desna
besedilo: »Pri tretji minus prva si pozabil odšteti desni strani; desno je $4 - 4 = 0$.« -/
theorem preveri_4_desna (x y z : ℝ) : (x - y + 2 * z) - (x + y + z) = -2 * y + z ∧ (4:ℝ) - 4 = 0 ∧
    ((y + 2 * z = 5 ∧ -2 * y + z = 4) ↔ (y = -0.6 ∧ z = 2.8)) ∧
    ¬ (x + y + 2.8 = 4 ∧ x + 2 * y + 3 * 2.8 = 9 ∧ x - y + 2 * 2.8 = 4) := by
  refine ⟨by ring, by norm_num, ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, ?_⟩, ?_⟩
  · rintro ⟨rfl, rfl⟩; norm_num
  · rintro ⟨h1, h2, h3⟩; linarith

/-- Preveri se 4, napačen odgovor 1: 1 je vrednost x in tudi y, vrednost z pa ni 1.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#preveri-4-druga-neznanka
besedilo: »To je $x$ (ali $y$). Vprašanje sprašuje po $z$.« -/
theorem preveri_4_druga_neznanka (x y z : ℝ) (h1 : x + y + z = 4) (h2 : x + 2 * y + 3 * z = 9)
    (h3 : x - y + 2 * z = 4) : x = 1 ∧ y = 1 ∧ z ≠ 1 := by
  obtain ⟨rfl, rfl, rfl⟩ := (preveri_4 x y z).2.1.mp ⟨h1, h2, h3⟩
  norm_num

/-- Predpostavke `preveri_4_druga_neznanka` se dajo izpolniti (1, 1, 2). -/
example := preveri_4_druga_neznanka 1 1 2 (by norm_num) (by norm_num) (by norm_num)

/-- Preveri se 5, RACUN: 2x + 1 > −5 ⇔ x > −3, 4 − x ≥ 1 ⇔ x ≤ 3; rešitev (−3, 3].
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#preveri-5
besedilo: »$2x > -6$ da $x > -3$; $-x \ge -3$ da $x \le 3$ (znak se obrne). Presek je $(-3, 3]$« -/
theorem preveri_5 (x : ℝ) : (2 * x + 1 > -5 ↔ x > -3) ∧ (4 - x ≥ 1 ↔ x ≤ 3) ∧
    ((2 * x + 1 > -5 ∧ 4 - x ≥ 1) ↔ x ∈ Set.Ioc (-3:ℝ) 3) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩
  rw [Set.mem_Ioc]
  exact ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩⟩

/-- Preveri se 5: cela števila, ki rešijo sistem, so natanko −2, −1, 0, 1, 2, 3 – teh je 6.
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#preveri-5-cela
besedilo: »cela števila $-2, -1, 0, 1, 2, 3$, torej $6$« -/
theorem preveri_5_cela : (∀ x : ℤ, (2 * x + 1 > -5 ∧ 4 - x ≥ 1) ↔ x ∈ Finset.Ioc (-3:ℤ) 3) ∧
    Finset.Ioc (-3:ℤ) 3 = {-2, -1, 0, 1, 2, 3} ∧ (Finset.Ioc (-3:ℤ) 3).card = 6 := by
  refine ⟨fun x => ?_, by decide, by decide⟩
  rw [Finset.mem_Ioc]
  exact ⟨fun ⟨h1, h2⟩ => ⟨by omega, by omega⟩, fun ⟨h1, h2⟩ => ⟨by omega, by omega⟩⟩

/-- Preveri se 5, napačen odgovor 7: s številom −3 bi jih bilo 7, a −3 ni rešitev (x > −3).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#preveri-5-sedem
besedilo: »Šteješ tudi $-3$, a pri $x > -3$ ta ni rešitev.« -/
theorem preveri_5_sedem : (Finset.Icc (-3:ℤ) 3).card = 7 ∧ Finset.Icc (-3:ℤ) 3 = insert (-3) (Finset.Ioc (-3) 3) ∧
    ¬ ((-3:ℤ) > -3) ∧ ¬ (2 * (-3:ℤ) + 1 > -5) := by decide

/-- Preveri se 5, napačen odgovor 5: brez števila 3 jih je 5, a 3 je rešitev (x ≤ 3).
trditev: MAT-SS-1/gaussova-metoda-in-sistemi-linearnih-neenacb#preveri-5-pet
besedilo: »Izpustil si $3$, a pri $x \le 3$ ta je rešitev.« -/
theorem preveri_5_pet : ((Finset.Ioc (-3:ℤ) 3).erase 3).card = 5 ∧ (3:ℤ) ≤ 3 ∧
    (2 * (3:ℤ) + 1 > -5 ∧ 4 - (3:ℤ) ≥ 1) := by decide

end Evklid.Lekcije.MAT_SS_1.GaussovaMetodaInSistemiLinearnihNeenacb
