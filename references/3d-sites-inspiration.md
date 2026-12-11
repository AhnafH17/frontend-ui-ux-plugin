# 3D sites inspiration

Load this file when a request asks for 3D, WebGL, Three.js, particles or a "wow" hero, or when the client is architecture, real estate, a creative agency, a video editor or a social media agency.

Sources: Awwwards Sites of the Day, checked 2026-12-11. Each entry has the owner's feedback, what the live page loaded, and our recipe. "Observed" means seen in the live page (files, libraries, screen). The recipes are our own build approach, not the sites' code.

We have no 3D artist. Everything here must be buildable with code, simple geometry, images, or assets made through MCP tools.

---

## Quick index

| I need... | Use | Priority |
|---|---|---|
| A storytelling scroll that stays smooth and fast | One Grain | Must learn |
| An architecture or real estate site | Santal | Must learn for that client type |
| A portfolio, showreel, agency or social media site | Premotio | High |
| Kinetic or cycling text (2D) | Santal | High |
| Media-led hero with a subtle 3D background | Carmelo Bisignano | Medium |
| A cinematic space or atmosphere look | Singularity Group (visuals only, not its speed) | Medium |
| A strong footer | Adaptive (footer only) | Medium |
| A story site, as a warning | Zirconia | Learn what to avoid |
| A detailed product model | Venus Aurelia | Reference only |
| A product card that turns on scroll | Andrew | Low |

Dropped: Mecha ("nothing here").

---

## Must learn

### One Grain — https://onegrain.world/
**Feedback:** "I want the agent to know how to build stuff like this, optimized as this as well."

**What it is:** a story told by one particle system. You follow a single grain of sand through chapters (magma, nature, industry, now). Particles reshape for each chapter while the text changes beside them.

**Observed:**
- Three.js r186, one canvas, no 3D model files at all. All shapes are generated in code.
- The canvas renders at roughly the screen's real size, not 2x or 3x, so the GPU never draws more pixels than needed.
- Page is about 48,600px tall with 15 sections, so scroll distance is long but something changes on every scroll step.
- Fixed UI: chapter labels with a side progress rail, a years counter top right, "Listen" and "Motion on" toggles.
- Chapter text is real HTML (large display heading, small meta labels like temperature and depth).

**How to build:**
1. One `THREE.Points` with one `BufferGeometry`. For each chapter, precompute a Float32Array of target positions (sphere, terrain, pile, scatter, etc.) in code.
2. Store two targets as attributes (`aFrom`, `aTo`) and blend in the vertex shader with a `uProgress` uniform. The CPU never loops over particles per frame.
3. Add a little noise movement in the shader (`uTime`) so particles drift even when the user stops scrolling.
4. GSAP ScrollTrigger maps each chapter section to `uProgress` with `scrub: true`. When a chapter ends, swap the attributes to the next pair.
5. The canvas is `position: fixed` behind the HTML. Chapter text sits in normal sections that scroll over it.
6. A highlighted "hero" particle (the grain) is a separate small sprite that follows one index of the array.

**Optimization rules to copy:**
- `renderer.setPixelRatio(Math.min(devicePixelRatio, 1.5))`. Lower it on mobile.
- Particle count: about 20k–60k on desktop, half on mobile. Test on a mid laptop.
- All motion on the GPU through uniforms. No per-particle JavaScript per frame.
- Points use a small soft round sprite or a shader-drawn circle. No textures per particle.
- Pause rendering when the tab is hidden or the canvas is off screen.
- Provide a "Motion off" toggle and respect `prefers-reduced-motion` with a still frame per chapter.
- No model downloads. The page should load fast because it only ships code.

**Warning:** the scroll is very long. For our sites, keep chapters shorter (around 1–1.5 viewports each) so no stretch feels empty. See Zirconia below.

**Fit:** the replacement for Aurix Lab's "Everything. Connected." pinned section. Particles regroup into each connected service while the text updates, so the pin always shows movement.

### Santal — https://santalarch.com/
**Feedback:** "Something that we should have the agent learn when we work on an architectural portfolio website or a real estate client's website. The 2D animation for texts here are also phenomenal."

**What it is:** a minimal architecture studio site. Huge "SANTAL" wordmark across the top, a thin line grid with menu items sitting on the grid lines, a short statement. Scrolling enters a dark 3D space where words (Architecture, Perception, Experience, Defines, Shapes, Refines, Feel, Touch, Hear) sit on the faces of angled cubes and the camera turns through them.

**Observed:**
- Three.js r183, Lenis smooth scroll, one Draco-compressed GLB (a door), 4 canvases.
- Words are split into spans (`words-wrap`, `word-item`, an `active` class). A short word cycles through "see / hear / touch / feel".
- Font: Helvetica. Black, white and grey only. An "invert color" switch in the corner.
- The grid lines and nav labels align to the same columns, which makes it feel architectural.

**How to build the 3D word space:**
1. Create a few thin box outlines (`EdgesGeometry` + `LineBasicMaterial`, low opacity) at different angles.
2. Put words on planes using `troika-three-text` or canvas textures. Repeat words with different sizes and opacity for depth.
3. Group everything and scrub group rotation and camera position with ScrollTrigger. Rotate on two axes so the words swing from diagonal to near vertical, as in the live site.
4. Fog or opacity by distance so far words fade to grey.
5. One real architecture element (the door) can be a simple GLB, or a box made in code.

**How to build the 2D text animations:**
- Word cycler: stack words in one line box, show one at a time with a vertical slide and clip (`overflow: hidden`, translateY 100% → 0 → -100%), every 1.5–2s.
- Headline reveal: split into lines with SplitText, each line slides up from a mask with a short stagger.
- Grid: draw the column lines as 1px borders, and animate their scaleY from 0 to 1 on load.

**Fit:** default direction for architecture, interior and real estate clients. Keep the tight grid, one neutral grotesk, monochrome palette and big wordmark.

---

## High priority

### Premotio — https://premotio.com/
**Feedback:** "Amazing if it's for a social media agency type, a video editor's portfolio website or something like that. Can be applied in the Aurix Lab website."

**What it is:** a ring of poster and video cards spinning around a vertical axis, with blur and colour fringing toward the edges. A light grey page and a simple pill nav.

**Observed:** Three.js r186, Lenis, no model files. The ring is made from images.

**How to build:**
1. N planes (16–30), angle `a = i / N * 2π`, position `(sin a * r, 0, cos a * r)`, `rotation.y = a`.
2. Use project thumbnails or short muted videos as textures (`VideoTexture` for a few, images for the rest).
3. Bend each plane slightly in the vertex shader so the ring looks round.
4. Idle spin plus ScrollTrigger scrub that speeds it up and tilts the ring.
5. Blur and chromatic split at the edges via a simple post-processing pass, or skip it on mobile.
6. On hover, slow the ring and scale the card nearest the centre.

**Fit:** Aurix Lab portfolio or case study entry, agency and video editor portfolios, social media agency heroes. It could also fix Merch Express collection pages, as a "browse the range" ring.

---

## Medium priority

### Carmelo Bisignano — https://www.carmelobisignano.com/
**Feedback:** "Looks like a good website, good use of media and 3D there."

**What it is:** dark product designer portfolio. Big two-weight headline (light + bold), a faint dotted wave field behind it that reacts to the pointer, then media-rich project sections.

**Observed:** GSAP, 3 canvases. The 3D is a background, not the subject.

**How to build:** a grid of `THREE.Points`. The vertex shader raises points with sine waves plus a bump near the pointer. Keep opacity low (around 0.15–0.3) so the headline stays the focus. Media below loads as normal HTML images and video.

**Fit:** Aurix Lab hero background. It adds depth without a heavy scene.

### Singularity Group — https://singularitygroup.nl/en/
**Feedback:** "Awesome space effects, a bit slow and laggy but clarity of the 3D models are something to look at."

**What it is:** a corporate holding site told as a journey through space: shooting stars on black, then a sharp nebula landscape with serif text on top.

**Observed:** Three.js r170, no model files, 4 canvases. The landscape looks very crisp.

**Copy:** the crisp look. Use high-resolution textures on a few layered planes, depth at different distances, small sharp star sprites, and a slow camera move.

**Avoid:** the lag and the long near-black stretches between scenes. Use the One Grain optimization rules, preload the next scene's textures, and never leave a screen almost empty.

### Adaptive — https://weareadaptive.com/
**Feedback:** "Love the footer, some animations are really smooth but I don't like the 3D animation here."

**Keep:** the footer and the smooth 2D motion. **Do not copy:** the 3D blocks video.

**Footer, observed:** dark, five aligned columns (services, knowledge, legal, about text, social icons with an outline "Let's talk" button), then a giant full-width wordmark with the logo bars below the links, then small legal text.

**How to build the footer:** a grid of link columns, then the brand name set at full container width (fit with `font-size: clamp()` or an SVG wordmark). Animate the wordmark in on scroll with letters rising from a mask. Fit: any of our sites. It also answers the CPC Clinics "footer is crowded" problem by giving it one strong focal element.

---

## Learn what to avoid

### Zirconia — https://zirconia.mesenka.com/
**Feedback:** "Good use of storytelling type of website, but not very smooth and too much scrolling."

**What it is:** a narrated story that scrolls from a smile down into a zirconia crown. Particle clusters in a cube lattice with thin connecting lines, on cream. Enter screen with "Enter" and "Enter without sound".

**Observed:** Three.js r183, no model files.

**Lessons:**
- Keep the idea: a story that zooms from the familiar to the microscopic.
- Too much scroll per idea makes it feel empty and slow. Each chapter must change something visible every scroll step and end within about 1.5 viewports.
- Not smooth: keep particle counts and pixel ratio under control (One Grain rules), and use Lenis.
- Offering a no-sound entry is a good pattern to keep.

---

## Reference only

### Venus Aurelia — https://venusaurelia.com/en
**Feedback:** "Awesome use of 3D, but nothing too creative."

**Observed:** Three.js r186, a detailed yacht GLB, an MP4 sunset background, and a loader you must click.

**Use it for:** how to present one detailed model cleanly (camera keyframes, soft environment lighting, video behind the model). Only when a client provides or buys the model. Do not copy the click-to-enter loader.

### Andrew — https://www.andrew.cards/
**Feedback:** "Pretty good but nothing special."

**Observed:** Three.js r184, card GLB meshes. A card stays centred while a blurred serif headline sharpens on scroll. Low priority; the blur-to-sharp text reveal is the one reusable trick.

---

## Shared 3D rules

1. Pick the cheapest technique that works: CSS 3D or video, then code-made geometry or particles, then a simple model, then a detailed model.
2. Important text is always real HTML at readable size. Never put key content only inside the canvas.
3. Every scroll step changes something. No frozen pins and no long empty stretches (Zirconia, Singularity).
4. Performance: pixel ratio capped at 1.5 (2 at most), GPU-driven motion, lazy-load models, Draco compress any GLB, pause when off screen, test on a mid laptop and a phone.
5. Fallbacks: a still image for `prefers-reduced-motion`, no WebGL and weak mobiles. Offer a motion toggle on long story pages.
6. Loaders must finish quickly and never need a click to enter.
7. Platforms: Webflow and WordPress get one container plus a scoped module script. Shopify gets a Liquid section with the script and assets in the theme.
