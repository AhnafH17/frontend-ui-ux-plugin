# Dark Sites: Inspiration Notes (2D / GSAP / scroll animation)

Source: Awwwards Sites of the Day, shortlisted and reviewed by the team. **Only the sites with feedback are included.** Milledollars, Cipher and Gucci had no feedback and are left out.

**How to read each entry**
- **Liked** = the team's own feedback, kept close to the original wording.
- **Tech detected** = libraries found on the live page. Many sites bundle their code, so a missing library here means "not exposed", not "absent".
- **Animation type** = what the effect is. Where the team's note names only a section (e.g. "Testimonials"), the exact effect is marked *unverified* and should be checked on the live site.
- **Replicate** = a practical way to build something similar. These are our own build recipes, not the sites' code.

**Stack notes (all GSAP plugins incl. SplitText, DrawSVG, MorphSVG are free to use since GSAP 3.13).**
Common baseline for these sites: GSAP + ScrollTrigger, SplitText for text, Lenis for smooth scroll, optional Barba for page transitions.

```js
// Baseline setup used by the recipes below
gsap.registerPlugin(ScrollTrigger, SplitText, CustomEase);
const lenis = new Lenis();
lenis.on("scroll", ScrollTrigger.update);
gsap.ticker.add((t) => lenis.raf(t * 1000));
gsap.ticker.lagSmoothing(0);
```

---

## Quick index: what to copy from where

| I need… | Look at |
|---|---|
| Preloader | Bulletproof, Brandon Yasin, FORMAT |
| Hero section | PSP Production |
| Scroll-driven text | PSP Production (homepage) |
| Text reveal on load/scroll | Bulletproof |
| Logo to image showcase | Bulletproof |
| Work / case-study page (long format) | PSP Production |
| Client list page | PSP Production |
| Footer | Bulletproof |
| Whole-site flow / page rhythm | Brandon Yasin, FORMAT |
| Dots / track-style graphics | FORMAT |
| Testimonials | inspiring.nk.studio |
| Image pause + stacked overlay sections | Indigo Laboratory |
| Interactive scroll journey | Vaulk |

---

## 1. PSP Production — productionportugal.com

**Liked:** Hero section. Work page "awesome", long format even better. Clients page "phenomenal". Homepage scroll text animation "very nice".

**Tech detected:** GSAP 3.15, ScrollTrigger, SplitText, CustomEase, Observer, Lenis, Webflow; 1 canvas, ~7 videos.

**Animation type**
- Scroll-linked text: words/lines change opacity or position as the section scrolls (scrubbed to scroll, not time-based).
- Hero with video-led content and a text entrance.
- Work page: long-format case-study layout with sections revealing as you scroll. (Exact mechanic *unverified*: check whether it is pinned or simple reveal.)
- Clients page: list/grid with reveal effects. (*unverified*)

**Replicate**

Scroll-scrubbed text (words light up as you scroll):
```js
const split = SplitText.create(".manifesto", { type: "words" });
gsap.fromTo(split.words, { opacity: 0.15 }, {
  opacity: 1, stagger: 0.1, ease: "none",
  scrollTrigger: { trigger: ".manifesto", start: "top 75%", end: "bottom 40%", scrub: true }
});
```
Hero entrance (masked line reveal over a video):
```js
SplitText.create(".hero-title", { type: "lines", mask: "lines", autoSplit: true,
  onSplit: (s) => gsap.from(s.lines, { yPercent: 110, duration: 1.1, stagger: 0.08, ease: "power4.out" })
});
```
Tips: keep video muted, `playsinline`, `preload="metadata"`; lazy-load below the fold. For long case studies, alternate full-bleed media with short text blocks to avoid dead space.

---

## 2. Bulletproof — wearebulletproof.com

**Liked:** Nice preloader. Text reveal animation. "Logo to image showcase awesome." Amazing footer.

**Tech detected:** Lenis, Webflow (GSAP not exposed on window; Awwwards tags it GSAP). ~74 video elements, so media-heavy.

**Animation type**
- Preloader that hands off into the hero.
- Masked line/word text reveal.
- Logo-to-image showcase: a set of client logos where hovering or scrolling swaps a logo for its work image. *(Interpreted from the note; verify on the live site.)*
- Animated footer.

**Replicate**

Preloader with counter and curtain:
```js
const tl = gsap.timeline({ defaults: { ease: "power4.inOut" } });
tl.to(".pre-count", { textContent: 100, duration: 2, snap: { textContent: 1 }, ease: "none" })
  .to(".pre-inner", { yPercent: -100, duration: 0.9 })
  .from(".hero-line", { yPercent: 110, stagger: 0.08, duration: 1 }, "-=0.4")
  .set(".preloader", { display: "none" });
```
Logo-to-image showcase (hover swap with cursor-following image):
```js
const xTo = gsap.quickTo(".preview", "x", { duration: 0.5, ease: "power3" });
const yTo = gsap.quickTo(".preview", "y", { duration: 0.5, ease: "power3" });
document.querySelectorAll(".logo-item").forEach((el) => {
  el.addEventListener("mouseenter", () => {
    document.querySelector(".preview img").src = el.dataset.image;
    gsap.to(".preview", { autoAlpha: 1, scale: 1, duration: 0.3 });
  });
  el.addEventListener("mouseleave", () => gsap.to(".preview", { autoAlpha: 0, scale: 0.9, duration: 0.3 }));
  el.addEventListener("mousemove", (e) => { xTo(e.clientX); yTo(e.clientY); });
});
```
Sticky reveal footer (page lifts away to reveal the footer):
```css
.footer { position: fixed; inset: auto 0 0 0; z-index: 0; }
main    { position: relative; z-index: 1; background: var(--bg); margin-bottom: var(--footer-h); }
```
```js
gsap.fromTo(".footer-inner", { yPercent: -25 }, { yPercent: 0, ease: "none",
  scrollTrigger: { trigger: "main", start: "bottom bottom", end: "bottom top", scrub: true } });
```
Make the footer carry real content: big CTA type, contact, links. Not a decorative empty panel.

---

## 3. Brandon Yasin — brandonyasin.com

**Liked:** Awesome preloader. Phenomenal flow of the site.

**Tech detected:** Lenis; ~10 SVGs, 2 videos. (GSAP not exposed.)

**Animation type**
- Preloader.
- Per Awwwards' description, colour palettes shift with the time of day (the visitor can drag a clock), and navigation unfolds like magazine covers side by side. These are the likely sources of the "flow" feeling. The exact transitions between pages are *unverified*.

**Replicate**

Time-of-day palette driven by CSS variables:
```css
:root { --bg:#0d0d0d; --fg:#f2efe8; --accent:#e9b872; }
[data-time="dawn"]  { --bg:#1b1626; --accent:#f2a6a0; }
[data-time="noon"]  { --bg:#10161c; --accent:#9fd3ff; }
[data-time="night"] { --bg:#07070a; --accent:#c8b6ff; }
body { background: var(--bg); color: var(--fg); transition: background .8s, color .8s; }
```
```js
gsap.to(document.documentElement, { "--accent": "#9fd3ff", duration: 1, ease: "power2.inOut" });
```
Draggable clock: use GSAP `Draggable` on a rotating handle, map rotation → time bucket → `data-time`.

Flow tip: keep one consistent entrance (same ease, same stagger) on every page so the site feels like a single piece.

---

## 4. FORMAT (Obys) — format.obys.agency

**Liked:** Awesome preloader. The idea of dots and disc tracks. Awesome flow.

**Tech detected:** Lenis; ~7 SVGs. (GSAP not exposed; Awwwards lists scrolling and transitions.)

**Animation type**
- Preloader.
- Dot and track graphics: dots arranged on or moving along disc/track-style paths. *(Interpreted from the note; verify.)*
- Smooth, transition-led flow between sections.

**Replicate**

Dots travelling along a circular track (MotionPath):
```js
gsap.registerPlugin(MotionPathPlugin);
gsap.to(".dot", {
  motionPath: { path: "#track", align: "#track", alignOrigin: [0.5, 0.5] },
  duration: 6, ease: "none", repeat: -1,
  stagger: { each: 0.4, repeat: -1 }
});
```
Scroll-linked version: add `scrollTrigger: { trigger: ".track-section", scrub: true, end: "+=150%", pin: true }` and drop `repeat`.

---

## 5. inspiring.nk.studio — 20 Years Inspired by People

**Liked:** Testimonials.

**Tech detected:** Lenis, Next.js/Tailwind per Awwwards; ~54 SVGs, 7 canvases.

**Animation type:** Testimonial section. The note names the section only, so the exact effect (carousel, scroll-driven stack, draggable cards, etc.) is *unverified*. **Open the live page and record the mechanic before building.**

**Replicate (generic starting point until verified)**
- A scroll-pinned testimonial sequence: each quote fades and rises in as the previous one leaves.
```js
const quotes = gsap.utils.toArray(".quote");
const tl = gsap.timeline({ scrollTrigger: { trigger: ".testimonials", start: "top top", end: () => "+=" + quotes.length * 100 + "%", pin: true, scrub: true } });
quotes.forEach((q, i) => {
  if (i) tl.from(q, { autoAlpha: 0, yPercent: 20 }, "+=0.2");
  tl.to(q, { autoAlpha: 0, yPercent: -20 }, "+=0.8");
});
```
- Use only real client names and quotes.

---

## 6. Indigo Laboratory — indigo-laboratory.it

**Liked:** Good use of image pause. Overlay/stack of sections above.

**Tech detected:** Lenis; ~42 SVGs, 1 canvas. Per Awwwards: a single-page, five-chapter story with sound.

**Animation type**
- **Image pause:** the image stays pinned while the page keeps scrolling, giving the visitor a beat on the visual.
- **Overlay/stack:** each next section slides over the previous one instead of scrolling away.

**Replicate**

Stacked sections (each panel pins; the next one slides over it):
```js
gsap.utils.toArray(".panel").forEach((panel, i, all) => {
  ScrollTrigger.create({
    trigger: panel, start: "top top", pin: true, pinSpacing: false,
    end: () => "+=" + innerHeight
  });
  if (i < all.length - 1) {
    gsap.to(panel, { scale: 0.94, opacity: 0.5, ease: "none",
      scrollTrigger: { trigger: all[i + 1], start: "top bottom", end: "top top", scrub: true } });
  }
});
```
Image pause: pin the image panel with `end: "+=100%"` before the next panel begins.
Rule: every pause must show something happening (a caption fades in, a detail zooms). A pause with nothing changing is the "dead space" problem we already track.

---

## 7. Vaulk — vaulk.com

**Liked:** Interactive journey.

**Tech detected:** Lenis, Nuxt; ~140 SVGs, 6 canvases. Per Awwwards: parallax and video.

**Animation type:** A guided, scroll-driven journey through the product (modular shelters). Each step changes the visual and copy. Exact mechanics *unverified*.

**Replicate**

One scrubbed master timeline that moves the user through steps:
```js
const steps = gsap.utils.toArray(".step");
const tl = gsap.timeline({ scrollTrigger: {
  trigger: ".journey", start: "top top", end: () => "+=" + steps.length * 100 + "%",
  pin: true, scrub: 1, snap: 1 / (steps.length - 1) } });
steps.forEach((s, i) => {
  if (i) tl.fromTo(s, { autoAlpha: 0, y: 40 }, { autoAlpha: 1, y: 0 }, i);
  if (i < steps.length - 1) tl.to(s, { autoAlpha: 0, y: -40 }, i + 0.8);
});
```
Add a progress rail (`scaleX` from 0 to 1, scrubbed) so users know how long the journey is.

---

## Cross-site patterns worth reusing

1. **Preloader that hands off.** It ends by revealing the hero, not by disappearing. Keep it under about 2.5 seconds.
2. **Masked text reveals** (SplitText `mask: "lines"`) as the default headline entrance.
3. **Scrubbed text** for one key statement per page.
4. **Pinned sections that change something.** Image pause, stacked panels and journeys all follow this rule.
5. **Footers with substance** (big CTA, real links), with a reveal effect.

## Where this fits our sites
- **Aurix Lab (dark premium):** preloader hand-off, masked text, stacked panels, and the interactive journey as a possible replacement for the "Everything. Connected." section.
- Keep all dark-theme text large and high contrast.

## Fit and caveats
- Preloaders, scroll-scrubbed text and stacked panels have the strongest evidence behind them.
- Testimonials (nk.studio), the Work/Clients pages (PSP), the Vaulk journey and the FORMAT dots are interpreted from short notes. Verify on the live sites before copying.
- Performance: many of these sites are video- or canvas-heavy. Test on a mid-range phone before shipping.
