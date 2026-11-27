# Changelog

All notable changes to this project are documented here.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [1.0.0] — 2026-11-27

### Added
- Responsive shell: a bottom bar carrying the website's six nav items on phones, and a website-style top nav
  (logo, links, theme toggle) on windows ≥ 900 px.
- artificialss.ai brand system: light and dark palettes converted from the site's design tokens, Space Grotesk
  headlines with Inter body copy, pill buttons, bordered cards, the real logo and app icon. Dark by default, with a
  "Toggle theme" switch.
- One section per screen, with copy from artificialss.ai: hero, Ethical AI Labs commitments and Who We Are (Home);
  nine products with tags, release status, a status filter and a detail view (Portfolio); service lines, Agentic AI
  Quick Sessions and a United States ⇄ Costa Rica engagement toggle (Software Solutions); legal calls, practice
  areas and residency pathways (Legal Advisory); learning tracks and a filterable course catalog (Academy); and a
  validated "Request a Proposal" form with a mock, offline submission (Contact).
- **Ask the Lab** AI chat — streaming replies, one clarifying question about the kind of help needed, an in-chat
  project roadmap whose steps can be ticked off, and a matching product suggestion. Runs on an offline,
  deterministic engine; no API keys, no network.
- Clean Architecture (domain / data / presentation) with BLoC + Cubit, GetIt + injectable, Freezed and fpdart.
- Unit, bloc and widget tests: the chat engine and bloc, contact validation and submission, and overflow checks
  for every screen at phone, tablet and desktop widths in both themes.
- Scripted `integration_test` walkthroughs for recording a demo video and a screenshot set.
