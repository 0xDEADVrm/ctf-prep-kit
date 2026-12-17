// Visitor log for page loads (not slides or decks).
// Stores: time, IP, approximate location, network, page, referrer, browser.
// Entries older than RETENTION_DAYS are deleted automatically.
// Inert until a D1 database is bound to this Pages project as DB.

const RETENTION_DAYS = 30;

async function logVisit(db, req) {
  const cf = req.cf || {};
  const h = req.headers;
  const url = new URL(req.url);
  await db
    .prepare(
      "INSERT INTO visits (ts, ip, country, city, asn, as_org, host, path, referer, ua) VALUES (?,?,?,?,?,?,?,?,?,?)"
    )
    .bind(
      new Date().toISOString(),
      h.get("CF-Connecting-IP") || "",
      cf.country || "",
      cf.city || "",
      cf.asn ?? null,
      (cf.asOrganization || "").slice(0, 120),
      url.hostname,
      url.pathname.slice(0, 200),
      (h.get("Referer") || "").slice(0, 300),
      (h.get("User-Agent") || "").slice(0, 300)
    )
    .run();
  if (Math.random() < 0.05) {
    await db
      .prepare("DELETE FROM visits WHERE ts < ?")
      .bind(new Date(Date.now() - RETENTION_DAYS * 864e5).toISOString())
      .run();
  }
}

export async function onRequest(ctx) {
  const res = await ctx.next();
  const req = ctx.request;
  const isPage =
    req.method === "GET" && (req.headers.get("Accept") || "").includes("text/html");
  if (ctx.env.DB && isPage) {
    ctx.waitUntil(logVisit(ctx.env.DB, req).catch(() => {}));
  }
  return res;
}
