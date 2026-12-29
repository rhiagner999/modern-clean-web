# Arabic and RTL

The look was designed for Latin. Copy it into Arabic and five things break. Fix these and an Arabic page holds the same quality as the reference.

## 1. No letter-spacing, ever

`letter-spacing` breaks the cursive joins between Arabic letters - the word stops being a word. Every tracking value in `type.md` becomes `0` for Arabic:

```css
[lang="ar"], [lang="ar"] * { letter-spacing: 0 !important; }
```

Only Latin runs inside an Arabic page may keep tracking, and they need `dir="ltr"` and `lang="en"` on their own element.

## 2. No uppercase, no italic

Arabic has no capitals and no true italic. A synthesised italic is a slanted, ugly distortion. Hierarchy comes from weight (400 -> 600), size and colour instead. Never `text-transform: uppercase` on Arabic; if a mono label is Arabic, drop the uppercase and keep the size and colour.

## 3. Line-height is taller

Arabic letters carry ascenders and descenders that Latin does not. The Latin display values (0.95-1.05) clip and collide in Arabic. Use:

| Role | Latin | Arabic |
| --- | --- | --- |
| Display XL | 0.95-1.02 | 1.18-1.28 |
| Display L | 1.02-1.1 | 1.22-1.3 |
| H2 | 1.12 | 1.3-1.38 |
| Body | 1.6 | 1.7-1.8 |
| Label | 1.2 | 1.3 |

Arabic also reads smaller at the same pixel size because its x-height sits differently. Bump every step 1-2px, or use weight 500 where Latin uses 400 for small text.

## 4. The family must carry both scripts

Pick one Arabic family that also has a matching Latin, or pair two families with the same skeleton and weight. All of these are on Google Fonts (verified):

| Family | Weights | Use |
| --- | --- | --- |
| IBM Plex Sans Arabic | 100-700 | the safest modern choice; neutral, technical, pairs with Inter |
| Rubik | 300-900 | geometric, carries Latin too, one family for the whole page |
| Readex Pro | 160-700 | soft, wide, good for friendly products |
| Alexandria | 100-900 | contemporary, close to a Latin grotesque |
| Cairo | 200-1000 | very legible, slightly rounder |
| Almarai | 300-800 | clean and plain, good for dense UI |
| Noto Kufi Arabic | 100-900 | squarer, more editorial headings |
| Tajawal | 200-900 | light and airy, good for large display |
| Baloo Bhaijaan 2 | 400-800 | rounded, playful - only for a playful product |

For a dark modern look: `IBM Plex Sans Arabic` 400/600 with `Inter` for Latin, or `Rubik` 400/600 alone. For a display line with character: `Alexandria` 600 or `Tajawal` 700.

Mono labels: keep the label Latin and mono (11-12px, `+0.08em`), and give an Arabic label the same size and colour in the sans instead. Do not fake a mono Arabic.

## 5. Direction, numbers and mixed runs

- `<html lang="ar" dir="rtl">`. Use logical properties everywhere: `margin-inline-start`, `padding-inline`, `inset-inline-start`, `border-inline-end`. A stray `margin-left` mirrors wrongly.
- Icons that imply direction (arrows, chevrons, play) must flip: `transform: scaleX(-1)` on the arrow in RTL. Do not flip the logo, clocks or checkmarks.
- Numbers: pick one system and hold it. Egyptian sites mostly use Latin digits (`1234`); if you use Arabic-Indic (`١٢٣٤`), use them everywhere including prices and dates.
- Wrap any Latin word, code, URL or number inside an Arabic sentence in `<bdi>` so it does not reorder: `في <bdi>Notion</bdi> بتحصل الحاجات دي`.
- Punctuation: an Arabic sentence ends with `.` or `؟`; a Latin run keeps its own.
- Do not centre-align long Arabic paragraphs - ragged right (visually left) edges are harder to track; keep body copy start-aligned.

## Quick pre-flight for an Arabic page

1. Grep the CSS for `letter-spacing` - only Latin-only selectors may keep it.
2. Grep for `text-transform: uppercase` and `font-style: italic` - none on Arabic.
3. Every display `line-height` >= 1.15.
4. Body >= 16px on phones, line-height >= 1.7.
5. `dir="rtl"` set, arrows flipped, no physical margins.
6. Numbers consistent, Latin runs in `<bdi>`.
