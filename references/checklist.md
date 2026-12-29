# Checklist

Run this before showing the page. Every line is a defect if it fails.

## The look

- [ ] One accent colour, on the primary button and one word, nowhere else.
- [ ] The display line is 44px or more on a phone, and it says something specific.
- [ ] There is a mono label above the hero headline, 11-12px, `--ink-2`.
- [ ] Body copy is 15-16px desktop, 16px phone, `--ink-2`, line-height 1.6.
- [ ] One CTA per screen, same words everywhere.
- [ ] Cards use borders, not shadows, on dark.
- [ ] Two radii in the section at most (pill + one panel radius).
- [ ] Section padding is 96-160px desktop, 56-72px phone, and consistent.

## Anti-slop (any one of these and it looks generated)

The full pass is in `unslop.md`: the visual tells, the copy tells, the Arabic tells, the direction step and the render pass. This list is the short version.

- [ ] No blue-to-purple gradient anywhere.
- [ ] No glassmorphism over a gradient.
- [ ] No emoji used as an icon.
- [ ] No three identical cards with an icon, a title and one line, repeated three times.
- [ ] No invented metrics ("+500% growth", "10k users") unless they are real.
- [ ] No stock photo of people pointing at a laptop.
- [ ] No lorem, no placeholder brand names, no "Your tagline here".
- [ ] No more than two font weights per family.
- [ ] No centred paragraph longer than two lines.
- [ ] No animation on everything - one entrance per section.
- [ ] No gradient text on the hero, no glass cards on ordinary content.
- [ ] No card with both a shadow and a `scale` hover.
- [ ] Every number on the page is real, or marked as a placeholder.
- [ ] Arabic copy is not translated marketing ("ارتقِ بتجربتك", "أطلق العنان").
- [ ] Flex and grid children have `min-width: 0`; text containers use `min-height`.

## Responsive

- [ ] 320px, 390px, 768px, 1280px all read with no horizontal scroll.
- [ ] The hero CTA is visible without scrolling on a 390x844 screen.
- [ ] Tap targets >= 44px.
- [ ] Long Arabic words and long Latin product names both wrap without overflow.
- [ ] Images have width/height or aspect-ratio set, so nothing jumps.

## Arabic (skip for a Latin-only page)

- [ ] No `letter-spacing` on Arabic text.
- [ ] No uppercase or italic on Arabic.
- [ ] Display line-height >= 1.15, body >= 1.7.
- [ ] `dir="rtl"`, logical properties, arrows flipped.
- [ ] Latin runs and numbers wrapped in `<bdi>`.

## Motion and accessibility

- [ ] `prefers-reduced-motion` block present and tested.
- [ ] Only `transform` and `opacity` animate.
- [ ] Nothing delays reading for more than 400ms.
- [ ] Focus rings visible on every control (2px, accent or `--ink`, 2px offset).
- [ ] Contrast: body >= 4.5:1, display >= 3:1, accent text >= 4.5:1.
- [ ] Keyboard: tab order matches the visual order, skip link present.

## Performance

- [ ] Hero image under 300KB, served as WebP or AVIF, `loading="eager"` and `fetchpriority="high"`.
- [ ] Everything below the fold `loading="lazy"`.
- [ ] Fonts: two families maximum, `display=swap`, and only the weights used.
- [ ] No animation library for what 30 lines of CSS and one IntersectionObserver can do.

## Fonts (licence before file)

The short lists, the six preset pairings and every licence are in `fonts.md`.

- [ ] Two families plus one mono, no more.
- [ ] The Arabic family comes first in every stack, before the Latin one.
- [ ] Arabic body is a text face, not a display face (Lalezar, Rakkas, Marhey, Baloo, Aref Ruqaa, Qahiri are one-line faces).
- [ ] Every family's licence is recorded: OFL for Google Fonts, ITF FFL for Fontshare, the publisher's own terms for Thmanyah.
- [ ] خط ثمانية is not committed, bundled, or hosted for download anywhere.
- [ ] The licence file ships next to the fonts (`OFL.txt`, the ITF licence).
- [ ] Self-hosted woff2, `font-display: swap`, `preload` only for the face above the fold, `unicode-range` on the Arabic face.
- [ ] No Google Fonts `<link>` and no Fontshare API in production.

## Style lock (one preset, no bleed)

The six presets and the ask-first step are in `styles.md`.

- [ ] The user chose the preset, or the choice is named in the reply with the reason.
- [ ] Every hex, radius, duration and family comes from that one preset file.
- [ ] No value borrowed from another preset (check: `grep -n 'radius\|accent' tokens.css`).
- [ ] No hex outside the tokens file (`grep -rn '#[0-9a-fA-F]\{3,8\}' index.html assets/css/ | grep -v tokens.css`).
- [ ] One display family, one body family, one mono - the ones the preset names.
- [ ] If there are variants, each is a whole separate page and only one is published.
- [ ] The preset's own "never" list was respected (it is at the bottom of each preset file).

## Clean source (any one of these and the page is not finished)

The full pass is in `clean-code.md`. This list is the short version.

- [ ] No raw hex, px or ms outside `tokens.css`.
- [ ] No `!important` outside one documented utility.
- [ ] No `style="..."` or `onclick="..."` in the HTML.
- [ ] No `div` acting as a button; real `<button>` / `<a href>` behind every control.
- [ ] One `h1`, landmarks, no skipped heading levels, `<label for>` on every input.
- [ ] No magic numbers (`margin-top: -37px`) and no dead CSS.
- [ ] No commented-out markup, no unused JS, no `console.log` shipped.
- [ ] No function that needs "and" to describe it.
- [ ] One source of truth for data (plans, counts, filters), not three literals.
- [ ] Empty state, long text and missing image all handled.

## Security (run `bash assets/security-scan.sh .` first)

The full pass is in `security.md`. This list is the short version.

- [ ] No value from a URL, storage or a third party reaches `innerHTML`, `insertAdjacentHTML`, `document.write`, `eval` or `new Function`.
- [ ] The payload list renders as text in every input and every query parameter, with a clean console.
- [ ] No `javascript:` or `data:text/html` URL built from data.
- [ ] Every external script and stylesheet is pinned to an exact version with `integrity`.
- [ ] Fonts self-hosted (or the Google Fonts dependency written down).
- [ ] No secret, `.env`, `.git`, `*.map` or internal note in the published folder.
- [ ] Meta CSP present and the page still runs; meta referrer present.
- [ ] Recorded which headers the host cannot set (GitHub Pages cannot set CSP, HSTS or `frame-ancestors`).
- [ ] No "private" area or JS password on a public page.
- [ ] Findings table filled in, fixes marked verified.

## Content

- [ ] Every name, price, date and claim is real and checked.
- [ ] The page works with the images removed (hierarchy survives).
- [ ] The page works with the colour removed (hierarchy survives).
