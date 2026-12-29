#!/usr/bin/env bash
# security-scan.sh - static checks for a site built with the modern-clean-web skill.
#
#   bash security-scan.sh [root]        # default root: .
#
# Reads only. Prints findings as HIGH / MEDIUM / LOW with file:line.
# Exit code 1 means at least one HIGH finding is open.
#
# This is step 1 of references/security.md. It cannot see runtime behaviour:
# the payload test in a browser and the header check on the deployed page still run.

set -uo pipefail

ROOT="${1:-.}"
HIGH=0
MED=0
LOW=0

FILES=(-name '*.html' -o -name '*.css' -o -name '*.js' -o -name '*.mjs' -o -name '*.json' -o -name '*.svg' -o -name '*.webmanifest')

scan() { # scan <level> <label> <extended-regex>
  local level="$1" label="$2" pattern="$3" out
  out=$(find "$ROOT" -type f \( "${FILES[@]}" \) -print0 2>/dev/null \
    | xargs -0 grep -InE "$pattern" 2>/dev/null \
    | grep -v 'security-scan.sh' | head -30)
  if [ -n "$out" ]; then
    printf '\n[%s] %s\n%s\n' "$level" "$label" "$out"
    case "$level" in
      HIGH) HIGH=$((HIGH + 1)) ;;
      MEDIUM) MED=$((MED + 1)) ;;
      *) LOW=$((LOW + 1)) ;;
    esac
  fi
}

printf 'security scan: %s\n' "$(cd "$ROOT" && pwd)"

# ---- 1. DOM sinks -----------------------------------------------------------
scan HIGH  "innerHTML / outerHTML / insertAdjacentHTML - only safe with markup you authored" \
  '\.(inner|outer)HTML[[:space:]]*=|insertAdjacentHTML'
scan HIGH  "document.write" 'document\.write[[:space:]]*\('
scan HIGH  "eval / new Function / string setTimeout - runs text as code" \
  '(^|[^.[:alnum:]_])(eval|Function)[[:space:]]*\(|setTimeout[[:space:]]*\([[:space:]]*[`"'"'"']'
scan HIGH  "dangerouslySetInnerHTML (React)" 'dangerouslySetInnerHTML'
scan HIGH  "javascript: or data:text/html URL in markup" \
  '(href|src|action)[[:space:]]*=[[:space:]]*["'"'"']?[[:space:]]*(javascript|data:text/html)'

# ---- 2. third-party code ----------------------------------------------------
scan MEDIUM "external script/style without integrity - pin it and add SRI" \
  '<(script|link)[^>]*(src|href)=["'"'"']https?://[^"'"'"']+["'"'"'][^>]*>'
scan MEDIUM "unpinned CDN version (latest / @next / no version in the path)" \
  '(cdn|unpkg|jsdelivr|cdnjs)[^"'"'"' ]*(latest|@next)'
scan LOW    "Google Fonts stylesheet - self-host the woff2 instead" \
  'fonts\.googleapis\.com'

# ---- 3. transport and embedding --------------------------------------------
scan MEDIUM "http:// asset URL - mixed content on an https page" \
  '(src|href|action)[[:space:]]*=[[:space:]]*["'"'"']http://'
scan MEDIUM "target=_blank without rel=noopener" '<[^>]*target=["'"'"']_blank["'"'"'][^>]*>'
scan LOW    "iframe without sandbox" '<iframe[^>]*>'

# ---- 4. inline code (blocks a strict CSP) ----------------------------------
scan MEDIUM "inline event handler in markup" '<[^>]+[[:space:]]on(click|load|error|mouseover|submit|focus)[[:space:]]*='
scan LOW    "inline style attribute" '<[^>]+[[:space:]]style[[:space:]]*='

# ---- 5. secrets -------------------------------------------------------------
scan HIGH  "secret-shaped string in the source" \
  '(api[_-]?key|apikey|secret|passwd|password|access[_-]?token|client[_-]?secret)[[:space:]]*[:=][[:space:]]*["'"'"'][^"'"'"']{8,}'
scan HIGH  "known key prefix" '(sk-[A-Za-z0-9]{16,}|ghp_[A-Za-z0-9]{20,}|github_pat_|AKIA[0-9A-Z]{12,}|-----BEGIN [A-Z ]*PRIVATE KEY-----)'
scan HIGH  "Bearer token hard-coded" 'Bearer[[:space:]]+[A-Za-z0-9._-]{20,}'

# ---- 6. client-side trust ---------------------------------------------------
scan MEDIUM "postMessage to a wildcard origin" "postMessage\([^)]*,[[:space:]]*['\"][*]['\"]"
scan MEDIUM "message listener - check event.origin inside it" "addEventListener\([[:space:]]*['\"]message['\"]"
scan LOW    "value read from storage - treat it as untrusted input" 'localStorage\.(getItem|setItem)'
scan LOW    "cookie read or write from JS" 'document\.cookie'
scan LOW    "URL parameter read - validate it, then use textContent" 'URLSearchParams|location\.search'

# ---- 7. files that must not be published -----------------------------------
for f in .env .env.local secrets.json package-lock.json.bak; do
  if [ -e "$ROOT/$f" ]; then printf '\n[HIGH] %s is in the published folder\n' "$f"; HIGH=$((HIGH + 1)); fi
done
if [ -d "$ROOT/.git" ]; then printf '\n[HIGH] .git is inside the published folder\n'; HIGH=$((HIGH + 1)); fi
if [ -d "$ROOT/node_modules" ]; then printf '\n[MEDIUM] node_modules is inside the published folder\n'; MED=$((MED + 1)); fi
maps=$(find "$ROOT" -type f -name '*.map' 2>/dev/null | head -10)
if [ -n "$maps" ]; then printf '\n[MEDIUM] source maps published - they hand over your source\n%s\n' "$maps"; MED=$((MED + 1)); fi

# ---- 8. headers you can set from markup ------------------------------------
if ! find "$ROOT" -type f -name '*.html' -print0 2>/dev/null | xargs -0 grep -Ilq 'Content-Security-Policy' 2>/dev/null; then
  printf '\n[MEDIUM] no Content-Security-Policy meta tag in any page\n'; MED=$((MED + 1))
fi
if ! find "$ROOT" -type f -name '*.html' -print0 2>/dev/null | xargs -0 grep -Ilq 'name="referrer"' 2>/dev/null; then
  printf '\n[LOW] no <meta name="referrer"> in any page\n'; LOW=$((LOW + 1))
fi
if [ -f "$ROOT/_headers" ]; then
  printf '\n[info] _headers found - Netlify / Cloudflare Pages can set real headers here\n'
fi

printf '\n----\nHIGH: %d   MEDIUM: %d   LOW: %d\n' "$HIGH" "$MED" "$LOW"
if [ "$HIGH" -gt 0 ]; then
  printf 'Not shippable: fix the HIGH findings first, then run the payload test in references/security.md.\n'
  exit 1
fi
printf 'No HIGH findings in the static pass. Next: payload test in the browser, then the header check on the deployed page.\n'
