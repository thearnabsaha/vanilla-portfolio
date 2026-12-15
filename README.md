# vanilla-portfolio

Personal portfolio of Arnab Saha. Plain HTML + CSS, no framework, no build step, no JavaScript.

- Layout, typography and colours follow https://andreas-zeller.info/ (fixed 270px left column with name, photo, intro and contact links; 500px content column; same breakpoints at 960 / 720 / 480px). No text, photos or logos from that site are used.
- Content comes from Arnab's CV (`leb_v17`) and from the four app case studies in github.com/thearnabsaha/funky-portfolio.
- Files: `index.html`, `style.css`, `assets/` (photo, CV PDF), `fonts/` (Noto Sans, SIL OFL).
- Preview: `python3 -m http.server` and open http://localhost:8000.
- Deploy: Vercel Hobby, project `vanilla-portfolio`, linked to this repo (every push to `main` deploys).
- Before every push run `./scan-secrets.sh`.
