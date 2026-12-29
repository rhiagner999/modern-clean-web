# Clean code

The page you hand over is source, not a screenshot. Someone will open these files in three months, change one price, and expect nothing else to move. Clean code is what makes that true.

One rule: **a stranger finds the line to change in one search, and can delete any block without breaking another one.**

`unslop.md` is about the output looking chosen. This file is about the source being changeable. Both passes run before you ship.

## Operating stance

1. **Preserve behaviour.** A cleanup that changes what the page does is a rewrite in disguise. If the fix needs a behaviour change, say so and do it separately.
2. **The project wins.** Existing conventions, formatter, linter and naming beat any rule in this file. Follow the codebase you joined.
3. **Boy Scout, not bulldozer.** Leave the file you touched a little cleaner. Do not reformat the whole site because you were in one section.
4. **Small honest diffs.** One concern per change, so a wrong one is easy to undo.
5. **Verify before you call it clean.** Console clean, links 200, three widths re-rendered. "Looks fine" is not a check.

## Names

A name is the cheapest documentation there is. It either removes the need for a comment or creates one.

| Weak | Better | Why |
| --- | --- | --- |
| `--c1`, `--c2` | `--ink`, `--ink-2`, `--accent` | Semantic names survive a palette change |
| `.wrapper2` | `.hero`, `.proof-strip` | Names the thing, not its position in a stack |
| `.box`, `.container-inner` | `.plan-card`, `.bento` | `box` fits every element, so it describes none |
| `function go()` | `function toggleBilling()` | Verb + object: what changes |
| `function handle()` | `function onFilterChange()` | Says which event and what it does |
| `d`, `t`, `x` | `daysLeft`, `total`, `index` | Single letters cost a reader a re-read |
| `data1`, `items2` | `plans`, `communities` | Numeric suffixes mean the author ran out of thought |
| `misc.js`, `utils.js` | `filters.js`, `pricing.js` | A dumping ground becomes unmaintainable first |
| `nav` / `navbar` / `menu` | one of them, everywhere | Two words for one thing reads as two things |

Rules:

- **Intention-revealing.** The name says what it holds or does, not what type it is.
- **No disinformation.** Never `planList` for an object keyed by id, never `isActive` for something that can be `'pending'`.
- **One concept, one word.** Pick `card` or `tile` and keep it, in CSS, JS and copy.
- **Pronounceable and searchable.** You will grep it at 2am.
- **Abbreviations allowed:** `nav`, `btn`, `img`, `href`, `src`. Everything else spells it out.
- **Booleans read as questions:** `isOpen`, `hasAccess`, `canEdit`. Not `open`, not `access`.
- **Plurals mean collections.** `plan` is one object, `plans` is an array. No `planList` wrapping `plan`.

## Files and structure

One file, one job. A static site in this style needs no build step, so the structure is the architecture:

```
index.html
pricing.html
assets/
  css/
    tokens.css        every value, nothing else
    base.css          reset, elements, typography, focus
    components.css    nav, buttons, cards, forms, footer
    pages.css         per-page blocks, one section per page
  js/
    app.js            nav, theme, reveal - every page
    pricing.js        billing toggle and totals
    filters.js        directory filter
  img/               hero.avif, hero@2x.avif, shots/
```

- **tokens.css is the only file with raw values.** Everything else uses `var(--...)`.
- **Cascade order is fixed** and the same on every page: tokens, base, components, pages.
- **Page-specific CSS goes in `pages.css`** under a comment naming the page, never inline in the HTML.
- **Scripts load with `defer`,** one file per concern, `type="module"` when you want scope.
- **No file over ~300 lines.** Past that, the file has more than one job.
- **Assets are grouped by kind,** not by page: all images in `img/`, not `pricing-img/`.
- **No generated junk in the repo:** no `.DS_Store`, no `copy of`, no `old/` folder. Git remembers; the folder does not need to.

## HTML

Semantics are free accessibility and free SEO. Write them instead of divs.

- **One `<h1>` per page.** Heading levels step down, never skip (`h2` then `h3`, not `h2` then `h4`).
- **Landmarks:** `<header>`, `<nav>`, `<main>`, `<section>`, `<footer>`. One `<main>`.
- **A link navigates, a button acts.** `<a href>` for pages and anchors, `<button type="button">` for toggles. Never a `div` with a click handler, never `<a href="#">` as a button.
- **Every input has a `<label for>`.** Placeholders are not labels; they vanish on typing.
- **`alt` says what the image means,** or `alt=""` when it is decoration. Never `alt="image"`.
- **`<html lang="ar" dir="rtl">`** for Arabic. Set `dir` on the container of any Latin run inside RTL copy.
- **No inline `style="..."` and no `onclick="..."`.** Both are the one place you will forget to change.
- **Lists are lists:** nav items, feature lists and footers are `<ul>/<li>`, not a stack of `<div>`.
- **`<table>` for tabular data,** with `<th scope>`. A grid of divs is not a table.
- **Wrap Latin words and numbers in `<bdi>`** inside Arabic sentences, or the bidi algorithm reorders them.
- **State in attributes, not classes only:** `aria-expanded`, `aria-current="page"`, `aria-pressed`, `hidden`. The visual state follows the real state.
- **No `<br>` for spacing.** No `&nbsp;` chains for layout.

## CSS

- **Tokens or nothing.** Raw hex, raw px and raw ms appear only in `tokens.css`.
- **No `!important`.** One documented exception: a `.sr-only`-style utility that must beat a component rule. If you reach for a second one, the specificity is wrong.
- **Flat specificity: one class per rule.** No ID selectors, no `div.card .title span`. If a rule will not win, rename the block.
- **Nesting depth 2 at most,** and only for a state or a child (`&:hover`, `& .card__title`).
- **No magic numbers.** `margin-top: -37px` is a bug with a screenshot. If a value appears three times, it is a token.
- **Use the ladders.** Spacing from the 4px ladder, type from `type.md`, radii from `color.md`. Eyeballed `13px` is how a page stops matching itself.
- **`clamp()` before media queries** when only a value changes. Media queries when the layout changes.
- **Media queries at the end of the component they affect,** not collected in a pile at the bottom of the file.
- **Logical properties for RTL:** `margin-inline-start`, `padding-block`, `inset-inline`. No `left`/`right` in a bilingual file.
- **No dead rules.** CSS that matches nothing ships forever. Delete it, or find the element it was for.
- **`min-width: 0` on flex and grid children** that hold text, or the child refuses to shrink.
- **One block per component,** with a one-line comment header. Alphabetical is optional; grouping by component is not.
- **`prefers-reduced-motion` in the same file as the animation,** not a separate global override someone will delete.
- **No `@import` chains.** Link the stylesheets in order.
- **No reset soup.** One reset, once, in `base.css`.

## JavaScript

- **Small functions.** A function over ~20 lines is doing two jobs; split it and name both halves.
- **One level of abstraction.** A handler reads as a list of steps; the details live one call down.
- **Guard clauses over nesting.** Return early for the empty case, then write the happy path flat.
- **`const` by default, `let` when it changes, never `var`.**
- **Named handlers,** `addEventListener('click', toggleBilling)`. An anonymous 20-line inline handler cannot be tested or removed.
- **State in one place.** One object or a few module-level variables, one render function per view. Do not scatter truth across the DOM.
- **Read the DOM through `dataset`,** not by parsing text or indexing a NodeList. `data-plan-id` beats `plans[3]`.
- **`textContent` to write text, `innerHTML` only for markup you built,** never for user or remote strings.
- **Event delegation** on a container for lists, so a filtered-out card cannot leave a dead listener behind.
- **No `console.log` in the shipped file.** No `debugger`, no commented-out experiments.
- **No global leakage.** `type="module"`, or one IIFE with everything inside.
- **`AbortController` or a single init** instead of listeners that pile up on re-render.
- **No framework for 30 lines.** If plain DOM does it, plain DOM ships lighter and reads shorter.
- **Fail visibly in development, quietly in production.** Never swallow an error with an empty `catch`.

## Duplication and abstraction

- **Three strikes.** Write it twice if you must; extract on the third. Two copies are cheaper than a wrong abstraction.
- **One source of truth for data.** The plans array feeds the pricing cards, the toggle totals and the JSON-LD. Not three literals.
- **`<template>` for repeated markup,** cloned and filled. Not string concatenation with `${}` inside a loop.
- **Extract a function when you can name it without "and".** `formatPrice` is a function; `formatPriceAndApplyDiscount` is two.
- **Duplicated CSS block with one value different?** That is a modifier class or a custom property, not a second copy.
- **A section copied from another page keeps its copy.** Rewrite the words, or the page says the same thing twice.

## Comments

- **Explain why, not what.** `/* keeps the sticky nav from covering the anchor */` earns its line. `/* set colour to red */` does not.
- **A comment that restates the code is a rename you did not do.** Delete it and fix the name.
- **No lying comments.** A stale comment is worse than none; update it in the same commit or remove it.
- **Section headers in long files** are useful: one line, `/* ---- pricing table ---- */`.
- **TODO needs an owner and a reason:** `/* TODO(mohammed): replace with real counts once the API ships */`.
- **No commented-out code.** Git keeps it. A block of `/* ... */` old markup is noise the next reader has to judge.
- **No comment as an excuse for a mess.** If the block needs a paragraph to explain, the block is wrong.

## Numbers, states and edges

- **Every repeated value is a token.** Nav height, section rhythm, card padding: one place each.
- **Design the empty state.** A filter with no matches, a list with zero items, a missing image, a 200-char product name. These are the states that break a page in front of a client.
- **Long text is the default case,** not the edge: German compound nouns, Arabic without spaces, a URL in a table cell.
- **JS off:** content is visible without it. Reveal animations start hidden only when JS is there to un-hide them (`.js` class on `<html>`).
- **No silent failure.** A form that does nothing on submit is worse than one that says "not connected yet".
- **Boundaries are explicit:** a value that can be missing is checked once, where it enters, not in five places downstream.

## The refactor pass

Run in this order. Each step is smaller than the one before it feels like it should be.

1. **Delete.** Dead CSS, commented-out markup, unused variables, the `misc.js` that nobody imports.
2. **Rename.** The weak names from the table, applied everywhere in one pass.
3. **Extract.** The third repetition, the 40-line function, the copy-pasted section.
4. **Flatten.** Nesting, specificity, `!important`, media-query piles.
5. **Tokenise.** The magic numbers, the raw hex, the duplicated duration.
6. **Verify.** Console, links, three widths, keyboard, reduced motion. Then diff and read your own diff.

## The gate

Any one of these in the source means the page is not finished, even if it looks right:

- `.wrapper2`, `.box`, `.container-inner` in the markup.
- A `div` with a click handler, or `<a href="#">` acting as a button.
- `style="..."` or `onclick="..."` in HTML.
- `!important` outside the one documented utility.
- A raw hex or raw px outside `tokens.css`.
- A magic number with a minus sign and no explanation.
- A function you cannot describe without "and".
- A commented-out block, or `console.log` in a shipped file.
- Two ways to do the same thing in the same file (two toggles, two reveal implementations).
- CSS that matches nothing, or a file nobody imports.

## Self-audit

1. Can I find the line to change a price with one search?
2. Is there a raw value outside `tokens.css`?
3. Does every `div` that behaves like a control have a real `<button>` or `<a>` behind it?
4. Does any function do two jobs?
5. Is any block duplicated a third time?
6. Is any comment restating the code, or lying?
7. Does the empty state exist and look intentional?
8. Is there dead code, commented-out markup, or a debug log left?
9. Does the page work with JS off and with reduced motion on?
10. Did I read my own diff before saying it was clean?
