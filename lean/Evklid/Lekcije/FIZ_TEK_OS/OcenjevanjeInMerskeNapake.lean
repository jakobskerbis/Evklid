/-
vir: content/lessons/FIZ-TEK-OS/ocenjevanje-in-merske-napake.md
sha256: 13a56658c7bbdf5876180c078b81ed3e02d0a0744aabe004230190ee53784fbb
Model: meritve so seznam realnih števil v enoti naloge; povprečje `sr` je vsota, deljena s številom meritev (seznam ni prazen),
`Napaka l d`: d je največje odstopanje |x − povprečje|. Zapis (p ± d) je razmik `Med p d` od p − d do p + d; prava vrednost
količine v zapisu je katerokoli število iz njega. Zaokrožitev na korak k (`Zaokr k x r`): r je večkratnik k, oddaljen od x manj
kot k/2. Relativna napaka je količnik napake in vrednosti, 1 % = 0,01; 1 m = 100 cm, 1 cm = 10 mm. »≈« je dokazan z mejami, ki
ustrezajo zapisanim mestom.
Ni v Leanu: da je povprečje najboljši približek prave vrednosti in da več meritev pomaga (verjetnostne trditve), dogovor, da pri enakih
meritvah vzamemo najmanjši razdelek, natančnost odčitka in paralaksa, »razpon je približno dvakrat večji od odstopanja« (splošno le
enkrat do dvakrat), »vsota odstopanj raste z vsako novo meritvijo« (nova meritev, enaka povprečju, je ne spremeni), risbe, zgodbe, nasveti.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_TEK_OS.OcenjevanjeInMerskeNapake

/-- Povprečje meritev. -/
noncomputable def sr (l : List ℝ) : ℝ := l.sum / l.length

/-- d je največje odstopanje meritve iz l od povprečja. -/
def Napaka (l : List ℝ) (d : ℝ) : Prop := (∀ x ∈ l, |x - sr l| ≤ d) ∧ ∃ x ∈ l, |x - sr l| = d

/-- x je v razmiku (p ± d). -/
def Med (p d x : ℝ) : Prop := p - d ≤ x ∧ x ≤ p + d

/-- r je x, zaokrožen na večkratnik koraka k. -/
def Zaokr (k x r : ℝ) : Prop := (∃ n : ℤ, r = n * k) ∧ |x - r| < k / 2

/-- pomozno -/
theorem dolzina {l : List ℝ} (h : l ≠ []) : (0 : ℝ) < l.length := by
  exact_mod_cast List.length_pos_iff.mpr h

/-- pomozno -/
theorem vsota_map (l : List ℝ) (c : ℝ) : (l.map (· + c)).sum = l.sum + l.length * c := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [List.map_cons, List.sum_cons, ih, List.length_cons]; push_cast; ring

/-- Največje odstopanje obstaja in je eno samo.
pomozno -/
theorem napaka_ena {l : List ℝ} (h : l ≠ []) : ∃! d, Napaka l d := by
  obtain ⟨x, hx, hm⟩ := l.toFinset.exists_max_image (fun x => |x - sr l|) (List.toFinset_nonempty_iff l |>.2 h)
  rw [List.mem_toFinset] at hx
  refine ⟨|x - sr l|, ⟨fun y hy => hm y (List.mem_toFinset.2 hy), x, hx, rfl⟩, ?_⟩
  rintro e ⟨h1, y, hy, rfl⟩
  exact le_antisymm (hm y (List.mem_toFinset.2 hy)) (h1 x hx)

/-- pomozno -/
theorem med_abs {p d x : ℝ} : Med p d x ↔ |x - p| ≤ d := by
  unfold Med; rw [abs_le]; constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Meritve police. -/
noncomputable def polica : List ℝ := [60.2, 60.5, 60.2]

/-- Janove meritve deske. -/
noncomputable def jan : List ℝ := [84.2, 84.4, 84.3, 84.1, 84.3]

/-- Meritve vijaka s slike. -/
noncomputable def vijak : List ℝ := [3.4, 3.5, 3.5, 3.6, 3.7]

/-- Meritve iz naloge z napačno rešitvijo. -/
noncomputable def tri : List ℝ := [12.4, 12.6, 12.6]

/-- pomozno -/
theorem polica_sr : sr polica = 60.3 := by norm_num [sr, polica]

/-- pomozno -/
theorem jan_sr : sr jan = 84.26 := by norm_num [sr, jan]

/-- pomozno -/
theorem vijak_sr : sr vijak = 3.54 := by norm_num [sr, vijak]

/-- pomozno -/
theorem tri_sr : sr tri = 37.6 / 3 := by norm_num [sr, tri]

/-- pomozno -/
theorem polica_n : Napaka polica 0.2 := by
  unfold Napaka; rw [polica_sr]; exact ⟨by norm_num [polica, abs_le], 60.5, by simp [polica], by norm_num [abs_of_pos]⟩

/-- pomozno -/
theorem jan_n : Napaka jan 0.16 := by
  unfold Napaka; rw [jan_sr]; exact ⟨by norm_num [jan, abs_le], 84.1, by simp [jan], by norm_num [abs_of_neg]⟩

/-- pomozno -/
theorem vijak_n : Napaka vijak 0.16 := by
  unfold Napaka; rw [vijak_sr]; exact ⟨by norm_num [vijak, abs_le], 3.7, by simp [vijak], by norm_num [abs_of_pos]⟩

/-! ## Ocena in odčitek -/

/-- Uvod: stotinka centimetra je desetinka milimetra (1 cm = 10 mm).
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#uvod-stotinka
besedilo: »stotinke centimetra, to je desetinke milimetra« -/
theorem uvod_stotinka : (1 / 100 * 10 : ℝ) = 1 / 10 := by norm_num

/-- Vijaki za ograjo: 20 m po 2 deski po 4 vijake; paket 200 zadošča.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#ograja
besedilo: »Ograja je dolga okoli $20\,\mathrm{m}$, na vsak meter prideta $2$ deski, vsaka potrebuje $4$ vijake. To je približno $20 \cdot 2 \cdot 4 = 160$ vijakov, torej kupiš paket z $200$ vijaki« -/
theorem ograja : 20 * 2 * 4 = 160 ∧ 160 ≤ 200 := by norm_num

/-- Debelina lista papirja: 5 cm = 50 mm, deljeno s 500.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#list-papirja
besedilo: »Približno $\dfrac{50\,\mathrm{mm}}{500} = 0{,}1\,\mathrm{mm}$« -/
theorem list_papirja : (5 * 10 : ℝ) = 50 ∧ (50 / 500 : ℝ) = 0.1 := by norm_num

/-- Zapis (3,4 ± 0,1) pomeni med 3,3 in 3,5.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#odcitek-vijaka
besedilo: »$l = (3{,}4 \pm 0{,}1)\,\mathrm{cm}$« -/
theorem odcitek_vijaka (l : ℝ) : Med 3.4 0.1 l ↔ 3.3 ≤ l ∧ l ≤ 3.5 := by unfold Med; norm_num

/-- Razdelek 1 cm je desetkrat večji od razdelka 1 mm.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#letev-in-meter
besedilo: »S tesarskim metrom, desetkrat manjša« -/
theorem letev_in_meter : (1 : ℝ) / 10 < 1 ∧ (1 : ℝ) = 10 * (1 / 10) := by norm_num

/-! ## Povprečje in odstopanje -/

/-- Povprečje: vsota, deljena s številom meritev, je edino število, od katerega se odmiki (s predznakom) izravnajo na 0.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#povprecje
besedilo: »$$\bar{x} = \frac{x_1 + x_2 + \dots + x_n}{n}$$« -/
theorem povprecje (l : List ℝ) (h : l ≠ []) (p : ℝ) : p = l.sum / l.length ↔ (l.map (· - p)).sum = 0 := by
  have h0 := dolzina h
  have hs : (l.map (· - p)).sum = l.sum - l.length * p := by
    have := vsota_map l (-p)
    simp only [← sub_eq_add_neg] at this
    rw [this]; ring
  rw [hs, eq_div_iff h0.ne']
  constructor <;> intro h <;> linarith

example := povprecje [1, 3] (by simp) 2

/-- Povprečje police.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#povprecje-police
besedilo: »$\bar{x} = \dfrac{60{,}2 + 60{,}5 + 60{,}2}{3}\,\mathrm{cm} = 60{,}3\,\mathrm{cm}$« -/
theorem povprecje_police : sr polica = (60.2 + 60.5 + 60.2) / 3 ∧ ((60.2 + 60.5 + 60.2) / 3 : ℝ) = 60.3 := by norm_num [sr, polica]

/-- Povprečje ni nujno ena od meritev: pri polici nobena ni 60,3.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#povprecje-ni-meritev
besedilo: »Tu nobena meritev ni $60{,}3\,\mathrm{cm}$« -/
theorem povprecje_ni_meritev : sr polica = 60.3 ∧ sr polica ∉ polica := by
  rw [polica_sr]; exact ⟨rfl, by norm_num [polica]⟩

/-- Odstopanja police so 0,1; 0,2; 0,1; največje je 0,2.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#odstopanja-police
besedilo: »Pri polici so odstopanja $0{,}1\,\mathrm{cm}$; $0{,}2\,\mathrm{cm}$ in $0{,}1\,\mathrm{cm}$. Največje izmed njih je **absolutna napaka** $\Delta x$, tu $\Delta x = 0{,}2\,\mathrm{cm}$.« -/
theorem odstopanja_police : polica.map (fun x => |x - sr polica|) = [0.1, 0.2, 0.1] ∧ Napaka polica 0.2 := by
  refine ⟨?_, polica_n⟩
  rw [polica_sr]
  simp only [polica, List.map_cons, List.map_nil]
  norm_num [abs_of_neg, abs_of_pos]

/-- Zapis x̄ ± Δx zajame vse meritve; za polico (60,3 ± 0,2).
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#rezultat-police
besedilo: »Rezultat in relativna napaka.** Rezultat zapišemo kot $x = \bar{x} \pm \Delta x$, za polico $l = (60{,}3 \pm 0{,}2)\,\mathrm{cm}$« -/
theorem rezultat_police : (∀ l d, Napaka l d → ∀ x ∈ l, Med (sr l) d x) ∧ sr polica = 60.3 ∧ Napaka polica 0.2 ∧ ∀ x ∈ polica, Med 60.3 0.2 x :=
  ⟨fun _ _ h x hx => med_abs.2 (h.1 x hx), polica_sr, polica_n, fun x hx => med_abs.2 (by have := polica_n.1 x hx; rwa [polica_sr] at this)⟩

example := rezultat_police.1 polica 0.2 polica_n 60.5 (by simp [polica])
example := rezultat_police.2.2.2 60.5 (by simp [polica])

/-- Relativna napaka: δ = Δx/x̄ natanko pri Δx = δ·x̄.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#relativna-napaka
besedilo: »$$\delta = \frac{\Delta x}{\bar{x}}$$« -/
theorem relativna_napaka (dx p e : ℝ) (hp : 0 < p) : e = dx / p ↔ dx = e * p := by rw [eq_div_iff hp.ne']; exact eq_comm

example := relativna_napaka 0.2 60.3 (0.2 / 60.3) (by norm_num)

/-- Relativna napaka police: 0,0033 = 0,33 % (zaokroženo na zadnje mesto).
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#relativna-police
besedilo: »Za polico je $\delta = \dfrac{0{,}2\,\mathrm{cm}}{60{,}3\,\mathrm{cm}} \approx 0{,}0033 = 0{,}33\,\%$« -/
theorem relativna_police : |(0.2 / 60.3 : ℝ) - 0.0033| < 0.00005 ∧ (0.0033 : ℝ) = 0.33 / 100 := by norm_num [abs_lt]

/-- Debelina 5 %, dolžina 0,05 %; ista absolutna napaka da pri stokrat večji količini stokrat manjšo relativno.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#debelina-dolzina
besedilo: »Pri debelini je $\delta = \dfrac{1\,\mathrm{mm}}{20\,\mathrm{mm}} = 5\,\%$, pri dolžini $\delta = \dfrac{1\,\mathrm{mm}}{2000\,\mathrm{mm}} = 0{,}05\,\%$. Ista absolutna napaka je pri stokrat večji količini stokrat manj pomembna.« -/
theorem debelina_dolzina : (1 / 20 : ℝ) = 5 / 100 ∧ (1 / 2000 : ℝ) = 0.05 / 100 ∧ ∀ d p : ℝ, d / (100 * p) = d / p / 100 :=
  ⟨by norm_num, by norm_num, fun d p => by rw [mul_comm, div_div]⟩

/-- Zaokrožitev na prvo neničelno števko: 0,16 na desetinke, 0,013 na stotinke.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#zaokrozitev-napake
besedilo: »$0{,}16 \to 0{,}2$ ali $0{,}013 \to 0{,}01$« -/
theorem zaokrozitev_napake : Zaokr 0.1 0.16 0.2 ∧ Zaokr 0.01 0.013 0.01 :=
  ⟨⟨⟨2, by norm_num⟩, by norm_num [abs_lt]⟩, ⟨⟨1, by norm_num⟩, by norm_num [abs_lt]⟩⟩

/-- Povprečje 12,5333 in napaka 0,13 na desetinke: 12,5 ± 0,1.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#zapis-rezultata
besedilo: »Kako zapišeš rezultat, če je $\bar{x} = 12{,}5333\,\mathrm{cm}$ in $\Delta x = 0{,}13\,\mathrm{cm}$? *($(12{,}5 \pm 0{,}1)\,\mathrm{cm}$« -/
theorem zapis_rezultata : Zaokr 0.1 12.5333 12.5 ∧ Zaokr 0.1 0.13 0.1 :=
  ⟨⟨⟨125, by norm_num⟩, by norm_num [abs_lt]⟩, ⟨⟨1, by norm_num⟩, by norm_num [abs_lt]⟩⟩

/-! ## Primer 1 -/

/-- Primer 1, obrazci: povprečje n meritev, največje odstopanje obstaja in je eno samo, relativna napaka.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#primer1-obrazci
besedilo: »$\bar{x} = \dfrac{x_1 + x_2 + \dots + x_n}{n}$; $\Delta x$ je največje odstopanje $|x_i - \bar{x}|$; $\delta = \dfrac{\Delta x}{\bar{x}}$« -/
theorem primer1_obrazci (l : List ℝ) (h : l ≠ []) (hp : 0 < sr l) : l.sum = sr l * l.length ∧ (∃! d, Napaka l d) ∧
    ∀ d e : ℝ, e = d / sr l ↔ d = e * sr l :=
  ⟨by have := (dolzina h).ne'; unfold sr; field_simp, napaka_ena h, fun d e => relativna_napaka d (sr l) e hp⟩

example := primer1_obrazci polica (by simp [polica]) (by rw [polica_sr]; norm_num)

/-- Primer 1, korak 1.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#primer1-povprecje
besedilo: »Vsota: $84{,}2 + 84{,}4 + 84{,}3 + 84{,}1 + 84{,}3 = 421{,}3$, torej $\bar{x} = \dfrac{421{,}3\,\mathrm{cm}}{5} = 84{,}26\,\mathrm{cm}$.« -/
theorem primer1_povprecje : (84.2 + 84.4 + 84.3 + 84.1 + 84.3 : ℝ) = 421.3 ∧ jan.sum = 421.3 ∧ sr jan = 421.3 / 5 ∧ (421.3 / 5 : ℝ) = 84.26 := by
  norm_num [sr, jan]

/-- Primer 1, korak 2.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#primer1-odstopanja
besedilo: »Odstopanja od povprečja: $0{,}06$; $0{,}14$; $0{,}04$; $0{,}16$; $0{,}04$ (v cm).« -/
theorem primer1_odstopanja : jan.map (fun x => |x - sr jan|) = [0.06, 0.14, 0.04, 0.16, 0.04] := by
  rw [jan_sr]
  simp only [jan, List.map_cons, List.map_nil]
  norm_num [abs_of_neg, abs_of_pos]

/-- Primer 1, korak 3.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#primer1-napaka
besedilo: »Največje je $0{,}16\,\mathrm{cm}$, zaokroženo na eno mesto $\Delta x = 0{,}2\,\mathrm{cm}$.« -/
theorem primer1_napaka : Napaka jan 0.16 ∧ Zaokr 0.1 0.16 0.2 := ⟨jan_n, zaokrozitev_napake.1⟩

/-- Primer 1, korak 4.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#primer1-zaokrozitev
besedilo: »Povprečje zaokrožimo na desetinke, ker je napaka v desetinkah: $84{,}3\,\mathrm{cm}$.« -/
theorem primer1_zaokrozitev : Zaokr 0.1 (sr jan) 84.3 := by
  rw [jan_sr]; exact ⟨⟨843, by norm_num⟩, by norm_num [abs_lt]⟩

/-- Primer 1, korak 5.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#primer1-relativna
besedilo: »Relativna napaka: $\delta = \dfrac{0{,}2\,\mathrm{cm}}{84{,}3\,\mathrm{cm}} \approx 0{,}24\,\%$.« -/
theorem primer1_relativna : |(0.2 / 84.3 : ℝ) - 0.24 / 100| < 0.005 / 100 := by norm_num [abs_lt]

/-- Primer 1, odgovor: (84,3 ± 0,2), v razmiku so vse meritve; relativna napaka okoli 0,2 %.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#primer1-odgovor
besedilo: »deska je dolga $(84{,}3 \pm 0{,}2)\,\mathrm{cm}$, relativna napaka je približno $0{,}2\,\%$« -/
theorem primer1_odgovor : Zaokr 0.1 (sr jan) 84.3 ∧ (∀ d, Napaka jan d → Zaokr 0.1 d 0.2) ∧ (∀ x ∈ jan, Med 84.3 0.2 x) ∧
    |(0.2 / 84.3 : ℝ) - 0.2 / 100| < 0.05 / 100 := by
  refine ⟨primer1_zaokrozitev, fun d hd => ?_, by norm_num [jan, Med], by norm_num [abs_lt]⟩
  rw [(napaka_ena (by simp [jan])).unique hd jan_n]; exact zaokrozitev_napake.1

example := primer1_odgovor.2.1 0.16 jan_n
example := primer1_odgovor.2.2.1 84.1 (by simp [jan])

/-! ## Primer 2 -/

/-- Skladovnica N ploščic: razmik višine ustreza razmiku debeline z napako ΔD/N; relativna napaka se ne spremeni.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#primer2-obrazci
besedilo: »$d = \dfrac{D}{N}$ in $\Delta d = \dfrac{\Delta D}{N}$; relativna napaka $\delta = \dfrac{\Delta D}{D}$ ostane enaka« -/
theorem primer2_obrazci (D dD N d dd : ℝ) (hN : 0 < N) (hd : d = D / N) (hdd : dd = dD / N) :
    (∀ x, Med D dD (N * x) ↔ Med d dd x) ∧ dd / d = dD / D := by
  refine ⟨fun x => ?_, by rw [hd, hdd, div_div_div_cancel_right₀ hN.ne']⟩
  unfold Med
  rw [hd, hdd, ← sub_div, ← add_div, div_le_iff₀ hN, le_div_iff₀ hN, mul_comm x]

example := primer2_obrazci 15 1 25 0.6 0.04 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 1.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#primer2-debelina
besedilo: »Debelina ene ploščice: $d = \dfrac{15\,\mathrm{mm}}{25} = 0{,}6\,\mathrm{mm}$.« -/
theorem primer2_debelina : (∀ d : ℝ, 25 * d = 15 ↔ d = 15 / 25) ∧ (15 / 25 : ℝ) = 0.6 :=
  ⟨fun d => by constructor <;> intro h <;> linarith, by norm_num⟩

/-- Primer 2, korak 2.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#primer2-napaka
besedilo: »Napaka skladovnice se razdeli na vse ploščice: $\Delta d = \dfrac{1\,\mathrm{mm}}{25} = 0{,}04\,\mathrm{mm}$.« -/
theorem primer2_napaka : (∀ x : ℝ, Med 15 1 (25 * x) ↔ Med 0.6 (1 / 25) x) ∧ (1 / 25 : ℝ) = 0.04 :=
  ⟨(primer2_obrazci 15 1 25 0.6 (1 / 25) (by norm_num) (by norm_num) rfl).1, by norm_num⟩

/-- Primer 2, korak 3.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#primer2-relativna
besedilo: »Relativna napaka: $\delta = \dfrac{1\,\mathrm{mm}}{15\,\mathrm{mm}} \approx 6{,}7\,\%$.« -/
theorem primer2_relativna : |(1 / 15 : ℝ) - 6.7 / 100| < 0.05 / 100 := by norm_num [abs_lt]

/-- Primer 2, korak 4: napaka 1 mm je večja od debeline 0,6 mm.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#primer2-primerjava
besedilo: »Primerjava: ena sama ploščica, izmerjena z metrom, bi dala $0{,}6\,\mathrm{mm}$ z napako $1\,\mathrm{mm}$; napaka bi bila večja od izmerjene vrednosti.« -/
theorem primer2_primerjava : (0.6 : ℝ) < 1 ∧ (1 : ℝ) < 1 / 0.6 := by norm_num

/-- Primer 2, odgovor: razmik (0,60 ± 0,04); pri N > 1 enakih predmetih je napaka na predmet manjša od napake meritve.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#primer2-odgovor
besedilo: »ena ploščica je debela $(0{,}60 \pm 0{,}04)\,\mathrm{mm}$. Merjenje več enakih predmetov hkrati zmanjša absolutno napako na en predmet.« -/
theorem primer2_odgovor : (∀ x : ℝ, Med 15 1 (25 * x) ↔ Med 0.60 0.04 x) ∧ ∀ dD N : ℝ, 0 < dD → 1 < N → dD / N < dD :=
  ⟨(primer2_obrazci 15 1 25 0.60 0.04 (by norm_num) (by norm_num) (by norm_num)).1, fun _ _ h hN => div_lt_self h hN⟩

example := primer2_odgovor.2 1 25 (by norm_num) (by norm_num)

/-! ## Primer 3 -/

/-- Primer 3, obrazca: obseg in ploščina pri stranicah iz razmikov sta med vrednostma pri najmanjših in pri največjih stranicah.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#primer3-obrazca
besedilo: »$o = 2(a + b)$ in $S = a \cdot b$; napako dobiš tako, da izračunaš z najmanjšima in z največjima stranicama« -/
theorem primer3_obrazca (a b da db x y : ℝ) (ha : 0 ≤ a - da) (hb : 0 ≤ b - db) (hx : Med a da x) (hy : Med b db y) :
    (2 * ((a - da) + (b - db)) ≤ 2 * (x + y) ∧ 2 * (x + y) ≤ 2 * ((a + da) + (b + db))) ∧
    (a - da) * (b - db) ≤ x * y ∧ x * y ≤ (a + da) * (b + db) := by
  obtain ⟨h1, h2⟩ := hx
  obtain ⟨h3, h4⟩ := hy
  exact ⟨⟨by linarith, by linarith⟩, mul_le_mul h1 h3 hb (by linarith), mul_le_mul h2 h4 (by linarith) (by linarith)⟩

example := primer3_obrazca 30 40 0.1 0.1 30 40 (by norm_num) (by norm_num) (by norm_num [Med]) (by norm_num [Med])

/-- Primer 3, korak 1.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#primer3-obseg
besedilo: »Obseg: $o = 2 \cdot (30{,}0 + 40{,}0)\,\mathrm{cm} = 140{,}0\,\mathrm{cm}$.« -/
theorem primer3_obseg : (2 * (30.0 + 40.0) : ℝ) = 140.0 := by norm_num

/-- Primer 3, korak 2: skrajna obsega in razmik (140,0 ± 0,4); 0,4 je vsota štirih napak po 0,1.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#primer3-meje
besedilo: »Najmanjši možni obseg: $2 \cdot (29{,}9 + 39{,}9)\,\mathrm{cm} = 139{,}6\,\mathrm{cm}$; največji: $2 \cdot (30{,}1 + 40{,}1)\,\mathrm{cm} = 140{,}4\,\mathrm{cm}$. Torej $o = (140{,}0 \pm 0{,}4)\,\mathrm{cm}$: napake vseh štirih stranic se seštejejo.« -/
theorem primer3_meje : (2 * (29.9 + 39.9) : ℝ) = 139.6 ∧ (2 * (30.1 + 40.1) : ℝ) = 140.4 ∧ (0.1 + 0.1 + 0.1 + 0.1 : ℝ) = 0.4 ∧
    ∀ x y : ℝ, Med 30.0 0.1 x → Med 40.0 0.1 y → Med 140.0 0.4 (2 * (x + y)) := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun x y hx hy => ?_⟩
  obtain ⟨h1, h2⟩ := hx
  obtain ⟨h3, h4⟩ := hy
  constructor <;> linarith

example := primer3_meje.2.2.2 30 40 (by norm_num [Med]) (by norm_num [Med])

/-- Primer 3, korak 3: znotraj napak obstajata stranici z obsegom 140,4 > 140.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#primer3-letev
besedilo: »Letev $140\,\mathrm{cm}$ morda ne zadošča, saj je obseg lahko do $140{,}4\,\mathrm{cm}$.« -/
theorem primer3_letev : (∃ x y : ℝ, Med 30.0 0.1 x ∧ Med 40.0 0.1 y ∧ 2 * (x + y) = 140.4 ∧ 140 < 2 * (x + y)) ∧
    ∀ x y : ℝ, Med 30.0 0.1 x → Med 40.0 0.1 y → 2 * (x + y) ≤ 140.4 := by
  refine ⟨⟨30.1, 40.1, by norm_num [Med], by norm_num [Med], by norm_num, by norm_num⟩, fun x y hx hy => ?_⟩
  linarith [hx.2, hy.2]

example := primer3_letev.2 30 40 (by norm_num [Med]) (by norm_num [Med])

/-- Primer 3, korak 4.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#primer3-ploscina
besedilo: »Ploščina stekla: $S = 30{,}0\,\mathrm{cm} \cdot 40{,}0\,\mathrm{cm} = 1200\,\mathrm{cm^2}$.« -/
theorem primer3_ploscina : (30.0 * 40.0 : ℝ) = 1200 := by norm_num

/-- Primer 3, rešitev: skrajni ploščini, odmika 6,99 in 7,01 (približno 7), relativna napaka 0,58 %.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#primer3-resitev
besedilo: »Najmanjša: $29{,}9 \cdot 39{,}9 = 1193{,}01\,\mathrm{cm^2}$; največja: $30{,}1 \cdot 40{,}1 = 1207{,}01\,\mathrm{cm^2}$. Obe sta od $1200\,\mathrm{cm^2}$ oddaljeni približno $7\,\mathrm{cm^2}$, zato $S = (1200 \pm 7)\,\mathrm{cm^2}$. Relativna napaka je $\dfrac{7}{1200} \approx 0{,}58\,\%$.« -/
theorem primer3_resitev : (29.9 * 39.9 : ℝ) = 1193.01 ∧ (30.1 * 40.1 : ℝ) = 1207.01 ∧ Zaokr 1 (1200 - 1193.01) 7 ∧ Zaokr 1 (1207.01 - 1200) 7 ∧
    (∀ x y : ℝ, Med 30.0 0.1 x → Med 40.0 0.1 y → 1193.01 ≤ x * y ∧ x * y ≤ 1207.01) ∧ |(7 / 1200 : ℝ) - 0.58 / 100| < 0.005 / 100 := by
  refine ⟨by norm_num, by norm_num, ⟨⟨7, by norm_num⟩, by norm_num [abs_lt]⟩, ⟨⟨7, by norm_num⟩, by norm_num [abs_lt]⟩, fun x y hx hy => ?_, by norm_num [abs_lt]⟩
  have h := (primer3_obrazca 30 40 0.1 0.1 x y (by norm_num) (by norm_num) (by norm_num [Med] at hx ⊢; exact hx) (by norm_num [Med] at hy ⊢; exact hy)).2
  norm_num at h ⊢; exact h

example := primer3_resitev.2.2.2.2.1 30 40 (by norm_num [Med]) (by norm_num [Med])

/-! ## Povzetek -/

/-- Povzetek: povprečje je edino število p, za katero je n·p vsota meritev.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#povzetek-povprecje
besedilo: »Povprečje $\bar{x}$ je vsota meritev, deljena z njihovim številom $n$.« -/
theorem povzetek_povprecje (l : List ℝ) (h : l ≠ []) (p : ℝ) : p = sr l ↔ l.length * p = l.sum := by
  rw [sr, eq_div_iff (dolzina h).ne', mul_comm]

example := povzetek_povprecje [1, 3] (by simp) 2

/-- Povzetek: pri vsaki neprazni množici meritev je razmik x̄ ± Δx z največjim odstopanjem najmanjši, ki zajame vse meritve; δ = Δx/x̄.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#povzetek-rezultat
besedilo: »$x = \bar{x} \pm \Delta x$« -/
theorem povzetek_rezultat (l : List ℝ) (d : ℝ) (h : Napaka l d) : (∀ x ∈ l, Med (sr l) d x) ∧ ∀ e, (∀ x ∈ l, Med (sr l) e x) → d ≤ e := by
  refine ⟨rezultat_police.1 l d h, fun e he => ?_⟩
  obtain ⟨x, hx, rfl⟩ := h.2
  exact med_abs.1 (he x hx)

example := (povzetek_rezultat polica 0.2 polica_n).2 0.3 (by norm_num [polica, sr, Med])

/-- Povzetek: skladovnica zmanjša napako na predmet; vsota in produkt sta med vrednostma pri skrajnih podatkih.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#povzetek-strategije
besedilo: »Strategije: skladovnica več enakih predmetov zmanjša napako na en predmet; napako vsote ali produkta oceniš z najmanjšimi in največjimi vrednostmi.« -/
theorem povzetek_strategije : (∀ dD N : ℝ, 0 < dD → 1 < N → dD / N < dD) ∧
    ∀ a b da db x y : ℝ, 0 ≤ a - da → 0 ≤ b - db → Med a da x → Med b db y →
      ((a - da) + (b - db) ≤ x + y ∧ x + y ≤ (a + da) + (b + db)) ∧ (a - da) * (b - db) ≤ x * y ∧ x * y ≤ (a + da) * (b + db) := by
  refine ⟨primer2_odgovor.2, fun a b da db x y ha hb hx hy => ?_⟩
  obtain ⟨⟨h1, h2⟩, h3⟩ := primer3_obrazca a b da db x y ha hb hx hy
  exact ⟨⟨by linarith, by linarith⟩, h3⟩

example := povzetek_strategije.1 1 25 (by norm_num) (by norm_num)
example := povzetek_strategije.2 30 40 0.1 0.1 30 40 (by norm_num) (by norm_num) (by norm_num [Med]) (by norm_num [Med])

/-! ## Na sliki in bolj natančno -/

/-- Janove meritve: dve sta 84,3, pas od 84,10 do 84,42 zajame vse.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#pas
besedilo: »Dve meritvi sta enaki, $84{,}3\,\mathrm{cm}$, zato je ob tej piki napis »2×«. Odebeljeni pas na premici sega od $\bar{x} - \Delta x = 84{,}10\,\mathrm{cm}$ do $\bar{x} + \Delta x = 84{,}42\,\mathrm{cm}$ (z napako $0{,}16\,\mathrm{cm}$ pred zaokroževanjem) in zajame vse pike.« -/
theorem pas : jan.count 84.3 = 2 ∧ sr jan - 0.16 = 84.10 ∧ sr jan + 0.16 = 84.42 ∧ ∀ x ∈ jan, 84.10 ≤ x ∧ x ≤ 84.42 := by
  rw [jan_sr]
  refine ⟨?_, by norm_num, by norm_num, by norm_num [jan]⟩
  simp only [jan, List.count_cons, List.count_nil]; norm_num

example := pas.2.2.2 84.1 (by simp [jan])

/-- Povprečje je sredina pasu, napaka razdalja do najbolj oddaljene pike 84,1.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#sredina-pasu
besedilo: »Povprečje $84{,}26\,\mathrm{cm}$ leži na sredini pasu, sredi oblaka pik. Napaka je razdalja od povprečja do najbolj oddaljene pike, tu do $84{,}1\,\mathrm{cm}$« -/
theorem sredina_pasu : sr jan = 84.26 ∧ sr jan = (84.10 + 84.42) / 2 ∧ |84.1 - sr jan| = 0.16 ∧ ∀ x ∈ jan, |x - sr jan| ≤ |84.1 - sr jan| := by
  have e : |84.1 - sr jan| = 0.16 := by rw [jan_sr]; norm_num [abs_of_neg]
  refine ⟨jan_sr, by rw [jan_sr]; norm_num, e, fun x hx => ?_⟩
  rw [e]; exact jan_n.1 x hx

example := sredina_pasu.2.2.2 84.4 (by simp [jan])

/-- Isti premik c vseh meritev premakne povprečje za c, odstopanj pa ne spremeni.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#sistematicna
besedilo: »Takšne napake povprečje ne odpravi« -/
theorem sistematicna (l : List ℝ) (c : ℝ) (h : l ≠ []) : sr (l.map (· + c)) = sr l + c ∧ ∀ x ∈ l, |(x + c) - sr (l.map (· + c))| = |x - sr l| := by
  have h0 := (dolzina h).ne'
  have e : sr (l.map (· + c)) = sr l + c := by
    unfold sr; rw [vsota_map, List.length_map]; field_simp
  exact ⟨e, fun x _ => by rw [e]; congr 1; ring⟩

example := (sistematicna [1, 3] 0.2 (by simp)).2 1 (by simp)

/-- Vsota in razlika: absolutni napaki se seštejeta (meji sta doseženi); 100,0 ± 0,1 minus 30,0 ± 0,1 je 70,0 ± 0,2.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#napaka-razlike
besedilo: »Pri vsoti ali razliki dveh izmerjenih dolžin se **absolutni** napaki seštejeta. Če od letve $(100{,}0 \pm 0{,}1)\,\mathrm{cm}$ odrežeš kos $(30{,}0 \pm 0{,}1)\,\mathrm{cm}$, ostane $(70{,}0 \pm 0{,}2)\,\mathrm{cm}$. Napaka se pri odštevanju ne odšteje.« -/
theorem napaka_razlike : (∀ a b da db x y : ℝ, Med a da x → Med b db y → Med (a + b) (da + db) (x + y) ∧ Med (a - b) (da + db) (x - y)) ∧
    (∀ a b da db : ℝ, 0 ≤ da → 0 ≤ db → ∃ x y, Med a da x ∧ Med b db y ∧ x - y = (a - b) + (da + db)) ∧
    (100.0 - 30.0 : ℝ) = 70.0 ∧ (0.1 + 0.1 : ℝ) = 0.2 ∧ ∀ x y : ℝ, Med 100.0 0.1 x → Med 30.0 0.1 y → Med 70.0 0.2 (x - y) := by
  refine ⟨fun a b da db x y hx hy => ?_, fun a b da db h1 h2 => ⟨a + da, b - db, ⟨by linarith, le_rfl⟩, ⟨le_rfl, by linarith⟩, by ring⟩,
    by norm_num, by norm_num, fun x y hx hy => ?_⟩
  · obtain ⟨h1, h2⟩ := hx
    obtain ⟨h3, h4⟩ := hy
    refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> linarith
  · obtain ⟨h1, h2⟩ := hx
    obtain ⟨h3, h4⟩ := hy
    constructor <;> linarith

example := napaka_razlike.1 100 30 0.1 0.1 100 30 (by norm_num [Med]) (by norm_num [Med])
example := napaka_razlike.2.1 100 30 0.1 0.1 (by norm_num) (by norm_num)
example := napaka_razlike.2.2.2.2 100 30 (by norm_num [Med]) (by norm_num [Med])

/-- Produkt: relativna napaka največje vrednosti je vsota relativnih napak in njun (majhen) zmnožek; v Primeru 3 0,33 % + 0,25 % = 0,58 %.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#napaka-produkta
besedilo: »Pri produktu se približno seštejeta **relativni** napaki. V primeru 3 je $\dfrac{0{,}1}{30} + \dfrac{0{,}1}{40} \approx 0{,}33\,\% + 0{,}25\,\% = 0{,}58\,\%$, enako kot iz najmanjše in največje ploščine.« -/
theorem napaka_produkta : (∀ a b da db : ℝ, 0 < a → 0 < b → ((a + da) * (b + db) - a * b) / (a * b) = da / a + db / b + da / a * (db / b)) ∧
    |(0.1 / 30 : ℝ) - 0.33 / 100| < 0.005 / 100 ∧ (0.1 / 40 : ℝ) = 0.25 / 100 ∧ (0.33 + 0.25 : ℝ) = 0.58 ∧
    |(0.1 / 30 + 0.1 / 40 : ℝ) - 0.58 / 100| < 0.005 / 100 ∧ |(1207.01 - 1200) / 1200 - (0.58 : ℝ) / 100| < 0.005 / 100 ∧
    |(1200 - 1193.01) / 1200 - (0.58 : ℝ) / 100| < 0.005 / 100 := by
  refine ⟨fun a b da db ha hb => by field_simp; ring, ?_⟩
  norm_num [abs_lt]

example := napaka_produkta.1 30 40 0.1 0.1 (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Absolutna napaka je največje število med |xᵢ − x̄|.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#kviz-absolutna
besedilo: »Absolutna napaka $\Delta x$ je največja vrednost $|x_i - \bar{x}|$ med vsemi meritvami.« -/
theorem kviz_absolutna (l : List ℝ) (d : ℝ) : Napaka l d ↔ IsGreatest {y | ∃ x ∈ l, |x - sr l| = y} d := by
  unfold Napaka IsGreatest upperBounds
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨h2, by rintro _ ⟨x, hx, rfl⟩; exact h1 x hx⟩
  · rintro ⟨h1, h2⟩; exact ⟨fun x hx => h2 ⟨x, hx, rfl⟩, h1⟩

/-- 0,3 je razpon vijaka, ne največje odstopanje 0,16.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#vijak-razpon
besedilo: »To je razpon, $3{,}7 - 3{,}4$. Napaka je največje odstopanje od povprečja, ne razlika skrajnih meritev.« -/
theorem vijak_razpon : (3.7 - 3.4 : ℝ) = 0.3 ∧ Napaka vijak 0.16 ∧ ¬ Napaka vijak 0.3 :=
  ⟨by norm_num, vijak_n, fun h => by have := (napaka_ena (by simp [vijak])).unique h vijak_n; norm_num at this⟩

/-- Vijak s slike: povprečje 3,54, največje odstopanje 0,16 pri 3,7; zapis (3,5 ± 0,2).
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#vijak
besedilo: »Povprečje: $\dfrac{3{,}4 + 3{,}5 + 3{,}5 + 3{,}6 + 3{,}7}{5} = 3{,}54\,\mathrm{cm}$. Največje odstopanje ima $3{,}7\,\mathrm{cm}$: $0{,}16\,\mathrm{cm}$, zaokroženo $0{,}2\,\mathrm{cm}$. Rezultat: $(3{,}5 \pm 0{,}2)\,\mathrm{cm}$.« -/
theorem vijak_rezultat : sr vijak = (3.4 + 3.5 + 3.5 + 3.6 + 3.7) / 5 ∧ ((3.4 + 3.5 + 3.5 + 3.6 + 3.7) / 5 : ℝ) = 3.54 ∧ Napaka vijak 0.16 ∧
    |3.7 - sr vijak| = 0.16 ∧ Zaokr 0.1 0.16 0.2 ∧ Zaokr 0.1 (sr vijak) 3.5 := by
  refine ⟨by norm_num [sr, vijak], by norm_num, vijak_n, by rw [vijak_sr]; norm_num [abs_of_pos], zaokrozitev_napake.1, ?_⟩
  rw [vijak_sr]; exact ⟨⟨35, by norm_num⟩, by norm_num [abs_lt]⟩

/-- Povprečje treh meritev: 37,6/3 = 12,5333…
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#tri-povprecje
besedilo: »Povprečje je pravilno izračunano: $\dfrac{37{,}6}{3} = 12{,}5333\ldots$« -/
theorem tri_povprecje : sr tri = 37.6 / 3 ∧ 12.5333 < sr tri ∧ sr tri < 12.5334 := by rw [tri_sr]; norm_num

/-- Največje odstopanje treh meritev je 0,13 (zaokroženo na stotinke), na desetinke 0,1.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#tri-odstopanje
besedilo: »Največje odstopanje je res $0{,}13\,\mathrm{cm}$ in zaokroženo $0{,}1\,\mathrm{cm}$« -/
theorem tri_odstopanje : Napaka tri (37.6 / 3 - 12.4) ∧ Zaokr 0.01 (37.6 / 3 - 12.4) 0.13 ∧ Zaokr 0.1 (37.6 / 3 - 12.4) 0.1 := by
  refine ⟨?_, ⟨⟨13, by norm_num⟩, by norm_num [abs_lt]⟩, ⟨⟨1, by norm_num⟩, by norm_num [abs_lt]⟩⟩
  unfold Napaka; rw [tri_sr]
  exact ⟨by norm_num [tri, abs_le], 12.4, by simp [tri], by norm_num [abs_of_neg]⟩

/-- Pravilni zapis: povprečje na desetinke je 12,5, napaka 0,1.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#tri-zapis
besedilo: »Pravilno: $(12{,}5 \pm 0{,}1)\,\mathrm{cm}$.« -/
theorem tri_zapis : Zaokr 0.1 (sr tri) 12.5 ∧ Zaokr 0.1 (37.6 / 3 - 12.4) 0.1 := by
  rw [tri_sr]; exact ⟨⟨⟨125, by norm_num⟩, by norm_num [abs_lt]⟩, tri_odstopanje.2.2⟩

/-- Relativne napake: soba 0,4 %, vijak 2,9 %, deska 5 %; soba ima z 2 cm največjo absolutno in najmanjšo relativno napako.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#razvrstitev
besedilo: »Relativne napake: soba $\dfrac{0{,}02}{5} = 0{,}4\,\%$, vijak $\dfrac{0{,}1}{3{,}5} \approx 2{,}9\,\%$, deska $\dfrac{0{,}1}{2} = 5\,\%$. Soba ima največjo absolutno napako« -/
theorem razvrstitev : (0.02 / 5 : ℝ) = 0.4 / 100 ∧ |(0.1 / 3.5 : ℝ) - 2.9 / 100| < 0.05 / 100 ∧ (0.1 / 2 : ℝ) = 5 / 100 ∧
    (0.02 / 5 : ℝ) < 0.1 / 3.5 ∧ (0.1 / 3.5 : ℝ) < 0.1 / 2 ∧ (0.1 : ℝ) < 0.02 * 100 := by norm_num [abs_lt]

/-- 4 opeke: napačna pretvorba 1 m² = 100 cm²; prav je 10 000 cm².
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#opeke-4
besedilo: »Upošteval si $1\,\mathrm{m^2} = 100\,\mathrm{cm^2}$. Pravilno je $1\,\mathrm{m^2} = 100\,\mathrm{cm} \cdot 100\,\mathrm{cm} = 10\,000\,\mathrm{cm^2}$.« -/
theorem opeke_4 : (4 * 2 * 100 : ℝ) / (25 * 8) = 4 ∧ (100 * 100 : ℝ) = 10000 ∧ (100 : ℝ) ≠ 100 * 100 := by norm_num

/-- 40 opek: napačna pretvorba 1 m² = 1000 cm².
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#opeke-40
besedilo: »Upošteval si $1\,\mathrm{m^2} = 1000\,\mathrm{cm^2}$. Kvadratni meter ima $10\,000\,\mathrm{cm^2}$.« -/
theorem opeke_40 : (4 * 2 * 1000 : ℝ) / (25 * 8) = 40 ∧ (100 * 100 : ℝ) = 10000 ∧ (1000 : ℝ) ≠ 100 * 100 := by norm_num

/-- Opeke: stena 8 m², opeka 0,02 m², 400 opek.
trditev: FIZ-TEK-OS/ocenjevanje-in-merske-napake#opeke
besedilo: »Stena: $8\,\mathrm{m^2}$. Opeka: $0{,}25\,\mathrm{m} \cdot 0{,}08\,\mathrm{m} = 0{,}02\,\mathrm{m^2}$. Število: $\dfrac{8}{0{,}02} = 400$« -/
theorem opeke : (4 * 2 : ℝ) = 8 ∧ (25 / 100 : ℝ) = 0.25 ∧ (8 / 100 : ℝ) = 0.08 ∧ (0.25 * 0.08 : ℝ) = 0.02 ∧ (8 / 0.02 : ℝ) = 400 := by norm_num

end Evklid.Lekcije.FIZ_TEK_OS.OcenjevanjeInMerskeNapake
