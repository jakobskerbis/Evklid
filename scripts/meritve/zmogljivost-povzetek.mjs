// Povzetek meritve zmogljivosti v Markdown (del scripts/meritve/meritev-zmogljivosti.mjs).
// Koda je premaknjena brez sprememb; nastavitve dobi od glavne skripte.

export default function zmogljivostPovzetek({
  MB, mdCelica, r1, BRSKALNIKI, IME_VRSTE,
}) {
// ---------------------------------------------------------------------------------------------------------------
// Povzetek v Markdown
function povzetek(R) {
  const L = [];
  const okolje = R.okolje;
  L.push(
    `Meritev ${R.datum}, Node ${okolje.node}, ${okolje.cpu} (${okolje.jeder} jeder), strežnik ${okolje.taskset ? "pripet na 1 jedro (taskset -c 0)" : "brez pripenjanja"}.`,
  );
  if (R.zagon) {
    const z = R.zagon;
    L.push(`\n### 0.1 Zagon\n`);
    L.push(
      `Čas do prvega /healthz 200 (server/index.js, mediana ${z.ponovitve.length}×): **${z.healthzMs} ms** (${z.ponovitve.map((p) => p.healthzMs).join(", ")}).\n`,
    );
    L.push("| Faza | t (ms od zagona) | RSS MB | kopica MB | external MB |");
    L.push("|---|---|---|---|---|");
    for (const [k, v] of Object.entries(z.faze || {}))
      if (v && v.rss)
        L.push(
          `| ${k}${v.ms != null ? ` (${v.ms} ms${v.datotek != null ? `, ${v.datotek} datotek` : ""}${v.strani != null ? `, ${v.strani} strani` : ""})` : ""} | ${v.t} | ${MB(v.rss)} | ${MB(v.heapUsed)} | ${MB(v.external)} |`,
        );
    L.push("\nPravi server/index.js (časovnica RSS):\n");
    L.push("| Ponovitev | /healthz ms | RSS ob /healthz | warmStatic (ms, RSS) | tiskPredgrej (ms, RSS) | največ RSS |");
    L.push("|---|---|---|---|---|---|");
    z.ponovitve.forEach((p, i) =>
      L.push(
        `| ${i + 1} | ${p.healthzMs} | ${p.rssHealthzMB} | ${p.warm ? `${p.warm.datotek} dat. v ${p.warm.ms} ms, ${p.warm.rssMB} MB` : "–"} | ${p.tisk ? `${p.tisk.strani} str. v ${p.tisk.ms} ms, ${p.tisk.rssMB} MB` : "–"} | ${p.maxRssMB} |`,
      ),
    );
  }
  const tabelaPoti = (poti, naslov) => {
    L.push(`\n### ${naslov}\n`);
    L.push("| Pot | hkrati | n | p50 ms | p95 ms | p99 ms | zahtev/s | zanka p50/p99/max ms | prepare/zahtevo | statusi | samo 200: p50/p95/p99 |");
    L.push("|---|---|---|---|---|---|---|---|---|---|---|");
    for (const r of poti)
      if (r.preskoceno) L.push(`| ${r.pot} | ${r.c} | – | preskočeno: ${r.preskoceno} | | | | | | | |`);
      else
        L.push(
          `| ${r.pot} | ${r.c} | ${r.n} | ${r.p50} | ${r.p95} | ${r.p99} | ${r.zahtevNaS} | ${r.eld?.p50}/${r.eld?.p99}/${r.eld?.max} | ${r.pripravNaZahtevo} | ${Object.entries(
            r.statusi,
          )
            .map(([k, v]) => `${k}×${v}${r.vzorci?.[k] ? ` (${r.vzorci[k]})` : ""}`)
            .join(" ")} | ${r.ok ? `${r.ok.p50}/${r.ok.p95}/${r.ok.p99}` : "="} |`,
        );
  };
  const tabelaSql = (sql, naslov) => {
    L.push(`\n### ${naslov}\n`);
    L.push(`Različnih stavkov: ${sql.stavkov}.\n`);
    const scan = sql.sql.filter((s) => s.scan.length);
    L.push("SCAN brez indeksa:\n");
    L.push("| Tabela (vrstic) | Poti | Stavek |");
    L.push("|---|---|---|");
    for (const s of scan)
      for (const x of s.scan)
        L.push(`| ${x.tabela} (${x.vrstic}) | ${Object.keys(s.poti).join(", ")} | \`${mdCelica(s.sql.replace(/\s+/g, " ").slice(0, 220))}\` |`);
    const pi = sql.sql.filter((s) => s.polniIndeks.length);
    if (pi.length) {
      L.push("\nPolni pregled indeksa (SCAN … USING INDEX):\n");
      for (const s of pi)
        for (const x of s.polniIndeks)
          L.push(`- ${x.detail} (${x.vrstic} vrstic; ${Object.keys(s.poti).join(", ")}): \`${s.sql.replace(/\s+/g, " ").slice(0, 160)}\``);
    }
    L.push("\nNajdražji stavki v zajemu (skupni čas izvajanja, all/get/run):\n");
    L.push("| ms skupaj | klicev | povp. ms | max ms | poti | stavek | načrt |");
    L.push("|---|---|---|---|---|---|---|");
    for (const s of [...sql.sql].sort((a, b) => b.ms - a.ms).slice(0, 12))
      L.push(
        `| ${s.ms} | ${s.klicev} | ${s.klicev ? r1(s.ms / s.klicev) : "–"} | ${s.max} | ${Object.keys(s.poti).join(", ")} | \`${mdCelica(s.sql.replace(/\s+/g, " ").slice(0, 160))}\` | ${mdCelica(s.plan.join("; "))} |`,
      );
    const td = sql.sql.filter((s) => s.zacasnoDrevo.length);
    if (td.length) L.push(`\nZačasno drevo B (TEMP B-TREE) v ${td.length} stavkih.`);
  };
  if (R.male?.poti) tabelaPoti(R.male.poti, "0.2 Poti (mala baza)");
  if (R.male?.sql) tabelaSql(R.male.sql, "0.3 SQL (mala baza)");
  if (R.male?.prvo) {
    const p = R.male.prvo;
    L.push(`\n### 0.4 Prvo odprtje\n`);
    L.push("```json\n" + JSON.stringify(p.staticno, null, 1) + "\n```");
    for (const b of BRSKALNIKI) {
      const x = p[b];
      if (!x || x.napaka) {
        L.push(`\n${b}: ${x?.napaka || "ni izmerjeno"}`);
        continue;
      }
      L.push(`\n${b} ${x.razlicica} (${x.omejitve}):\n`);
      L.push(
        "| Scenarij | load ms | pripravljeno ms | FCP | LCP | CLS do tapov / skupaj | INP | dolgih nalog (skupaj, najdaljša ms) | zahtev | prenos KB | surovo KB |",
      );
      L.push("|---|---|---|---|---|---|---|---|---|---|---|");
      for (const s of ["anonimno", "prijavljen"]) {
        const v = x[s];
        if (v)
          L.push(
            `| ${s} | ${v.loadMs} | ${v.pripravljenoMs ?? "–"} | ${v.fcpMs} | ${v.lcpMs} (${v.lcpElement}) | ${v.clsDoInterakcij} / ${v.cls} | ${v.inpMs ?? "–"} | ${v.dolgih} (${v.dolgeSkupajMs}, ${v.najdaljsaMs}) | ${v.zahteve["vse:skupaj"]?.zahtev} | ${v.zahteve["vse:skupaj"]?.prenosKB} | ${v.zahteve["vse:skupaj"]?.suroviKB} |`,
          );
      }
    }
  }
  if (R.male?.instruktor) {
    L.push(`\n### 0.5 Inštruktor (preizkusni način, samo čas strežnika)\n`);
    L.push("| Način | n | glave p50 | prvi bajt p50/p95 | prvi delta p50 | done p50 | konec p50/p95 | napak |");
    L.push("|---|---|---|---|---|---|---|---|");
    for (const [k, v] of Object.entries(R.male.instruktor))
      L.push(
        `| ${k} | ${v.n} | ${v.glave.p50} | ${v.prviBajt.p50}/${v.prviBajt.p95} | ${v.prviDelta.p50} | ${v.done.p50} | ${v.konec.p50}/${v.konec.p95} | ${v.napak} |`,
      );
  }
  if (R.velika) {
    L.push(`\n### 0.6 Sintetična baza\n`);
    L.push("```json\n" + JSON.stringify(R.velika.baza) + "\n```");
    L.push(`Zagon na veliki bazi: /healthz po ${R.velika.zagonMs} ms, RSS ${R.velika.rssPoZagonuMB} MB.`);
    if (R.velika.poti) tabelaPoti(R.velika.poti, "0.6 Poti (velika baza)");
    if (R.velika.sql) tabelaSql(R.velika.sql, "0.6 SQL (velika baza)");
  }
  if (R.obremenitev) {
    const o = R.obremenitev;
    const n = o.nastavitve;
    L.push(`\n### D6 Obremenitev (${n.pomnilnikMB} MB, ${String(n.cpu).replace(".", ",")} CPU)\n`);
    if (o.cgroup?.napaka)
      L.push(`**POZOR: brez omejitve.** Skupine cgroup ni bilo mogoče ustvariti (${o.cgroup.napaka}); pomnilnik in CPU nista bila omejena, OOM ni bil mogoč.\n`);
    else
      L.push(
        `cgroup v1: memory.limit_in_bytes ${o.cgroup.pomnilnikMB} MB (memsw enako, swappiness 0${o.cgroup.opombe.length ? `; ${o.cgroup.opombe.join("; ")}` : ""}), cpu.cfs_quota_us ${o.cgroup.kvotaUs} / cfs_period_us ${o.cgroup.periodaUs}${n.taskset ? ", strežnik še pripet na jedro 0" : ""}.\n`,
      );
    L.push(
      `Trajanje stopnje ${n.trajanjeS} s, zaprta zanka ${n.premorMs ? `s premorom ~${n.premorMs} ms` : "brez premora"}, EVKLID_MOCK_DELAY_MS=${n.mockZamikMs}. ` +
        `/healthz po ${o.zagonMs} ms; po predgretju tiska (${o.predgretoS} s) RSS ${o.rssPoPredgretjuMB} MB${o.cgPoPredgretjuMB != null ? `, cgroup ${o.cgPoPredgretjuMB} MB` : ""}.\n`,
    );
    L.push(
      "| Hkrati | zahtev (ok / ne) | 429 | 5xx / izjeme / napaka SSE | sporočilo p50/p95/p99 ms | prvi bajt SSE p50/p95 | s fotografijo p95 | scan/read p95 | zanka p99/max ms | največ cgroup / anon / RSS MB | failcnt | OOM | dušenje CPU s | preživel | mirovanje RSS / kopica MB |",
    );
    L.push("|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|");
    for (const r of o.stopnje) {
      const b = r.poVrstah.besedilo;
      L.push(
        `| ${r.c} | ${r.zahtev} (${r.uspesnih} / ${r.neuspesnih}) | ${r.n429} | ${r.n5xx} / ${r.izjem} / ${r.napakSse} | ${b?.cas?.p50}/${b?.cas?.p95}/${b?.cas?.p99} | ${b?.prviBajt?.p50}/${b?.prviBajt?.p95} | ${r.poVrstah.slika?.cas?.p95 ?? "–"} | ${r.poVrstah.skeniranje?.cas?.p95 ?? "–"} | ${r.eld?.p99 ?? "–"}/${r.eld?.max ?? "–"} | ${r.cgroup?.maxPorabaMB ?? "–"} / ${r.cgroup?.maxAnonMB ?? "–"} / ${r.maxRssMB} | ${r.cgroup?.failcnt ?? "–"} | ${r.cgroup?.oomKill ?? "–"} | ${r.cgroup?.dusenje?.dusenoS ?? "–"} | ${r.prezivel ? "da" : "**ne**"} | ${r.mirovanje ? `${r.mirovanje.rssMB} / ${r.mirovanje.kopicaMB}` : "–"} |`,
      );
    }
    L.push("\nPo vrstah (ms; »ok« = 200/201 brez napake v toku SSE):\n");
    L.push("| Hkrati | Vrsta | n | ok | na s | p50 | p95 | p99 | max | prvi bajt p50/p95 | prvi delta p95 | statusi |");
    L.push("|---|---|---|---|---|---|---|---|---|---|---|---|");
    for (const r of o.stopnje)
      for (const [v, x] of Object.entries(r.poVrstah))
        L.push(
          `| ${r.c} | ${IME_VRSTE[v]} | ${x.n} | ${x.ok} | ${x.zahtevNaS} | ${x.cas?.p50} | ${x.cas?.p95} | ${x.cas?.p99} | ${x.cas?.max} | ${x.prviBajt ? `${x.prviBajt.p50}/${x.prviBajt.p95}` : "–"} | ${x.prviDelta?.p95 ?? "–"} | ${Object.entries(x.statusi)
            .map(([k, c]) => `${k}×${c}${x.opisi[k] ? ` (${x.opisi[k]})` : ""}`)
            .join(" ")} |`,
        );
    if (o.padec) L.push(`\n**Strežnik je padel pri ${o.padec.c} hkratnih** (izhod ${o.padec.konec}, signal ${o.padec.signal ?? "–"}). Zadnje vrstice dnevnika:\n\n\`\`\`\n${o.padec.zadnjeVrstice.join("\n")}\n\`\`\``);
    const dn = o.stopnje.flatMap((r) => r.dnevnik.primeri.map((l) => `c=${r.c}: ${l}`));
    if (dn.length) L.push(`\nNapake v dnevniku strežnika:\n\n\`\`\`\n${dn.join("\n")}\n\`\`\``);
  }
  if (R.prijavljen) {
    const p = R.prijavljen;
    const n = p.nastavitve;
    L.push(`\n### P1 Prijavljen učenec na počasnem omrežju\n`);
    L.push(
      p.cgroup?.napaka
        ? `**Brez cgroup** (${p.cgroup.napaka}); strežnik ${n.taskset ? "pripet na jedro 0" : "brez omejitev"}.`
        : `Strežnik: cgroup ${p.cgroup.pomnilnikMB} MB, CPU ${p.cgroup.kvotaUs}/${p.cgroup.periodaUs} µs${n.taskset ? ", pripet na jedro 0" : ""}; največ ${p.cgroup.maxPorabaMB} MB, dušenje ${p.cgroup.dusenje?.nr_throttled ?? "–"}× (${Math.round((p.cgroup.dusenje?.throttled_time || 0) / 1e6)} ms).`,
    );
    L.push(`Protokol: ${p.protokol}.`);
    L.push(`Učenec: ${JSON.stringify(p.ucenec)}${p.baza ? `; sintetična baza ${JSON.stringify(p.baza)}` : ""}. EVKLID_MOCK_DELAY_MS=${n.mockZamikMs} (prvi znak brez časa pravega modela).\n`);
    L.push("| Naprava | obisk | Učna pot uporabna | app.js zagnan | interaktivno | FCP | LCP | CLS (odpiranje / skupaj) | INP | dolge naloge (najdaljša) | zahtev (po omrežju) | prenos KB (+ service worker) | Inštruktor: polje / interaktivno | dolgi pogovor / interaktivno | prvi znak |");
    L.push("|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|");
    for (const [ime, x] of Object.entries(p.naprave || {}))
      for (const [obisk, o] of Object.entries(x.obiski))
        L.push(
          `| ${ime} | ${obisk} | ${o.potMs} | ${o.appMs ?? "–"} | ${o.ttiMs} | ${o.fcpMs} | ${o.lcpMs} (${o.lcpElement}) | ${o.clsOdpiranje} / ${o.cls} | ${o.inpMs ?? "–"} | ${o.dolgihOdpiranje} (${o.najdaljsaOdpiranjeMs}) | ${o.odpiranje.zahtev} (${o.odpiranje.mreznih}) | ${o.odpiranje.prenosKB} (+${o.odpiranje.swKB}) | ${o.vnos?.pripravljeno ?? "–"} / ${o.vnos?.interaktivno ?? "–"} | ${o.pogovor?.pripravljeno ?? "–"} / ${o.pogovor?.interaktivno ?? "–"} | ${o.znak?.pripravljeno ?? "–"} |`,
        );
    for (const [ime, x] of Object.entries(p.naprave || {})) if (x.napake?.length) L.push(`\n${ime}: ${x.napake.join("; ")}`);
  }
  if (R.kliki) {
    L.push("\n## Kliki (prijavljen učenec, ponovni obisk, CPU 4× + Slow 4G)\n");
    L.push("INP: najdaljši dogodek tega tapa (»<16« = pod pragom Event Timing). Vsebina: ms od tapa do uporabne vsebine.\n");
    L.push("| Naprava | klik | INP | vsebina | interaktivno | zahtev API |");
    L.push("|---|---|---|---|---|---|");
    for (const [ime, x] of Object.entries(R.kliki.naprave || {}))
      for (const [k, o] of Object.entries(x.koraki))
        L.push(`| ${ime} | ${o.opis}${k.includes("#") ? " (drugič)" : ""} | ${o.izpuscen ? "izpuščen" : o.inp ?? "<16"} | ${o.vsebina ?? (o.napaka ? "napaka" : "–")}${o.rok ? " (rok)" : ""} | ${o.interaktivno ?? "–"} | ${o.api?.length ?? 0} |`);
    for (const [ime, x] of Object.entries(R.kliki.naprave || {})) if (x.napake?.length) L.push(`\n${ime}: ${x.napake.join("; ")}`);
  }
  return L.join("\n");
}

return {
  povzetek,
};
}
