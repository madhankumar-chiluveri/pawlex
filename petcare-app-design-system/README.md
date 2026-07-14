# Pawlex — Petcare Services Design System

> Working brand name **"Pawlex"** is a placeholder — swap it for your real brand anytime (it appears in `index.html`, `ui_kits/app/`, and `SKILL.md`).

Pawlex is the design system for a **pet-care services platform**: a company manages **clients (pet parents)** and their **pets**, and dispatches **caretakers (agents)** to perform visits (walks, daycare/sitting, drop-ins). The product spans **three roles**, each with role-based access:

| Role | Core jobs |
|---|---|
| **Admin** (ops) | Add clients & pets · assign caretakers for a duration · track caretaker location, time-on-task & pricing · dashboards & billing |
| **Pet Parent** (client) | See who is/was caring for their pet · live-track active visits · full care history, receipts & ratings |
| **Caretaker** (agent) | Today's assignments · live session (timer + task checklist + check-in/location) · history of pets cared for · earnings |

The operational spine is the **visit lifecycle**: `Requested → Assigned → In Progress → Completed` (with `Cancelled`). The color system encodes that lifecycle so every role reads state identically.

**Audience:** everyday pet parents (broad). **Pets:** dogs & cats. **Platform:** mobile, light mode first. **Inspiration:** the clean, modern, map-centric, bold-type feel of the Fi app — re-expressed in light mode as an original system (not a copy).

This system was **authored from scratch** (no prior codebase/Figma). Where a real product would supply assets, this repo defines them.

---

## CONTENT FUNDAMENTALS — voice & copy
- **Warm, plain, human.** Talk to the user, not at them. "Jordan is walking Bella", not "Active service in progress".
- **Second person + first names.** "Track live", "See who's caring for your pet". Pets and people are named (Bella, Maya, Jordan) — it's personal.
- **Sentence case** everywhere except small `LABELS` (uppercase, letter-spaced) used as section eyebrows.
- **Numbers are concrete and tabular:** `$36.00`, `24:13`, `0.9 mi`, `4.9★`. Money and timers use mono / tabular figures so they align.
- **Status is a noun phrase:** "In progress", "Requested", "Completed" — never a sentence.
- **No emoji.** Warmth comes from rounded type, color, and Lucide icons — not emoji.
- **Verbs on buttons:** "Assign & notify Jordan", "Start walk", "End visit", "Track live". Primary buttons name the outcome.

## VISUAL FOUNDATIONS
- **Color.** Primary **Pine Teal** (trust/health) drives brand & primary actions; a single **Marigold** accent marks warmth and *live* moments (use sparingly). Neutrals are **warm-tinted sand** (hue ~80, very low chroma) — never dead gray. Four semantic families (success/warning/danger/info). All ramps authored in **OKLCH** for even steps. See `colors_and_type.css`.
- **Type.** One rounded superfamily: **Nunito** (800/900) for headlines & big numbers; **Nunito Sans** (400–700) for body, UI & dense data; **JetBrains Mono** for IDs, timers & prices. Tight tracking on display sizes.
- **Shape.** Generous radii — cards `lg/xl` (18–24px), buttons are **pills**, inputs `md` (14px). Friendly, never childish.
- **Elevation.** Soft, **warm-tinted shadows** (brown-black, low opacity, large blur). Cards sit on `sm`; sheets/popovers on `md/lg`.
- **Surfaces.** Warm off-white app canvas (`--bg-app`), white-ish cards (`--warm-50`). Hairline borders (`--warm-200`).
- **Imagery.** Pet photos shown in rounded-square frames; placeholders are subtle 45° hatch with a small mono caption. Maps use a light teal grid + a teal route line + teardrop pins (teal = start/pet, marigold = destination). **No hand-drawn illustrative SVG** beyond simple shapes/route lines.
- **Motion.** `--ease-out` for most transitions (200ms); `--ease-spring` for toggles/checks. The **live dot pulses**; buttons lift 1px on hover and depress on active. No infinite decorative loops on content.
- **States.** Hover = darker brand / subtle fill; active = darkest brand + no lift; disabled = neutral fill + muted text. Focus = 3px teal ring at 30% alpha.

## ICONOGRAPHY
- **Lucide** (CDN) is the icon set — rounded joins/caps, ~2.25 stroke — a deliberate match for Nunito's rounded terminals. Loaded via `https://unpkg.com/lucide`. In React, use the `<Icon name=…>` wrapper in `ui_kits/app/ui.jsx` (renders into a React-owned span to avoid reconciliation conflicts).
- Common glyphs: `paw-print, dog, footprints, map-pin, navigation, route, flag` (pet/walk), `user-check, briefcase, layout-dashboard, wallet, hand` (ops/roles), `check-check, clock, calendar-check, star, bell, message-circle, phone` (status/actions).
- **No emoji.** No custom icon font. Stars are Lucide `star` filled with `currentColor`.

---

## INDEX
- **`colors_and_type.css`** — the token source of truth (OKLCH ramps, semantic roles, type scale, spacing, radius, elevation, motion). Import this first in any file.
- **`index.html`** — the **design-system spec page** (rationale, color, type, space/radius/elevation, components, visit lifecycle, roles). Start here.
- **`ui_kits/app/`** — the **sample app** (9 mobile screens across all 3 roles) on a pan/zoom canvas:
  - `index.html` — the canvas (open this)
  - `screens.css` — app component styles (built on the tokens)
  - `ui.jsx` — shared primitives (`Icon, Avatar, PetPhoto, Status, Stars, BottomNav, MapRoute`)
  - `screens-parent.jsx` · `screens-caretaker.jsx` · `screens-admin.jsx` — the screens
  - `ios-frame.jsx` · `design-canvas.jsx` — scaffolding (device bezel, canvas)
- **`preview/`** — small spec cards for the Design System tab.
- **`SKILL.md`** — lets this folder be used as an Agent Skill.

## Caveats
- "Pawlex" and all data (clients, pets, caretakers, prices) are **placeholders** for demonstration.
- Pet photos and maps are **placeholders** — drop in real imagery / a real map SDK in production.
- Fonts load from **Google Fonts** (Nunito, Nunito Sans, JetBrains Mono). No local font files are bundled.
