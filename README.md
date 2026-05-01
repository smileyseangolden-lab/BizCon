# BizCon.com — Landing Page

Single-file static landing page for **bizcon.com**, the parent marketing site for BizCon LLC. Routes visitors to ContractShield (live) and ProposalManager (coming soon).

Built as a self-contained `index.html` (CSS + JS inline, inline-SVG logos) served by nginx in a Docker container — drops cleanly onto your existing Hostinger VPS or any DigitalOcean droplet / App Platform deployment.

---

## Repo contents

| File | Purpose |
|---|---|
| `index.html` | The whole landing page — production-ready |
| `favicon.svg` | BizCon stacked-mark favicon |
| `robots.txt`, `sitemap.xml` | SEO basics |
| `assets/` | ContractShield logo SVGs (kept for future use) |
| `Dockerfile` | nginx:alpine image that bundles + serves the site |
| `nginx.conf` | gzip, security headers, cache rules, `/healthz` endpoint |
| `docker-compose.yml` | One-service compose; exposes container port 80 → host port **8090** |
| `.dockerignore`, `.gitignore` | hygiene |

---

## Local preview

Open `index.html` directly in a browser — no build step.

Or run via Docker:

```bash
docker compose up -d --build
# → http://localhost:8090
```

---

## Production deploy (Hostinger VPS / DigitalOcean droplet)

The site is published on host port **8090**. Front it with nginx / Caddy / Cloudflare for `bizcon.com` → `localhost:8090`.

### One-time setup on the VPS

```bash
ssh root@148.230.82.66
mkdir -p /opt/bizcon-landing
cd /opt/bizcon-landing
git clone https://github.com/<YOUR-ORG>/bizcon-landing.git .
docker compose up -d --build
curl http://localhost:8090/healthz   # → ok
```

### Reverse proxy (host nginx) — add a server block

```nginx
server {
    listen 80;
    server_name bizcon.com www.bizcon.com;

    location / {
        proxy_pass http://localhost:8090;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
```

Then `certbot --nginx -d bizcon.com -d www.bizcon.com` for HTTPS.

### DigitalOcean App Platform alternative

If you'd rather skip the VPS for this static site, App Platform can build straight from the repo:

1. New App → connect this GitHub repo
2. Resource type: **Static Site** (auto-detects `index.html`)
3. Build command: *(none)*  · Output dir: `/`
4. Add custom domain `bizcon.com`

---

## Update flow (your standard CLI sequence)

After pushing changes to the current branch on GitHub:

```bash
ssh root@148.230.82.66
cd /opt/bizcon-landing
git status                        # confirm clean
git branch                        # confirm correct branch
git log --oneline -5              # confirm latest commits
git pull
docker compose down
docker compose up -d --build
docker compose logs -f --tail=50  # ctrl-c to exit
curl -I http://localhost:8090     # → 200 OK
```

---

## TBD / placeholder items inside `index.html`

These are flagged visibly in the page with a `TBD` chip:

- Contact email — currently `hello@bizcon.com`
- BizCon LLC mailing address (footer)
- Privacy & Terms URLs (currently `#`)
- Open Graph share image at `/og-share.png`

Search the file for `TBD` or `placeholder` to find each one.

---

## Tech notes

- Single HTML file; no build, no framework, no JS dependencies
- Google Fonts: Inter + Space Grotesk
- Logos (BizCon parent + ProposalManager) drawn as inline SVG `<symbol>`s and re-used via `<use href="#…">`
- ContractShield logo matches the design-system shield mark exactly
- Respects `prefers-reduced-motion`
- Lighthouse target: 95+ across the board
