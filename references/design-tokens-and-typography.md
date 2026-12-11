# Design Tokens & Typography: aurixlab.com, cpcclinics.ca, merchexpresscanada.ca

Extracted from the live sites on 29 Nov 2026 (computed styles, loaded fonts, CSS variables).
**Measured** = read from the site. **Proposed** = our rule or recommendation, not something the site does today.

Method notes
- Aurix Lab and CPC Clinics: measured in a 1440px-wide frame, so sizes are true desktop values.
- Merch Express blocked framing, so it was measured at a narrow viewport. Fonts and colours are reliable. Type sizes below are mobile values, plus a few desktop sizes recorded earlier on the homepage.
- Sizes are rounded.

---

## 0. Quick comparison

| | Aurix Lab | CPC Clinics | Merch Express |
|---|---|---|---|
| Theme | Dark, gold accent | Deep green + cream, teal accent | Navy + cream, orange accent |
| Headings | Geist 700–800, uppercase | Inter 800 | Declared Gotham Book / Delight Bold, uppercase; Montserrat loaded |
| Body | DM Sans | Inter | Declared Gotham Book; Montserrat / Inter loaded |
| Buttons | Pill (72px radius), outline-style with arrow circle | Pill (999px), solid teal | Pill (999px), solid orange |
| Platform | Webflow (Relume variables) | WordPress / Elementor | Shopify |

---

## 1. Aurix Lab (aurixlab.com) — Webflow

### Fonts (measured)
- **Headings:** Geist, weights 700–800, **uppercase**, negative letter-spacing.
- **Body:** DM Sans (variable, 100–1000).
- **Accent:** the hero uses a serif italic word next to the bold sans headline (e.g. "One-stop Growth Partner"). The serif family was not extracted. Check before reuse.
- Fallbacks declared: `Geist, Tahoma, sans-serif` and `"DM Sans", Impact, sans-serif`.

### Type scale at 1440px (measured)
| Role | Size / line-height | Weight | Letter-spacing | Notes |
|---|---|---|---|---|
| H1 | 60.5px / 63.5px | 800 | −1.8px | uppercase, white |
| H2 | 47.5–48px / 49–54px | 700 | −1.2 to −2.4px | uppercase, white or snow-white |
| H3 | 20.9px / 23.8px | 700 | −0.6px | uppercase, white |
| Body (most common) | 15.1px, 14.1px | 400 | normal | DM Sans, at 76–82% white |
| Smallest body text | 12.2px | | | present on page |
| Button text | 16.8px | 700 | | |

**Finding:** body copy is 14–15px in dimmed off-white, while the H1 is about 60px. There is no mid-level between a headline and 15px text. This matches the "key text set small" problem recorded in the audit.

### Colours (measured, from CSS variables)
| Token | Value | Use |
|---|---|---|
| Obsidian black | `#030605` | page background, footer (`--axlf-footer-bg`) |
| Snow white | `#f2f0eb` | primary text |
| Gold (light primary) | `#cbbb93` | accent, body-text accent |
| Gold hover | `#dfcfab` | hover state |
| Focus gold | `#e2d4b2` | focus ring |
| Button/heading gold seen | `#d8c187`, `#f2dfaa` | button text, highlighted words |
| White 70% / 60% | `rgba(242,240,235,.72)` / `#fff9` | secondary text |
| Neutrals | `#222`, `#444`, `#666`, `#aaa` | borders, muted UI |
| Overlays | white at 5/10/15/20/30/40/50% | glass cards, borders |

### Components (measured)
- **Buttons:** pill, `border-radius: 72px`, padding `5px 5px 5px 22px` (text left, circular arrow icon right), text 16.8px / 700, white text on transparent/dark. Label size is fine, but target is tall because of the icon circle.
- **Corner radius token:** `--ui-styles--radius--medium: 0px` (cards use their own radii).
- **Section vertical padding (cybersecurity page):** 110/70, 122/48, 100/130, 110/140 px. **These are inconsistent.** Padding swings from 48px to 140px, which feeds the dead-space problem.

### Rules for Claude on this site
- Keep Geist (headings) + DM Sans (body) and the black + gold palette.
- **Proposed:** body copy minimum 16px (18px for hero/intro text). Key statements (value proposition, trust claims) at 20–28px, never in an eyebrow or kicker size. Secondary text no dimmer than about 72% white.
- **Proposed:** one section padding scale (e.g. 96px desktop / 64px mobile, both top and bottom) instead of 48–140px.
- No more than one gold highlight per heading.

---

## 2. CPC Clinics (cpcclinics.ca) — WordPress + Elementor
*(Reference only. No new pages are being built here, and old-design pages are not a problem to fix.)*
*Team note: the colour palette here is considered weak, so use these values to match existing pages, not as a model for new work. The graphic elements are the strength.*

### Fonts (measured)
- **Primary:** Inter, weights 400–800, for headings, body and buttons on the new design.
- Also loaded: **Playfair Display 700** and **Mulish 500/700**. These most likely belong to the old design pages. Do not use them for new-design work.

### Type scale at 1440px (measured)
| Role | Size / line-height | Weight | Notes |
|---|---|---|---|
| Section H2 | 65.5px / 66.8px | 800 | white on dark green |
| Large ghost H2 | 84.6px / 88px | 800 | dark green `#06231D` on cream (the big faded section titles) |
| H3 | 21–22px | 500–700 | |
| Body (on dark) | 14px, 14px | 400 | at 58–72% white |
| Body lead (on dark) | 19.4px | 400 | 90% white |
| Body (on cream) | 14.4px | 400 | `#263A36` |
| Smallest text | 12px | | |
| Button | 13.7px (panel) / 17px (header) | 700–800 | |

**Finding:** much of the body text is 14px and dimmed on dark green. Hero title tag was not reliably captured (small logo H1 found first), so the hero title size was not measured.

### Colours (measured)
| Token | Value | Use |
|---|---|---|
| Dark green (page/panel) | `#071E1A`, `#0D2620` | dark sections |
| Heading green | `#06231D` | headings on light |
| Dark body text | `#263A36` | body on cream |
| Off-white text | `#F8FAF7` | text on dark |
| Teal (primary) | `#317F71` | buttons, accents |
| White | `#FFFFFF` | page bg, button text |
| Cream section background | warm cream (visible on site; exact hex not extracted) | alternating light sections |

### Components (measured)
- **Buttons:** pill, `999px`, solid `#317F71`, white text, padding `14px 28px` (panel) or `0 30px` (header), weight 700–800.
- **Container:** max-width 1360px, side padding 44px.
- **Section padding:** 56/56, 37/72, 88/88, 48/79 px (also varied).
- **Visual language (observed):** large rounded panels, leaf-shaped image masks, illustrated figures.

### Rules for Claude
- New-design pages: Inter only, deep green + cream + teal, pill buttons.
- Do not carry over Playfair Display or Mulish from old pages.
- **Proposed:** body minimum 16px, and never place important copy at 14px dimmed on green.

---

## 3. Merch Express (merchexpresscanada.ca) — Shopify

### Fonts (measured, with a caveat)
- Declared stacks start with **Gotham Book** (body, H2/H3) and **Delight Bold** (some headings).
- Fonts actually **loaded** on the page: **Montserrat 400–800** and **Inter 400/700**. Gotham and Delight did not appear in the loaded list, so the site may be rendering with a fallback, or the fonts are served another way. **Confirm which font is really displayed before reusing the stack.** Montserrat is the safest match for the look.
- Headings are **uppercase**, heavy (800), with slightly negative letter-spacing.

### Type scale (partly mobile)
| Role | Size | Weight | Notes |
|---|---|---|---|
| Hero wordmark H1 | ~120px (desktop) | | "merch express" |
| Section H2 | 64px desktop ("POPULAR CATEGORIES"); 30–32px at mobile | 800 | uppercase, navy |
| Card H3 | 12–15px | 800 | uppercase. **Small** |
| Body | 14–15px | 400 | `#66727C` or navy 68–70% |
| Text on image cards | 11.8px | 400 | white 82%. **Very small** |
| Button | 16px | 600 | |

**Finding:** card titles and text over images are very small (about 12px). They are the same size problem as Aurix Lab's small text.

### Colours (measured)
| Token | Value | Use |
|---|---|---|
| Brand orange (buttons) | `#CB4803` | CTA buttons |
| Bright orange | `#FF6600` | kickers/eyebrows, accents |
| Navy | `#051C2C` | headings, dark sections |
| Cream | `#F5EDE3` | light backgrounds, text on dark |
| Grey text | `#66727C` | secondary text |
| Navy 70% | `rgba(5,28,44,.7)` | body on cream |

### Components (measured)
- **Buttons:** pill, `999px`, solid `#CB4803`, white text, 16px / 600.
- **Seasonal theming:** string lights, snow and holiday banners are applied site-wide on the homepage. Treat these as temporary layers.

### Rules for Claude
- Keep orange + navy + cream, pill CTAs, uppercase heavy headings.
- For new concepts, push the type and layout harder than the current grid, per the Merch Express audit.
- **Proposed:** card titles at least 16px, and no sub-14px text on images.

---

## 4. Shared type rules (proposed for every site)

| Role | Minimum |
|---|---|
| Body | 16px (18px for intro/lead text) |
| Key statement (value proposition, claim, trust line) | 20px or larger, normal case or sentence case, never an eyebrow |
| Eyebrow / kicker | 12–13px, 2–4 words only |
| Card title | 16px+ |
| Text over images | 14px+ with a scrim for contrast |
| Contrast | Secondary text no dimmer than ~70% on dark |

Also:
- Keep a clear hierarchy ladder: H1 → H2 → lead (20–24px) → body (16–18px) → caption (13–14px). Avoid jumping from 60px straight to 15px.
- One vertical spacing scale per site, used for both top and bottom section padding.
- Never use more than two type families per site.

---

## 5. Font shortlist for new concepts (suggestions, not extracted)

These come from general design knowledge, not from the sites. Check licences before use.

**Dark / premium (Aurix-style)**
- Geist, Inter Tight (already close to the current look).
- Display serifs for accent words: Instrument Serif, Fraunces.
- Distinctive grotesks (free via Fontshare): Satoshi, General Sans, Cabinet Grotesk.

**Vibrant / playful (Merch Express-style)**
- Bricolage Grotesque, Unbounded, Syne, Familjen Grotesk (Google Fonts).
- Clash Display, Cabinet Grotesk (Fontshare, free).
- Pair with a quiet body face (Inter, DM Sans, Manrope).

**Avoid:** Inter as the only face for everything on a brand-led site, overused display fonts in every concept, and more than two families.

---

## 6. Open items to confirm
1. Aurix Lab: identify the serif italic accent font.
2. Merch Express: confirm whether Gotham Book/Delight Bold actually render, or whether Montserrat is doing the work.
3. Merch Express: re-measure desktop type sizes in a full-width browser.
4. CPC Clinics: capture the exact cream hex and the hero title size.
