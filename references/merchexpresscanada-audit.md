# Merch Express (merchexpresscanada.ca) — Front-End Design Audit

**Pages reviewed:** Homepage (full scroll), /collections/t-shirts (collection page).

**Site type:** Retail e-commerce (Shopify). Custom apparel and promotional products, Calgary-based, formerly Budget Promotion (since 1994).

**Headline finding:** The site has no recurring visual defects. Its one recurring problem is **creative, not technical**: when we need a genuinely new concept (a new page, product, campaign or section), we struggle to come up with something truly original.

---

## 1. The recurring problem: we cannot get to truly unique concepts

- Typical e-commerce inspiration does not transfer. We find good reference sites, but their layouts are built around other kinds of content. When we try to use them here, they do not match what we sell or how we sell it (custom, quote-driven, decorated garments, with logos and bulk pricing, not off-the-shelf items with a Buy button).
- We tend to end up with small variations on the current patterns: image-card grids, carousels, stat cards, testimonial rows. That is "a little bit unique", and what we need is "very unique".
- We do not have a clear idea of what a very unique idea looks like for this brand, and we have no method for finding one.

**Instruction for Claude:** For this site, when asked to create a new page, product presentation, campaign or concept, do not default to the standard e-commerce patterns or copy a reference site's layout. Push for innovative, brand-specific ideas that come from what Merch Express actually is: custom decoration, the "your logo, your way" idea, in-house production, Calgary and Canada, 30+ years, same-day turnaround. Propose a genuinely distinct concept, and say why it fits the content. If a reference layout does not fit the content, drop it rather than force it.

(The collection of good design references and elements will live in a separate folder. This file only records the problem.)

## 2. Patterns already in use (so new work stays consistent but does not just repeat them)

- Orange, navy and cream palette. Bold uppercase geometric headings, orange pill CTAs.
- Homepage flow: hero with photo and big headline, trust logo strip (SAIT, Lufthansa Technik, Enbridge, YYC, University of Calgary), "Popular Categories" image-card grid with arrow buttons, seasonal banner (holiday sweaters), product carousel, "formerly Budget Promotion" block, industries carousel ("Outfitting every industry across Canada"), decoration methods cards, process steps, animated stat cards (30+ years, 20,000+ customers, 4.9 Google rating), a "from Yellow Pages to…" story section, customer review carousel, and an orange footer with a Toronto-style skyline illustration.
- Seasonal theming is applied site-wide (string lights across the header, snow).
- Collection pages: category hero with sub-category chips, a filter sidebar (brand, gender, quality, colour), a product grid with swatches, and "As low as $X (price for 500+)" pricing.
- Header features: "Same Day" countdown pill, and a sticky mega-menu (Collections, Custom Apparel, Promotion Items, About Us).

## 3. Minor observations (not problems the team raised)

- Several homepage cards and review cards use fairly small body text.
- Some sections (decoration methods, customer reviews) were still fading in during review, so check them with animation settled.
- The team considers this site to have no real design issues. Do not invent problems here.

## 4. Pre-ship checklist for new Merch Express work

1. Is this idea something a competitor's site could not do? If a competitor could ship the same page, push further.
2. Does it come from our content (custom decoration, logos, bulk orders), rather than from a reference layout?
3. Does it work for quote-driven products, not only add-to-cart products?
4. Does it keep the existing brand system (colours, type, CTAs)?

---

## 5. Team feedback addendum (29 Nov 2026)

**Overall:** the site is good, but it leaves little room for creativity as it stands. That is the same creative-ceiling problem as in section 1.

**Bad examples: collection showcase pages**
- `/collections` and `/pages/collection-list` are called bad examples of how to showcase collections.
- What the pages look like (observed): a hero ("Shop by Custom Apparel" / "Shop by Industry") with a short line and a "Get a Free Quote" button, then a plain 3-column grid of near-identical cards (image, title, one-line description, round arrow button), then a "Get a Custom Quote" band. `/collections` links to about 91 collections. The two pages share one template, so they read as the same page twice.
- Why it fails: every collection gets the same card, so nothing has hierarchy or personality. Browsing feels like a directory, not a showcase.

Rules for Claude:
- Collection index and listing pages are showcases, not directories. Do not default to a uniform card grid with an arrow button.
- Give collections visual hierarchy: feature a few, vary tile sizes, and group them in a way that makes sense (by use, industry or season) rather than listing them flat.
- Let the products or the use cases do the work: real imagery, motion or interaction that shows what the collection is for.
- Do not reuse one template for different page purposes ("by apparel" and "by industry" need different treatments).
- Keep the existing hero and quote band only if they earn their place.
