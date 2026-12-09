# Arun K — Flutter Portfolio

A responsive single-page web application (SPA) built with **Flutter**, showcasing the mobile development experience, shipped cross-platform apps, architecture skills, and UI design work of **Arun K** (Flutter Developer & Product / UI Designer).

## Highlights

- **Flutter Theme Palette:** Built around dark `flutter.dev` tokens — deep navy surfaces (`#041428` / `#042B59`), electric blue (`#027DFD` / `#0553B1`), and teal accents (`#1CDAC5`) defined in `lib/theme/app_theme.dart`.
- **Single-Page Responsive Layout:** Sticky translucent top navigation bar (`StickyNavBar`) with active-section tracking, smooth programmatic scrolling, mobile navigation drawer (`< 900px`), and a floating back-to-top button.
- **Animations & Micro-interactions:**
  - Staggered hero entrance (`HeroSection`) paired with an ambient floating Flutter vector backdrop (`HeroFlutterBackdrop`).
  - Interactive 3D-tilt character portrait (`TiltCharacter`) with cycling speech bubbles.
  - Scroll-triggered fade-and-slide reveals (`ScrollReveal`) for every section and showcase item.
  - Custom web cursor ring glow and click ripple overlay (`MousePointerOverlay`).
  - Branded web splash loader (`web/index.html`) and transparent Flutter vector/PNG favicons (`web/favicon.svg`, `web/favicon.png`).
- **App Showcase & Store Assets:** Interactive phone frames and real store screenshots for shipped and freelance Flutter apps including **Equipo Care**, **Contigo**, **Spender Pro**, **AmmaBhoj**, **SPREAD**, and **M-Care**.
- **Resume & Direct Contact:** Split resume download button supporting **PDF** and **Word (`.docx`)** formats, plus a contact form that opens a pre-filled draft directly in **Gmail** or the user's default mail app.

## Project Structure

```text
lib/
├── main.dart                          # App entry point & MaterialApp setup
├── data/
│   └── portfolio_data.dart            # Copy, links, experience, showcase apps, skills & education
├── pages/
│   └── portfolio_page.dart            # Main SPA scroll container, section keys & nav tracking
├── theme/
│   └── app_theme.dart                 # Color tokens, gradients, layout breakpoints & typography
├── utils/
│   └── url_helper.dart                # External URL, mailto, and Gmail compose helpers
└── widgets/
    ├── common/
    │   ├── mouse_pointer_overlay.dart # Custom cursor ring & click ripple overlay
    │   ├── portfolio_primitives.dart  # Shared glass cards, gradient buttons & section primitives
    │   └── scroll_reveal.dart         # Viewport-triggered fade & upward slide animation
    ├── nav/
    │   └── sticky_nav_bar.dart        # Sticky desktop header & mobile drawer trigger
    └── sections/
        ├── about_section.dart         # Bio & stat cards
        ├── contact_section.dart       # Direct email details & Gmail/mailto compose form
        ├── education_section.dart     # Degrees, certifications & languages grid
        ├── experience_section.dart    # Work timeline
        ├── hero_section.dart          # Staggered hero copy, character, CTAs & role highlights
        ├── projects_section.dart      # Selected projects grid
        ├── showcase_section.dart      # Alternating store-screenshot & UI mockup rows
        └── skills_section.dart        # Core stack bar & categorized toolkit cards
assets/
├── character.png                      # Transparent hero portrait
└── store/                             # Store icons & screenshots for Equipo Care, Contigo, Spender Pro, AmmaBhoj
web/
├── index.html                         # Custom loader overlay & Flutter web bootstrap
├── favicon.svg / favicon.png          # Transparent Flutter tab icons
└── resume/                            # Arun_K_Flutter_Developer.pdf & .docx
test/
└── widget_test.dart                   # Layout, interaction, pointer overlay & reveal animation tests
```

## Getting Started

### Prerequisites

- Flutter SDK (`>= 3.3.0` Dart SDK) with Web support enabled

### Run Locally

```bash
flutter pub get
flutter run -d chrome
```

Or serve on port `8080` using Flutter's web server:

```bash
flutter run -d web-server --web-port=8080 --web-hostname=localhost
```

### Verify & Build

```bash
flutter analyze
flutter test
flutter build web --release
```

## Contact

- **Email:** [arunkckd@gmail.com](mailto:arunkckd@gmail.com)
- **LinkedIn:** [linkedin.com/in/arun-k-b432411ba](https://www.linkedin.com/in/arun-k-b432411ba)
- **GitHub:** [github.com/arunk13398](https://github.com/arunk13398)
