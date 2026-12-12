# 🥗 NutriVision

**An AI-powered nutrition companion built with Flutter.**
Snap a photo of your meal, get an instant nutritional breakdown, chat with an AI coach, and discover healthier alternatives, all from your phone.
---

## 📑 Table of Contents

1. [Overview](#-overview)
2. [Key Features](#-key-features)
3. [Tech Stack](#-tech-stack)
4. [Architecture](#-architecture)
5. [Project Structure](#-project-structure)
6. [Getting Started](#-getting-started)
7. [Configuration](#-configuration)
8. [AI Workflow Integration](#-ai-workflow-integration)
9. [Localization](#-localization)
10. [Project Resources](#-project-resources)

---

## 🌟 Overview

**NutriVision** helps people make smarter food choices without manual calorie logging. Instead of searching a food database and typing in portions, you take or upload a photo of your meal. The app sends it to an AI workflow that analyzes the meal and returns a nutritional breakdown. From there you can ask follow-up questions in a chat interface or request healthier alternatives to what you're eating.

The app is a cross-platform Flutter application (Android and iOS) that uses Firebase for authentication and data storage, and communicates with a configurable remote AI workflow service over HTTP.

### Why NutriVision?

- **Zero-friction logging**: a photo replaces manual data entry.
- **Conversational guidance**: ask "Is this meal good for me?" and get an answer in context.
- **Actionable suggestions**: get healthier swaps instead of just numbers.
- **Personalized onboarding**: a first-time setup flow captures your profile and goals.
- **Bilingual-ready**: built with localization support and the Cairo font (Arabic and Latin scripts).

---

## ✨ Key Features

| Feature | Description |
|---|---|
| 📸 **Meal Analysis** | Capture or pick a meal photo and send it to the AI workflow for nutritional analysis. |
| 💬 **AI Nutrition Chat** | Ask questions about your meals, diet, and nutrition in a chat interface. |
| 🔄 **Healthier Alternatives** | Get AI-generated suggestions for lighter or more balanced replacements for a meal. |
| 🔐 **Authentication** | Sign up and sign in with email/password or Google via Firebase Authentication. |
| 🧭 **First-Time Setup** | Guided onboarding flow with a page indicator to collect user details. |
| 📊 **Progress Charts** | Visualize nutrition and intake trends using interactive charts. |
| ☁️ **Cloud Sync** | User data is stored in Cloud Firestore. |
| 🔒 **Secure Storage** | Sensitive values are kept in encrypted platform storage. |
| 🌐 **Localization** | Multi-language support through Flutter's `intl` tooling. |
| 📶 **Connectivity Awareness** | The app detects offline state and informs the user. |
| ⚡ **Quick Actions** | Home-screen shortcuts for fast access to key features. |
| ✨ **Polished UX** | Skeleton loaders, animations, snackbars, responsive sizing, and cached images. |

---

## 🧰 Tech Stack

### Framework
- **Flutter** with **Dart SDK `^3.12.2`**

### State Management & Dependency Injection
- [`flutter_bloc`](https://pub.dev/packages/flutter_bloc) / [`bloc`](https://pub.dev/packages/bloc): predictable state management
- [`equatable`](https://pub.dev/packages/equatable): value equality for states and events
- [`get_it`](https://pub.dev/packages/get_it): service locator for dependency injection

### Navigation
- [`go_router`](https://pub.dev/packages/go_router): declarative routing
- [`url_launcher`](https://pub.dev/packages/url_launcher): open external links
- [`quick_actions`](https://pub.dev/packages/quick_actions): app icon shortcuts

### Backend & Cloud
- [`firebase_core`](https://pub.dev/packages/firebase_core)
- [`firebase_auth`](https://pub.dev/packages/firebase_auth)
- [`cloud_firestore`](https://pub.dev/packages/cloud_firestore)
- [`google_sign_in`](https://pub.dev/packages/google_sign_in)

### Networking
- [`dio`](https://pub.dev/packages/dio): HTTP client
- [`pretty_dio_logger`](https://pub.dev/packages/pretty_dio_logger): readable request/response logs in debug
- [`http_parser`](https://pub.dev/packages/http_parser) and [`mime`](https://pub.dev/packages/mime): multipart uploads and content types
- [`internet_connection_checker_plus`](https://pub.dev/packages/internet_connection_checker_plus): connectivity detection
- [`cached_network_image`](https://pub.dev/packages/cached_network_image): image caching

### Images & Device
- [`image_picker`](https://pub.dev/packages/image_picker): camera and gallery access

### Storage & Configuration
- [`flutter_secure_storage`](https://pub.dev/packages/flutter_secure_storage): encrypted key-value storage
- [`shared_preferences`](https://pub.dev/packages/shared_preferences): lightweight preferences
- [`flutter_dotenv`](https://pub.dev/packages/flutter_dotenv): environment configuration

### UI & Animations
- [`flutter_screenutil`](https://pub.dev/packages/flutter_screenutil): responsive sizing
- [`flutter_svg`](https://pub.dev/packages/flutter_svg): SVG rendering
- [`flutter_animate`](https://pub.dev/packages/flutter_animate) and [`animate_do`](https://pub.dev/packages/animate_do): animations
- [`fl_chart`](https://pub.dev/packages/fl_chart): charts
- [`skeletonizer`](https://pub.dev/packages/skeletonizer): loading skeletons
- [`top_snackbar_flutter`](https://pub.dev/packages/top_snackbar_flutter): top-of-screen notifications
- [`dots_indicator`](https://pub.dev/packages/dots_indicator): onboarding page indicator
- [`flutter_native_splash`](https://pub.dev/packages/flutter_native_splash): native splash screen
- [`device_preview`](https://pub.dev/packages/device_preview): preview on multiple device sizes

### Localization & Utilities
- [`intl`](https://pub.dev/packages/intl), [`intl_utils`](https://pub.dev/packages/intl_utils), `flutter_localizations`
- **Cairo** font family (weights 200 to 900)

---

## 🏗 Architecture

NutriVision uses a **BLoC-based architecture** with dependency injection:

```
┌──────────────┐     events      ┌──────────────┐     calls     ┌──────────────────┐
│     UI       │ ──────────────▶ │  BLoC/Cubit  │ ────────────▶ │ Repositories /   │
│  (Widgets)   │ ◀────────────── │   (State)    │ ◀──────────── │ Services (Dio,   │
└──────────────┘     states      └──────────────┘    results    │ Firebase)        │
                                                                └─────────┬────────┘
                                                                          │
                                         ┌────────────────────────────────┼───────────────────┐
                                         ▼                                ▼                   ▼
                                  Firebase Auth                    Cloud Firestore     AI Workflow API
                                                                                       (meal / chat /
                                                                                        alternatives)
```

- **Presentation**: widgets and screens driven by BLoC state.
- **State**: BLoC/Cubit classes using `equatable` for efficient rebuilds.
- **Data**: services and repositories wrap Firebase and the AI workflow HTTP endpoints.
- **DI**: `get_it` wires dependencies together at startup.
- **Routing**: `go_router` manages navigation and guards.

---

## 📂 Project Structure

Top-level layout of the repository:

```
NutriVision/
├── android/                 # Android platform project
├── ios/                     # iOS platform project
├── assets/                  # Fonts, images, onboarding assets
│   ├── fonts/               # Cairo font family
│   └── images/
│       └── first_time_setup/
├── lib/                     # Dart application source
│   ├── core/
│   │   └── constants/
│   │       └── app_assets.dart   # Auto-generated asset constants (AppAssets)
│   ├── l10n/                # ARB localization files
│   ├── generated/           # Generated localization code (class S)
│   └── ...                  # Features, routing, DI, etc.
├── test/                    # Unit and widget tests
├── .env.example             # Template for environment variables
├── .gitignore
├── .mcp.json                # MCP tooling configuration
├── analysis_options.yaml    # Lint rules
├── devtools_options.yaml
├── firebase.json            # Firebase project configuration
├── pubspec.yaml             # Dependencies and asset declarations
└── README.md
```

---

## 🚀 Getting Started

### Prerequisites

| Tool | Version / Notes |
|---|---|
| [Flutter SDK](https://docs.flutter.dev/get-started/install) | A release that ships Dart `^3.12.2` or newer |
| Dart SDK | `^3.12.2` (bundled with Flutter) |
| Android Studio or VS Code | With the Flutter and Dart plugins |
| Android SDK / emulator | For Android builds |
| Xcode (macOS only) | For iOS builds |
| Firebase project | For Auth and Firestore |
| AI workflow endpoint | A reachable base URL (see [AI Workflow Integration](#-ai-workflow-integration)) |

Verify your setup:

```bash
flutter doctor
```

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/GhadaMakkeya/NutriVision.git
cd NutriVision

# 2. Create your local environment file
cp .env.example .env

# 3. Install dependencies
flutter pub get
```

---

## ⚙️ Configuration

### Environment variables

The app uses [`flutter_dotenv`](https://pub.dev/packages/flutter_dotenv) to read configuration from a **root-level `.env` file**.

Create `.env` in the project root:

```env
AI_WORKFLOW_BASE_URL=workflow_url
```

| Variable | Required | Description |
|---|---|---|
| `AI_WORKFLOW_BASE_URL` | ✅ | Base URL of the AI workflow service. Replace `workflow_url` with your real endpoint. |

> **Notes**
> - `.env` is **ignored by Git**; never commit it.
> - `.env` is declared as a Flutter asset in `pubspec.yaml`, so it is bundled into the app at build time. Because it ships inside the app bundle, **do not put private secrets in it** (anything bundled can be extracted from the app). Keep server-side secrets on your backend.
> - If you add new variables, add them to `.env.example` too so teammates know what's needed.

---

## 🤖 AI Workflow Integration

NutriVision delegates its intelligence to a remote AI workflow service. The app reads `AI_WORKFLOW_BASE_URL` and **appends a workflow path** for each capability:

| Capability | Purpose |
|---|---|
| **Meal analysis** | Receives a meal image and returns nutritional information. |
| **Chat** | Handles conversational nutrition questions. |
| **Alternatives** | Returns healthier alternatives for a given meal. |

The exact path suffixes are defined in the app's source code (under `lib/`). Your workflow service must expose matching routes beneath the base URL you configure.

**Typical request flow for meal analysis:**

1. User captures or selects a photo (`image_picker`).
2. The image is uploaded as multipart data via `dio`.
3. The workflow returns nutrition data, which the BLoC maps into UI state.

---

## 🌐 Localization

- Localization is enabled through `flutter_intl` with **English (`en`)** as the main locale.
- ARB files live in `lib/l10n/`; generated code is written to `lib/generated/` (class `S`).
- To add a language, create a new ARB file (e.g. `intl_ar.arb`) in `lib/l10n/`, then regenerate.
- The bundled **Cairo** font supports both Arabic and Latin scripts.

Usage in code:

```dart
Text(S.of(context).someKey)
```

---

## 📎 Project Resources

- 📁 [Project files (Google Drive)](https://drive.google.com/drive/folders/1ac01qw5YPW838PPDyba4u7mTEZhLVC8P)

---

<p align="center">Made with 💚 and Flutter</p>