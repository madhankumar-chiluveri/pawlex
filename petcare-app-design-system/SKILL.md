---
name: pawlex-design
description: Use this skill to generate well-branded interfaces and assets for Pawlex, a petcare services platform design system (Admin / Pet Parent / Caretaker roles), either for production or throwaway prototypes/mocks. Contains color, type, fonts, components, status & role systems, and a 9-screen mobile UI kit.
user-invocable: true
---

Read the `README.md` file within this skill, and explore the other available files.

Start with `colors_and_type.css` (the token source of truth) and `index.html` (the spec page). For applied patterns, read `ui_kits/app/` — `ui.jsx` for shared primitives and `screens-*.jsx` for full screens across the three roles.

Key rules:
- Primary = Pine Teal; the lone accent = Marigold (use sparingly, especially for *live* moments). Neutrals are warm-tinted, never gray.
- Type: Nunito (display/numbers) + Nunito Sans (UI/body) + JetBrains Mono (IDs/timers/prices). Buttons are pills.
- The visit lifecycle (`Requested → Assigned → In Progress → Completed / Cancelled`) is color-coded — reuse the `.st-*` / `Status` patterns.
- Icons: Lucide (rounded). No emoji. No hand-drawn illustration beyond simple shapes/route lines.

If creating visual artifacts (slides, mocks, throwaway prototypes), copy assets/tokens out and create static HTML files for the user to view. If working on production code, copy the tokens and read the rules here to design natively with this brand.

If the user invokes this skill without other guidance, ask what they want to build, ask a few focused questions, then act as an expert designer who outputs HTML artifacts or production code as needed.
