# Level 1 CTF prep kit

One-page study kit for the HCLTech AMPlified Season 2 Level 1 CTF: web exploitation and network forensics.

- Study path from zero to first flags
- Web exploitation cheat sheet (SQLi, XSS, IDOR, command injection, LFI, upload/SSRF/JWT)
- Network forensics notes (PCAP, DNS/TCP/TLS, Wireshark)
- Both training decks: slide viewer + `.pptx` downloads in `decks/`
- OverTheWire Natas practice map and walkthrough videos

Static site, no build step. Open `index.html` or deploy the repo root to Cloudflare Pages.

Practise only on in-scope, authorised targets. Share techniques, never flags.

## Visitor log

`functions/_middleware.js` records page loads (time, IP, approximate location, network, page, referrer, browser) to a D1 database bound as `DB`, and deletes entries older than 30 days. Slides and decks are not logged (`_routes.json`). It does nothing until the binding exists.

Setup: create a D1 database, run `schema.sql` in it, then bind it to the Pages project as `DB` (Settings → Bindings) and redeploy.

Recent visits:

```sql
SELECT ts, ip, country, city, as_org, path, ua FROM visits ORDER BY ts DESC LIMIT 50;
```
