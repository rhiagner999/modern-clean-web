# Page recipes

Every page in this look is one of a handful of shapes. Pick the shape first, then apply `type.md`, `color.md` and `layout.md`. The numbers below were measured on probot.io (29 Dec 2026) and the marketing sites in `sources.md`.

## Two registers, pick one before you start

The same look runs at two densities. Mixing them is what makes a page feel off.

| | Marketing register | Product register |
| --- | --- | --- |
| Display size | 44-124px | 32-56px |
| Body | 15-17px | 15-16px |
| Radii | 16-24px cards, pills | 4-6px controls, 12-24px cards |
| Borders | 1px white 8% | 1px white 8-12%, plus `inset 0 1px 0 rgba(255,255,255,.06)` for a lit top edge |
| Motion | 500-700ms entrances | 90-150ms state changes |
| Where | landing pages, portfolios, product launches | dashboards, docs, directories, pricing, status, account |

probot.io runs the product register end to end: 61px nav, 40px page title, 16px body, 4-6px control radii, one violet `#605CEB`, and state transitions of `.086s ease-out`. A landing page and its docs should share the palette and type and differ in these numbers.

## Pricing page

The anatomy, in order:

1. A segmented switcher above the title when the product has two premium products ("Server" / "Battle Pass"), as a pill container with the active segment filled in the accent and an optional tiny tag on the newer one.
2. Centred page title, 40-56px, 600.
3. One centred paragraph, two lines maximum, muted, 60ch wide.
4. A billing toggle: pill container, two options, the cheaper one carrying a small chip ("Better deal"). The price and the "billed as" line update together, never one without the other.
5. Two or three plan cards in a row, 24px radius, equal height, the recommended one carrying a faint accent tint plus a stronger border. Never a different size for the recommended card on a phone - stack and mark it instead.
6. Inside a card, top to bottom: plan name 24px 600 / one-line description / the price as a display number (56-72px, 600) with the currency and "/month" at 14px beside it / a 13px line with the real billing total ("Billed as $49.99 / year") / a hairline / the feature list at 15px with 16px check marks, first item allowed one "New" chip / a full-width pill button at the bottom.
7. Under the cards: a comparison table, then a short FAQ, then one closing line.

Rules: the yearly price must be computed from the real total, never invented; the featured card is marked with tint and border, not with scale; every card's button says the same verb.

## Directory or list page

1. Page title 40px, then a three-line intro paragraph at 16px, left-aligned, 60-70ch.
2. One filter bar in a single row: a search field that takes the remaining width, two compact selects, one toggle. On phones the row stacks and the search goes first.
3. A chip row under it for categories: pill, 1px border, 13px, active chip filled with the accent. Chips scroll horizontally on phones, they do not wrap into three rows.
4. A section title above the results ("All Servers", 32px), with the count beside it in 13px.
5. Cards in a grid of three at 1280 (about 377px each), one at 390. Each card: a 64-100px avatar or thumbnail, a 20-24px title, a row of small stat pills (votes, members, language), two lines of description, one or two tags.
6. The top result can be singled out once: a gold or accent 1px border, a tinted surface, and a badge pill above the title ("MOST VOTED THIS MONTH"). Exactly one card gets this, or it stops meaning anything.

## Commands, docs or reference page

- Left column: a vertical list of categories, each row 40-44px tall, the active row filled with the accent and white text, 15px. Sticky on desktop, a horizontal scroll strip on phones.
- Right column: one block per command - a mono signature line at 14px, one sentence at 15px, and an optional example in a `--bg-inset` code block with a 6px radius.
- Search at the top of the list when there are more than about 40 entries.
- Never a wall of prose. A reference page is scanned, so every item gets the same three parts in the same order.

## Status page

- Title 32px, one 13px line saying how often it refreshes ("auto-updates every 15 seconds").
- A legend of three states with coloured dots: operational, partial, major. Use green, amber and red only here - this is the one page where three semantic colours are correct.
- One row per service: name, a big fraction ("5760 / 5760 shards"), and one sentence of state.
- A grid of small squares (12-16px, 2-3px gap, 4px radius) when the product has many units: 100 squares read as health at a glance, a table of 100 rows does not.
- The page must state its own freshness. A status page without a timestamp is decoration.

## Auth and empty states

- Sign-in: one card, 400-440px, centred, 24px radius, the product mark above it, one primary button, one quiet line under it. Nothing else on the screen.
- Empty state: one line of what is missing, one line of what to do, one button. No illustration unless the product already uses illustrations.

## Changelog

Reverse chronological, one entry per release: date in 13px mono, version in 13px mono, title 20-24px, then 2-4 bullets. A one-line summary at the top of the page. No cards, no gradients - the page should look like a log.

## What every page shares

- The same nav height, the same footer, the same accent, the same body size.
- One H1 per page, and it says what the page is, not a slogan.
- A 13px meta line wherever the facts can change: last updated, price date, refresh interval.
- The page ends with a single next action, not a menu of five.
