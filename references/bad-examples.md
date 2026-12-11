# Bad Examples (what not to do) and what good looks like

Every item comes from team feedback or from checking the live sites. Each entry has: what it is, why it fails, the rule, and a direction for the fix. Use these as concrete references before building or reviewing.

---

## A. Universal rule behind many of these

**Important text is never small.** If a line carries value, trust or a call to action, it gets real size and weight. A label like "Brands we've worked with" is important, because it is the reason the logos matter, and it must not be shown in a tiny font. Small text is only for captions and labels that do not carry the message.

---

## B. Aurix Lab (aurixlab.com)

### B1. "Everything. Connected." section (homepage)
- **What:** a pinned section with a ring and six labels around a headline. It stops scrolling and then does very little.
- **Why it fails:** the user is held in place and gets nothing back. No steps, no explanation, no reveal.
- **Rule:** pinned sections must keep changing (`motion-rules.md`). No static diagram held with a pin.
- **Fix direction:** walk through the six services in sequence, or draw the connections as the user scrolls, with a step indicator.

### B2. Key line shown as a small eyebrow (cybersecurity hero)
- **What:** "Protect Your Business, Applications and Customer Data" is about 15px above a roughly 60–78px headline.
- **Why it fails:** the important positioning statement reads like a footnote. It is the kind of small-text-in-an-important-place that looks like generic AI output.
- **Rule:** value statements are large and readable, never an eyebrow.
- **Fix direction:** make it the supporting headline or lead paragraph at 20–28px.

### B3. Dead space on service pages
- **What:** the "Security problems we solve" block is about 1,060px tall and mostly empty. SEO and About pages have near-empty screens with one small element.
- **Why it fails:** large stretches show nothing. This is the site's biggest recurring problem.
- **Rule:** no dead space (`spacing-and-layout-profiles.md`).
- **Fix direction:** reduce section height to its content, or fill the scroll distance with real content or progressing motion.

### B4. Congested service pages
- **What:** small, dim cards and dense text blocks on service pages, with voids between them. The homepage feels premium, the service pages do not.
- **Why it fails:** crowded where there is content and empty where there is none.
- **Rule:** service pages follow the homepage's density: fewer, larger elements.
- **Fix direction:** cut secondary points, enlarge the key ones, even out spacing.

### B5. Tiny, low-contrast FAQ and body text
- **What:** FAQ questions in small, dim, all-caps text. Body copy about 14–15px in dimmed off-white.
- **Rule:** body text 16px or larger, secondary text no dimmer than about 70% on dark.

### B6. Horizontal scroll-jack for a list of cards
- **What:** seven security services in a pinned horizontal scroller with dim, partly clipped inactive cards.
- **Why it fails:** long scroll for short content, and the active card is hard to tell apart.
- **Rule:** horizontal scroll-jacking only for real sequences, and inactive states stay legible.

### B7. Merged words in a heading (check)
- **What:** "SEO AUDIT &COMPETITORRESEARCH" appeared with missing spaces on the SEO page (may be an animation artifact).
- **Rule:** headings must never render merged or broken words, including mid-animation.

---

## C. Merch Express (merchexpresscanada.ca)

### C1. Collection showcase pages
- **Pages:** `/collections` and `/pages/collection-list`.
- **What:** a hero ("Shop by Custom Apparel" / "Shop by Industry") followed by a plain 3-column grid of near-identical cards (image, title, one-line description, round arrow), then a quote band. The two pages share one template.
- **Why it fails:** every collection looks the same, so nothing has hierarchy or personality. It reads as a directory, not a showcase.
- **Rule:** collection index pages are showcases. Vary tile sizes, feature some collections, group them with logic, and use motion or interaction that shows what each collection is for. Different page purposes ("by apparel" vs "by industry") get different treatments.

### C2. Small text on cards and images
- **What:** card titles about 12px, and text over images about 12px.
- **Rule:** card titles 16px or larger, and text over images 14px or larger with a scrim.

### C3. Trust line shown small
- **What:** the "Trusted by 20,000+ Businesses Nationwide" label beside the logo strip is small.
- **Why it fails:** social proof is the reason the logos matter.
- **Rule:** trust claims are shown at real size (see A).

### C4. Little room for creativity (known)
- **What:** new concepts end up as small variations of the current patterns.
- **Rule:** push beyond standard e-commerce layouts for new pages. Use the vibrant inspiration file for patterns and the audit file for the creative guidance.

---

## D. CPC Clinics (cpcclinics.ca)

### D1. Careers page is bland
- **What:** a good hero with an illustration, then mostly text and a numbered list. No images or graphics below the fold.
- **Rule:** every page has imagery or graphics. Use the rTMS page as the density reference.

### D2. Footer is crowded and plain
- **What:** several text columns, contact details, hours, social icons and an emergency-resources card packed into one dark block.
- **Rule:** organise footers into clear groups with hierarchy and some visual character.

### D3. Our Story image entrance is small and unfocused
- **What:** a cluster of small team photos and illustration tiles that float in beside a short text block.
- **Why it fails:** there is no single focal image, and the images are too small to land.
- **Fix direction:** one clear, larger focal image, with supporting tiles secondary.

### D4. Weak palette, low-contrast ghost headings, tiny nav text
- **What:** the team does not rate the colours. Large ghost headings ("Assessments", "Revive") are washed out. Nav text is very small next to the hero.
- **Rule:** do not use the palette as a benchmark. Headings are readable, and navigation text is a comfortable size.

### D5. Content that appears blank until it animates
- **What:** panels and grids look empty until scroll animations fire.
- **Rule:** content must be visible without animation.

---

## E. Generic patterns to avoid on every site

- Uniform grids of identical cards with arrow buttons as the answer to every list.
- Pinned scroll sections where nothing changes.
- Stacked decorative effects on one section (aurora, meteors, sparkles, gradient text).
- Tiny eyebrows holding full sentences.
- Primary copy hidden behind "See more" or an accordion.
- Fake-sounding testimonials, generic marketing phrases and filler copy (see `copy-and-writing-rules.md`).

---

## F. What good looks like (internal references)

- **Aurix Lab main homepage:** premium feel, strong type, focused sections. Benchmark for Aurix service pages.
- **CPC rTMS page:** plenty of imagery, image-backed cards, audience tabs with photos, a 3D-style visual. Benchmark for CPC imagery.
- **CPC graphic language** (illustrated figures, leaf masks): keep and reuse.
- **Merch Express homepage:** overall considered good. Use its brand system, and push for more distinctive concepts on new pages.
- External motion references: see `dark-sites-inspiration.md` and `vibrant-sites-inspiration.md`.
<!-- push test -->
