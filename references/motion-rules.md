# Motion Rules

**Core principle (team rule):** scrolling must feel seamless. Even when a section is pinned, things keep moving so the scroll never stops. A pin is never a dead stop.

Numbers marked *(proposed)* are starting defaults for Claude to use, not measurements from the sites. Adjust them when the team says so.

---

## 1. The never-stop rule

1. **Every scroll increment inside a pinned section produces visible change.** If the user scrolls and nothing on screen changes, the pin is broken.
2. **Tie pinned motion to scroll (scrub), not to a timer.** Scrubbed motion keeps responding as the user scrolls. A timed animation that plays while the page waits creates a stop.
3. **Pin length matches the content.** Roughly one viewport height of scroll per meaningful step. Longer than that means the user is scrolling through nothing. *(proposed: no pin longer than about 3 viewport heights without a new step appearing)*
4. **No holds.** An "image pause" is allowed only if something on screen still moves while the image stays: a slow zoom or drift, a caption or detail progressing, a progress rail filling.
5. **Pins must hand off cleanly.** The next section should begin entering before the pinned one has fully finished, so there is no beat where the page sits still.
6. **No pin for a static diagram.** A headline with a ring or labels around it that does not change is exactly what to avoid (see `bad-examples.md`, the Everything. Connected. section).

### What counts as "moving"
- Steps swap in and out (copy, visual, number).
- Elements travel, scale, rotate or draw (SVG strokes) as scroll progresses.
- A progress element (bar, counter, rail) advances.
- Background layers move at different speeds (parallax).

### What does not count
- A pinned screen with a single fade-in that finishes in the first 5% of the pin.
- Decorative ambient loops that have nothing to do with the content.

---

## 2. Smooth scroll baseline

- Use Lenis (or the platform equivalent) for smooth scrolling and connect it to ScrollTrigger so both agree on scroll position.
- Use a small scrub smoothing value so motion eases rather than jerks. *(proposed: `scrub: 0.5` to `1`)*
- Avoid hard `snap` that locks the page into place. If steps need snapping, use a soft snap with a short ease so scrolling never feels trapped.
- Do not hijack scroll direction (vertical scroll turning into horizontal movement) unless the content is a genuine sequence. Never on touch devices without a fallback.

```js
gsap.registerPlugin(ScrollTrigger);
const lenis = new Lenis();
lenis.on("scroll", ScrollTrigger.update);
gsap.ticker.add((t) => lenis.raf(t * 1000));
gsap.ticker.lagSmoothing(0);
```

---

## 3. Timing and easing defaults *(proposed)*

| Motion | Duration | Ease |
|---|---|---|
| Text/headline entrance (masked lines) | 0.8–1.2s | `power4.out` |
| Element entrance (fade + rise) | 0.6–0.9s | `power3.out` |
| Stagger between items | 0.05–0.1s | |
| Hover in/out | 0.2–0.4s | `power2.out` |
| Page transition (curtain) | 0.6–0.7s each way, under 1.4s total | `expo.inOut` |
| Preloader | under 2.5s, ends by revealing the hero | `power4.inOut` |
| Playful overshoot (vibrant brands only) | 0.7–1s | `back.out(1.4–2.5)` or `elastic.out(1, 0.6)` |

- One easing family per site so the motion feels like one voice.
- Dark/premium sites (Aurix Lab): long smooth eases, low overshoot, restrained.
- Vibrant/retail sites (Merch Express): can use overshoot and bounce, kept to key moments.

---

## 4. Content must survive without animation

- Page content must be visible if JavaScript fails, loads late, or animations are off. Set initial hidden states from JS, not from CSS alone.
- Respect `prefers-reduced-motion`: replace scroll-driven motion with simple fades or none, and remove pins.
- Never leave a viewport blank while waiting for a trigger. If a reveal has not fired, the user should still see the content or a placeholder with real structure.

```js
const mm = gsap.matchMedia();
mm.add("(prefers-reduced-motion: no-preference)", () => { /* full motion */ });
mm.add("(prefers-reduced-motion: reduce)", () => { /* static or fade only */ });
```

---

## 5. Mobile

- Simplify or remove pins on small screens. Replace long pinned sequences with stacked sections.
- Replace horizontal scroll-jacking with native swipe or a vertical stack.
- Reduce parallax and particle counts.
- Keep key text large and readable (see `INDEX.md` always-on rules).
- Test on a mid-range phone, not only on a desktop.

---

## 6. Performance

- Animate `transform` and `opacity` only. Avoid animating layout properties (width, height, top, left) except where unavoidable.
- Lazy-load video and canvas below the fold. Videos: muted, `playsinline`, `preload="metadata"`.
- Use `will-change` sparingly and remove it after the animation.
- Call `ScrollTrigger.refresh()` after images, fonts or page transitions change layout.
- Kill and re-create animations on page transitions to avoid leaks.

---

## 7. Preloaders

- Branded, short (under 2.5s), and they **hand off**: the preloader's exit reveals the hero's entrance, not a blank page.
- Show real progress or a brand animation (counter, SVG draw), not a generic spinner.
- Skippable or instant on repeat visits. *(proposed)*

---

## 8. Page transitions

- Use only when the platform supports it cleanly (Barba or similar on Webflow and custom builds). See `platform-notes.md`.
- Reinitialise scroll animations after every transition and reset scroll position.
- Keep navigation fixed outside the swapped container.

---

## 9. Applying this to a known problem: Aurix "Everything. Connected."

The section pins the page and shows a ring with six labels, but nothing changes. To meet the never-stop rule, it must do at least one of the following while pinned:
- Walk through the six services one by one (each highlights, expands and shows what it does and how it links to the others), scrubbed to scroll.
- Draw the connections between the services as scroll advances, so the user watches the system assemble.
- Feed a live progress indicator (step 1 of 6) so scroll always has a visible effect.

Whichever is chosen, scroll distance used by the pin must equal the number of steps, and it should hand off to the next section without a pause.
