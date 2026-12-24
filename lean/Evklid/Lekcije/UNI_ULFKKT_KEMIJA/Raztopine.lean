/-
vir: content/lessons/UNI-ULFKKT-KEMIJA/raztopine.md
sha256: aba5c799fe4545eda7f13db36f933b82475e01b8d3af5e237937b39e4df3a585
Model: količine so realna števila v enotah: množina mol, masa g, prostornina L, tlak Pa, temperatura K; `mL` = 1/1000 L, kilogram je 1000 g,
kubični meter 1000 L, gostota v g/L (1 g/mL = 1000 g/L). `Raztopina` ima množino topljenca `n₂`, maso topila `m₁`, molsko maso topljenca `M` in prostornino
raztopine `V`; iz njih so po definicijah iz preglednice c, γ, w, b in gostota ρ. Konstante iz lekcije: `R` = 8,314, `Kk` = 1,86, `Ke` = 0,512 (voda).
Naravni zakoni so predpostavke modela: Raoultov zakon (`parni`), ΔT_t = iK_k b (`dTt`, tališče vode 0 °C), ΔT_v = iK_e b (`dTv`), van 't Hoffova enačba (`osm`),
kemijski potencial topila v idealni raztopini, enačba ravnotežja trdno–raztopina (integrirana Gibbs-Helmholtzova enačba s stalno talilno entalpijo).
Van 't Hoffov faktor je izpeljan iz štetja delcev (`faktor`). »≈« v računih je dokazan z mejo pol enote zadnjega mesta, »≈« v izpeljavah (n₂ ≪ n₁) z natančno napako.
»Idealno« pomeni popolno disociacijo (α = 1).
Ni v Leanu: definicije c, γ, w, b kot vrstice preglednice; da zakoni veljajo za resnične raztopine; meje veljavnosti; izmerjeni i pri elektrolitih in vzrok (ionski pari);
postopki v merilni bučki; preglednica zmrzišč; pogoji izotoničnosti celic; obratna osmoza in hladilne tekočine; zgodbe, risbe, simboli, besedila nalog.
-/
module

public import Mathlib

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFKKT_KEMIJA.Raztopine

/-! ## Količine in zakoni -/

/-- Splošna plinska konstanta. -/
noncomputable def R : ℝ := 8.314
/-- Krioskopska konstanta vode. -/
noncomputable def Kk : ℝ := 1.86
/-- Ebulioskopska konstanta vode. -/
noncomputable def Ke : ℝ := 0.512
/-- Mililiter v litrih. -/
noncomputable def mL : ℝ := 1 / 1000

/-- Raztopina: množina topljenca (mol), masa topila (g), molska masa topljenca (g/mol), prostornina raztopine (L). -/
structure Raztopina where
  n₂ : ℝ
  m₁ : ℝ
  M : ℝ
  V : ℝ

namespace Raztopina
/-- Masa topljenca. -/
noncomputable def m₂ (r : Raztopina) : ℝ := r.n₂ * r.M
/-- Masa raztopine. -/
noncomputable def masa (r : Raztopina) : ℝ := r.m₁ + r.m₂
/-- Množinska koncentracija. -/
noncomputable def c (r : Raztopina) : ℝ := r.n₂ / r.V
/-- Masna koncentracija. -/
noncomputable def γ (r : Raztopina) : ℝ := r.m₂ / r.V
/-- Masni delež topljenca. -/
noncomputable def w (r : Raztopina) : ℝ := r.m₂ / r.masa
/-- Molalnost (mol na kilogram topila). -/
noncomputable def b (r : Raztopina) : ℝ := r.n₂ / (r.m₁ / 1000)
/-- Gostota raztopine v g/L. -/
noncomputable def ρ (r : Raztopina) : ℝ := r.masa / r.V
/-- Raztopina ima topljenec, topilo in prostornino. -/
def Prava (r : Raztopina) : Prop := 0 < r.n₂ ∧ 0 < r.m₁ ∧ 0 < r.M ∧ 0 < r.V
end Raztopina

/-- Raztopina iz mase topljenca, mase topila, molske mase in prostornine. -/
noncomputable def izMase (m₂ m₁ M V : ℝ) : Raztopina := ⟨m₂ / M, m₁, M, V⟩

/-- Število delcev, ko od N formulskih enot delež α razpade na ν ionov. -/
noncomputable def delci (N ν α : ℝ) : ℝ := N * (1 - α) + ν * (N * α)
/-- Van 't Hoffov faktor: delci na raztopljeno formulsko enoto. -/
noncomputable def faktor (N ν α : ℝ) : ℝ := delci N ν α / N

/-- Znižanje tališča vodne raztopine. -/
noncomputable def dTt (i b : ℝ) : ℝ := i * Kk * b
/-- Tališče vodne raztopine v °C. -/
noncomputable def tt (i b : ℝ) : ℝ := 0 - dTt i b
/-- Zvišanje vrelišča vodne raztopine. -/
noncomputable def dTv (i b : ℝ) : ℝ := i * Ke * b
/-- Osmozni tlak (Pa) za koncentracijo c v mol/m³. -/
noncomputable def osm (i c T : ℝ) : ℝ := i * c * R * T
/-- Množinski delež prve snovi v dvojni zmesi. -/
noncomputable def delez (n n' : ℝ) : ℝ := n / (n + n')
/-- Raoultov zakon: parni tlak je množinski delež topila krat parni tlak čistega topila. -/
noncomputable def parni (n₁ n₂ pz : ℝ) : ℝ := delez n₁ n₂ * pz

open Raztopina

/-- pomozno -/
theorem prava_masa {r : Raztopina} (h : r.Prava) : 0 < r.m₂ ∧ 0 < r.masa := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  have : 0 < r.m₂ := mul_pos h1 h3
  exact ⟨this, add_pos h2 this⟩
/-- pomozno -/
theorem c_w {r : Raztopina} (h : r.Prava) : r.c = r.w * r.ρ / r.M := by
  obtain ⟨h5, h6⟩ := prava_masa h
  obtain ⟨h1, h2, h3, h4⟩ := h
  unfold Raztopina.w Raztopina.ρ Raztopina.c
  field_simp
  rfl
/-- pomozno -/
theorem faktor_eq {N : ℝ} (hN : N ≠ 0) (ν α : ℝ) : faktor N ν α = 1 + α * (ν - 1) := by
  unfold faktor delci; field_simp; ring

/-! ## Razlaga 2 do 5: sestava, pretvarjanje, redčenje -/

/-- Razlaga 2, množinski delež: v zmesi poljubnih snovi s skupno množino, različno od 0, je vsota vseh deležev n_i/n enaka 1.
trditev: UNI-ULFKKT-KEMIJA/raztopine#mnozinski-delez
besedilo: »| **množinski delež** | $x_i = n_i/n_{\text{skupna}}$ | skupna množina | brez; vsota vseh deležev je $1$ |« -/
theorem mnozinski_delez {ι : Type} (s : Finset ι) (n : ι → ℝ) (h : ∑ i ∈ s, n i ≠ 0) :
    ∑ i ∈ s, n i / (∑ j ∈ s, n j) = 1 := by rw [← Finset.sum_div, div_self h]
example := mnozinski_delez (Finset.univ : Finset (Fin 2)) (![1, 3]) (by norm_num)

/-- Razlaga 2, temperatura: ista raztopina (iste mase in množine) pri drugi temperaturi ima drugo prostornino V' ≠ V; c in γ se spremenita, molalnost ne.
trditev: UNI-ULFKKT-KEMIJA/raztopine#temperatura
besedilo: »Količini s prostornino v imenovalcu ($c$, $\gamma$) sta odvisni od temperature, ker se prostornina s temperaturo spreminja. Molalnost ni« -/
theorem temperatura (r : Raztopina) (h : r.Prava) (V' : ℝ) (hV : 0 < V') (hr : V' ≠ r.V) :
    ({ r with V := V' } : Raztopina).c ≠ r.c ∧ ({ r with V := V' } : Raztopina).γ ≠ r.γ ∧
    ({ r with V := V' } : Raztopina).b = r.b := by
  have h5 := (prava_masa h).1
  obtain ⟨h1, h2, h3, h4⟩ := h
  refine ⟨fun e => hr ?_, fun e => hr ?_, rfl⟩
  · change r.n₂ / V' = r.n₂ / r.V at e
    rw [div_eq_div_iff hV.ne' h4.ne'] at e
    exact (mul_left_cancel₀ h1.ne' e).symm
  · change r.m₂ / V' = r.m₂ / r.V at e
    rw [div_eq_div_iff hV.ne' h4.ne'] at e
    exact (mul_left_cancel₀ h5.ne' e).symm
example := temperatura ⟨1, 1, 1, 1⟩ (by norm_num [Prava]) 2 two_pos (by norm_num)

/-- Razlaga 3: za vsako raztopino s pozitivnimi količinami (ρ v g/L, M v g/mol).
trditev: UNI-ULFKKT-KEMIJA/raztopine#pretvorba
besedilo: »$$c = \frac{w\,\rho}{M}.$$« -/
theorem pretvorba (r : Raztopina) (h : r.Prava) : r.c = r.w * r.ρ / r.M := c_w h
example := pretvorba ⟨1, 1, 1, 1⟩ (by norm_num [Prava])

/-- Razlaga 3, izpeljava: masa, masa topljenca in množina topljenca v prostornini V ter količnik z V; raztopini z istimi w, ρ, M
imata isto koncentracijo pri vsaki prostornini. Pretvorba gostote: 1,18 g na mL (v litrih) je 1180 g/L.
trditev: UNI-ULFKKT-KEMIJA/raztopine#izpeljava-pretvorbe
besedilo: »vzemimo prostornino $V$ raztopine. Njena masa je $\rho V$, masa topljenca $w\rho V$, množina topljenca $w\rho V/M$; deljeno z $V$ da $c = w\rho/M$. Rezultat ni odvisen od izbrane $V$, ker sta $c$ in $w$ intenzivni količini. (Pri $\rho$ v $\mathrm{g/L}$ in $M$ v $\mathrm{g/mol}$ dobimo $c$ v $\mathrm{mol/L}$; gostota $1{,}18\,\mathrm{g/mL}$ je $1180\,\mathrm{g/L}$.)« -/
theorem izpeljava_pretvorbe (r : Raztopina) (h : r.Prava) :
    r.masa = r.ρ * r.V ∧ r.m₂ = r.w * r.ρ * r.V ∧ r.n₂ = r.w * r.ρ * r.V / r.M ∧
    r.w * r.ρ * r.V / r.M / r.V = r.w * r.ρ / r.M ∧ r.c = r.w * r.ρ / r.M ∧
    (∀ s : Raztopina, s.Prava → s.w = r.w → s.ρ = r.ρ → s.M = r.M → s.c = r.c) ∧ (1.18 : ℝ) / mL = 1180 := by
  have hc := c_w h
  obtain ⟨h5, h6⟩ := prava_masa h
  have h' := h
  obtain ⟨h1, h2, h3, h4⟩ := h
  have e1 : r.masa = r.ρ * r.V := by unfold Raztopina.ρ; field_simp
  have e2 : r.m₂ = r.w * r.ρ * r.V := by rw [mul_assoc, ← e1]; unfold Raztopina.w; field_simp
  refine ⟨e1, e2, ?_, by field_simp, hc, fun s hs a b c => ?_, by norm_num [mL]⟩
  · rw [← e2]; unfold m₂; field_simp
  · rw [c_w hs, a, b, c, hc]
example := (izpeljava_pretvorbe ⟨1, 1, 1, 1⟩ (by norm_num [Prava])).2.2.2.2.2.1 ⟨2, 2, 1, 2⟩ (by norm_num [Prava])
  (by norm_num [Raztopina.w, m₂, masa]) (by norm_num [Raztopina.ρ, m₂, masa]) rfl

/-- Razlaga 4: raztopina s prostornino V ima koncentracijo c natanko tedaj, ko vsebuje n = cV topljenca; masa je tedaj cVM.
trditev: UNI-ULFKKT-KEMIJA/raztopine#priprava
besedilo: »Za prostornino $V$ s koncentracijo $c$ potrebujemo $n = cV$ in $m = cVM$« -/
theorem priprava (r : Raztopina) (hV : 0 < r.V) (c : ℝ) :
    (r.c = c ↔ r.n₂ = c * r.V) ∧ (r.c = c → r.m₂ = c * r.V * r.M) := by
  have e : r.c = c ↔ r.n₂ = c * r.V := by unfold Raztopina.c; exact div_eq_iff hV.ne'
  exact ⟨e, fun h => by unfold m₂; rw [e.1 h]⟩
example := (priprava ⟨1, 1, 1, 2⟩ two_pos (1 / 2)).2 (by norm_num [Raztopina.c])

/-- Razlaga 5: razredčena raztopina r vsebuje ves topljenec iz odvzete prostornine V₁ založne raztopine z (in nič drugega topljenca).
trditev: UNI-ULFKKT-KEMIJA/raztopine#redcenje
besedilo: »$$c_1 V_1 = c_2 V_2.$$« -/
theorem redcenje (z r : Raztopina) (V₁ : ℝ) (hV : r.V ≠ 0) (h : r.n₂ = z.c * V₁) : z.c * V₁ = r.c * r.V := by
  rw [← h]; unfold Raztopina.c; field_simp
example := redcenje ⟨1, 1, 1, 1⟩ ⟨1, 9, 1, 10⟩ 1 (by norm_num) (by norm_num [Raztopina.c])

/-- Razlaga 5, mešanje raztopin istega topljenca: množini se seštejeta, prostornini tudi (predpostavka aditivnosti).
trditev: UNI-ULFKKT-KEMIJA/raztopine#mesanje
besedilo: »Pri mešanju dveh raztopin istega topljenca velja $c_1V_1 + c_2V_2 = c\,(V_1 + V_2)$, če so prostornine aditivne« -/
theorem mesanje (r s z : Raztopina) (hr : 0 < r.V) (hs : 0 < s.V) (hn : z.n₂ = r.n₂ + s.n₂) (hV : z.V = r.V + s.V) :
    r.c * r.V + s.c * s.V = z.c * (r.V + s.V) := by
  have : r.V + s.V ≠ 0 := by positivity
  unfold Raztopina.c; rw [hn, hV]; field_simp
example := mesanje ⟨1, 1, 1, 1⟩ ⟨2, 1, 1, 1⟩ ⟨3, 2, 1, 2⟩ one_pos one_pos (by norm_num) (by norm_num)

/-- Premisli: 50 mL koncentrata; (a) končna prostornina 500 mL, (b) 50 + 500 = 550 mL (aditivno). Koncentracija je 10-krat oziroma 11-krat manjša.
trditev: UNI-ULFKKT-KEMIJA/raztopine#sportni-napitek
besedilo: »(a) Desetkrat, ker je končna prostornina $500\,\mathrm{mL}$, desetkrat več od $50\,\mathrm{mL}$. (b) Približno enajstkrat, ker je končna prostornina okoli $550\,\mathrm{mL}$ (če sta prostornini aditivni). V $c_1V_1 = c_2V_2$ je $V_2$ vedno končna prostornina.« -/
theorem sportni_napitek (z a b : Raztopina) (ha : a.V = 500 * mL) (hb : b.V = 50 * mL + 500 * mL)
    (na : a.n₂ = z.c * (50 * mL)) (nb : b.n₂ = z.c * (50 * mL)) :
    z.c = 10 * a.c ∧ a.V = 10 * (50 * mL) ∧ z.c = 11 * b.c ∧ b.V = 550 * mL ∧
    z.c * (50 * mL) = a.c * a.V ∧ z.c * (50 * mL) = b.c * b.V := by
  have e1 : a.c = z.c * (50 * mL) / (500 * mL) := by rw [← na, ← ha]; rfl
  have e2 : b.c = z.c * (50 * mL) / (50 * mL + 500 * mL) := by rw [← nb, ← hb]; rfl
  rw [ha, hb, e1, e2]; unfold mL
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ring
example := sportni_napitek ⟨1, 1, 1, 1⟩ ⟨50 / 1000, 1, 1, 500 * mL⟩ ⟨50 / 1000, 1, 1, 50 * mL + 500 * mL⟩ rfl rfl
  (by norm_num [Raztopina.c, mL]) (by norm_num [Raztopina.c, mL])

/-! ## Razlaga 6: koligativne lastnosti -/

/-- Razlaga 6: pri isti molalnosti dvakrat več delcev na formulsko enoto pomeni dvakrat večje znižanje tališča.
trditev: UNI-ULFKKT-KEMIJA/raztopine#dvakrat-vec-delcev
besedilo: »Dvakrat več delcev, dvakrat večje znižanje.« -/
theorem dvakrat_vec_delcev (i b : ℝ) : dTt (2 * i) b = 2 * dTt i b := by unfold dTt; ring

/-- Razlaga 6, Raoultov zakon p = x₁p*: deleža se seštejeta v 1, znižanje je x₂p*, relativno znižanje je x₂.
trditev: UNI-ULFKKT-KEMIJA/raztopine#raoult
besedilo: »Ker je $x_1 = 1 - x_2$, je znižanje parnega tlaka $\Delta p = p^* - p = x_2\,p^*$: relativno znižanje $\Delta p/p^*$ je enako množinskemu deležu topljenca.« -/
theorem raoult (n₁ n₂ pz : ℝ) (h1 : 0 < n₁) (h2 : 0 < n₂) (hp : 0 < pz) :
    delez n₁ n₂ = 1 - delez n₂ n₁ ∧ pz - parni n₁ n₂ pz = delez n₂ n₁ * pz ∧ (pz - parni n₁ n₂ pz) / pz = delez n₂ n₁ := by
  have e : delez n₁ n₂ = 1 - delez n₂ n₁ := by unfold delez; rw [add_comm n₂ n₁]; field_simp; ring
  have e2 : pz - parni n₁ n₂ pz = delez n₂ n₁ * pz := by unfold parni; rw [e]; ring
  exact ⟨e, e2, by rw [e2]; field_simp⟩
example := raoult 1 1 1 one_pos one_pos one_pos

/-- pomozno -/
theorem delez_molalnost {n₁ n₂ : ℝ} (h1 : 0 < n₁) (h2 : 0 < n₂) :
    delez n₂ n₁ = (1 - delez n₂ n₁) * (n₂ / n₁) ∧ 0 < delez n₂ n₁ ∧ delez n₂ n₁ < 1 := by
  unfold delez
  exact ⟨by field_simp; ring, by positivity, (div_lt_one (by positivity)).2 (by linarith)⟩

/-- Razlaga 6, zakaj molalnost (m₁ v kg, M₁ v kg/mol, n₁ = m₁/M₁): x₂ = n₂/(n₁ + n₂), količnik n₂/n₁ je natanko M₁b,
približek x₂ ≈ n₂/n₁ pa se od x₂ razlikuje za faktor 1 − x₂, ki je pri n₂ ≪ n₁ blizu 1.
trditev: UNI-ULFKKT-KEMIJA/raztopine#zakaj-molalnost
besedilo: »Če je $n_2 \ll n_1$, je $x_2 = \dfrac{n_2}{n_1 + n_2} \approx \dfrac{n_2}{n_1} = \dfrac{n_2 M_1}{m_1} = M_1\,b$, kjer sta $M_1$ in $m_1$ molska masa in masa topila.« -/
theorem zakaj_molalnost (n₂ m₁ M₁ : ℝ) (h2 : 0 < n₂) (hm : 0 < m₁) (hM : 0 < M₁) :
    delez n₂ (m₁ / M₁) = n₂ / (m₁ / M₁ + n₂) ∧ delez n₂ (m₁ / M₁) = (1 - delez n₂ (m₁ / M₁)) * (n₂ / (m₁ / M₁)) ∧
    n₂ / (m₁ / M₁) = n₂ * M₁ / m₁ ∧ n₂ * M₁ / m₁ = M₁ * (n₂ / m₁) := by
  refine ⟨by unfold delez; rw [add_comm], (delez_molalnost (div_pos hm hM) h2).1, by field_simp, by ring⟩
example := zakaj_molalnost 1 1 1 one_pos one_pos one_pos

/-- Razlaga 6, krioskopija neelektrolita (masi v g oziroma kg, vse količine pozitivne): zveza je enakovredna obrazcu za M.
trditev: UNI-ULFKKT-KEMIJA/raztopine#krioskopija
besedilo: »Iz $\Delta T_t = K_k b$ in $b = m_2/(M\,m_1)$ sledi $M = \dfrac{K_k\,m_2}{\Delta T_t\,m_1}$, kjer je $m_2$ masa topljenca« -/
theorem krioskopija (dT K m₂ m₁ M : ℝ) (hT : 0 < dT) (h1 : 0 < m₁) (hM : 0 < M) :
    dT = K * (m₂ / (M * m₁)) ↔ M = K * m₂ / (dT * m₁) := by
  rw [← mul_div_assoc, eq_div_iff (by positivity), eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith
example := krioskopija 1 1 1 1 1 one_pos one_pos one_pos

/-- Razlaga 6, van 't Hoffov faktor iz štetja delcev: enota, ki ne razpade (α = 0 ali en sam delec), da 1; popoln razpad na 2 oziroma 3 ione da 2 oziroma 3.
trditev: UNI-ULFKKT-KEMIJA/raztopine#faktor-primeri
besedilo: »$i$ je razmerje med številom delcev v raztopini in številom raztopljenih formulskih enot: za neelektrolite (glukoza, saharoza, sečnina) je $i = 1$, za $\mathrm{NaCl}$ idealno $2$, za $\mathrm{CaCl_2}$ idealno $3$« -/
theorem faktor_primeri (N : ℝ) (hN : 0 < N) : (∀ ν, faktor N ν 0 = 1) ∧ (∀ α, faktor N 1 α = 1) ∧ faktor N 2 1 = 2 ∧ faktor N 3 1 = 3 := by
  refine ⟨fun ν => ?_, fun α => ?_, ?_, ?_⟩ <;> rw [faktor_eq hN.ne'] <;> ring
example := faktor_primeri 1 one_pos

/-- Razlaga 6: od N enot ostane N(1 − α) nerazpadlih, nastane νNα ionov; količnik vseh delcev z N je i.
trditev: UNI-ULFKKT-KEMIJA/raztopine#faktor-obrazec
besedilo: »i = 1 + \alpha(\nu - 1)« -/
theorem faktor_obrazec (N ν α : ℝ) (hN : 0 < N) : (N * (1 - α) + ν * (N * α)) / N = 1 + α * (ν - 1) := faktor_eq hN.ne' ν α
example := faktor_obrazec 1 2 1 one_pos

/-- Premisli: neelektrolita (i = 1) z isto molalnostjo v isti masi vode: enaki množini delcev in enaki tališči; masa saharoze je 5,7-krat večja.
trditev: UNI-ULFKKT-KEMIJA/raztopine#secnina-saharoza
besedilo: »Tališči sta enaki. Obe snovi sta neelektrolita ($i = 1$), zato je v kilogramu vode pri obeh enako število delcev. Velikost in masa molekule pri koligativnih lastnostih nista pomembni; saharoze je sicer po masi več kot petkrat več.« -/
theorem secnina_saharoza (r s : Raztopina) (hr : r.Prava) (hM : r.M = 60) (hS : s.M = 342) (hm : r.m₁ = s.m₁)
    (hb : r.b = 0.10) (hs : s.b = 0.10) : r.n₂ = s.n₂ ∧ tt 1 r.b = tt 1 s.b ∧ s.m₂ = 5.7 * r.m₂ ∧ 5 * r.m₂ < s.m₂ := by
  have h5 := (prava_masa hr).1
  have hp := hr.2.1
  have e : r.n₂ = s.n₂ := by
    have : r.b = s.b := hb.trans hs.symm
    unfold Raztopina.b at this; rw [← hm] at this
    exact (div_left_inj₀ (by positivity)).1 this
  have e2 : s.m₂ = 5.7 * r.m₂ := by unfold m₂; rw [hS, hM, e]; ring
  exact ⟨e, by rw [hb, hs], e2, by rw [e2]; linarith⟩
example := secnina_saharoza ⟨0.1, 1000, 60, 1⟩ ⟨0.1, 1000, 342, 1⟩ (by norm_num [Prava]) rfl rfl rfl
  (by norm_num [Raztopina.b]) (by norm_num [Raztopina.b])

/-- pomozno -/
theorem log_meje {x : ℝ} (h1 : x < 1) : x ≤ -Real.log (1 - x) ∧ -Real.log (1 - x) ≤ x / (1 - x) := by
  have hp : 0 < 1 - x := by linarith
  have a := Real.log_le_sub_one_of_pos hp
  have b := Real.log_le_sub_one_of_pos (inv_pos.2 hp)
  rw [Real.log_inv] at b
  have : (1 - x)⁻¹ - 1 = x / (1 - x) := by field_simp; ring
  exact ⟨by linarith, by linarith⟩

/-- Razlaga 6, osmozni tlak iz enakosti kemijskih potencialov ΠV_m = −RT ln x₁ (predpostavka), V = n₁V_m; topljenec da i·n₂ delcev.
Natančno: icRT(1 − x₂) ≤ Π ≤ icRT, kjer je x₂ delež raztopljenih delcev; pri razredčeni raztopini je zato Π ≈ icRT (za i = 1 cRT).
trditev: UNI-ULFKKT-KEMIJA/raztopine#osmozni-tlak
besedilo: »v ravnovesju ima topilo na obeh straneh enak kemijski potencial (molsko Gibbsovo energijo topila, glej Bolj natančno), zato dodatni tlak $\Pi$ ravno nadomesti znižanje zaradi topljenca: $\Pi V_{\mathrm{m},1} = -RT\ln x_1 \approx RT\,x_2$, kjer je $V_{\mathrm{m},1}$ molska prostornina topila. Z $x_2 \approx n_2/n_1$ in $n_1V_{\mathrm{m},1} \approx V$ (prostornina razredčene raztopine) dobimo $\Pi V = n_2RT$, torej $\Pi = cRT$, pri elektrolitih pa $icRT$« -/
theorem osmozni_tlak (P Vm T n₁ n₂ i : ℝ) (hV : 0 < Vm) (hT : 0 < T) (h1 : 0 < n₁) (h2 : 0 < n₂) (hi : 0 < i)
    (h : P * Vm = -(R * T * Real.log (delez n₁ (i * n₂)))) :
    R * T * delez (i * n₂) n₁ ≤ P * Vm ∧ P * (n₁ * Vm) ≤ i * n₂ * R * T ∧
    osm i (n₂ / (n₁ * Vm)) T * (1 - delez (i * n₂) n₁) ≤ P ∧ P ≤ osm i (n₂ / (n₁ * Vm)) T := by
  have hd : 0 < i * n₂ := mul_pos hi h2
  obtain ⟨e, x0, x1⟩ := delez_molalnost h1 hd
  have e1 := (raoult n₁ (i * n₂) 1 h1 hd one_pos).1
  have hRT : 0 < R * T := mul_pos (by norm_num [R]) hT
  obtain ⟨a, b⟩ := log_meje x1
  rw [← e1] at a b e
  have hx : 0 < delez n₁ (i * n₂) := by rw [e1]; linarith
  have e3 : delez (i * n₂) n₁ / delez n₁ (i * n₂) = i * n₂ / n₁ := by rw [div_eq_iff hx.ne']; linarith
  rw [e3] at b
  have a' := mul_le_mul_of_nonneg_left a hRT.le
  have b' := mul_le_mul_of_nonneg_left b hRT.le
  have u : P * (n₁ * Vm) ≤ i * n₂ * R * T := by
    have : P * Vm ≤ R * T * (i * n₂ / n₁) := by linarith
    have := mul_le_mul_of_nonneg_right this h1.le
    have q : R * T * (i * n₂ / n₁) * n₁ = i * n₂ * R * T := by field_simp
    linarith
  have hVV : 0 < n₁ * Vm := mul_pos h1 hV
  refine ⟨by linarith, u, ?_, ?_⟩
  · rw [← e1]
    have q : osm i (n₂ / (n₁ * Vm)) T * delez n₁ (i * n₂) = R * T * delez (i * n₂) n₁ / Vm := by
      rw [e]; unfold osm; field_simp
    rw [q, div_le_iff₀ hV]; linarith
  · have q : osm i (n₂ / (n₁ * Vm)) T = i * n₂ * R * T / (n₁ * Vm) := by unfold osm; ring
    rw [q, le_div_iff₀ hVV]; exact u
example := osmozni_tlak (-(R * 1 * Real.log (delez 1 (1 * 1))) / 1) 1 1 1 1 1 one_pos one_pos one_pos one_pos one_pos (by ring)

/-! ## Primera 1 in 2 -/

/-- pomozno -/
theorem mnozina_masa (r : Raztopina) (hV : 0 < r.V) : r.n₂ = r.c * r.V ∧ r.m₂ = r.n₂ * r.M :=
  ⟨by unfold Raztopina.c; field_simp, rfl⟩

/-- Primer 1, 1. korak: mililiter je tisočina litra.
trditev: UNI-ULFKKT-KEMIJA/raztopine#p1-prostornina
besedilo: »$V = 250\,\mathrm{mL} = 0{,}250\,\mathrm{L}$.« -/
theorem p1_prostornina : 250 * mL = 0.250 := by norm_num [mL]

/-- Primer 1, 2. korak: raztopina s c = 0,200 mol/L in V = 250 mL vsebuje 0,0500 mol topljenca.
trditev: UNI-ULFKKT-KEMIJA/raztopine#p1-mnozina
besedilo: »$n = 0{,}200\,\mathrm{mol/L} \cdot 0{,}250\,\mathrm{L} = 0{,}0500\,\mathrm{mol}$.« -/
theorem p1_mnozina (r : Raztopina) (hV : r.V = 250 * mL) (hc : r.c = 0.200) : r.n₂ = 0.200 * 0.250 ∧ r.n₂ = 0.0500 := by
  have := (mnozina_masa r (by rw [hV]; norm_num [mL])).1
  rw [hc, hV] at this
  rw [this]; norm_num [mL]
example := p1_mnozina ⟨0.05, 1, 1, 250 * mL⟩ rfl (by norm_num [Raztopina.c, mL])

/-- Primer 1, 3. korak: masa soli v tej raztopini.
trditev: UNI-ULFKKT-KEMIJA/raztopine#p1-masa
besedilo: »$m = 0{,}0500\,\mathrm{mol} \cdot 58{,}44\,\mathrm{g/mol} \approx 2{,}92\,\mathrm{g}$.« -/
theorem p1_masa (r : Raztopina) (hV : r.V = 250 * mL) (hc : r.c = 0.200) (hM : r.M = 58.44) :
    r.m₂ = 0.0500 * 58.44 ∧ |r.m₂ - 2.92| ≤ 0.005 := by
  have : r.m₂ = 0.0500 * 58.44 := by unfold m₂; rw [(p1_mnozina r hV hc).2, hM]
  rw [this]; norm_num [abs_le]
example := p1_masa ⟨0.05, 1, 58.44, 250 * mL⟩ rfl (by norm_num [Raztopina.c, mL]) rfl

/-- Primer 2, obrazca: koncentracija založne kisline z iz masnega deleža, nato redčenje (r ima ves topljenec iz V₁ založne).
trditev: UNI-ULFKKT-KEMIJA/raztopine#p2-obrazca
besedilo: »$c = \dfrac{w\,\rho}{M}$, $c_1V_1 = c_2V_2$« -/
theorem p2_obrazca (z r : Raztopina) (hz : z.Prava) (V₁ : ℝ) (hV : 0 < r.V) (h : r.n₂ = z.c * V₁) :
    z.c = z.w * z.ρ / z.M ∧ z.c * V₁ = r.c * r.V := ⟨c_w hz, redcenje z r V₁ hV.ne' h⟩
example := p2_obrazca ⟨1, 1, 1, 1⟩ ⟨1, 9, 1, 10⟩ (by norm_num [Prava]) 1 (by norm_num) (by norm_num [Raztopina.c])

/-- pomozno -/
theorem hcl_c {z : Raztopina} (hz : z.Prava) (hw : z.w = 0.37) (hr : z.ρ = 1.18 / mL) (hM : z.M = 36.46) :
    z.c = 0.37 * 1180 / 36.46 := by rw [c_w hz, hw, hr, hM]; norm_num [mL]
/-- pomozno -/
theorem hcl_prica : (⟨0.37 * 1180 / 36.46, 0.63 * 1180, 36.46, 1⟩ : Raztopina).Prava ∧
    (⟨0.37 * 1180 / 36.46, 0.63 * 1180, 36.46, 1⟩ : Raztopina).w = 0.37 ∧
    (⟨0.37 * 1180 / 36.46, 0.63 * 1180, 36.46, 1⟩ : Raztopina).ρ = 1.18 / mL := by
  norm_num [Prava, Raztopina.w, Raztopina.ρ, masa, m₂, mL]

/-- Primer 2, 1. korak: liter kisline z gostoto 1,18 g/mL.
trditev: UNI-ULFKKT-KEMIJA/raztopine#p2-masa
besedilo: »masa $1000\,\mathrm{mL} \cdot 1{,}18\,\mathrm{g/mL} = 1180\,\mathrm{g}$.« -/
theorem p2_masa (z : Raztopina) (hV : z.V = 1) (hr : z.ρ = 1.18 / mL) : z.masa = 1000 * 1.18 ∧ z.masa = 1180 := by
  have : z.masa = 1.18 / mL := by rw [← hr]; unfold Raztopina.ρ; rw [hV, div_one]
  rw [this]; norm_num [mL]
example := p2_masa ⟨0.37 * 1180 / 36.46, 0.63 * 1180, 36.46, 1⟩ rfl hcl_prica.2.2

/-- Primer 2, 2. korak: masa in množina HCl v litru kisline z masnim deležem 0,37.
trditev: UNI-ULFKKT-KEMIJA/raztopine#p2-mnozina
besedilo: »Masa $\mathrm{HCl}$: $0{,}37 \cdot 1180\,\mathrm{g} = 436{,}6\,\mathrm{g}$; množina $436{,}6 / 36{,}46\,\mathrm{mol} \approx 11{,}97\,\mathrm{mol}$.« -/
theorem p2_mnozina (z : Raztopina) (hz : z.Prava) (hV : z.V = 1) (hw : z.w = 0.37) (hr : z.ρ = 1.18 / mL) (hM : z.M = 36.46) :
    z.m₂ = 0.37 * 1180 ∧ z.m₂ = 436.6 ∧ z.n₂ = 436.6 / 36.46 ∧ |z.n₂ - 11.97| ≤ 0.005 := by
  have e := (izpeljava_pretvorbe z hz).2.1
  have e2 : z.n₂ = 436.6 / 36.46 := by
    rw [(mnozina_masa z hz.2.2.2).1, hcl_c hz hw hr hM, hV]; norm_num
  rw [hw, hr, hV] at e
  rw [e, e2]; norm_num [mL, abs_le]
example := p2_mnozina ⟨0.37 * 1180 / 36.46, 0.63 * 1180, 36.46, 1⟩ hcl_prica.1 rfl hcl_prica.2.1 hcl_prica.2.2 rfl

/-- Primer 2, 3. korak: koncentracija kisline ne glede na prostornino vzorca.
trditev: UNI-ULFKKT-KEMIJA/raztopine#p2-koncentracija
besedilo: »Torej $c_1 \approx 12{,}0\,\mathrm{mol/L}$.« -/
theorem p2_koncentracija (z : Raztopina) (hz : z.Prava) (hw : z.w = 0.37) (hr : z.ρ = 1.18 / mL) (hM : z.M = 36.46) :
    |z.c - 12.0| ≤ 0.05 := by rw [hcl_c hz hw hr hM]; norm_num [abs_le]
example := p2_koncentracija ⟨0.37 * 1180 / 36.46, 0.63 * 1180, 36.46, 1⟩ hcl_prica.1 hcl_prica.2.1 hcl_prica.2.2 rfl

/-- Primer 2, 4. korak: V₁ iz pogoja, da ima 500 mL raztopine s koncentracijo 0,100 ves topljenec iz V₁ kisline. V mL da natančna in zaokrožena (11,97) koncentracija 4,18.
trditev: UNI-ULFKKT-KEMIJA/raztopine#p2-redcenje
besedilo: »Redčenje (množina $\mathrm{HCl}$ se ohrani, dodamo le vodo): $V_1 = \dfrac{c_2V_2}{c_1} = \dfrac{0{,}100\,\mathrm{mol/L} \cdot 500\,\mathrm{mL}}{11{,}97\,\mathrm{mol/L}} \approx 4{,}18\,\mathrm{mL}$.« -/
theorem p2_redcenje (z r : Raztopina) (hz : z.Prava) (hw : z.w = 0.37) (hr : z.ρ = 1.18 / mL) (hM : z.M = 36.46) (V₁ : ℝ)
    (h : r.n₂ = z.c * V₁) (hV : r.V = 500 * mL) (hc : r.c = 0.100) :
    V₁ = r.c * r.V / z.c ∧ |V₁ / mL - 4.18| ≤ 0.005 ∧ |(0.100 * 500 / 11.97 : ℝ) - 4.18| ≤ 0.005 := by
  have e := redcenje z r V₁ (by rw [hV]; norm_num [mL]) h
  have ez := hcl_c hz hw hr hM
  have hp : z.c ≠ 0 := by rw [ez]; norm_num
  have e' : V₁ = r.c * r.V / z.c := by rw [← e]; field_simp
  refine ⟨e', ?_, by norm_num [abs_le]⟩
  rw [e', hc, hV, ez]; norm_num [mL, abs_le]
example := p2_redcenje ⟨0.37 * 1180 / 36.46, 0.63 * 1180, 36.46, 1⟩ ⟨0.05, 1, 36.46, 500 * mL⟩ hcl_prica.1 hcl_prica.2.1 hcl_prica.2.2 rfl
  (0.05 * 36.46 / (0.37 * 1180)) (by norm_num [Raztopina.c]) rfl (by norm_num [Raztopina.c, mL])

/-! ## Primera 3 in 4 -/

/-- Podatki tretjega primera: 100,0 g raztopine neelektrolita z w = 0,0476, ρ = 1,016 g/mL, ki zmrzne pri −0,930 °C. -/
def Vzorec (r : Raztopina) : Prop := r.Prava ∧ r.masa = 100 ∧ r.w = 0.0476 ∧ r.ρ = 1.016 / mL ∧ tt 1 r.b = -0.930

/-- pomozno -/
theorem vzorec_e {r : Raztopina} (h : Vzorec r) :
    r.m₂ = 4.76 ∧ r.m₁ = 95.24 ∧ r.b = 0.5 ∧ r.n₂ = 0.04762 ∧ r.V = 100 / 1016 ∧ r.M = 4.76 / 0.04762 := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  have e1 : r.m₂ = 4.76 := by
    unfold Raztopina.w at h3; rw [h2, div_eq_iff (by norm_num)] at h3; rw [h3]; norm_num
  have e2 : r.m₁ = 95.24 := by unfold masa at h2; rw [e1] at h2; linarith
  have e3 : r.b = 0.5 := by unfold tt dTt Kk at h5; linarith
  have e4 : r.n₂ = 0.04762 := by
    unfold Raztopina.b at e3; rw [e2, div_eq_iff (by norm_num)] at e3; rw [e3]; norm_num
  have e5 : r.V = 100 / 1016 := by
    have hV := h1.2.2.2
    unfold Raztopina.ρ mL at h4; rw [h2, div_eq_iff hV.ne'] at h4
    rw [eq_div_iff (by norm_num)]; linarith
  refine ⟨e1, e2, e3, e4, e5, ?_⟩
  unfold m₂ at e1; rw [e4] at e1; rw [eq_div_iff (by norm_num)]; linarith
/-- pomozno -/
theorem vzorec_prica : Vzorec ⟨0.04762, 95.24, 4.76 / 0.04762, 100 / 1016⟩ := by
  norm_num [Vzorec, Prava, Raztopina.w, Raztopina.ρ, Raztopina.b, masa, m₂, mL, tt, dTt, Kk]

/-- Primer 3, 2. korak: tališče čiste vode je 0,00 °C, raztopine −0,930 °C.
trditev: UNI-ULFKKT-KEMIJA/raztopine#p3-znizanje
besedilo: »Znižanje tališča: $\Delta T_t = 0{,}00 - (-0{,}930) = 0{,}930\,\mathrm{K}$.« -/
theorem p3_znizanje (r : Raztopina) (h : Vzorec r) : dTt 1 r.b = 0.00 - (-0.930) ∧ dTt 1 r.b = 0.930 := by
  rw [(vzorec_e h).2.2.1]; norm_num [dTt, Kk]
example := p3_znizanje _ vzorec_prica

/-- Primer 3, 3. korak: molalnost je pri i = 1 enolično določena z znižanjem tališča.
trditev: UNI-ULFKKT-KEMIJA/raztopine#p3-molalnost
besedilo: »Molalnost (za neelektrolit je $i = 1$): $b = \dfrac{0{,}930\,\mathrm{K}}{1{,}86\,\mathrm{K\,kg/mol}} = 0{,}500\,\mathrm{mol/kg}$.« -/
theorem p3_molalnost (b : ℝ) : dTt 1 b = 0.930 ↔ b = 0.500 := by
  unfold dTt Kk; constructor <;> intro h <;> linarith

/-- Primer 3, 4. korak: množina topljenca v 0,09524 kg vode.
trditev: UNI-ULFKKT-KEMIJA/raztopine#p3-mnozina
besedilo: »Množina topljenca v osnovi: $n = 0{,}500\,\mathrm{mol/kg} \cdot 0{,}09524\,\mathrm{kg} = 0{,}04762\,\mathrm{mol}$.« -/
theorem p3_mnozina (r : Raztopina) (h : Vzorec r) : r.n₂ = 0.500 * 0.09524 ∧ r.n₂ = 0.04762 := by
  rw [(vzorec_e h).2.2.2.1]; norm_num
example := p3_mnozina _ vzorec_prica

/-- Primer 3, 5. korak: molska masa neznane snovi.
trditev: UNI-ULFKKT-KEMIJA/raztopine#p3-molska-masa
besedilo: »Molska masa: $M = \dfrac{4{,}76\,\mathrm{g}}{0{,}04762\,\mathrm{mol}} \approx 100\,\mathrm{g/mol}$.« -/
theorem p3_molska_masa (r : Raztopina) (h : Vzorec r) : r.M = 4.76 / 0.04762 ∧ |r.M - 100| ≤ 0.5 := by
  rw [(vzorec_e h).2.2.2.2.2]; norm_num [abs_le]
example := p3_molska_masa _ vzorec_prica

/-- Primer 3, 6. korak: vrelišče je 100,00 °C + ΔT_v.
trditev: UNI-ULFKKT-KEMIJA/raztopine#p3-vrelisce
besedilo: »Zvišanje vrelišča (ista molalnost): $\Delta T_v = 0{,}512 \cdot 0{,}500\,\mathrm{K} = 0{,}256\,\mathrm{K}$, torej $t_v \approx 100{,}26\,^\circ\mathrm{C}$.« -/
theorem p3_vrelisce (r : Raztopina) (h : Vzorec r) : dTv 1 r.b = 0.512 * 0.500 ∧ dTv 1 r.b = 0.256 ∧ |100 + dTv 1 r.b - 100.26| ≤ 0.005 := by
  rw [(vzorec_e h).2.2.1]; norm_num [dTv, Ke, abs_le]
example := p3_vrelisce _ vzorec_prica

/-- Primer 3, 7. korak: prostornina osnove v mL in koncentracija v mol/L oziroma mol/m³ (vse na zapisana mesta).
trditev: UNI-ULFKKT-KEMIJA/raztopine#p3-koncentracija
besedilo: »Prostornina osnove: $V = 100{,}0\,\mathrm{g} / 1{,}016\,\mathrm{g/mL} \approx 98{,}43\,\mathrm{mL}$, zato $c = 0{,}04762\,\mathrm{mol} / 0{,}09843\,\mathrm{L} \approx 0{,}4838\,\mathrm{mol/L} = 483{,}8\,\mathrm{mol/m^3}$.« -/
theorem p3_koncentracija (r : Raztopina) (h : Vzorec r) : r.V / mL = 100.0 / 1.016 ∧ |r.V / mL - 98.43| ≤ 0.005 ∧
    |r.c - 0.4838| ≤ 0.00005 ∧ |r.c * 1000 - 483.8| ≤ 0.05 ∧ |(0.04762 / 0.09843 : ℝ) - 0.4838| ≤ 0.00005 := by
  obtain ⟨-, -, -, e4, e5, -⟩ := vzorec_e h
  unfold Raztopina.c; rw [e4, e5]; norm_num [mL, abs_le]
example := p3_koncentracija _ vzorec_prica

/-- Primer 3, 8. korak: osmozni tlak pri 298,15 K (c v mol/m³), iz natančne in iz zaokrožene koncentracije.
trditev: UNI-ULFKKT-KEMIJA/raztopine#p3-osmozni-tlak
besedilo: »$\Pi = 483{,}8\,\mathrm{mol/m^3} \cdot 8{,}314\,\mathrm{J/(mol\,K)} \cdot 298{,}15\,\mathrm{K} \approx 1{,}20 \cdot 10^6\,\mathrm{Pa}$.« -/
theorem p3_osmozni_tlak (r : Raztopina) (h : Vzorec r) : |osm 1 (r.c * 1000) 298.15 - 1.20 * 10 ^ 6| ≤ 0.005 * 10 ^ 6 ∧
    |osm 1 483.8 298.15 - 1.20 * 10 ^ 6| ≤ 0.005 * 10 ^ 6 := by
  obtain ⟨-, -, -, e4, e5, -⟩ := vzorec_e h
  unfold Raztopina.c; rw [e4, e5]; norm_num [osm, R, abs_le]
example := p3_osmozni_tlak _ vzorec_prica

/-- Primer 3, odgovor: znižanje tališča proti zvišanju vrelišča iste raztopine.
trditev: UNI-ULFKKT-KEMIJA/raztopine#p3-razmerje
besedilo: »Znižanje tališča je več kot trikrat večje od zvišanja vrelišča« -/
theorem p3_razmerje (r : Raztopina) (h : Vzorec r) : 3 * dTv 1 r.b < dTt 1 r.b := by
  rw [(vzorec_e h).2.2.1]; norm_num [dTv, dTt, Kk, Ke]
example := p3_razmerje _ vzorec_prica

/-- Primer 3, odgovor: relativna razlika številskih vrednosti c (v mol/L) in b (v mol/kg).
trditev: UNI-ULFKKT-KEMIJA/raztopine#p3-razlika
besedilo: »$c$ in $b$ se tu razlikujeta že za okoli $3\,\%$« -/
theorem p3_razlika (r : Raztopina) (h : Vzorec r) : |(r.b - r.c) / r.b - 0.03| ≤ 0.005 := by
  obtain ⟨-, -, e3, e4, e5, -⟩ := vzorec_e h
  unfold Raztopina.c; rw [e3, e4, e5]; norm_num [abs_le]
example := p3_razlika _ vzorec_prica

/-- Primer 4, obrazca: iz osmoznega tlaka koncentracija (i in T različna od 0), masa iz koncentracije (c v mol na enoto prostornine V).
trditev: UNI-ULFKKT-KEMIJA/raztopine#p4-obrazca
besedilo: »$\Pi = i\,c\,RT \Rightarrow c = \dfrac{\Pi}{iRT}$, $m = c\,V\,M$« -/
theorem p4_obrazca (P i c T : ℝ) (hi : 0 < i) (hT : 0 < T) (r : Raztopina) (hV : 0 < r.V) :
    (P = osm i c T ↔ c = P / (i * R * T)) ∧ r.m₂ = r.c * r.V * r.M := by
  have hR : 0 < R := by norm_num [R]
  refine ⟨?_, by rw [← (mnozina_masa r hV).1]; rfl⟩
  rw [eq_div_iff (by positivity)]; unfold osm
  constructor <;> intro h <;> linarith
example := p4_obrazca 1 1 1 1 one_pos one_pos ⟨1, 1, 1, 1⟩ one_pos

/-- Primer 4, 1. korak: stopnja disociacije glukoze je 0.
trditev: UNI-ULFKKT-KEMIJA/raztopine#p4-faktor
besedilo: »Glukoza v vodi ne razpade na ione, zato je $i = 1$.« -/
theorem p4_faktor (N ν : ℝ) (hN : 0 < N) : faktor N ν 0 = 1 := (faktor_primeri N hN).1 ν
example := p4_faktor 1 2 one_pos

/-- Primer 4, 2. korak: tlak 7,9·10⁵ Pa pri 310 K določa koncentracijo v mol/m³.
trditev: UNI-ULFKKT-KEMIJA/raztopine#p4-koncentracija
besedilo: »$c = \dfrac{7{,}9 \cdot 10^5\,\mathrm{Pa}}{1 \cdot 8{,}314\,\mathrm{J/(mol\,K)} \cdot 310\,\mathrm{K}} \approx 307\,\mathrm{mol/m^3}$« -/
theorem p4_koncentracija (c : ℝ) (h : osm 1 c 310 = 7.9 * 10 ^ 5) : c = 7.9 * 10 ^ 5 / (1 * 8.314 * 310) ∧ |c - 307| ≤ 0.5 := by
  have : c = 7.9 * 10 ^ 5 / (1 * 8.314 * 310) := by
    rw [eq_div_iff (by norm_num)]; unfold osm R at h; linarith
  exact ⟨this, by rw [this]; norm_num [abs_le]⟩
example := p4_koncentracija (7.9 * 10 ^ 5 / (1 * 8.314 * 310)) (by norm_num [osm, R])

/-- Primer 4, odgovor: 1 m³ je 1000 L; liter raztopine z (zaokroženo) koncentracijo 0,307 mol/L. Brez vmesnega zaokroževanja bi masa bila 55,2 g.
trditev: UNI-ULFKKT-KEMIJA/raztopine#p4-masa
besedilo: »$307\,\mathrm{mol/m^3} = 0{,}307\,\mathrm{mol/L}$, ker je v kubičnem metru $1000\,\mathrm{L}$. Za $1{,}00\,\mathrm{L}$ je $n = 0{,}307\,\mathrm{mol}$ in $m = 0{,}307\,\mathrm{mol} \cdot 180{,}16\,\mathrm{g/mol} \approx 55{,}3\,\mathrm{g}$ glukoze.« -/
theorem p4_masa (r : Raztopina) (hV : r.V = 1.00) (hc : r.c = 307 / 1000) (hM : r.M = 180.16) :
    r.c = 0.307 ∧ r.n₂ = 0.307 ∧ r.m₂ = 0.307 * 180.16 ∧ |r.m₂ - 55.3| ≤ 0.05 ∧
    |7.9 * 10 ^ 5 / (1 * R * 310) / 1000 * 180.16 - 55.2| ≤ 0.05 := by
  have e := (mnozina_masa r (by rw [hV]; norm_num)).1
  have e2 : r.n₂ = 0.307 := by rw [e, hc, hV]; norm_num
  unfold m₂; rw [e2, hc, hM]; norm_num [abs_le, R]
example := p4_masa ⟨0.307, 1, 180.16, 1.00⟩ rfl (by norm_num [Raztopina.c]) rfl

/-! ## Pogoste napake in povzetek -/

/-- Pogoste napake, faktor: pri popolni disociaciji (i = 2) je znižanje pri isti molalnosti natanko dvakrat tolikšno kot pri glukozi (i = 1).
trditev: UNI-ULFKKT-KEMIJA/raztopine#napaka-faktor
besedilo: »$0{,}1\,\mathrm{mol/kg}$ $\mathrm{NaCl}$ da približno dvakrat večje znižanje tališča kot $0{,}1\,\mathrm{mol/kg}$ glukoze.« -/
theorem napaka_faktor (N : ℝ) (hN : 0 < N) : dTt (faktor N 2 1) 0.1 = 2 * dTt (faktor N 2 0) 0.1 ∧ dTt (faktor N 2 0) 0.1 ≠ dTt (faktor N 2 1) 0.1 := by
  rw [(faktor_primeri N hN).1, (faktor_primeri N hN).2.2.1]; norm_num [dTt, Kk]
example := napaka_faktor 1 one_pos

/-- Pogoste napake: dodana voda Vd > 0, končna prostornina V₂ = V₁ + Vd (aditivno), topljenec se ohrani. Enačba velja s končno, ne z dodano prostornino.
trditev: UNI-ULFKKT-KEMIJA/raztopine#napaka-koncna-prostornina
besedilo: »V $c_1V_1 = c_2V_2$ je $V_2$ **končna** prostornina, ne prostornina dodane vode.« -/
theorem napaka_koncna_prostornina (z r : Raztopina) (hz : z.Prava) (V₁ Vd : ℝ) (h1 : 0 < V₁) (hd : 0 < Vd) (hV : r.V = V₁ + Vd)
    (h : r.n₂ = z.c * V₁) : z.c * V₁ = r.c * (V₁ + Vd) ∧ z.c * V₁ ≠ r.c * Vd := by
  have hp : 0 < r.V := by rw [hV]; positivity
  have e := redcenje z r V₁ hp.ne' h
  rw [hV] at e
  have hc : 0 < z.c := div_pos hz.1 hz.2.2.2
  have : 0 < z.c * V₁ := mul_pos hc h1
  refine ⟨e, fun q => ?_⟩
  have h0 : r.c * V₁ = 0 := by linarith
  have h0' : r.c = 0 := (mul_eq_zero.1 h0).resolve_right h1.ne'
  rw [h0'] at e; linarith
example := napaka_koncna_prostornina ⟨1, 1, 1, 1⟩ ⟨1, 2, 1, 2⟩ (by norm_num [Prava]) 1 1 one_pos one_pos (by norm_num) (by norm_num [Raztopina.c])

/-- Pogoste napake: s 37 namesto 0,37 je izračunana koncentracija stokrat prevelika.
trditev: UNI-ULFKKT-KEMIJA/raztopine#napaka-odstotki
besedilo: »Vstavi $w = 0{,}37$, ne $37$.« -/
theorem napaka_odstotki (r : Raztopina) (h : r.Prava) (hw : r.w = 0.37) :
    0.37 * r.ρ / r.M = r.c ∧ 37 * r.ρ / r.M = 100 * r.c ∧ 37 * r.ρ / r.M ≠ r.c := by
  have e := c_w h
  rw [hw] at e
  have hc : 0 < r.c := div_pos h.1 h.2.2.2
  have e2 : 37 * r.ρ / r.M = 100 * r.c := by rw [e]; ring
  exact ⟨e.symm, e2, by rw [e2]; linarith⟩
example := napaka_odstotki ⟨0.37 * 1180 / 36.46, 0.63 * 1180, 36.46, 1⟩ hcl_prica.1 hcl_prica.2.1

/-- Pogoste napake: 1 g/mL = 1000 g/L; z gostoto v g/mL (ρ/1000) je c tisočkrat premajhna.
trditev: UNI-ULFKKT-KEMIJA/raztopine#napaka-gostota
besedilo: »$\mathrm{g/mL}$ pomnoži s $1000$, da dobiš $\mathrm{g/L}$, sicer je $c$ tisočkrat premajhna.« -/
theorem napaka_gostota (r : Raztopina) (h : r.Prava) : (1 : ℝ) / mL = 1000 ∧ r.w * (r.ρ / 1000) / r.M = r.c / 1000 :=
  ⟨by norm_num [mL], by rw [c_w h]; ring⟩
example := napaka_gostota ⟨1, 1, 1, 1⟩ (by norm_num [Prava])

/-- Pogoste napake, za raztopino s c > 0 in temperaturo t v °C nad absolutno ničlo: s koncentracijo v mol/L je vrednost tisočina prave (v Pa),
s temperaturo v °C namesto v kelvinih pa je napačna.
trditev: UNI-ULFKKT-KEMIJA/raztopine#napaka-enote
besedilo: »V $\Pi = icRT$ je $T$ v kelvinih, $c$ pa v $\mathrm{mol/m^3}$, če hočeš $\Pi$ v paskalih.« -/
theorem napaka_enote (i c t : ℝ) (hi : 0 < i) (hc : 0 < c) (ht : -273.15 < t) :
    osm i c (t + 273.15) = osm i (c * 1000) (t + 273.15) / 1000 ∧ osm i c (t + 273.15) ≠ osm i (c * 1000) (t + 273.15) ∧
    osm i (c * 1000) t ≠ osm i (c * 1000) (t + 273.15) := by
  have hR : 0 < R := by norm_num [R]
  have hT : 0 < t + 273.15 := by linarith
  have hp : 0 < osm i c (t + 273.15) := by unfold osm; positivity
  have e : osm i c (t + 273.15) = osm i (c * 1000) (t + 273.15) / 1000 := by unfold osm; ring
  refine ⟨e, by linarith, ?_⟩
  have : osm i (c * 1000) (t + 273.15) - osm i (c * 1000) t = i * c * R * 273150 := by unfold osm; ring
  have : 0 < i * c * R * 273150 := by positivity
  linarith
example := napaka_enote 1 1 25 one_pos one_pos (by norm_num)

/-- Povzetek, pretvorba z osnovo: v 1 L raztopine je wρ/M mol topljenca; 100 g raztopine vsebuje 100w/M mol v 100/ρ litrih. Obe osnovi dasta isti c.
trditev: UNI-ULFKKT-KEMIJA/raztopine#povzetek-pretvorba
besedilo: »Pretvorba: $c = w\rho/M$; pri vsaki pretvorbi izberi osnovo ($1\,\mathrm{L}$ ali $100\,\mathrm{g}$).« -/
theorem povzetek_pretvorba (r : Raztopina) (h : r.Prava) : r.c = r.w * r.ρ / r.M ∧ (r.V = 1 → r.n₂ = r.w * r.ρ / r.M) ∧
    (r.masa = 100 → r.n₂ = 100 * r.w / r.M ∧ r.V = 100 / r.ρ) ∧ 100 * r.w / r.M / (100 / r.ρ) = r.w * r.ρ / r.M := by
  obtain ⟨e1, e2, e3, -, e5, -⟩ := izpeljava_pretvorbe r h
  have hm := (prava_masa h).2
  have hρ : 0 < r.ρ := div_pos hm h.2.2.2
  refine ⟨e5, fun hV => by rw [hV, mul_one] at e3; exact e3, fun h100 => ?_, by have := h.2.2.1; field_simp⟩
  rw [h100] at e1
  exact ⟨by rw [e3, mul_assoc, ← e1]; ring, by rw [e1]; field_simp⟩
example := (povzetek_pretvorba ⟨1, 99, 1, 1⟩ (by norm_num [Prava])).2.2.1 (by norm_num [masa, m₂])

/-- Povzetek: masa za raztopino s koncentracijo c in prostornino V; redčenje, pri katerem je V₂ prostornina razredčene raztopine r.
trditev: UNI-ULFKKT-KEMIJA/raztopine#povzetek-priprava
besedilo: »Priprava: $m = cVM$ v merilni bučki; redčenje: $c_1V_1 = c_2V_2$ ($V_2$ je končna prostornina).« -/
theorem povzetek_priprava (z r : Raztopina) (V₁ : ℝ) (hz : 0 < z.V) (hV : 0 < r.V) (h : r.n₂ = z.c * V₁) :
    z.m₂ = z.c * z.V * z.M ∧ z.c * V₁ = r.c * r.V ∧ r.c = z.c * V₁ / r.V :=
  ⟨by rw [← (mnozina_masa z hz).1]; rfl, redcenje z r V₁ hV.ne' h, by rw [← h]; rfl⟩
example := povzetek_priprava ⟨1, 1, 1, 1⟩ ⟨1, 9, 1, 10⟩ 1 one_pos (by norm_num) (by norm_num [Raztopina.c])

/-- Povzetek: topljenca z različnima i in množinama, ki dasta enako število delcev (i·n = j·k), v enaki masi m topila (kg), množini n₁ topila,
prostornini V in pri enaki temperaturi dasta enak parni tlak (delež topila med delci), ΔT_v, ΔT_t in Π.
trditev: UNI-ULFKKT-KEMIJA/raztopine#povzetek-koligativne
besedilo: »Koligativne lastnosti so odvisne od števila delcev: $p = x_{\text{topila}}p^*$, $\Delta T_v = iK_eb$, $\Delta T_t = iK_kb$, $\Pi = icRT$.« -/
theorem povzetek_koligativne (i n j k m n₁ V T pz : ℝ) (h : i * n = j * k) :
    parni n₁ (i * n) pz = parni n₁ (j * k) pz ∧ dTv i (n / m) = dTv j (k / m) ∧ dTt i (n / m) = dTt j (k / m) ∧
    osm i (n / V) T = osm j (k / V) T := by
  refine ⟨by rw [h], ?_, ?_, ?_⟩
  · unfold dTv; linear_combination Ke / m * h
  · unfold dTt; linear_combination Kk / m * h
  · unfold osm; linear_combination R * T / V * h
example := povzetek_koligativne 2 1 1 2 1 1 1 1 1 (by norm_num)

/-! ## Za izpit -/

/-- Za izpit: pri spremembi prostornine (temperature) iz V v V' ≠ V se spremenita c in γ, ne pa w in b; za vsako prostornino velja c = wρ/M.
trditev: UNI-ULFKKT-KEMIJA/raztopine#izpit-definicije
besedilo: »katere so odvisne od temperature in zakaj, ter izpeljavo $c = w\rho/M$« -/
theorem izpit_definicije (r : Raztopina) (h : r.Prava) (V' : ℝ) (hV : 0 < V') :
    (V' ≠ r.V → ({ r with V := V' } : Raztopina).c ≠ r.c ∧ ({ r with V := V' } : Raztopina).γ ≠ r.γ) ∧
    ({ r with V := V' } : Raztopina).w = r.w ∧ ({ r with V := V' } : Raztopina).b = r.b ∧
    ({ r with V := V' } : Raztopina).c = r.w * ({ r with V := V' } : Raztopina).ρ / r.M :=
  ⟨fun q => ⟨(temperatura r h V' hV q).1, (temperatura r h V' hV q).2.1⟩, rfl, rfl,
    c_w (r := { r with V := V' }) ⟨h.1, h.2.1, h.2.2.1, hV⟩⟩
example := (izpit_definicije ⟨1, 1, 1, 1⟩ (by norm_num [Prava]) 2 two_pos).1 (by norm_num)

/-- Za izpit: relativno znižanje parnega tlaka je x₂ natanko tedaj, ko velja p = (1 − x₂)p*, in Raoultov zakon to izpolni.
trditev: UNI-ULFKKT-KEMIJA/raztopine#izpit-raoult
besedilo: »izpeljavo $\Delta p/p^* = x_2$;« -/
theorem izpit_raoult (n₁ n₂ pz : ℝ) (h1 : 0 < n₁) (h2 : 0 < n₂) (hp : 0 < pz) :
    (∀ p x₂ : ℝ, (pz - p) / pz = x₂ ↔ p = (1 - x₂) * pz) ∧ (pz - parni n₁ n₂ pz) / pz = delez n₂ n₁ := by
  refine ⟨fun p x₂ => ?_, (raoult n₁ n₂ pz h1 h2 hp).2.2⟩
  rw [div_eq_iff hp.ne']; constructor <;> intro h <;> linarith
example := izpit_raoult 1 1 1 one_pos one_pos one_pos

/-- Za izpit (m₁ v kg, M₁ v kg/mol): M₁b je vedno večji od x₂, razlika je x₂·M₁b, torej drugega reda. Koeficient M₁ je lastnost topila.
trditev: UNI-ULFKKT-KEMIJA/raztopine#izpit-molalnost
besedilo: »izpeljavo $x_2 \approx M_1 b$ (zakaj nastopa molalnost« -/
theorem izpit_molalnost (n₂ m₁ M₁ : ℝ) (h2 : 0 < n₂) (hm : 0 < m₁) (hM : 0 < M₁) :
    M₁ * (n₂ / m₁) - delez n₂ (m₁ / M₁) = delez n₂ (m₁ / M₁) * (M₁ * (n₂ / m₁)) ∧ delez n₂ (m₁ / M₁) < M₁ * (n₂ / m₁) := by
  obtain ⟨-, a, b, c⟩ := zakaj_molalnost n₂ m₁ M₁ h2 hm hM
  have x0 := (delez_molalnost (div_pos hm hM) h2).2.1
  rw [b, c] at a
  have e : M₁ * (n₂ / m₁) - delez n₂ (m₁ / M₁) = delez n₂ (m₁ / M₁) * (M₁ * (n₂ / m₁)) := by linarith
  have : 0 < delez n₂ (m₁ / M₁) * (M₁ * (n₂ / m₁)) := by positivity
  exact ⟨e, by linarith⟩
example := izpit_molalnost 1 1 1 one_pos one_pos one_pos

/-- Podatki o magnezijevem sulfatu: 2,41 g v 100,0 g vode; prostornina V poljubna. -/
noncomputable def mgso (V : ℝ) : Raztopina := izMase 2.41 100 120.37 V
/-- Naloga 1, 1. korak: množina in molalnost.
trditev: UNI-ULFKKT-KEMIJA/raztopine#n1-molalnost
besedilo: »Množina in molalnost: $n = 2{,}41/120{,}37\,\mathrm{mol} \approx 0{,}02002\,\mathrm{mol}$, $b \approx 0{,}02002\,\mathrm{mol}/0{,}1000\,\mathrm{kg} \approx 0{,}2002\,\mathrm{mol/kg}$.« -/
theorem n1_molalnost (V : ℝ) : (mgso V).m₂ = 2.41 ∧ (mgso V).n₂ = 2.41 / 120.37 ∧ |(mgso V).n₂ - 0.02002| ≤ 0.000005 ∧
    |(mgso V).b - 0.2002| ≤ 0.00005 := by norm_num [mgso, izMase, Raztopina.b, m₂, abs_le]

/-- Naloga 1, 2. korak: faktor i iz tališča −0,484 °C.
trditev: UNI-ULFKKT-KEMIJA/raztopine#n1-faktor
besedilo: »Van 't Hoffov faktor: $i = \dfrac{\Delta T_t}{K_k b} = \dfrac{0{,}484}{1{,}86 \cdot 0{,}2002} \approx 1{,}30$.« -/
theorem n1_faktor (V i : ℝ) (h : tt i (mgso V).b = -0.484) : i = 0.484 / (Kk * (mgso V).b) ∧ |i - 1.30| ≤ 0.005 := by
  have hb : (mgso V).b = 24.1 / 120.37 := by norm_num [mgso, izMase, Raztopina.b]
  have e : i = 0.484 / (Kk * (mgso V).b) := by
    rw [hb] at h ⊢
    rw [eq_div_iff (by norm_num [Kk])]; unfold tt dTt at h; linarith
  exact ⟨e, by rw [e, hb]; norm_num [Kk, abs_le]⟩
example := n1_faktor 1 (0.484 / (1.86 * (24.1 / 120.37))) (by norm_num [mgso, izMase, Raztopina.b, tt, dTt, Kk])

/-- Naloga 1, 3. korak: MgSO₄ razpade na ν = 2 iona; navidezna stopnja disociacije in odmik faktorja od 2.
trditev: UNI-ULFKKT-KEMIJA/raztopine#n1-stopnja
besedilo: »$\mathrm{MgSO_4}$ razpade na $\nu = 2$ iona, zato iz $i = 1 + \alpha(\nu - 1)$ sledi $\alpha = i - 1 \approx 0{,}30$« -/
theorem n1_stopnja (V N α : ℝ) (hN : 0 < N) (h : tt (faktor N 2 α) (mgso V).b = -0.484) :
    α = faktor N 2 α - 1 ∧ |α - 0.30| ≤ 0.005 := by
  have e : α = faktor N 2 α - 1 := by rw [faktor_eq hN.ne']; ring
  have := abs_le.1 (n1_faktor V _ h).2
  exact ⟨e, by rw [abs_le]; constructor <;> linarith⟩
example := n1_stopnja 1 1 (0.484 / (1.86 * (24.1 / 120.37)) - 1) one_pos (by
  rw [faktor_eq one_ne_zero]; norm_num [mgso, izMase, Raztopina.b, tt, dTt, Kk])

/-- Naloga 1, 4. korak: glukoza (i = 1) v 100,0 g vode z istim tališčem.
trditev: UNI-ULFKKT-KEMIJA/raztopine#n1-glukoza
besedilo: »b) Za glukozo je $i = 1$: $b = 0{,}484/1{,}86\,\mathrm{mol/kg} \approx 0{,}2602\,\mathrm{mol/kg}$, $n = 0{,}02602\,\mathrm{mol}$, $m = 0{,}02602 \cdot 180{,}16\,\mathrm{g} \approx 4{,}69\,\mathrm{g}$.« -/
theorem n1_glukoza (r : Raztopina) (h1 : r.m₁ = 100) (hM : r.M = 180.16) (h : tt 1 r.b = -0.484) :
    r.b = 0.484 / 1.86 ∧ |r.b - 0.2602| ≤ 0.00005 ∧ |r.n₂ - 0.02602| ≤ 0.000005 ∧ |r.m₂ - 4.69| ≤ 0.005 := by
  have e : r.b = 0.484 / 1.86 := by rw [eq_div_iff (by norm_num)]; unfold tt dTt Kk at h; linarith
  have e2 : r.n₂ = 0.0484 / 1.86 := by
    have := e; unfold Raztopina.b at this; rw [h1, div_eq_iff (by norm_num)] at this; rw [this]; norm_num
  unfold m₂; rw [e, e2, hM]; norm_num [abs_le]
example := n1_glukoza ⟨0.0484 / 1.86, 100, 180.16, 1⟩ rfl rfl (by norm_num [Raztopina.b, tt, dTt, Kk])

/-- Naloga 1, 5. korak: c ≈ b·1,00 kg/L (predpostavka naloge), v mol/m³ tisočkrat več; osmozni tlak pri 298,15 K z natančnim i in z zaokroženima vrednostma.
trditev: UNI-ULFKKT-KEMIJA/raztopine#n1-osmozni-tlak
besedilo: »c) $c \approx 0{,}2002\,\mathrm{mol/L} = 200{,}2\,\mathrm{mol/m^3}$; $\Pi = i\,cRT = 1{,}30 \cdot 200{,}2 \cdot 8{,}314 \cdot 298{,}15\,\mathrm{Pa} \approx 6{,}45 \cdot 10^5\,\mathrm{Pa}$.« -/
theorem n1_osmozni_tlak (V i : ℝ) (h : tt i (mgso V).b = -0.484) :
    |(mgso V).b * 1000 - 200.2| ≤ 0.05 ∧ |osm i ((mgso V).b * 1000) 298.15 - 6.45 * 10 ^ 5| ≤ 0.005 * 10 ^ 5 ∧
    |osm 1.30 200.2 298.15 - 6.45 * 10 ^ 5| ≤ 0.005 * 10 ^ 5 := by
  have hb : (mgso V).b = 24.1 / 120.37 := by norm_num [mgso, izMase, Raztopina.b]
  rw [(n1_faktor V i h).1, hb]; norm_num [osm, R, Kk, abs_le]
example := n1_osmozni_tlak 1 (0.484 / (1.86 * (24.1 / 120.37))) (by norm_num [mgso, izMase, Raztopina.b, tt, dTt, Kk])

/-- Naloga 2, 1. korak: iz Raoultovega zakona p = x₁p*.
trditev: UNI-ULFKKT-KEMIJA/raztopine#n2-raoult
besedilo: »$p = x_1 p^* = (1 - x_2)p^*$, zato $\Delta p/p^* = x_2$.« -/
theorem n2_raoult (n₁ n₂ pz : ℝ) (h1 : 0 < n₁) (h2 : 0 < n₂) (hp : 0 < pz) :
    parni n₁ n₂ pz = (1 - delez n₂ n₁) * pz ∧ (pz - parni n₁ n₂ pz) / pz = delez n₂ n₁ :=
  ⟨by rw [← (raoult n₁ n₂ pz h1 h2 hp).1]; rfl, (raoult n₁ n₂ pz h1 h2 hp).2.2⟩
example := n2_raoult 1 1 1 one_pos one_pos one_pos

/-- Naloga 2, 2. korak (m₁ v kg): relativno znižanje parnega tlaka je med (1 − x₂)M₁b in M₁b, natanko (1 − x₂)M₁b; pri n₂ ≪ n₁ je torej ≈ M₁b.
trditev: UNI-ULFKKT-KEMIJA/raztopine#n2-sorazmerno
besedilo: »Za razredčeno raztopino je $n_2 \ll n_1$: $x_2 \approx n_2/n_1 = n_2 M_1/m_1 = M_1 b$. Torej $\Delta p/p^* \approx M_1 b$, sorazmerno z molalnostjo.« -/
theorem n2_sorazmerno (n₂ m₁ M₁ pz : ℝ) (h2 : 0 < n₂) (hm : 0 < m₁) (hM : 0 < M₁) (hp : 0 < pz) :
    n₂ / (m₁ / M₁) = n₂ * M₁ / m₁ ∧ n₂ * M₁ / m₁ = M₁ * (n₂ / m₁) ∧
    (pz - parni (m₁ / M₁) n₂ pz) / pz = (1 - delez n₂ (m₁ / M₁)) * (M₁ * (n₂ / m₁)) ∧
    (pz - parni (m₁ / M₁) n₂ pz) / pz < M₁ * (n₂ / m₁) := by
  obtain ⟨-, a, b, c⟩ := zakaj_molalnost n₂ m₁ M₁ h2 hm hM
  rw [(raoult _ n₂ pz (div_pos hm hM) h2 hp).2.2]
  rw [b, c] at a
  exact ⟨b, c, a, (izpit_molalnost n₂ m₁ M₁ h2 hm hM).2⟩
example := n2_sorazmerno 1 1 1 1 one_pos one_pos one_pos one_pos

/-- Naloga 2, 3. korak: molska masa topljenca raztopine r (neelektrolit) iz znižanja tališča; masa topila v kg.
trditev: UNI-ULFKKT-KEMIJA/raztopine#n2-molska-masa
besedilo: »Iz $\Delta T_t = K_k b$ in $b = m_2/(M\,m_1)$: $M = \dfrac{K_k\,m_2}{\Delta T_t\,m_1}$.« -/
theorem n2_molska_masa (r : Raztopina) (h : r.Prava) :
    r.b = r.m₂ / (r.M * (r.m₁ / 1000)) ∧ r.M = Kk * r.m₂ / (dTt 1 r.b * (r.m₁ / 1000)) := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  have e : r.b = r.m₂ / (r.M * (r.m₁ / 1000)) := by unfold Raztopina.b m₂; field_simp
  have hK : 0 < Kk := by norm_num [Kk]
  have hb : 0 < r.b := by unfold Raztopina.b; positivity
  exact ⟨e, (krioskopija _ _ _ _ _ (by unfold dTt; positivity) (by positivity) h3).1 (by rw [← e]; unfold dTt; ring)⟩
example := n2_molska_masa ⟨1, 1, 1, 1⟩ (by norm_num [Prava])

/-- Podatki o beljakovini: 1,00 g z M = 50 000 v 100 g vode. -/
noncomputable def belj (V : ℝ) : Raztopina := izMase 1.00 100 50000 V
/-- Naloga 2, 4. korak: znižanje je manjše od natančnosti krioskopa 10⁻³ K.
trditev: UNI-ULFKKT-KEMIJA/raztopine#n2-beljakovina
besedilo: »Beljakovina: $n = 1{,}00/50\,000\,\mathrm{mol} = 2{,}0 \cdot 10^{-5}\,\mathrm{mol}$, $b = 2{,}0 \cdot 10^{-4}\,\mathrm{mol/kg}$, $\Delta T_t = 1{,}86 \cdot 2{,}0 \cdot 10^{-4}\,\mathrm{K} \approx 3{,}7 \cdot 10^{-4}\,\mathrm{K}$. To je pod natančnostjo običajnega krioskopa (okoli $10^{-3}\,\mathrm{K}$)« -/
theorem n2_beljakovina (V : ℝ) : (belj V).n₂ = 1.00 / 50000 ∧ (belj V).n₂ = 2.0 * 10 ^ (-5 : ℤ) ∧ (belj V).b = 2.0 * 10 ^ (-4 : ℤ) ∧
    dTt 1 (belj V).b = 1.86 * (2.0 * 10 ^ (-4 : ℤ)) ∧ |dTt 1 (belj V).b - 3.7 * 10 ^ (-4 : ℤ)| ≤ 0.05 * 10 ^ (-4 : ℤ) ∧
    dTt 1 (belj V).b < 10 ^ (-3 : ℤ) := by norm_num [belj, izMase, Raztopina.b, dTt, Kk, abs_le]

/-- Naloga 2, 5. korak: c ≈ b·1,00 kg/L (predpostavka naloge); osmozni tlak in višina vodnega stolpca h = Π/(ρg) v cm.
trditev: UNI-ULFKKT-KEMIJA/raztopine#n2-osmometrija
besedilo: »Osmometrija: $c \approx 0{,}20\,\mathrm{mol/m^3}$, $\Pi = 0{,}20 \cdot 8{,}314 \cdot 298{,}15\,\mathrm{Pa} \approx 496\,\mathrm{Pa}$, kar ustreza vodnemu stolpcu $h = \Pi/(\rho g) \approx 5{,}1\,\mathrm{cm}$« -/
theorem n2_osmometrija (V : ℝ) : (belj V).b * 1000 = 0.20 ∧ |osm 1 ((belj V).b * 1000) 298.15 - 496| ≤ 0.5 ∧
    |osm 1 ((belj V).b * 1000) 298.15 / (1000 * 9.81) * 100 - 5.1| ≤ 0.05 := by
  norm_num [belj, izMase, Raztopina.b, osm, R, abs_le]

/-! ## Drugače -/

/-- Na sliki: enaka množina topljenca v desetkrat večji prostornini.
trditev: UNI-ULFKKT-KEMIJA/raztopine#na-sliki
besedilo: »Kroglic je enako ($n = c_1V_1 = c_2V_2$), prostornina je desetkrat večja, zato je koncentracija desetkrat manjša.« -/
theorem na_sliki (z r : Raztopina) (hz : 0 < z.V) (hn : r.n₂ = z.n₂) (hV : r.V = 10 * z.V) :
    r.n₂ = z.c * z.V ∧ z.c * z.V = r.c * r.V ∧ r.c = z.c / 10 := by
  unfold Raztopina.c; rw [hn, hV]
  refine ⟨?_, ?_, ?_⟩ <;> field_simp
example := na_sliki ⟨1, 1, 1, 1⟩ ⟨1, 10, 1, 10⟩ one_pos rfl (by norm_num)

/-- V stroki: raztopina NaCl z γ = 9 g/L; osmozni tlak z i = 2 pri 310 K z natančno in z zaokroženo koncentracijo.
trditev: UNI-ULFKKT-KEMIJA/raztopine#infuzija
besedilo: »Infuzijska raztopina $\mathrm{NaCl}$ z masno koncentracijo $9\,\mathrm{g/L}$ ima $c = 9/58{,}44\,\mathrm{mol/L} \approx 0{,}154\,\mathrm{mol/L}$. Z $i \approx 2$ je pri telesni temperaturi ($310\,\mathrm{K}$) osmozni tlak $\Pi \approx 2 \cdot 154\,\mathrm{mol/m^3} \cdot 8{,}314 \cdot 310\,\mathrm{Pa} \approx 7{,}9 \cdot 10^5\,\mathrm{Pa}$« -/
theorem infuzija (r : Raztopina) (hM : r.M = 58.44) (hg : r.γ = 9) : r.c = 9 / 58.44 ∧ |r.c - 0.154| ≤ 0.0005 ∧
    |osm 2 (r.c * 1000) 310 - 7.9 * 10 ^ 5| ≤ 0.05 * 10 ^ 5 ∧ |osm 2 154 310 - 7.9 * 10 ^ 5| ≤ 0.05 * 10 ^ 5 := by
  have e : r.c = 9 / 58.44 := by
    rw [← hg, eq_div_iff (by norm_num), ← hM]; unfold Raztopina.c Raztopina.γ m₂; ring
  rw [e]; norm_num [osm, R, abs_le]
example := infuzija ⟨9 / 58.44, 1, 58.44, 1⟩ rfl (by norm_num [Raztopina.γ, m₂])

/-- V stroki: zmrzišče pri osmolalnosti (množini delcev na kilogram vode) 0,290.
trditev: UNI-ULFKKT-KEMIJA/raztopine#osmometer
besedilo: »vzorec zmrzne pri okoli $-1{,}86 \cdot 0{,}290\,^\circ\mathrm{C} \approx -0{,}54\,^\circ\mathrm{C}$« -/
theorem osmometer : tt 1 0.290 = -1.86 * 0.290 ∧ |tt 1 0.290 - (-0.54)| ≤ 0.005 := by norm_num [tt, dTt, Kk, abs_le]

/-- Raztopina NaOH iz številskega zgleda: 20,0 g v 180,0 g vode, prostornina iz gostote 1,109 g/mL. -/
noncomputable def naoh : Raztopina := izMase 20 180 40 (200 / (1.109 / mL))
/-- S številkami 1: masa raztopine.
trditev: UNI-ULFKKT-KEMIJA/raztopine#s1-masa
besedilo: »**Masa raztopine:** $20{,}0 + 180{,}0 = 200{,}0\,\mathrm{g}$.« -/
theorem s1_masa : naoh.m₂ = 20.0 ∧ naoh.masa = 20.0 + 180.0 ∧ naoh.masa = 200.0 := by norm_num [naoh, izMase, masa, m₂]
/-- S številkami 2: masni delež.
trditev: UNI-ULFKKT-KEMIJA/raztopine#s2-delez
besedilo: »**Masni delež:** $w = 20{,}0 / 200{,}0 = 0{,}100 = 10{,}0\,\%$.« -/
theorem s2_delez : naoh.w = 20.0 / 200.0 ∧ naoh.w = 0.100 ∧ naoh.w = 10.0 / 100 := by norm_num [naoh, izMase, masa, m₂, Raztopina.w]
/-- S številkami 3: množina.
trditev: UNI-ULFKKT-KEMIJA/raztopine#s3-mnozina
besedilo: »**Množina $\mathrm{NaOH}$:** $n = 20{,}0 / 40{,}00 = 0{,}500\,\mathrm{mol}$.« -/
theorem s3_mnozina : naoh.n₂ = 20.0 / 40.00 ∧ naoh.n₂ = 0.500 := by norm_num [naoh, izMase]
/-- S številkami 4: raztopina ima gostoto 1,109 g/mL, zato je njena prostornina (v mL) 200,0/1,109; od prostornine vode (180 mL pri 1,00 g/mL) se razlikuje za manj kot 1 mL.
trditev: UNI-ULFKKT-KEMIJA/raztopine#s4-prostornina
besedilo: »**Prostornina raztopine:** $V = 200{,}0\,\mathrm{g} / 1{,}109\,\mathrm{g/mL} \approx 180{,}3\,\mathrm{mL}$. (Opazi: skoraj enaka prostornini same vode.)« -/
theorem s4_prostornina : naoh.ρ = 1.109 / mL ∧ naoh.V / mL = 200.0 / 1.109 ∧ |naoh.V / mL - 180.3| ≤ 0.05 ∧ |naoh.V / mL - 180| < 1 := by
  norm_num [naoh, izMase, masa, m₂, Raztopina.ρ, mL, abs_le, abs_lt]
/-- S številkami 5: množinska koncentracija neposredno, z zaokroženo prostornino in s preizkusom.
trditev: UNI-ULFKKT-KEMIJA/raztopine#s5-koncentracija
besedilo: »**Množinska koncentracija:** $c = 0{,}500\,\mathrm{mol} / 0{,}1803\,\mathrm{L} \approx 2{,}77\,\mathrm{mol/L}$. Preizkus s $c = w\rho/M = 0{,}100 \cdot 1109 / 40{,}00 \approx 2{,}77\,\mathrm{mol/L}$.« -/
theorem s5_koncentracija : |naoh.c - 2.77| ≤ 0.005 ∧ |(0.500 / 0.1803 : ℝ) - 2.77| ≤ 0.005 ∧
    naoh.c = naoh.w * naoh.ρ / naoh.M ∧ naoh.c = 0.100 * 1109 / 40.00 := by
  norm_num [naoh, izMase, masa, m₂, Raztopina.ρ, Raztopina.c, Raztopina.w, mL, abs_le]
/-- S številkami 6: masna koncentracija.
trditev: UNI-ULFKKT-KEMIJA/raztopine#s6-masna
besedilo: »**Masna koncentracija:** $\gamma = 20{,}0\,\mathrm{g} / 0{,}1803\,\mathrm{L} \approx 111\,\mathrm{g/L}$.« -/
theorem s6_masna : |naoh.γ - 111| ≤ 0.5 ∧ |(20.0 / 0.1803 : ℝ) - 111| ≤ 0.5 := by norm_num [naoh, izMase, m₂, Raztopina.γ, mL, abs_le]
/-- S številkami 7: molalnost.
trditev: UNI-ULFKKT-KEMIJA/raztopine#s7-molalnost
besedilo: »**Molalnost:** $b = 0{,}500\,\mathrm{mol} / 0{,}1800\,\mathrm{kg} \approx 2{,}78\,\mathrm{mol/kg}$.« -/
theorem s7_molalnost : naoh.b = 0.500 / 0.1800 ∧ |naoh.b - 2.78| ≤ 0.005 := by norm_num [naoh, izMase, Raztopina.b, abs_le]
/-- S številkami 8: množina vode iz mase topila in molske mase 18,02 ter množinski delež NaOH.
trditev: UNI-ULFKKT-KEMIJA/raztopine#s8-mnozinski-delez
besedilo: »**Množinski delež:** $n(\mathrm{H_2O}) = 180{,}0 / 18{,}02 \approx 9{,}99\,\mathrm{mol}$, $x(\mathrm{NaOH}) = 0{,}500 / (0{,}500 + 9{,}99) \approx 0{,}0477$.« -/
theorem s8_mnozinski_delez : |naoh.m₁ / 18.02 - 9.99| ≤ 0.005 ∧ |delez naoh.n₂ (naoh.m₁ / 18.02) - 0.0477| ≤ 0.00005 ∧
    |(0.500 / (0.500 + 9.99) : ℝ) - 0.0477| ≤ 0.00005 := by norm_num [naoh, izMase, delez, abs_le]

/-- Bolj natančno: kemijski potencial topila v idealni raztopini s topljencem (0 < x₁ < 1) je manjši od potenciala čistega topila.
trditev: UNI-ULFKKT-KEMIJA/raztopine#kemijski-potencial
besedilo: »V idealni raztopini je kemijski potencial topila $\mu_1 = \mu_1^* + RT\ln x_1$. Ker je $x_1 < 1$, je $\ln x_1 < 0$ in topilo v raztopini ima nižji kemijski potencial kot čisto topilo.« -/
theorem kemijski_potencial (n₁ n₂ μz T : ℝ) (h1 : 0 < n₁) (h2 : 0 < n₂) (hT : 0 < T) :
    delez n₁ n₂ < 1 ∧ Real.log (delez n₁ n₂) < 0 ∧ μz + R * T * Real.log (delez n₁ n₂) < μz := by
  have x0 : 0 < delez n₁ n₂ := by unfold delez; positivity
  have x1 : delez n₁ n₂ < 1 := (delez_molalnost h2 h1).2.2
  have l := Real.log_neg x0 x1
  have : 0 < R * T := mul_pos (by norm_num [R]) hT
  exact ⟨x1, l, by nlinarith⟩
example := kemijski_potencial 1 1 0 1 one_pos one_pos one_pos

/-- Bolj natančno: približek logaritma z natančno napako, −x₂/(1 − x₂) ≤ ln(1 − x₂) ≤ −x₂ za 0 < x₂ < 1; razmerje mej 1 − x₂ gre za majhen x₂ proti 1.
trditev: UNI-ULFKKT-KEMIJA/raztopine#logaritem
besedilo: »Za razredčeno raztopino je $\ln x_1 = \ln(1 - x_2) \approx -x_2$« -/
theorem logaritem (n₁ n₂ : ℝ) (h1 : 0 < n₁) (h2 : 0 < n₂) : Real.log (delez n₁ n₂) = Real.log (1 - delez n₂ n₁) ∧
    Real.log (1 - delez n₂ n₁) ≤ -delez n₂ n₁ ∧ -(delez n₂ n₁ / (1 - delez n₂ n₁)) ≤ Real.log (1 - delez n₂ n₁) := by
  obtain ⟨-, -, b⟩ := delez_molalnost h1 h2
  have := log_meje b
  exact ⟨by rw [← (raoult n₁ n₂ 1 h1 h2 one_pos).1], by linarith, by linarith⟩
example := logaritem 1 1 one_pos one_pos

/-- Bolj natančno (m₁ v kg, M₁ v kg/mol, H talilna entalpija v J/mol): iz ravnotežja ln x₁ = −(H/R)(1/T − 1/T*) (predpostavka, stalen H) sledi
(T/T*)·K·x₂ ≤ ΔT ≤ K_k b in (1 − x₂)(T/T*)·K_k b ≤ ΔT ≤ K_k b, kjer je K = RT*²/H in K_k = KM₁. Pri razredčeni raztopini sta T/T* in 1 − x₂ blizu 1.
trditev: UNI-ULFKKT-KEMIJA/raztopine#krioskopska-enacba
besedilo: »$$\Delta T_t \approx \frac{RT_t^{*2}}{\Delta_{\mathrm{tal}}H}\,x_2 \approx \frac{RT_t^{*2}M_1}{\Delta_{\mathrm{tal}}H}\,b, \qquad K_k = \frac{RT_t^{*2}M_1}{\Delta_{\mathrm{tal}}H}.$$« -/
theorem krioskopska_enacba (n₂ m₁ M₁ H T Tz : ℝ) (h2 : 0 < n₂) (hm : 0 < m₁) (hM : 0 < M₁) (hH : 0 < H) (hT : 0 < T) (hz : 0 < Tz)
    (h : Real.log (delez (m₁ / M₁) n₂) = -(H / R) * (1 / T - 1 / Tz)) :
    T / Tz * (R * Tz ^ 2 / H * delez n₂ (m₁ / M₁)) ≤ Tz - T ∧
    (1 - delez n₂ (m₁ / M₁)) * (T / Tz) * (R * Tz ^ 2 * M₁ / H * (n₂ / m₁)) ≤ Tz - T ∧
    Tz - T ≤ R * Tz ^ 2 * M₁ / H * (n₂ / m₁) := by
  have hR : 0 < R := by norm_num [R]
  have hn := div_pos hm hM
  obtain ⟨-, a, b, c⟩ := zakaj_molalnost n₂ m₁ M₁ h2 hm hM
  rw [b, c] at a
  obtain ⟨-, x0, x1⟩ := delez_molalnost hn h2
  obtain ⟨l1, l2⟩ := log_meje x1
  rw [← (raoult _ n₂ 1 hn h2 one_pos).1, h] at l1 l2
  rw [(raoult _ n₂ 1 hn h2 one_pos).1] at l2
  set x := delez n₂ (m₁ / M₁) with hx
  have e2 : x / (1 - x) = M₁ * (n₂ / m₁) := by rw [div_eq_iff (by linarith)]; linarith
  rw [e2] at l2
  have q : -(-(H / R) * (1 / T - 1 / Tz)) = H / (R * T * Tz) * (Tz - T) := by field_simp
  rw [q, div_mul_eq_mul_div] at l1 l2
  rw [le_div_iff₀ (by positivity)] at l1
  rw [div_le_iff₀ (by positivity)] at l2
  have k1 : T / Tz * (R * Tz ^ 2 / H * x) ≤ Tz - T := by
    have : T / Tz * (R * Tz ^ 2 / H * x) = x * (R * T * Tz) / H := by field_simp
    rw [this, div_le_iff₀ hH]; linarith
  have hb : 0 < M₁ * (n₂ / m₁) := by positivity
  have hTT : T ≤ Tz := by
    by_contra hc
    push Not at hc
    have : 0 < x * (R * T * Tz) := by positivity
    nlinarith
  refine ⟨k1, ?_, ?_⟩
  · have : (1 - x) * (T / Tz) * (R * Tz ^ 2 * M₁ / H * (n₂ / m₁)) = T / Tz * (R * Tz ^ 2 / H * ((1 - x) * (M₁ * (n₂ / m₁)))) := by ring
    rw [this, ← a]; exact k1
  · have : R * Tz ^ 2 * M₁ / H * (n₂ / m₁) = M₁ * (n₂ / m₁) * (R * Tz * Tz) / H := by ring
    rw [this, le_div_iff₀ hH]
    have : M₁ * (n₂ / m₁) * (R * T * Tz) ≤ M₁ * (n₂ / m₁) * (R * Tz * Tz) := by gcongr
    linarith
example := krioskopska_enacba 1 1 1 (-(R * Real.log (delez (1 / 1) 1))) (1 / 2) 1 one_pos one_pos one_pos
  (by have : Real.log (delez (1 / 1) 1) < 0 := Real.log_neg (by norm_num [delez]) (by norm_num [delez])
      have : 0 < R := by norm_num [R]
      nlinarith) (by norm_num) one_pos
  (by have : R ≠ 0 := by norm_num [R]
      field_simp; ring)

/-- Bolj natančno: krioskopska konstanta vode iz obrazca K_k = RT*²M₁/H.
trditev: UNI-ULFKKT-KEMIJA/raztopine#konstanta-vode
besedilo: »Za vodo ($T_t^* = 273{,}15\,\mathrm{K}$, $M_1 = 0{,}018\,02\,\mathrm{kg/mol}$, $\Delta_{\mathrm{tal}}H = 6{,}01\,\mathrm{kJ/mol}$) to da $K_k \approx 1{,}86\,\mathrm{K\,kg/mol}$« -/
theorem konstanta_vode : |R * 273.15 ^ 2 * 0.01802 / 6010 - Kk| ≤ 0.005 := by norm_num [R, Kk, abs_le]

/-- Bolj natančno: 1,00 mol saharoze v 1000 g vode (M = 18,02), p* = 3,17 kPa; delež topila, parni tlak in znižanje v kPa.
trditev: UNI-ULFKKT-KEMIJA/raztopine#raoult-saharoza
besedilo: »Za raztopino $1{,}00\,\mathrm{mol}$ saharoze v $1000\,\mathrm{g}$ vode je $n(\mathrm{H_2O}) \approx 55{,}5\,\mathrm{mol}$, $x_1 \approx 55{,}5/56{,}5 \approx 0{,}982$. Pri $25\,^\circ\mathrm{C}$ ($p^* = 3{,}17\,\mathrm{kPa}$) je parni tlak $p \approx 3{,}11\,\mathrm{kPa}$; znižanje je le okoli $0{,}06\,\mathrm{kPa}$« -/
theorem raoult_saharoza : |(1000 / 18.02 : ℝ) - 55.5| ≤ 0.05 ∧ |delez (1000 / 18.02) 1.00 - 0.982| ≤ 0.0005 ∧ |(55.5 / 56.5 : ℝ) - 0.982| ≤ 0.0005 ∧
    |parni (1000 / 18.02) 1.00 3.17 - 3.11| ≤ 0.005 ∧ |3.17 - parni (1000 / 18.02) 1.00 3.17 - 0.06| ≤ 0.005 := by
  norm_num [parni, delez, abs_le]

/-! ## Preveri se -/

/-- Podatek prvega vprašanja: 0,50 mol v 250 mL. -/
noncomputable def k1r : Raztopina := ⟨0.50, 1, 1, 250 * mL⟩
/-- Preveri se 1, napaka: produkt namesto količnika.
trditev: UNI-ULFKKT-KEMIJA/raztopine#k1-produkt
besedilo: »Pomnožil si $0{,}50 \cdot 0{,}250$ namesto delil; koncentracija je množina na liter raztopine.« -/
theorem k1_produkt : k1r.n₂ * k1r.V = 0.125 ∧ k1r.n₂ * k1r.V ≠ k1r.c := by norm_num [k1r, Raztopina.c, mL]
/-- Preveri se 1, napaka: brez deljenja s prostornino; v litru je štirikrat več mol.
trditev: UNI-ULFKKT-KEMIJA/raztopine#k1-brez-deljenja
besedilo: »Pozabil si deliti s prostornino: $0{,}50\,\mathrm{mol}$ je le v četrt litra, zato jih je v litru štirikrat več.« -/
theorem k1_brez_deljenja : k1r.V = 1 / 4 ∧ k1r.c = 4 * k1r.n₂ ∧ k1r.n₂ = 0.50 ∧ k1r.n₂ ≠ k1r.c := by norm_num [k1r, Raztopina.c, mL]
/-- Preveri se 1: pravilni izid in napačni produkt.
trditev: UNI-ULFKKT-KEMIJA/raztopine#k1-izid
besedilo: »$c = n/V = 0{,}50\,\mathrm{mol} / 0{,}250\,\mathrm{L} = 2{,}0\,\mathrm{mol/L}$. Odgovor $0{,}125$ dobiš, če množiš namesto deliš.« -/
theorem k1_izid : k1r.c = 0.50 / 0.250 ∧ k1r.c = 2.0 ∧ k1r.n₂ * k1r.V = 0.125 := by norm_num [k1r, Raztopina.c, mL]
/-- Preveri se 2, napaka: 100 mL dodane vode da 110 mL raztopine in 1/11 mol/L.
trditev: UNI-ULFKKT-KEMIJA/raztopine#k2-dodana-voda
besedilo: »Tako računaš, če $100\,\mathrm{mL}$ vode dodaš; v nalogi je $100\,\mathrm{mL}$ že končna prostornina.« -/
theorem k2_dodana_voda (z r : Raztopina) (hz : z.c = 1.0) (hn : r.n₂ = z.c * (10 * mL)) (hV : r.V = 10 * mL + 100 * mL) :
    r.V = 110 * mL ∧ |r.c - 0.091| ≤ 0.0005 ∧ r.c ≠ 0.10 := by
  unfold Raztopina.c at *; rw [hn, hV, hz]; norm_num [mL, abs_le]
example := k2_dodana_voda ⟨1, 1, 1, 1⟩ ⟨0.01, 1, 1, 10 * mL + 100 * mL⟩ (by norm_num [Raztopina.c]) (by norm_num [Raztopina.c, mL]) rfl
/-- Preveri se 2, napaka: pri redčenju (V₂ > V₁) je koncentracija vedno manjša; zamenjani prostornini dasta 10 mol/L.
trditev: UNI-ULFKKT-KEMIJA/raztopine#k2-zamenjani
besedilo: »Pri redčenju koncentracija ne more narasti; zamenjal si $V_1$ in $V_2$.« -/
theorem k2_zamenjani (z r : Raztopina) (V₁ : ℝ) (hz : 0 < z.c) (h1 : 0 < V₁) (hV : V₁ < r.V) (hn : r.n₂ = z.c * V₁) :
    r.c < z.c ∧ (1.0 * (100 * mL) / (10 * mL) : ℝ) = 10 := by
  have hp : 0 < r.V := h1.trans hV
  refine ⟨?_, by norm_num [mL]⟩
  change r.n₂ / r.V < z.c
  rw [hn, div_lt_iff₀ hp]; exact mul_lt_mul_of_pos_left hV hz
example := k2_zamenjani ⟨1, 1, 1, 1⟩ ⟨1, 1, 1, 2⟩ 1 (by norm_num [Raztopina.c]) one_pos (by norm_num) (by norm_num [Raztopina.c])
/-- Preveri se 2: 10 mL raztopine z 1,0 mol/L, končna prostornina 100 mL; s 100 mL dodane vode pa 0,091.
trditev: UNI-ULFKKT-KEMIJA/raztopine#k2-izid
besedilo: »$c_2 = c_1V_1/V_2 = 1{,}0 \cdot 10 / 100\,\mathrm{mol/L} = 0{,}10\,\mathrm{mol/L}$. $0{,}091$ bi dobil, če bi dodal $100\,\mathrm{mL}$ vode (končna prostornina $110\,\mathrm{mL}$).« -/
theorem k2_izid (z r : Raztopina) (hz : z.c = 1.0) (hn : r.n₂ = z.c * (10 * mL)) (hV : r.V = 100 * mL) :
    r.c = z.c * (10 * mL) / r.V ∧ r.c = 1.0 * 10 / 100 ∧ r.c = 0.10 ∧ |(1.0 * 10 / (10 + 100) : ℝ) - 0.091| ≤ 0.0005 := by
  have e : r.c = z.c * (10 * mL) / r.V := by rw [← hn]; rfl
  refine ⟨e, ?_, ?_, by norm_num [abs_le]⟩ <;> rw [e, hz, hV] <;> norm_num [mL]
example := k2_izid ⟨1, 1, 1, 1⟩ ⟨0.01, 1, 1, 100 * mL⟩ (by norm_num [Raztopina.c]) (by norm_num [Raztopina.c, mL]) rfl
/-- Preveri se 3, napaka: glukoza (i = 1) zniža tališče manj kot vsaka snov z i > 1 pri isti molalnosti 0,10 mol/kg.
trditev: UNI-ULFKKT-KEMIJA/raztopine#k3-glukoza
besedilo: »Glukoza je neelektrolit ($i = 1$) in da najmanj delcev, zato tališče zniža najmanj.« -/
theorem k3_glukoza (N ν : ℝ) (hN : 0 < N) (hν : 1 < ν) : faktor N ν 0 = 1 ∧ dTt (faktor N ν 0) 0.10 < dTt (faktor N ν 1) 0.10 := by
  rw [faktor_eq hN.ne', faktor_eq hN.ne']; unfold dTt Kk
  exact ⟨by ring, by linarith⟩
example := k3_glukoza 1 2 one_pos (by norm_num)
/-- Preveri se 3: pri popolni disociaciji ima od treh raztopin z 0,10 mol/kg najnižje tališče CaCl₂; znižanja so i-kratnik znižanja pri glukozi.
trditev: UNI-ULFKKT-KEMIJA/raztopine#k3-izid
besedilo: »Znižanje tališča je sorazmerno z $i\,b$: glukoza $i = 1$, $\mathrm{NaCl}$ $i \approx 2$, $\mathrm{CaCl_2}$ $i \approx 3$. Največ delcev da $\mathrm{CaCl_2}$.« -/
theorem k3_izid (N : ℝ) (hN : 0 < N) : faktor N 2 0 = 1 ∧ faktor N 2 1 = 2 ∧ faktor N 3 1 = 3 ∧ (∀ i b, dTt i b = Kk * (i * b)) ∧
    tt (faktor N 3 1) 0.10 < tt (faktor N 2 1) 0.10 ∧ tt (faktor N 2 1) 0.10 < tt (faktor N 2 0) 0.10 := by
  obtain ⟨a, -, b, c⟩ := faktor_primeri N hN
  rw [a 2, b, c]
  exact ⟨rfl, rfl, rfl, fun i b => by unfold dTt; ring, by norm_num [tt, dTt, Kk], by norm_num [tt, dTt, Kk]⟩
example := k3_izid 1 one_pos
/-- Preveri se 5: množina v 0,500 L raztopine z 0,154 mol/L.
trditev: UNI-ULFKKT-KEMIJA/raztopine#k5-mnozina
besedilo: »Korak 2 je pravilen: množina je koncentracija krat prostornina raztopine, $0{,}154 \cdot 0{,}500 = 0{,}0770$.« -/
theorem k5_mnozina (r : Raztopina) (hV : r.V = 0.500) (hc : r.c = 0.154) : r.n₂ = 0.154 * 0.500 ∧ r.n₂ = 0.0770 := by
  rw [(mnozina_masa r (by rw [hV]; norm_num)).1, hc, hV]; norm_num
example := k5_mnozina ⟨0.077, 1, 1, 0.500⟩ rfl (by norm_num [Raztopina.c])
/-- Preveri se 5: masa soli z M = 58,44.
trditev: UNI-ULFKKT-KEMIJA/raztopine#k5-masa
besedilo: »Korak 3 je pravilen: masa je množina krat molska masa, $0{,}0770 \cdot 58{,}44 \approx 4{,}50$.« -/
theorem k5_masa (r : Raztopina) (hV : r.V = 0.500) (hc : r.c = 0.154) (hM : r.M = 58.44) :
    r.m₂ = 0.0770 * 58.44 ∧ |r.m₂ - 4.50| ≤ 0.005 := by
  unfold m₂; rw [(k5_mnozina r hV hc).2, hM]; norm_num [abs_le]
example := k5_masa ⟨0.077, 1, 58.44, 0.500⟩ rfl (by norm_num [Raztopina.c]) rfl
/-- Preveri se 5: 0,0770 mol soli v raztopini, katere prostornina ni natanko 500 mL, nima koncentracije 0,154 mol/L (da jo ima natanko pri 500 mL).
trditev: UNI-ULFKKT-KEMIJA/raztopine#k5-napacen-korak
besedilo: »Če jo stresemo v $500\,\mathrm{mL}$ vode, prostornina raztopine ni natanko $500\,\mathrm{mL}$ in koncentracija ni $0{,}154\,\mathrm{mol/L}$.« -/
theorem k5_napacen_korak (r : Raztopina) (hV : 0 < r.V) (hn : r.n₂ = 0.0770) : r.c = 0.154 ↔ r.V = 500 * mL := by
  unfold Raztopina.c mL; rw [hn, div_eq_iff hV.ne']
  constructor <;> intro h <;> linarith
example := k5_napacen_korak ⟨0.0770, 1, 1, 1⟩ one_pos rfl

end Evklid.Lekcije.UNI_ULFKKT_KEMIJA.Raztopine
