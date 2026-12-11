# Copy & Writing Rules (use the humanizer skill)

All visible copy on our sites (headlines, body text, buttons, FAQs, testimonials, footers, alt text) must read like a person wrote it. AI-sounding copy makes a good design look templated.

---

## 1. Required step: run copy through the humanizer skill

- **Skill:** `humanizer` (blader/humanizer). It removes signs of AI-generated writing from text and is based on Wikipedia's "Signs of AI writing" guide. It also supports matching a voice from writing samples.
- **When:** every time Claude writes or rewrites copy for a page, run the draft through the humanizer skill before showing it or placing it in code.
- **Scope:** visible text only. Never change code, class names, URLs, product names, prices, figures or legal text.
- **If the skill is not installed:** say so, and apply the manual list in section 3 instead. Do not skip the step silently.
- **Humanizer fallback:** if no humanizer skill is installed, apply the plain rules in this file (sections 2 and 3) directly.

### Installing the skill (plugin setup step)
The plugin cannot guarantee the skill is present on its own, so setup should include one of these:
1. Install it from the Anthropic plugin directory (listed as "Humanizer" by blader).
2. In Claude Code, add the repo as a marketplace and install from it: `/plugin marketplace add blader/humanizer`, then follow the repo's install line.
3. Manual: `git clone https://github.com/blader/humanizer.git ~/.claude/skills/humanizer`

Check that `/humanizer` is available after setup.

---

## 2. Tone per site (observed, confirm with the team)

| Site | Observed tone | Examples seen |
|---|---|---|
| Aurix Lab | Confident, premium, direct | "One-stop Growth Partner" |
| CPC Clinics | Warm, calm, reassuring | "Real Support, Built Around You." |
| Merch Express | Practical, friendly, energetic | "Winter jackets, with your logo" |

Copy rules by site
- Say specific things: real services, real numbers, real places (Calgary, Alberta), real client names.
- Short sentences. One idea per sentence.
- Buttons say what happens next ("Book a Free Consultation", "Get a Free Quote").
- Important claims are never hidden in small text (see `INDEX.md` always-on rules).

---

## 3. Manual checklist (if the skill is unavailable, and as a final check)

Avoid
- Inflated words: elevate, unlock, unleash, seamless, leverage, cutting-edge, game-changer, robust, holistic, empower, transform your.
- Filler openers: "In today's fast-paced world", "In the ever-evolving landscape of", "Whether you're X or Y".
- Contrast templates: "It's not just X, it's Y." "More than just…"
- Lists of exactly three adjectives or benefits used by default.
- Heavy em dashes, and bold lead-ins on every bullet.
- Vague claims: "world-class", "best-in-class", "tailored solutions" with nothing behind them.
- Closing lines that restate the point ("Ready to take the next step?").
- Invented testimonials, statistics or client names.

Prefer
- Concrete nouns and verbs.
- Numbers with a source or context.
- Plain words a customer would say out loud.
- Different sentence lengths.

### Final check
Read the copy aloud. If it could be pasted onto any competitor's site unchanged, rewrite it.
