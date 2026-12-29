# Security pass

A site built with this skill has no server, no database and no login of its own. That removes most of the web's classic attack surface and leaves three that matter: **the DOM, the third-party code you load, and the repository you publish from.** Test those three, in that order, before you call a page done.

One rule: **nothing from outside the page ever becomes markup, and nothing secret is ever in the page.**

This pass does not promise "no vulnerabilities". It promises that every well-known class in the list below was tested and either fixed or recorded as not applicable, with the evidence.

## What applies to a static site

Mapped to the OWASP Top 10:2025, which is the current list (read 29 Dec 2026):

| OWASP 2025 | On a static site | What you actually do |
| --- | --- | --- |
| A01 Broken access control | Mostly not applicable - there is nothing to access | Never fake a gate: a JS password on a public page is theatre, and a hidden section is in the HTML. If content is private, it is not on a public page |
| A02 Security misconfiguration | Applies | HTTPS only, no directory listing, no `.env` or `.git` published, a meta CSP, a referrer policy, no verbose error output |
| A03 Software supply chain failures | Applies, and it is the biggest one here | Pin every third-party version, add `integrity` to every CDN script, self-host fonts, check versions against OSV |
| A04 Cryptographic failures | Applies in one narrow form | No mixed content, no secrets in client code, no "encryption" hand-rolled in JS |
| A05 Injection | Applies as DOM XSS | Every value from a URL, storage or a third party is inserted as text, never as markup |
| A06 Insecure design | Applies | Say what the page is. A demo with fake numbers says so in the footer |
| A07 Authentication failures | Not applicable unless you add a provider | If you add OAuth, use the provider's own flow, never collect a password yourself |
| A08 Software and data integrity failures | Applies | SRI, pinned versions, no JSONP, no `document.write` of remote data, pinned GitHub Actions |
| A09 Logging and alerting failures | Applies weakly | Do not log user data to the console; no analytics by default |
| A10 Mishandling of exceptional conditions | Applies | Fail closed and quiet: a caught error shows a plain message, never a stack trace or a half-rendered page |

## The three surfaces

### 1. The DOM (DOM XSS)

The only injection that exists here: a value you did not write ends up parsed as HTML.

**Never** put these together with anything from `location`, `localStorage`, `document.referrer`, a `postMessage` payload, a third-party response, or a form field:

```js
el.innerHTML = value;          // parses HTML
el.outerHTML = value;
el.insertAdjacentHTML('beforeend', value);
document.write(value);
el.setAttribute('href', value); // javascript: URL
el.src = value;                 // javascript: / data: URL
new Function(value); eval(value);
setTimeout(value, 0);           // string form runs code
```

**Do** this instead:

```js
el.textContent = value;                          // text, always safe
const node = document.createElement('span');
node.textContent = value;
list.append(node);
```

Rules that make the DOM half of this pass mechanical:

- **Text goes in with `textContent`.** Markup you authored goes in with `<template>` cloned and filled by `textContent`.
- **URLs get a scheme allowlist,** not a blocklist: accept `https:`, `mailto:`, `tel:`, relative paths; reject everything else, `javascript:` and `data:text/html` included.
- **Attributes come from a fixed set.** Never build an attribute name from data.
- **`postMessage` needs an origin check on both ends.** Receiving: `if (event.origin !== 'https://expected.example') return;`. Sending: pass an explicit target origin, never `'*'` when the message carries anything.
- **Storage is untrusted input.** A value read from `localStorage` can be edited by anyone with devtools, and it re-enters your page on the next load.
- **Query parameters are untrusted input.** `?q=`, `?ref=`, `?plan=`: read, validate against a known set, then write with `textContent`.
- **`target="_blank"` always carries `rel="noopener"`** (add `noreferrer` when the destination should not see the referrer).
- **Forms post only where you expect:** `action` on your own origin or a known endpoint, never built from a parameter.
- **Iframes get `sandbox` and a `title`.** No `allow-scripts allow-same-origin` pair on untrusted content, which together defeat the sandbox.
- **No inline handlers.** `onclick="..."` in markup is both a CSP blocker and an injection amplifier.

### The payload test

Type these into every input, and put each one in every query parameter, then confirm the page shows them as text and the console stays clean:

```
<img src=x onerror=alert(1)>
"><script>alert(1)</script>
javascript:alert(1)
' onmouseover='alert(1)
</script><svg onload=alert(1)>
data:text/html,<script>alert(1)</script>
{{7*7}}  ${7*7}  <%= 7*7 %>
```

Also: a 400-character value with no spaces, an empty value, and an emoji. If any of them renders as markup, executes, or breaks the layout, that is a High finding until fixed.

### 2. Third-party code and supply chain

- **Every external `<script>` and stylesheet is pinned and integrity-checked.** Exact version in the URL plus `integrity="sha384-..."` and `crossorigin="anonymous"`. A floating `latest` or a CDN URL without `integrity` is a High finding.
- **Self-host fonts and icons.** A Google Fonts stylesheet sends every visitor's IP to a third party; two `woff2` files in `assets/fonts/` cost nothing and remove the dependency.
- **No JSONP, no remote `document.write`, no remote script that reads cookies.** If a widget needs it, drop the widget.
- **`<link rel="preconnect">` is fine; `<script src>` from a domain you cannot pin is not.**
- **Check the versions you pinned** against `https://osv.dev/` and, when a `package.json` exists, run `npm audit --omit=dev`. An old jQuery or a stale icon library is a real CVE, not a style issue.
- **GitHub Actions, if any, pin by commit SHA,** not by tag. A tag is movable; a SHA is not.
- **No build step means no lockfile drift** - keep it that way, or commit the lockfile and audit it.

### 3. The repository and the deploy

- **Nothing secret in the repo, ever.** No `.env`, no API key, no token, no private key, no `secrets.json`. Anything in client code is public by definition: there is no "hidden" key in a static site.
- **No `.git`, `node_modules`, `.DS_Store`, `*.map` or internal notes in the published folder.** Source maps in production hand an attacker your source; internal notes hand them your plans.
- **Two-factor on the account that owns the repo,** and no personal access token in a shell history that gets committed.
- **HTTPS only,** and no `http://` asset left to trigger mixed content.
- **Directory listing off** (the default on Pages, Netlify and Cloudflare Pages - verify it, do not assume).
- **If a commit with a secret ever landed, rotate the secret.** Deleting the commit does not un-publish it; assume it was read.

## Headers you can and cannot set

A static host decides this, and it changes what you can promise:

| Header | GitHub Pages | Netlify / Cloudflare Pages | Meta tag fallback |
| --- | --- | --- | --- |
| `Content-Security-Policy` | Cannot set | `_headers` file | `<meta http-equiv="Content-Security-Policy">` - works, but `frame-ancestors`, `report-uri` and `sandbox` are ignored |
| `X-Content-Type-Options` | Cannot set | `_headers` | none |
| `Referrer-Policy` | Cannot set | `_headers` | `<meta name="referrer" content="strict-origin-when-cross-origin">` |
| `Strict-Transport-Security` | Sent by the host | `_headers` | none (HSTS is header-only) |
| `X-Frame-Options` / `frame-ancestors` | Cannot set | `_headers` | none - clickjacking protection needs a header |

So: **on GitHub Pages, add the meta CSP and the meta referrer policy, and say in the report which protections the host does not allow.** Do not claim clickjacking protection you cannot deliver.

A CSP that works for a site built by this skill (no inline script, no inline style, self-hosted fonts):

```html
<meta http-equiv="Content-Security-Policy" content="default-src 'self'; img-src 'self' data:; style-src 'self'; script-src 'self'; font-src 'self'; connect-src 'self'; base-uri 'none'; form-action 'self'; object-src 'none'">
<meta name="referrer" content="strict-origin-when-cross-origin">
```

If the page cannot run under it, that is a finding, not a reason to add `'unsafe-inline'`. The usual cause is an inline `<style>` or an inline handler, which `clean-code.md` already bans.

## Privacy, which is part of this pass

- **No analytics, pixels or third-party fonts by default.** Each one is a data transfer you have to be able to justify.
- **A form endpoint is a promise.** If the form posts to a third party, name it on the page, and never collect more than the page needs.
- **No real personal data in a demo.** Invented names, invented numbers, and a footer that says so.
- **`autocomplete` on anything sensitive,** and no `value` prefilled with anything personal.

## How to test it, in order

1. **Static scan.** Copy `assets/security-scan.sh` into the project root and run `bash security-scan.sh .`. It greps for the sink patterns, unpinned CDN scripts, mixed content, inline handlers, secret-shaped strings, source maps and missing CSP. Fix everything it lists, or write down why it does not apply.
2. **Payload test in the browser.** Run the payload list through every input and query parameter at 390px, watching the console. Any execution is High.
3. **Console and network.** Zero console errors, zero 404s, no request to a domain you did not intend, no token in a URL.
4. **Headers and transport.** Load the deployed page, open devtools, read the response headers, and record which of the table above you actually got. Confirm the padlock and no mixed-content warning.
5. **Dependencies.** `npm audit --omit=dev` if there is a `package.json`; otherwise check each pinned CDN version on `osv.dev`.
6. **Repo check.** List what is published: no `.git`, no `.env`, no `*.map`, no notes. Confirm 2FA on the account.

## The findings report

Every pass ends with this table, in the reply or in a file. No table, no pass.

| Severity | Finding | Where | Fix | Verified |
| --- | --- | --- | --- | --- |
| High | `?q=` reflected with `innerHTML` | `assets/js/filters.js:42` | `textContent` | yes, payload renders as text |
| Medium | CDN script without `integrity` | `index.html:88` | self-hosted, pinned | yes, no third-party request |
| Low | no meta CSP | `index.html` head | added the policy above | yes, page runs clean |

Severity: **High** = code execution, data exposure or a secret published. **Medium** = a protection missing that the host could deliver. **Low** = hardening with no exploit path today.

Never report a pass as "secure" or "zero vulnerabilities". Report what was tested, what was found, what was fixed, and what the host makes impossible.

## The gate

Any one of these and the page does not ship:

- `innerHTML` (or `insertAdjacentHTML`, `document.write`, `eval`, `new Function`) fed by anything the page did not author.
- A `javascript:` or `data:text/html` URL built from data.
- An external script or stylesheet without `integrity`, or a floating version.
- A secret, token or private key anywhere in the repo.
- `.env`, `.git`, `*.map` or internal notes inside the published folder.
- A form posting to an endpoint built from a parameter.
- A "private" area on a public page, or a JS password gate.
- A page claiming protections its host cannot set.

## Self-audit

1. Does any value from the URL, storage or a third party reach `innerHTML`?
2. Did every payload in the list render as text?
3. Is every external script pinned and integrity-checked?
4. Are the fonts self-hosted?
5. Is there any secret, `.env`, `.map` or note in the published folder?
6. Is the meta CSP present, and does the page still run?
7. Did I record which headers the host cannot set?
8. Is 2FA on the account that owns the repo?
9. Does any page promise privacy or security it does not have?
10. Is the findings table filled in, with the fixes marked verified?
