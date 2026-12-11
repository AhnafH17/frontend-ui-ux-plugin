# Front-End Design Plugin: Index

Read this file first. It lists the always-on rules, then tells you which other files to load for the request. Load only what the task needs.

Sites covered: **aurixlab.com** (Webflow), **cpcclinics.ca** (WordPress, custom HTML), **merchexpresscanada.ca** (Shopify, Liquid).

---

## Always-on rules (apply to every request)

1. **No small text for important things.** Value statements, trust lines ("brands we've worked with"), calls to action and key claims get real size. Body 16px or larger, key statements 20px or larger, card titles 16px or larger, text over images 14px or larger. Eyebrows are labels of 2–4 words, never sentences.
2. **No dead space.** No stretch of scroll without readable content, visuals or visible motion. Large spacing is fine, emptiness is not.
3. **Scrolling never stops.** Pinned sections keep changing as the user scrolls. No holds, no static diagrams under a pin.
4. **Not congested.** Do not squeeze content into small dim cards. Fewer, larger elements.
5. **Content works without animation** and on mobile.
6. **Copy sounds human.** Run all visible copy through the humanizer skill. If it is not installed, apply the plain rules in `copy-and-writing-rules.md` directly.
7. **Use the platform's own workflow** (Webflow MCP, custom HTML on WordPress, Liquid and Shopify CLI/MCP).
8. **Be distinctive.** Avoid uniform card grids and stacked effects that make a page look templated.

---

## Which file to load

| If the request is about… | Load |
|---|---|
| Any new page, section or redesign | `bad-examples.md`, then the site's audit file |
| Aurix Lab | `aurixlab-audit.md`, `spacing-and-layout-profiles.md` (section 1), `design-tokens-and-typography.md` (section 1) |
| CPC Clinics | `cpcclinics-audit.md`, `spacing-and-layout-profiles.md` (section 2), `design-tokens-and-typography.md` (section 2) |
| Merch Express | `merchexpresscanada-audit.md`, `spacing-and-layout-profiles.md` (section 3), `design-tokens-and-typography.md` (section 3) |
| Fonts, colours, type sizes | `design-tokens-and-typography.md` |
| Spacing, layout, padding, containers | `spacing-and-layout-profiles.md` |
| Animation, scroll, pins, preloaders, transitions | `motion-rules.md` |
| Choosing a UI component or effect | `component-reference.md` |
| 3D, WebGL, three.js, particles or a "wow" hero | `3d-sites-inspiration.md` |
| Dark-theme motion ideas and recipes | `dark-sites-inspiration.md` |
| Vibrant-theme motion ideas and recipes | `vibrant-sites-inspiration.md` |
| Writing or editing copy | `copy-and-writing-rules.md` |
| Building or deploying on a platform | `platform-notes.md` |
| Reviewing finished work | `bad-examples.md`, the spacing dead-space and congestion tests, and the pre-ship checklist in the site's audit file |

### Typical combinations
- **New dark-theme section (Aurix):** audit + spacing §1 + tokens §1 + motion rules + dark inspiration + component reference.
- **New Merch Express page:** audit (creativity guidance) + vibrant inspiration + component reference + spacing §3 + platform notes (Shopify).
- **Edit a CPC page:** audit + tokens §2 + spacing §2 + platform notes (WordPress).

---

## File list

| File | What it holds |
|---|---|
| `INDEX.md` | This router and the always-on rules |
| `aurixlab-audit.md` | Recurring problems and benchmarks for Aurix Lab |
| `cpcclinics-audit.md` | Recurring problems and benchmarks for CPC Clinics (reference only) |
| `merchexpresscanada-audit.md` | Creative-ceiling problem and collection page feedback for Merch Express |
| `design-tokens-and-typography.md` | Fonts, colours, type scale, buttons, font shortlist |
| `spacing-and-layout-profiles.md` | Spacing character, measured values and proposed scales per site |
| `motion-rules.md` | Seamless scroll rules, timing, mobile, performance |
| `bad-examples.md` | Concrete failures and what good looks like |
| `component-reference.md` | Categorised UI components from the five component libraries |
| `3d-sites-inspiration.md` | Reviewed 3D reference sites (Awwwards), owner feedback and code-only recipes |
| `dark-sites-inspiration.md` | Reviewed dark reference sites, animation types and recipes |
| `vibrant-sites-inspiration.md` | Reviewed vibrant reference sites, animation types and recipes |
| `copy-and-writing-rules.md` | Copy rules and the humanizer skill step |
| `platform-notes.md` | Webflow, WordPress and Shopify working methods |

---

## Provisional measurements and values

These are kept on purpose but are **provisional** until confirmed. Do not treat them as final tokens.

- Aurix Lab's serif accent font is provisional (not identified yet).
- Merch Express font (Gotham or Montserrat) is provisional.
- Merch Express desktop spacing and type sizes are provisional (partly measured at mobile width).
- CPC cream colour and hero title size are provisional.
- Every spacing scale marked "proposed" is provisional until the team signs off.
- Reference-site effects marked "unverified" in the inspiration files are provisional.

---

## Open items (not yet resolved)

- Aurix Lab's serif accent font.
- Which font Merch Express really renders (Gotham or Montserrat).
- Merch Express desktop spacing and type sizes (need a full-width measurement).
- CPC exact cream colour and hero title size.
- Spacing scales marked "proposed" need team sign-off.
- Several reference-site effects are marked "unverified" in the inspiration files.
- Image and asset guidance lives in the team's own asset folder, not in this plugin.
