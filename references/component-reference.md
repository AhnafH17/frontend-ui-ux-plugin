# UI Component Reference (for Claude — front-end design plugin)

Compact lookup of components from five libraries, grouped by **what the component does** so Claude can pick one without opening the source site.
Scraped Nov 2026 from: Aceternity UI, Magic UI, shadcn/ui, 21st.dev community, v0.

**Not a toolkit to use on every site.** Reference only. Pick one or two components per page, only where they carry a purpose.

## How to read an entry
`Name [src] — what it does. Use: where it fits. ⚠/★ note`

**Source tags:** `AC` Aceternity · `MU` Magic UI · `SH` shadcn/ui · `21` 21st.dev · `V0` v0
**Flags (my judgment, not the sites'):**
- ★ = distinctive or editorial. Less likely to look templated. Prefer these.
- ⚠ = heavily overused in AI-generated landing pages. Skip it unless the brand specifically calls for it.
- (no flag) = fine and neutral.
- `Pro` = paid (Aceternity "All-Access" blocks/templates). Free components are copy-paste.

**Confidence note:** AC descriptions and most of 21st come from the sites' own descriptions. MU and SH pages only list names, so those descriptions come from how the components are known to behave and should be checked in the live preview before a build depends on them.

---

## QUICK LOOKUP: need → category

| I need… | Go to |
|---|---|
| A stronger first screen | §1 Hero |
| Background that isn't flat | §2 Backgrounds |
| Headline/body text with life | §3 Typography |
| Better image presentation | §4 Images & media |
| Hover-reactive cards, borders | §5 Cards |
| Scroll-driven storytelling | §6 Scroll |
| Nav / menu / dock | §7 Navigation |
| Buttons and CTAs | §8 Buttons |
| Custom cursor / pointer effects | §9 Cursor |
| Forms, inputs, upload | §10 Forms |
| Modals, tooltips, loaders, empty states | §11 Overlays & feedback |
| Trust, reviews, logos, stats | §12 Social proof |
| Maps, globes, timelines, code | §13 Data & storytelling |
| Device frames, product demo | §14 Product showcase |
| Whole sections/pages/templates | §15 Blocks & templates |
| Plain functional UI (tables, selects…) | §16 shadcn foundation |
| Chat / AI product UI | §17 AI interfaces |

---

## 1. HERO & FIRST SCREEN

### 1a. Scroll-transforming heroes (hero changes as you scroll)
- Scroll media expansion hero [21] — small media expands to full-bleed on scroll. Use: video/photo-led brands. ★
- Scroll Morph Hero [21] — hero elements morph into next layout on scroll. Use: portfolio, agency. ★
- Container Scroll Animation [AC, 21] — framed screen tilts flat as you scroll. Use: showing a product or dashboard. Common but clean.
- Hero Parallax [AC, 21] — rows of images/screens shift at different speeds under the headline. Use: work showcase.
- Fey.com Macbook Scroll [AC] — image rises out of a laptop screen. Use: SaaS/product. ⚠ if used for no reason.
- Parallax Hero Images [AC] — mouse-driven depth, images blur-fade in at different layers. Use: image-heavy brands.
- Floo Landing Scroll Story, Smooth Scroll Hero, Scroll Hero Section [21] — scroll-led narrative heroes.

### 1b. Editorial / photo-led layouts (hero built from images, not effects)
- Editorial Collage Hero [21] — overlapping photo collage around headline. ★ Use: lifestyle, retail, creative.
- Centered Hero with Image Fan [21] — fanned image cards behind centered text. Use: retail, events, apparel.
- Split Hero With Image Cards, Hero with group of images [21] — text one side, image cluster other.
- Minimalist Hero Fashion [21 Kokonut] — sparse, type-led. ★
- Slat Shutter Hero, Glyph Curtain Hero [21] — image revealed through slats or glyph shapes. ★

### 1c. Shader / generative heroes (WebGL background carries the hero)
- Animated Shader Hero, WebGL Shader, Shader Animation, Halftone Shader Hero [21] — real-time shader behind text. Use: tech, creative, premium dark brands. ★ if custom colours.
- Liquid Sculpture Hero, Luminous Topography, Glass Prism Hero, Glass Headline Hero [21] — glass/liquid look. ★ Use: premium/modern.
- AC Shaders (4+ blocks, Pro), Cloud Shader, Dither Shader [AC] — reusable shader backgrounds.
- Gradient/aurora hero backgrounds (Aurora Background, Gradient Blur Bg, Radial Glow) — ⚠ most common AI look.

### 1d. Typographic heroes
- Variable Font Proximity Hero [21] — letter weight reacts to cursor. ★
- Minimalist Spotlight Hero with Kinetic Typography [21] — ★
- Hero Highlight [AC] — headline with highlighter-stroke reveal. Use: one key phrase.
- Container Text Flip / Flip Words in hero [AC] — rotates one word. ⚠ if overused ("Build faster / smarter / better").

**Hero rules:** the value statement must be readable at normal body+ size, never a tiny eyebrow. A hero needs content above the fold, not an empty animation canvas.

---

## 2. BACKGROUNDS & ATMOSPHERE

### 2a. Static patterns (quiet, safe, no motion)
- Grid / Dot Backgrounds [AC], Grid Pattern, Dot Pattern, Hexagon Pattern, Striped Pattern [MU] — structure behind a section. Use: technical, clean brands. Keep faded at edges.
- Scales [AC] — repeating diagonal/horizontal/vertical line pattern. Use: texture without noise.
- Noise Texture [MU] — grain overlay. ★ Use: adds tactility; pairs with gradients.
- Vignette Grid Background [21] — grid fading toward edges.

### 2b. Slow ambient motion (supports content, does not compete)
- Background Gradient Animation [AC] — slowly shifting gradient. Use: soft brand backdrop.
- Noise Background [AC] — animated gradient + grain. ★
- Dotted Glow Background [AC] — dots pulse with glow. Use: tech.
- Light Rays [MU] — soft light shafts. Use: hero accent. ★
- Flickering Grid, Animated Grid Pattern, Retro Grid [MU] — animated grid. Retro Grid ⚠ (synthwave look).
- Floating 3D Particles [MU] — particles with depth. Use: sparingly.
- Ripple [MU], Background Ripple Effect [AC] — concentric ripples; AC one reacts to click.
- Aurora Background [AC, 21] ⚠ — soft northern-lights gradient. Most overused.

### 2c. Shader / material backgrounds (premium look, heavier)
- Shaders [AC Pro], Cloud Shader [AC] — drifting procedural clouds.
- Dither [MU], Dither Shader [AC] — ordered dithering for retro-print look on images/bg. ★
- Liquid Glass [AC] — glass surface that refracts what's behind it. ★ Use: cards/buttons/nav over rich imagery.
- Chromatic Image [AC] — colour separation, displacement and tilt on an image. ★
- Backlight [MU] — glowing light behind an element.
- 21st.dev "Shaders" category: 684 components.

### 2d. Light, beam and star effects (⚠ mostly overused, use only when theme is space/tech/night)
- Spotlight / Spotlight New [AC] — cone of light. Lamp Section Header [AC] — Linear-style glowing lamp.
- Background Beams, Beams With Collision, Background Lines [AC] — SVG beam paths. Lines (from height.app) is the cleanest.
- Meteors [AC, MU], Shooting Stars, Sparkles, Glowing Stars, Vortex [AC] ⚠ — "AI-landing-page" signature. Avoid for non-tech brands.
- Warp Background [MU] — warp-speed lines. ⚠

### 2e. Interactive backgrounds (react to cursor)
- Background Boxes [AC] — grid cells highlight on hover.
- Interactive Grid Pattern [MU] — grid squares light up under cursor.
- Canvas Reveal Effect [AC] — dot field expands on hover (Clerk style). ★ Use: inside cards.
- Background Cubes Grid [AC] — 3D cubes ripple under cursor. ★
- Webcam Pixel Grid [AC] — webcam turned into pixel grid. Niche, novelty.

**Background rule:** a background fills space but must never replace content. Empty animated canvas is still dead space.

---

## 3. TYPOGRAPHY & TEXT

### 3a. Entrance reveals (text appears on load / in view)
- Blur Fade [MU, 21] — fades in with blur; works on text or any block. Use: general entrance. Safe default.
- Text Generate Effect [AC] — words fade in one by one.
- Text Animate [MU] — preset animations (blur, slide, scale) by word/char/line.
- Vertical Cut Reveal, Motion Blur Text, Blur Reveal, Slide Up Reveal, Soft Blur In, Words Stagger [21] — char/word reveals. ★ Vertical Cut is cleanest.
- Text Reveal, Dia Text Reveal [MU, 21] — scroll-linked reveal where words darken as you scroll. ★ Use: manifesto/about paragraph.
- Scroll Fill Headline [21] — headline fills with colour on scroll. ★
- Encrypted Text [AC], Hyper Text [MU], Decrypt/Text Scramble [21] — scramble-to-resolve. Use: tech/security brands.

### 3b. Word swapping (one word changes)
- Flip Words, Container Text Flip, Layout Text Flip [AC]; Word Rotate [MU]; Text Rotate, Text Loop, Text Roll [21]; Morphing Text [MU] — rotates key word. Use: one place only per page. ⚠ when used as generic "Build X" tagline.
- Layout Text Flip [AC] — surrounding text reflows as word changes.

### 3c. Emphasis / highlight (draw attention to a phrase)
- Text Highlighter [MU], Hero Highlight [AC], Pointer Highlight [AC] — marker-style highlight / border with cursor tag. ★
- Line Shadow Text [MU] — striped shadow behind big type. ★
- Animated Shiny Text, Shimmering Text, Text Shimmer [MU, 21] — light sweeps across text. Use: small badge/eyebrow only. ⚠ in headlines.
- Animated Gradient Text, Aurora Text, Colourful Text [MU, AC] — gradient fill. ⚠ rainbow gradients.
- Canvas Text [AC] — flowing coloured lines clipped to the letters. ★
- Squiggly Text [AC] — wobbly SVG displacement. ★ playful brands.
- Outline Text [21] — stroke-only large type. ★

### 3d. Hover / cursor-reactive text
- Text Hover Effect [AC] — outline/gradient traces on hover (x.ai style). ★
- Variable Font Proximity, Text Cursor Proximity Scale [21] — weight/scale follows cursor. ★
- Kinetic Text, Text 3D Flip [MU]; Depth Flip Text [21] — letters move/flip. ★
- Fancy Text Hover, Variable Font Hover Nav [21].

### 3e. Scroll-linked text
- Scroll Based Velocity [MU] — ticker speed follows scroll speed. ★ Use: big-type separators.
- Sticky Scroll Reveal [AC] — text steps change beside a sticky visual.
- Text Along Path, Svg follow scroll [21].

### 3f. Counters and numbers
- Number Ticker [MU] — counts up in view. Use: stats row.
- Speed Counter [AC], Sliding Number, Animated Counter [21] — odometer-style.
- Text Flipping Board [AC] — Vestaboard split-flap display. ★ Use: schedules, rotating messages.

### 3g. Text + media
- Video Text [MU] — video playing inside the letters. ★
- SVG Mask Effect [AC] — hover to reveal what's under a mask.
- Text Reveal Card [AC] — move cursor to reveal hidden line.

### 3h. Novelty (use rarely)
- Typewriter Effect [AC], Typing Animation [MU], Sparkles Text [MU], Comic Text [MU], Rainbow Text [21], Spinning Text [MU] — ⚠ dated or gimmicky for most brands.
- ASCII Art [AC] — image → ASCII. Niche, ★ for tech/creative only.

**Text rule:** animation must not make the text less readable. Anything carrying the value proposition stays large, high contrast, visible without waiting on a trigger.

---

## 4. IMAGES & MEDIA

### 4a. Hover reveals and image interaction
- Focus Cards [AC, 21] — hover one card, others blur. Use: 3–6 image cards.
- Hover Image Links [AC] — list of text links, image follows hover. ★ Use: services/portfolio index.
- Direction Aware Hover [AC] — overlay slides in from the side the cursor came from.
- Lens [AC, MU] — magnifier over image/video. Use: product detail.
- Compare / Compare Slider [AC] — before/after drag. Use: design/print before-after, restoration work.
- Image Trail [21], Gravity Trail, Matrix Trail [AC] — images drop behind cursor. ★ editorial.
- Images Badge [AC] — badge that opens a small fan of images on hover.
- Zoomable Image [21], Grid Zoom Image [AC].

### 4b. Galleries and image grids
- Interactive Image Accordion, Expanding Cards, Hover Expand [21] — panels widen on hover. ★ Use: services or categories with strong photos.
- Animated Gallery, Scattered About, Photo Deck [21] — scattered/stack layouts. ★
- Masonry Grid [21] — uneven-height grid.
- 3D Marquee [AC] — tilted infinite image wall. Use: hero or logo/testimonial wall.
- Parallax Scroll [AC] — two columns scroll opposite ways.
- Infinite Card Grid, Disintegrating Gallery, Image Wave, Image Particles [AC Interactions, new] — playful, high-impact. ★
- Scroll Image Tunnel, Scroll Portrait Wall, Kinetic Scroll Gallery, Horizontal Scroll Gallery [21] — scroll-led galleries.
- Hanging Glass Gallery, Cylinder Tunnel Gallery, 3d orbit gallery, Img Sphere [21] — 3D showpieces. ★ but heavy; use for one hero moment.

### 4c. Image treatment effects
- Progressive Blur [MU, 21] — gradual blur on an edge. ★ clean way to blend text over image.
- Pixel Image [MU], Pixelated Canvas [AC], Dither Shader — stylized/retro treatment. ★
- Parallax Hero Images [AC] — layered depth.
- Zoom Parallax [21] — image scales up as you scroll.
- Aspect Ratio [SH] — locks image ratio.
- Image Generation Loader [AC] — pixel-scan loader over an image.

### 4d. Carousels and sliders
- Apple Cards Carousel [AC, 21] — large rounded cards, click to expand. Use: portfolio/case studies. Clean.
- Animated Testimonials [AC] — image + quote slider.
- Images Slider [AC] — full-page, keyboard nav.
- Preview Slider, Burn Carousel, Liquid Carousel [AC, new] — more experimental.
- Coverflow, Wheel, 3D Carousel, Card Fan Carousel [21].
- Carousel [SH, AC] — plain functional.
- Focus Blur / Stacked Card carousels [21].

### 4e. Marquees and logo walls
- Marquee [MU] — infinite scroller for logos/reviews. Use: trust strip.
- Infinite Moving Cards [AC] — looping review cards.
- Logo Clouds [AC Pro, 7+], Icon Cloud [MU] (3D sphere of icons).
- Fashion Video Marquee [21].

---

## 5. CARDS & CONTAINERS

### 5a. Hover-reactive cards
- 3D Card Effect [AC] — layers lift on hover. ⚠ common.
- Glare Card [AC], Glare Hover [MU] — light glare slides over (Linear style). ★ subtle, premium.
- Comet Card [AC] — tilt with perspective (Perplexity Comet style).
- Wobble Card [AC] — shifts on mouse move.
- Magic Card, Card Spotlight [MU, AC] — cursor-following radial glow inside card. Common but tasteful.
- Evervault Card [AC] — hover reveals encrypted-looking text. Tech/security only.
- Card Hover Effect [AC] — highlight slides between cards in a grid.
- Neon Gradient Card [MU] — glowing gradient edge. ⚠
- Glowing Effect [AC] — border glow follows cursor (Cursor style). ★

### 5b. Animated borders
- Border Beam, Shine Border [MU] — light travels around border.
- Moving Border, Hover Border Gradient [AC] — for buttons/cards.
- Background Gradient [AC] — animated gradient behind card/button.
- ⚠ if applied to every card; use on one featured element.

### 5c. Expand, stack, drag
- Expandable Card [AC] — click to expand in place. Use: team, services.
- Card Stack [AC] — stacked cards cycle. Use: testimonials.
- Draggable Card [AC, 21] — tiltable, throwable.
- Layout Grid [AC] — grid item expands on click.
- Morphing Dialog [21] — card morphs into modal. ★
- Stacking card, Scroll Stacking Cards [21] — cards pile on scroll.

### 5d. Bento and layout grids
- Bento Grid [AC, MU] — mixed-size tile grid. ⚠ generic when tiles are filler; ★ when each tile is a real, distinct piece of content.
- Bento Grids blocks [AC Pro, 7+], Bento Gallery [21].

---

## 6. SCROLL EXPERIENCES

- Sticky Scroll Reveal [AC] — sticky visual, text steps scroll beside it. Use: process, features. Good when each step changes the visual.
- Tracing Beam [AC] — line follows scroll along content. Use: long articles, case studies.
- Timeline [AC] — sticky header + scroll beam. Use: company history, process.
- Google Gemini Effect [AC] — SVG paths draw on scroll.
- Container Scroll, Hero Parallax, Macbook Scroll — see §1a.
- Scroll Progress [MU] — top progress bar. Use: blog.
- Scroll Based Velocity [MU] — §3e.
- Horizontal scroll sections [21 Horizontal Scroll Gallery] — only for real sequences.
- Image Scroll Tunnel / Scroll Choreography [21].

**Pinning rule:** a pinned or scroll-jacked section must change something meaningful while pinned. A static ring or diagram that merely holds the page is a known bad pattern on our sites.

---

## 7. NAVIGATION & WAYFINDING

- Floating Navbar [AC] — hides on scroll down, shows on scroll up.
- Resizable Navbar [AC] — shrinks/narrows on scroll. ★ clean modern.
- Navbar Menu [AC] — dropdown panels animate between items. Use: mega-menu.
- Notch / Fluid Notch [AC] — floating pill nav with animated active state. ★
- Floating Dock [AC], Dock [MU] — macOS dock magnification. Use: creative/portfolio, few items.
- Sidebar [AC, SH] — expand on hover / collapsible. Use: dashboards.
- Tabs [AC animated, SH, shadcn Toggle Group].
- Sticky Banner [AC] — announcement bar that hides on scroll.
- Navigation Menu, Menubar, Breadcrumb, Pagination, Command (⌘K) [SH] — plain functional.
- Navbars blocks [AC Pro, 7+], Hero Section with Responsive Navigation [21].

---

## 8. BUTTONS & CTAs

- Magnetic Button [AC] — drifts toward cursor. ★ subtle, high polish.
- Interactive Hover Button [MU] — arrow slides in on hover. Clean, safe.
- Shimmer Button, Shiny Button, Pulsating Button [MU] — light sweep / pulse. Use: single primary CTA.
- Ripple Button [MU]. Rainbow Button [MU] ⚠.
- Stateful Button [AC] — loading → success states. Use: form submit.
- Pixel Prompt Button, Gooey Waitlist [AC, new] — playful. ★
- Liquid Glass Button [21] — 7.2K uses. Use: over imagery.
- Random Letter Swap CTA Buttons [21] — letters shuffle on hover. ★
- Tailwind CSS buttons [AC] — plain set.
- Button, Button Group, Toggle [SH] — functional base.

**CTA rule:** one primary button style per page. Motion is polish, not the message.

---

## 9. CURSOR & POINTER

- Following Pointer [AC] — label bubble follows cursor in an area.
- Pointer, Smooth Cursor [MU] — custom pointer with easing. ★
- Lens [AC, MU] — zoom lens.
- Pointer Highlight [AC] — highlight text with pointer + frame.
- Image/Gravity/Matrix Trail [AC, 21] — cursor leaves a trail.
- Cool Mode [MU] — particles from clicks. ⚠ gimmick.
- Rule: custom cursors need a fallback on touch devices and must not hide the real pointer on forms.

---

## 10. FORMS & INPUTS

- Placeholders And Vanish Input [AC] — placeholder cycles, text vanishes on submit.
- Gooey Input [AC] — expands search with gooey filter.
- File Upload [AC] — drag-drop with grid background.
- Signup Form [AC] — shadcn input + motion.
- Login & Signup blocks [AC Pro], Sign-in 96 [21], Auth Section [21].
- Contact Sections [AC Pro] — forms with micro-interactions.
- shadcn form pieces [SH]: Field, Input, Input Group, Input OTP, Textarea, Select, Native Select, Combobox, Date Picker, Calendar, Checkbox, Radio Group, Switch, Slider, Label, Kbd + forms integration (React Hook Form, TanStack Form).
- 21st "Forms" category: 1.8K.

---

## 11. OVERLAYS, FEEDBACK & STATES

### Overlays
- Animated Modal [AC] — animated compound modal.
- Animated Tooltip [AC] — avatar-stack tooltips follow cursor. Use: team avatars.
- Tooltip Card [AC] — card follows pointer on hover.
- Link Preview [AC] — hover link to see page preview.
- Hero Video Dialog [MU] — thumbnail opens video modal. ★ Use: demo/brand video.
- Dialog, Alert Dialog, Sheet, Drawer, Popover, Hover Card, Dropdown Menu, Context Menu, Tooltip, Toast [SH] — functional.

### Loading and progress
- Multi Step Loader [AC] — step-by-step loading screen.
- Loader, Image Generation Loader [AC], Spinner, Skeleton, Progress [SH], Animated Circular Progress Bar [MU].
- Guideline Fan Preloader [21].

### Empty, success, delight
- Empty States [AC Pro, 5+], Empty [SH].
- Confetti [MU] — celebrate success only.
- Animated Theme Toggler [MU] — light/dark switch.

---

## 12. SOCIAL PROOF & TRUST

- Animated Testimonials [AC] — image + quote slider. Clean.
- Testimonials [AC Pro, 9+; 21: 130] — grids, walls.
- Tweet Card [MU] — styled tweet/X embed.
- Avatar Circles [MU] — overlapping avatar row + count.
- Card Stack [AC] — rotating review cards.
- Infinite Moving Cards, Marquee — review wall.
- Logo Clouds [AC Pro], Marquee [MU] — client logos.
- Stats Sections [AC Pro, 4+], Number Ticker [MU] — numbers.
- 3D Marquee [AC] — image wall.
- World Testimonials Globe [21] — globe-based proof. ★
- Rule: show real names/logos/numbers. Fake-looking testimonials read as AI slop.

---

## 13. DATA, MAPS & STORYTELLING VISUALS

- Globe [MU], 3D Globe [AC], GitHub Globe [AC], Paper Plane Globe [AC] — rotating globe with markers. Use: global reach. ⚠ if business is local.
- World Map [AC], Dotted Map [MU] — dotted map with animated routes/pins. ★ Use: service-area, locations.
- 3D Pin [AC] — hover pin for locations/links.
- Timeline [AC], Metro Map Image Gallery [21] — history/roadmap.
- Animated Beam [MU] — beams connecting nodes. Use: show integrations/flows with real labels.
- Orbiting Circles [MU] — icons orbit a centre. ⚠ weak unless it explains something.
- Animated List [MU] — items slide into a feed.
- Code Block [AC, SH], Terminal [AC, MU, AI Elements], Code Comparison [MU], File Tree [MU], Keyboard [AC].
- Chart, Data Table, Table [SH] — functional data display.

---

## 14. PRODUCT SHOWCASE & DEVICE MOCKS

- Safari, iPhone, Android [MU] — device/browser frames around screenshots. Use: show a website or app.
- Macbook Scroll [AC] — laptop opens on scroll.
- Container Scroll [AC] — screen tilts flat.
- Hero Video Dialog [MU].
- Modern AI SaaS Hero with Interactive Live Preview [21].
- Sneaker Product Page Hero, Product Hover Showcase [21] — retail product reveals. ★ for e-commerce reference.
- Product Detail Page [21], Commerce Hero [21], Product Image Card [21].

---

## 15. PAGE-LEVEL BLOCKS & TEMPLATES

### Blocks (whole sections)
- Aceternity Pro blocks (183+): Hero (28+), Feature (24+), Bento, CTA (7+), Pricing (7+), Testimonials (9+), Team (5+), FAQs (4+), Navbars (7+), Footers (4+), Sidebars, Cards, Login/Signup, Contact, Blog, Blog Content, Empty States, Stats, Backgrounds, Illustrations (22+), Shaders (4+), Logo Clouds (7+). Free subsets: Hero, Feature, Cards.
- 21st.dev categories (counts): Heroes 1.3K, Shaders 684, Backgrounds 559, Navigation 559, Features 215, Pricing 189, Testimonials 130, AI chats 458, Buttons 1.8K, Cards 1.4K, Sign-in 96, Footers 98, Dashboards 396, Text 623, CTAs 369, Galleries 343, Forms 1.8K.
- shadcn blocks via registry directory.

### Full templates / pages
- Aceternity (Pro): Design & Development Studio, Productized Agency, Simplistic SaaS, Nodus Marketing, Agenforce, AI SaaS, Startup Landing, Proactiv, Minimal Portfolio, Minimalist Portfolio, Cryptgen, Playful Marketing, Agenlabs Agency, Devpro Portfolio, Foxtrot, Sidefolio Portfolio, Schedule. Pages: AI Visibility, Product Landing, Inference, Meeting Notes, SaaS landing.
- 21st: 450 templates, 1K themes, 138 apps.
- v0 templates seen: Brillance SaaS Landing Page, Optimus AI platform, 3D Gallery Photography Template, Modern Agency Website – Liquid Glass, Sleek Landing Page, Wadada run club hero, Modern Booking Page, Modern Smart Home Dashboard, Dashboard (M.O.N.K.Y), The Orb, Globe To Map Transform.
- Use for **structure and pacing ideas**, not for copying wholesale.

### Practical section patterns to look for
Agency/portfolio: Design & Development Studio, Agenlabs, Sidefolio, Scroll Morph Hero, Apple Cards Carousel, Hover Image Links.
Retail / e-commerce: Sneaker Product Page Hero, Product Hover Showcase, Fashion Video Marquee, Runway Fashion Lookbook Carousel, Hover Expand Gallery, Interactive Image Accordion.
Clinic / calm: Minimalist Hero, Glass Headline Hero, Soft Blur In text, Blur Fade, Progressive Blur, Noise Texture.
Tech / security: Shader hero, Dither, Encrypted Text, Hyper Text, Animated Beam, Evervault Card, Terminal.

---

## 16. SHADCN FOUNDATION (functional, unstyled-by-default UI)

Use for the plain parts so custom effort goes where it counts.
- **Layout/containers:** Card, Accordion, Collapsible, Separator, Resizable, Scroll Area, Aspect Ratio, Sidebar, Item, Empty.
- **Inputs:** Input, Input Group, Input OTP, Textarea, Select, Native Select, Combobox, Checkbox, Radio Group, Switch, Slider, Toggle, Toggle Group, Date Picker, Calendar, Field, Label.
- **Actions:** Button, Button Group, Dropdown Menu, Context Menu, Menubar, Command.
- **Overlays:** Dialog, Alert Dialog, Sheet, Drawer, Popover, Hover Card, Tooltip, Toast.
- **Feedback:** Alert, Badge, Progress, Spinner, Skeleton, Kbd, Marker.
- **Navigation:** Navigation Menu, Breadcrumb, Pagination, Tabs.
- **Data:** Table, Data Table, Chart, Carousel, Avatar, Code Block, Trace.
- **Typography:** Typography, Typeset; utilities scroll-fade and shimmer.
- Theming: CSS variables + dark mode; registry lets teams share custom components.

---

## 17. AI & CHAT INTERFACES

- shadcn **AI Elements:** Chain of Thought, Chat, Checkpoint, Confirmation, Context, File Tree, Inline Citation, Message, Model Selector, Plan, Prompt Input, Queue, Reasoning, Sources, Stack Trace, Subagent, Suggestion, Task, Terminal, Test Results, Tool; also Bubble, Message Scroller, Questionnaire, Attachment [SH].
- 21st AI chats: 458 components.
- Use only when building an actual chat/assistant UI.

---

## 18. SOURCE PROFILES (what each site is good for)

- **Aceternity UI** — strongest for visual/animated components (cards, text, backgrounds, scroll, interactions). Free components; blocks/templates/interactions behind All-Access. Built on Tailwind + Motion, shadcn-CLI install. Many effects here are now widely seen, so use the ★ ones.
- **Magic UI** — polished, tasteful micro-effects (Blur Fade, Marquee, Dock, borders, text effects, device mocks, patterns). Generally more restrained than Aceternity.
- **shadcn/ui** — functional foundation, not decoration. Use for forms, overlays, tables, nav. AI Elements for chat products.
- **21st.dev** — largest, community-made, 12K components with preview. Best for hunting unusual sections (editorial heroes, galleries, shaders, text). Quality varies by author, so check the preview.
- **v0** — an AI generator and template gallery, not a component catalog. Use for template/layout inspiration and quick prototyping. Output tends toward generic unless prompted with a specific direction.

---

## 19. TASTE FILTER (modern vs. templated)

**Reads modern / avoid-slop**
- Real photography or real product visuals doing the work; effects supporting, not replacing, content.
- One signature moment per page (one scroll story, one shader, one hover gallery) instead of effects everywhere.
- Strong type scale; big confident headlines; readable body and sub-text.
- Restrained motion: blur-fade, progressive blur, subtle glare, soft grain.
- Distinct layout ideas (editorial collage, image accordion, hover-link index, expanding media).

**Reads dated / AI-slop (flagged ⚠)**
- Aurora, meteors, sparkles, shooting stars, beam backgrounds on non-tech brands.
- Rainbow gradient text/buttons; typewriter headlines; cool-mode particles.
- Bento grids filled with generic icons and filler copy; orbit-circle diagrams that explain nothing.
- Stacking many effects on one section.
- Tiny dim text for key messages; empty tall sections held up by animation padding.
- Pinned sections that don't change anything.

**Combine sparingly:** hero (1 effect) + one signature section + calm, clean rest of page.

---

## 20. PRE-PICK CHECKLIST

1. Does this component carry real content (copy, image, data), or is it decoration?
2. Is the key message still large and readable with the animation off?
3. Is it ⚠? If so, is there a specific brand reason?
4. Will it work on mobile and with reduced motion?
5. Is it the only "wow" effect in that viewport?
6. Does it leave no dead space (no tall empty section holding an animation)?
