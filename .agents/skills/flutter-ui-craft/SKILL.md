---
name: flutter-ui-craft
description: Enforces high-craft, modern, clean UI/UX design, visual hierarchy, micro-interactions, and modular widget architecture in Flutter.
---

# High-Craft Flutter UI/UX Standards

When building any screen or widget in `presentation/`, apply these visual and structural standards strictly:

1. **Visual Hierarchy & Scannability:**
   - Group related information inside `AppCard` containers with subtle 1px borders (`Theme.of(context).colorScheme.outlineVariant`) and soft surface contrast instead of heavy drop shadows.
   - Use clear typographic contrast: bold `titleMedium`/`titleLarge` for primary values (student names, session times, amounts) paired with muted `bodyMedium` (`onSurfaceVariant`) for secondary metadata.
   - Keep generous breathing room: minimum `16.0` screen padding (`24.0` on tablet/wide screens), `12.0` to `16.0` gap between cards, and `8.0` gap between related elements inside a card.

2. **Color Discipline (60-30-10 Rule):**
   - **60% Neutral Canvas:** Background (`surface` / `background`) stays clean and calm.
   - **30% Elevated Cards & Containers:** Crisp surface cards (`#FFFFFF` in light mode, `#111B2E` in dark mode) to separate content blocks.
   - **10% Semantic Accents:** Reserve `primary` strictly for main CTAs and active states. Use semantic status colors (`Success`, `Warning`, `Error`, `Info`) exclusively inside `StatusBadge` pills with tinted backgrounds (10-12% opacity) and matching text/icons.

3. **Auth & Form Screens Craft:**
   - Center forms inside a constrained container (`maxWidth: 480`) with a clean header (App Icon/Logo + clear Title + helpful Subtitle).
   - Add clear prefix icons to inputs, password visibility toggles, inline field validation, `TextInputAction.next` chaining, and an explicit loading spinner inside `AppButton` during API calls (preventing duplicate taps).
   - Handle multi-step flows (e.g., Register -> OTP Verification -> Complete Profile) with smooth `go_router` transitions and clear progress feedback.

4. **Widget Modularity (Anti-Spaghetti Rule):**
   - Never write a screen file longer than 250 lines.
   - Extract repeated cards, list items, bottom sheets, and filter bars into dedicated widgets in `presentation/widgets/`.
   - Always build shimmer/skeleton loading widgets that mirror the actual card layout instead of generic centered spinners.

5. **Preview-Before-Build Workflow:**
   - **Mandatory Pre-Build Visual Blueprint:** Before writing any Dart presentation code for a screen, present a compact ASCII wireframe showing the exact header, cards, badges, inputs, and action buttons from top to bottom, plus 4–5 bullets summarizing the screen's interactive elements and states.
   - **Wait for Approval:** Stop and ask the user to confirm the layout/UX blueprint before generating the screen's Dart files. Once approved, build the complete screen, Cubit, and API wiring in one clean pass.

6. **Flow-Driven Screen Consolidation:**
   - **User Flows Over Endpoint Screens:** Never create a separate screen per API endpoint. Consolidate related endpoints into cohesive user journeys using tabs, steppers, bottom sheets, or contextual action bars (e.g., Login + Google Sign-In + Assistant Activation in one auth hub; Profile + Password + Active Sessions in a single tabbed screen; Payment options + InstaPay/Paymob in one checkout sheet).
   - **Role-Based Navigation Shells:** Ensure the app shell separates navigation cleanly by active user role/workspace (`TenantOwner`/`TenantStaff`, `TenantStudent`, `AdministratorOnly`) so users only see screens relevant to their role.

7. **Modern Visual Polish & Non-Generic Craft:**
   - **Bento-Style Dashboards & Hero Cards:** Build dashboards around an asymmetric Bento grid: a prominent hero card with a tasteful `#1E40AF` to `#1E3A8A` gradient and soft decorative circles or glows, paired with clean two-column stat tiles. Avoid repetitive stacks of identical cards.
   - **Iconography & Tinted Containers:** Prefer rounded or outlined iconography (Iconsax, Lucide, or Material Rounded symbols when already available) inside soft-tinted rounded-square containers using `primaryContainer` or a 10% semantic tint. Avoid raw floating icons.
   - **Micro-Interactions & Smooth Transitions:** Use fast, subtle `150ms–250ms` transitions: `AnimatedSwitcher` for state changes, clear tap feedback on interactive cards, animated counters for key dashboard metrics, and modal bottom sheets with `showDragHandle: true`.
   - **Clean Data Density:** Present secondary metadata as compact, clearly separated inline chips or pills (such as time, group, or payment status) instead of unstructured text lines.
   - **Brand Identity (`AppLogo`):** Build a reusable `AppLogo` in `lib/core/widgets/app_logo.dart` with a crisp geometric EdTech mark and clean typography. Use it in authentication and navigation headers, keeping the mark replaceable by a final PNG or SVG asset.
   - Apply these standards across upcoming phases, starting with the Phase 2 design system and app shell. Keep motion accessible, honor `MediaQuery.disableAnimations`, and avoid adding icon packages unless an existing dependency cannot meet the need.
