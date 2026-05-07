# Design System Strategy: The Financial Architect

## 1. Overview & Creative North Star
This design system is built on the Creative North Star of **"The Digital Private Bank."** We are moving away from the cluttered, "SaaS-default" look of typical fintech dashboards. Instead, we are creating a high-end editorial experience that feels like a premium physical portfolio. 

The aesthetic is defined by **Atmospheric Depth**. We bypass rigid grids and harsh borders in favor of intentional asymmetry, layered surfaces, and a sophisticated typographic scale. The goal is a UI that feels automated and smart—not because it's full of buttons, but because it feels calm, spacious, and authoritative.

---

## 2. Colors & Surface Philosophy
The palette is rooted in deep, authoritative tones (Navy and Slate) contrasted by a high-energy Emerald accent.

### The "No-Line" Rule
**Standard 1px borders are strictly prohibited for sectioning.** 
Visual boundaries must be created through background color shifts or tonal transitions. To separate a sidebar from a main content area, use `surface` (main) against `surface-container-low` (sidebar). This creates a sophisticated, seamless transition that feels "carved" rather than "boxed."

### Surface Hierarchy & Nesting
Treat the UI as a series of physical layers. Use the following tiers to define importance:
- **Base Layer:** `surface` (#f7f9fb) – Use for the overall canvas.
- **Sectional Layer:** `surface-container` (#eceef0) – Use for large background groupings.
- **Component Layer:** `surface-container-lowest` (#ffffff) – Use for primary data cards to make them "pop" naturally against the base.
- **Interaction Layer:** `surface-container-highest` (#e0e3e5) – Reserved for hover states or active selection backgrounds.

### The "Glass & Gradient" Rule
To elevate the "Automated" feel, use **Glassmorphism** for floating elements (like toast notifications or dropdowns). 
- **Recipe:** Use `surface` at 70% opacity with a `24px` backdrop-blur. 
- **Signature Texture:** For primary action buttons or high-level trend cards, use a subtle linear gradient: `primary` (#00113a) to `primary_container` (#002366). This adds a three-dimensional "soul" to the financial data.

---

## 3. Typography
We utilize a dual-font strategy to balance character with utility.

- **The Voice (Manrope):** Used for `display` and `headline` scales. Its geometric nature feels modern and "smart." Use `display-md` (2.75rem) for total balance figures to command authority.
- **The Engine (Inter):** Used for `title`, `body`, and `label` scales. Inter provides the technical clarity required for dense financial tables and transaction logs.
- **Editorial Contrast:** Create hierarchy by pairing a `headline-sm` (Manrope) title with a `label-md` (Inter) uppercase subtitle. This mimics high-end financial reporting.

---

## 4. Elevation & Depth
We achieve hierarchy through **Tonal Layering** rather than structural lines.

- **The Layering Principle:** Place a `surface-container-lowest` card on a `surface-container-low` section. The subtle delta in hex values creates a "natural lift" that is easier on the eyes than a drop shadow.
- **Ambient Shadows:** When a card must float (e.g., a dragged module), use an extra-diffused shadow: `offset-y: 8px`, `blur: 24px`, `color: rgba(25, 28, 30, 0.06)`. Note the use of `on_surface` as the shadow tint rather than pure black.
- **The Ghost Border Fallback:** If a border is required for accessibility in input fields, use `outline-variant` (#c5c6d2) at **20% opacity**. It should be felt, not seen.

---

## 5. Components & Interface Patterns

### Buttons
- **Primary:** Gradient (`primary` to `primary_container`), `xl` (0.75rem) roundedness. No border.
- **Secondary:** `surface-container-high` background with `on_secondary_container` text.
- **Tertiary:** No background. Use `primary` text weight `600` with a subtle `2px` underline on hover.

### Cards & Data Lists
- **The "No Divider" Rule:** Forbid the use of horizontal rules (`<hr>`). Separate list items using `spacing-4` (0.9rem) of vertical white space or by alternating background colors between `surface` and `surface-container-low`.
- **Financial Status Chips:** 
  - *Success:* `tertiary_fixed_dim` (#4edea3) background with `on_tertiary_fixed` text. 
  - *Metric:* Use `md` (0.375rem) roundedness for a modern, "tech-first" look.

### Input Fields
- Avoid "box" containers. Use a "Soft Underline" approach or a very subtle `surface-container` fill with a `0.25rem` (DEFAULT) corner radius.
- **Focus State:** Transition the background to `surface-container-lowest` and add a `2px` `primary` glow with 10% opacity.

### Contextual Components (Financial Specifics)
- **Trend Sparklines:** Use `on_tertiary_container` (Emerald) for growth lines, drawn with a `2px` stroke and a soft gradient fill beneath it.
- **Balance Glances:** High-contrast display of numbers using `display-sm` (Manrope) for the integer and `title-sm` (Inter) for the decimal points to create an editorial feel.

---

## 6. Do's and Don'ts

### Do
- **Do** use asymmetrical layouts. For example, a wide `8-column` chart paired with a narrow `3-column` insight card.
- **Do** use "Optical Spacing." Use `spacing-10` (2.25rem) or `spacing-12` (2.75rem) between major sections to let the data breathe.
- **Do** use `tertiary` (Emerald) sparingly. It is a "signal" color for success and action. Overuse dilutes its power.

### Don't
- **Don't** use 100% black text. Always use `on_surface` (#191c1e) to maintain a premium, slate-like softness.
- **Don't** use "Default" shadows. If the shadow looks like a standard CSS drop-shadow, it is too heavy.
- **Don't** use sharp corners. Financial management should feel "safe" and "approachable"; stick to the `lg` (0.5rem) and `xl` (0.75rem) radius tokens for containers.