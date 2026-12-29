# Motion

Motion in this look is short, eased-out and quiet. You should feel the page settle, not watch it perform.

## Measured values from live sites

| Site | Easing | Durations |
| --- | --- | --- |
| Vercel | `cubic-bezier(.32,.72,0,1)`, `cubic-bezier(.16,1,.3,1)`, `cubic-bezier(.4,0,.2,1)` | .1s, .15s, .2s, .3s, .5s, 1s |
| Raycast | `cubic-bezier(.23,1,.32,1)`, `cubic-bezier(.4,0,.22,.96)` | .15s, .18s, .4s |
| Resend | `cubic-bezier(.4,0,.2,1)`, `cubic-bezier(.22,1,.36,1)`, `cubic-bezier(.36,.66,.6,1)` | .15s, .2s, .3s, .36s, .5s |
| Cal.com | `cubic-bezier(.22,1,.36,1)`, `cubic-bezier(.2,.8,.2,1)` | .1s, .15s, .2s, .3s, .5s |

The two easings that carry the whole style: `--ease-out-quint: cubic-bezier(.22,1,.36,1)` for entrances, `--ease-standard: cubic-bezier(.4,0,.2,1)` for hovers and state changes.

## The table

| Move | Property | Duration | Easing | Delay |
| --- | --- | --- | --- | --- |
| Section entrance | `opacity 0->1`, `translateY(16px)->0` | 600ms | `--ease-out-quint` | 0 |
| Stagger children | same | 600ms | `--ease-out-quint` | 60-80ms each |
| Headline line reveal | `translateY(110%)->0` inside `overflow:hidden` | 700-900ms | `--ease-out-quint` | 90ms each line |
| Card hover | `translateY(-4px)`, border brighten | 200ms | `--ease-standard` | 0 |
| Button hover | background lighten, arrow `translateX(4px)` | 150ms | `--ease-standard` | 0 |
| Nav solidify | background + blur | 250ms | `--ease-standard` | 0 |
| Image scale on hover | `scale(1)->1.03` | 400ms | `--ease-out-quint` | 0 |
| Marquee | `translateX(0)->(-50%)` linear infinite | 30-60s | linear | 0 |
| Accordion / expand | `grid-template-rows 0fr->1fr` | 300ms | `--ease-standard` | 0 |

Anything over 900ms feels slow; anything under 120ms feels like a glitch. Hovers never move more than 6px.

## Reveal code

```css
[data-reveal] { opacity: 0; transform: translateY(16px); }
[data-reveal].is-in {
  opacity: 1; transform: none;
  transition: opacity .6s var(--ease-out-quint), transform .6s var(--ease-out-quint);
  transition-delay: calc(var(--i, 0) * 70ms);
}
@media (prefers-reduced-motion: reduce) {
  [data-reveal] { opacity: 1 !important; transform: none !important; transition: none !important; }
  * { animation-duration: .001ms !important; animation-iteration-count: 1 !important; }
}
```

```js
const io = new IntersectionObserver((entries) => {
  entries.forEach((e) => { if (e.isIntersecting) { e.target.classList.add('is-in'); io.unobserve(e.target); } });
}, { rootMargin: '0px 0px -10% 0px' });
document.querySelectorAll('[data-reveal]').forEach((el, i) => {
  el.style.setProperty('--i', el.dataset.stagger ? i % 6 : 0);
  io.observe(el);
});
```

Set `data-stagger` on a group's children so each child takes its index as `--i`. Reveal once, never re-run on scroll back.

## Rules

- Animate `transform` and `opacity` only. Never `height`, `top`, `width` or `filter` on scroll.
- One entrance per section. A section that animates four different ways is noise.
- Nothing animates above the fold after 1.2s; the page must be readable immediately.
- No scroll-jacking, no parallax that moves text, no cursor followers on content pages.
- Never animate a delay longer than 400ms on anything a user is waiting to read.
- The reduced-motion block is mandatory, not optional.
