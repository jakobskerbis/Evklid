---
razdelek: Začetek
opis: Kako wiki odpreš v Obsidianu na računalniku, telefonu in iPadu
aliases: [Wiki v Obsidianu, Obsidian, Telefon, Android]
tags: [wiki/zacetek]
---
# Wiki v Obsidianu

[Domov](Domov.md) › Začetek

> [!summary] Na kratko
> - **Računalnik:** v Obsidianu odpri mapo `docs` kot trezor. Posodobi se z `posodobi-windows.bat`.
> - **Telefon (Android):** trezor iz repozitorija `evklid-wiki`, ki se osveži ob odprtju Obsidiana; novosti iz Evklida
>   pridejo v največ eni uri.
> - **iPad:** spletna stran wikija, brez namestitve.
> - Svoje zapiske piši samo v `wiki/zapiski`.

[Obsidian](https://obsidian.md) je brezplačen program za zapiske. Mapo z datotekami Markdown odpre kot »trezor«
(vault): strani se povezujejo med seboj, vidiš graf povezav, iščeš po vsem in pišeš svoje zapiske. Datoteke ostanejo
navadne datoteke na tvoji napravi.

## Na računalniku (Windows)

1. Prenesi in namesti Obsidian z [obsidian.md/download](https://obsidian.md/download).
2. V Obsidianu klikni **Open folder as vault** (Odpri mapo kot trezor).
3. Izberi mapo **`docs`** v mapi Evklida na svojem računalniku (v tisti, kjer je `zagon-windows.bat`).
4. Na levi odpri `wiki` → `Domov`. Desni klik na Domov → **Bookmark** (zaznamek), da je vedno pri roki.

Trezor je mapa `docs`, ne cela mapa Evklida: v celi mapi so tudi knjižnice (`node_modules`) s tisoči datotek, ki
bi Obsidian upočasnile.

### Tri nastavitve (enkrat, 1 minuta)

Odpri **Settings** (zobnik spodaj levo) in nastavi:

| Kje | Nastavitev | Vrednost |
|---|---|---|
| Editor | Default view for new tabs | **Reading view** (strani se odprejo za branje, ne za urejanje) |
| Files and links | Default location for new notes → In the folder specified below | **`wiki/zapiski`** |
| Core plugins → Templates (vklopi) → zobnik | Template folder location | **`wiki/predloge`** |

Po želji še Files and links → *Use [[Wikilinks]]* izklopi, da so tvoje povezave enake kot v wikiju.

### Kako ostane svež

Mapa Evklida na računalniku se posodobi z najnovejšo različico z GitHuba, ko dvakrat klikneš `posodobi-windows.bat`
(ali sama, kadar Evklid teče na računalniku). Posodobitev zamenja samo datoteke iz repozitorija; **tvoji zapiski v
`wiki/zapiski/` ostanejo**, ker jih repozitorij ne pozna.

**Piši samo v `wiki/zapiski/`.** Drugih strani wikija in dokumentov ne spreminjaj, ne preimenuj in ne premikaj: ob
posodobitvi bi se tvoja sprememba izgubila ali pa bi posodobitev obstala. Kaj naj se v wikiju spremeni, povej Claudu.

Tvoji zapiski so samo na tvojem računalniku. Če želiš, da jih vidi Claude, kopiraj besedilo v nit ali ga prosi, naj
zapis prenese v repozitorij.

## Na telefonu (Android)

Na telefonu je wiki v ločenem javnem repozitoriju
[evklid-wiki](https://github.com/jakobskerbis/evklid-wiki): v njem je samo mapa `docs/` (okoli 4 MB namesto 200 MB
celega Evklida), ki se vsako uro sama osveži iz Evklida. Obsidian jo s pomočjo dodatka **Git** potegne ob vsakem
odprtju.

**Prvič (enkrat, okoli 5 minut):**

1. Iz Trgovine Play namesti **Obsidian** in ustvari nov, prazen trezor (Create new vault), na primer »Evklid«.
2. Settings → **Community plugins** → Turn on community plugins → **Browse** → poišči **Git** (avtor Vinzent) →
   Install → **Enable**.
3. Odpri **Command palette** (s prstom potegni po strani navzdol ali jo izberi v meniju) in izberi
   **Git: Clone an existing remote repo**.
4. V okno »Clone repository« vpiši pod **Remote URL** naslov `https://github.com/jakobskerbis/evklid-wiki.git` in
   obkljukaj **Clone into the vault root**.
5. Na vprašanje »Does the remote repository contain .obsidian at its root?« izberi **No**. Pod **Clone depth** lahko
   vpišeš `1` (hitreje). Tapni **Clone**.
6. Ko se pokaže »Please restart Obsidian«, Obsidian zapri in znova odpri.
7. Settings → Git:
   - vklopi **Pull on startup**, po želji še **Auto pull interval (minutes)** na `60`;
   - »Auto commit-and-sync interval (minutes)« pusti na `0` (izklopljeno);
   - pod **Repository author name** vpiši `telefon`, pod **Repository author email** `telefon@example.com` (brez tega
     se osvežitev ustavi);
   - **Merge strategy on conflicts** nastavi na **Their changes**, da te nehotena sprememba ne ustavi.
8. Nastavi še tri nastavitve iz razdelka »Na računalniku« (vključno s Templates), po želji še Settings → Editor →
   Properties in document → **Hidden**, da lastnosti na vrhu strani ne zasedejo zaslona.
9. Odpri `wiki` → `Domov`, dolg pritisk → **Bookmark**, da je začetna stran vedno pri roki.

Kasneje ni treba nič: ob vsakem odprtju Obsidiana dobiš zadnjo različico (novosti iz Evklida pridejo v repozitorij
v največ eni uri). Ročno: ukaz **Git: Pull**.

> [!warning] Zapiski na telefonu
> Piši samo v `wiki/zapiski/`. Ta mapa se ne osvežuje in ostane samo na telefonu. Ostalih strani ne spreminjaj: ob
> naslednji osvežitvi bi Git sporočil spor. Kar naj se v wikiju spremeni, povej Claudu.

## Na iPadu

Za iPad je ista vsebina kot **spletna stran**: meni z vsemi stranmi, iskanje, odločitve s filtri, diagrami in zemljevid, ki ga tapneš.
Odpre se v aplikaciji Claude ali v brskalniku, brez namestitve. Stran ustvari `node scripts/wiki-splet.mjs <datoteka.html>`
iz repozitorija, Claude jo ob spremembi wikija znova objavi na isti povezavi. Na iPadu wiki bereš; zapiske in ideje
napiši Claudu v projekt.

## Uporabno v Obsidianu

| Kaj | Kako |
|---|---|
| Iskanje po vsem | `Ctrl` + `Shift` + `F` |
| Hitro odpri stran | `Ctrl` + `O` |
| Graf povezav | levi rob, ikona grafa (Open graph view) |
| Vstavi predlogo | `Ctrl` + `P` → »Templates: Insert template« |
| Kaj kaže na to stran | desni rob, **Backlinks** |
| Zemljevid (platno) | klikni [Zemljevid](Zemljevid.canvas) |
| Odločitve v tabeli s filtri (Obsidian 1.9 ali novejši) | odpri datoteko `wiki/Register` (vtičnik jedra **Bases**) |

Na računalniku vtičnikov skupnosti (community plugins) ne potrebuješ; na telefonu samo dodatek Git.

## Glej tudi

- [Moji zapiski](zapiski/README.md)
- [Domov](Domov.md)
- [Recepti](Recepti.md): ukazi, tudi za osvežitev wikija
