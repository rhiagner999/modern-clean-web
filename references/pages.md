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


## Hero patterns that carry a product site

Measured on vetox.io's home page (29 Dec 2026), in order:

1. **A live number above the headline.** An odometer-style counter ("20,000+ members") that rolls on load, 32-48px, 600, sitting above the H1 with no label under it. It is the first thing the eye lands on and it says scale before the promise.
2. **A status pill beside it**: a 6px dot plus two words ("Vetox status"), 12px, inside a pill with a 1px border. It borrows the language of a status page to look alive.
3. **A two-clause headline**: "Your server never sleeps. Neither does Vetox." One sentence, two beats, the product named in the second beat. Not a slogan, not a question.
4. **Two CTAs**: a filled pill and a bordered one ("Add to Discord" / "Open dashboard"), 12px apart, same height, one verb each.
5. **The product screenshot as the hero image**, 12px radius, eager-loaded with `fetchpriority="high"` and a full `srcset`. Not an illustration, not a 3D object - the actual dashboard, at 2880x1800, so it reads on retina.

Three-beat section headlines follow the same discipline: "Every job. One bot. All on the free plan.", "Locked down, day and night. Five layers of protection.", "A bad night, undone. One restore puts it all back." Each is two or three short clauses with a full stop between them, and each ends on the benefit, not the feature name.

## A whole site, not one page

A product site that only has a landing page looks unfinished the moment someone clicks. The minimum set, with what each page owes the reader:

| Page | What it must contain |
| --- | --- |
| Home | Hero with the live number and the product shot, one proof line, 3-5 feature blocks, a closing CTA |
| Features (index) | Every feature as a short card, grouped (server / account / support), each linking to its detail |
| Commands / reference | A searchable list, grouped by category, each entry with a signature, one sentence and an example |
| Pricing | `pages.md#pricing-page` |
| About | Who is behind it (real names, photos), the mission in 3-4 sentences, the values as 4 short blocks, how to reach you |
| Blog or guides hub | A lead story, then categories (updates / guides / comparisons), then a line on how you research or test |
| Contact | The fastest channel first, who answers, what to include, what not to send |
| Legal (privacy, terms) | Real sections with anchors, a "last updated" date, no walls of capitals |
| Affiliates or referral | What the person gets, what you get, the rules, and a sign-in to apply |
| Status / changelog | `pages.md#status-page` and `pages.md#changelog` |

Every page carries the same header, the same footer with the same four link columns, and the same container width. The footer is the site's table of contents; if a page exists it is linked there.

## About page

- H1 is the page name, not a slogan ("About Vetox").
- "Who we are": one paragraph, then the people as 2-4 cards - a round photo, first name, one line of role. Real photos, not avatars.
- "Our mission": three or four sentences, no bullet list.
- "What we build": a short list of the actual products, each one line.
- "What we stand for": exactly four value blocks (privacy, transparency, community, accessibility in the reference), each a title plus two lines.
- "Talk to us": the support server and the email as two labelled links.

## Blog or guides hub

- H1 describes the content, not the brand ("Discord bot guides, rankings and comparisons").
- One lead story at the top, full width, with a 16:9 image, a category label and a date.
- Then category rails: Latest / Updates / Guides / Comparisons, each three cards maximum on the page.
- A "How we research" block: three or four lines saying how items were tested and how often the page is refreshed. This is the trust move that separates a real hub from an SEO farm.
- Cards: image 16:9, category label 11-12px mono or caps, title 20-24px two lines max, date 13px. No excerpt longer than two lines.

## Contact page

- The fastest channel first, as a card with a button, not a paragraph.
- "Before you write": three bullets on what to include so the first reply can solve it.
- "Who you are writing to": names and roles, so the reader knows a person answers.
- A form only if someone actually reads it. Otherwise a mailto and a server invite.

## Legal page

Long-form, 68-72ch column, h2 sections with anchors, a sticky table of contents on desktop, a "last updated" line at the top. 16px body, 1.7 line-height, 32-40px between sections. No cards, no colour except links.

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
