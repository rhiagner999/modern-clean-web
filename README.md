# modern-clean-web

Six named styles for building websites, each a fixed set of measured tokens that never mix: **editorial-dark**, **atelier-serif**, **studio-swiss**, **soft-product**, **pop-color**, **retro-pixel**. The skill asks which one the user wants before it designs anything, and can build the same site in several of them so the choice is made on pixels.

The numbers are measured from live sites' own CSS, not guessed from screenshots: Framer and its template marketplace (aldena, mirelle, forma, serinmedia, sarofinance, oberon, feminist, swell-soda, retro-pc, quadro), Vercel, Linear, Raycast, Resend, Cal.com, Sam Dukes, probot.io and vetox.io. `references/sources.md` records what was read and when.

Two passes sit on top of the visual method: an unslop pass that removes the defaults nobody chose, and a clean-code pass that makes the source changeable. A third tests it: a security pass that runs a scan, a payload test and a header check, and ends with a findings table instead of a promise.

A page is done when it looks chosen, reads clean and has no open HIGH finding.

## What is inside

| Path | What it is |
| --- | --- |
| `SKILL.md` | The method: ask which style, then the eleven steps, the non-negotiables, the done test |
| `references/styles.md` | The six presets, the ask-first question, variant mode, the lock rules, the font substitutions |
| `references/fonts.md` | The Arabic and Latin short lists with licences and sources, the six preset pairings, Thmanyah's terms, the self-hosting recipe |
| `references/type.md` | Scale, weights, tracking, line-height, font pairings, media inside a headline |
| `references/color.md` | Dark and light palettes, accent choice, borders over shadows, contrast |
| `references/layout.md` | Grid, section rhythm, hero, bento, feature rows, footer, responsive rules |
| `references/motion.md` | Measured easings and durations, reveal and stagger code, reduced motion |
| `references/arabic.md` | The Arabic/RTL adaptations: no tracking, no caps, taller lines, font choices, bidi |
| `references/pages.md` | The two registers and the anatomy of pricing, directory, docs, status, auth, changelog |
| `references/unslop.md` | The anti-default pass: visual, copy and Arabic tells with fixes, the direction step, the hero rules, the render pass |
| `references/clean-code.md` | The source pass: names, file structure, semantic HTML, CSS and JS rules, duplication, the refactor order, the gate, the self-audit |
| `references/security.md` | The security pass: OWASP Top 10:2025 mapped to a static site, DOM XSS rules, the payload test, supply chain, headers, the findings table |
| `references/checklist.md` | The pre-ship checklist |
| `assets/presets/*.css` | Six token files, one per style - copy one, never mix two |
| `assets/tokens.css` | A pointer to the six presets |
| `assets/starter.html` | A complete Arabic RTL one-page site built with the skill, including a pricing section |
| `assets/security-scan.sh` | The static half of the security pass: `bash security-scan.sh .` in a project root |

## Use it

Point an agent at `SKILL.md` and ask for the page: "build a landing page / pricing page / docs page in this style". It will ask which of the six you want first. Or open a preset in `assets/presets/`, copy it into your project, and open `assets/starter.html` (editorial-dark) to see one built out.

Arabic is a first-class case here: the tracking, line-height, weight and bidi rules in `references/arabic.md` are what stop a copied Latin layout from breaking in Arabic, and `references/fonts.md` gives the Arabic face for each preset - including خط ثمانية, with the licence terms that decide how it may be used.

## Licence

Free to use and change.
