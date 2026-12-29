# Colour

Two surfaces, one accent, one border weight. That is the whole palette.

## Dark surface (default for products and portfolios)

Measured near-blacks from live sites: `#0B0D12` (Dukes), `#000000` (Vercel, Resend, Cal), `#111214` (Raycast), `#121212` (Resend panels), `#1F1F1F`/`#242424` (Framer, Cal panels).

| Token | Value | Use |
| --- | --- | --- |
| `--bg` | `#0B0B0C` | page |
| `--bg-raised` | `#121214` | cards, panels, nav after scroll |
| `--bg-inset` | `#17171A` | inputs, code blocks, wells |
| `--border` | `rgba(255,255,255,.08)` | every divider and card edge |
| `--border-strong` | `rgba(255,255,255,.16)` | hover, focus, selected |
| `--ink` | `#F4F4F5` | headings and body |
| `--ink-2` | `#A1A1AA` | secondary paragraphs |
| `--ink-3` | `#6B6B73` | meta, disabled, captions |
| `--accent` | `#FF5C35` | the one action, one word, one number |
| `--accent-ink` | `#0B0B0C` | text on the accent |

Do not use pure `#FFFFFF` for body on near-black; `#F4F4F5` is kinder and reads just as strong. Pure white is for the display line only, if at all.

## Light surface

`--bg: #FFFFFF`, `--bg-raised: #FAFAFA`, `--bg-inset: #F3F3F3`, `--border: rgba(0,0,0,.08)`, `--ink: #0A0A0A`, `--ink-2: #52525B`, `--ink-3: #8A8A93`. Same accent, darkened one step so it passes 4.5:1 on white (an orange like `#E24A20`, a green like `#0F7B4F`, a blue like `#2563EB`).

## Picking the accent

The accent must be the only saturated thing on the page. Safe families in this look: warm orange-red (`#FF5C35`, `#F5501C`), electric blue (`#3B82F6`, `#2563EB`), lime (`#C6F24E`), mint (`#62FFB3`), violet used alone (`#7C5CFF`). Pick one, then check it against the surface: it needs 3:1 for large text and UI edges, 4.5:1 if it carries small text. `#FF5C35` on `#0B0B0C` passes; `#C6F24E` passes; a mid-tone violet usually does not - keep it for fills with dark text on top.

Never two accents. Never an accent gradient from blue to purple - it is the visual signature of a generated landing page.

## Gradients that do not look cheap

Allowed: a single radial glow behind a product shot (`radial-gradient(60% 50% at 50% 0%, rgba(255,92,53,.18), transparent 70%)`), a 1px gradient hairline at the top of a card, a 120deg fade between two steps of the *same* hue for a panel. Forbidden: multi-hue mesh, conic rainbow, glassmorphism over a gradient, a gradient on text unless it is one hue.

## Borders, not shadows

On dark, `box-shadow` disappears and the page turns to mush. Use `border: 1px solid var(--border)` on every card and divider, and brighten the border on hover instead of lifting a shadow. On light surfaces, one shadow is allowed: `0 1px 2px rgba(0,0,0,.04), 0 8px 24px rgba(0,0,0,.06)`.

## Contrast checks

Body text `#A1A1AA` on `#0B0B0C` is about 7:1 - safe. `#6B6B73` is about 3.6:1 - meta only, never body. Accent as small text needs 4.5:1; as a fill with `--accent-ink` on top it needs 4.5:1 the other way. Test the real pair before shipping; if it fails, change the ink, not the layout.
