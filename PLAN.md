# PLAN

Goal: a plain, fast "vanilla" personal portfolio for Arnab Saha that copies the **format** (layout, typography,
colours, link style, header/photo placement, section rhythm) of https://andreas-zeller.info/ with Arnab's own content.
No text, photos or logos from the reference are reused.

Steps (commit + push after each):
1. Repo + PLAN.md + scan-secrets.sh
2. Assets: portrait (resized), CV PDF copy, Noto Sans (OFL) web fonts
3. style.css: Zeller layout (fixed 270px left header, 500px right column, 860px wrapper, responsive breakpoints 960/720/480)
4. index.html: all CV sections + 4 apps, only real facts from the CV (leb_v17) and the funky-portfolio case studies
5. README.md + DECISIONS.md
6. Deploy to Vercel Hobby as project "vanilla-portfolio", linked to the GitHub repo
7. Verify: curl, link check, desktop 1280px + phone 390px screenshots in /workspace/vanilla-portfolio-shots/

Rules: free tiers only; no secrets in git (scan-secrets.sh before every push); no phone number or street address as page text.
