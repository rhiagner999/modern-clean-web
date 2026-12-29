---
name: modern-clean-web
description: Build a website in one of six named modern styles - editorial-dark, atelier-serif, studio-swiss, soft-product, pop-color, retro-pixel - each a fixed set of measured tokens (surface, type, radii, motion) that never mix with another. Asks the user which style before designing, can build the same site in several styles to choose from, and covers landing pages, pricing, directories, docs, status and changelog pages. Use when the user asks for a site, page, hero, portfolio or product page that should look modern, clean, "زي المواقع الجديدة", Framer/Linear/Vercel-class, or names this skill.
---

# Modern clean web

Six styles, measured from the best sites of 2026 - Framer's own site and its template marketplace, Linear, Vercel, Raycast, Resend, Cal.com, probot.io, vetox.io - and one method for building in whichever the user picks. The numbers were read from those sites' own CSS, not guessed from screenshots. Presets: `references/styles.md`. Sources and measured values: `references/sources.md`.

**Ask which style first.** Six presets, one per site, and no values borrowed across them. That is the whole point: `editorial-dark` and `atelier-serif` are both in this skill, and a page that takes the serif from one and the mono from the other is the failure this skill exists to prevent.

## What the styles share

One idea per screen. Type carries the design, not decoration: one huge display line, one accent at most, quiet borders, generous space, and motion you notice only because it feels expensive. What changes between presets is the surface, the families, the scale, the radii and the easing - never the discipline.

Every preset runs in two registers, and mixing them is what makes a page feel off: a marketing register (44-124px display, larger radii, 500-700ms entrances) and a product register (32-56px titles, 4-6px control radii, 90-150ms state changes) for dashboards, docs, directories, pricing and status pages. `references/pages.md` has the numbers for both and the recipe for each page type.

Three tests decide whether a page works in its preset:
1. Squint: the biggest type is the only thing you see, and it says something real.
2. Cover the images: the page still has hierarchy.
3. Cover the colour: exactly one accent remains, on one action.

## Workflow

0. **Ask which style** (`references/styles.md`). Six presets with one line each, in the user's language, before any CSS. If they cannot decide, build the same page in two or three presets as separate files and let them pick on pixels. Never choose silently, and never blend two.
1. **Name the page shape.** Landing, pricing, directory, docs/commands, status, auth, changelog. Each has a fixed anatomy in `references/pages.md`; pick it before you design anything.
2. **Read the brief for one sentence.** Write the single claim the page makes, in the user's own words. If you cannot, ask. Every section either supports that sentence or gets cut.
3. **Load the chosen preset.** Copy `assets/presets/<name>.css` into the project as the tokens file and take every surface, colour, family, size, radius, duration and easing from it. The preset decides dark or light, not a second opinion about it. Files: `references/styles.md`.
4. **Pick the fonts from `references/fonts.md`.** Two families plus one mono, Arabic first in every stack: the preset names a Latin set, and the font file gives the Arabic face that fits it. Check the licence before any font file lands in a project - Google Fonts and Fontshare are free for commercial use, Thmanyah is free but must never be committed or hosted for download, and anything else is commercial until the user shows a licence. Arabic: read `references/arabic.md` before you write a single rule.
5. **Lay out the skeleton** (`references/layout.md`): nav height and section rhythm come from the preset (68px/96-160px is editorial-dark's, not a universal), then hero, proof strip, bento or feature rows, one closing CTA, footer with the wordmark. If the site has more than one page, take the page map from `references/pages.md` so the header and footer link every page that exists.
6. **Write the copy before the visuals.** Label (2-4 words) / headline (2 lines, one idea) / subline (1-2 lines, max 90 characters) / one CTA verb. No "Lorem", no invented numbers.
7. **Add motion last** (`references/motion.md`): one entrance per section, stagger 60-80ms, 150-200ms hovers, everything transform/opacity only, and a `prefers-reduced-motion` block.
8. **Run the unslop pass** (`references/unslop.md`): audit for the visual, copy and Arabic tells, write the five-line direction, and fix what the findings justify. A tell is a default nobody chose, not proof a machine wrote it - fix, never accuse.
9. **Run the clean-code pass** (`references/clean-code.md`): delete, rename, extract, flatten, tokenise. The page you hand over is source, not a screenshot - a stranger has to find the line to change in one search.
10. **Run the security pass** (`references/security.md`): run `assets/security-scan.sh` on the project, throw the payload list at every input and query parameter, check the deployed headers, and write the findings table. Nothing from outside the page becomes markup; nothing secret is in the page.
11. **Run the checklist** (`references/checklist.md`) at 390, 768 and 1280px. Fix, then ship.

## Rules that never bend

- One accent colour, from the chosen preset. It appears on the primary button, one highlighted word, and nowhere else. Where the preset has an accent ramp, point semantic aliases at it (`references/color.md`) so it can be swapped in one place.
- One preset per site, chosen by the user before any CSS, and no value taken from another preset. To change the look, swap the preset file whole - never edit ten values toward a second style (`references/styles.md`).
- Display type gets negative tracking in Latin (-0.02 to -0.045em, as the preset sets it) and zero tracking in Arabic. Arabic also gets line-height 1.15-1.3 where Latin gets 0.95-1.05.
- Body text never below 16px on phones, 15px on desktop marketing pages, 14px in product UI.
- The Arabic family comes first in every font stack, before the Latin one. Two families plus one mono, and the licence is checked before the file is in the project (`references/fonts.md`). Thmanyah (خط ثمانية) is never committed, bundled or hosted for download.
- Borders, not shadows, on dark surfaces: `1px solid rgba(255,255,255,.08)`. A shadow on near-black is invisible dirt. A soft shadow belongs to `soft-product` only.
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

- `references/styles.md` - the six presets, the ask-first question, variant mode, the lock rules and the fonts each one substitutes.
- `references/fonts.md` - the Arabic and Latin short lists with the licence and the source for each, the six preset pairings, Thmanyah's own terms, and the self-hosting recipe.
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
- `assets/presets/` - six token files, one per style: `editorial-dark`, `atelier-serif`, `studio-swiss`, `soft-product`, `pop-color`, `retro-pixel`. Copy one.
- `assets/tokens.css` - a pointer: it explains the six and sends you to `assets/presets/`.
- `assets/starter.html` - a complete one-page site in `editorial-dark` (Arabic RTL). Start from it.
- `assets/security-scan.sh` - the static half of the security pass: run `bash security-scan.sh .` in a project root and fix what it lists.

## Done when

- The page passes the three tests above, in the preset the user chose.
- The preset is named in the reply, and every value on the page traces to that one file.
- It reads correctly at 390px, 768px and 1280px with no horizontal scroll.
- Every fact, price, name and date on it is real and checked.
- Motion respects reduced-motion, and no animation runs on scroll-jacking or blocks reading.
- The source passes the gate in `references/clean-code.md`: tokens only, no dead code, no magic numbers, semantic markup.
- The security pass is done and its findings table is filled in: no HIGH finding open, the payload test ran, the headers are recorded.
- The checklist in `references/checklist.md` is green.
