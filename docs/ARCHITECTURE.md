# Mettafy app — UI architecture and conventions

One Flutter codebase for Android, iOS, web, Windows, macOS and Linux
(blueprint §3). This document is the contract every feature follows.

## Folder structure

```
lib/
  main.dart                     ProviderScope + MettafyApp
  app/
    app.dart                    MaterialApp.router, light/dark themes
    router/routes.dart          every path, grouped by role
    router/app_router.dart      GoRouter: entry, immersive, 3 role shells
    shells/                     ConsumerShell, WorkspaceShell, nav chrome
  core/
    design_system/              tokens → ThemeExtensions (single source of truth)
      tokens/mf_colors.dart     MfColors  (bg, sf, sf2, el, soft, tx, tx2, pri, coral…)
      tokens/mf_gradients.dart  MfGradients / MfArt (brand, ai, meditation, sleep, breath)
      tokens/mf_typography.dart MfType    (d1, d2, h1, h2, h3, section, cardTitle, body…)
      tokens/mf_layout.dart     MfSpace, MfRadius, MfShadows
      tokens/mf_motion.dart     MfMotion  (micro 140, component 200, screen 280, chart 700)
      theme/                    MfTheme (Material 3) + `context.mf` / `context.type`
    responsive/                 breakpoints (phone <700, tablet <1100, desktop) + helpers
    session/                    role, theme mode, signed-in state (Riverpod)
  shared/
    widgets/                    responsive component library (page 03 of the canvas)
    models/                     cross-feature models (Activity, Professional, Appointment…)
    data/demo_data.dart         demo fixtures until the API exists
  features/<feature>/
    data/                       Riverpod providers / mock repositories
    domain/                     feature-only models (optional)
    presentation/
      <name>_screen.dart        entry widget used by the router
      mobile/                   phone-specific layouts
      web/                      tablet + desktop layouts
      shared/                   widgets used by both layouts of this feature
```

### Mobile, web and shared — the rule

* A screen whose phone and wide layouts genuinely differ gets **two files**:
  `mobile/<name>_mobile.dart` and `web/<name>_web.dart`. The entry screen only
  chooses: `ResponsiveLayout(mobile: …, web: …)`.
* Pieces used by both (cards, rows, charts, sheets) live in
  `presentation/shared/` of that feature.
* A screen that is one responsive layout by nature (immersive players, the
  crisis page, simple forms) lives directly in `presentation/` and adapts with
  `context.isWide` / `MfContentWidth`.
* Professional and admin workspaces are desktop-first: their layouts live in
  `web/`; phone variants exist only where the workspace must work on a phone
  (e.g. client list, messages).
* Anything reused by **more than one feature** moves to `lib/shared/`.

## Using the design system

```dart
final c = context.mf;          // colours:  c.pri, c.tx2, c.sf, c.soft, c.coralt…
final t = context.type;        // type:     t.h2, t.section, t.cardTitle, t.bodySmall…
context.sh2;                   // elevation level 2 for the current brightness
context.isWide / isDesktop;    // breakpoints
context.reduceMotion;          // respect OS reduced motion
```

Never hard-code a colour, font size, radius or duration in a feature. Brand
constants that never change with the theme (white text on gradients) are the
only exception.

### Components (lib/shared/widgets)

| Need | Widget |
| --- | --- |
| Buttons | `MfButton` (primary/secondary/soft/ghost/onImage/glass/danger · dense/regular/large), `MfIconButton`, `MfLink` |
| Surfaces | `MfCard` (hover lift when tappable), `MfArtPanel` (gradient covers), `MfIconTile`, `MfAvatar`, `MfBadge`, `MfBanner`, `MfDivider`, `MfSectionHeader` |
| Selection | `MfOption`, `MfChip`, `MfCheckbox`, `MfRadio`, `MfToggle`, `MfToggleRow`, `MfSegmented`, `MfUnderlineTabs`, `MfMoodPicker`, `MfDayPill` |
| Fields | `MfTextField` (label above, error below), `MfSearchField`, `MfPickerField` |
| Progress / charts | `MfProgressBar`, `MfStepBar`, `MfProgressRing`, `MfBarChart`, `MfLineChart`, `MfHeatmap`, `MfBand` |
| Feedback | `MfSkeleton`, `MfSkeletonCard`, `MfEmptyState`, `MfErrorBanner`, `showMfToast`, `showMfSheet`, `showMfModal`, `showMfConfirm`, `MfTypingDots`, `MfChatBubble`, `MfListRow`, `MfRise` |
| Brand / AI | `MfMark`, `MfWordmark`, `MfLockup`, `MfOrb` (idle/listening/thinking/speaking/muted/error/off) |
| Media | `MfWaveform`, `MfBreathCircle`, `MfScrubber` |
| Page | `MfPhonePage`, `MfTopBar`, `MfPageHeader`, `MfBreadcrumbs`, `MfContentWidth`, `MfAutoGrid`, `ResponsiveLayout` |

All tappable things go through `MfPressable` (press 0.98 / 140 ms, focus ring,
Enter/Space, hover), so keyboard and screen-reader support come for free.

## Layout rules (canvas page 19)

* **Phone < 700**: bottom navigation (5 tabs) + floating companion orb;
  single column; 20 px margins; 16 px vertical rhythm; sheets from the bottom;
  sessions full screen. Guided flows hide the bar (`isPhoneFlow`).
* **Tablet 700–1099**: 72 px rail, two-column grids, list + detail side by side,
  sheets become centred panels (`showMfSheet` does this automatically).
* **Desktop ≥ 1100**: 256 px sidebar, top bar, content max 1200 (1320 on very
  wide screens), cards ≥ 300 px in `MfAutoGrid`, optional 320–360 right panel.
* Touch targets ≥ 48 (44 minimum); 36 allowed for dense desktop tables only.

## Product and clinical rules that shape the UI (blueprint §2, §6, §10)

* Screening results are **"a screening result, not a diagnosis"** — say so
  wherever a score or band appears. Use neutral bands (`ScreeningBand`), never
  disorder labels. No alarming colours, motion or shakes on results.
* Every recommendation explains itself ("Suggested because…").
* Skipping never penalises; "Not today?" offers swap or skip.
* Safety/crisis access (`Routes.crisis`) is reachable from everywhere and is
  never behind a subscription. Crisis line shown as `Demo.crisisLine`.
* The companion is an orb, labelled "AI · not a clinician". Cyan/violet AI
  gradient is used for the companion and nothing else. Coral = human care.
* Audio/video capture is optional, consent-based and revocable; a missing
  recording never blocks anything.
* Professionals only see what the person shared; admins never see note or
  conversation bodies.

### Guided assessments

These screens live in `lib/features/assessment/presentation/`:

- `pathway_screen.dart` (overview)
- `run_screen.dart` (the guided flow: one responsive layout, like the questionnaire)
- `run_report_screen.dart`

The overview and report have `mobile/` and `web/` layouts. The task widgets, recorders and report parts are shared, in `shared/engine/`. The server sends each task's stimuli and scores the raw events the app sends back. The app never scores anything itself. See `docs/ASSESSMENT_ENGINE.md`.

## State and data

Riverpod 3 (`Notifier` / `NotifierProvider` / `Provider`). Each feature owns
its providers in `data/`. Screens read providers, never fixtures directly, so
the FastAPI client can replace mock repositories without touching widgets.

## Motion

Use `MfMotion` durations and curves; wrap list entrances in `MfRise(index:)`.
Never bounce on navigation; nothing moves while someone reads a result; all
loops stop under reduced motion (`context.reduceMotion`).

## Design review

`flutter build web` then serve `build/web` and open
`devices.html?r=/home,/insights&s=390x844,820x1000` (copied from
`tool/preview/devices.html`) to see routes at phone and tablet sizes. On Home,
long-press the greeting (phone) or use the tune button (web) to preview all
seven lead states.
