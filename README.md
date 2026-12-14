# 🎬 Movify

![Version](https://img.shields.io/badge/Version-2.0.0-purple.svg)
![Dart Version](https://img.shields.io/badge/Dart-3.10+-blue.svg)
![State Management](https://img.shields.io/badge/State_Management-BLoC-blue.svg)
![Available on Play Store](https://img.shields.io/badge/Available_on-Google_Play-green.svg)

**Movify** is a comprehensive, feature-rich movie and TV show discovery application built with **Flutter**. It allows users to explore trending movies and shows, filter by genres, search titles, watch trailers, set release reminders, and manage their favorites and watch history.

The application is built with scalability, feature-first Clean Architecture, a token-based design system, and modern UI/UX principles in mind. It is currently published and available on the Google Play Store.

---

## ✨ Features

*   **Authentication**: Secure login and registration using Firebase Auth, including Google Sign-In.
*   **Onboarding**: Animated welcome and onboarding flow for first-time users.
*   **Home & Discover**: Browse trending, popular, upcoming, and top-rated movies and TV shows with genre filtering and paginated "See All" views.
*   **Search**: Real-time search across movies, TV shows, and people.
*   **Detailed Views & Trailers**: Comprehensive media details including cast, crew, related titles, synopses, and embedded YouTube trailers with overlay/PiP playback.
*   **People Profiles**: Dedicated cast and crew detail screens with filmography.
*   **Favorites & Recently Viewed**: Save titles to your personal favorites list and revisit your browse history.
*   **Release Reminders**: Schedule local and push notification reminders for upcoming releases.
*   **User Profile & Settings**: Manage account settings, language preferences, and app behavior.
*   **Design System & Dynamic Theming**: Token-based design system supporting Light, Dark, and System theme modes.
*   **Localization**: Multi-language support powered by Flutter's `l10n` (`intl` & `flutter_localizations`).
*   **App Lifecycle & Engagement**: Remote Config–driven force-update and maintenance screens, "What's New" announcements, in-app updates, and in-app reviews.
*   **Over-The-Air (OTA) Updates**: Integrated with **Shorebird** for seamless code pushes without app store delays.
*   **Monetization & Security**: Integrated with Google Mobile Ads and Firebase App Check.

---

## 📸 Screenshots

> Replace the placeholders below with screenshots of the redesigned v2.0 UI (e.g. stored in `docs/screenshots/`).

| Home | Discover | Details | Profile |
| :---: | :---: | :---: | :---: |
| <img src="https://via.placeholder.com/250x500.png?text=Home" width="200"/> | <img src="https://via.placeholder.com/250x500.png?text=Discover" width="200"/> | <img src="https://via.placeholder.com/250x500.png?text=Details" width="200"/> | <img src="https://via.placeholder.com/250x500.png?text=Profile" width="200"/> |

---

## 🛠️ Tech Stack & Architecture

This project follows feature-first **Clean Architecture** (`domain`, `data`, `presentation`) and uses:

*   **Framework**: [Flutter](https://flutter.dev/)
*   **State Management**: BLoC (`flutter_bloc`, `hydrated_bloc`, `bloc_concurrency`)
*   **Dependency Injection**: `get_it`
*   **Routing**: `go_router`
*   **Networking**: `dio` (with `dio_cache_interceptor`, `http_cache_hive_store`, and `dio_smart_retry`)
*   **Local Storage**: `hive` / `hive_flutter` & `shared_preferences`
*   **Functional Programming & Codegen**: `dartz`, `freezed`, `json_serializable`, `envied`
*   **Backend Services (Firebase)**:
    *   Authentication & App Check
    *   Cloud Firestore
    *   Cloud Messaging (`firebase_messaging` + `flutter_local_notifications`)
    *   Crashlytics, Analytics & Performance Monitoring
    *   Remote Config
*   **UI & Media**: Token-based Design System, `youtube_player_flutter`, `lottie`, `flutter_animate`, `cached_network_image`, `google_fonts`, `font_awesome_flutter`, `flutter_svg`
*   **Testing**: `flutter_test`, `bloc_test`, `mocktail`

---

## 📁 Project Structure

The project follows a scalable, feature-first folder structure designed for maintainability:

```text
lib/
│
├── config/                 # App & environment configuration
├── constants/              # App-wide constants
├── core/                   # Design system, networking, DI, paging, routing,
│                           # remote config, notifications, storage, errors, utils
├── features/               # Feature modules (domain / data / presentation)
│   ├── auth/               # Authentication flow
│   ├── details/            # Movie/TV show details & trailer playback
│   ├── discover/           # Discovery and genre exploration
│   ├── favorite/           # User favorites
│   ├── home/               # Main landing screens
│   ├── onboarding/         # Welcome & onboarding flow
│   ├── people/             # Cast & crew profiles
│   ├── profile/            # User profile management
│   ├── recently_viewed/    # Browse history
│   ├── reminders/          # Scheduled release reminders
│   ├── search/             # Search functionality
│   ├── see_all/            # Paginated list views
│   └── settings/           # App settings and preferences
│
├── main_widgets/           # Top-level app shell & navigation widgets
├── shared/                 # Shared widgets and utilities
├── l10n/                   # Localization files (.arb & generated delegates)
├── firebase_options_dev.dart
├── firebase_options_prod.dart
├── main_common.dart        # Shared bootstrap logic
├── main_dev.dart           # Development flavor entry point
└── main_prod.dart          # Production flavor entry point
```
