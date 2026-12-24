/-
vir: content/lessons/FIZ-OS-9/elektricni-krog.md
sha256: a30f8fcc85fa64f9c763d763d478f8af273fd035ab6e787af0a77434f79a6f71
Model: napetosti in tokovi so realna števila v voltih in amperih (V = A = 1). Krog je opisan s potenciali vozlišč in ohranitvijo
naboja (vsota pritekajočih tokov je vsota odtekajočih). `Zaporedna`: vir med točkama a in c, prvi porabnik med a in b, drugi med b in c;
`Vzporedna`: vir in oba porabnika med istima točkama a in b. Napetost porabnika je razlika potencialov na njegovih koncih.
Pravila lekcije za tokove in napetosti so iz tega izpeljana. Porabnik, ki izpade, prepušča tok 0. Enaki žarnici imata isto
strogo naraščajočo odvisnost toka od napetosti f z f(0) = 0 (`Zarnica`); Ohmov zakon ni potreben. Žarnica sveti, kadar je njen
tok različen od 0, enaka napetost pomeni enak tok in enako svetlost.
Ni v Leanu: izmerjeni vrednosti poskusa (0,4 A pri 6 V je podatek), da varovalka pregori nad 10 A (podatek), risanje načrtov, okvara
napačno vezanega ampermetra, padec napetosti obremenjene baterije, simulacija, prispodobe, zgodbe in navodila.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.FIZ_OS_9.ElektricniKrog

/-- volt -/
noncomputable def V : ℝ := 1
/-- amper -/
noncomputable def A : ℝ := 1

/-- Zaporedna vezava dveh porabnikov: potenciali točk a, b, c in ohranitev naboja v a in b. -/
def Zaporedna (U U₁ U₂ I I₁ I₂ : ℝ) : Prop :=
  ∃ a b c : ℝ, U = a - c ∧ U₁ = a - b ∧ U₂ = b - c ∧ I - I₁ = 0 ∧ I₁ - I₂ = 0

/-- Vzporedna vezava dveh porabnikov: vsi med točkama a in b, ohranitev naboja v vozlišču. -/
def Vzporedna (U U₁ U₂ I I₁ I₂ : ℝ) : Prop :=
  ∃ a b : ℝ, U = a - b ∧ U₁ = a - b ∧ U₂ = a - b ∧ I - I₁ - I₂ = 0

/-- Odvisnost toka skozi žarnico od napetosti: brez napetosti ni toka, večja napetost da večji tok. -/
def Zarnica (f : ℝ → ℝ) : Prop := f 0 = 0 ∧ StrictMono f

/-- Zaporedna vezava natanko določa obe pravili.
pomozno -/
theorem zaporedna (U U₁ U₂ I I₁ I₂ : ℝ) : Zaporedna U U₁ U₂ I I₁ I₂ ↔ (I = I₁ ∧ I₁ = I₂) ∧ U = U₁ + U₂ := by
  constructor
  · rintro ⟨a, b, c, h, h₁, h₂, e₁, e₂⟩
    exact ⟨⟨by linarith, by linarith⟩, by linarith⟩
  · rintro ⟨⟨h₁, h₂⟩, h⟩
    exact ⟨U, U₂, 0, by ring, by linarith, by ring, by linarith, by linarith⟩

/-- Vzporedna vezava natanko določa obe pravili.
pomozno -/
theorem vzporedna (U U₁ U₂ I I₁ I₂ : ℝ) : Vzporedna U U₁ U₂ I I₁ I₂ ↔ (U = U₁ ∧ U₁ = U₂) ∧ I = I₁ + I₂ := by
  constructor
  · rintro ⟨a, b, h, h₁, h₂, e⟩
    exact ⟨⟨by linarith, by linarith⟩, by linarith⟩
  · rintro ⟨⟨h₁, h₂⟩, h⟩
    exact ⟨U, 0, by ring, by linarith, by linarith, by linarith⟩

/-- Odvisnost f(U) = U/15 (0,4 A pri 6 V) je dovoljena žarnica.
pomozno -/
theorem zgled_zarnice : Zarnica (fun x => x / 15) :=
  ⟨by norm_num, fun x y h => by show x / 15 < y / 15; linarith⟩

/-- Enaki žarnici zaporedno: vsaka dobi pol napetosti, tok je pri U > 0 manjši kot pri eni.
pomozno -/
theorem enaki_zaporedno (f : ℝ → ℝ) (hf : Zarnica f) (U U₁ U₂ I : ℝ) (hU : 0 < U)
    (h : Zaporedna U U₁ U₂ I (f U₁) (f U₂)) : U₁ = U / 2 ∧ U₂ = U / 2 ∧ I = f (U / 2) ∧ 0 < I ∧ I < f U := by
  obtain ⟨⟨h₁, h₂⟩, h₃⟩ := (zaporedna _ _ _ _ _ _).mp h
  have e : U₁ = U₂ := hf.2.injective h₂
  have e₁ : U₁ = U / 2 := by linarith
  have eI : I = f (U / 2) := by rw [h₁, e₁]
  refine ⟨e₁, by linarith, eI, ?_, ?_⟩
  · rw [eI, ← hf.1]; exact hf.2 (by linarith)
  · rw [eI]; exact hf.2 (by linarith)

/-- Enaki žarnici vzporedno: vsaka ima polno napetost in tok kot sama, skozi vir teče dvakrat toliko.
pomozno -/
theorem enaki_vzporedno (f : ℝ → ℝ) (U U₁ U₂ I : ℝ) (h : Vzporedna U U₁ U₂ I (f U₁) (f U₂)) :
    U₁ = U ∧ U₂ = U ∧ f U₁ = f U ∧ f U₂ = f U ∧ I = 2 * f U := by
  obtain ⟨⟨h₁, h₂⟩, h₃⟩ := (vzporedna _ _ _ _ _ _).mp h
  have e₁ : U₁ = U := h₁.symm
  have e₂ : U₂ = U := by rw [← h₂, e₁]
  refine ⟨e₁, e₂, by rw [e₁], by rw [e₂], ?_⟩
  rw [h₃, e₁, e₂]; ring

/-! ## Razlaga -/

/-- Uvod: pri vzporedni vezavi enakih žarnic teče iz baterije dvakrat toliko toka kot pri eni.
trditev: FIZ-OS-9/elektricni-krog#dvakrat-vec
besedilo: »iz baterije teče **dvakrat več** toka kot pri eni sami žarnici« -/
theorem dvakrat_vec (f : ℝ → ℝ) (U U₁ U₂ I : ℝ) (h : Vzporedna U U₁ U₂ I (f U₁) (f U₂)) : I = 2 * f U :=
  (enaki_vzporedno f U U₁ U₂ I h).2.2.2.2

example := dvakrat_vec (fun x => x / 15) 6 6 6 0.8 ((vzporedna _ _ _ _ _ _).mpr (by norm_num))

/-- Poskus, eno za drugo: enaki žarnici, ena sama ima pri 6 V tok 0,4 A.
trditev: FIZ-OS-9/elektricni-krog#poskus-zaporedno
besedilo: »Vsakič kaže isto vrednost, a manj kot $0{,}4\,\text{A}$. Voltmeter na vsaki žarnici kaže $3\,\text{V}$. Obe svetita šibkeje kot ena sama.« -/
theorem poskus_zaporedno (f : ℝ → ℝ) (hf : Zarnica f) (h₀ : f (6 * V) = 0.4 * A) (U₁ U₂ I : ℝ)
    (h : Zaporedna (6 * V) U₁ U₂ I (f U₁) (f U₂)) : I = f U₁ ∧ f U₁ = f U₂ ∧ I < 0.4 * A ∧ U₁ = 3 * V ∧ U₂ = 3 * V ∧
    f U₁ < f (6 * V) ∧ f U₂ < f (6 * V) := by
  obtain ⟨⟨h₁, h₂⟩, -⟩ := (zaporedna _ _ _ _ _ _).mp h
  have e := enaki_zaporedno f hf _ U₁ U₂ I (by norm_num [V, A]) h
  have e3 : 6 * V / 2 = 3 * V := by ring
  refine ⟨h₁, h₂, by rw [← h₀]; exact e.2.2.2.2, e.1.trans e3, e.2.1.trans e3, ?_, ?_⟩
  · rw [← h₁]; exact e.2.2.2.2
  · rw [← h₂, ← h₁]; exact e.2.2.2.2

example := poskus_zaporedno (fun x => x / 15) zgled_zarnice (by norm_num [V, A]) 3 3 0.2
  ((zaporedna _ _ _ _ _ _).mpr (by norm_num [V, A]))

/-- Poskus, vsaka s svojo žico.
trditev: FIZ-OS-9/elektricni-krog#poskus-vzporedno
besedilo: »Voltmeter na vsaki kaže $6\,\text{V}$. Skozi vsako žarnico teče $0{,}4\,\text{A}$, skozi baterijo pa $0{,}8\,\text{A}$. Obe svetita tako kot ena sama.« -/
theorem poskus_vzporedno (f : ℝ → ℝ) (h₀ : f (6 * V) = 0.4 * A) (U₁ U₂ I : ℝ)
    (h : Vzporedna (6 * V) U₁ U₂ I (f U₁) (f U₂)) : U₁ = 6 * V ∧ U₂ = 6 * V ∧ f U₁ = 0.4 * A ∧ f U₂ = 0.4 * A ∧
    I = 0.8 * A ∧ f U₁ = f (6 * V) ∧ f U₂ = f (6 * V) := by
  have e := enaki_vzporedno f _ U₁ U₂ I h
  refine ⟨e.1, e.2.1, by rw [e.1, h₀], by rw [e.2.1, h₀], ?_, e.2.2.1, e.2.2.2.1⟩
  rw [e.2.2.2.2, h₀]; ring

example := poskus_vzporedno (fun x => x / 15) (by norm_num [V, A]) 6 6 0.8
  ((vzporedna _ _ _ _ _ _).mpr (by norm_num [V, A]))

/-- Tabela poskusa, druga in tretja vrstica (prva, 6 V in 0,4 A, je podatek).
trditev: FIZ-OS-9/elektricni-krog#tabela
besedilo: »| eno za drugo | $3\,\text{V}$ | manj kot $0{,}4\,\text{A}$ | šibkejša | | vsaka s svojo žico | $6\,\text{V}$ | $0{,}8\,\text{A}$ | normalna |« -/
theorem tabela (f : ℝ → ℝ) (hf : Zarnica f) (h₀ : f (6 * V) = 0.4 * A) (U₁ U₂ I W₁ W₂ K : ℝ)
    (h : Zaporedna (6 * V) U₁ U₂ I (f U₁) (f U₂)) (h' : Vzporedna (6 * V) W₁ W₂ K (f W₁) (f W₂)) :
    (U₁ = 3 * V ∧ U₂ = 3 * V ∧ I < 0.4 * A ∧ f U₁ < f (6 * V)) ∧ W₁ = 6 * V ∧ W₂ = 6 * V ∧ K = 0.8 * A ∧
    f W₁ = f (6 * V) := by
  have a := poskus_zaporedno f hf h₀ U₁ U₂ I h
  have b := poskus_vzporedno f h₀ W₁ W₂ K h'
  exact ⟨⟨a.2.2.2.1, a.2.2.2.2.1, a.2.2.1, a.2.2.2.2.2.1⟩, b.1, b.2.1, b.2.2.2.2.1, b.2.2.2.2.2.1⟩

example := tabela (fun x => x / 15) zgled_zarnice (by norm_num [V, A]) 3 3 0.2 6 6 0.8
  ((zaporedna _ _ _ _ _ _).mpr (by norm_num [V, A])) ((vzporedna _ _ _ _ _ _).mpr (by norm_num [V, A]))

/-- Premisli: odvita žarnica prepušča tok 0. Zaporedno je tok 0 tudi v drugi; vzporedno ima druga še vedno napetost U in tok f(U).
trditev: FIZ-OS-9/elektricni-krog#odvita
besedilo: »Pri povezavi eno za drugo druga žarnica ugasne: tok ima samo eno pot, ta pa je zdaj prekinjena. Pri povezavi s svojo žico druga sveti naprej, ker njena pot ostane sklenjena.« -/
theorem odvita (f : ℝ → ℝ) (U U₁ U₂ I I₂ W₁ W₂ K : ℝ) (h : Zaporedna U U₁ U₂ I 0 I₂)
    (h' : Vzporedna U W₁ W₂ K 0 (f W₂)) : I₂ = 0 ∧ I = 0 ∧ W₂ = U ∧ f W₂ = f U ∧ K = f U := by
  obtain ⟨⟨h₁, h₂⟩, -⟩ := (zaporedna _ _ _ _ _ _).mp h
  obtain ⟨⟨k₁, k₂⟩, k₃⟩ := (vzporedna _ _ _ _ _ _).mp h'
  have e : W₂ = U := by rw [← k₂, k₁]
  exact ⟨h₂.symm, h₁, e, by rw [e], by rw [k₃, e, zero_add]⟩

example := odvita (fun x => x / 15) 6 6 0 0 0 6 6 0.4 ((zaporedna _ _ _ _ _ _).mpr (by norm_num))
  ((vzporedna _ _ _ _ _ _).mpr (by norm_num))

/-- Zaporedna vezava, tok: iz ohranitve naboja v točkah brez razcepa.
trditev: FIZ-OS-9/elektricni-krog#zaporedni-tok
besedilo: »Skozi vse porabnike teče **enak tok**: $I = I_1 = I_2$.« -/
theorem zaporedni_tok (U U₁ U₂ I I₁ I₂ : ℝ) (h : Zaporedna U U₁ U₂ I I₁ I₂) : I = I₁ ∧ I₁ = I₂ :=
  ((zaporedna _ _ _ _ _ _).mp h).1

example := zaporedni_tok 6 2 4 0.2 0.2 0.2 ((zaporedna _ _ _ _ _ _).mpr (by norm_num))

/-- Zaporedna vezava, napetost.
trditev: FIZ-OS-9/elektricni-krog#zaporedna-napetost
besedilo: »Napetost vira se **porazdeli** med porabnike: $U = U_1 + U_2$. V poskusu: $3\,\text{V} + 3\,\text{V} = 6\,\text{V}$.« -/
theorem zaporedna_napetost (U U₁ U₂ I I₁ I₂ : ℝ) (h : Zaporedna U U₁ U₂ I I₁ I₂) :
    U = U₁ + U₂ ∧ 3 * V + 3 * V = 6 * V := ⟨((zaporedna _ _ _ _ _ _).mp h).2, by ring⟩

example := zaporedna_napetost 6 2 4 0.2 0.2 0.2 ((zaporedna _ _ _ _ _ _).mpr (by norm_num))

/-- Zaporedna vezava: če prvi ali drugi porabnik ne prepušča toka, ga ni nikjer.
trditev: FIZ-OS-9/elektricni-krog#zaporedni-izpad
besedilo: »Če en porabnik izpade (pregori, odklopimo ga), se prekine **celoten** krog in vsi porabniki ugasnejo.« -/
theorem zaporedni_izpad (U U₁ U₂ I I₁ I₂ : ℝ) (h : Zaporedna U U₁ U₂ I I₁ I₂) (izpad : I₁ = 0 ∨ I₂ = 0) :
    I = 0 ∧ I₁ = 0 ∧ I₂ = 0 := by
  obtain ⟨h₁, h₂⟩ := zaporedni_tok _ _ _ _ _ _ h
  rcases izpad with h' | h'
  · exact ⟨by rw [h₁, h'], h', by rw [← h₂, h']⟩
  · exact ⟨by rw [h₁, h₂, h'], by rw [h₂, h'], h'⟩

example := zaporedni_izpad 6 6 0 0 0 0 ((zaporedna _ _ _ _ _ _).mpr (by norm_num)) (Or.inl rfl)

/-- Zaporedna vezava: n enakih žarnic (n > 0) dobi vsaka U/n, tok je f(U/n); pri več žarnicah k > n je tok manjši (U > 0).
trditev: FIZ-OS-9/elektricni-krog#vec-porabnikov
besedilo: »Več ko je enakih žarnic, manjši je tok, zato svetijo šibkeje.« -/
theorem vec_porabnikov (f : ℝ → ℝ) (hf : Zarnica f) (U : ℝ) (hU : 0 < U) (n k : ℕ) (hn : 0 < n) (hk : n < k)
    (x y : ℝ) (hx : ∑ _i : Fin n, x = U) (hy : ∑ _i : Fin k, y = U) : x = U / n ∧ y = U / k ∧ f y < f x := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hk' : (n : ℝ) < k := by exact_mod_cast hk
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at hx hy
  have ex : x = U / n := by rw [← hx]; field_simp
  have ey : y = U / k := by
    have : (k : ℝ) ≠ 0 := by linarith
    rw [← hy]; field_simp
  refine ⟨ex, ey, hf.2 ?_⟩
  rw [ex, ey]
  exact div_lt_div_of_pos_left hU hn' hk'

example := vec_porabnikov (fun x => x / 15) zgled_zarnice 6 (by norm_num) 2 3 (by norm_num) (by norm_num) 3 2
  (by norm_num) (by norm_num)

/-- Vzporedna vezava, napetost.
trditev: FIZ-OS-9/elektricni-krog#vzporedna-napetost
besedilo: »Na vsakem porabniku je **enaka napetost**, enaka napetosti vira: $U = U_1 = U_2$.« -/
theorem vzporedna_napetost (U U₁ U₂ I I₁ I₂ : ℝ) (h : Vzporedna U U₁ U₂ I I₁ I₂) : U = U₁ ∧ U₁ = U₂ :=
  ((vzporedna _ _ _ _ _ _).mp h).1

example := vzporedna_napetost 4.5 4.5 4.5 0.5 0.3 0.2 ((vzporedna _ _ _ _ _ _).mpr (by norm_num))

/-- Vzporedna vezava, tok.
trditev: FIZ-OS-9/elektricni-krog#vzporedni-tok
besedilo: »Skupni tok se **razdeli** po vejah: $I = I_1 + I_2$. V poskusu: $0{,}4\,\text{A} + 0{,}4\,\text{A} = 0{,}8\,\text{A}$.« -/
theorem vzporedni_tok (U U₁ U₂ I I₁ I₂ : ℝ) (h : Vzporedna U U₁ U₂ I I₁ I₂) :
    I = I₁ + I₂ ∧ 0.4 * A + 0.4 * A = 0.8 * A := ⟨((vzporedna _ _ _ _ _ _).mp h).2, by ring⟩

example := vzporedni_tok 4.5 4.5 4.5 0.5 0.3 0.2 ((vzporedna _ _ _ _ _ _).mpr (by norm_num))

/-- Vzporedna vezava: izpad prvega porabnika (tok 0) ne spremeni napetosti in toka drugega (f je njegova odvisnost).
trditev: FIZ-OS-9/elektricni-krog#vzporedni-izpad
besedilo: »Če en porabnik izpade, drugi **še naprej delujejo**, ker imajo svojo vejo.« -/
theorem vzporedni_izpad (f : ℝ → ℝ) (U U₁ U₂ I I₁ W₁ W₂ K : ℝ) (prej : Vzporedna U U₁ U₂ I I₁ (f U₂))
    (potem : Vzporedna U W₁ W₂ K 0 (f W₂)) : W₂ = U₂ ∧ f W₂ = f U₂ ∧ K = f U₂ := by
  obtain ⟨⟨h₁, h₂⟩, -⟩ := (vzporedna _ _ _ _ _ _).mp prej
  obtain ⟨⟨k₁, k₂⟩, k₃⟩ := (vzporedna _ _ _ _ _ _).mp potem
  have e : W₂ = U₂ := by rw [← k₂, ← k₁, h₁, h₂]
  exact ⟨e, by rw [e], by rw [k₃, e, zero_add]⟩

example := vzporedni_izpad (fun x => x / 15) 6 6 6 0.8 0.4 6 6 0.4 ((vzporedna _ _ _ _ _ _).mpr (by norm_num))
  ((vzporedna _ _ _ _ _ _).mpr (by norm_num))

/-- Vzporedna vezava: vsak porabnik (f₁, f₂ poljubna) ima napetost vira in tok kot sam na viru.
trditev: FIZ-OS-9/elektricni-krog#kot-sam
besedilo: »Vsak porabnik dobi napetost vira, zato sveti tako kot sam.« -/
theorem kot_sam (f₁ f₂ : ℝ → ℝ) (U U₁ U₂ I : ℝ) (h : Vzporedna U U₁ U₂ I (f₁ U₁) (f₂ U₂)) :
    U₁ = U ∧ U₂ = U ∧ f₁ U₁ = f₁ U ∧ f₂ U₂ = f₂ U := by
  obtain ⟨h₁, h₂⟩ := vzporedna_napetost _ _ _ _ _ _ h
  have e₁ : U₁ = U := h₁.symm
  have e₂ : U₂ = U := by rw [← h₂, e₁]
  exact ⟨e₁, e₂, by rw [e₁], by rw [e₂]⟩

example := kot_sam (fun x => x / 15) (fun x => x / 30) 6 6 6 0.6 ((vzporedna _ _ _ _ _ _).mpr (by norm_num))

/-- Premisli: baterija daje vsoto; pri U > 0 več kot prej, prva žarnica obdrži svoj tok.
trditev: FIZ-OS-9/elektricni-krog#sosolec
besedilo: »Vsaka veja ima polno napetost vira, zato skozi vsako žarnico teče enak tok kot skozi žarnico, ki je sama. V vozlišču se tokova obeh vej združita, zato mora baterija dati njuno vsoto. Druga žarnica toka ne odvzame prvi, ampak doda svojo pot.« -/
theorem sosolec (f : ℝ → ℝ) (hf : Zarnica f) (U U₁ U₂ I : ℝ) (hU : 0 < U) (h : Vzporedna U U₁ U₂ I (f U₁) (f U₂)) :
    U₁ = U ∧ U₂ = U ∧ f U₁ = f U ∧ f U₂ = f U ∧ I = f U₁ + f U₂ ∧ f U < I := by
  have e := enaki_vzporedno f U U₁ U₂ I h
  have : 0 < f U := by rw [← hf.1]; exact hf.2 hU
  exact ⟨e.1, e.2.1, e.2.2.1, e.2.2.2.1, (vzporedni_tok _ _ _ _ _ _ h).1, by linarith [e.2.2.2.2]⟩

example := sosolec (fun x => x / 15) zgled_zarnice 6 6 6 0.8 (by norm_num) ((vzporedna _ _ _ _ _ _).mpr (by norm_num))

/-- Primerjava, vrstici za tok in napetost.
trditev: FIZ-OS-9/elektricni-krog#primerjava
besedilo: »| Tok | enak povsod | se razdeli po vejah | | Napetost | se porazdeli | enaka na vsaki veji |« -/
theorem primerjava (U U₁ U₂ I I₁ I₂ : ℝ) : (Zaporedna U U₁ U₂ I I₁ I₂ → (I = I₁ ∧ I₁ = I₂) ∧ U = U₁ + U₂) ∧
    (Vzporedna U U₁ U₂ I I₁ I₂ → I = I₁ + I₂ ∧ U = U₁ ∧ U₁ = U₂) :=
  ⟨(zaporedna _ _ _ _ _ _).mp, fun h => ((vzporedna _ _ _ _ _ _).mp h).symm⟩

example := (primerjava 6 2 4 0.2 0.2 0.2).1 ((zaporedna _ _ _ _ _ _).mpr (by norm_num))
example := (primerjava 6 6 6 0.8 0.4 0.4).2 ((vzporedna _ _ _ _ _ _).mpr (by norm_num))

/-! ## Primer 1: naglavna svetilka -/

/-- Primer 1, obrazec: obe pravili skupaj sta enakovredni zaporedni vezavi.
trditev: FIZ-OS-9/elektricni-krog#svetilka-obrazec
besedilo: »Zaporedna vezava: $I = I_1 = I_2$, $U = U_1 + U_2$« -/
theorem svetilka_obrazec (U U₁ U₂ I I₁ I₂ : ℝ) : Zaporedna U U₁ U₂ I I₁ I₂ ↔ (I = I₁ ∧ I₁ = I₂) ∧ U = U₁ + U₂ :=
  zaporedna U U₁ U₂ I I₁ I₂

/-- Primer 1, 1. korak.
trditev: FIZ-OS-9/elektricni-krog#svetilka-1
besedilo: »Vezava je zaporedna, zato je tok povsod enak: $I_2 = I = 0{,}2\,\text{A}$.« -/
theorem svetilka_1 (U₂ I₁ I₂ : ℝ) (h : Zaporedna (6 * V) (2 * V) U₂ (0.2 * A) I₁ I₂) : I₂ = 0.2 * A := by
  obtain ⟨h₁, h₂⟩ := zaporedni_tok _ _ _ _ _ _ h
  rw [← h₂, ← h₁]

example := svetilka_1 4 0.2 0.2 ((zaporedna _ _ _ _ _ _).mpr (by norm_num [V, A]))

/-- Primer 1, 2. korak.
trditev: FIZ-OS-9/elektricni-krog#svetilka-2
besedilo: »Napetosti se seštevajo: $U = U_1 + U_2$.« -/
theorem svetilka_2 (U₂ I₁ I₂ : ℝ) (h : Zaporedna (6 * V) (2 * V) U₂ (0.2 * A) I₁ I₂) : 6 * V = 2 * V + U₂ :=
  (zaporedna_napetost _ _ _ _ _ _ h).1

example := svetilka_2 4 0.2 0.2 ((zaporedna _ _ _ _ _ _).mpr (by norm_num [V, A]))

/-- Primer 1, 3. korak: splošno in s podatki.
trditev: FIZ-OS-9/elektricni-krog#svetilka-3
besedilo: »Izrazimo: $U_2 = U - U_1 = 6\,\text{V} - 2\,\text{V} = 4\,\text{V}$.« -/
theorem svetilka_3 (U U₁ U₂ I I₁ I₂ : ℝ) (h : Zaporedna U U₁ U₂ I I₁ I₂) :
    U₂ = U - U₁ ∧ (U = 6 * V ∧ U₁ = 2 * V → U₂ = 6 * V - 2 * V) ∧ 6 * V - 2 * V = 4 * V := by
  have e := (zaporedna_napetost _ _ _ _ _ _ h).1
  refine ⟨by linarith, fun h' => by rw [← h'.1, ← h'.2]; linarith, by ring⟩

example := svetilka_3 6 2 4 0.2 0.2 0.2 ((zaporedna _ _ _ _ _ _).mpr (by norm_num))
example := (svetilka_3 6 2 4 0.2 0.2 0.2 ((zaporedna _ _ _ _ _ _).mpr (by norm_num))).2.1 (by norm_num [V, A])

/-- Primer 1, 4. korak.
trditev: FIZ-OS-9/elektricni-krog#svetilka-4
besedilo: »Preverimo: $2\,\text{V} + 4\,\text{V} = 6\,\text{V}$, kar je enako napetosti baterije.« -/
theorem svetilka_4 : 2 * V + 4 * V = 6 * V := by ring

/-- Primer 1, odgovor: podatki natanko določijo tok in napetost.
trditev: FIZ-OS-9/elektricni-krog#svetilka-5
besedilo: »**Odgovor:** skozi drugo žarnico teče $0{,}2\,\text{A}$, napetost na njej je $4\,\text{V}$.« -/
theorem svetilka_5 (U₂ I₁ I₂ : ℝ) : Zaporedna (6 * V) (2 * V) U₂ (0.2 * A) I₁ I₂ ↔
    I₁ = 0.2 * A ∧ I₂ = 0.2 * A ∧ U₂ = 4 * V := by
  rw [zaporedna]
  constructor
  · rintro ⟨⟨h₁, h₂⟩, h⟩
    exact ⟨h₁.symm, by rw [← h₂, ← h₁], by linarith⟩
  · rintro ⟨rfl, rfl, rfl⟩
    exact ⟨⟨rfl, rfl⟩, by ring⟩

/-! ## Primer 2: vzporedni žarnici -/

/-- Primer 2, obrazec: obe pravili skupaj sta enakovredni vzporedni vezavi.
trditev: FIZ-OS-9/elektricni-krog#vzporedni-obrazec
besedilo: »Vzporedna vezava: $U = U_1 = U_2$, $I = I_1 + I_2$« -/
theorem vzporedni_obrazec (U U₁ U₂ I I₁ I₂ : ℝ) : Vzporedna U U₁ U₂ I I₁ I₂ ↔ (U = U₁ ∧ U₁ = U₂) ∧ I = I₁ + I₂ :=
  vzporedna U U₁ U₂ I I₁ I₂

/-- Primer 2, 1. korak.
trditev: FIZ-OS-9/elektricni-krog#vzporedni-1
besedilo: »Vezava je vzporedna, zato je na vsaki veji enaka napetost kot na viru: $U_1 = U_2 = 4{,}5\,\text{V}$.« -/
theorem vzporedni_1 (U₁ U₂ I : ℝ) (h : Vzporedna (4.5 * V) U₁ U₂ I (0.3 * A) (0.2 * A)) : U₁ = U₂ ∧ U₂ = 4.5 * V := by
  obtain ⟨h₁, h₂⟩ := vzporedna_napetost _ _ _ _ _ _ h
  exact ⟨h₂, by rw [← h₂, ← h₁]⟩

example := vzporedni_1 4.5 4.5 0.5 ((vzporedna _ _ _ _ _ _).mpr (by norm_num [V, A]))

/-- Primer 2, 2. korak: ohranitev naboja v vozlišču.
trditev: FIZ-OS-9/elektricni-krog#vzporedni-2
besedilo: »Tok se v vozlišču razdeli, skozi baterijo pa teče vsota tokov po vejah: $I = I_1 + I_2$.« -/
theorem vzporedni_2 (U U₁ U₂ I I₁ I₂ : ℝ) (h : Vzporedna U U₁ U₂ I I₁ I₂) : I = I₁ + I₂ :=
  (vzporedni_tok _ _ _ _ _ _ h).1

example := vzporedni_2 4.5 4.5 4.5 0.5 0.3 0.2 ((vzporedna _ _ _ _ _ _).mpr (by norm_num))

/-- Primer 2, 3. korak.
trditev: FIZ-OS-9/elektricni-krog#vzporedni-3
besedilo: »Vstavimo: $I = 0{,}3\,\text{A} + 0{,}2\,\text{A} = 0{,}5\,\text{A}$.« -/
theorem vzporedni_3 (U₁ U₂ I : ℝ) (h : Vzporedna (4.5 * V) U₁ U₂ I (0.3 * A) (0.2 * A)) :
    I = 0.3 * A + 0.2 * A ∧ 0.3 * A + 0.2 * A = 0.5 * A := ⟨vzporedni_2 _ _ _ _ _ _ h, by ring⟩

example := vzporedni_3 4.5 4.5 0.5 ((vzporedna _ _ _ _ _ _).mpr (by norm_num [V, A]))

/-- Primer 2, odgovor.
trditev: FIZ-OS-9/elektricni-krog#vzporedni-4
besedilo: »**Odgovor:** na vsaki žarnici je $4{,}5\,\text{V}$, skozi baterijo teče $0{,}5\,\text{A}$.« -/
theorem vzporedni_4 (U₁ U₂ I : ℝ) : Vzporedna (4.5 * V) U₁ U₂ I (0.3 * A) (0.2 * A) ↔
    U₁ = 4.5 * V ∧ U₂ = 4.5 * V ∧ I = 0.5 * A := by
  rw [vzporedna]
  constructor
  · rintro ⟨⟨h₁, h₂⟩, h⟩
    exact ⟨h₁.symm, by rw [← h₂, ← h₁], by rw [h]; ring⟩
  · rintro ⟨rfl, rfl, rfl⟩
    exact ⟨⟨rfl, rfl⟩, by ring⟩

/-! ## Primer 3: reševalno vozilo -/

/-- Vzporedna vezava n naprav med istima točkama a in b; tok vira je vsota tokov vej. -/
def VzporednaN {n : ℕ} (U I : ℝ) (u i : Fin n → ℝ) : Prop := ∃ a b : ℝ, U = a - b ∧ (∀ k, u k = a - b) ∧ I - ∑ k, i k = 0

/-- Vzporedna vezava n naprav natanko določa pravili.
pomozno -/
theorem vzporednaN {n : ℕ} (U I : ℝ) (u i : Fin n → ℝ) : VzporednaN U I u i ↔ (∀ k, u k = U) ∧ I = ∑ k, i k := by
  constructor
  · rintro ⟨a, b, h, h₁, h₂⟩
    exact ⟨fun k => by rw [h₁, h], by linarith⟩
  · rintro ⟨h₁, h₂⟩
    exact ⟨U, 0, by ring, fun k => by rw [h₁, sub_zero], by linarith⟩

/-- Primer 3, obrazec za tri naprave.
trditev: FIZ-OS-9/elektricni-krog#vozilo-obrazec
besedilo: »Vzporedna vezava: $U = U_1 = U_2 = U_3$, $I = I_1 + I_2 + I_3$« -/
theorem vozilo_obrazec (U I U₁ U₂ U₃ I₁ I₂ I₃ : ℝ) (h : VzporednaN U I ![U₁, U₂, U₃] ![I₁, I₂, I₃]) :
    (U = U₁ ∧ U₁ = U₂ ∧ U₂ = U₃) ∧ I = I₁ + I₂ + I₃ := by
  obtain ⟨h₁, h₂⟩ := (vzporednaN _ _ _ _).mp h
  have e₁ : U₁ = U := h₁ 0
  have e₂ : U₂ = U := h₁ 1
  have e₃ : U₃ = U := h₁ 2
  refine ⟨⟨e₁.symm, by rw [e₁, e₂], by rw [e₂, e₃]⟩, ?_⟩
  rw [h₂, Fin.sum_univ_three]; rfl

/-- Naprave v vozilu so dovoljen zgled vezave.
pomozno -/
theorem vozilo_zgled : VzporednaN (12 * V) (8.5 * A) (![12 * V, 12 * V, 12 * V]) (![3 * A, 1.5 * A, 4 * A]) := by
  rw [vzporednaN]
  refine ⟨fun k => by fin_cases k <;> rfl, ?_⟩
  rw [Fin.sum_univ_three]
  show 8.5 * A = 3 * A + 1.5 * A + 4 * A
  ring

example := vozilo_obrazec _ _ _ _ _ _ _ _ vozilo_zgled

/-- Primer 3, 1. korak.
trditev: FIZ-OS-9/elektricni-krog#vozilo-1
besedilo: »Vsaka naprava je v svoji veji, zato ima polno napetost: $U_3 = U = 12\,\text{V}$.« -/
theorem vozilo_1 (I U₁ U₂ U₃ : ℝ) (h : VzporednaN (12 * V) I (![U₁, U₂, U₃]) (![3 * A, 1.5 * A, 4 * A])) : U₃ = 12 * V :=
  ((vzporednaN _ _ _ _).mp h).1 2

example := vozilo_1 _ _ _ _ vozilo_zgled

/-- Primer 3, 2. korak.
trditev: FIZ-OS-9/elektricni-krog#vozilo-2
besedilo: »Varovalka je v glavni žici, skozi katero teče vsota tokov vseh vej: $I = 3\,\text{A} + 1{,}5\,\text{A} + 4\,\text{A} = 8{,}5\,\text{A}$.« -/
theorem vozilo_2 (I U₁ U₂ U₃ : ℝ) (h : VzporednaN (12 * V) I (![U₁, U₂, U₃]) (![3 * A, 1.5 * A, 4 * A])) :
    I = 3 * A + 1.5 * A + 4 * A ∧ 3 * A + 1.5 * A + 4 * A = 8.5 * A :=
  ⟨(vozilo_obrazec _ _ _ _ _ _ _ _ h).2, by ring⟩

example := vozilo_2 _ _ _ _ vozilo_zgled

/-- Primer 3, 3. korak.
trditev: FIZ-OS-9/elektricni-krog#vozilo-3
besedilo: »Do meje varovalke ostane še: $10\,\text{A} - 8{,}5\,\text{A} = 1{,}5\,\text{A}$.« -/
theorem vozilo_3 : 10 * A - 8.5 * A = 1.5 * A := by ring

/-- Primer 3, presoja: s četrto vejo 2,5 A bi bil skupni tok K = 11 A, nad mejo 10 A. Ko varovalka v glavni žici prekine tok
(K = 0) in noben tok ni negativen, je tok 0 v vseh vejah.
trditev: FIZ-OS-9/elektricni-krog#vozilo-4
besedilo: »Ne smejo: $2{,}5\,\text{A}$ je več kot preostalih $1{,}5\,\text{A}$. Skupni tok bi bil $8{,}5\,\text{A} + 2{,}5\,\text{A} = 11\,\text{A}$, varovalka bi pregorela in ugasnile bi **vse** naprave, tudi monitor.« -/
theorem vozilo_4 (K : ℝ) (u i : Fin 4 → ℝ) (h : VzporednaN (12 * V) K u i)
    (hi : i 0 = 3 * A ∧ i 1 = 1.5 * A ∧ i 2 = 4 * A ∧ i 3 = 2.5 * A) :
    1.5 * A < 2.5 * A ∧ K = 8.5 * A + 2.5 * A ∧ 8.5 * A + 2.5 * A = 11 * A ∧ 10 * A < 11 * A ∧
    ∀ (u' j : Fin 4 → ℝ) (U' : ℝ), VzporednaN U' 0 u' j → (∀ k, 0 ≤ j k) → ∀ k, j k = 0 := by
  have e := ((vzporednaN _ _ _ _).mp h).2
  rw [Fin.sum_univ_four, hi.1, hi.2.1, hi.2.2.1, hi.2.2.2] at e
  refine ⟨by norm_num [V, A], by rw [e]; ring, by ring, by norm_num [V, A], fun u' j U' h' hj k => ?_⟩
  have e' := ((vzporednaN _ _ _ _).mp h').2
  exact (Finset.sum_eq_zero_iff_of_nonneg (fun k _ => hj k)).mp e'.symm k (Finset.mem_univ k)

/-- Štiri naprave v vozilu so dovoljen zgled vezave.
pomozno -/
theorem vozilo_zgled_4 : VzporednaN (12 * V) (11 * A) (fun _ : Fin 4 => 12 * V) (![3 * A, 1.5 * A, 4 * A, 2.5 * A]) := by
  rw [vzporednaN]
  refine ⟨fun _ => rfl, ?_⟩
  rw [Fin.sum_univ_four]
  show 11 * A = 3 * A + 1.5 * A + 4 * A + 2.5 * A
  ring

example := vozilo_4 _ _ _ vozilo_zgled_4 ⟨rfl, rfl, rfl, rfl⟩
example := (vozilo_4 _ _ _ vozilo_zgled_4 ⟨rfl, rfl, rfl, rfl⟩).2.2.2.2 (fun _ => 0) (fun _ => 0) 0
  ((vzporednaN _ _ _ _).mpr (by simp)) (fun _ => le_refl 0) 2

/-- Primer 3, odgovor.
trditev: FIZ-OS-9/elektricni-krog#vozilo-5
besedilo: »**Odgovor:** na aspiratorju je $12\,\text{V}$, skozi varovalko teče $8{,}5\,\text{A}$, do meje ostane le $1{,}5\,\text{A}$, zato blazine ne smejo vklopiti.« -/
theorem vozilo_5 (I U₁ U₂ U₃ : ℝ) (h : VzporednaN (12 * V) I (![U₁, U₂, U₃]) (![3 * A, 1.5 * A, 4 * A])) :
    U₃ = 12 * V ∧ I = 8.5 * A ∧ 10 * A - I = 1.5 * A ∧ 10 * A < I + 2.5 * A := by
  have e : I = 8.5 * A := (vozilo_2 I U₁ U₂ U₃ h).1.trans (vozilo_2 I U₁ U₂ U₃ h).2
  refine ⟨vozilo_1 I U₁ U₂ U₃ h, e, by rw [e]; ring, by rw [e]; norm_num [V, A]⟩

example := vozilo_5 _ _ _ _ vozilo_zgled

/-! ## Pogoste napake -/

/-- Napaka 1: tok pred prvo (I) in za drugo žarnico (I₂) je enak; pri toku I ≠ 0 drugi ne dobi polovice.
trditev: FIZ-OS-9/elektricni-krog#napaka-poraba
besedilo: »Tok se ne porabi: pri zaporedni vezavi ima eno samo pot, zato je povsod enak. Ampermeter pred prvo in za drugo žarnico kaže isto.« -/
theorem napaka_poraba (U U₁ U₂ I I₁ I₂ : ℝ) (h : Zaporedna U U₁ U₂ I I₁ I₂) (hI : I ≠ 0) :
    I = I₁ ∧ I₁ = I₂ ∧ I = I₂ ∧ I₂ ≠ I / 2 := by
  obtain ⟨h₁, h₂⟩ := zaporedni_tok _ _ _ _ _ _ h
  have e : I = I₂ := h₁.trans h₂
  refine ⟨h₁, h₂, e, fun h' => hI (by linarith)⟩

example := napaka_poraba 6 2 4 0.2 0.2 0.2 ((zaporedna _ _ _ _ _ _).mpr (by norm_num)) (by norm_num)

/-- Napaka 2: vsaka veja ima napetost U in pri U ≠ 0 ne polovice; deli se tok.
trditev: FIZ-OS-9/elektricni-krog#napaka-napetost
besedilo: »Vsaka veja pa je priključena na ista dva pola vira, zato ima vsaka polno napetost. Deli se tok, ne napetost.« -/
theorem napaka_napetost (U U₁ U₂ I I₁ I₂ : ℝ) (h : Vzporedna U U₁ U₂ I I₁ I₂) (hU : U ≠ 0) :
    U₁ = U ∧ U₂ = U ∧ U₁ ≠ U / 2 ∧ I = I₁ + I₂ := by
  obtain ⟨h₁, h₂⟩ := vzporedna_napetost _ _ _ _ _ _ h
  refine ⟨h₁.symm, by rw [← h₂, ← h₁], fun h' => hU (by linarith), vzporedni_2 _ _ _ _ _ _ h⟩

example := napaka_napetost 6 6 6 0.8 0.4 0.4 ((vzporedna _ _ _ _ _ _).mpr (by norm_num)) (by norm_num)

/-- Tok vira po dodani veji: k tokovom n vej (vsota I) se prišteje tok nove veje i₀.
pomozno -/
theorem nova_veja {n : ℕ} (U I K i₀ u₀ : ℝ) (u i u' : Fin n → ℝ) (prej : VzporednaN U I u i)
    (potem : VzporednaN U K (Fin.cons u₀ u' : Fin (n + 1) → ℝ) (Fin.cons i₀ i : Fin (n + 1) → ℝ)) :
    K = I + i₀ ∧ u₀ = U ∧ ∀ k, u' k = u k := by
  obtain ⟨h₁, h₂⟩ := (vzporednaN _ _ _ _).mp prej
  obtain ⟨k₁, k₂⟩ := (vzporednaN _ _ _ _).mp potem
  rw [Fin.sum_univ_succ] at k₂
  simp only [Fin.cons_zero, Fin.cons_succ] at k₂
  refine ⟨by rw [k₂, h₂]; ring, by simpa using k₁ 0, fun k => ?_⟩
  rw [h₁ k]; simpa using k₁ k.succ

/-- Dodana veja k eni sami: dovoljen zgled.
pomozno -/
theorem nova_veja_zgled : VzporednaN 6 0.4 (fun _ : Fin 1 => 6) (fun _ => 0.4) ∧
    VzporednaN 6 0.7 (Fin.cons 6 (fun _ : Fin 1 => 6) : Fin 2 → ℝ) (Fin.cons 0.3 (fun _ : Fin 1 => 0.4) : Fin 2 → ℝ) := by
  constructor
  · rw [vzporednaN]; exact ⟨fun _ => rfl, by simp⟩
  · rw [vzporednaN]
    refine ⟨fun k => by fin_cases k <;> rfl, ?_⟩
    rw [Fin.sum_univ_two]
    show (0.7 : ℝ) = 0.3 + 0.4
    norm_num

/-- Tok stare veje k je določen z njeno napetostjo (f k); po dodani veji so napetosti in tokovi starih vej enaki kot prej.
pomozno -/
theorem nova_veja_tok {n : ℕ} (f : Fin n → ℝ → ℝ) (U I K i₀ u₀ : ℝ) (u u' : Fin n → ℝ)
    (prej : VzporednaN U I u (fun k => f k (u k)))
    (potem : VzporednaN U K (Fin.cons u₀ u' : Fin (n + 1) → ℝ) (Fin.cons i₀ (fun k => f k (u' k)) : Fin (n + 1) → ℝ)) :
    K = I + i₀ ∧ u₀ = U ∧ (∀ k, u' k = U) ∧ ∀ k, f k (u' k) = f k (u k) := by
  have h₁ := ((vzporednaN _ _ _ _).mp prej).1
  have k₁ := ((vzporednaN _ _ _ _).mp potem).1
  have eu : u' = u := funext fun k => by rw [h₁ k]; simpa using k₁ k.succ
  subst eu
  have h := nova_veja U I K i₀ u₀ u' _ u' prej potem
  exact ⟨h.1, h.2.1, h₁, fun _ => rfl⟩

/-- Dodana veja k eni žarnici f(U) = U/15: dovoljen zgled.
pomozno -/
theorem nova_veja_zgled_tok : VzporednaN 6 0.4 (fun _ : Fin 1 => 6) (fun _ => 6 / 15) ∧
    VzporednaN 6 0.7 (Fin.cons 6 (fun _ : Fin 1 => 6) : Fin 2 → ℝ) (Fin.cons 0.3 (fun _ : Fin 1 => 6 / 15) : Fin 2 → ℝ) := by
  have e : (6 / 15 : ℝ) = 0.4 := by norm_num
  rw [e]; exact nova_veja_zgled

/-- Napaka 3: nova vzporedna veja s tokom i₀ > 0 poveča tok iz vira natanko za i₀, tokovi starih vej pa ostanejo enaki.
trditev: FIZ-OS-9/elektricni-krog#napaka-vec-porabnikov
besedilo: »Pri vzporedni vezavi vsaka nova veja doda svoj tok, zato tok iz vira **naraste**« -/
theorem napaka_vec_porabnikov {n : ℕ} (f : Fin n → ℝ → ℝ) (U I K i₀ u₀ : ℝ) (u u' : Fin n → ℝ)
    (prej : VzporednaN U I u (fun k => f k (u k)))
    (potem : VzporednaN U K (Fin.cons u₀ u' : Fin (n + 1) → ℝ) (Fin.cons i₀ (fun k => f k (u' k)) : Fin (n + 1) → ℝ))
    (hi : 0 < i₀) : K = I + i₀ ∧ I < K ∧ ∀ k, f k (u' k) = f k (u k) := by
  have e := nova_veja_tok f U I K i₀ u₀ u u' prej potem
  exact ⟨e.1, by linarith [e.1], e.2.2.2⟩

example := napaka_vec_porabnikov (fun _ x => x / 15) 6 0.4 0.7 0.3 6 (fun _ : Fin 1 => 6) (fun _ => 6) nova_veja_zgled_tok.1 nova_veja_zgled_tok.2 (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: zaporedna vezava in izpad.
trditev: FIZ-OS-9/elektricni-krog#povzetek-zaporedna
besedilo: »**Zaporedna vezava:** ena pot za tok, $I = I_1 = I_2$, $U = U_1 + U_2$. Če en porabnik izpade, ugasnejo vsi.« -/
theorem povzetek_zaporedna (U U₁ U₂ I I₁ I₂ : ℝ) (h : Zaporedna U U₁ U₂ I I₁ I₂) :
    (I = I₁ ∧ I₁ = I₂) ∧ U = U₁ + U₂ ∧ (I₁ = 0 ∨ I₂ = 0 → I₁ = 0 ∧ I₂ = 0) :=
  ⟨zaporedni_tok _ _ _ _ _ _ h, (zaporedna_napetost _ _ _ _ _ _ h).1, fun h' => (zaporedni_izpad _ _ _ _ _ _ h h').2⟩

example := (povzetek_zaporedna 6 6 0 0 0 0 ((zaporedna _ _ _ _ _ _).mpr (by norm_num))).2.2 (Or.inl rfl)

/-- Povzetek: vzporedna vezava; ob izpadu prvega (W₁, W₂, K po izpadu) teče skozi drugega (odvisnost f) isti tok.
trditev: FIZ-OS-9/elektricni-krog#povzetek-vzporedna
besedilo: »**Vzporedna vezava:** več vej, $U = U_1 = U_2$, $I = I_1 + I_2$. Če en porabnik izpade, drugi delujejo naprej.« -/
theorem povzetek_vzporedna (f : ℝ → ℝ) (U U₁ U₂ I I₁ W₁ W₂ K : ℝ) (prej : Vzporedna U U₁ U₂ I I₁ (f U₂))
    (potem : Vzporedna U W₁ W₂ K 0 (f W₂)) : (U = U₁ ∧ U₁ = U₂) ∧ I = I₁ + f U₂ ∧ f W₂ = f U₂ :=
  ⟨vzporedna_napetost _ _ _ _ _ _ prej, vzporedni_2 _ _ _ _ _ _ prej,
    (vzporedni_izpad f U U₁ U₂ I I₁ W₁ W₂ K prej potem).2.1⟩

example := povzetek_vzporedna (fun x => x / 15) 6 6 6 0.8 0.4 6 6 0.4 ((vzporedna _ _ _ _ _ _).mpr (by norm_num))
  ((vzporedna _ _ _ _ _ _).mpr (by norm_num))

/-- Povzetek: dodani porabnik s tokom i₀ > 0.
trditev: FIZ-OS-9/elektricni-krog#povzetek-dodani
besedilo: »Pri vzporedni vezavi vsak dodani porabnik poveča tok skozi vir.« -/
theorem povzetek_dodani {n : ℕ} (f : Fin n → ℝ → ℝ) (U I K i₀ u₀ : ℝ) (u u' : Fin n → ℝ)
    (prej : VzporednaN U I u (fun k => f k (u k)))
    (potem : VzporednaN U K (Fin.cons u₀ u' : Fin (n + 1) → ℝ) (Fin.cons i₀ (fun k => f k (u' k)) : Fin (n + 1) → ℝ))
    (hi : 0 < i₀) : I < K := (napaka_vec_porabnikov f U I K i₀ u₀ u u' prej potem hi).2.1

example := povzetek_dodani (fun _ x => x / 15) 6 0.4 0.7 0.3 6 (fun _ : Fin 1 => 6) (fun _ => 6) nova_veja_zgled_tok.1 nova_veja_zgled_tok.2 (by norm_num)

/-! ## Bolj natančno -/

/-- Ohranitev naboja: v času t > 0 priteče v vozlišče I·t, odteče I₁·t + I₂·t.
besedilo-kratko: obrazec v svoji vrstici je krajši od 15 znakov
trditev: FIZ-OS-9/elektricni-krog#naboj
besedilo: »$$I = I_1 + I_2$$« -/
theorem naboj (I I₁ I₂ t : ℝ) (ht : 0 < t) (ohranitev : I * t = I₁ * t + I₂ * t) : I = I₁ + I₂ := by
  have : (I - (I₁ + I₂)) * t = 0 := by linear_combination ohranitev
  rcases mul_eq_zero.mp this with h | h
  · linarith
  · exact absurd h ht.ne'

example := naboj 0.8 0.4 0.4 1 (by norm_num) (by norm_num)

/-- Brez razcepa: v vsaki točki priteče in odteče enako naboja, v prvi I·t = I₁·t in v drugi I₁·t = I₂·t.
trditev: FIZ-OS-9/elektricni-krog#brez-razcepa
besedilo: »V zaporedni vezavi ni razcepa, zato je tok povsod enak.« -/
theorem brez_razcepa (I I₁ I₂ t : ℝ) (ht : 0 < t) (prva : I * t = I₁ * t) (druga : I₁ * t = I₂ * t) : I = I₁ ∧ I₁ = I₂ :=
  ⟨mul_right_cancel₀ ht.ne' prva, mul_right_cancel₀ ht.ne' druga⟩

example := brez_razcepa 0.2 0.2 0.2 1 (by norm_num) (by norm_num) (by norm_num)

/-- Ohranitev energije: naboj q ≠ 0 prejme na viru energijo W = U·q in jo odda porabnikoma, W₁ = U₁·q in W₂ = U₂·q.
besedilo-kratko: obrazec v svoji vrstici je krajši od 15 znakov
trditev: FIZ-OS-9/elektricni-krog#energija
besedilo: »$$U = U_1 + U_2$$« -/
theorem energija (U U₁ U₂ q W W₁ W₂ : ℝ) (hq : q ≠ 0) (h : U = W / q) (h₁ : U₁ = W₁ / q) (h₂ : U₂ = W₂ / q)
    (ohranitev : W = W₁ + W₂) : U = U₁ + U₂ := by
  rw [h, h₁, h₂, ohranitev]; field_simp

example := energija 6 2 4 2 12 4 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Vzporedno: napetost je razlika potencialov φ med istima točkama a, b kroga.
besedilo-kratko: obrazec v svoji vrstici je krajši od 15 znakov
trditev: FIZ-OS-9/elektricni-krog#iste-tocke
besedilo: »$$U = U_1 = U_2$$« -/
theorem iste_tocke {T : Type} (φ : T → ℝ) (a b a₁ b₁ a₂ b₂ : T) (U U₁ U₂ : ℝ) (h₁ : a₁ = a ∧ b₁ = b) (h₂ : a₂ = a ∧ b₂ = b)
    (hU : U = φ a - φ b) (hU₁ : U₁ = φ a₁ - φ b₁) (hU₂ : U₂ = φ a₂ - φ b₂) : U = U₁ ∧ U₁ = U₂ := by
  obtain ⟨rfl, rfl⟩ := h₁
  obtain ⟨rfl, rfl⟩ := h₂
  exact ⟨by rw [hU, hU₁], by rw [hU₁, hU₂]⟩

example := iste_tocke (fun n : ℕ => (n : ℝ)) 6 0 6 0 6 0 6 6 6 ⟨rfl, rfl⟩ ⟨rfl, rfl⟩ (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: pri vzporedni vezavi se napetost ne deli.
trditev: FIZ-OS-9/elektricni-krog#sestra-1
besedilo: »Napetost se deli pri zaporedni vezavi. Pri vzporedni so vse veje na istih dveh polih vira.« -/
theorem sestra_1 (U U₁ U₂ W₁ W₂ I I₁ I₂ K K₁ K₂ : ℝ) (z : Zaporedna U U₁ U₂ I I₁ I₂) (v : Vzporedna U W₁ W₂ K K₁ K₂) :
    U = U₁ + U₂ ∧ W₁ = U ∧ W₂ = U := by
  obtain ⟨h₁, h₂⟩ := vzporedna_napetost _ _ _ _ _ _ v
  exact ⟨(zaporedna_napetost _ _ _ _ _ _ z).1, h₁.symm, by rw [← h₂, ← h₁]⟩

example := sestra_1 6 2 4 6 6 0.2 0.2 0.2 0.8 0.4 0.4 ((zaporedna _ _ _ _ _ _).mpr (by norm_num))
  ((vzporedna _ _ _ _ _ _).mpr (by norm_num))

/-- Kviz 1, izid: vsaka luč ima napetost vira in tok f₂(U) ne glede na tok I₁ v drugi veji.
trditev: FIZ-OS-9/elektricni-krog#sestra-2
besedilo: »Vsaka luč ima napetost vira in deluje neodvisno od drugih.« -/
theorem sestra_2 (f₂ : ℝ → ℝ) (U U₁ U₂ I I₁ : ℝ) (h : Vzporedna U U₁ U₂ I I₁ (f₂ U₂)) :
    U₁ = U ∧ U₂ = U ∧ f₂ U₂ = f₂ U := by
  obtain ⟨h₁, h₂⟩ := vzporedna_napetost _ _ _ _ _ _ h
  have e : U₂ = U := by rw [← h₂, ← h₁]
  exact ⟨h₁.symm, e, by rw [e]⟩

example := sestra_2 (fun x => x / 15) 6 6 6 0.4 0 ((vzporedna _ _ _ _ _ _).mpr (by norm_num))

/-- Kviz 2: 0,25 A bi bila polovica toka; deli se napetost U = U₁ + U₂.
trditev: FIZ-OS-9/elektricni-krog#dve-1
besedilo: »Tok se ne deli med zaporedno vezane žarnice. Deli se napetost.« -/
theorem dve_1 (U U₁ U₂ I I₂ : ℝ) (h : Zaporedna U U₁ U₂ I (0.5 * A) I₂) : 0.5 * A / 2 = 0.25 * A ∧ I₂ ≠ 0.25 * A ∧
    U = U₁ + U₂ := by
  obtain ⟨-, h₂⟩ := zaporedni_tok _ _ _ _ _ _ h
  refine ⟨by ring, ?_, (zaporedna_napetost _ _ _ _ _ _ h).1⟩
  rw [← h₂]; norm_num [V, A]

example := dve_1 6 2 4 0.5 0.5 ((zaporedna _ _ _ _ _ _).mpr (by norm_num [V, A]))

/-- Kviz 2: 0,5 + 0,5 = 1 A ni tok v zaporedni vezavi.
trditev: FIZ-OS-9/elektricni-krog#dve-2
besedilo: »Tokov v zaporedni vezavi ne seštevamo: obstaja ena sama pot in en sam tok.« -/
theorem dve_2 (U U₁ U₂ I I₂ : ℝ) (h : Zaporedna U U₁ U₂ I (0.5 * A) I₂) : 0.5 * A + 0.5 * A = 1 * A ∧ I₂ = I ∧
    I₂ ≠ 1 * A := by
  obtain ⟨h₁, h₂⟩ := zaporedni_tok _ _ _ _ _ _ h
  refine ⟨by ring, by rw [← h₂, ← h₁], ?_⟩
  rw [← h₂]; norm_num [V, A]

example := dve_2 6 2 4 0.5 0.5 ((zaporedna _ _ _ _ _ _).mpr (by norm_num [V, A]))

/-- Kviz 2: enakost tokov velja za vse napetosti U, U₁, U₂.
trditev: FIZ-OS-9/elektricni-krog#dve-3
besedilo: »Napetosti ne potrebujemo. Pri zaporedni vezavi je tok povsod enak, ne glede na napetost.« -/
theorem dve_3 : ∀ U U₁ U₂ I I₂ : ℝ, Zaporedna U U₁ U₂ I (0.5 * A) I₂ → I₂ = 0.5 * A :=
  fun _ _ _ _ _ h => (zaporedni_tok _ _ _ _ _ _ h).2.symm

example := dve_3 6 2 4 0.5 0.5 ((zaporedna _ _ _ _ _ _).mpr (by norm_num [V, A]))

/-- Kviz 2, izid.
trditev: FIZ-OS-9/elektricni-krog#dve-4
besedilo: »Pri zaporedni vezavi imajo naboji samo eno pot, zato je tok skozi vse porabnike enak: $0{,}5\,\text{A}$.« -/
theorem dve_4 (U U₁ U₂ I I₂ : ℝ) (h : Zaporedna U U₁ U₂ I (0.5 * A) I₂) : I₂ = 0.5 * A ∧ I = 0.5 * A := by
  obtain ⟨h₁, h₂⟩ := zaporedni_tok _ _ _ _ _ _ h
  exact ⟨h₂.symm, h₁⟩

example := dve_4 6 2 4 0.5 0.5 ((zaporedna _ _ _ _ _ _).mpr (by norm_num [V, A]))

/-- Kviz 3: dve enaki žarnici zaporedno (U > 0): vsaka ima manj od U, tok je manjši kot pri eni.
trditev: FIZ-OS-9/elektricni-krog#razvrsti-1
besedilo: »Pri dveh zaporednih žarnicah tok ni večji kot pri eni: vsaka dobi le del napetosti, zato je tok manjši.« -/
theorem razvrsti_1 (f : ℝ → ℝ) (hf : Zarnica f) (U U₁ U₂ I : ℝ) (hU : 0 < U) (h : Zaporedna U U₁ U₂ I (f U₁) (f U₂)) :
    U₁ < U ∧ U₂ < U ∧ I < f U := by
  have e := enaki_zaporedno f hf U U₁ U₂ I hU h
  exact ⟨by linarith [e.1], by linarith [e.2.1], e.2.2.2.2⟩

example := razvrsti_1 (fun x => x / 15) zgled_zarnice 6 3 3 0.2 (by norm_num) ((zaporedna _ _ _ _ _ _).mpr (by norm_num))

/-- Kviz 3, vrstni red B < A < C: I zaporedno, f(U) ena sama, K vzporedno.
trditev: FIZ-OS-9/elektricni-krog#razvrsti-2
besedilo: »To je obratno. Pri vzporedni vezavi se tokova vej seštejeta, zato je tok skozi baterijo največji.« -/
theorem razvrsti_2 (f : ℝ → ℝ) (hf : Zarnica f) (U U₁ U₂ I W₁ W₂ K : ℝ) (hU : 0 < U)
    (z : Zaporedna U U₁ U₂ I (f U₁) (f U₂)) (v : Vzporedna U W₁ W₂ K (f W₁) (f W₂)) :
    K = f W₁ + f W₂ ∧ I < f U ∧ f U < K ∧ I < K := by
  have a := (enaki_zaporedno f hf U U₁ U₂ I hU z).2.2.2.2
  have b := (sosolec f hf U W₁ W₂ K hU v).2.2.2.2
  exact ⟨b.1, a, b.2, a.trans b.2⟩

example := razvrsti_2 (fun x => x / 15) zgled_zarnice 6 3 3 0.2 6 6 0.8 (by norm_num)
  ((zaporedna _ _ _ _ _ _).mpr (by norm_num)) ((vzporedna _ _ _ _ _ _).mpr (by norm_num))

/-- Kviz 3: vsota tokov dveh vej je večja od toka ene žarnice.
trditev: FIZ-OS-9/elektricni-krog#razvrsti-3
besedilo: »Pri vzporedni vezavi teče skozi baterijo vsota tokov obeh vej, torej več kot pri eni žarnici.« -/
theorem razvrsti_3 (f : ℝ → ℝ) (hf : Zarnica f) (U W₁ W₂ K : ℝ) (hU : 0 < U) (v : Vzporedna U W₁ W₂ K (f W₁) (f W₂)) :
    K = f W₁ + f W₂ ∧ f U < K := (sosolec f hf U W₁ W₂ K hU v).2.2.2.2

example := razvrsti_3 (fun x => x / 15) zgled_zarnice 6 6 6 0.8 (by norm_num) ((vzporedna _ _ _ _ _ _).mpr (by norm_num))

/-- Kviz 3, izid.
trditev: FIZ-OS-9/elektricni-krog#razvrsti-4
besedilo: »Zaporedno vezani žarnici dobita vsaka le del napetosti, zato je tok manjši kot pri eni. Pri vzporedni ima vsaka žarnica polno napetost in svoj tok, skozi baterijo pa teče njuna vsota, torej dvakrat več kot pri eni.« -/
theorem razvrsti_4 (f : ℝ → ℝ) (hf : Zarnica f) (U U₁ U₂ I W₁ W₂ K : ℝ) (hU : 0 < U)
    (z : Zaporedna U U₁ U₂ I (f U₁) (f U₂)) (v : Vzporedna U W₁ W₂ K (f W₁) (f W₂)) :
    (U₁ < U ∧ U₂ < U ∧ I < f U) ∧ W₁ = U ∧ W₂ = U ∧ K = f W₁ + f W₂ ∧ K = 2 * f U := by
  have e := enaki_vzporedno f U W₁ W₂ K v
  exact ⟨razvrsti_1 f hf U U₁ U₂ I hU z, e.1, e.2.1, vzporedni_2 _ _ _ _ _ _ v, e.2.2.2.2⟩

example := razvrsti_4 (fun x => x / 15) zgled_zarnice 6 3 3 0.2 6 6 0.8 (by norm_num)
  ((zaporedna _ _ _ _ _ _).mpr (by norm_num)) ((vzporedna _ _ _ _ _ _).mpr (by norm_num))

/-- Kviz 4: nova luč doda svoj tok i₀ > 0, tokovi starih vej ostanejo enaki.
trditev: FIZ-OS-9/elektricni-krog#se-ena-luc-1
besedilo: »Nova veja ne vzame toka drugim vejam, ampak doda svojega. Tok iz vira se poveča.« -/
theorem se_ena_luc_1 {n : ℕ} (f : Fin n → ℝ → ℝ) (U I K i₀ u₀ : ℝ) (u u' : Fin n → ℝ)
    (prej : VzporednaN U I u (fun k => f k (u k)))
    (potem : VzporednaN U K (Fin.cons u₀ u' : Fin (n + 1) → ℝ) (Fin.cons i₀ (fun k => f k (u' k)) : Fin (n + 1) → ℝ))
    (hi : 0 < i₀) : (∀ k, f k (u' k) = f k (u k)) ∧ K = I + i₀ ∧ I < K :=
  have e := napaka_vec_porabnikov f U I K i₀ u₀ u u' prej potem hi
  ⟨e.2.2, e.1, e.2.1⟩

example := se_ena_luc_1 (fun _ x => x / 15) 6 0.4 0.7 0.3 6 (fun _ : Fin 1 => 6) (fun _ => 6) nova_veja_zgled_tok.1 nova_veja_zgled_tok.2 (by norm_num)

/-- Kviz 4: napetosti vseh vej so po dodani luči enake napetosti vira.
trditev: FIZ-OS-9/elektricni-krog#se-ena-luc-2
besedilo: »Pri vzporedni vezavi se napetost ne deli: vsaka veja ima napetost vira.« -/
theorem se_ena_luc_2 {n : ℕ} (U K : ℝ) (u i : Fin n → ℝ) (h : VzporednaN U K u i) : ∀ k, u k = U :=
  ((vzporednaN _ _ _ _).mp h).1

example := se_ena_luc_2 6 0.4 _ _ nova_veja_zgled.1

/-- Kviz 4: tok v glavni žici je vsota tokov vej, zato z novo vejo naraste.
trditev: FIZ-OS-9/elektricni-krog#se-ena-luc-3
besedilo: »Po glavni žici teče vsota tokov vseh vej, zato je tok večji.« -/
theorem se_ena_luc_3 {n : ℕ} (f : Fin n → ℝ → ℝ) (U I K i₀ u₀ : ℝ) (u u' : Fin n → ℝ)
    (prej : VzporednaN U I u (fun k => f k (u k)))
    (potem : VzporednaN U K (Fin.cons u₀ u' : Fin (n + 1) → ℝ) (Fin.cons i₀ (fun k => f k (u' k)) : Fin (n + 1) → ℝ))
    (hi : 0 < i₀) : I = ∑ k, f k (u k) ∧ K = i₀ + ∑ k, f k (u' k) ∧ I < K := by
  have e := napaka_vec_porabnikov f U I K i₀ u₀ u u' prej potem hi
  have e' := ((vzporednaN _ _ _ _).mp prej).2
  exact ⟨e', by rw [e.1, e', Finset.sum_congr rfl fun k _ => e.2.2 k]; ring, e.2.1⟩

example := se_ena_luc_3 (fun _ x => x / 15) 6 0.4 0.7 0.3 6 (fun _ : Fin 1 => 6) (fun _ => 6) nova_veja_zgled_tok.1 nova_veja_zgled_tok.2 (by norm_num)

/-- Kviz 4, izid: napetosti starih luči se ne spremenijo, zato tudi njihovi tokovi f k (u k) ne.
trditev: FIZ-OS-9/elektricni-krog#se-ena-luc-4
besedilo: »Vsaka veja ima napetost vira in svoj tok. V glavni žici se tokovi vseh vej seštejejo, zato nova luč tok skozi varovalko poveča, druge luči pa ostanejo enake.« -/
theorem se_ena_luc_4 {n : ℕ} (f : Fin n → ℝ → ℝ) (U I K i₀ u₀ : ℝ) (u u' : Fin n → ℝ)
    (prej : VzporednaN U I u (fun k => f k (u k)))
    (potem : VzporednaN U K (Fin.cons u₀ u' : Fin (n + 1) → ℝ) (Fin.cons i₀ (fun k => f k (u' k)) : Fin (n + 1) → ℝ))
    (hi : 0 < i₀) : u₀ = U ∧ (∀ k, u' k = U) ∧ (∀ k, f k (u' k) = f k (u k)) ∧ K = I + i₀ ∧ I < K := by
  have h := nova_veja_tok f U I K i₀ u₀ u u' prej potem
  exact ⟨h.2.1, h.2.2.1, h.2.2.2, h.1, by linarith [h.1]⟩

example := se_ena_luc_4 (fun _ x => x / 15) 6 0.4 0.7 0.3 6 (fun _ : Fin 1 => 6) (fun _ => 6) nova_veja_zgled_tok.1 nova_veja_zgled_tok.2 (by norm_num)

/-- Kviz 5: 1,2 + 0,5 = 1,7 A ni tok druge veje.
trditev: FIZ-OS-9/elektricni-krog#drugi-1
besedilo: »Tu si seštel skupni tok in tok veje. Skupni tok je že vsota, zato tok druge veje dobiš z odštevanjem.« -/
theorem drugi_1 (U U₁ U₂ I₂ : ℝ) (h : Vzporedna U U₁ U₂ (1.2 * A) (0.5 * A) I₂) : 1.2 * A + 0.5 * A = 1.7 * A ∧
    1.2 * A = 0.5 * A + I₂ ∧ I₂ ≠ 1.7 * A := by
  have e := vzporedni_2 _ _ _ _ _ _ h
  refine ⟨by ring, e, fun h' => ?_⟩
  rw [h'] at e; norm_num [V, A] at e

example := drugi_1 6 6 6 0.7 ((vzporedna _ _ _ _ _ _).mpr (by norm_num [V, A]))

/-- Kviz 5: polovica 0,6 A ni tok druge veje; tokova sta polovična natanko, ko sta enaka.
trditev: FIZ-OS-9/elektricni-krog#drugi-2
besedilo: »To je polovica skupnega toka. Tok se razdeli na pol le pri enakih porabnikih, tu pa je v prvi veji $0{,}5\,\text{A}$.« -/
theorem drugi_2 (U U₁ U₂ I I₁ I₂ : ℝ) (h : Vzporedna U U₁ U₂ I I₁ I₂) : 1.2 * A / 2 = 0.6 * A ∧
    (I₂ = I / 2 ↔ I₁ = I₂) ∧ 0.5 * A ≠ 0.6 * A := by
  have e := vzporedni_2 _ _ _ _ _ _ h
  refine ⟨by ring, ?_, by norm_num [V, A]⟩
  constructor <;> intro h' <;> linarith

example := drugi_2 6 6 6 1.2 0.5 0.7 ((vzporedna _ _ _ _ _ _).mpr (by norm_num))

/-- Kviz 5: 1,2 A v drugi veji bi pomenilo tok 0 v prvi.
trditev: FIZ-OS-9/elektricni-krog#drugi-3
besedilo: »Enak tok povsod velja za zaporedno vezavo. Pri vzporedni se tok razdeli po vejah.« -/
theorem drugi_3 (U U₁ U₂ I I₁ I₂ : ℝ) (h : Vzporedna U U₁ U₂ I I₁ I₂) : I = I₁ + I₂ ∧ (I₂ = I ↔ I₁ = 0) := by
  have e := vzporedni_2 _ _ _ _ _ _ h
  refine ⟨e, ?_⟩
  constructor <;> intro h' <;> linarith

example := drugi_3 6 6 6 1.2 0.5 0.7 ((vzporedna _ _ _ _ _ _).mpr (by norm_num))

/-- Kviz 5, izid.
trditev: FIZ-OS-9/elektricni-krog#drugi-4
besedilo: »Velja $I = I_1 + I_2$, zato je $I_2 = I - I_1 = 1{,}2\,\text{A} - 0{,}5\,\text{A} = 0{,}7\,\text{A}$.« -/
theorem drugi_4 (U U₁ U₂ I₂ : ℝ) (h : Vzporedna U U₁ U₂ (1.2 * A) (0.5 * A) I₂) : 1.2 * A = 0.5 * A + I₂ ∧
    I₂ = 1.2 * A - 0.5 * A ∧ 1.2 * A - 0.5 * A = 0.7 * A := by
  have e := vzporedni_2 _ _ _ _ _ _ h
  exact ⟨e, by linarith, by ring⟩

example := drugi_4 6 6 6 0.7 ((vzporedna _ _ _ _ _ _).mpr (by norm_num [V, A]))

end Evklid.Lekcije.FIZ_OS_9.ElektricniKrog
