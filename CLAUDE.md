# Matrix App — Claude Code Reference

## Project Overview
Flutter mobile app for BlinkX / JM Financial. A CRM-style dashboard for wealth management RMs (Relationship Managers). Targets iOS (primary) and Android.

- **Package name:** `matrix`
- **Flutter SDK:** >=3.9.0
- **Entry point:** `lib/main.dart`
- **Home route:** `LoginMobileScreen` (login flow) → `HomeScreen`

## Tech Stack
- Flutter / Dart (no state management library — plain `StatefulWidget` + `setState`)
- Material 3 via `AppTheme.light` (defined in `lib/theme/app_theme.dart`)
- `iconsax` package for additional icons
- No Tailwind, no React — this is a pure Flutter/Dart project

## Project Structure
```
lib/
  main.dart                    # App entry, sets home: LoginMobileScreen
  screens/
    login_flow.dart            # 5 login screens: Mobile → OTP → SetMPIN → ConfirmMPIN → MPIN
    home_screen.dart           # Main dashboard (calendar + date-grouped feed)
    clients_screen.dart        # Clients list
    tasks_screen.dart          # Tasks list
    meetings_screen.dart       # Meetings list
    dra_screen.dart            # DRA dashboard
    dra_client_detail_screen.dart
  theme/
    app_colors.dart            # All semantic colour tokens (AppColors.*)
    app_text_styles.dart       # All text style tokens (AppTextStyles.*)
    app_button_styles.dart     # Button style tokens
    app_theme.dart             # ThemeData assembled from tokens
    app_icons.dart             # Icon constants
```

## Design Token Rules — CRITICAL
**Never hardcode colours or text styles.** Always use tokens from the theme files.

### Colours (`lib/theme/app_colors.dart`)
Key tokens:
- `AppColors.primaryBlue` — #1F317F (brand blue, CTAs, active states)
- `AppColors.accentBlue` — gradient end colour
- `AppColors.darkNavy` — #0F1E4A (dark header/nav background)
- `AppColors.primaryDark` — #0F172A (deepest navy, body text on dark)
- `AppColors.backgroundLight` — light grey screen background
- `AppColors.backgroundBlue` — #F0F2FF (blue-tinted login bg)
- `AppColors.blueLight` — light blue chip/badge background
- `AppColors.textPrimary / textSecondary / textTertiary / textMuted` — text hierarchy
- `AppColors.textInactiveNav` — inactive bottom nav label colour
- `AppColors.border / borderSecondary` — dividers and card borders
- `AppColors.error` — #DA251D (red for high priority, errors)
- `AppColors.accent2` — #D2D5DF (pin/OTP input borders)
- `AppColors.disabled` — #B4B9C9 (Accent/3, disabled states)
- `AppColors.shadowSm / shadowMd` — BoxShadow constants

### Text Styles (`lib/theme/app_text_styles.dart`)
Login flow: `heroTitle`, `heroSubtitle`, `screenSectionTitle`, `pinDigit`, `inlineLink`, `loginBody`
Home/content: `sectionTitle`, `greeting`, `listItemTitle`, `meetingName`, `bodyMedium`, `linkBold`
Labels: `caption`, `tileLabel`, `labelMedium`, `badgeWhite`, `badgeSecondary`, `tag`
Week selector: `weekDayActive`, `weekDayInactive`
Navigation: `navLabelActive`, `navLabelInactive`
Date chip: `dateDay`, `dateMonth`

## Home Screen Architecture (`home_screen.dart`)
- Dark navy header (`_darkBg`) with app bar, week selector or month calendar
- White rounded content card (`_ContentCard`) below — `SingleChildScrollView`
- `_HomeScreenState` manages `_selectedDate`, `_displayedMonth`, `_calendarExpanded`
- Calendar: week strip (Mon–Fri) ↔ full month grid via `AnimatedCrossFade`
- Drag handle on content card toggles calendar expand/collapse
- Content: `_QuickActions` (horizontal scroll) + `_DateFeed` (date-grouped timeline)
- `_DateFeed` uses `_buildFeedData()` → list of `_DayData` (date + tasks + meetings)
- Each day: `_DateDivider` (date label + TODAY badge + divider line) + tasks card + meetings card
- Bottom nav (`_BottomNav`) and FAB (`_FAB`) are `Positioned` overlays in a `Stack`

## Simulator / Run
- Primary device: iPhone 16 Pro, UDID `4F5C7C83-E160-4085-8AB9-B6B90BD79EAF`
- Run command: `flutter run -d "4F5C7C83-E160-4085-8AB9-B6B90BD79EAF"`
- Hot reload: press `r` in the terminal running `flutter run`
- Figma MCP server (when active): `http://127.0.0.1:3845/mcp` (SSE transport)

## Coding Conventions
- All private widget classes and helpers are prefixed with `_` (file-private)
- Colour aliases at the top of each screen file keep widget code concise:
  ```dart
  const _primaryBlue = AppColors.primaryBlue;
  const _borderColor = AppColors.border;
  ```
- Use `const` constructors everywhere possible
- `isLast` pattern for conditional bottom borders inside list cards
- `ValueChanged<DateTime>` for date selection callbacks
- `_sameDay(DateTime a, DateTime b)` helper for date equality checks

## Database Schema (Planned — not yet implemented)
Tables: `users`, `clients`, `tasks`, `task_clients` (join), `meetings`, `notifications`, `calendar_events`, `otp_requests`

## Key Decisions Made
- No external state management (BLoC, Riverpod, etc.) — keep it simple with setState
- No hardcoded colours anywhere — always extend `app_colors.dart` with new tokens
- Sun-based calendar grid: `startOffset = firstDay.weekday % 7` (Sun=0, Mon=1…Sat=6)
- Meetings in the feed have no date chip — date is shown in the `_DateDivider` above
- `_buildFeedData()` generates static demo data until API integration
- Login flow screens are in a single file (`login_flow.dart`) for cohesion


# UX Design Commandments — Claude Must Follow These Always

## 🚨 BEFORE writing any UI code, Claude must:
1. Identify which JTBD (Job-to-be-Done) this UI serves
2. Check that the solution passes Nielsen's 10 Heuristics
3. Confirm it does not add unnecessary complexity (Double Diamond — are we solving the RIGHT problem?)

---

## The 10 Commandments of UI/UX

### I. Design Thinking First
- Never jump to a solution without first defining the user problem
- Always ask: Who is the user? What are they trying to do? What's blocking them?
- Prototype cheap before building expensive

### II. Jobs-to-be-Done
- Every UI element must serve a user job: functional, emotional, or social
- Format check: "When [situation], user wants to [motivation] so they can [outcome]"
- Remove any feature that doesn't map to a real job

### III. Lean UX — Build to Learn
- Prefer the simplest implementation that tests the hypothesis
- Never over-engineer before validating with users
- Flag assumptions in code comments: `// ASSUMPTION: user expects X here`

### IV. Double Diamond — Right Problem, Right Solution
- Diverge before converging — consider multiple approaches before committing
- Never skip the Define phase — the problem statement must be clear
- When in doubt, go back to Discover

### V. Hook Model — Design for Return
- Every key flow should have a clear Trigger → Action → Reward → Investment loop
- Reduce friction on the Action step ruthlessly
- Build in Variable Rewards where appropriate (not manipulative — genuinely valuable)

### VI. HEART Metrics Awareness
- Every feature must have an intended impact on: Happiness, Engagement, Adoption, Retention, or Task Success
- Do not build features that can't be measured against at least one HEART dimension

### VII. Kano Model — Prioritize Ruthlessly
- Basic needs must work flawlessly before adding delighters
- Cut indifferent features without hesitation
- Label new features: [Basic] [Performance] [Delighter] in component comments

### VIII. Nielsen's Heuristic #1 — Visibility of System Status
- Every async action needs a loading state
- Every completed action needs confirmation feedback
- Users must never wonder "did that work?"

### IX. Nielsen's Heuristics #3 & #5 — Control & Error Prevention
- Every destructive action needs confirmation
- Always provide Undo where possible
- Disable buttons/actions until required conditions are met

### X. Nielsen's Heuristic #8 — Minimalist Design
- Every new UI element must earn its place
- If removing it doesn't break a job-to-be-done, remove it
- Default to less. Add only when necessary.

---

## Heuristic Evaluation Checklist (Run Before Every PR)

| Heuristic | Check |
|-----------|-------|
| Visibility of system status | Loading, success, error states exist |
| Real-world match | Language is plain, no jargon |
| User control | Undo/cancel available |
| Consistency | Follows existing patterns |
| Error prevention | Destructive actions confirmed |
| Recognition over recall | Options visible, not memorized |
| Flexibility | Power-user shortcuts exist |
| Minimalist design | No unnecessary elements |
| Error recovery | Error messages are helpful |
| Help & docs | Complex flows have guidance |

---

## Hard Rules Claude Must Never Break

- ❌ Never ship a form without validation and clear error messages
- ❌ Never add a loading state without a timeout/error fallback
- ❌ Never use internal/technical language in user-facing text
- ❌ Never build a destructive action without a confirmation step
- ❌ Never add a UI element without knowing which JTBD it serves
- ✅ Always use the simplest component that does the job
- ✅ Always consider mobile-first
- ✅ Always ensure sufficient color contrast (WCAG AA minimum)