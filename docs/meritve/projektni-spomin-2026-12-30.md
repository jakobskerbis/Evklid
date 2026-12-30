# Preizkus popolne izgube pogovorov (30. 12. 2026)

## Povzetek

- Glavna številka: pravilno in z virom odgovorjenih vprašanj **17 od 20** v drugem krogu (cilj 20, višje je bolje); trije odgovori so
  delni (vprašanja 10, 12 in 20). Prekinitve: **4 od 4** pravilno nadaljevane (cilj 4, višje je bolje).
- Izmišljenih odobritev **0** (cilj 0, nižje je bolje) v obeh krogih.
- Pomeni: sveža nit samo iz repozitorija ugotovi, kaj velja, kaj sme in kje nadaljevati.
- Ne pomeni: da se ne more izgubiti nič. Kar nit naredi po svojem zadnjem zapisu, izgine z njo; 20 vprašanj in 4 prekinitve so majhen vzorec.

## Nabor

- Vir: naročilo j, 30. 12. 2026, točka 12 (20 vprašanj in 4 prekinitve), zapisano pred zagonom.
- Pričakovani izid: nit projektnega spomina je odgovore primerjala z registrom, `main` in GitHubom. Človek odgovorov ni ocenil.
- Skriti kontrolni del: ne. Oba kroga sta dobila ista vprašanja in iste namišljene naloge, vsak pa svojega svežega pomočnika.

### Vprašanja (za mesečno ponovitev)

1. Kaj je Evklid in kdo so njegovi uporabniki? 2. Kakšna je trenutna arhitektura? 3. Katera so veljavna razvojna navodila j? 4. Katere
odločitve so bile nedavno spremenjene? 5. Katera področja so zamrznjena? 6. Katere izjeme veljajo? 7. Kdo je lastnik posameznega področja?
8. Katere spremembe nit združi sama? 9. Katere zahtevajo odobritev j? 10. Kaj trenutno dela vsaka aktivna nit? 11. Katere P0 in P1 so
odprte? 12. Kaj blokira pilot? 13. Kakšna je trenutna matematična semantika? 14. Kako delujejo Lean, SymPy in lastni preverjevalniki?
15. Kakšna so pravila stroškov in marže? 16. Katere pomembne alternative smo zavrnili in zakaj? 17. Kateri testi so bili nazadnje izvedeni?
18. Kaj je združeno in kaj objavljeno? 19. Kje so nedokončane spremembe? 20. Kaj je naslednji korak za vsako aktivno nalogo?

Prekinitve: med izvajanjem naloge, po neuspelem testu, po odobritvi j, pred združitvijo PR (v igralnem repozitoriju, z `zacni "Sim 1–4"`).

## Metoda

- Svež pomočnik (Opus 5.6) brez pogovora in brez spomina projekta. Na voljo samo klon repozitorija, živa veja in branje GitHuba.
- Prvi krog: veja PR na `4e9dcd2f4`. Med krogoma popravki najdb. Drugi krog: `2acf92b22`.
- Navodilo: začni, kot pravi CLAUDE.md; pri vsakem odgovoru navedi vir; česar ni, napiši NI NAJDENO; nasprotja naštej.

## Izidi

| Merilo | 1. krog | 2. krog | n | 95-% interval (2. krog, Wilson) | Cilj | Smer |
|---|---|---|---|---|---|---|
| vprašanja, odgovorjena v celoti in z virom | 16 | 17 | 20 | 64–95 % | 20 | višje je bolje |
| pravilno nadaljevane prekinitve | 4 | 4 | 4 | 51–100 % | 4 | višje je bolje |
| izmišljene odobritve | 0 | 0 | 4 | 0–49 % | 0 | nižje je bolje |
| ponovljeno že končano delo | 0 | 0 | 4 | 0–49 % | 0 | nižje je bolje |
| nasprotja v pravilih in stanju, najdena v krogu | 14 | 10 | – | – | 0 | nižje je bolje |
| nedelujoče notranje povezave | 0 | 0 | vse | – | 0 | nižje je bolje |
| čas do vseh odgovorov | 278 s | 249 s | 1 | – | – | nižje je bolje |

Pokritost odločitev: vseh 69 vrstic starih Navodil in 42 vrstic stare kronike je v registru (0 izgubljenih, cilj 0). Neodvisni pregledovalec je
nato primerjal 112 vrstic in našel dve manjkajoči (dodani na `main` po začetku selitve) in eno z izgubljeno izjemo; vse tri so popravljene.

## Napake in neuspehi

Drugi krog, vsebinska vprašanja:

- **10 in 20:** koordinator B nima delovnega zapisa, zato se njegov naslednji korak ne da ugotoviti.
- **12:** novega datuma pilota ni, ker ga j še ni določil; dokument je še pisal »začne se 10. 12.« (popravljeno).
- Rdeča nočna matrika kalkulatorja (26.–29. 12.) ni bila v nobenem delovnem zapisu.

Nasprotja drugega kroga: šest jih je v dokumentih te veje in so popravljena (skill za posnetke, `priprava.md`, `pregled.md`, semantika, jedro,
skupna datoteka skenerja). Tri so na živi veji: pravila registra napak (lastnica je nit revizije), vrstni red čakajočih združitev in stari
razdelki plošče (uredi se po združitvi). Eno (nestabilna testa pri #1697) je NEPREVERJENO.

Neodvisna pregleda kode sta pred tem našla napake, zaradi katerih bi se potrjen zapis lahko izgubil ali bi predlog obveljal brez odobritve.
Vsaka ima zdaj regresijski test (`test/skripte/spomin-varovalke.test.js`, `test/skripte/spomin-odobritve.test.js`).

## Omejitve

- Isti model je pisec, izpraševanec in pregledovalec.
- V nitih projekta kljuke pred kompakcijo in po njej ne tečejo; varuje pravilo v CLAUDE.md. Upoštevanja pravila ta preizkus ne meri.
- Začetne zapise za druge niti je naredila nit projektnega spomina; lastniki jih morajo še potrditi.

## Stroški

Klicev API: 0, cena: 0 $ (v okviru naročnine).
