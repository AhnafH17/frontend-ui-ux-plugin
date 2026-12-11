# CPC Clinics (cpcclinics.ca) — Front-End Design Audit

**Status / scope:** We are no longer building new pages for this site. This file is short and exists for context only. Do not spend design effort here unless asked.

**Pages reviewed:** Homepage and /anxiety-therapy/ (new-design counselling page).

**Important:** Some counselling pages still use the **old design** because the migration to the new design is not finished. Ignore old-design pages. They are not problems to report or fix.

---

## What the design is (so Claude matches it if ever touched)

- Clean clinical look. Deep forest-green backgrounds alternating with warm cream panels.
- Rounded cards and large rounded panel corners, leaf-shaped image masks on team photos.
- Soft illustrated characters in the hero (leaf-shaped frame, plants, calm figures).
- Sans-serif headings (Inter-like), teal-green pill buttons, "Book a Free Consultation" as the main CTA, phone number under the hero CTA.
- New counselling page template: hero with illustration, "Your care is personalized…" block, method cards (e.g. CBT, Mindfulness, ACT, DBT), online therapy accordions, "Meet Your Calgary … Therapists" team grid.

## What is good

- Homepage design is clean and appropriate for a clinical site.
- Clear structure on the new counselling template, with a strong CTA and a strong team section.
- Calm palette and illustration style that suit the subject.

## Recurring issues to watch for

1. **Animations need polish.** Some scroll animations feel unfinished. On the homepage, large areas (the hands-illustration section and the dark consultation panel) can show up empty until their content animates in. Content should not depend on a late animation to appear.
2. **Empty cream space around illustrations.** The homepage has a tall cream area with a large illustration and a lot of space above it before any text.
3. **Small text.** The top nav and the buttons in the hero and panels use very small type (nav is tiny next to a large hero). Card body text and "Read more" links on the method cards are also small. Do not put key info in small text.
4. **Low-contrast ghost headings.** Large section titles such as "Assessments" and "Revive" are drawn as dim, low-contrast text on the background. They look washed out and are hard to read as headings.
5. **Placeholder-looking blocks.** A row of empty grey-green squares sits under the "Revive" heading while content loads or animates, and looks broken at a glance.
6. **Old/new mix.** Visitors moving between new and old pages see two different sites. This is known and expected until migration is done.

## If the site is ever edited again

- Match the existing green and cream system, and the rounded-corner language.
- Do not add new page types without checking against the new counselling template.
- Check every scroll-revealed block with animation off.

---

## Team feedback addendum (29 Nov 2026)

**Overall**
- **Colour palette: weak.** The team does not rate the colours. Do not treat the current green, cream and teal as a benchmark for new work.
- **Graphical elements: strong.** The illustrated figures, leaf-shaped masks and similar graphics are the site's best asset. Keep and reuse this graphic language.
- **Footer: weak.** Observed: a dense dark-green footer with several text columns, contact details, hours, social icons and an emergency-resources card. It reads as crowded and plain.

**Page by page**
- **Our Story:** the image entrance animation is good, but it is not focused and the images are small. Observed: a cluster of team photos plus small illustration tiles floating beside a short text block, with a timeline of cards below. The entrance should have one clear focal image, larger.
- **Our Space:** clean. Fine as is.
- **Careers:** bland. Observed: a good hero with an illustration, then mostly text and a numbered list, with no images or graphics below the fold.
- **rTMS page (brain-stimulation-treatment-rtms-calgary): the best page on the site.** Observed: a hero with a glowing brain visual, image-backed feature cards, audience tabs with photography, and a serif-italic accent in headings. It has plenty of images and a 3D-style visual. This is the internal benchmark for imagery.

Rules for Claude:
- Every page needs imagery or graphics, not only text. Use the rTMS page as the reference for density of visuals.
- Hero image entrances need one clear focal image, large enough to read.
- Rework footers so they are organised and visual, not a wall of columns.
- Do not use the existing palette as the reason to keep a colour choice.
