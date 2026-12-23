/-
vir: content/lessons/KEM-OS-9/raztopine.md
sha256: 66bbf06d53f1e05a190fad4f9afe1df1c1f14fb0db9539965faa4654882459b6
Model: raztopina je par mas (topljenec, topilo) v gramih (nenegativnost je predpostavka, kjer je potrebna), masa raztopine je njuna vsota (masi se ohranita), masni delež je
`m(topljenca) / m(raztopine)`, masna koncentracija `m(topljenca) / V(raztopine)` v g/L. Mase, prostornine in deleži so realna števila,
odstotek je stotina, mililiter tisočina litra. Dolivanje vode poveča le maso topila; odlivanje homogene raztopine pusti enak del obeh mas.
»Skoraj natanko 1 g« na mililiter in »blizu 1000 g/L« pomenita odstopanje gostote največ 1 %. Približki so dokazani z mejami, ki
ustrezajo zapisanim mestom.
Ni v Leanu: same definicije (masni delež, masna koncentracija, gostota, topljenec, topilo), nasvet, kdaj izbrati kateri podatek, barva
raztopine v simulaciji, priprava v merilni bučki, prostornina 1003 mL (izmerjena), neseštevanje prostornin, podatki na embalaži in zgodba.
-/
module

public import Mathlib

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_9.Raztopine

/-- Raztopina, opisana z masama (g) topljenca in topila. -/
@[ext] structure Raztopina where
  /-- masa topljenca -/
  topljenec : ℝ
  /-- masa topila -/
  topilo : ℝ

namespace Raztopina

/-- Masa raztopine (g). -/
def masa (r : Raztopina) : ℝ := r.topljenec + r.topilo

/-- Masni delež topljenca. -/
noncomputable def delez (r : Raztopina) : ℝ := r.topljenec / r.masa

/-- Raztopina po dolivanju `x` gramov topila. -/
def dolij (r : Raztopina) (x : ℝ) : Raztopina := ⟨r.topljenec, r.topilo + x⟩

/-- Del `f` homogene raztopine (npr. polovica): enak del topljenca in topila. -/
def del (r : Raztopina) (f : ℝ) : Raztopina := ⟨f * r.topljenec, f * r.topilo⟩

end Raztopina

open Raztopina

/-- Masna koncentracija (g/L) pri masi topljenca `m` (g) in prostornini raztopine `V` (L). -/
noncomputable def γ (m V : ℝ) : ℝ := m / V

/-- Mililiter, izražen v litrih. -/
noncomputable def mL : ℝ := 1 / 1000

/-- Odstotek: `p %` je `p` stotin. -/
noncomputable def odst (p : ℝ) : ℝ := p / 100

/-- Trak iz 100 kvadratkov po 1 g: prvih 10 je sol, ostalih 90 voda; sol je desetina.
trditev: KEM-OS-9/raztopine#trak
besedilo: »Prvih $10$ kvadratkov pobarvaj, to je sol. Ostalih $90$ pusti belih, to je voda. Sol predstavlja desetino traku.« -/
theorem trak : ((Finset.range 100).filter (· < 10)).card = 10 ∧ ((Finset.range 100).filter (¬ · < 10)).card = 90 ∧
    (⟨10, 90⟩ : Raztopina).delez = 1 / 10 := by
  refine ⟨by decide, by decide, by norm_num [delez, masa]⟩

/-- Masi topljenca in topila se seštejeta.
trditev: KEM-OS-9/raztopine#masi-se-sestejeta
besedilo: »Masi se seštejeta: $10\,\text{g} + 90\,\text{g} = 100\,\text{g}$.« -/
theorem masi_se_sestejeta : (⟨10, 90⟩ : Raztopina).masa = 10 + 90 ∧ (⟨10, 90⟩ : Raztopina).masa = 100 := by
  norm_num [masa]

/-- Pri dolivanju vode ostane sol, raztopina pa ima večjo maso.
trditev: KEM-OS-9/raztopine#dolivanje
besedilo: »Soli ostane $10\,\text{g}$, vode dolivamo. Trak se daljša, pobarvanih kvadratkov pa je še vedno $10$:« -/
theorem dolivanje (x : ℝ) (hx : 0 < x) : ((⟨10, 90⟩ : Raztopina).dolij x).topljenec = 10 ∧
    (⟨10, 90⟩ : Raztopina).masa < ((⟨10, 90⟩ : Raztopina).dolij x).masa := by
  constructor
  · rfl
  · norm_num [dolij, masa]; linarith

example := dolivanje 100 (by norm_num)

/-- Tabela, prva vrstica.
trditev: KEM-OS-9/raztopine#tabela-1
besedilo: »| $10\,\text{g}$ | $90\,\text{g}$ | $100\,\text{g}$ | $0{,}10 = 10\,\%$ |« -/
theorem tabela_1 : (⟨10, 90⟩ : Raztopina).masa = 100 ∧ (⟨10, 90⟩ : Raztopina).delez = 0.10 ∧ 0.10 = odst 10 := by
  norm_num [masa, delez, odst]

/-- Tabela, druga vrstica.
trditev: KEM-OS-9/raztopine#tabela-2
besedilo: »| $10\,\text{g}$ | $190\,\text{g}$ | $200\,\text{g}$ | $0{,}05 = 5\,\%$ |« -/
theorem tabela_2 : (⟨10, 190⟩ : Raztopina).masa = 200 ∧ (⟨10, 190⟩ : Raztopina).delez = 0.05 ∧ 0.05 = odst 5 := by
  norm_num [masa, delez, odst]

/-- Tabela, tretja vrstica.
trditev: KEM-OS-9/raztopine#tabela-3
besedilo: »| $10\,\text{g}$ | $390\,\text{g}$ | $400\,\text{g}$ | $0{,}025 = 2{,}5\,\%$ |« -/
theorem tabela_3 : (⟨10, 390⟩ : Raztopina).masa = 400 ∧ (⟨10, 390⟩ : Raztopina).delez = 0.025 ∧ 0.025 = odst 2.5 := by
  norm_num [masa, delez, odst]

/-- Če se z dolivanjem masa raztopine podvoji, se delež razpolovi, masa topljenca pa ostane.
trditev: KEM-OS-9/raztopine#razpolovitev
besedilo: »Ko se masa raztopine podvoji, se delež soli razpolovi. Soli ni nič manj, le porazdeljena je po večji masi.« -/
theorem razpolovitev (r : Raztopina) (x : ℝ) (h : (r.dolij x).masa = 2 * r.masa) :
    (r.dolij x).delez = r.delez / 2 ∧ (r.dolij x).topljenec = r.topljenec := by
  refine ⟨?_, rfl⟩
  rw [delez, h, delez, div_div, mul_comm 2]; rfl

example := razpolovitev ⟨10, 90⟩ 100 (by norm_num [dolij, masa])

/-- Vsak neprazen del homogene raztopine ima enak delež.
pomozno -/
theorem del_delez (r : Raztopina) (f : ℝ) (hf : f ≠ 0) : (r.del f).delez = r.delez := by
  simp only [delez, del, masa]
  rw [← mul_add, mul_div_mul_left _ _ hf]

/-- Polovica raztopine: 5 g soli v 50 g, delež je enak kot prej, pri vsakem odlivanju.
trditev: KEM-OS-9/raztopine#odlivanje
besedilo: »Ostane $5\,\text{g}$ soli v $50\,\text{g}$ raztopine, delež je še vedno $10\,\%$. Raztopina je homogena (povsod enako sestavljena), zato z odlivanjem odvzameš sol in vodo v enakem razmerju.« -/
theorem odlivanje : ((⟨10, 90⟩ : Raztopina).del (1 / 2)).topljenec = 5 ∧ ((⟨10, 90⟩ : Raztopina).del (1 / 2)).masa = 50 ∧
    ((⟨10, 90⟩ : Raztopina).del (1 / 2)).delez = odst 10 ∧
    ∀ (r : Raztopina) (f : ℝ), f ≠ 0 → (r.del f).delez = r.delez := by
  refine ⟨?_, ?_, ?_, del_delez⟩ <;> norm_num [del, masa, delez, odst]

example := odlivanje.2.2.2 ⟨10, 90⟩ (1 / 4) (by norm_num)

/-- Masa topljenca iz deleža.
pomozno -/
theorem topljenec_iz_deleza (r : Raztopina) (h : 0 < r.masa) : r.topljenec = r.delez * r.masa := by
  rw [delez, div_mul_cancel₀ _ h.ne']

/-- Delež je med 0 in 1.
pomozno -/
theorem delez_meje (r : Raztopina) (h₁ : 0 ≤ r.topljenec) (h₂ : 0 ≤ r.topilo) : 0 ≤ r.delez ∧ r.delez ≤ 1 := by
  have h : 0 ≤ r.masa := add_nonneg h₁ h₂
  exact ⟨div_nonneg h₁ h, div_le_one_of_le₀ (by rw [masa]; linarith) h⟩

/-- Masni delež je neodvisen od enote za maso (faktor `k`), leži med 0 in 1, 0,025 je 2,5 %, obrnjen obrazec da maso topljenca.
trditev: KEM-OS-9/raztopine#masni-delez-lastnosti
besedilo: »Obe masi v ulomku sta v istih enotah, zato se enota okrajša. Masni delež je **brez enote** in vedno med $0$ in $1$. V odstotke ga pretvoriš z množenjem s $100$: $w = 0{,}025$ je $2{,}5\,\%$. Če iščeš maso topljenca, formulo obrneš: $m(\text{topljenca}) = w \cdot m(\text{raztopine})$.« -/
theorem masni_delez_lastnosti (r : Raztopina) (h₁ : 0 ≤ r.topljenec) (h₂ : 0 ≤ r.topilo) (h : 0 < r.masa) :
    (∀ k : ℝ, k ≠ 0 → k * r.topljenec / (k * r.masa) = r.delez) ∧ (0 ≤ r.delez ∧ r.delez ≤ 1) ∧
    (0.025 * 100 = (2.5 : ℝ) ∧ 0.025 = odst 2.5) ∧ r.topljenec = r.delez * r.masa :=
  ⟨fun _ hk => mul_div_mul_left _ _ hk, delez_meje r h₁ h₂, by norm_num [odst], topljenec_iz_deleza r h⟩

example := (masni_delez_lastnosti ⟨10, 390⟩ (by norm_num) (by norm_num) (by norm_num [masa])).1 1000 (by norm_num)

/-- Masa topljenca iz koncentracije.
pomozno -/
theorem topljenec_iz_koncentracije (m V : ℝ) (hV : 0 < V) : m = γ m V * V := by
  rw [γ, div_mul_cancel₀ _ hV.ne']

/-- Mililitri v litre in obrnjen obrazec za maso topljenca.
trditev: KEM-OS-9/raztopine#koncentracija-obrnjena
besedilo: »Prostornino v mililitrih najprej pretvori v litre: $250\,\text{mL} = 0{,}250\,\text{L}$. Obrnjena oblika je $m(\text{topljenca}) = \gamma \cdot V(\text{raztopine})$.« -/
theorem koncentracija_obrnjena : 250 * mL = 0.250 ∧ ∀ m V : ℝ, 0 < V → m = γ m V * V :=
  ⟨by norm_num [mL], topljenec_iz_koncentracije⟩

example := koncentracija_obrnjena.2 9 1 (by norm_num)

/-- Napis »NaCl 0,9 %«: 0,9 g v 100 mL je 9 g/L; če ima mililiter raztopine maso 1 g (z odstopanjem do 1 %), je delež približno 0,9 %.
trditev: KEM-OS-9/raztopine#fizioloska
besedilo: »pomeni $0{,}9\,\text{g}$ soli v $100\,\text{mL}$ raztopine, torej $\gamma = 9\,\text{g/L}$. Ker ima $1\,\text{mL}$ te raztopine maso skoraj natanko $1\,\text{g}$, je tudi njen masni delež približno $0{,}9\,\%$« -/
theorem fizioloska (ρ : ℝ) (h : |ρ - 1| ≤ 0.01) : γ 0.9 (100 * mL) = 9 ∧ |0.9 / (100 * ρ) - odst 0.9| < odst 0.05 := by
  constructor
  · norm_num [γ, mL]
  · rw [abs_le] at h
    have hρ : 0 < ρ := by linarith [h.1]
    have e : 0.9 / (100 * ρ) = 0.009 / ρ := by field_simp; norm_num
    rw [e, odst, odst, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hρ, div_lt_iff₀ hρ]
    constructor <;> linarith [h.1, h.2]

example := fizioloska 1.005 (by rw [abs_le]; norm_num)

/-- Raztopina z 9 g soli in prostornino nad 1000 mL ima koncentracijo pod 9 g/L; pri 1003 mL je le malo manjša.
trditev: KEM-OS-9/raztopine#ne-povsem
besedilo: »V $\gamma$ gre prostornina *raztopine*, ta pa je po raztapljanju malo večja od $1000\,\text{mL}$ (približno $1003\,\text{mL}$). Zato je $\gamma$ malo manjša od $9\,\text{g/L}$« -/
theorem ne_povsem : (∀ V : ℝ, 1000 * mL < V → γ 9 V < 9) ∧ 8.97 < γ 9 (1003 * mL) ∧ γ 9 (1003 * mL) < 9 := by
  refine ⟨fun V hV => ?_, by norm_num [γ, mL], by norm_num [γ, mL]⟩
  have h : 1 < V := by norm_num [mL] at hV; exact hV
  rw [γ, div_lt_iff₀ (by linarith)]
  linarith

example := ne_povsem.1 (1003 * mL) (by norm_num [mL])

/-- Simulacija: 20 g topljenca, voda od 100 g do 150 g; delež pade s 16,7 % na 11,8 %.
trditev: KEM-OS-9/raztopine#simulacija
besedilo: »masni delež pade s $16{,}7\,\%$ na $11{,}8\,\%$, topljenca pa je še vedno $20\,\text{g}$.« -/
theorem simulacija : |(⟨20, 100⟩ : Raztopina).delez - odst 16.7| < odst 0.05 ∧
    |((⟨20, 100⟩ : Raztopina).dolij 50).delez - odst 11.8| < odst 0.05 ∧ ((⟨20, 100⟩ : Raztopina).dolij 50).topljenec = 20 := by
  refine ⟨?_, ?_, rfl⟩ <;> rw [abs_lt] <;> constructor <;> norm_num [delez, masa, dolij, odst]

/-- Voda za grgranje, masa raztopine.
trditev: KEM-OS-9/raztopine#grgranje-masa
besedilo: »$m(\text{raztopine}) = 5\,\text{g} + 245\,\text{g} = 250\,\text{g}$.« -/
theorem grgranje_masa : (⟨5, 245⟩ : Raztopina).masa = 5 + 245 ∧ (⟨5, 245⟩ : Raztopina).masa = 250 := by norm_num [masa]

/-- Voda za grgranje, masni delež.
trditev: KEM-OS-9/raztopine#grgranje-delez
besedilo: »Masni delež: $w = \dfrac{5\,\text{g}}{250\,\text{g}} = 0{,}02$.« -/
theorem grgranje_delez : (⟨5, 245⟩ : Raztopina).delez = 5 / 250 ∧ (⟨5, 245⟩ : Raztopina).delez = 0.02 := by
  norm_num [masa, delez]

/-- Voda za grgranje, delež v odstotkih.
trditev: KEM-OS-9/raztopine#grgranje-odstotki
besedilo: »V odstotkih: $0{,}02 \cdot 100 = 2\,\%$.« -/
theorem grgranje_odstotki : (0.02 * 100 : ℝ) = 2 ∧ (⟨5, 245⟩ : Raztopina).delez = odst 2 := by
  norm_num [masa, delez, odst]

/-- Voda za grgranje, odgovor.
trditev: KEM-OS-9/raztopine#grgranje-odgovor
besedilo: »Odgovor: masni delež soli v vodi za grgranje je $0{,}02$ oziroma $2\,\%$.« -/
theorem grgranje_odgovor (r : Raztopina) (h₁ : r.topljenec = 5) (h₂ : r.topilo = 245) : r.delez = 0.02 ∧ r.delez = odst 2 := by
  norm_num [delez, masa, h₁, h₂, odst]

example := grgranje_odgovor ⟨5, 245⟩ rfl rfl

/-- Infuzija, pretvorba prostornine.
trditev: KEM-OS-9/raztopine#infuzija-prostornina
besedilo: »$250\,\text{mL} = 0{,}250\,\text{L}$.« -/
theorem infuzija_prostornina : 250 * mL = 0.250 := by norm_num [mL]

/-- Infuzija, koncentracija glukoze.
trditev: KEM-OS-9/raztopine#infuzija-koncentracija
besedilo: »Vstavimo: $\gamma = \dfrac{12{,}5\,\text{g}}{0{,}250\,\text{L}} = 50\,\text{g/L}$.« -/
theorem infuzija_koncentracija : γ 12.5 (250 * mL) = 12.5 / 0.250 ∧ γ 12.5 (250 * mL) = 50 := by norm_num [γ, mL]

/-- Infuzija, preverjanje: liter je štirikrat 250 mL, v njem je štirikrat toliko glukoze.
trditev: KEM-OS-9/raztopine#infuzija-preverjanje
besedilo: »Preverimo: liter je štirikrat več kot $250\,\text{mL}$, v njem bi bilo $4 \cdot 12{,}5 = 50$ gramov glukoze.« -/
theorem infuzija_preverjanje : 1 = 4 * (250 * mL) ∧ γ 12.5 (250 * mL) * 1 = 4 * 12.5 ∧ (4 * 12.5 : ℝ) = 50 := by
  norm_num [γ, mL]

/-- Infuzija, odgovor.
trditev: KEM-OS-9/raztopine#infuzija-odgovor
besedilo: »Odgovor: masna koncentracija glukoze je $50\,\text{g/L}$.« -/
theorem infuzija_odgovor (m V : ℝ) (hm : m = 12.5) (hV : V = 250 * mL) : γ m V = 50 := by
  rw [hm, hV]; exact infuzija_koncentracija.2

example := infuzija_odgovor 12.5 (250 * mL) rfl rfl

/-- Obrazca za maso topljenca in topila pri znanem deležu in masi raztopine.
trditev: KEM-OS-9/raztopine#nos-obrazec
besedilo: »$m(\text{topljenca}) = w \cdot m(\text{raztopine})$, nato $m(\text{topila}) = m(\text{raztopine}) - m(\text{topljenca})$« -/
theorem nos_obrazec (r : Raztopina) (h : 0 < r.masa) : r.topljenec = r.delez * r.masa ∧ r.topilo = r.masa - r.topljenec :=
  ⟨topljenec_iz_deleza r h, by rw [masa]; ring⟩

example := nos_obrazec ⟨4.5, 495.5⟩ (by norm_num [masa])

/-- Raztopina je z maso in deležem natanko določena.
pomozno -/
theorem doloci (r : Raztopina) (m w : ℝ) (hm : 0 < m) : r.masa = m ∧ r.delez = w ↔ r.topljenec = w * m ∧ r.topilo = m - w * m := by
  constructor
  · rintro ⟨rfl, rfl⟩
    have h := nos_obrazec r hm
    exact ⟨h.1, by rw [← h.1]; exact h.2⟩
  · rintro ⟨h₁, h₂⟩
    have h : r.masa = m := by rw [masa, h₁, h₂]; ring
    exact ⟨h, by rw [delez, h, h₁, mul_div_cancel_right₀ _ hm.ne']⟩

/-- Raztopina za nos, delež kot decimalno število.
trditev: KEM-OS-9/raztopine#nos-odstotek
besedilo: »$0{,}9 : 100 = 0{,}009$.« -/
theorem nos_odstotek : odst 0.9 = 0.9 / 100 ∧ odst 0.9 = 0.009 := by norm_num [odst]

/-- Raztopina za nos, masa soli.
trditev: KEM-OS-9/raztopine#nos-sol
besedilo: »Masa soli: $m(\text{topljenca}) = 0{,}009 \cdot 500\,\text{g} = 4{,}5\,\text{g}$.« -/
theorem nos_sol (r : Raztopina) (h₁ : r.masa = 500) (h₂ : r.delez = odst 0.9) :
    r.topljenec = 0.009 * 500 ∧ r.topljenec = 4.5 := by
  have h := ((doloci r 500 (odst 0.9) (by norm_num)).1 ⟨h₁, h₂⟩).1
  rw [h]; norm_num [odst]

example := nos_sol ⟨4.5, 495.5⟩ (by norm_num [masa]) (by norm_num [delez, masa, odst])

/-- Raztopina za nos, masa vode.
trditev: KEM-OS-9/raztopine#nos-voda
besedilo: »Masa vode je razlika, ker je raztopina vsota obeh: $m(\text{topila}) = 500\,\text{g} - 4{,}5\,\text{g} = 495{,}5\,\text{g}$.« -/
theorem nos_voda (r : Raztopina) (h₁ : r.masa = 500) (h₂ : r.delez = odst 0.9) :
    r.topilo = r.masa - r.topljenec ∧ r.topilo = 500 - 4.5 ∧ r.topilo = 495.5 := by
  have h := ((doloci r 500 (odst 0.9) (by norm_num)).1 ⟨h₁, h₂⟩).2
  refine ⟨by rw [masa]; ring, ?_, ?_⟩ <;> rw [h] <;> norm_num [odst]

example := nos_voda ⟨4.5, 495.5⟩ (by norm_num [masa]) (by norm_num [delez, masa, odst])

/-- Raztopina za nos, preizkus.
trditev: KEM-OS-9/raztopine#nos-preizkus
besedilo: »Preverimo: $4{,}5 : 500 = 0{,}009$, to je $0{,}9\,\%$.« -/
theorem nos_preizkus : (4.5 / 500 : ℝ) = 0.009 ∧ (⟨4.5, 495.5⟩ : Raztopina).delez = odst 0.9 := by
  norm_num [delez, masa, odst]

/-- Raztopina za nos, odgovor: edina raztopina, ki ustreza zahtevi.
trditev: KEM-OS-9/raztopine#nos-odgovor
besedilo: »Odgovor: Maja natehta $4{,}5\,\text{g}$ soli in $495{,}5\,\text{g}$ vode.« -/
theorem nos_odgovor (r : Raztopina) : r.masa = 500 ∧ r.delez = odst 0.9 ↔ r.topljenec = 4.5 ∧ r.topilo = 495.5 := by
  rw [doloci r 500 _ (by norm_num)]
  norm_num [odst]

/-- Obrazca za razredčenje: masa topljenca in masa raztopine iz deleža.
trditev: KEM-OS-9/raztopine#razredcenje-obrazec
besedilo: »$m(\text{topljenca}) = w \cdot m(\text{raztopine})$, nato $m(\text{raztopine}) = \dfrac{m(\text{topljenca})}{w}$« -/
theorem razredcenje_obrazec (r : Raztopina) (h : 0 < r.masa) (ht : r.topljenec ≠ 0) :
    r.topljenec = r.delez * r.masa ∧ r.masa = r.topljenec / r.delez := by
  refine ⟨topljenec_iz_deleza r h, ?_⟩
  rw [delez, div_div_cancel₀ ht]

example := razredcenje_obrazec ⟨10, 90⟩ (by norm_num [masa]) (by norm_num)

/-- Redčenje na 2 %, sol v začetni raztopini.
trditev: KEM-OS-9/raztopine#redcenje-sol
besedilo: »Sol v začetni raztopini: $m(\text{topljenca}) = 0{,}10 \cdot 100\,\text{g} = 10\,\text{g}$.« -/
theorem redcenje_sol (r : Raztopina) (h₁ : r.masa = 100) (h₂ : r.delez = odst 10) :
    r.topljenec = 0.10 * 100 ∧ r.topljenec = 10 := by
  have h := ((doloci r 100 (odst 10) (by norm_num)).1 ⟨h₁, h₂⟩).1
  rw [h]; norm_num [odst]

example := redcenje_sol ⟨10, 90⟩ (by norm_num [masa]) (by norm_num [delez, masa, odst])

/-- Redčenje na 2 %, v novi raztopini je enako soli.
trditev: KEM-OS-9/raztopine#redcenje-enako
besedilo: »Pri dolivanju vode soli ne dodajamo in ne odvzamemo, zato je soli tudi v novi raztopini $10\,\text{g}$.« -/
theorem redcenje_enako (r : Raztopina) (x : ℝ) (h₁ : r.masa = 100) (h₂ : r.delez = odst 10) : (r.dolij x).topljenec = 10 :=
  (redcenje_sol r h₁ h₂).2

example := redcenje_enako ⟨10, 90⟩ 400 (by norm_num [masa]) (by norm_num [delez, masa, odst])

/-- Redčenje na 2 %: masa nove raztopine je 500 g, doliti je treba natanko 400 g vode.
trditev: KEM-OS-9/raztopine#redcenje-voda
besedilo: »$m_2(\text{raztopine}) = \dfrac{10\,\text{g}}{0{,}02} = 500\,\text{g}$. Raztopine je bilo $100\,\text{g}$, zato dolije $500\,\text{g} - 100\,\text{g} = 400\,\text{g}$ vode.« -/
theorem redcenje_voda (r : Raztopina) (x : ℝ) (hx : 0 ≤ x) (h₁ : r.masa = 100) (h₂ : r.delez = odst 10) :
    (10 / 0.02 : ℝ) = 500 ∧ ((r.dolij x).delez = odst 2 ↔ (r.dolij x).masa = 500) ∧ ((r.dolij x).delez = odst 2 ↔ x = 500 - 100) ∧
    (500 - 100 : ℝ) = 400 := by
  have hm : (r.dolij x).masa = 100 + x := by rw [← h₁]; simp only [dolij, masa]; ring
  have hd : (r.dolij x).delez = odst 2 ↔ x = 500 - 100 := by
    rw [delez, redcenje_enako r x h₁ h₂, hm, odst, div_eq_div_iff (by linarith) (by norm_num)]
    constructor <;> intro h <;> linarith
  refine ⟨by norm_num, ?_, hd, by norm_num⟩
  rw [hd, hm]
  constructor <;> intro h <;> linarith

example := redcenje_voda ⟨10, 90⟩ 400 (by norm_num) (by norm_num [masa]) (by norm_num [delez, masa, odst])

/-- Napaka: deljenje z maso topila da 11,1 % namesto 10 %.
trditev: KEM-OS-9/raztopine#napaka-topilo
besedilo: »Pri $15\,\text{g}$ soli v $135\,\text{g}$ vode dobiš napačnih $11{,}1\,\%$ namesto $10\,\%$« -/
theorem napaka_topilo : |15 / 135 - odst 11.1| < odst 0.05 ∧ (⟨15, 135⟩ : Raztopina).delez = odst 10 ∧
    15 / 135 ≠ (⟨15, 135⟩ : Raztopina).delez := by
  refine ⟨by rw [abs_lt]; constructor <;> norm_num [odst], ?_, ?_⟩ <;> norm_num [delez, masa, odst]

/-- Napaka: z mililitri namesto litrov je rezultat tisočkrat premajhen.
trditev: KEM-OS-9/raztopine#napaka-mililitri
besedilo: »Če vstaviš $250$ namesto $0{,}250\,\text{L}$, je rezultat tisočkrat premajhen.« -/
theorem napaka_mililitri : 250 * mL = 0.250 ∧ ∀ m V : ℝ, γ m (V * mL) = 1000 * γ m V := by
  refine ⟨by norm_num [mL], fun m V => ?_⟩
  rw [γ, γ, mL, mul_one_div, div_div_eq_mul_div]; ring

/-- Napaka: odstotek kot celo število da stokrat preveč.
trditev: KEM-OS-9/raztopine#napaka-odstotek
besedilo: »Pri $m(\text{topljenca}) = w \cdot m(\text{raztopine})$ vstaviš $8$ namesto $0{,}08$ in dobiš stokrat preveč.« -/
theorem napaka_odstotek : odst 8 = 0.08 ∧ ∀ p m : ℝ, p * m = 100 * (odst p * m) :=
  ⟨by norm_num [odst], fun p m => by rw [odst]; ring⟩

/-- Pri dolivanju vode se delež zmanjša.
pomozno -/
theorem delez_pade (r : Raztopina) (x : ℝ) (ht : 0 < r.topljenec) (hv : 0 ≤ r.topilo) (hx : 0 < x) :
    r.masa < (r.dolij x).masa ∧ (r.dolij x).delez < r.delez := by
  have h : r.masa < (r.dolij x).masa := by simp only [masa, dolij]; linarith
  exact ⟨h, div_lt_div_of_pos_left ht (by rw [masa]; linarith) h⟩

/-- Pri dolivanju vode ostane masa topljenca, masa raztopine se poveča, delež se zmanjša.
trditev: KEM-OS-9/raztopine#dolivanje-delez
besedilo: »Pri dolivanju vode se masa topljenca ne spremeni. Zmanjša se le delež, ker se masa raztopine poveča.« -/
theorem dolivanje_delez (r : Raztopina) (x : ℝ) (ht : 0 < r.topljenec) (hv : 0 ≤ r.topilo) (hx : 0 < x) :
    (r.dolij x).topljenec = r.topljenec ∧ (r.dolij x).delez < r.delez ∧ r.masa < (r.dolij x).masa :=
  ⟨rfl, (delez_pade r x ht hv hx).2, (delez_pade r x ht hv hx).1⟩

example := dolivanje_delez ⟨10, 90⟩ 100 (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: delež je razmerje mas, neodvisno od enote, med 0 in 1.
trditev: KEM-OS-9/raztopine#povzetek-delez
besedilo: »$w = \dfrac{m(\text{topljenca})}{m(\text{raztopine})}$, brez enote, med $0$ in $1$« -/
theorem povzetek_delez (r : Raztopina) (h₁ : 0 ≤ r.topljenec) (h₂ : 0 ≤ r.topilo) :
    (∀ k : ℝ, k ≠ 0 → k * r.topljenec / (k * r.masa) = r.delez) ∧ 0 ≤ r.delez ∧ r.delez ≤ 1 :=
  ⟨fun _ hk => mul_div_mul_left _ _ hk, delez_meje r h₁ h₂⟩

example := (povzetek_delez ⟨10, 90⟩ (by norm_num) (by norm_num)).1 1000 (by norm_num)

/-- Povzetek: masa topljenca iz deleža ali iz koncentracije.
trditev: KEM-OS-9/raztopine#povzetek-topljenec
besedilo: »Maso topljenca dobiš kot $w \cdot m(\text{raztopine})$ ali $\gamma \cdot V(\text{raztopine})$.« -/
theorem povzetek_topljenec (r : Raztopina) (V : ℝ) (h : 0 < r.masa) (hV : 0 < V) :
    r.topljenec = r.delez * r.masa ∧ r.topljenec = γ r.topljenec V * V :=
  ⟨topljenec_iz_deleza r h, topljenec_iz_koncentracije _ V hV⟩

example := povzetek_topljenec ⟨9, 996⟩ 1 (by norm_num [masa]) (by norm_num)

/-- Povzetek: pri razredčenju ostane masa topljenca, delež in koncentracija se zmanjšata (prostornina naraste z `V₁` na `V₂`).
trditev: KEM-OS-9/raztopine#povzetek-razredcenje
besedilo: »Pri razredčenju ostane masa topljenca enaka, masni delež in koncentracija pa se zmanjšata.« -/
theorem povzetek_razredcenje (r : Raztopina) (x V₁ V₂ : ℝ) (ht : 0 < r.topljenec) (hv : 0 ≤ r.topilo) (hx : 0 < x)
    (hV₁ : 0 < V₁) (hV : V₁ < V₂) : (r.dolij x).topljenec = r.topljenec ∧ (r.dolij x).delez < r.delez ∧
    γ (r.dolij x).topljenec V₂ < γ r.topljenec V₁ :=
  ⟨rfl, (delez_pade r x ht hv hx).2, div_lt_div_of_pos_left ht hV₁ hV⟩

example := povzetek_razredcenje ⟨10, 90⟩ 100 0.1 0.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Fiziološka raztopina: 9 g/L da pri gostoti blizu 1000 g/L (do 1 %) masni delež približno 0,9 %.
trditev: KEM-OS-9/raztopine#povzetek-fizioloska
besedilo: »Fiziološka raztopina: $\gamma = 9\,\text{g/L}$, masni delež približno $0{,}9\,\%$.« -/
theorem povzetek_fizioloska (r : Raztopina) (V : ℝ) (hV : 0 < V) (h : γ r.topljenec V = 9) (hρ : |r.masa / V - 1000| ≤ 10) :
    |r.delez - odst 0.9| < odst 0.05 := by
  rw [abs_le] at hρ
  have ht : r.topljenec = 9 * V := by rw [← h, γ, div_mul_cancel₀ _ hV.ne']
  have h1 : 990 * V ≤ r.masa := (le_div_iff₀ hV).1 (by linarith [hρ.1])
  have h2 : r.masa ≤ 1010 * V := (div_le_iff₀ hV).1 (by linarith [hρ.2])
  have hm : 0 < r.masa := by linarith
  rw [delez, ht, odst, odst, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hm, div_lt_iff₀ hm]
  constructor <;> linarith

example := povzetek_fizioloska ⟨9, 996⟩ 1 (by norm_num) (by norm_num [γ]) (by rw [abs_le]; norm_num [masa])

/-- Analogija: 10 g koščkov v 100 g testa je desetina.
trditev: KEM-OS-9/raztopine#piskoti-desetina
besedilo: »Če zamešaš $100\,\text{g}$ testa, v katerem je $10\,\text{g}$ koščkov, je koščkov desetina mase.« -/
theorem piskoti_desetina (r : Raztopina) (h₁ : r.masa = 100) (h₂ : r.topljenec = 10) : r.delez = 1 / 10 := by
  norm_num [delez, h₁, h₂]

example := piskoti_desetina ⟨10, 90⟩ (by norm_num [masa]) rfl

/-- Analogija: vsak piškot (`k`-ti del testa) ima enak delež koščkov, masa koščkov v njem pa je `k`-krat manjša.
trditev: KEM-OS-9/raztopine#piskoti-del
besedilo: »Če testo razdeliš na piškote, ima vsak piškot enak delež koščkov, čeprav je koščkov v enem piškotu malo.« -/
theorem piskoti_del (r : Raztopina) (k : ℕ) (hk : 0 < k) :
    (r.del (1 / k)).delez = r.delez ∧ (r.del (1 / k)).topljenec = r.topljenec / k :=
  ⟨del_delez r _ (by positivity), by simp only [del]; ring⟩

example := piskoti_del ⟨10, 90⟩ 20 (by norm_num)

/-- Analogija: še 100 g testa brez koščkov razpolovi delež.
trditev: KEM-OS-9/raztopine#piskoti-razpolovitev
besedilo: »Če testu primešaš še $100\,\text{g}$ testa brez koščkov, je koščkov še vedno $10\,\text{g}$, njihov delež pa pade na polovico.« -/
theorem piskoti_razpolovitev (r : Raztopina) (h₁ : r.masa = 100) (h₂ : r.topljenec = 10) :
    (r.dolij 100).topljenec = 10 ∧ (r.dolij 100).delez = r.delez / 2 := by
  refine ⟨h₂, (razpolovitev r 100 ?_).1⟩
  have : (r.dolij 100).masa = r.masa + 100 := by simp only [dolij, masa]; ring
  rw [this, h₁]; norm_num

example := piskoti_razpolovitev ⟨10, 90⟩ (by norm_num [masa]) rfl

/-- Sirup: 100 g sladkorja v 500 g raztopine je 20 %.
trditev: KEM-OS-9/raztopine#sirup
besedilo: »V posodo daš $100\,\text{g}$ sladkorja in dolivaš vodo, da je skupna masa $500\,\text{g}$. Masni delež sladkorja je $\dfrac{100}{500} = 0{,}20$, torej $20\,\%$.« -/
theorem sirup (r : Raztopina) (h₁ : r.topljenec = 100) (h₂ : r.masa = 500) :
    r.delez = 100 / 500 ∧ r.delez = 0.20 ∧ r.delez = odst 20 := by norm_num [delez, h₁, h₂, odst]

example := sirup ⟨100, 400⟩ rfl (by norm_num [masa])

/-- Sirup po dolivanju 500 g vode.
trditev: KEM-OS-9/raztopine#sirup-razredcen
besedilo: »Sirup nato razredčiš s še $500\,\text{g}$ vode. Skupna masa je $1000\,\text{g}$, sladkorja je še vedno $100\,\text{g}$. Masni delež je zdaj $\dfrac{100}{1000} = 0{,}10$, torej $10\,\%$. Raztopine je dvakrat več, sladkorja enako, zato se je delež razpolovil.« -/
theorem sirup_razredcen (r : Raztopina) (h₁ : r.topljenec = 100) (h₂ : r.masa = 500) :
    (r.dolij 500).masa = 1000 ∧ (r.dolij 500).topljenec = 100 ∧ (r.dolij 500).delez = 100 / 1000 ∧ (r.dolij 500).delez = 0.10 ∧
    (r.dolij 500).delez = odst 10 ∧ (r.dolij 500).masa = 2 * r.masa ∧ (r.dolij 500).delez = r.delez / 2 := by
  have h : (r.dolij 500).masa = 1000 := by
    have : (r.dolij 500).masa = r.masa + 500 := by simp only [dolij, masa]; ring
    rw [this, h₂]; norm_num
  have h' : (r.dolij 500).topljenec = 100 := h₁
  norm_num [delez, h, h', h₁, h₂, odst]

example := sirup_razredcen ⟨100, 400⟩ rfl (by norm_num [masa])

/-- Koncentracija je delež krat gostota: ulomek razširimo z maso raztopine.
pomozno -/
theorem povezava (r : Raztopina) (V : ℝ) (h : 0 < r.masa) :
    γ r.topljenec V = r.topljenec / r.masa * (r.masa / V) := by
  rw [γ, div_mul_div_cancel₀ h.ne']

/-- Ulomek za koncentracijo, razširjen z maso raztopine.
trditev: KEM-OS-9/raztopine#razsirjen-ulomek
besedilo: »$$\gamma = \frac{m(\text{topljenca})}{m(\text{raztopine})} \cdot \frac{m(\text{raztopine})}{V(\text{raztopine})}$$« -/
theorem razsirjen_ulomek (r : Raztopina) (V : ℝ) (h : 0 < r.masa) :
    γ r.topljenec V = r.topljenec / r.masa * (r.masa / V) := povezava r V h

example := razsirjen_ulomek ⟨9, 996⟩ 1 (by norm_num [masa])

/-- Koncentracija je delež krat gostota `ρ = m(raztopine) / V`.
trditev: KEM-OS-9/raztopine#gostota-povezava
besedilo-kratko: cel obrazec v svoji vrstici
besedilo: »$$\gamma = w \cdot \rho$$« -/
theorem gostota_povezava (r : Raztopina) (V ρ : ℝ) (h : 0 < r.masa) (hρ : ρ = r.masa / V) :
    γ r.topljenec V = r.delez * ρ := by rw [hρ]; exact povezava r V h

example := gostota_povezava ⟨9, 996⟩ 1 1005 (by norm_num [masa]) (by norm_num [masa])

/-- Fiziološka raztopina z gostoto 1005 g/L: delež je 9/1005 ≈ 0,009.
trditev: KEM-OS-9/raztopine#fizioloska-gostota
besedilo: »fiziološka raztopina ima $\gamma = 9\,\text{g/L}$ in gostoto približno $1005\,\text{g/L}$. Njen masni delež je $w = \dfrac{9}{1005} \approx 0{,}009$, torej približno $0{,}9\,\%$.« -/
theorem fizioloska_gostota (r : Raztopina) (V : ℝ) (hm : 0 < r.masa) (h : γ r.topljenec V = 9)
    (hρ : r.masa / V = 1005) : r.delez = 9 / 1005 ∧ |r.delez - 0.009| < 0.0005 ∧ |r.delez - odst 0.9| < odst 0.05 := by
  have h1 : r.delez = 9 / 1005 := by
    have := povezava r V hm
    rw [h, hρ] at this
    rw [delez]; linarith
  rw [h1]
  refine ⟨rfl, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num [odst]

example := fizioloska_gostota ⟨9, 996⟩ 1 (by norm_num [masa]) (by norm_num [γ]) (by norm_num [masa])

/-- Brez gostote drugega podatka ni mogoče izračunati (ista koncentracija, različna deleža in obratno); pri gostoti, ki se od 1000 g/L
razlikuje največ za 1 %, se delež v odstotkih od števila gramov v 100 mL razlikuje največ za 1/99 vrednosti.
trditev: KEM-OS-9/raztopine#brez-gostote
besedilo: »Iz enega podatka torej drugega ne moreš izračunati, če ne poznaš gostote. Pri razredčenih vodnih raztopinah je gostota blizu $1000\,\text{g/L}$, zato je masni delež v odstotkih skoraj enak številu gramov topljenca v $100\,\text{mL}$ raztopine.« -/
theorem brez_gostote : (∃ (r s : Raztopina) (V : ℝ), (0 < r.topljenec ∧ 0 < r.topilo) ∧ (0 < s.topljenec ∧ 0 < s.topilo) ∧ 0 < V ∧
      γ r.topljenec V = γ s.topljenec V ∧ r.delez ≠ s.delez) ∧
    (∃ (r : Raztopina) (V U : ℝ), (0 < r.topljenec ∧ 0 < r.topilo) ∧ 0 < V ∧ 0 < U ∧ γ r.topljenec V ≠ γ r.topljenec U) ∧
    ∀ (r : Raztopina) (V : ℝ), 0 < V → 0 ≤ r.topljenec → |r.masa / V - 1000| ≤ 10 →
      |100 * r.delez - γ r.topljenec V * (100 * mL)| ≤ γ r.topljenec V * (100 * mL) / 99 := by
  refine ⟨⟨⟨9, 991⟩, ⟨9, 1091⟩, 1, by norm_num, by norm_num, by norm_num, rfl, by norm_num [delez, masa]⟩,
    ⟨⟨9, 991⟩, 1, 2, by norm_num, by norm_num, by norm_num, by norm_num [γ]⟩, fun r V hV ht hρ => ?_⟩
  rw [abs_le] at hρ
  have hp : 0 < r.masa / V := by linarith [hρ.1]
  have hm : 0 < r.masa := by
    have := mul_pos hp hV
    rwa [div_mul_cancel₀ _ hV.ne'] at this
  have hd : 0 ≤ r.delez := div_nonneg ht hm.le
  have e : γ r.topljenec V = r.delez * (r.masa / V) := povezava r V hm
  rw [e, mL, abs_le]
  constructor <;> nlinarith [mul_nonneg hd (sub_nonneg.2 hρ.1), mul_nonneg hd (sub_nonneg.2 hρ.2)]

example := brez_gostote.2.2 ⟨9, 996⟩ 1 (by norm_num) (by norm_num) (by rw [abs_le]; norm_num [masa])

/-- Ker sta obe masi v isti enoti, se enota (faktor `k`) okrajša.
trditev: KEM-OS-9/raztopine#brez-enote
besedilo: »masa topljenca in masa raztopine sta obe v gramih, zato se enota okrajša.« -/
theorem brez_enote (r : Raztopina) (k : ℝ) (hk : k ≠ 0) : k * r.topljenec / (k * r.masa) = r.delez :=
  mul_div_mul_left _ _ hk

example := brez_enote ⟨10, 90⟩ 1000 (by norm_num)

/-- Delež v odstotkih dobimo z množenjem s 100.
trditev: KEM-OS-9/raztopine#v-odstotke
besedilo: »$w$ pomnožimo s $100$ in dobimo odstotke.« -/
theorem v_odstotke (w p : ℝ) : w = odst p ↔ p = w * 100 := by
  rw [odst, eq_div_iff (by norm_num), eq_comm]

/-- Masa topljenca je manjša od mase raztopine, zato delež ni večji od 1.
trditev: KEM-OS-9/raztopine#ne-vec-kot-ena
besedilo: »Topljenec je le del raztopine, zato je njegova masa manjša od mase raztopine in $w$ ne more biti večji od $1$.« -/
theorem ne_vec_kot_ena (r : Raztopina) (h₁ : 0 ≤ r.topljenec) (h₂ : 0 < r.topilo) : r.topljenec < r.masa ∧ ¬ 1 < r.delez :=
  ⟨by rw [masa]; linarith, not_lt.2 (delez_meje r h₁ h₂.le).2⟩

example := ne_vec_kot_ena ⟨15, 135⟩ (by norm_num) (by norm_num)

/-- Deljenje z maso vode da 11,1 %, kar ni masni delež.
trditev: KEM-OS-9/raztopine#sol-deljeno-z-vodo
besedilo: »Delil si z maso vode ($\frac{15}{135}$). Masni delež se računa z maso cele raztopine.« -/
theorem sol_deljeno_z_vodo : |15 / 135 - odst 11.1| < odst 0.05 ∧ (⟨15, 135⟩ : Raztopina).delez = 15 / (15 + 135) ∧
    15 / 135 ≠ (⟨15, 135⟩ : Raztopina).delez := by
  refine ⟨by rw [abs_lt]; constructor <;> norm_num [odst], rfl, by norm_num [delez, masa]⟩

/-- 15 g soli v tej raztopini ni 15 %.
trditev: KEM-OS-9/raztopine#gram-ni-odstotek
besedilo: »$15\,\text{g}$ ni $15\,\%$. Maso soli moraš deliti z maso raztopine.« -/
theorem gram_ni_odstotek : (⟨15, 135⟩ : Raztopina).delez = 15 / 150 ∧ (⟨15, 135⟩ : Raztopina).delez ≠ odst 15 := by
  norm_num [delez, masa, odst]

/-- Delež vode je 0,90, delež soli pa ne.
trditev: KEM-OS-9/raztopine#delez-vode
besedilo: »To je delež vode, ne soli: $\frac{135}{150} = 0{,}90$.« -/
theorem delez_vode : (⟨15, 135⟩ : Raztopina).topilo / (⟨15, 135⟩ : Raztopina).masa = 135 / 150 ∧ (135 / 150 : ℝ) = 0.90 ∧
    (⟨15, 135⟩ : Raztopina).delez ≠ 0.90 := by norm_num [delez, masa]

/-- 15 g soli in 135 g vode: masa raztopine in masni delež.
trditev: KEM-OS-9/raztopine#sol-delez
besedilo: »Masa raztopine je $15\,\text{g} + 135\,\text{g} = 150\,\text{g}$, zato je $w = \dfrac{15}{150} = 0{,}10 = 10\,\%$.« -/
theorem sol_delez : (⟨15, 135⟩ : Raztopina).masa = 15 + 135 ∧ (⟨15, 135⟩ : Raztopina).masa = 150 ∧
    (⟨15, 135⟩ : Raztopina).delez = 15 / 150 ∧ (⟨15, 135⟩ : Raztopina).delez = 0.10 ∧ (⟨15, 135⟩ : Raztopina).delez = odst 10 := by
  norm_num [delez, masa, odst]

/-- 200 g raztopine z 2 % soli ima 4 g soli.
pomozno -/
theorem dva_odstotka (r : Raztopina) (h₁ : r.masa = 200) (h₂ : r.delez = odst 2) : r.topljenec = 4 := by
  rw [((doloci r 200 _ (by norm_num)).1 ⟨h₁, h₂⟩).1]; norm_num [odst]

/-- Masa po dolivanju 200 g vode.
pomozno -/
theorem dva_odstotka_masa (r : Raztopina) (h₁ : r.masa = 200) : (r.dolij 200).masa = 400 := by
  have : (r.dolij 200).masa = r.masa + 200 := by simp only [dolij, masa]; ring
  rw [this, h₁]; norm_num

/-- Dolita voda soli ne odnese: ostane 4 g v večji masi.
trditev: KEM-OS-9/raztopine#sol-ostane
besedilo: »Dolita voda soli ne odnese. Soli je še vedno $4\,\text{g}$, porazdeljena je le po večji masi.« -/
theorem sol_ostane (r : Raztopina) (h₁ : r.masa = 200) (h₂ : r.delez = odst 2) :
    (r.dolij 200).topljenec = 4 ∧ r.masa < (r.dolij 200).masa :=
  ⟨dva_odstotka r h₁ h₂, by rw [dva_odstotka_masa r h₁, h₁]; norm_num⟩

example := sol_ostane ⟨4, 196⟩ (by norm_num [masa]) (by norm_num [delez, masa, odst])

/-- Masa raztopine se podvoji, masa soli ne, delež se spremeni.
trditev: KEM-OS-9/raztopine#delez-se-spremeni
besedilo: »Masa raztopine se je podvojila, masa soli ne, zato se delež spremeni.« -/
theorem delez_se_spremeni (r : Raztopina) (h₁ : r.masa = 200) (h₂ : r.delez = odst 2) :
    (r.dolij 200).masa = 2 * r.masa ∧ (r.dolij 200).topljenec = r.topljenec ∧ (r.dolij 200).delez ≠ r.delez := by
  have h : (r.dolij 200).masa = 2 * r.masa := by rw [dva_odstotka_masa r h₁, h₁]; norm_num
  exact ⟨h, rfl, by rw [(razpolovitev r 200 h).1, h₂]; norm_num [odst]⟩

example := delez_se_spremeni ⟨4, 196⟩ (by norm_num [masa]) (by norm_num [delez, masa, odst])

/-- Več vode pomeni manjši delež; 4 je masa soli v gramih, delež ni 4 %.
trditev: KEM-OS-9/raztopine#vec-vode
besedilo: »Zamenjal si maso soli ($4\,\text{g}$) z deležem. Več vode pomeni manjši delež, ne večjega.« -/
theorem vec_vode (r : Raztopina) (x : ℝ) (hx : 0 < x) (hv : 0 ≤ r.topilo) (h₁ : r.masa = 200) (h₂ : r.delez = odst 2) :
    r.topljenec = 4 ∧ (r.dolij x).delez < r.delez ∧ (r.dolij x).delez ≠ odst 4 := by
  have ht := dva_odstotka r h₁ h₂
  have h := (delez_pade r x (by rw [ht]; norm_num) hv hx).2
  refine ⟨ht, h, (h.trans ?_).ne⟩
  rw [h₂]; norm_num [odst]

example := vec_vode ⟨4, 196⟩ 200 (by norm_num) (by norm_num) (by norm_num [masa]) (by norm_num [delez, masa, odst])

/-- Po dolivanju 200 g vode je delež 1 %.
trditev: KEM-OS-9/raztopine#en-odstotek
besedilo: »Soli je $0{,}02 \cdot 200\,\text{g} = 4\,\text{g}$. Nova raztopina ima $400\,\text{g}$, zato je $w = \dfrac{4}{400} = 0{,}01 = 1\,\%$.« -/
theorem en_odstotek (r : Raztopina) (h₁ : r.masa = 200) (h₂ : r.delez = odst 2) : r.topljenec = 0.02 * 200 ∧ r.topljenec = 4 ∧
    (r.dolij 200).masa = 400 ∧ (r.dolij 200).delez = 4 / 400 ∧ (r.dolij 200).delez = 0.01 ∧ (r.dolij 200).delez = odst 1 := by
  have h := dva_odstotka r h₁ h₂
  have h' : (r.dolij 200).topljenec = 4 := h
  norm_num [delez, h, h', dva_odstotka_masa r h₁, odst]

example := en_odstotek ⟨4, 196⟩ (by norm_num [masa]) (by norm_num [delez, masa, odst])

/-- Korak 3 je z napačno prostornino 4 L pravilno izračunan, prostornina pa ni 4 L.
trditev: KEM-OS-9/raztopine#korak-tri
besedilo: »Deljenje je pravilno izvedeno, vendar z napačno prostornino iz koraka 2.« -/
theorem korak_tri : (12 / 4 : ℝ) = 3 ∧ 400 * mL ≠ 4 := by norm_num [mL]

/-- Rezultat 3 g/L je desetkrat premajhen.
trditev: KEM-OS-9/raztopine#desetkrat-premajhen
besedilo: »Rezultat $3\,\text{g/L}$ je desetkrat premajhen, ker je pretvorba enot napačna.« -/
theorem desetkrat_premajhen : γ 12 (400 * mL) = 10 * 3 ∧ 400 * mL ≠ 4 := by norm_num [γ, mL]

/-- Pravilna pretvorba in koncentracija.
trditev: KEM-OS-9/raztopine#pravilna-koncentracija
besedilo: »$1\,\text{L} = 1000\,\text{mL}$, zato je $400\,\text{mL} = 0{,}4\,\text{L}$ in $\gamma = \dfrac{12\,\text{g}}{0{,}4\,\text{L}} = 30\,\text{g/L}$.« -/
theorem pravilna_koncentracija : 1 = 1000 * mL ∧ 400 * mL = 0.4 ∧ γ 12 (400 * mL) = 12 / 0.4 ∧ γ 12 (400 * mL) = 30 := by
  norm_num [γ, mL]

/-- Deljenje `50 : 0,5` da 100, masa pa je zmnožek koncentracije in prostornine.
trditev: KEM-OS-9/raztopine#deljenje-namesto-mnozenja
besedilo: »Delil si $50 : 0{,}5$. Maso dobiš z množenjem: $m = \gamma \cdot V$.« -/
theorem deljenje_namesto_mnozenja (m V : ℝ) (hV : V = 500 * mL) (h : γ m V = 50) :
    (50 / 0.5 : ℝ) = 100 ∧ m = γ m V * V ∧ m ≠ 100 := by
  have hV' : V = 0.5 := by rw [hV]; norm_num [mL]
  have e := topljenec_iz_koncentracije m V (by rw [hV']; norm_num)
  refine ⟨by norm_num, e, ?_⟩
  rw [e, h, hV']; norm_num

example := deljenje_namesto_mnozenja 25 (500 * mL) rfl (by norm_num [γ, mL])

/-- Brez pretvorbe mililitrov dobimo 25 000; pravilno je 500 mL = 0,5 L.
trditev: KEM-OS-9/raztopine#brez-pretvorbe
besedilo: »Pozabil si pretvoriti mililitre v litre. $500\,\text{mL} = 0{,}5\,\text{L}$.« -/
theorem brez_pretvorbe : (50 * 500 : ℝ) = 25000 ∧ 500 * mL = 0.5 ∧ 50 * (500 * mL) ≠ 25000 := by norm_num [mL]

/-- 50 g je v enem litru, vrečka pa ima pol litra.
trditev: KEM-OS-9/raztopine#pol-litra
besedilo: »$50\,\text{g}$ je v enem litru, vrečka pa ima le pol litra.« -/
theorem pol_litra (m V : ℝ) (hV : 0 < V) (h : γ m V = 50) : (m = 50 ↔ V = 1) ∧ 500 * mL = 1 / 2 := by
  have e := topljenec_iz_koncentracije m V hV
  rw [h] at e
  refine ⟨?_, by norm_num [mL]⟩
  constructor <;> intro h' <;> linarith

example := pol_litra 25 0.5 (by norm_num) (by norm_num [γ])

/-- Masa glukoze v vrečki.
trditev: KEM-OS-9/raztopine#vrecka
besedilo: »$m(\text{topljenca}) = \gamma \cdot V(\text{raztopine}) = 50\,\text{g/L} \cdot 0{,}5\,\text{L} = 25\,\text{g}$.« -/
theorem vrecka (m V : ℝ) (hV : V = 500 * mL) (h : γ m V = 50) : m = γ m V * V ∧ m = 50 * 0.5 ∧ m = 25 := by
  have hV' : V = 0.5 := by rw [hV]; norm_num [mL]
  have e := topljenec_iz_koncentracije m V (by rw [hV']; norm_num)
  have h25 : m = 25 := by rw [e, h, hV']; norm_num
  exact ⟨e, by rw [h25]; norm_num, h25⟩

example := vrecka 25 (500 * mL) rfl (by norm_num [γ, mL])

end Evklid.Lekcije.KEM_OS_9.Raztopine
