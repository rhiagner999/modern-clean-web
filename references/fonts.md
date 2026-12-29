# Fonts: the short list, and what each licence allows

The Arabic library is thin, and the good Latin faces are everywhere. So the rule is simple: **two families and one mono per site, Arabic chosen first, licence checked before the file lands in a project.** Every family below was verified on 30 Dec 2026 against its own source - Google Fonts for the open ones, Fontshare for the ITF ones, the official page for Thmanyah - and the licence column is what that source says, not what a blog said.

One font that is not in any catalogue is `خط ثمانية` (Thmanyah). It is free and it is excellent, and its licence is **not** OFL, so it gets its own section below.

## Arabic, the short list

All Google Fonts entries are SIL Open Font License 1.1 - checked per family in the `google/fonts` repository (`ofl/<family>/METADATA.pb`), not assumed. OFL allows commercial use, embedding, and redistribution; you must keep the licence file, and you may not sell the font by itself.

| Family | Character | Best for | Licence |
| --- | --- | --- | --- |
| **IBM Plex Sans Arabic** | neutral, slightly technical, carries Latin | UI, product, dashboards - the default body face | OFL 1.1 |
| **Noto Sans Arabic** | plainest, widest language coverage | body text where nothing may look styled | OFL 1.1 |
| **Cairo** | geometric, friendly, very common | marketing body, cards, buttons | OFL 1.1 |
| **Almarai** | humanist, calm, high legibility | long-form Arabic, docs, legal | OFL 1.1 |
| **Tajawal** | modern, light weights, airy | editorial body, light pages | OFL 1.1 |
| **Alexandria** | contemporary, wide, warm | headlines in product sites | OFL 1.1 |
| **Readex Pro** | optimised for reading, variable | reading-heavy pages, blogs | OFL 1.1 |
| **Rubik** | rounded geometry, bilingual | friendly product UI, both scripts | OFL 1.1 |
| **Changa** | condensed, sharp | tight headlines, nav, labels | OFL 1.1 |
| **El Messiri** | elegant, high contrast | section titles, quotes | OFL 1.1 |
| **Kufam** | modern kufi, geometric | headlines with a geometric edge | OFL 1.1 |
| **Reem Kufi** | pure geometric kufi | wordmarks, short display lines | OFL 1.1 |
| **Noto Kufi Arabic** | kufi, wide coverage | display in a neutral register | OFL 1.1 |
| **Lalezar** | heavy display, poster | one loud line, big numbers | OFL 1.1 |
| **Rakkas** | calligraphic display | a single expressive headline | OFL 1.1 |
| **Marhey** | playful, bouncy | consumer, kids, events | OFL 1.1 |
| **Baloo Bhaijaan 2** | very heavy rounded | stickers, badges, playful heroes | OFL 1.1 |
| **Lemonada** | soft rounded | friendly product, onboarding | OFL 1.1 |
| **Amiri** | Naskh, classical, bookish | editorial, quotes, religious text | OFL 1.1 |
| **Noto Naskh Arabic** | Naskh, neutral | body where Naskh is expected | OFL 1.1 |
| **Scheherazade New** | traditional Naskh, tall | long traditional text | OFL 1.1 |
| **Aref Ruqaa** | Ruqaa calligraphy | one decorative line, never body | OFL 1.1 |
| **Gulzar** | Nastaliq-leaning, poetic | Urdu-flavoured display, poetry | OFL 1.1 |
| **Qahiri** | kufi, historical | a single archival-feeling headline | OFL 1.1 |
| **Vazirmatn** | open, engineered, variable | Persian-first UI that also sets Arabic | OFL 1.1 |
| **Estedad** | open, modern, variable | Persian/Arabic product UI | OFL 1.1 |

Rules that come with the table:

- **Body Arabic is never a display face.** Lalezar, Rakkas, Marhey, Baloo Bhaijaan 2, Aref Ruqaa and Qahiri are one-line faces. At 16px they are unreadable.
- **The body face carries Latin too** when you can. IBM Plex Sans Arabic, Cairo, Almarai, Tajawal, Alexandria and Rubik all ship Latin, which keeps a bilingual page on one rhythm.
- **Naskh for reading, kufi for structure.** A Naskh body with a kufi heading is the safest Arabic pairing there is.
- **Two Arabic families maximum,** same as Latin. One body, one display.

## خط ثمانية (Thmanyah)

`https://font.thmanyah.com/` - the typeface Thmanyah (ثمانية) uses in its own media, released for everyone. Three styles ship in the family: a sans, a serif display and a serif text.

**The licence, as the official page states it** (`ask.thmanyah.com`, updated 21 Oct 2026):

| Allowed | Not allowed |
| --- | --- |
| Personal projects, commercial projects, websites and apps, print, billboards | Modifying or renaming the font, republishing it as a new font, claiming you designed it, **redistributing, uploading or hosting it for download**, making the font files available to others on their own, using the Thmanyah name or brand in a way that suggests endorsement |

What that means for this skill, in practice:

1. **Use it on a site.** Websites and apps are explicitly allowed, so serving the woff2 to render your own pages is inside the grant.
2. **Never commit it to a repo, never put it in a `fonts/` folder that ships, never host it as a download, never pass the file to someone else.** Those are the exact things the licence forbids. A public GitHub repo with the font file in it is a redistribution.
3. **The download is gated by email** on the official page. You cannot fetch it programmatically, and you must not work around that.
4. **Ask the user to download it themselves** from `font.thmanyah.com` if they want it, then keep the files local to the project.
5. **Note it in the report:** "خط ثمانية مستخدم بترخيصه، والملفات مش في الريبو".

Do not repeat the claim that Thmanyah is OFL. Some third-party mirrors and NPM packages ship an OFL `LICENSE` file next to the font; the publisher's own terms are the ones above, and they are narrower. When a mirror and the publisher disagree, the publisher wins.

## Latin, the short list

Same verification: every family below is OFL 1.1 per the `google/fonts` repository, except the Fontshare block which is ITF Free Font Licence.

| Family | Character | Best for |
| --- | --- | --- |
| **Inter** | the neutral default | UI, body, everything |
| **Inter Tight** | tighter, display-leaning | big headlines, editorial-dark |
| **Geist** | Vercel's, technical | product UI, docs |
| **Manrope** | soft geometric | soft-product display |
| **Plus Jakarta Sans** | friendly geometric | consumer products |
| **Schibsted Grotesk** | editorial grotesque | media, publishing |
| **Familjen Grotesk** | slightly quirky | brand-leaning product |
| **Onest** | modern, compact | dense UI |
| **Figtree** | clean, round | pricing, cards |
| **Work Sans** | neutral, wide range | studio-swiss body |
| **DM Sans** | geometric, low contrast | light marketing |
| **Archivo** | sturdy, wide | tables, data |
| **Space Grotesk** | technical, distinctive | studio-swiss display, dev tools |
| **Sora** | geometric, futuristic | AI, infra products |
| **Outfit** | clean geometric | pop-color display |
| **Syne** | eccentric, wide | one loud line |
| **Unbounded** | very wide, bold | display only |
| **Bricolage Grotesque** | variable, characterful | editorial display |
| **Anton / Bebas Neue / Oswald** | condensed poster faces | one-line statements, never body |
| **Instrument Serif** | high-contrast serif | atelier-serif display |
| **Fraunces** | soft, wonky serif | pop-color soft accent |
| **EB Garamond** | classical book serif | editorial body |
| **Playfair Display** | high-contrast editorial | magazine headlines |
| **Libre Baskerville** | sturdy transitional | long reading |
| **Cormorant Garamond** | light, elegant | luxury display |
| **Newsreader** | text-first serif | articles, docs |
| **DM Serif Display** | display serif | one headline |
| **Bodoni Moda** | fashion contrast | luxury display |
| **Lora** | warm serif | blogs, essays |
| **Geist Mono** | technical mono | metadata, numbers, code |
| **JetBrains Mono** | developer mono | code, labels |
| **IBM Plex Mono** | neutral mono | labels, tables |
| **Chivo Mono** | sturdy mono | retro-pixel labels |
| **Space Mono** | quirky mono | small doses |
| **Jersey 10** | pixel display | numerals, badges (retro-pixel) |
| **Bagel Fat One** | fat rounded display | one loud word (retro-pixel) |

### Fontshare (ITF Free Font Licence)

Free for personal and commercial use, including websites, apps and print. The ITF FFL is not OFL: it is proprietary freeware, you may not redistribute the font files as a font, and you may not modify and resell them. Check `https://www.fontshare.com/licenses/itf-ffl` before shipping; the terms were version 2.0 on 17 Aug 2026.

| Family | Character | Best for |
| --- | --- | --- |
| **Satoshi** | geometric, sharp | modern product UI |
| **General Sans** | neutral, wide | body in any register |
| **Switzer** | Swiss grotesque | editorial, studio |
| **Clash Display** | condensed display | headlines |
| **Clash Grotesk** | quirky grotesque | brand display |
| **Cabinet Grotesk** | wide, confident | headlines |
| **Zodiak** | serif with edge | editorial display |
| **Bespoke Serif** | warm serif | atelier pages |
| **Melodrama** | high-drama serif | one expressive line |
| **Tanker** | heavy display | posters |
| **Boska** | high-contrast serif | luxury |
| **Author** | humanist sans | long body |
| **Panchang** | wide geometric | display |

## The six presets, with fonts

Each preset ships a Latin stack; this is the Arabic + Latin + mono set that fits it, and the one to use when the page is bilingual:

| Preset | Arabic display | Arabic body | Latin | Mono |
| --- | --- | --- | --- | --- |
| editorial-dark | Alexandria | IBM Plex Sans Arabic | Inter Tight / Inter | JetBrains Mono |
| atelier-serif | Amiri or Thmanyah serif display | Almarai or Thmanyah serif text | Instrument Serif / Inter | IBM Plex Mono |
| studio-swiss | Changa | IBM Plex Sans Arabic | Space Grotesk / Work Sans | JetBrains Mono |
| soft-product | Alexandria | Readex Pro | Manrope / Inter | Geist Mono |
| pop-color | Baloo Bhaijaan 2 or Marhey | Cairo | Outfit / Inter | JetBrains Mono |
| retro-pixel | Lalezar or Rakkas | Almarai | Bagel Fat One / Manrope | Chivo Mono |

Two hard rules across all six:

- **The Arabic face is not a fallback.** Put it first in the stack, before the Latin family, or Arabic text renders in whatever the OS has.
- **Arabic gets no tracking and a taller line-height** (`references/arabic.md`). A Latin display face at -0.04em is correct; the same value on Arabic breaks the joins.

## Self-hosting, which is the default

- **Two families plus one mono, three files at most.** Every extra family is a render-blocking request.
- **woff2 only,** subset to the scripts you actually use (`fonttools pyftsubset`, or Google Fonts' own `text=` parameter for a tiny one-off).
- **`font-display: swap`** and a `preload` for the face used above the fold, nothing else.
- **`unicode-range` on the Arabic face** so a Latin-only visitor never downloads it.
- **Keep the licence file** next to the fonts: `OFL.txt` for Google families, the ITF licence for Fontshare, and for Thmanyah nothing shipped at all.
- **Self-host, do not hotlink.** A Google Fonts `<link>` sends every visitor's IP to Google and breaks a strict CSP (`references/security.md`). Fontshare's API is the same trade.

## The licence check, before the file lands

| Licence | You can | You must | You cannot |
| --- | --- | --- | --- |
| **OFL 1.1** (all Google Fonts here) | use commercially, embed, self-host, redistribute, modify | keep the copyright and licence file; rename a modified version if it has a reserved name | sell the font by itself |
| **ITF FFL** (Fontshare closed-source) | use commercially on sites, apps, print | keep the licence with the project | redistribute the font files, resell them, pass them on as a font |
| **Thmanyah** | use on personal and commercial projects, including websites and apps | download from the official page yourself | modify, rename, republish, redistribute, host for download, imply endorsement |
| **Anything else** (GE SS, 29LT, Boutros, TheSans Arabic, Söhne, Berkeley) | only what its EULA says | buy the licence per project | assume "found online" means usable |

A font found on a "free fonts" download site is not a licence. If the family is not on Google Fonts, Fontshare, or the foundry's own free page, it is commercial until the user produces a licence.

## Sources

- `https://fonts.google.com/faq` - all Google Fonts are open source, commercial use allowed, OFL most common, some Apache or UFL.
- `https://github.com/google/fonts` - per-family `ofl/`, `apache/`, `ufl/` directories; each of the 68 families above checked there on 30 Dec 2026.
- `https://www.fontshare.com/licenses/itf-ffl` - ITF Free Font License v2.0, 17 Aug 2026.
- `https://font.thmanyah.com/` and `https://ask.thmanyah.com/خط-ثمانية-للجميع` - the typeface and its terms, updated 21 Oct 2026.
- `https://fonts.google.com/metadata/fonts` - the family list used to confirm every name exists (1,961 families).
