---
name: napaka-s-posnetka
description: "Od posnetka zaslona do popravka v Evklidu: j pošlje posnetek in nekaj besed o napaki, Claude jo ponovi, vpiše v register, napiše regresijski test in popravek ter odpre PR; združi ga sam ali s kartico, če popravek ni na seznamu stalnega dovoljenja. Uporabi, ko se sporočilo začne z »Napaka:« ali ko j pošlje posnetek zaslona Evklida z opisom težave (ne dela, napaka, narobe, broken, bug). Use when j sends a screenshot of Evklid with a short problem description, or a message starting with \"Napaka:\": reproduce, file in the AUDIT register, regression test, fix, PR, merge (card only when the fix is outside the standing permission), before/after screenshots."
---

# Napaka s posnetka

j najde napake tako, da uporablja Evklid (največkrat na telefonu), in jih sporoči s posnetkom zaslona in nekaj
besedami. Ta spretnost to spremeni v popravek z najmanj koraki za j: **j pošlje posnetek, naslednje, kar vidi, je
sporočilo »Popravljeno« s posnetkom pred in po** (ali kartica »Združi?«, kadar je potrebna, §7).

**Odobritev:** j je 21. 12. 2026 odločil, da posnetek napake pomeni naročilo popravka do odprtega PR. Zato v
registru po ponovitvi velja ODOBRENO z virom »j, posnetek <datum>« in kartica za načrt ni potrebna. To ne velja za
varnostne napake P0 in P1 (§3), tuje področje (§5), poziv (§4) ter denar, račune in osebne podatke: tam najprej
kartica. Očitna napaka v lekciji, nalogi ali prevodu je od 2. 1. 2027 brez kartice (B1c).

Pred začetkom: `CLAUDE.md`, [Koordinacija](../../../docs/koordinacija.md) §1 in §3, `kako-odloca-j`. Ta spretnost
ničesar ne dovoljuje mimo njih: združitev (razen sprememb s seznama B1c), objava, poziv inštruktorja, denar,
računi in osebni podatki še vedno potrebujejo j-jevo kartico.

Ton do j: kratko in neposredno, v jeziku, v katerem je pisal j.

**Samo napake.** Želje, ideje in predlogi za vmesnik ne gredo po tej poti; povej j v eni vrstici, da to ni napaka,
in nadaljuj po običajni poti. Spretnost teče v projektu Evklid (tam so lastniške niti in register).

**Kaj j sliši med delom:** ena vrstica takoj (»Imam: AUDIT-NNN · P2 · Kalkulator«) in kontrolni seznam, ki se
posodablja. Nič drugega do kartice, razen vprašanja s tapkanjem.

## 1. Razberi napako (brez vprašanj, če gre)

Iz posnetka in besedila razberi: zaslon ali zavihek, napravo (telefon, iPad, računalnik; širina posnetka),
vnos, kaj se je zgodilo in kaj bi se moralo. j-ja **vprašaj le tisto, česar posnetek in besedilo ne povesta**, in to s
kartico s tapkanjem (največ 4 možnosti), nikoli s prostim besedilom, če gre drugače.

## 2. Ali je že znana?

Preden karkoli vpišeš: preišči register (`docs/revizija/register.md` v veji `review/chatgpt-audit`), odprte PR in
nedavne commite v `main` (`git log --grep`). Če je napaka znana, j-ju v eni vrstici povej ID in stanje ter se
pridruži obstoječemu delu, ne odpiraj novega.

## 3. Resnost

Določi P0–P3 po [registru](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/revizija/README.md)
§5 sam in jo pokaži v prvem sporočilu (»AUDIT-NNN · P2 · Kalkulator«). j jo popravi, če se ne strinja; ne čakaj na
potrditev.

**Varnost:** repozitorij je javen. Varnostna napaka P0 ali P1 gre v register samo kot
`AUDIT-NNN · P1 · Varnost · ZAUPNO`, podrobnosti j-ju neposredno ali v osnutek varnostnega obvestila
(Security → Advisories). **Javnega PR, veje, testa ali `[nujno]` ne odpri**: po ponovitvi se ustavi in j-ju pošlji
kartico (popravek v zasebni veji varnostnega obvestila ali drugače, kot odloči j).

## 4. Ponovi, preden popravljaš

**Brez ponovitve ni popravka.** Napako ponovi v testu ali v brskalniku (preizkusni način `npm run dev`,
Playwright, prava širina naprave). Ko je ne moreš ponoviti, j-ja vprašaj **eno** vprašanje s tapkanjem, ki bi
najbolj pomagalo (npr. »Ali si bil prijavljen?«, »Ali se zgodi tudi po osvežitvi?«), in poskusi znova. Po dveh
neuspešnih poskusih jo vpiši kot »NI PONOVLJENO« in povej j.

**Napaka v odgovoru AI-inštruktorja** (ne v kodi): poziva in naborov ne spreminjaj sam. Vpiši vrstico v register
in primer (vnos, odgovor, kaj je narobe) predaj niti, ki ima inštruktor in [zlati nabor](../../../docs/zlati-nabor.md),
s predlogom, naj ga doda med primere (nabor v1 ostane nespremenjen; nov primer je vsebina, zato dva pregleda).
Povej j, komu si ga predal. Sprememba poziva gre po svoji poti (trije zagoni pred in po, kartica, strošek).

## 5. Lastnik področja

Preveri [Koordinacijo](../../../docs/koordinacija.md) §3. Če ima datoteka lastniško nit, **ne popravljaj sam**:
vpiši vrstico v register (napaka v vmesniku na datotekah niti UI/UX: vrstica UX-1xx v
[Načrtu UX/UI](../../../docs/NACRT-UX-UI.md) §3), lastniški niti pošlji posnetek, ponovitev in predlog popravka, j-ju pa povej, kdo jo
popravlja. Skupne datoteke: najava v živem delu po §3.

## 6. Vpis, test, popravek, PR

1. Vrstica v registru (naslednji prosti ID; commit `[skip ci]` v `review/chatgpt-audit`). Statusi po
   [README registra](https://github.com/jakobskerbis/Evklid/blob/review/chatgpt-audit/docs/revizija/README.md) §6:
   POTRJENO (ponovljeno) → ODOBRENO (j, posnetek) → V IZVEDBI → PRIPRAVLJENO ZA PONOVNI PREGLED (PR pripravljen).
2. Veja `claude/…` iz sveže `main`.
3. **Najprej regresijski test** z oznako `AUDIT-NNN`, ki pade; nato popravek, da je zelen.
4. **Sorodne napake:** poišči isti vzorec drugje (`grep`, isti klic, ista predloga). Majhne enake napake popravi
   v istem PR in jih naštej; večje ali na tujem področju vpiši v register.
5. **Več napak naenkrat:** napake na istem zaslonu ali v isti kodi gredo v en PR, druge vsaka v svojega. PR ostane
   majhen ([Pot spremembe](../../../docs/wiki/Pot-spremembe.md) §2).
6. PR z ID v naslovu (`AUDIT-NNN: …`): kaj, zakaj, kako preizkušeno. Zelen CI (`node scripts/ci-stanje.mjs <PR>`).
7. Pregled po [Pregledu](../../../docs/pregled.md): majhen popravek (do ~50 vrstic, nič o denarju, stroških AI,
   računih, osebnih podatkih, pozivu ali vsebini) en pregledovalec, sicer dva.

**P0 (škoduje zdaj):** `[nujno]` na začetek naslova PR, da gre na evklid.app takoj po zelenih testih
([Posodobitve](../../../docs/posodobitve.md)). Kdo jo združi, pove §7 (popravek s seznama B1c nit sama).

## 7. Kartica za j

**Od 2. 1. 2027 (`kako-odloca-j` B1c):** napako v kodi, očitno napako v besedilu ali nalogi in majhno napako videza
(prekrivanje, odrezano besedilo, neberljiv gumb; slog ostane enak) po pregledih in zelenem CI združiš sam; j dobi sporočilo s
številko PR in posnetkom pred in po. Kartica spodaj ostane za nov videz ali postavitev, novo funkcijo in za vse s seznama v
»Odobritev«.

Ena kartica po `kako-odloca-j` §d: v vprašanju številka PR, en stavek, kaj se spremeni za uporabnika, stanje CI in
pregledov, tveganje, obseg. Zraven **posnetka pred in po** pri širini telefona (360 px) in računalnika (1280 px), na enakem zaslonu kot
j-jev posnetek. Možnosti:
»Združi«, »Popravi še …«, »Ne združi«.

## 8. Po združitvi

ZAKLJUČENO nastavi **samo j** (README registra §6; po združitvi brez kartice, B1c, ostane PRIPRAVLJENO ZA PONOVNI
PREGLED, dokler README registra ne določi drugače): Claude ga vpiše šele, ko j na kartici združi, z virom
»j, kartica <datum>«. P0 in P1 pred tem: po objavi preizkus v živo na evklid.app (`/healthz/stanje` pove
različico). Potrditev ChatGPT je zaželena, a ni pogoj (j, 8. 12.: »Chat gpt recenzija naj ne bo nujna«); do preizkusa ostane PRIPRAVLJENO ZA PONOVNI PREGLED.

## 9. Učenje iz napak

Ko se ista vrsta napake ponovi (vsaj drugič, npr. decimalna vejica, širina telefona, prazna predloga), j predlagaj
**pravilo ali test**, ki jo prepreči vnaprej (vrstica v `CLAUDE.md`, preverjanje v CI, test matrike). Predlog gre na
kartico; ne uvajaj ga sam.
