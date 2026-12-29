---
stanje: osnutek
avtor: AI
---

TODO: lekcija še ni napisana, to je načrt z izračunanimi števili. Ni za objavo.

## Zakaj se tega učimo

TODO: Dve plovili na isti krožnici $400\,\mathrm{km}$ nad Zemljo, zadnje potisne naprej in zaostane. Gemini 4 (junij 1965, McDivitt) se raketni stopnji ni uspel približati (vir: NASA; del težav je povzročila stopnja sama, ki je izpuščala gorivo).

## Razlaga

TODO, oznake: $\ell$ vrtilna količina, $\varepsilon$ ekscentričnost, $k = Gm_1m_2$, $\mu$ reducirana masa, $M = m_1 + m_2$, $p = \ell^2/(\mu k)$.

- Redukcija: $L = \frac{1}{2}M\dot{\mathbf R}^2 + \frac{1}{2}\mu\dot{\mathbf r}^2 - V(r)$; ohranitev $\ell$, ravninsko gibanje, ploščinska hitrost $\ell/(2\mu)$.
- $V_{\mathrm{ef}} = V + \ell^2/(2\mu r^2)$; napaka: $\dot\varphi$ vstavljena v $L$ da napačen predznak. Graf z drsnikoma.
- Enačba tira za $u = 1/r$: $u'' + u = \mu k/\ell^2$; $r = p/(1 + \varepsilon\cos\varphi)$; $\varepsilon = \sqrt{1 + 2E\ell^2/(\mu k^2)}$; $E = -k/(2a)$.
- Graf tira z drsnikom $s = v/v_{\mathrm{krož}}$: $y^2 = (s^2 - (s^2 - 1)x)^2 - x^2$.
- $T^2 = 4\pi^2a^3/(GM)$; $v^2 = GM(2/r - 1/a)$.
- Stabilnost krožnic: $f'(r_0) + 3f(r_0)/r_0 > 0$; pri $f = Cr^n$ je $n > -3$, $\omega_r^2 = (3 + n)\omega_\varphi^2$.

## Rešeni primeri

TODO, podatki iz iskanja (JPL, WGS 84, NASA, GRAVITY), števila izračunana:

- Konstante: $GM$ Sonca $1{,}32712440041 \cdot 10^{20}$, Zemlje $3{,}986004418 \cdot 10^{14}\,\mathrm{m^3/s^2}$, polmer Zemlje $6378{,}137\,\mathrm{km}$. Točna vrednost astronomske enote ($149\,597\,870\,700\,\mathrm{m}$) v iskanju ni bila potrjena.
- Halley ($a = 17{,}93$ a. e., $\varepsilon = 0{,}9679$): $0{,}576$ in $35{,}28$ a. e., $55{,}1$ in $0{,}898\,\mathrm{km/s}$, $75{,}9$ leta.
- Zvezda S2 ($0{,}125''$, $R_0 = 8{,}28\,\mathrm{kpc}$, $16{,}05$ leta, $\varepsilon = 0{,}884$): $a = 1035$ a. e., $M = 4{,}30 \cdot 10^6$ Sončevih mas, pericenter $120$ a. e., $7740\,\mathrm{km/s}$ (objavljeno okoli $7650$).
- Lovljenje na $400\,\mathrm{km}$: $v = 7{,}669\,\mathrm{km/s}$, $T = 5553{,}6\,\mathrm{s}$; potisk $+5{,}0\,\mathrm{m/s}$ da obhod daljši za $10{,}9\,\mathrm{s}$ in zaostanek $83\,\mathrm{km}$; za $10\,\mathrm{km}$ v enem obhodu je treba zavreti za $0{,}60\,\mathrm{m/s}$.
- 'Oumuamua ($q = 0{,}2559$ a. e., $v_\infty = 26{,}33\,\mathrm{km/s}$): $\varepsilon = 1{,}200$ (objavljeno $1{,}2011$), odklon $112{,}9^\circ$, v periheliju $87{,}3\,\mathrm{km/s}$.

## Za izpit

TODO:

- Merkur ($a = 57{,}909 \cdot 10^6\,\mathrm{km}$, $\varepsilon = 0{,}2056$, $87{,}969$ dneva): dodatek $-GM\ell^2/(c^2\mu r^3)$ da za krožnico $\omega_r = \omega_\varphi\sqrt{1 - 6GM/(c^2r)}$; z $r \to a(1 - \varepsilon^2)$ je zasuk $42{,}98''$ na stoletje.
- Potencial $V = -(k/r)\exp(-r/\lambda)$: krožnica je stabilna za $r/\lambda < 1{,}618$; pri $0{,}5$ je kot med pericentroma $394{,}4^\circ$.
- Teorija: izpeljava enačbe tira in tretjega zakona.

## Drugače: Na sliki

TODO: hodograf, vektor hitrosti opiše krožnico s polmerom $k/\ell$ in središčem, odmaknjenim za $\varepsilon k/\ell$.

## Drugače: Uporaba v stroki

TODO: tehtanje črnih lukenj, orbitrap (krožnice so stabilne pri $r < R_m/\sqrt{2}$), sipanje delcev alfa.

## Preveri se

TODO: 5 vprašanj, simboli, RACUN, miselni vzorec.
