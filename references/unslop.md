# Unslop

Generated work converges on the average of what the model has seen. The result is rarely ugly. It is **unchosen**: a gradient nobody picked, a sentence shape nobody meant, three cards because three is what the template had.

This reference is the anti-default pass. Run it after the page is built and before it ships. It merges the published unslop skills (credited in `sources.md`) with what this skill already knows about type, colour and Arabic.

## The one rule

A tell is evidence of a default nobody chose. It is not proof a model wrote it, and it is not automatically wrong.

So: fix, never accuse. In your report, say what is generic and what to do instead. Never write "this looks AI-generated" to the person who asked for it.

## The visual tells

| Tell | Why it reads as a default | Fix, with values |
| --- | --- | --- |
| Purple-to-cyan or indigo-to-pink gradient text on the hero | The single most produced look of the last three years | Solid ink on the surface. Accent on one action or one word |
| `#0F172A` slate background with blurred neon blobs behind cards | Tailwind's default dark palette, unchanged | A chosen near-black (`#0B0B0C`-`#111214`) with 1px `rgba(255,255,255,.08)` borders and one radial glow, or none |
| `backdrop-blur` glass cards on ordinary content | Glass is for overlays, not for content | Solid or one step lighter than the surface, separated by hairlines |
| Centred `✨ Introducing 2.0` pill → gradient headline → two buttons → three icon-in-circle cards | The SaaS template, in that exact order | Left-aligned editorial hero, or a split with the product itself, or one figure at display size |
| Every item in a `rounded-2xl` card with `shadow-lg` and `hover:scale-105` | Cards used as a rhythm instead of a decision | Hairline-divided rows, or a grid with tonal steps. Hover is a 150ms colour change, never a scale |
| Lucide/Heroicons in pastel circles, or emoji as UI icons | Icons standing in for meaning | Consistent 1.5px-stroke icons at text size, or typographic numerals (01, 02, 03) |
| Inter everywhere, unstyled, with loose hero tracking | The default font stack of the internet | A chosen pair (see `type.md`), display tracking `-0.02em` to `-0.045em`, `tabular-nums` for figures |
| "Acme Corp", "Sarah Chen", "TechFlow", "99.99% uptime", "10x faster" | Placeholder data left in the deliverable | Real names, real units, real timestamps, or a marked gap |
| A green dot and "LIVE" on everything | Status decoration | Reserve status pills for things that are actually live and actually checked |
| Three equal cards for every feature set | The model's idea of "features" | Bento with mixed spans, a list with numbers, or one big feature and two small |
| A right-hand definition list beside the hero headline because the column was empty | Filling space instead of deciding | Leave it empty. Open space next to a headline is a decision, not a defect |
| Scroll-jacking, cursor followers, everything fading in | Motion as proof of effort | One entrance per section, 500-700ms, transform and opacity only (see `motion.md`) |

## The copy tells

Same rule: each one is a default, not a crime.

| Tell | Example | What to write instead |
| --- | --- | --- |
| Trailing `-ing` clauses that add no fact | "…, highlighting the importance of speed" | Delete the clause, or state the fact it was hiding |
| AI vocabulary | delve, crucial, pivotal, vibrant, leverage, streamline, robust, seamless, foster, empower, elevate, underscore, testament, landscape, showcase | The plain word: use, fix, set up, strong, fast |
| "Not just X, but Y" | "Not just a dashboard, but a workspace" | State the point once |
| Forced triples | three adjectives, three benefits, three examples | One, or two, or five |
| Synonym cycling | meeting → session → engagement | Pick one word and repeat it |
| "Serves as", "stands as", "boasts", "features" | "The panel serves as a control surface" | "is" or "has" |
| Vague attribution | "Experts recommend", "studies show" | Name the source or delete the claim |
| Filler openers | "In today's fast-paced world", "It's important to note that" | Start at the fact |
| Chatbot residue | "I hope this helps", "Let me know if you need anything else" | Nothing |
| Hedge stacking | "may potentially help to improve" | One hedge at most |
| Abstract metaphors | flywheel, north star, substrate, harness, paradigm | The concrete noun |
| Em dashes used as commas | "fast — and cheap" | A period, or a comma |

House rules for this skill's copy are the same as the writing guidelines: sentence case, straight quotes, no decorative emoji, one idea per sentence, active voice, numbers over adjectives.

## The Arabic tells

An Arabic page can be unslopped and still read as translated. These are the ones that give it away:

| Tell | Fix |
| --- | --- |
| Letter-spaced Arabic (someone copied a Latin `tracking-wide`) | `letter-spacing: 0` everywhere (`arabic.md`) |
| Fake capitals or italics on Arabic | Weight and colour for emphasis |
| Marketing translated literally: "أطلق العنان لإمكاناتك", "ارتقِ بتجربتك", "حلول متكاملة", "في عالم اليوم سريع الخطى" | Say what the thing does: "بيجمع محاضراتك في مكان واحد" |
| Latin words dropped in without a reason ("نظامنا الـseamless") | The Arabic word, or the Latin term only when it is the term people actually use |
| Emoji as section icons (🚀 ✨ 💡) | Typographic numerals or one drawn icon set |
| Numbers in two systems on one page | One system, everywhere (`arabic.md`) |
| A centred paragraph of five lines | Start-align body copy, two lines maximum for centred text |
| The same Kufi heading on every Arabic site | Pick a family for the product, not for "Arabic websites" (`arabic.md` lists nine, all free) |

## The direction step

A fix list produces a different template. A direction produces a design. Before rewriting, write five lines:

1. **Subject.** What is this, who uses it, when, in what state of mind.
2. **Material world.** What does the subject's real world look like? A nursing platform lives among handouts, highlighters and exam halls. A payments tool lives among receipts and statements. Colour, texture and type come from there, not from a palette site.
3. **Palette with roles.** 4-6 named colours: ground, surface, ink, muted, signal. Not "primary/secondary".
4. **Faces.** Which family does what.
5. **The one signature detail** the page gets, and what you are deliberately refusing.

If a choice in that plan has no source in line 2, it came off a list. Start again.

## The anti-default gate

For every line of the plan, ask: *would I have arrived here for any similar page?* If yes, change it and say what changed.

Then check the four exhausted combinations by name: cream plus terracotta, near-black plus acid green, emerald on white, and the standard SaaS chrome. Any of them can be right for a specific brand. None of them is right by default.

If the brand already fixes a colour, the palette is settled and the gate applies to layout, type, density and the signature detail instead. A brand colour is never why a page looks generated.

## The hero

More slop lands here than anywhere else.

- One protagonist. Not a headline and a facts table and a screenshot. One subject, everything else subordinate.
- Evidence beats assertion. A number the reader can check outranks a sentence they have to believe.
- The best number is usually the one the client would rather hide ("one in five scoping weeks ends with us saying don't build it"). Ask for it; it is rarely in the brief.
- Do not fill the right column because it is empty.
- Without icons or imagery, weight has to come from real content at display size. If the subject has nothing that carries it, the hero is type and space, and that is finished, not unfinished.
- Whatever leads the hero sets the contract: lead with a number and every section below pays in numbers.
- Compose at 390px first. A two-column hero becomes a stack on a phone, and the stack order is the reading order.

## The render pass

Most "looks amateur" findings come from six habits. Build them in:

- Never a fixed height on a text container. `min-height`, always.
- Flex and grid children get `min-width: 0`, or one long word scrolls the page sideways.
- `overflow-wrap: anywhere` on anything that can hold a URL, an email, an id or a figure.
- Repeated cards: make the card a column flex and the body `flex: 1`, so footers line up.
- Check contrast against the colour actually painted, not the token you intended. A translucent foreground over a tinted surface is not the value in the file.
- Hit areas 24px minimum on the short side, from padding, not from a bigger font.
- Test at 390, 768 and 1280. One width proves nothing.

## The pass, in order

1. **Audit** the page against the tables above. Group findings P0 (breaks the look or the claim), P1 (reads as default), P2 (a judgment call).
2. **Direction** five lines, plus what the gate changed.
3. **Rewrite** only what the findings justify. If the page is already strong, make the few cuts it needs and stop.
4. **Verify** at three widths, with reduced motion on, and with the images removed (does the hierarchy survive?).
5. **Report** what was generic and what you changed. Never "this was AI".

## The ten-point self-audit

- [ ] One accent, and it is not purple-to-cyan.
- [ ] No card carries a shadow and a scale on hover.
- [ ] No emoji icon, no sparkle icon outside an AI action.
- [ ] The hero has one protagonist.
- [ ] Every number on the page is real, or marked as a placeholder.
- [ ] No trailing `-ing` clause, no "not just X but Y", no forced triple.
- [ ] Arabic: no tracking, no fake caps or italics, no translated clichés.
- [ ] Nothing scrolls sideways at 390.
- [ ] Contrast measured against the painted colour.
- [ ] The direction plan exists and each line traces to the subject.
