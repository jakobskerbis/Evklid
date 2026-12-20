# Wiki v Obsidianu

[Obsidian](https://obsidian.md) je brezplačen program za zapiske. Mapo z datotekami Markdown odpre kot »trezor«
(vault): strani se povezujejo med seboj, vidiš graf povezav, iščeš po vsem in pišeš svoje zapiske. Datoteke ostanejo
navadne datoteke na tvojem disku. Nazaj na [Domov](Domov.md).

## Prvič (Windows)

1. Prenesi in namesti Obsidian z [obsidian.md/download](https://obsidian.md/download).
2. V Obsidianu klikni **Open folder as vault** (Odpri mapo kot trezor).
3. Izberi mapo **`docs`** v mapi Evklida na svojem računalniku (v tisti, kjer je `zagon-windows.bat`).
4. Na levi odpri `wiki` → `Domov`. Desni klik na Domov → **Bookmark** (zaznamek), da je vedno pri roki.

Trezor je mapa `docs`, ne cela mapa Evklida: v celi mapi so tudi knjižnice (`node_modules`) s tisoči datotek, ki
bi Obsidian upočasnile.

## Tri nastavitve (enkrat, 1 minuta)

Odpri **Settings** (zobnik spodaj levo) in nastavi:

| Kje | Nastavitev | Vrednost |
|---|---|---|
| Editor | Default view for new tabs | **Reading view** (strani se odprejo za branje, ne za urejanje) |
| Files and links | Default location for new notes → In the folder specified below | **`wiki/zapiski`** |
| Core plugins → Templates (vklopi) → zobnik | Template folder location | **`wiki/predloge`** |

Po želji še Files and links → *Use [[Wikilinks]]* izklopi, da so tvoje povezave enake kot v wikiju.

## Kako ostane svež

Mapa Evklida na računalniku se posodobi z najnovejšo različico z GitHuba, ko dvakrat klikneš `posodobi-windows.bat`
(ali sama, kadar Evklid teče na računalniku). Posodobitev zamenja samo datoteke iz repozitorija; **tvoji zapiski v
`wiki/zapiski/` ostanejo**, ker jih repozitorij ne pozna.

**Piši samo v `wiki/zapiski/`.** Drugih strani wikija in dokumentov ne spreminjaj, ne preimenuj in ne premikaj: ob
posodobitvi bi se tvoja sprememba izgubila ali pa bi posodobitev obstala. Kaj naj se v wikiju spremeni, povej Claudu.

Tvoji zapiski so samo na tvojem računalniku. Če želiš, da jih vidi Claude, kopiraj besedilo v nit ali ga prosi, naj
zapis prenese v repozitorij.

## Na iPadu

Za iPad je ista vsebina kot **spletna stran**: meni z vsemi stranmi, iskanje, diagrami in zemljevid, ki ga tapneš.
Odpre se v aplikaciji Claude ali v brskalniku, brez namestitve. Stran ustvari `node scripts/wiki-splet.mjs <datoteka.html>`
iz repozitorija, Claude jo objavi in ob spremembi wikija znova objavi na isti povezavi. Na iPadu wiki bereš; zapiske
in ideje napiši Claudu v projekt.

## Uporabno v Obsidianu

| Kaj | Kako |
|---|---|
| Iskanje po vsem | `Ctrl` + `Shift` + `F` |
| Hitro odpri stran | `Ctrl` + `O` |
| Graf povezav | levi rob, ikona grafa (Open graph view) |
| Vstavi predlogo | `Ctrl` + `P` → »Templates: Insert template« |
| Kaj kaže na to stran | desni rob, **Backlinks** |
| Zemljevid (platno) | klikni [Zemljevid](Zemljevid.canvas) |

Vtičnikov skupnosti (community plugins) wiki ne potrebuje.
