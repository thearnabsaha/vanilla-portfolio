# DECISIONS

## Plain HTML + CSS, no framework
The reference is a single static page with one stylesheet. A framework (Next.js, Astro, Jekyll) would add a build step and weight for no benefit.
- Alternatives: Jekyll (what the reference uses; needs Ruby, and Vercel does not build it natively), Astro/Next.js (more tooling than one page needs), a template engine (nothing is repeated enough to need one).
- Trade-off: content edits are done by hand in `index.html`. Acceptable for one page.

## Copy Zeller's CSS approach, not his files
Same structure: `.wrapper` 860px, fixed 270px header, 500px section, responsive breakpoints 960/720/480, Noto Sans 14px/1.5, grey body text #727272, blue links #267CB9. The stylesheet is rewritten and trimmed (no code highlighting, no download buttons).
- Added: a rule that un-fixes the header on short desktop screens (<820px high) so contact links are never cut off.
- Dropped: Fork Awesome icon font (large) and the iOS scale-fix script. Icons are six inline SVG symbols instead (brand paths from Simple Icons, CC0).
- Noto Sans is bundled as four small woff2 files (SIL OFL) with `font-display: swap` and a system-font fallback.

## Vercel Hobby for hosting
Free tier, deploys on every push to GitHub, global CDN, same host as the funky portfolio. Alternatives: GitHub Pages (also free, but the funky portfolio and Arnab's apps already live on Vercel), Cloudflare Pages (extra account).

## Content rules
- Only facts from the CV and the funky-portfolio case studies. Nothing invented.
- No phone number or street address as text on the page. The CV PDF the user asked to link does contain them (see report).
- Date of birth from the CV is left off the web page on purpose.
- Research repos (sandboxed-coding-agent, german-rag-lab, mcp-security-testbed) are private, so no code links for them. Only public repos (lifeos, lift-receipt) are linked.
- Certification names are written in full with their codes, links point to Credly / Microsoft Learn.
