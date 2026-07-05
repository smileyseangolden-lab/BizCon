# BizCon.com — Landing Page

Single-file static landing page for **bizcon.com**, the parent marketing site for BizCon LLC. Routes visitors to ContractShield (live) and ProposalManager (coming soon).

Built as a self-contained `index.html` (CSS + JS inline, inline-SVG logos). Deployed as a **Static Site component on DigitalOcean App Platform** — same project as ContractShield, no extra app server cost.

---

## Repo contents

| File | Purpose |
|---|---|
| `index.html` | The whole landing page — production-ready |
| `favicon.svg` | BizCon stacked-mark favicon |
| `og-share.png` | Open Graph / social share image (1200×630) |
| `robots.txt`, `sitemap.xml` | SEO basics |
| `assets/` | ContractShield logo SVGs (kept for future use) |
| `Dockerfile`, `nginx.conf`, `docker-compose.yml` | Optional — for local Docker preview only. App Platform does **not** use these for the static site deploy. |
| `.dockerignore`, `.gitignore` | hygiene |

---

## Local preview

Open `index.html` directly in a browser — no build step.

Or run via Docker if you want the production nginx headers/caching locally:

```bash
docker compose up -d --build
# → http://localhost:8090
```

---

## Production deploy — DigitalOcean App Platform (Static Site)

The site lives in the same DO project as ContractShield (`contract-app` / project `first-project`). App Platform includes **3 free Static Site components per account**, so adding `bizcon.com` is $0.

### One-time setup

1. **DO Control Panel → Apps → `contract-app` → Create / Components → Create Component → Static Site**
   *(Or create a brand new App named `bizcon-landing` if you'd rather keep it isolated. Either works; same cost.)*
2. **Source:** connect this GitHub repo, branch `main` (or whichever you promote to prod).
3. **Build settings:**
   - Build command: *(leave empty)*
   - Output directory: `/`
   - Index document: `index.html`
   - Error document: `index.html`
4. **HTTP routes:** `/` (default).
5. **Custom domains:** add both
   - `bizcon.com`
   - `www.bizcon.com` (set as alias / redirect to apex per your preference)
6. **DNS:** App Platform will give you a target hostname / `ALIAS` record. In your DO DNS panel for `bizcon.com`:
   - `@` → `ALIAS`/`A` to the App Platform endpoint shown in the domain wizard
   - `www` → `CNAME` to the same endpoint
7. App Platform provisions a Let's Encrypt cert automatically once DNS resolves.

### Verify

```bash
curl -I https://bizcon.com           # → 200 OK
curl -I https://www.bizcon.com       # → 200 OK (or 301 to apex, depending on your choice)
```

---

## Update flow

App Platform auto-deploys on push to the connected branch:

```bash
git add -A
git commit -m "…"
git push origin <branch>
```

Watch the build/deploy in **Apps → component → Activity**. Rollback is one click from the same page.

---

## Remaining placeholder items

No visible TBDs remain on the page, but a few things still need real backing:

- `hello@bizcon.com` must become a real inbox — it receives both Contact mail and ProposalManager waitlist signups (mailto links)
- The ProposalManager waitlist is a `mailto:` link for now; swap for a real form service (e.g. Formspark, Tally, Mailchimp) when ready
- Privacy & Terms pages don't exist yet — links were removed from the footer; re-add them once the pages are written

---

## Tech notes

- Single HTML file; no build, no framework, no JS dependencies
- Google Fonts: Inter + Space Grotesk
- Logos (BizCon parent + ProposalManager) drawn as inline SVG `<symbol>`s and re-used via `<use href="#…">`
- ContractShield logo matches the design-system shield mark exactly
- Respects `prefers-reduced-motion`
- Lighthouse target: 95+ across the board
