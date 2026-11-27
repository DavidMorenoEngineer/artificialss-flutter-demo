# Artificialss — Flutter demo

[![CI](https://github.com/DavidMorenoEngineer/artificialss-flutter-demo/actions/workflows/ci.yml/badge.svg)](https://github.com/DavidMorenoEngineer/artificialss-flutter-demo/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Platforms](https://img.shields.io/badge/Android%20%C2%B7%20iOS%20%C2%B7%20Web-000000)](https://flutter.dev/multi-platform)

A Flutter app that re-creates [artificialss.ai](https://artificialss.ai) — *Software & AI Ethical Labs* — as a
**responsive** UI with one section per screen, in the site's own light and dark brand themes, plus a working
**Ask the Lab** AI chat: it listens first, asks one clarifying question, then draws a personalised *project
roadmap* right inside the conversation and points to a matching product from the portfolio.

Built by [David Moreno](https://github.com/DavidMorenoEngineer) for Artificialss. It is the Flutter sibling of
[artificialss-ios-demo](https://github.com/DavidMorenoEngineer/artificialss-ios-demo) (SwiftUI) and
[artificialss-maui-demo](https://github.com/DavidMorenoEngineer/artificialss-maui-demo) (.NET MAUI). Copy, products
and design tokens come from the public website; there is no backend, no API key and no network call.

## Screenshots

Captured from the release web build by headless Chrome
([`tool/capture_web.sh`](tool/capture_web.sh)) — every state is reached through a deep link, no human input.

### Phone layout

| Home | Portfolio | Software Solutions | Legal Advisory | Academy | Contact |
|:----:|:---------:|:------------------:|:--------------:|:-------:|:-------:|
| <img src="docs/screenshots/web/home.png" width="140"> | <img src="docs/screenshots/web/portfolio.png" width="140"> | <img src="docs/screenshots/web/software.png" width="140"> | <img src="docs/screenshots/web/legal.png" width="140"> | <img src="docs/screenshots/web/academy.png" width="140"> | <img src="docs/screenshots/web/contact.png" width="140"> |

| Light — Home | Light — Portfolio | Ask the Lab — one question | Ask the Lab — project roadmap |
|:------------:|:-----------------:|:--------------------------:|:-----------------------------:|
| <img src="docs/screenshots/web/home-light.png" width="180"> | <img src="docs/screenshots/web/portfolio-light.png" width="180"> | <img src="docs/screenshots/web/lab-question.png" width="180"> | <img src="docs/screenshots/web/lab-roadmap.png" width="180"> |

### Desktop layout

| Home | Portfolio (light) |
|:----:|:-----------------:|
| <img src="docs/screenshots/web/desktop-home.png" width="420"> | <img src="docs/screenshots/web/desktop-portfolio-light.png" width="420"> |

<img src="docs/screenshots/web/desktop-lab.png" width="860" alt="Ask the Lab drawing a residency roadmap over the Legal Advisory screen">

## Ask the Lab — the AI chat

"Ask the Lab" floats over every screen. On phones it opens full-screen; on wide windows it opens as a floating
panel.

- **Streams its reply** token by token, with a typing indicator and quick-reply chips.
- **Asks before it answers.** One clarifying question about the kind of help needed — a software build, legal
  advisory, a linguistic audit, AI training, or data engineering — and it skips the question when your first
  message already says it.
- **Draws a project roadmap in-chat**: four milestones tailored to the need and to a second signal in your words
  (new product vs. modernizing a legacy system, residency vs. business law, educators vs. developers). Tap a
  milestone to open its steps and tick them off; progress lives in the bloc.
- **Follows up**: "Show me step 1", "Suggest a matching product" (a real portfolio product card — Leyreal.com for
  legal work, Papasar.cr or CryptoAlly.dev for software…), "What does it cost?" (the site's engagement models, call
  prices or group rates), "How do I contact you?".
- **Transparent by design**, after the site's *Transparent Agents* commitment: every roadmap says it was drafted
  by an offline, deterministic engine and that nothing was sent.

The model behind it is [`LabEngine`](lib/features/lab_chat/data/datasources/lab_engine.dart), a deterministic,
offline engine. It sits behind a `LabDataSource` interface — the seam where a real LLM client (streaming SSE from
your own backend) would plug in without touching the domain, bloc or UI.

## Responsive by design

One codebase, three layouts, driven by window width ([`breakpoints.dart`](lib/core/layout/breakpoints.dart)):

| Window | Navigation | Content |
|--------|------------|---------|
| **Compact** < 600 | Dark brand header + bottom bar with all **six** website nav items | 1 column, 20 px gutters |
| **Medium** 600–900 | Same | 2 columns |
| **Expanded** ≥ 900 | Website-style **top nav**: logo, links, theme toggle | up to 4 columns, 1120 px max width |

The navigation mirrors the site's menu — Home · Portfolio · Software Solutions · Legal Advisory · Academy ·
Contact. (Material's `NavigationBar` caps at five destinations, so the phone bar is purpose-built.) Grids use
equal-height rows and never clip text.

## Brand

Colours, type and components follow the artificialss.ai design system
([`ax_colors.dart`](lib/core/theme/ax_colors.dart), [`ax_theme.dart`](lib/core/theme/ax_theme.dart)):

| Token | Light | Dark |
|-------|-------|------|
| background | `#F6EFEA` warm cream | `#1D1916` warm near-black |
| card | `#FFFFFF` | `#2B2621` |
| primary (logo green) | `#357E63` | `#44A27F` |
| secondary (plum) | `#82357C` | `#5F3A5C` |
| accent (signal orange) | `#F85E12` | `#F97939` |

Headlines and labels use **Space Grotesk**, body copy **Inter**; buttons are full pills, cards are bordered and
lightly rounded, and the header stays dark in both themes, as on the site. The palette is a `ThemeExtension`
(`context.ax`), so every widget switches theme without hard-coded colours. Dark is the default; `?theme=light`
deep-links the light theme on web.

## One section per screen

| Screen | Section adapted from the website | Interaction |
|--------|----------------------------------|-------------|
| **Home** | Hero — *Software & AI Ethical Labs*, Ethical AI Labs commitments, Who We Are (Turrialba, Costa Rica) | Animated orbit art, auto-scrolling keyword band |
| **Portfolio** | Lettras.org, Papasar.cr, Antiquantum.eco, CryptoAlly.dev, Leyreal.com, LeyReal API, Marca.eco, Data Engineering, Linguistic Audit — tags and status | Status filter (Live · Live Beta · Open Beta · Alpha · Coming Soon · Available), detail view with link out |
| **Software Solutions** | *Build Smarter, Ship Faster* — four service lines, Agentic AI Quick Sessions, engagement models | United States ⇄ Costa Rica toggle |
| **Legal Advisory** | *Your Legal Partner in Costa Rica* — legal calls, practice areas, residency pathways | Pathway selector |
| **Academy** | *Learn AI That Actually Works* — three tracks and the course catalog | Search + track filter |
| **Contact** | *Request a Proposal* (sections A–E) | Validated form, mock submission with a reference code |

## Architecture

Clean Architecture in three layers per feature, BLoC/Cubit for state:

```
lib/
├── core/
│   ├── di/              # GetIt + injectable (generated config is git-ignored)
│   ├── error/           # Failure — Freezed union, the Left of Either<Failure, T>
│   ├── state/           # Loadable<T> — shared loading | success | failure view state
│   ├── usecase/         # UseCase<T, Params> contract
│   ├── layout/          # Breakpoints / WindowClass
│   ├── services/        # UrlLauncherService (opens product sites)
│   ├── theme/           # AxPalette (light + dark ThemeExtension), AxText (Space Grotesk · Inter)
│   └── widgets/         # PageBody, SectionHeader, ResponsiveGrid, AxCard, AxButton, AxLogo, TagChip, CheckLine
└── features/
    ├── shell/           # AppDestination (6 items), NavigationCubit, ThemeModeCubit, top/bottom nav, AppShell
    ├── home/  portfolio/  software/  legal/  academy/  contact/
    │   ├── domain/        # Equatable entities, repository interface, use case
    │   ├── data/          # mock data source + repository impl (TaskEither.tryCatch)
    │   └── presentation/  # Cubit(s) + page(s) + widgets
    └── lab_chat/
        ├── domain/        # ChatMessage, ProjectRoadmap, LabEvent (sealed), StreamLabReply
        ├── data/          # LabEngine (offline model), LabDataSource seam, repository
        └── presentation/  # LabChatBloc (+ Freezed state), panel, bubbles, roadmap card
```

- **Errors are values.** Repositories return `Future<Either<Failure, T>>` (fpdart); the lab returns
  `Stream<Either<Failure, LabEvent>>`, so a failing model shows a friendly message instead of crashing.
- **Immutable state** with Freezed: `Loadable<T>`, `LabChatState`, `ContactFormState` and the filter states.
- **`LabEvent` is a sealed class** (`LabToken`, `LabRoadmapReady`, `LabProductSuggested`, `LabQuickReplies`); the
  bloc folds each event into the in-flight message with an exhaustive `switch`.
- **Business rules live in the domain.** `ContactRequest.validate()` owns the form rules; the
  `SubmitContactRequest` use case refuses an invalid request before it reaches the repository, and the mock data
  source returns a deterministic reference without touching the network.
- **One catalog, two consumers.** `PortfolioCatalog` feeds both the Portfolio screen and the lab's product
  suggestions.
- **DI** is annotations (`@injectable`, `@LazySingleton(as:)`) + `build_runner`. Cubits are provided above
  `MaterialApp`, so pushed routes (the full-screen chat, product details) can reach them and chat history survives
  closing.

## Tech stack

| Concern | Choice |
|---------|--------|
| Framework | Flutter 3.47 / Dart |
| State | `flutter_bloc` (Bloc + Cubit), `equatable` |
| DI | `get_it` + `injectable` |
| Immutability / errors | `freezed`, `fpdart` |
| Typography | `google_fonts` — Space Grotesk, Inter |
| Tests | `flutter_test`, `bloc_test`, `mocktail`, `integration_test` |

## Tests

```shell
flutter test
```

- **Engine** — listens first, classifies every clarifying answer, personalises the roadmap by need and second
  signal, skips the question when the need is already named, and answers follow-ups (product, step 1, cost).
- **Bloc** — welcome state, a two-turn conversation ending in a roadmap, ignores sends while replying, step
  toggling, and a failing model.
- **Contact** — validation rules, an invalid submit never reaches the repository, success and failure paths.
- **Widget tests** — phone shows the six-item bottom bar, desktop shows the top nav, **every screen lays out
  without overflow at 360, 768 and 1440 px in both light and dark themes**, the portfolio filter and detail view,
  the contact form end to end, and a full conversation that produces a roadmap.

## Run it

```shell
flutter pub get
dart run build_runner build      # generates injectable + freezed code
flutter run                      # any Android emulator or iOS simulator
flutter run -d chrome            # desktop layout; add ?tab=portfolio to deep-link a screen
flutter build web --release
```

Web deep links: `?tab=home|portfolio|software|legal|academy|contact`, `?theme=light|dark`, and `?ask=<message>` (opens Ask the Lab and sends the message).

## Recording on a device (fully autonomous)

Two `integration_test` drivers exercise the real app on a simulator or emulator with no human input, on the real
clock (`LiveTestWidgetsFlutterBindingFramePolicy.fullyLive`) so animations and streamed tokens play at true speed:

- [`integration_test/demo_test.dart`](integration_test/demo_test.dart) — taps every tab, filters the portfolio and
  opens a product, triggers the contact form's validation, flips the theme, then **types a project to Ask the
  Lab**, ticks roadmap steps and asks for a matching product. Record it with
  [`tool/record_ios.sh`](tool/record_ios.sh) (`xcrun simctl io … recordVideo`) or
  [`tool/record_android.sh`](tool/record_android.sh) (`adb shell screenrecord`), then trim and encode with
  [`tool/process_video.sh`](tool/process_video.sh) (`ffmpeg` → `demo.mp4` + palette-optimised `demo.gif`).
- [`integration_test/screenshots_test.dart`](integration_test/screenshots_test.dart) — visits every screen and
  interactive state, holds each one still and prints `SHOT <name>`;
  [`tool/capture_screenshots.sh`](tool/capture_screenshots.sh) reads that output live and takes a native
  `simctl` screenshot the moment each line appears.

```shell
xcrun simctl boot <udid>                                   # ONE simulator/emulator at a time
tool/capture_screenshots.sh <udid> docs/screenshots/ios
tool/record_ios.sh <udid> ios_raw.mov
tool/process_video.sh ios_raw.mov <start-s> <duration-s> docs/screenshots/ios
```

Lessons worth keeping: widget tests can't wait with `Future.delayed` (fake clock) — the drivers pump frames in a
loop inside `tester.runAsync`; and `AnimatedTheme` needs several frames after a theme switch before
`Theme.of` reports the new brightness.

## License

MIT — see [LICENSE](LICENSE).
