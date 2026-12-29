# Layout

## The frame

- Content width: `1120px` comfortable, `1280px` maximum. Nothing full-width except the hero glow, section backgrounds and the footer wordmark.
- Page gutters: `20px` phone, `32px` tablet, `48px` desktop.
- Grid: 12 columns, `gap: 16px` (phone `12px`). Cards span 4, 6 or 8; a 12-column bento with mixed spans is the signature grid of the look.
- Vertical rhythm in multiples of 8: 8, 12, 16, 24, 32, 48, 64, 96, 128, 160.
- Section padding: `clamp(56px, 10vw, 160px)` top and bottom. Consecutive sections share the padding - do not double it.
- After a headline, `16-24px` to the subline, `32-40px` to the CTA. Nothing closer.

## Nav

68px tall, content-aligned, transparent over the hero, then `--bg` with `backdrop-filter: blur(12px)` and a bottom hairline once the page scrolls 40px. Logo at the start, 3-5 links centred, one pill button at the end. On phones: logo plus one pill button, links behind a full-screen sheet. Nav never animates its height.

## Hero

The whole look lives here. Order, top to bottom:

1. Mono label, 11-12px, `--ink-2`, uppercase in Latin, with a 6px accent dot before it or a thin pill around it.
2. Display XL headline, two lines maximum, one idea, with one or two media chips inside the sentence.
3. One subline, 18-20px, `--ink-2`, max 90 characters, two lines maximum.
4. One primary pill CTA plus one quiet text link ("شوف الشغل" style), 12px apart.
5. Optional: a scroll hint at the bottom (10-11px mono, `--ink-3`), a proof strip of 4-6 logos at 40% opacity, or the product screenshot bleeding to the section edge.

Height: `min-height: 100svh` on desktop only when the hero holds a product visual; otherwise let the content set it (`padding: 120px 0 96px`). On phones never force 100svh - the CTA must be visible without scrolling on a 667px screen.

Centred hero for a single product; start-aligned hero when there is a second column (screenshot, card stack, portrait). Do not centre a hero that also has a left-aligned nav block underneath.

## Bento grid

The feature section: 2-3 rows of cells with mixed spans, each cell one idea.

```css
.bento { display: grid; grid-template-columns: repeat(12, 1fr); gap: 16px; }
.bento > * { border: 1px solid var(--border); border-radius: 20px; background: var(--bg-raised); padding: 28px; }
.bento .w8 { grid-column: span 8; } .bento .w6 { grid-column: span 6; }
.bento .w4 { grid-column: span 4; } .bento .w3 { grid-column: span 3; }
@media (max-width: 900px) { .bento { grid-template-columns: repeat(6, 1fr); }
  .bento .w8, .bento .w6 { grid-column: span 6; } .bento .w4, .bento .w3 { grid-column: span 3; } }
@media (max-width: 560px) { .bento { grid-template-columns: 1fr; } .bento > * { grid-column: auto !important; } }
```

Each cell: a small visual (icon at 20px, a mini screenshot, a number, a 3-line chart), a 20-24px title, and one sentence. Vary the cells - one tall cell with a screenshot, one wide with a stat, one small with a single line. Six identical cells is a template; six different cells is a design.

## Feature rows

Alternating text/visual, two columns at 50/50 or 45/55, `gap: 64-96px`, vertical padding 96px. Text column: mono label, 32-40px title, 2-3 line paragraph, one text link with an arrow. Visual column: the real screenshot in a 16-20px radius frame with a hairline, on a slightly raised background. Alternate the sides - never stack three rows on the same side.

## Proof and stats

Logos at 20-24px height, `opacity: .55`, grayscale, `gap: 40-56px`, wrapping on phones. Stats: 40-72px figure at 600, 12px mono label under it, separated by 1px vertical hairlines. Three stats maximum, all real.

## Closing CTA

One line of display type, one pill button, optional 13px note. Centred or start-aligned to match the hero. 96-128px of space above it and 96px below.

## Footer

Four link columns on desktop, two on phones, then a hairline, then the giant wordmark clipped at the baseline (`font-size: clamp(64px, 18vw, 220px)`, `line-height: .8`, `--bg-raised` colour, `overflow: hidden`), then one 12px line with the year and legal. Footer links are 13px, `--ink-2`, 10px apart.

## Responsive rules

- Breakpoints: 560px, 900px, 1280px. Build phone-first; a desktop layout that gets squeezed breaks.
- Nothing below 16px body on phones. Never hide core content on phones - stack it.
- Tap targets 44px minimum.
- No horizontal scroll ever; test at 320px.
- Fluid type with `clamp()` instead of a type scale per breakpoint.
