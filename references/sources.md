# Where these numbers come from

Measured on 29 Dec 2026 by fetching each site's own HTML and CSS and reading the declarations, not by eye. Values are what the sites ship, not preferences.

## The three reference screenshots

| Screenshot | Site | What it shows |
| --- | --- | --- |
| "Hi. I'm Dukes. I design interfaces that help products grow." | `https://dukes.design/` (Sam Dukes, built in Framer) | near-black page `#0B0D12`, Inter + Instrument Sans + Geist Mono, hero at 124px with `letter-spacing: -0.065em` and `line-height: .9`, orange dot accent `#F5931B`/`#F5501C`, radius 20/28, one pill CTA, mono scroll hint |
| "Build Your Identity / Connect Your World" | Framer-template class of site (Glue avatars) | star mark, pill nav with a lifted active pill, mono "Early Access" label, two-line headline mixing a grotesque with one italic serif line, tilted colourful cards, floating cursor labels, one pill CTA inside the card stack |
| Uncle Rudy, "The tasks app that roasts you into getting things done" | `https://www.unclerudy.app/` | pure black, phone mockup as the hero object, sticker/badge clutter used deliberately, repeated character, a 9-cell bento of feature shots, giant clipped wordmark in the footer, one repeated App Store button |

## Measured corpus

| Site | Families in use | Largest type | Radii | Easing | Durations | Surface |
| --- | --- | --- | --- | --- | --- | --- |
| `https://www.framer.com/` | Inter Tight, EB Garamond, Lato, JetBrains Mono, Geist | 54px | 8, 15, 20px | `cubic-bezier(.44,0,.56,1)` | - | `#1F1F1F`, `#242424`, `#000` |
| `https://vercel.com/` | Geist, Geist Mono | 48px | 6, 12px, pill | `.32,.72,0,1` / `.16,1,.3,1` / `.4,0,.2,1` | .1s .15s .2s .3s .5s 1s | `#000`, `#FAFAFA` |
| `https://linear.app/` | system + mono | - | 6px | - | - | near-black |
| `https://raycast.com/` | Inter, Geist Mono | 20px (UI-led) | 4, 6, 8, 10, 12px, pill | `.23,1,.32,1` / `.4,0,.22,.96` | .15s .18s .4s | `#111214`, `#FFF` |
| `https://resend.com/` | ABC Favorit, Domaine (serif), Commit Mono | 6rem | 12, 20, 32px, pill | `.4,0,.2,1` / `.22,1,.36,1` / `.36,.66,.6,1` | .15s .2s .3s .36s .5s | `#000`, `#121212`, `#FFF` |
| `https://cal.com/` | display + sans + mono | 44px | 8, 12, 20, 24px | `.22,1,.36,1` / `.2,.8,.2,1` | .1s .15s .2s .3s .5s | `#000`, `#242424`, `#FFF` |
| `https://probot.io/` | Inter + Roboto | 40px page title (24px nav wordmark) | 4, 5, 6px controls, 12px cards, 24px pricing cards | `ease-out` | .086s, .15s, .3s | `#12131A`, `#171821`, `#0F1016`, `#262736` |

What the corpus agrees on, and what this skill encodes: two easings cover almost everything (`.22,1,.36,1` out and `.4,0,.2,1` standard), UI motion lives at 150-300ms and entrances at 500-700ms, radii cluster at 6-12px for controls and 16-32px for panels with pills for buttons, marketing type reaches 44-124px while product UI stays at 11-14px, and every dark page sits at `#000`-`#111214` with 8-16% white borders.

## probot.io, page by page (29 Dec 2026)

Read through the cloud browser because the site blocks plain requests. Pages: `/` (hero + platform directory teaser + footer), `/bot` (feature list for the bot), `/premium` (pricing), `/servers` (public directory), `/commands` (reference list), `/status` (service health), `/discord` (redirect to the app), `/auth` (Discord sign-in), plus `docs.probot.io`.

Its design tokens, read from the live CSS custom properties:

| Token | Value |
| --- | --- |
| `--brand-background` | `#12131A` |
| `--brand-surface` | `#171821` |
| `--brand-surface-hover` | `#212330` |
| `--brand-surface-active` | `#36394E` |
| `--brand-primary` | `#605CEB` |
| `--brand-highlight` | `#819AFF` |
| `--brand-focus-ring` | `rgba(125,122,247,.25)` |
| `--fixed-navbar-height` | `61px` |

Type: body Inter 16px; nav wordmark 24px/600 with 3px tracking; page title 40px/60px 600; section title 32px/36px 600; footer label 12.5px/300. Radii: 4-6px on controls and rows, 12px on cards, 24px on pricing cards, 999px on chips. Motion: `.086s ease-out` for control state, `.15s` and `.3s` for colour and background. Shadows: `inset 0 1px 0 rgba(72,75,81,.15)` on lit panels, `0 8px 16px rgba(10,10,10,.1)` on raised ones.

What it teaches that the marketing sites do not: a product register (smaller titles, 4-6px radii, 90-150ms state changes) that still belongs to the same family as a huge-type landing page; a pricing page anatomy (segmented product switcher, billing toggle with a "Better deal" chip, 24px cards with the price as display type and the real billed total underneath); a directory anatomy (one filter row of search + two selects + a toggle, a chip row, a three-up card grid with exactly one highlighted result); and a status page that states its own refresh interval and shows 100 small squares instead of a table. All of it is in `pages.md`.

## vetox.io, page by page (29 Dec 2026)

A Next.js product site for a Discord bot. Pages read: `/` (home), `/features`, `/commands`, `/blog`, `/about`, `/contact`, `/affiliates`, `/policy`, plus the `/dashboard` and `/auth/login` routes behind sign-in.

Its token system, read from the site's own CSS:

| Group | Values |
| --- | --- |
| Neutral ramp | `#0d0d0e`, `#111113`, `#28282a`, `#424245`, `#58585c`, `#6e6f73`, `#848589`, `#9a9ba0`, `#c6c7ce` |
| Brand ramp | `#174a91`, `#1168e4`, `#2386f8`, `#2f9fff`, `#56beff`, `#8cd6ff`, `#afe1ff`, `#c5e8ff` |
| Semantic aliases | `--color-canvas`, `--color-fg`, `--color-control`, `--color-brand`, `--color-brand-strong`, `--color-danger`, `--color-danger-surface` |
| Radii | 2, 4, 6, 8, 12px, inputs 10px, avatars 18px |
| Type scale | 12, 14, **15 (base)**, 18, 20, 24, 30, 36, 48, 60, 72 |
| Layout | header 56px, sidebar 302px, spacing unit 4px |
| Techniques | surfaces built with `color-mix(in oklab, ...)` and a lift variable, so hover and raised states derive from one number |

What it teaches that neither the marketing sites nor probot.io did:

1. **A token architecture** - neutral ramp, brand ramp, semantic aliases - so one `--color-brand` swap restyles the site. `color.md` now carries the block.
2. **A 15px base with a 12-72 scale** and small radii (2-12px): the most common real product scale, and different from the 16px/24px marketing defaults.
3. **The hero patterns**: a rolling member count above the H1, a status pill beside it, a two-clause headline ("Your server never sleeps. Neither does Vetox."), two CTAs, and the actual dashboard as the hero image at 2880x1800 with `fetchpriority="high"` and a full `srcset`.
4. **Three-beat section headlines**: "Every job. One bot. All on the free plan." Each clause ends on a benefit, not a feature name.
5. **A complete site map**: home, features index, commands, blog hub, about, contact, affiliates, policy - and what each page owes the reader. `pages.md` now carries the map, the about page, the blog hub, the contact page and the legal page.

## Fonts

Every family recommended in `type.md` was checked against the Google Fonts CSS API on 29 Dec 2026 and returned 200: IBM Plex Sans Arabic, Rubik, Cairo, Almarai, Noto Kufi Arabic, Readex Pro, Tajawal, Alexandria, Baloo Bhaijaan 2, Inter, Inter Tight, Geist, Geist Mono, Instrument Sans, Instrument Serif, JetBrains Mono, Space Grotesk, Manrope, Plus Jakarta Sans, Sora, Outfit, DM Sans, Bricolage Grotesque, EB Garamond. General Sans and Satoshi are not on Google Fonts (they return 400) - they are free from Fontshare.

## Galleries worth pulling references from

`https://godly.website/` (redirects, alive), `https://minimal.gallery/` (opened), `https://www.onepagelove.com/`, `https://www.awwwards.com/`. Framer's own showcase and template market is the fastest place to see this look applied to real products, which is why the second reference screenshot comes from that class.

## The Framer template study (30 Dec 2026)

Twelve Framer marketplace templates were fetched and their own HTML/CSS read to extract fonts, sizes, tracking, line-height, radii and surface colours - `framer.com/marketplace/templates/<slug>` for the page, then each template's live site on its `framer.website` / `framer.media` / `framer.app` domain:

| Template | Live site | Measured |
| --- | --- | --- |
| aldena | `aldena.framer.media` | Baskervville + Geist, white, display 200px, -0.04em, lh 0.98, radii 0/10/40/100 |
| mirelle | `mirelle.framer.media` | Baskervville + BDO Grotesk, white, circles, -0.03em |
| ann-atelier | `fabulous-mortgage-236937.framer.app` | Inter only, 16px base - a thin marketing shell, useful as the "too little" control |
| forma-design-studio | `forma-design-studio.framer.website` | Neue Montreal + Libre Caslon Condensed, #F3F4F6 / #111111, display 220px, -0.01em, lh 1.05, radii 8-10 |
| serinmedia | `serinmedia.framer.website` | Work Sans, radius 16, display -0.05em |
| sarofinance | `sarofinance.framer.website` | Switzer + Geist Mono, #F1F1F1, display 88px, -0.03em, radii 4/8/24/28/100 |
| oberon | `oberon.framer.website` | Inter + Geist Mono, white, display 75px, no radius |
| feminist | `feminist.framer.website` | Mona Sans + Recoleta Medium, #FFA5C8 / #FEA268 / #B973FF, display 96px, lh 0.9, radii 20/24/46/100/257 |
| swell-soda | `swell-soda.framer.website` | Bagel Fat One + Manrope, #140307, display 302px, radii 10/18/28/99, labels +0.14em |
| retro-pc | `retro-pc.framer.website` | Jersey 10 + Chivo Mono, #010306 + #5DFF9B, radii 2/8/12, display 190px |
| quadro | `quadro-template.framer.website` | Figtree + Aspekta, black + #0080ff / #ff595c, display 600px, radii 8/200/999 |
| asher-vale | `ashervale.framer.website` | Manrope + Host Grotesk, white, display 140px, radius 10 |

What the twelve agree on, and what `references/styles.md` encodes: the templates that look best are not the ones with the most colours - they are the ones with one enormous display line, one family carrying it, and a radius language that stays inside a narrow band. Four of the twelve use a custom or licensed face (Neue Montreal, Switzer, Mona Sans, Aspekta), which is why every preset names a free substitute; all substitutes were checked against the Google Fonts CSS API.

What this study changed: the skill no longer has one look. Six presets came out of it (`editorial-dark`, `atelier-serif`, `studio-swiss`, `soft-product`, `pop-color`, `retro-pixel`), each with its own tokens file and a "never" list, plus the ask-first step and variant mode that stop two styles bleeding into one page.

## The font catalogue (30 Dec 2026)

`references/fonts.md` is a licence-first catalogue of 26 Arabic families, 35 Latin families and a Fontshare block. Every entry was checked at its own source that day:

- `https://fonts.google.com/metadata/fonts` - the family list (1,961 families); every name in the catalogue exists there.
- `https://github.com/google/fonts` - each family's `ofl/`, `apache/` or `ufl/` directory, checked one by one. All 68 Google families in the catalogue resolved to `ofl/`, i.e. SIL Open Font License 1.1.
- `https://fonts.google.com/faq` - Google's own statement that its fonts are open source, usable commercially, with OFL the most common licence.
- `https://www.fontshare.com/licenses/itf-ffl` - ITF Free Font License v2.0 (17 Aug 2026): free for personal and commercial use, proprietary freeware, no redistribution of the font files.
- `https://font.thmanyah.com/` and `https://ask.thmanyah.com/خط-ثمانية-للجميع` - خط ثمانية and its terms, updated 21 Oct 2026: use on personal and commercial projects including websites and apps; no modification, renaming, republishing, **redistribution, upload or hosting for download**.

Two findings worth recording, because the common claims are wrong:

1. **Thmanyah is not OFL.** Several third-party mirrors and NPM packages ship an OFL `LICENSE` next to the font. The publisher's own page says otherwise and is narrower, so `fonts.md` treats Thmanyah as its own licence and forbids committing or hosting the files.
2. **Fontshare is not OFL either,** for its closed-source half. It is free for commercial use, but the files are ITF's property and cannot be redistributed as a font.

## The unslop material

`references/unslop.md` merges the published anti-slop skills with this skill's own type, colour and Arabic rules. Read on 29 Dec 2026:

- `https://github.com/Larry-Yu-Lab/unslop` - the UI skill and its `design-tells.md` catalog (the palette, dark-mode, glass, hero, card, icon and copy tells table).
- `https://github.com/SalvatoreCampagnese/unslop-skill` - the two-mode skill (UI and prose), its "a tell is evidence of a default nobody chose" framing, the five-line direction step, the anti-default gate, the hero rules and the render-audit habits.
- `https://github.com/cursor/plugins/blob/main/pstack/skills/unslop/SKILL.md` - the numbered prose rules (trailing `-ing`, forced triples, synonym cycling, em dashes, hedge stacking).
- Also listed in search results and not opened in full: `nattergabriel/unslop`, `CS15801/anti-ai-slop`, `Pacheche/unslop-anything`, `RemiPelloux/unslop` (its exact-value bans are summarised in the search excerpts).

The Arabic tells, the direction questions for Arabic products and the merge into one pass are this skill's own.

## The clean-code material

`references/clean-code.md` folds the published clean-code skills into this skill's own case: a static site with tokens, semantic HTML and plain JS. Read on 29 Dec 2026:

- `https://github.com/bcastelino/agent-skills-kit/blob/main/skills/clean-code/SKILL.md` - the book's chapters as checkable rules: intention-revealing names, do one thing, arguments, comments as failure, the newspaper metaphor, Law of Demeter.
- `https://github.com/florianbuetow/claude-code/blob/main/plugins/clean-code/skills/clean-code/SKILL.md` - the nine-dimension audit (naming, functions, comments, formatting, objects-data, error handling, boundaries, unit tests, concurrency) and the explicit "this reports, it does not rewrite" stance.
- `https://github.com/dxta/claude-code-skills/blob/main/core/clean-code/SKILL.md` - the operating stance this file adopts: preserve behaviour first, project conventions over generic rules, touch only what you touched, Boy Scout rule, verify before claiming clean.
- `https://github.com/asyrafhussin/agent-skills/blob/main/skills/clean-code-principles/SKILL.md` - DRY, KISS, YAGNI, fail-fast and separation of concerns as priority-ordered categories.
- The origin of all of them: Robert C. Martin, *Clean Code* (2008) - names, small functions, comments, formatting, error handling, F.I.R.S.T. tests.
- Listed in search results and not opened in full: `nghorbani/clean-code-skill`, `markoa/clean-code-skill`, `ertugrul-dmr/clean-code-skills`, `hatlesswizard/clean-code-skills`, `ao92265/claude-code-playbook`, `davila7/claude-code-templates`.

The front-end half is this skill's own: tokens-only CSS, flat specificity, logical properties for RTL, semantic landmarks, `dataset` over index lookups, the three-strikes duplication rule, the ordered refactor pass, and the gate list. The published skills are written for application code and libraries; a hand-built site needs the same discipline applied to markup, cascade and DOM, which none of them cover.

## The security material

`references/security.md` and `assets/security-scan.sh` are this skill's own, built on the published standards. Read on 29 Dec 2026:

- `https://owasp.org/Top10/` - **OWASP Top 10:2025** is the current release, and its list is what `security.md` maps to: A01 Broken Access Control, A02 Security Misconfiguration, A03 Software Supply Chain Failures, A04 Cryptographic Failures, A05 Injection, A06 Insecure Design, A07 Authentication Failures, A08 Software or Data Integrity Failures, A09 Security Logging and Alerting Failures, A10 Mishandling of Exceptional Conditions. The 2021 list is superseded; the supply-chain entry (A03) is new and it is the one that hits a static site hardest.
- `https://cheatsheetseries.owasp.org/cheatsheets/Cross_Site_Scripting_Prevention_Cheat_Sheet.html` - the sink list (framework escape hatches, unvalidated URL values, template injection) and the escaping-by-context rule.
- `https://cheatsheetseries.owasp.org/cheatsheets/Content_Security_Policy_Cheat_Sheet.html` - what a CSP defends against: inline scripts, remote scripts, `eval`, injected form actions.
- `https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Content-Security-Policy` - the directive list and the fact that some directives (`frame-ancestors`, `report-uri`, `sandbox`) are ignored in a `<meta>` policy.
- Version checks against `https://osv.dev/`; `npm audit --omit=dev` when a `package.json` exists.

What is this skill's own: the static-site threat model (DOM, third-party code, repository), the payload list, the host-by-host header table, the scan script, the severity scale and the findings table. None of the published material is written for a hand-built site on GitHub Pages, where the host cannot set a CSP or an HSTS header and the answer is a meta tag plus an honest report.

## Limits of this evidence

The measurements are of what the sites ship today; sites change. Type sizes on marketing pages are frequently responsive, so the numbers above are the largest static declaration found, not necessarily what renders at 1440px. Screenshots cannot give exact values, which is why nothing in this skill is derived from the screenshots alone.
