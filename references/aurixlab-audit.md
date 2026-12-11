# Aurix Lab (aurixlab.com) — Front-End Design Audit

**Purpose:** Context for Claude so it avoids repeating the design problems we keep hitting on this site. This is a list of recurring problems and what is already good. It is not a list of suggestions.

**Pages reviewed:** Homepage, /service/cybersecurity, /service/seo, /about (plus the nav and footer link structure).

**Site character:** Dark (near-black) theme, gold/cream accent, large uppercase sans headlines mixed with a serif italic accent word, heavy scroll-driven animation (pinned sections, horizontal scrollers, animated connector lines), 3D hero scene.

---

## 1. Biggest recurring problem: negative (dead) space

This is the #1 problem across the whole site. Large stretches of the page show nothing: no content, no visual, no purpose. Treat it as a defect, not a style.

Where it shows up:
- **Cybersecurity page.** The "Security Problems We Solve" block is about 1,060px tall and renders mostly empty black, with one faint card in the corner. The "How We Run Every Security Engagement" process section has long runs where only a dashed outline and an animated line are visible, with no content next to them. The page is about 19,300px tall for what is a modest amount of content.
- **SEO page.** Big black voids sit between the "Did SEO before and nothing changed?" block and its neighbours. The process section is one small card in a large empty area.
- **About page.** Roughly a full screen of black appears between sections, with only a tiny label ("What we do") floating in the middle.
- **Homepage.** The 2,500px hero stack and the long pinned intro have long stretches with nothing but a background.

Rules for Claude:
- Never leave a full viewport with a single small element in it.
- Do not use tall `min-height` / `100vh` sections to "pace" content. Section height comes from content plus normal padding.
- Scroll-length padding added only to drive an animation must still show something meaningful for that whole scroll distance. If it does not, shorten it.
- Do not trust an animation to fill the space. Many of these voids are scroll-triggered reveals. Check the page with animations paused, with reduced motion on, and with content not yet revealed. If it looks empty then, it is broken.
- Check section gaps at desktop, laptop (1280–1440) and mobile. Spacing that looks fine at 1920 often turns into voids at other sizes.

## 2. Important text set small ("AI-slop" small text)

Important messaging is set in tiny, low-contrast text. This reads as AI-generated slop and we do not accept it.

- **Cybersecurity hero:** The line "Protect Your Business, Applications and Customer Data" is the key positioning statement. It is a ~15px kicker above a ~78px H1 and visually reads as a footnote. It is also dim on black.
- **Hero body copy** is truncated behind a small "See more" link, so the real explanation is hidden.
- **Section subtitles** under big headings (for example "Most of our security work starts with one of these problems") are very small and dim.
- **FAQ questions on the SEO page** are tiny, all-caps and low contrast, even though FAQs are meant to be read.
- Body copy sits at roughly 15–16px on the service pages, in grey on black, inside cards that are themselves dim.

Rules for Claude:
- If a line carries the value proposition, trust, or a key claim, it gets real size and weight. Do not set it as an eyebrow.
- Eyebrows and kickers are for labels only (2–4 words). They never hold a full sentence.
- Do not hide primary copy behind "See more".
- Keep text contrast high on dark backgrounds. Dimmed text is for tertiary info only.
- Use one clear size hierarchy. Do not jump from a 78px headline straight to 15px with nothing in between.

## 3. "Everything. Connected." section (homepage) is a known bad section

The section pins the screen and traps scroll, which can be fine, but it then does very little. It shows a ring of ticks with six pill labels (Web Design & Development, Brand Identity, Performance & Growth, Custom SaaS, AI Automation, Content Studio) around a centre headline.

Why it is bad:
- It stops the user's scroll but gives nothing in return: no reveal, no explanation of how the services connect, no interaction, no progression.
- The pills are tiny and look like decoration. There is no visible link between them and the actual services.
- It consumes scroll distance and delivers no information.

Rules for Claude:
- **Pinning or scroll-jacking must earn its cost.** If the screen holds the user, something meaningful must change during the hold (steps, reveal, state change that teaches something).
- A pinned section must not be a static diagram with a headline.
- Do not build "orbit of labels around a title" layouts as a stand-in for explaining how things connect.

## 4. Heavy scroll-pinned, horizontally scrolling patterns

- On the cybersecurity page, seven services sit in a pinned horizontal scroller with a side list and a "01/08" counter. The cards are dim, partially clipped at the edge, and the active card is hard to tell from the others.
- Vertical scroll is converted to horizontal movement, so users scroll a long way to see 7–8 short cards.
- The process section uses an animated line that draws a path across a mostly empty area.

Rules for Claude:
- Only use horizontal scroll-jacking when the content truly needs a sequence. Do not use it for lists that fit on screen.
- Dim non-active states must still be legible.
- Always make sure the path/line animations connect to content.

## 5. Smaller issues seen

- On the SEO page, a process card heading reads "SEO AUDIT &COMPETITORRESEARCH" with missing spaces. Check heading text rendering (letter-spacing/line-break/animation splitting) so words never merge.
- Many cards and panels are dark-on-dark with thin borders. Component edges and hierarchy get lost.
- The homepage loader ("Entering Aurix Lab 100%") blocks the page before any content is visible.

## 6. What is working (keep it)

- Homepage overall is considered good.
- **"Fuelling Brands That Shape the Future"** section is good.
- **Brands & Case Studies** section looks good.
- **Client dashboard** section is good.
- Rest of the homepage is fine.
- Strong brand identity: black and gold palette, serif-italic accent word inside a bold sans headline.
- Cybersecurity hero (headline, 3D illustration, stat strip, two CTAs) is a good layout. Only the small-text issue above needs fixing.

## 7. Pre-ship checklist for any Aurix Lab page

1. Scroll the whole page at 1440 and 390 wide. Is there any viewport with almost nothing in it? If yes, fix it.
2. Check with animations disabled. Is all content still present and readable?
3. Is any important sentence under ~18px or set as an eyebrow? Move it up the hierarchy.
4. Does every pinned or scroll-jacked section change something meaningful while pinned?
5. Is any primary copy hidden behind "See more" or an accordion?
6. Are all headings free of merged or broken words?
7. Does the page height match its content? A page about 19,000px tall with only a few screens of real content is a warning sign.

---

## 8. Team feedback addendum (29 Nov 2026): homepage vs. service pages

- **The homepage is the quality benchmark.** The team calls the main homepage premium.
- **Service pages feel congested.** They do not match the homepage. In practice the service pages have two problems at once:
  - Content is packed into small, dim, dense cards and tight text blocks (congested).
  - Large empty voids sit between those blocks (the dead space in section 1).
  So density is uneven: crowded where there is content, empty where there is none.
- Rules for Claude:
  - A service page should feel like the homepage: fewer elements per screen, larger type, generous but consistent spacing.
  - Do not shrink content into small cards to save room. Give each key point real size, and cut secondary points instead.
  - Spread content evenly. If a section is crowded, split it across more screens or reduce the number of items. If a section is empty, add the real content or remove the section.
  - Use the homepage's scale of type and spacing as the reference when building or reviewing any service page.
