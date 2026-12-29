# modern-clean-web

A working skill for building websites in the current "modern clean" look: near-black or pure-white surface, huge tight-set type, one accent colour, mono labels, media inside the headline, bento grids, calm motion - in either the marketing register or the product register (dashboards, docs, pricing, directories, status pages).

The numbers are measured from live sites' own CSS, not guessed from screenshots: Framer, Vercel, Linear, Raycast, Resend, Cal.com, Sam Dukes, probot.io and vetox.io. `references/sources.md` records what was read and when.

Two passes sit on top of the visual method: an unslop pass that removes the defaults nobody chose, and a clean-code pass that makes the source changeable. A third tests it: a security pass that runs a scan, a payload test and a header check, and ends with a findings table instead of a promise.

A page is done when it looks chosen, reads clean and has no open HIGH finding.

## What is inside

| Path | What it is |
| --- | --- |
| `SKILL.md` | The method: the eleven steps, the non-negotiables, the done test |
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
| `assets/tokens.css` | Tokens and primitives to copy into a project |
| `assets/starter.html` | A complete Arabic RTL one-page site built with the skill, including a pricing section |
| `assets/security-scan.sh` | The static half of the security pass: `bash security-scan.sh .` in a project root |

## Use it

Point an agent at `SKILL.md` and ask for the page: "build a landing page / pricing page / docs page in this style". Or open `assets/starter.html`, replace the copy, and keep the tokens.

Arabic is a first-class case here: the tracking, line-height, weight and bidi rules in `references/arabic.md` are what stop a copied Latin layout from breaking in Arabic.

## Licence

Free to use and change.
