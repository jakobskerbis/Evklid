// Slovenski datum in ura ne glede na časovni pas strežnika (urnik, napredek, cilj v pozivu inštruktorja; AUDIT-411).
const ZONE = "Europe/Ljubljana";
export const localParts = new Intl.DateTimeFormat("en-GB", { timeZone: ZONE, year: "numeric", month: "2-digit", day: "2-digit", hour: "2-digit", minute: "2-digit", hourCycle: "h23" });
/** Dan v tednu (1 = ponedeljek … 7 = nedelja) za datum LLLL-MM-DD. */
export const weekdayOf = (date) => ((new Date(`${date}T12:00:00Z`).getUTCDay() + 6) % 7) + 1;

/** Zdajšnji (ali podani) trenutek v slovenskem času: { date, time, day }. */
export function nowParts(now = new Date()) {
  const p = Object.fromEntries(localParts.formatToParts(now).map((x) => [x.type, x.value]));
  const date = `${p.year}-${p.month}-${p.day}`;
  return { date, time: `${p.hour}:${p.minute}`, day: weekdayOf(date) };
}
