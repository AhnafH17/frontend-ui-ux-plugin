# Vibrant Sites: Inspiration Notes (2D / GSAP / scroll animation)

Source: Awwwards Sites of the Day, shortlisted and reviewed by the team. **Only the sites with feedback are included.** Decathlon Yestalgia had no feedback and is left out.

**How to read each entry**
- **Liked** = the team's own feedback, kept close to the original wording.
- **Tech detected** = libraries found on the live page. Bundled code may hide a library, so "not exposed" does not mean "absent".
- **Animation type** = what the effect is. Where a note names only a section, the mechanic is marked *unverified*.
- **Replicate** = our own build recipe, not the site's code.

**Stack notes (GSAP plugins incl. SplitText, DrawSVG, MorphSVG are free since GSAP 3.13).**
Most of the strongest vibrant sites here run GSAP + ScrollTrigger + SplitText + DrawSVG/MorphSVG + Lenis, and several add Barba for page-to-page transitions.

```js
// Baseline setup used by the recipes below
gsap.registerPlugin(ScrollTrigger, SplitText, DrawSVGPlugin, MorphSVGPlugin, CustomEase);
const lenis = new Lenis();
lenis.on("scroll", ScrollTrigger.update);
gsap.ticker.add((t) => lenis.raf(t * 1000));
gsap.ticker.lagSmoothing(0);
```

---

## Quick index: what to copy from where

| I need… | Look at |
|---|---|
| SVG / illustrated preloader | Two26 Studio, Neutomni, RPA Comunicación |
| Interactive 2D SVG animation | Two26 Studio |
| FAQ with personality | Two26 Studio |
| Page-to-page transition / flow | Extrafazant, RPA Comunicación |
| Packages / pricing section | Neutomni |
| Work section + menu bar + text animation | bleibtgleich'26 |
| Archive / folder interface | Mosby's Files |
| Product cards, reviews, nav, side menu, sign-up form, bold type | Bucks Sauce |
| 2D animation for food (SVG/PNG) | Crav Burgers |
| Bold 2D animation + custom artwork | Sowieso Wero |
| Footer | Two26, Neutomni, Crav Burgers |

---

## 1. Two26 Studio — two26.studio

**Liked:** SVG preloader. Good interactive 2D animations. Amazing 2D animations with SVG. Unique FAQ. Nice footer.

**Tech detected:** GSAP 3.15, ScrollTrigger, SplitText, DrawSVG, CustomEase, Observer, Lenis, Webflow; ~60 SVGs, no canvas. This is a pure 2D SVG and GSAP site.

**Animation type**
- SVG preloader: strokes draw in, then fill.
- Interactive 2D illustrations: SVG shapes respond to cursor or scroll.
- Illustration-driven scroll animation across sections.
- A FAQ with custom open/close motion.
- Animated footer.

**Replicate**

SVG preloader (draw, fill, exit):
```js
gsap.timeline()
  .from(".pre path", { drawSVG: "0%", duration: 1.4, stagger: 0.1, ease: "power2.inOut" })
  .to(".pre path", { fill: "#111", duration: 0.4 })
  .to(".preloader", { yPercent: -100, duration: 0.8, ease: "expo.inOut" });
```
Cursor-reactive illustration (shapes drift at different depths):
```js
document.querySelectorAll("[data-depth]").forEach((el) => {
  const d = +el.dataset.depth;
  const xTo = gsap.quickTo(el, "x", { duration: 0.8, ease: "power3" });
  const yTo = gsap.quickTo(el, "y", { duration: 0.8, ease: "power3" });
  window.addEventListener("mousemove", (e) => {
    xTo((e.clientX / innerWidth - 0.5) * d);
    yTo((e.clientY / innerHeight - 0.5) * d);
  });
});
```
Scroll-drawn illustration: `gsap.from(".line-art path", { drawSVG: 0, scrollTrigger: { trigger: ".art", scrub: true, start: "top 70%", end: "bottom 40%" } })`.

FAQ with character:
```js
document.querySelectorAll(".faq-item").forEach((item) => {
  const body = item.querySelector(".faq-body");
  const icon = item.querySelector(".faq-icon");
  gsap.set(body, { height: 0 });
  item.addEventListener("click", () => {
    const open = item.classList.toggle("is-open");
    gsap.to(body, { height: open ? "auto" : 0, duration: 0.5, ease: "power3.inOut" });
    gsap.to(icon, { rotate: open ? 135 : 0, duration: 0.4, ease: "back.out(2)" });
  });
});
```
To make the FAQ "unique": give each question its own small illustration or colour block that animates on open.
Asset note: draw illustrations as clean outlined SVG paths (merge shapes, name layers) so DrawSVG and MorphSVG work.

---

## 2. Extrafazant — extrafazant.nl

**Liked:** Clean design. One-page-to-another-page flow is good.

**Tech detected:** GSAP 3.15, ScrollTrigger, SplitText, DrawSVG, CustomEase, Observer, **Barba**, Lenis, Webflow.

**Animation type:** Barba-style page transitions: the current page animates out, the next animates in, with no hard reload feeling. Clean layout keeps the motion readable.

**Replicate**
```js
barba.init({ transitions: [{
  name: "curtain",
  leave: () => gsap.timeline()
    .set(".curtain", { yPercent: 100 })
    .to(".curtain", { yPercent: 0, duration: 0.7, ease: "expo.inOut" }),
  enter: ({ next }) => {
    window.scrollTo(0, 0);
    return gsap.timeline()
      .from(next.container, { opacity: 0, y: 40, duration: 0.6 })
      .to(".curtain", { yPercent: -100, duration: 0.7, ease: "expo.inOut" }, 0);
  }
}]});
```
Rules: re-run ScrollTrigger and animation init after each transition (`ScrollTrigger.refresh()`), keep the transition under about 1.4 seconds, and keep the nav fixed outside the Barba container.
Webflow note: Barba works in Webflow with custom code, but interactions built in the Webflow panel must be re-initialised after each swap.

---

## 3. Neutomni — neutomni.com

**Liked:** Preloader. Packages section "brilliant". Footer good.

**Tech detected:** GSAP 3.15, ScrollTrigger, SplitText, MorphSVG, Observer, Lenis, Webflow; 1 canvas. Awwwards describes bold editorial type with a playful retro UI.

**Animation type**
- Preloader.
- Packages (pricing) section with strong, playful presentation. The exact mechanic is *unverified*.
- Footer with personality.

**Replicate**

Packages section starting point (cards that lift, tilt and reveal on scroll):
```js
gsap.from(".package", { y: 80, autoAlpha: 0, rotate: (i) => (i % 2 ? 3 : -3), stagger: 0.12, duration: 0.9, ease: "back.out(1.4)",
  scrollTrigger: { trigger: ".packages", start: "top 75%" } });
document.querySelectorAll(".package").forEach((c) => {
  c.addEventListener("mouseenter", () => gsap.to(c, { y: -10, rotate: 0, duration: 0.3 }));
  c.addEventListener("mouseleave", () => gsap.to(c, { y: 0, duration: 0.3 }));
});
```
Shape-morph accent (MorphSVG) for a badge or sticker that changes on hover:
`gsap.to("#shapeA", { morphSVG: "#shapeB", duration: 0.6, ease: "power2.inOut" })`.
Verify the actual packages mechanic before copying. Do not rely on this recipe alone.

---

## 4. bleibtgleich'26 — bleibtgleich.dev

**Liked:** Work section. Menu bar. Text animation.

**Tech detected:** GSAP 3.15, ScrollTrigger, SplitText, MorphSVG, CustomEase, Observer, Barba, Lenis, Webflow; 2 canvases.

**Animation type**
- Work section (portfolio list or grid with hover or scroll reveals).
- Animated menu with staggered links.
- Character or word-level text animation. Awwwards lists filter and effect treatments.

**Replicate**

Full-screen menu with staggered links:
```js
const menu = gsap.timeline({ paused: true })
  .to(".menu", { clipPath: "inset(0% 0% 0% 0%)", duration: 0.7, ease: "expo.inOut" })
  .from(".menu a", { yPercent: 100, stagger: 0.06, duration: 0.7, ease: "power4.out" }, "-=0.3");
let isOpen = false;
document.querySelector(".menu-toggle").addEventListener("click", () => {
  isOpen ? menu.reverse() : menu.play();
  isOpen = !isOpen;
});
```
(Start with `.menu { clip-path: inset(0 0 100% 0) }` and each link inside an `overflow:hidden` wrapper.)

Character text animation:
```js
SplitText.create(".split", { type: "chars", autoSplit: true,
  onSplit: (s) => gsap.from(s.chars, { yPercent: 120, rotate: 8, stagger: 0.02, duration: 0.8, ease: "power4.out",
    scrollTrigger: { trigger: ".split", start: "top 85%" } }) });
```
Work list: rows of project names; on hover show the preview image (see cursor-follow recipe in the dark file, Bulletproof section).

---

## 5. Mosby's Files — mosbyfiles.com

**Liked:** Archives.

**Tech detected:** Lenis; ~21 SVGs. Per Awwwards: a research-driven archive with a CSS-only skeuomorphic folder system, with unusual navigation and transitions.

**Animation type:** Folder/file interface where opening and switching items looks like handling physical folders. Built largely with CSS (per Awwwards), so it is lightweight.

**Replicate**
```css
.folder { transform-origin: bottom; transition: transform .5s cubic-bezier(.2,.8,.2,1); }
.folder:hover { transform: translateY(-12px) rotateX(8deg); }
.folder[aria-expanded="true"] .folder-front { transform: rotateX(-70deg); }
```
Use `:has()`, `details/summary` or checkbox state for open/close with no JS. Add GSAP only for the cross-folder transition.
Good for: archives, case-study libraries, document or catalogue pages.

---

## 6. Bucks Sauce — buckssauce.com

**Liked:** Product card animation. "Why Bucks Sauce" section. Reviews. Nav bar. Bold and big text. Side menu bar. Clean sign-up form.

**Tech detected:** Lenis; ~67 SVGs, 6 canvases. (GSAP not exposed.) Awwwards: small-batch BBQ sauce e-commerce with icons, vertical menu and a strong brand personality.

**Animation type**
- Product cards with hover or scroll motion on the bottle and details.
- A benefits section ("Why Bucks Sauce").
- Review section.
- Large, bold type used as the main visual.
- Vertical/side menu.
- Simple, clean sign-up form.

**Replicate**

Product card (tilt, lift, sticker pop):
```js
document.querySelectorAll(".product-card").forEach((card) => {
  const img = card.querySelector(".bottle");
  const rx = gsap.quickTo(img, "rotationY", { duration: 0.5, ease: "power3" });
  const ry = gsap.quickTo(img, "rotationX", { duration: 0.5, ease: "power3" });
  card.addEventListener("mousemove", (e) => {
    const r = card.getBoundingClientRect();
    rx(((e.clientX - r.left) / r.width - 0.5) * 20);
    ry(-((e.clientY - r.top) / r.height - 0.5) * 20);
  });
  card.addEventListener("mouseleave", () => { rx(0); ry(0); });
});
gsap.from(".sticker", { scale: 0, rotate: -30, ease: "back.out(2.5)", scrollTrigger: ".product-card" });
```
Big type as design: set headlines at `clamp(4rem, 12vw, 14rem)`, tight line-height, with a scroll-velocity marquee between sections.
Side menu: fixed vertical list of section links with the active one highlighted via ScrollTrigger `onToggle`.
Sign-up form: single field + button, large target, success state that swaps in with a short scale/fade. Nothing else on the form.
Best fit for Merch Express product pages and promotions.

---

**Why-section and reviews:** use real, specific review text and names. Present reviews as a horizontal marquee or stacked cards with a small rotation per card so they feel handled, not templated.

---

## 7. RPA Comunicación — rpacomunicacion.com

**Liked:** Preloader. One-page-to-another animation and flow.

**Tech detected:** GSAP 3.12.7, ScrollTrigger, SplitText, MorphSVG, Observer, Lenis, WordPress.

**Animation type:** Branded preloader plus page transitions where each page exits and enters with a colour/type-led animation. Awwwards notes colour, type, graphics and custom interactions translating the brand system.

**Replicate:** Combine the SVG preloader recipe (Two26, section 1) with the Barba curtain recipe (Extrafazant, section 2), and tint the curtain in the next page's brand colour:
```js
gsap.set(".curtain", { backgroundColor: next.container.dataset.color });
```
This also proves GSAP and ScrollTrigger work on WordPress, not only Webflow.

---

## 8. Crav Burgers — cravburgers.shop

**Liked:** "Perfect use of 2D animation for foods." SVG/PNG animations. Footer.

**Tech detected:** Lenis; ~20 SVGs, ~42 images. (GSAP not exposed.) Awwwards: playful burger ordering concept with SVG-driven type and motion.

**Animation type:** Flat 2D food art, split into separate SVG/PNG layers (bun, patty, toppings, sauce), animated by scroll and hover: items drop, stack, bounce and rotate. Strong colour, big type, a playful footer.

**Replicate**

Ingredient stack that assembles on scroll:
```js
gsap.timeline({ scrollTrigger: { trigger: ".burger", start: "top 60%", end: "+=120%", scrub: 1, pin: true } })
  .from(".layer", { yPercent: -250, rotate: () => gsap.utils.random(-25, 25), autoAlpha: 0,
    stagger: 0.25, ease: "bounce.out" });
```
Idle motion: `gsap.to(".sesame", { y: -8, rotate: 6, repeat: -1, yoyo: true, duration: 1.6, ease: "sine.inOut", stagger: 0.1 })`.
Asset note: export each ingredient as a separate transparent PNG or SVG, same canvas size and registration point, so layers line up when animated. Keep a consistent flat style, outline weight and shadow. This asset prep decides quality more than the code does.
Best fit for Merch Express: layered product or garment pieces (tee, cap, hoodie, logo) that stack and bounce in.

---

## 9. Sowieso Wero — sowieso.wero-wallet.eu

**Liked:** Bold and confident 2D animations. Phenomenal artwork for the 2D design and animations.

**Tech detected:** Lenis; ~4 SVGs, no common animation globals exposed (likely bundled or custom, or video/Lottie-style assets). Awwwards: colourful, scroll-based, with transitions.

**Animation type:** Large, flat, brand-coloured illustrations with confident motion (big shapes, overshoot, simple loops). The artwork quality is the main reason it works.

**Replicate**
- Commission or design a small illustration kit first (3–5 shapes/characters in 3–4 brand colours).
- Animate with strong easing and overshoot rather than subtle fades:
```js
gsap.from(".shape", { scale: 0, rotate: -45, stagger: 0.1, duration: 0.9, ease: "elastic.out(1, 0.6)",
  scrollTrigger: { trigger: ".hero-art", start: "top 70%" } });
```
- For complex character animation, export from After Effects as Lottie and control playback with ScrollTrigger (`lottie.goToAndStop(frame, true)` scrubbed to scroll progress).
- Keep headline type huge and flat colour backgrounds clean so the artwork does the talking.

---

## Cross-site patterns worth reusing

1. **SVG or illustrated preloader** that matches the brand (Two26, Neutomni, RPA).
2. **Barba/curtain page transitions** with the next page's colour (Extrafazant, RPA).
3. **Layered 2D art** split into clean SVG/PNG parts and animated with scroll and hover (Crav, Wero, Two26).
4. **Big, bold type** as the main visual (Bucks Sauce, Neutomni).
5. **Personality in utility pieces**: FAQ, packages, sign-up form, footer.

## Where this fits our sites
- **Merch Express:** Crav Burgers (layered product art), Bucks Sauce (product cards, reviews, bold type) and Neutomni (packages). This is the main place to find "very unique" ideas, since the layered-illustration approach suits custom apparel with logos.
- **Aurix Lab:** FAQ and footer ideas only. Keep its dark premium style.

## Fit and caveats
- Strongest evidence (library detected and feedback specific): Two26, Extrafazant, bleibtgleich, RPA.
- Interpreted from short notes, so verify before copying: Neutomni packages, Bucks Sauce details, Mosby folder behaviour, Wero's motion method.
- Webflow users: custom GSAP code in the project settings works for most recipes. Barba needs extra care with Webflow's own interactions.
