# Type

Type is the design. Get the scale and the tracking right and the page looks professional before a single image loads.

## Scale

Sizes are CSS `clamp()` so one rule covers phone and desktop. The phone value is the floor, the desktop value the ceiling.

| Role | Size | Weight | Line-height | Tracking (Latin) | Where |
| --- | --- | --- | --- | --- | --- |
| Display XL | `clamp(2.75rem, 7.2vw, 7rem)` 44-112px | 500-600 | 0.95-1.02 | -0.03em | hero headline |
| Display L | `clamp(2rem, 4.4vw, 4rem)` 32-64px | 500 | 1.02-1.1 | -0.025em | section opener, big statement |
| H2 | `clamp(1.625rem, 3vw, 2.5rem)` 26-40px | 500-600 | 1.12 | -0.02em | section titles |
| H3 | `1.25rem-1.5rem` 20-24px | 500-600 | 1.3 | -0.01em | card titles |
| Lead | `1.125rem-1.25rem` 18-20px | 400 | 1.5 | -0.01em | the line under the hero |
| Body | `0.9375rem-1rem` 15-16px | 400 | 1.6 | 0 | paragraphs |
| UI body | `0.875rem` 14px | 400-500 | 1.45 | 0 | product screens, dense lists |
| Meta | `0.8125rem` 13px | 400 | 1.45 | 0 | dates, counts, captions |
| Label (mono) | `0.6875rem-0.75rem` 11-12px | 500 | 1.2 | +0.08em, uppercase | the small line above a headline |
| Micro | `0.625rem-0.6875rem` 10-11px | 500 | 1.2 | +0.06em | badges, keyboard hints |

Measured reference points: Dukes sets its hero at 124px with `letter-spacing: -0.065em` and `line-height: 0.9`; Framer's largest in-page type is 54px; Vercel's biggest step is 48px; Raycast's UI runs 11-14px; Resend reaches `6rem` for its statement line. Product UI stays small (12-14px) while marketing display goes huge - do not use one scale for both.

### The product scale, if the site is an app

Real product sites use a tighter ladder and a 15px base (measured on vetox.io): 12 / 14 / **15** / 18 / 20 / 24 / 30 / 36 / 48 / 60 / 72px, with 4px spacing and 2-12px radii. Marketing headings stop at 36-48; only the hero goes past that. Use this ladder for anything with a dashboard, docs or a table in it, and the clamp() scale above for a landing page.

## Tracking and line-height by size

Big type needs the letters pulled together and the lines pulled together; small type needs neither.

- 48px and up: `-0.03em` to `-0.045em`, line-height 0.95-1.05.
- 24-40px: `-0.02em`, line-height 1.1-1.2.
- 15-20px: `-0.005em` to 0, line-height 1.5-1.6.
- 13px and below: 0 tracking (or +0.01em), line-height 1.45.
- Mono labels: `+0.08em` and uppercase, always Latin.

Never track Arabic (see `arabic.md`). Never track a monospace label negatively - it collapses.

## Pairings that work

One grotesque carries the page. Add a mono for labels and metadata. Add a serif only for one line, to give the page a single warm moment.

| Grotesque (body + display) | Mono (labels) | Optional serif (one line) | Feel |
| --- | --- | --- | --- |
| Inter / Inter Tight | JetBrains Mono | Instrument Serif | neutral, product, Vercel-adjacent |
| Geist | Geist Mono | - | Vercel's own, slightly technical |
| Instrument Sans | Geist Mono | Instrument Serif | designer portfolio, warmer |
| General Sans (Fontshare) | JetBrains Mono | - | soft geometric, Framer-template feel |
| Satoshi (Fontshare) | JetBrains Mono | EB Garamond | editorial, high-fashion |
| Rubik | JetBrains Mono | - | carries Arabic and Latin in one family |

All of these are free. Google Fonts hosts Inter, Inter Tight, Geist, Geist Mono, Instrument Sans, Instrument Serif, JetBrains Mono, Rubik, EB Garamond, Space Grotesk, Manrope, Plus Jakarta Sans, Sora, Outfit, DM Sans, Bricolage Grotesque (checked against the Google Fonts API). General Sans and Satoshi are free on Fontshare, not Google Fonts.

Two weights maximum per family on a page (400 + 500/600), plus the mono at 500. Three weights of one grotesque look amateur because nobody can tell 500 from 600 at 16px; two look intentional.

## Media inside the headline

The signature move: a rounded image chip sits on the baseline inside the sentence, replacing a word.

```html
<h1 class="hero-title">
  بنبني <span class="inline-media"><img src="app.png" alt="شاشة التطبيق"></span> أدوات
  بتخلّي <span class="inline-media inline-media--dot"></span> الشغل أسرع.
</h1>
```

```css
.hero-title { font-size: clamp(2.75rem, 7.2vw, 7rem); line-height: 1.18; font-weight: 600; }
.inline-media {
  display: inline-flex; vertical-align: -0.12em;
  width: 1.1em; height: 0.72em; border-radius: 0.14em; overflow: hidden;
  border: 1px solid rgba(255,255,255,.14);
}
.inline-media img { width: 100%; height: 100%; object-fit: cover; }
.inline-media--dot { width: 0.6em; height: 0.6em; border-radius: 50%; background: var(--accent); }
```

Rules: one or two chips per headline, never more; the chip is 0.7-1.1em so it scales with the type; align with `vertical-align` not `transform`; and keep the sentence readable with the image removed.

## Numbers and units

Set figures in the same family as the text, at 600, with `font-variant-numeric: tabular-nums` in tables and lists. A stat block is display type (40-72px, 600) with a 12px mono label under it, not a paragraph with a bold number in it.
