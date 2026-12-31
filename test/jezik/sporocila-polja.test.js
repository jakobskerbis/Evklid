// Dovolilni seznam polj za prevod odgovorov (server/prevodi/polja.js): prevede se samo besedilo strežnika. Uporabnikova
// besedila (imena, naslovi, zapiski, sporočila, odgovori), soglasja in izvoz podatkov ostanejo do znaka enaki.
import test from "node:test";
import assert from "node:assert/strict";
import { openDb } from "../../server/db.js";
import { createApp } from "../../server/app.js";
import { prevediOdgovor } from "../../server/prevodi/sporocila.js";
import { imeEn } from "../../server/prevodi/imena.js";
import { ADULT_TEXT, WITHDRAWAL_TEXT, CREDIT_WITHDRAWAL_TEXT } from "../../server/accounts/billing.js";
import { PODARI_TEXT } from "../../server/placila/podari.js";

const en = (pot, v) => prevediOdgovor(v, "en", { pot });

test("uporabnikova besedila ostanejo, tudi kadar so enaka imenu iz učnega načrta", () => {
  assert.equal(imeEn("Kemija"), "Chemistry"); // sicer test ne bi ničesar dokazal
  assert.ok(imeEn("Ulomki"));
  const enako = [
    ["/api/students", [{ id: 1, name: "Kemija", nickname: "Fizika" }]],
    ["/api/students/1", { id: 1, name: "Kemija", label: "Matematika", title: "Ulomki" }],
    ["/api/students/1/conversations", [{ id: 1, title: "Ulomki" }, { id: 2, title: "Naloga: kako rešim to?" }]],
    ["/api/students/1/priprave/3", { priprava: { id: 3, naslov: "Ulomki", name: "Kemija" }, error_note: "Ulomki" }],
    ["/api/students/1/zapiski", { notes: [{ id: 4, title: "Ulomki", text: "Pot ne obstaja." }] }],
    ["/api/students/1/groups", { groups: [{ id: "MAT-OS-8", name: "Kemija" }] }],
    ["/api/students/1/schedule", { schedule: { lessons: [{ subject: "Matematika", name: "Fizika" }], tests: [{ name: "Ulomki" }] } }],
    ["/api/students/1/ustno/zacni", { naslov: "Ulomki" }],
    ["/api/teacher/classes/1", { name: "Kemija", students: [{ label: "Fizika", name: "Matematika" }] }],
    ["/api/students/1/practice/next", { task: { text: "Pot ne obstaja.", answer: "Ulomki" } }],
    ["/api/students/1/pilot/mnenja", { items: [{ message: "Pot ne obstaja.", error: "Pot ne obstaja." }] }],
  ];
  for (const [pot, v] of enako) assert.equal(en(pot, v), v, `${pot}: ${JSON.stringify(en(pot, v))}`);
});

test("besedilo strežnika se prevede: sporočila, ponudba, imena iz učnega načrta, privzeti naslov pogovora", () => {
  assert.equal(en("/api/students/1/zapiski", { error: "Pot ne obstaja." }).error, "This address does not exist.");
  assert.equal(en("/api/students/1/practice/next", { task: { topicName: "Ulomki" } }).task.topicName, imeEn("Ulomki"));
  assert.equal(en("/api/students/1/tasks/2/answer", { next: { list: [{ id: "MAT-OS-6/3/1", name: "Ulomki" }] } }).next.list[0].name, imeEn("Ulomki"));
  assert.equal(en("/api/account", { plans: [{ key: "x", label: "Kratka priprava" }] }).plans[0].label, "Short preparation");
  const [a, b] = en("/api/students/1/conversations", [{ title: "Nov pogovor" }, { title: "Tema: Ulomki" }]);
  assert.doesNotMatch(a.title, /pogovor/);
  assert.equal(b.title, `Topic: ${imeEn("Ulomki")}`);
});

test("soglasja: API vrne slovensko besedilo, ki se shrani", () => {
  const consents = { adult: ADULT_TEXT, withdrawal: WITHDRAWAL_TEXT, credit_withdrawal: CREDIT_WITHDRAWAL_TEXT };
  for (const pot of ["/api/account", "/api/account/promo", "/api/billing/sync"]) {
    const v = { consents, podari: { text: PODARI_TEXT } };
    assert.equal(en(pot, v), v, pot);
  }
  const apple = { account: { consents, podari: { text: PODARI_TEXT } } };
  assert.equal(en("/api/billing/apple", apple), apple);
  const pay = { adult_text: ADULT_TEXT, withdrawal_text: WITHDRAWAL_TEXT };
  assert.equal(en("/api/pay/abc", pay), pay);
  const podari = { text: PODARI_TEXT };
  assert.equal(en("/api/podari", podari), podari);
});

test("izvoz podatkov: natanko to, kar hranimo; prevede se samo napaka", () => {
  const v = { account: { name: "Kemija" }, children: [{ id: "MAT-OS-8", name: "Fizika", conversations: [{ title: "Nov pogovor" }], events: [{ topic: "Ulomki", topicName: "Ulomki" }] }], other: { class_assignments: [{ title: "Ulomki" }] } };
  for (const pot of ["/api/account/export", "/api/admin/reports/export", "/api/kozmetika/prijave/izvoz"]) assert.equal(en(pot, v), v, pot);
  assert.equal(en("/api/account/export", { error: "Pot ne obstaja." }).error, "This address does not exist.");
});

test("strežnik: profil »Kemija« in pogovor »Ulomki« ostaneta tudi z angleško glavo", async () => {
  const store = openDb(":memory:");
  const server = createApp(store, { scheduler: false }).listen(0);
  try {
    const s = store.createStudent("Kemija", { language: "en" });
    store.renameConversation(store.createConversation(s.id).id, "Ulomki");
    store.createConversation(s.id);
    const get = async (url) => (await fetch(`http://127.0.0.1:${server.address().port}${url}`, { headers: { "X-Evklid-Jezik": "en" } })).json();
    assert.equal((await get("/api/students")).find((x) => x.id === s.id).name, "Kemija");
    const naslovi = (await get(`/api/students/${s.id}/conversations`)).map((c) => c.title).sort();
    assert.ok(naslovi.includes("Ulomki"), naslovi.join());
    assert.ok(!naslovi.includes("Nov pogovor"), naslovi.join());
  } finally {
    server.close();
    store.db.close?.();
  }
});
