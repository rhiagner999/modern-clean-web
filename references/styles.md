# Styles: six presets, one per site

The skill used to describe one look and let everything else leak into it. That is how two styles end up in one page: a serif headline over mono body copy, a 0px button on a 24px card, a pastel accent on a near-black surface. This file fixes that. **Six named presets, one chosen before anything is designed, and no values borrowed across them.**

A preset is a complete set of decisions: surface, ink, accent, type families, type sizes, tracking, radii, borders, rhythm and motion. You take one file whole. You do not take a colour from one and a radius from another.

## The six

| Preset | File | Surface | Display | Radius | Signature | Fits |
| --- | --- | --- | --- | --- | --- | --- |
| **editorial-dark** | `assets/presets/editorial-dark.css` | `#0B0B0C` near-black | tight grotesque, 56-124px, -0.045em | pill controls, 16-20px panels | mono label over a huge line, one warm accent | products, tools, portfolios, anything with screenshots or glow |
| **atelier-serif** | `assets/presets/atelier-serif.css` | `#FFFFFF` / `#FAF8F5` warm white | serif 52-160px, -0.04em | 0 controls, 10px panels | an enormous serif line, thin rules, no colour accent | studios, architects, editorial, fashion, personal sites |
| **studio-swiss** | `assets/presets/studio-swiss.css` | `#F3F4F6` light grey | grotesque 56-200px, -0.01em | 0 controls, 8px panels | index numbers, 1px rules, one giant line | agencies, design studios, indexes, work listings |
| **soft-product** | `assets/presets/soft-product.css` | `#F1F1F1` with white cards | grotesque 44-88px, -0.03em | pill controls, 24px panels | white cards on grey, mono numbers, soft shadow | SaaS, fintech, dashboards, pricing pages |
| **pop-color** | `assets/presets/pop-color.css` | `#FFFFFF` with one saturated block | grotesque 44-96px, 0em | 100px pills, 20-24px cards, 46px blobs | one bright block colour, soft display type | consumer apps, communities, events, creator tools |
| **retro-pixel** | `assets/presets/retro-pixel.css` | `#140307` deep plum | fat display 44-80px + pixel numerals | 99px pills, 18-28px panels, 2px borders | fat face, mono uppercase labels, pixel details | games, music, dev tools with attitude, launches |

Every file uses the same token names (`--bg`, `--ink`, `--accent`, `--font-display`, `--display`, `--radius-panel`, `--ease-out`, `--dur-enter`...). That is what makes a swap clean: the CSS around them never changes, only the values do.

## Step 0: ask, before anything else

**Never choose a preset silently for the user.** Before the first line of CSS, ask. One short question, the six names, one line each:

> أي ستايل تحب الموقع يطلع بيه؟
> 1. **editorial-dark** - أسود غامق وخط عريض كبير وليبل مونو، ستايل المنتجات والتولز.
> 2. **atelier-serif** - أبيض دافي وسيريف ضخم وخطوط رفيعة، ستايل الاستوديوهات والمجلات.
> 3. **studio-swiss** - رمادي فاتح وخط جراف ضخم وأرقام فهرس، ستايل الوكالات.
> 4. **soft-product** - رمادي فاتح وكروت بيضا وأزرار pill، ستايل الـSaaS.
> 5. **pop-color** - أبيض مع بلوك لون صارخ وأشكال دائرية، ستايل المنتجات الاستهلاكية.
> 6. **retro-pixel** - بنفسجي غامق وخط تخين وديتيلز بيكسل، ستايل الجيمز والمزيكا.

Then:

- **If they pick one**, confirm it in one line and build only that. No "and a bit of the serif one".
- **If they say "you choose"**, pick from the brief (a tool is editorial-dark, a studio is studio-swiss, a shop is soft-product or pop-color) and say which and why in one line.
- **If they are unsure**, run variant mode below.

The answer is recorded in the build: the preset name goes in a comment at the top of the tokens file and in the reply.

## Variant mode: several looks of the same site

When the user wants to see options, or cannot decide, build the **same page in two or three presets**. Not a mood board - real pages.

- Same copy, same sections, same content, same assets. Only the preset file changes.
- One HTML file per variant: `index.html` (the one they picked) plus `variant-studio-swiss.html`, `variant-pop-color.html`, or one folder per variant.
- Each variant gets one line in the reply saying what changes, in their words: "الغامق: نفس الكلام بخط أعرض وسطح أسود" / "السويسري: نفس الكلام بخط أكبر وأرقام فهرس".
- Screenshot each variant at 390px and send them together, so the choice is made on pixels, not on names.
- When they pick, the chosen file becomes `tokens.css` in the project and the others are **deleted or moved to a `variants/` folder that is never published**. Never ship two presets on one page.

Variant mode is the answer to "I want to see different shapes". It is not permission to blend two presets inside one page.

`assets/starter.html` is `editorial-dark` built out. Swap another preset's `:root` into it and most of the page re-skins, but its phone mockup keeps a fixed bezel and a few hardcoded values - which is exactly what the clean-code gate bans in a real project. Use the starter to see the mechanism, then put every value in the tokens file.

## The lock

Once a preset is chosen, these hold for the whole build:

1. **One preset per site.** Every page of the site uses the same file. A pricing page in another preset is a different site.
2. **Values come from the file.** No new hex, no new radius, no new duration. If the design needs a value the preset does not have, the preset is wrong - switch presets, or add the value to the preset file and use it everywhere.
3. **Switching is a swap, not an edit.** To change the look, replace the tokens file whole, then re-render. Do not hand-edit ten values toward another preset; that is how the bleed starts.
4. **No cross-preset imports.** `@import` of two preset files, or copying `--radius-panel` from another file, is the defect this file exists to prevent.
5. **Fonts come from the preset.** Two families plus a mono, as the file names them. Not "the serif from atelier with the mono from editorial".
6. **The unslop, clean-code and security passes run inside whichever preset is chosen.** They are not presets.

A quick mechanical check before shipping:

```bash
grep -n 'radius\|accent\|font-display' tokens.css | head -20   # all from one preset
grep -rn '#[0-9a-fA-F]\{3,8\}' index.html assets/css/ | grep -v tokens.css   # no stray hex
```

If a hex or a radius appears outside the tokens file, something bled.

## What a preset never changes

- **The content rules.** Real numbers, real names, one claim per page, the copy written before the visuals.
- **Accessibility.** Contrast minimums, focus rings, tap targets, `prefers-reduced-motion`.
- **Arabic.** Zero tracking, line-height floors, logical properties, `<bdi>` around Latin runs. Every preset carries `--track-display-ar: 0em` and a taller `--lh-display-ar` for exactly this.
- **The honesty of the page.** A demo says it is a demo in every preset.

## Where the six came from

Measured on 30 Dec 2026 by fetching each Framer template's own HTML and CSS and reading the declarations, not by eye. Templates from `framer.com/marketplace/templates`, live sites on their `framer.website` / `framer.media` domains:

| Preset | Measured sites | What was taken |
| --- | --- | --- |
| editorial-dark | framer.com, dukes.design, vercel.com, probot.io, vetox.io | the whole preset, as before |
| atelier-serif | aldena.framer.media, mirelle.framer.media | Baskervville display at 200px / -0.04em / lh 0.98, white surface, radii 0-10-40-100, Geist-class meta at 12px |
| studio-swiss | forma-design-studio.framer.website, serinmedia.framer.website | display 220px at -0.01em / lh 1.05, `#F3F4F6` with `#111`, radii 8-10, 1px rules |
| soft-product | sarofinance.framer.website, oberon.framer.website | `#F1F1F1` page, white cards, radii 4-8-24-28 plus a 100px pill, display 88px at -0.03em, Geist Mono 12px |
| pop-color | feminist.framer.website | `#FFA5C8` / `#FEA268` / `#B973FF` blocks, radii 20-24-46-100-257, display 96px at 0em / lh 0.9 |
| retro-pixel | swell-soda.framer.website, retro-pc.framer.website | `#140307` and `#010306` surfaces, Bagel Fat One and Jersey 10, Chivo Mono labels at +0.14em, radii 2-12-18-28-99, 2px borders |

Also read while researching, and not turned into a preset: `quadro-template.framer.website` (black page, `#0080ff` and `#ff595c`, display 600px, radii 8-200-999) - the extreme end of studio-swiss, useful as a reference for scale, too loud to be a default; `fabulous-mortgage-236937.framer.app` (ann-atelier) and `serinmedia.framer.website` (Work Sans, radius 16) as light editorial variants.

## Fonts: what the templates ship, what this skill uses

Framer templates ship licensed custom fonts. Each preset names a free equivalent, and every substitute below was checked against the Google Fonts CSS API:

| Template font | Used in | Substitute in this skill |
| --- | --- | --- |
| Baskervville | aldena, mirelle | **Baskervville** (it is on Google Fonts) |
| Neue Montreal | forma-design-studio | Inter Tight |
| Libre Caslon Condensed | forma-design-studio | Instrument Serif |
| Switzer | sarofinance | Manrope (display), Inter (body) |
| Geist / Geist Mono | aldena, mirelle, sarofinance, oberon | Geist, Geist Mono |
| Mona Sans | feminist | Inter Tight |
| Recoleta Medium | feminist | Fraunces |
| Bagel Fat One | swell-soda | **Bagel Fat One** |
| Jersey 10 | retro-pc | **Jersey 10** |
| Chivo Mono | retro-pc | **Chivo Mono** |
| Work Sans, Figtree, Aspekta | serinmedia, quadro | Work Sans, Figtree, Inter Tight |

## What bleeding looks like

| Symptom | What happened | Fix |
| --- | --- | --- |
| Serif headline over mono body on a grey page | atelier-serif display taken into studio-swiss | pick one; studio-swiss has no serif display except the single italic line |
| Pill button on a 0-radius panel | control radius from soft-product, panel radius from studio-swiss | one file for both |
| Pastel accent on near-black | pop-color accent in editorial-dark | editorial-dark takes one warm accent, from its own file |
| A soft shadow on a hairline card | `--shadow-soft` from soft-product with a 1px border from studio-swiss | shadows belong to soft-product only |
| Two display faces on one page | Bagel Fat One plus a grotesque at display size | retro-pixel has one display face; the mono is for labels |
| A 200px headline in a product page | studio-swiss scale in soft-product | soft-product caps display at 88px on purpose |

## Self-audit

1. Did I ask which preset before writing any CSS, or did I choose silently?
2. Is the chosen preset named in the reply and in the tokens file?
3. Does every hex, radius and duration come from that one file?
4. Is any value borrowed from another preset?
5. If there are variants, is each one a whole separate page, and is only one published?
6. Do the fonts match the preset's three slots exactly?
7. Does the Arabic still get zero tracking and the taller line-height in this preset?
8. Did I re-render at 390px after the swap instead of trusting the numbers?
