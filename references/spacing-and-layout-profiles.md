# Spacing & Layout Profiles

Each site has its own spacing character. This file records the character the team described, the values measured from the live sites, and rules for new work.
*Measured* = from the live site. *Proposed* = starting default for Claude. Edit the proposed values as decisions are made.

---

## 0. Rules for every site

1. **Dead space is never acceptable.** A stretch of scroll with no text, image, graphic or visible motion is a defect. Large spacing is fine. Large *emptiness* is not.
2. **Section height comes from content plus padding.** Do not set tall fixed heights (`100vh` or more) to pace a page, and do not add scroll distance just to drive an animation (unless the pin rules in `motion-rules.md` are met).
3. **One spacing scale per site.** Top and bottom section padding come from the same small set of values. No ad-hoc 48px next to 140px.
4. **Full-bleed or contained, decided per section type.** Do not mix them by accident. Hero, image bands and dark panels may be full-bleed. Text and card content stays inside the container.
5. **Not congested either.** Cards need real padding and gaps. Do not shrink content into small cards to save room. Cut secondary items instead.
6. **Check at three widths.** Desktop (1440), laptop (1280) and mobile (390). Spacing that looks right at one often breaks at another.

### Dead-space test (pass/fail)
Scroll the page with animations off. Fail if any stretch longer than about 60% of the viewport height contains nothing readable or visual. *(proposed)*

### Congestion test (pass/fail)
Fail if a card or block has less than 24px padding, gaps under 16px between cards, or key copy below the sizes in `INDEX.md`. *(proposed)*

---

## 1. Aurix Lab (aurixlab.com)

**Team description:** uses a bit more spacing than the other sites. That extra space leads to a lot of negative (dead) space on some pages, which is not acceptable. The homepage feels premium. Service pages feel congested and also have empty voids.

**Character:** airy, premium, but controlled.

**Measured (cybersecurity page, 1440px)**
- Section padding (top/bottom): 110/70, 122/48, 100/130, 110/140 px. This is inconsistent, with swings from 48 to 140.
- Page height about 19,300px for modest content.
- Nav container side padding about 43px.

**Rules**
- Keep the airy premium feel, but spend space on content, not on voids.
- **Proposed scale:** sections 96px top and bottom on desktop, 64px on mobile. Large hero/transition moments up to 140px, only with visible content or motion.
- **Proposed gaps:** heading to content 32–48px; between cards 24–32px; card padding 32px minimum.
- **Proposed container:** max-width 1200–1280px, side padding 40px desktop and 20px mobile.
- Service pages follow the homepage's density: fewer, larger elements per screen. Do not fall back on small dim cards.
- Any pinned or scroll-driven section must obey `motion-rules.md`, so its scroll distance is never empty.
- Reference for "good": the main homepage.

---

## 2. CPC Clinics (cpcclinics.ca)

**Team description:** medium spacing. In some places content runs full width, and in others it sits inside proper padding and margins.

**Character:** balanced.

**Measured**
- Container max-width 1360px, side padding 44px.
- Section padding: 56/56, 37/72, 88/88, 48/79 px (varied).
- Large rounded panels sit inside the page; some bands run edge to edge.

**Rules**
- Decide the full-width versus contained split once and apply it consistently:
  - Full-bleed: hero, dark feature bands, image bands.
  - Contained (1360px, 44px padding): text, cards, team grids, forms.
- **Proposed scale:** 80px top and bottom on desktop, 56px on mobile. Replace the 37–88px mix.
- **Proposed gaps:** heading to content 32px; between cards 24px; panel padding 32–40px.
- Pages need imagery or graphics, not just text blocks (see Careers in `bad-examples.md`).
- Reference for "good": the rTMS page.
- *(No new CPC pages are planned, so this is for consistency when editing.)*

---

## 3. Merch Express (merchexpresscanada.ca)

**Team description:** the least spacing of the three sites, with little gap anywhere. The site is considered good overall.

**Character:** tight, dense, retail.

**Measured:** spacing values were not extracted (the page blocked framing). Homepage observed as stacked bands and card grids with small gaps.

**Rules**
- Tight is the site's character. Keep it dense and energetic. Do not add Aurix-style big pauses.
- But tight must not turn into cramped: **proposed** 16–24px minimum between cards, 56px top and bottom for main sections on desktop and 40px on mobile, and no text pressed against image edges.
- Dense pages still need hierarchy. Vary tile sizes and give each section one clear focal point (see the collection pages in `bad-examples.md`).
- Dense does not mean small text. Card titles and text over images keep the minimum sizes in `INDEX.md`.
- Seasonal decoration (string lights, snow) must not push content or crowd the header.

---

## 4. Quick comparison

| | Aurix Lab | CPC Clinics | Merch Express |
|---|---|---|---|
| Character | Airy, premium | Balanced | Tight, dense |
| Section padding (proposed) | 96 / 64 | 80 / 56 | 56 / 40 |
| Gap between cards (proposed) | 24–32 | 24 | 16–24 |
| Container (proposed or measured) | 1200–1280, 40px sides | 1360 (measured), 44px sides | match existing theme |
| Main risk | Dead space, congested service pages | Mixed full-width and padded sections | Cramped or flat hierarchy |

Padding values are desktop / mobile in px.
