# Platform Notes: how each site is built and how Claude should work on it

| Site | Platform | How we build |
|---|---|---|
| aurixlab.com | Webflow | Webflow MCP |
| cpcclinics.ca | WordPress | Custom HTML for every page |
| merchexpresscanada.ca | Shopify | Liquid files, with Shopify CLI / MCP |

General rules for all platforms
- Match the platform's way of working. Do not produce a framework or stack the site cannot run.
- Every recipe in `motion-rules.md` and the inspiration files must be adapted to the platform's loading method for scripts.
- Test at desktop, laptop and mobile widths, with animations off, before finishing.

---

## 1. Webflow (Aurix Lab)

**How we work:** we build and edit through the Webflow MCP, not by hand in the Designer.

**Instructions for Claude**
- Before using any Webflow MCP tool, call the Webflow guide tool and read the guide categories the task needs. Request each category once per session.
- Use the MCP to create and edit pages, elements, styles, variables, interactions and custom code, instead of describing manual Designer steps.
- Reuse the site's existing variables and classes. The site uses Relume-style variables and its own `--aurix-*` variables (colours such as `--aurix-light-primary`, `--aurix-snow-white`). See `design-tokens-and-typography.md`. Do not invent new colours or sizes when a variable exists.
- Add GSAP, ScrollTrigger, SplitText and Lenis through the MCP's custom code or scripts tools. Load order: GSAP core, then plugins, then Lenis, then page code.
- Keep custom code scoped to class or data attributes so it does not collide with Webflow's own interactions.
- If a page uses Barba-style transitions, re-run initialisation after each swap, because Webflow interactions do not reinitialise automatically.
- Check Webflow's responsive breakpoints. Pins and heavy motion should be simplified on mobile (see `motion-rules.md`).
- Publish only when asked. Work in a way that can be reviewed first.

---

## 2. WordPress (CPC Clinics)

**How we work:** every page is written as custom HTML, not built with theme widgets or a page builder.

**Instructions for Claude**
- Deliver each page as one self-contained custom HTML block: markup, a scoped `<style>` block, and the page's script.
- **Scope all CSS** under a page-specific wrapper class (for example `.cpc-page-careers`). The theme and plugins load their own styles, and unscoped rules will collide.
- Do not depend on Elementor or theme widgets for layout. The site is detected as running WordPress with Elementor, so confirm that the theme's header and footer wrap the page and that their styles do not override the block.
- Load GSAP and other libraries once per page, by script tag or the site's script loading. Avoid loading the same library twice.
- Watch how the HTML is inserted. WordPress can rewrite line breaks and wrap text in paragraph tags if the content goes through a visual editor. Use a raw custom HTML block and keep `<script>` and `<style>` clean of stray blank lines.
- Use relative or absolute URLs for media that exist in the media library. Do not hot-link.
- Follow the CPC design system (Inter, green and teal palette) for any edits, and see the CPC notes in `cpcclinics-audit.md`. No new CPC pages are planned, so changes are mostly edits.
- Keep forms working through the site's existing form plugin. Do not rebuild form handling in plain HTML.

---

## 3. Shopify (Merch Express)

**How we work:** Liquid theme files, edited using the Shopify CLI and the Shopify MCP.

**Instructions for Claude**
- Work in the theme's files: `sections/`, `snippets/`, `templates/`, `layout/`, `assets/` and `config/`. Prefer a section with a schema so the team can edit content in the theme editor.
- Use the Shopify CLI for local work and previews. Typical commands: `shopify theme dev` to preview, `shopify theme check` to lint Liquid, and `shopify theme push` or `pull` to sync. Push to a development or unpublished theme first, never straight to the live theme.
- Use the Shopify MCP for documentation lookups and for validating Liquid and theme code, instead of guessing at Liquid objects and filters.
- Put CSS and JS in `assets/` or inside the section, loaded only where needed. Load GSAP and plugins once, through the layout or the section.
- Respect the Shopify structure for collections and pages: collection data comes from Liquid objects, so build showcase layouts on top of real collection data, not hard-coded lists. This matters for the collection list pages in `bad-examples.md`.
- Keep the seasonal theme layers (lights, snow, banners) as removable settings, not baked into core layout.
- Do not break checkout, cart or performance. Test product, collection and cart pages after changes.
- Follow the Merch Express brand system (orange, navy, cream, pill buttons) and the creative guidance in `merchexpresscanada-audit.md`.
