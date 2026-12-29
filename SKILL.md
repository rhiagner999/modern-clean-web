---
name: modern-clean-web
description: Build any website in the current "modern clean" look - near-black or pure-white surface, huge tight-set type, one accent colour, mono labels, media inside the headline, bento grids, calm 200-700ms motion, in either the marketing register or the product register. Covers landing pages, pricing, directories, docs, status and changelog pages. Use when the user asks for a site, page, hero, portfolio or product page that should look modern, clean, "زي المواقع الجديدة", Framer/Linear/Vercel-class, or names this skill.
---

# Modern clean web

A working method for the look that Framer, Linear, Vercel, Raycast, Resend, Cal.com and the best Framer-template portfolios share in 2026. The numbers in this skill were measured from those live sites' own CSS, not guessed from screenshots. Sources and measured values: `references/sources.md`.

## What the look actually is

One idea per screen. Type carries the design, not decoration: a display line at 48-124px with tight tracking sits on a near-black surface, a mono label above it says what this is, and one accent colour marks the one thing you should touch. Everything else is quiet: one border weight, two or three radii, generous space, and motion you notice only because it feels expensive.

The same look runs in two registers, and mixing them is what makes a page feel off: a marketing register (44-124px display, 16-24px radii, 500-700ms entrances) and a product register (32-56px titles, 4-6px control radii, 90-150ms state changes) for dashboards, docs, directories, pricing and status pages. `references/pages.md` has the numbers for both and the recipe for each page type.

Three tests decide whether a page is in the look:
1. Squint: the biggest type is the only thing you see, and it says something real.
2. Cover the images: the page still has hierarchy.
3. Cover the colour: exactly one accent remains, on one action.

## Workflow

1. **Name the page shape.** Landing, pricing, directory, docs/commands, status, auth, changelog. Each has a fixed anatomy in `references/pages.md`; pick it before you design anything.
2. **Read the brief for one sentence.** Write the single claim the page makes, in the user's own words. If you cannot, ask. Every section either supports that sentence or gets cut.
3. **Pick the surface.** Dark (`#0B0B0C`-`#111214`) for products, tools, portfolios, anything with screenshots or glow. Light (`#FFFFFF`/`#FAFAFA`) for editorial, services, docs, B2B. Never mid-grey. Tokens in `assets/tokens.css`.
4. **Pick the type pairing** (`references/type.md`): one grotesque for everything, optionally one serif for a single line, one mono for labels and metadata. Arabic: one Arabic family that carries Latin too, and read `references/arabic.md` before you write a single rule.
5. **Lay out the skeleton** (`references/layout.md`): nav 68px (56px in the product register), hero, proof strip, bento or feature rows, one closing CTA, footer with the wordmark. Section rhythm 96-160px desktop, 56-72px phone. If the site has more than one page, take the page map from `references/pages.md` so the header and footer link every page that exists.
6. **Write the copy before the visuals.** Label (2-4 words) / headline (2 lines, one idea) / subline (1-2 lines, max 90 characters) / one CTA verb. No "Lorem", no invented numbers.
7. **Add motion last** (`references/motion.md`): one entrance per section, stagger 60-80ms, 150-200ms hovers, everything transform/opacity only, and a `prefers-reduced-motion` block.
8. **Run the unslop pass** (`references/unslop.md`): audit for the visual, copy and Arabic tells, write the five-line direction, and fix what the findings justify. A tell is a default nobody chose, not proof a machine wrote it - fix, never accuse.
9. **Run the clean-code pass** (`references/clean-code.md`): delete, rename, extract, flatten, tokenise. The page you hand over is source, not a screenshot - a stranger has to find the line to change in one search.
10. **Run the security pass** (`references/security.md`): run `assets/security-scan.sh` on the project, throw the payload list at every input and query parameter, check the deployed headers, and write the findings table. Nothing from outside the page becomes markup; nothing secret is in the page.
11. **Run the checklist** (`references/checklist.md`) at 390, 768 and 1280px. Fix, then ship.

## Rules that never bend

- One accent colour. It appears on the primary button, one highlighted word, and nowhere else. In tokens, build a neutral ramp plus a brand ramp and point semantic aliases at them (`references/color.md`), so the accent can be swapped in one place.
- Display type gets negative tracking in Latin (-0.02 to -0.045em) and zero tracking in Arabic. Arabic also gets line-height 1.15-1.3 where Latin gets 0.95-1.05.
- Body text never below 16px on phones, 15px on desktop marketing pages, 14px in product UI.
- Borders, not shadows, on dark surfaces: `1px solid rgba(255,255,255,.08)`. A shadow on near-black is invisible dirt.
- Two radii maximum in a section: pill for controls, 16-24px for panels.
- No more than two font weights per family, plus the mono.
- Every image is the real product, a real screenshot, or a real object. No stock people, no 3D blobs, no emoji as icons.
- Nothing on the page is a default nobody chose. Before shipping, every choice must trace to the subject (`references/unslop.md`).
- Raw values live in `tokens.css` and nowhere else: no hex, px or ms in a component file, no magic number, no `!important` outside one documented utility.
- Markup is semantic before it is styled: one `h1`, landmarks, a real `<button>` or `<a>` behind every control, a `<label for>` on every input, `alt` that says what the image means.
- Nothing dead ships: no commented-out markup, no unused CSS, no `console.log`, no second way to do the same thing in the same file.
- Nothing from outside the page ever becomes markup: URL parameters, storage and third-party data go in with `textContent`, never `innerHTML`, and never into `href`/`src` without a scheme allowlist.
- No secret in the page or the repo. An external script or stylesheet is pinned to an exact version with `integrity`, and fonts are self-hosted.
- The security pass ends with a findings table. Never claim a page is "secure" or has "zero vulnerabilities" - state what was tested, what was fixed, and what the host makes impossible.
- Contrast: body 4.5:1 minimum, display 3:1 minimum. Check the accent against its surface before using it for text.
- One CTA per screen, repeated word-for-word. Two different CTAs on a hero is a decision the reader should not have to make.

## Files

- `references/type.md` - scale, weights, tracking, line-height, pairings, inline media in a headline.
- `references/color.md` - dark and light palettes, accent choice, borders, gradients that do not look cheap.
- `references/layout.md` - grid, section rhythm, hero/bento/feature/footer recipes, responsive rules.
- `references/pages.md` - the two registers and the anatomy of pricing, directory, docs, status, auth and changelog pages.
- `references/motion.md` - measured easings and durations, reveal and stagger code, reduced motion.
- `references/arabic.md` - the Arabic/RTL adaptations. Read this for any Arabic site.
- `references/unslop.md` - the anti-default pass: visual, copy and Arabic tells with exact fixes, the direction step, the anti-default gate, the hero rules, the render pass.
- `references/clean-code.md` - the source-quality pass: names, file structure, semantic HTML, CSS and JS rules, duplication, comments, the refactor order, the gate and the self-audit.
- `references/security.md` - the security pass: what applies to a static site against OWASP Top 10:2025, the DOM XSS rules, the payload test, supply chain, the headers a host can and cannot set, the findings table.
- `references/checklist.md` - the pre-ship checklist.
- `references/sources.md` - the measured corpus: site, fonts, colours, radii, easings, durations, including probot.io for the product register.
- `assets/tokens.css` - copy-paste tokens and primitives.
- `assets/starter.html` - a complete one-page site in the look (Arabic RTL, dark). Start from it.
- `assets/security-scan.sh` - the static half of the security pass: run `bash security-scan.sh .` in a project root and fix what it lists.

## Done when

- The page passes the three tests above.
- It reads correctly at 390px, 768px and 1280px with no horizontal scroll.
- Every fact, price, name and date on it is real and checked.
- Motion respects reduced-motion, and no animation runs on scroll-jacking or blocks reading.
- The source passes the gate in `references/clean-code.md`: tokens only, no dead code, no magic numbers, semantic markup.
- The security pass is done and its findings table is filled in: no HIGH finding open, the payload test ran, the headers are recorded.
- The checklist in `references/checklist.md` is green.
