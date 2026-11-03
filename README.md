# D360 Bouncers — Captain App (Bouncers)

USE FLUTTER 3.38.5 for optimal performance

---


## Table of Contents

1. [Overview](#overview)
2. [Features](#features)
3. [Tech Stack](#tech-stack)
4. [Project Structure](#project-structure)
5. [Prerequisites](#prerequisites)
6. [Installation](#installation)
7. [Configuration](#configuration)
8. [Running the App](#running-the-app)
9. [Building for Release](#building-for-release)
10. [Firebase Setup](#firebase-setup)
11. [API Reference](#api-reference)
12. [Supported Languages](#supported-languages)
13. [App Screens & Navigation](#app-screens--navigation)
14. [Dependencies](#dependencies)
15. [Troubleshooting](#troubleshooting)
16. [Client Handover Notes](#client-handover-notes)

---

## Overview

The **D360 Bouncers Captain App** is the service-provider-facing mobile application of the D360 Bouncers platform. It allows registered providers (captains) to manage their bookings, services, servicepeople, subscriptions, earnings, advertisements, and communications — all from a single, elegant black-and-gold themed interface.

| Property | Value |
|---|---|
| **App Name** | D360 Bouncers |
| **Package ID (Android)** | `com.captain.d360` |
| **Bundle ID (iOS)** | `com.captain.d360` |
| **Version** | `6.0.0` (build `6`) |
| **Backend URL** | `https://admin.d360secure.com` |
| **Firebase Project** | `d360-8cc70` |
| **Developed by** | LYFAUX Team |

---

## Features

### Booking Management
- View, accept, and decline incoming booking requests
- Manage regular and repeat bookings
- View booking details with OTP verification
- Track booking status through its full lifecycle
- Generate and download booking invoices (PDF)

### Service & Category Subscription
- Browse all available service categories and subcategories
- Subscribe / unsubscribe to service offerings
- View individual service details with pricing and variants

### Serviceman Management
- Add, edit, and delete servicepeople under the provider account
- Assign servicepeople to active bookings
- View serviceman profiles and status

### Dashboard & Reporting
- Real-time earnings overview with chart visualisations
- Booking summary cards (total, pending, ongoing, completed)
- Detailed reports: expense, earning, booking, and business overview
- Recent activity feed

### Advertisements
- Create, manage, and track service advertisements
- View advertisement performance
- Submit advertisements for admin approval

### Wallet & Transactions
- View wallet balance and transaction history
- Submit withdrawal requests
- Manage withdrawal payment methods

### Communications
- Real-time chat with customers and servicepeople
- Chat with admin / support
- In-app push notifications with deep linking

### Subscription & Business Plan
- View available business plan / subscription packages
- Upgrade or downgrade subscription tiers
- Trial period management

### Profile & Settings
- Complete provider profile management
- Business information update
- Bank / payment information management
- Availability schedule configuration
- Notification preferences toggle
- Language switching (English / Hindi)

### Custom Booking / Bidding
- View customer-posted custom service requests
- Place, withdraw, and manage bids
- Accept custom booking offers

---

## Tech Stack

| Layer | Technology |
|---|---|
| **Framework** | Flutter |
| **Language** | Dart |
| **State Management** | GetX (custom fork — `old-4.7.0`) |
| **Navigation** | GetX Named Routes |
| **Networking** | `http ^1.5.0` |
| **Local Storage** | `shared_preferences ^2.5.3` |
| **Push Notifications** | Firebase Cloud Messaging (FCM) |
| **Local Notifications** | `flutter_local_notifications ^19.5.0` |
| **Maps** | Google Maps Flutter `^2.13.1` |
| **Charts** | Syncfusion Flutter Charts `^31.2.4`, fl_chart `^1.1.1` |
| **Image Handling** | `cached_network_image`, `image_picker` |
| **PDF Generation** | `pdf ^3.11.3`, `printing ^5.14.2` |
| **Video Playback** | `video_player`, `chewie` |
| **Design System** | Custom D360 black & gold theme (Material 2) |

---

## Project Structure

```
lib/
├── common/
│   └── widgets/                  # Shared UI components
│       ├── d360_button.dart       # Primary/secondary gold gradient buttons
│       ├── d360_card.dart         # Themed card with gold glow
│       ├── d360_app_bar.dart      # Flat scaffold-coloured app bar
│       ├── d360_shimmer.dart      # Gold-tinted loading shimmer
│       ├── d360_dialog.dart       # Modal dialogs and bottom sheets
│       ├── d360_icon.dart         # SVG icon wrapper
│       ├── custom_button.dart     # Legacy button with gradient fix
│       └── ...                   # 16 D360 primitive components total
│
├── feature/                      # Feature modules (28 modules)
│   ├── advertisement/            # Ad creation and management
│   ├── auth/                     # Sign in, sign up, OTP
│   ├── booking_details/          # Booking detail view and actions
│   ├── booking_requests/         # Incoming booking request feed
│   ├── category/                 # Service categories & subscriptions
│   ├── conversation/             # Real-time chat
│   ├── custom_post/              # Custom booking / bidding
│   ├── dashboard/                # Home dashboard with stats
│   ├── forgot_password/          # Password recovery flow
│   ├── html/                     # In-app HTML page viewer
│   ├── language/                 # Language selection
│   ├── location/                 # Map and location picking
│   ├── menu/                     # Bottom sheet menu (More tab)
│   ├── nav/                      # Bottom navigation shell
│   ├── notifications/            # Notification list and settings
│   ├── payement_information/     # Payment method management
│   ├── profile/                  # Provider profile
│   ├── reporting/                # Financial and booking reports
│   ├── review/                   # Reviews and replies
│   ├── service_details/          # Service detail pages
│   ├── serviceman/               # Serviceman CRUD
│   ├── settings/                 # App settings
│   ├── splash/                   # Splash + routing controller
│   ├── subscriptions/            # Business plan / subscription
│   ├── suggest_service/          # Suggest new service to admin
│   ├── support/                  # Help & support
│   ├── transaction/              # Wallet and transaction history
│   └── tutorial/                 # First-use tutorial showcase
│
├── helper/                       # App-wide helpers
│   ├── route_helper.dart         # All named route definitions
│   ├── notification_helper.dart  # FCM and local notification logic
│   └── extension_helper.dart     # Dart extension methods
│
├── theme/                        # Theme definitions
│   ├── dark_theme.dart           # D360 dark (black & gold) theme
│   ├── light_theme.dart          # D360 light theme
│   └── custom_theme_colors.dart  # ThemeExtension for custom colours
│
└── utils/                        # Constants and utilities
    ├── app_constants.dart         # API endpoints, keys, config
    ├── d360_colors.dart           # Full D360 colour palette
    ├── d360_gradients.dart        # Gold and surface gradients
    ├── dimensions.dart            # Spacing and size constants
    ├── images.dart                # Asset path constants
    ├── styles.dart                # Text styles
    ├── messages.dart              # Localisation strings
    └── core_export.dart           # Barrel export

assets/
├── images/                       # PNG image assets
├── language/                     # JSON translation files (en, hi)
├── icons/
│   ├── nav/                      # Bottom nav SVG icons
│   ├── actions/                  # Action SVG icons (31 icons)
│   ├── empty/                    # Empty-state SVG illustrations
│   ├── categories/               # Category SVG icons
│   ├── brand/                    # Logo variants (shield, wordmark)
│   └── map/                      # Map pin SVG icons
android/
ios/
```

---

## Prerequisites

Before setting up the project, ensure the following tools are installed:

| Tool | Minimum Version | Notes |
|---|---|---|
| **Flutter SDK** | `3.8.1` | [flutter.dev/install](https://flutter.dev/docs/get-started/install) |
| **Dart SDK** | `3.x` | Bundled with Flutter |
| **Android Studio** | Latest stable | For Android development & emulator |
| **Xcode** | 15+ | macOS only — for iOS builds |
| **CocoaPods** | Latest | `sudo gem install cocoapods` |
| **Java JDK** | 11 | Required for Android Gradle builds |
| **Git** | Any | For cloning the repository |

### Verify your Flutter installation

```bash
flutter doctor -v
```

All items should show a green checkmark before proceeding.

---

## Installation

### 1. Clone the repository

```bash
git clone <repository-url>
cd Captain_Github_app
```

### 2. Install Flutter dependencies

```bash
flutter pub get
```

### 3. Place Firebase configuration files

**Android** — copy to:
```
android/app/google-services.json
```

**iOS** — copy to:
```
ios/Runner/GoogleService-Info.plist
```

> These files are obtained from the Firebase Console under project **`d360-8cc70`**.
> Do **not** commit them to version control.

### 4. Set up Android signing (release builds only)

Create the file `android/key.properties`:

```properties
storePassword=<your-keystore-password>
keyPassword=<your-key-password>
keyAlias=<your-key-alias>
storeFile=<absolute-path-to-your-keystore.jks>
```

### 5. Set up iOS signing (macOS only)

```bash
open ios/Runner.xcworkspace
```

In Xcode → **Signing & Capabilities**, select your Apple Developer team and provisioning profile for `com.captain.d360`.

### 6. Install iOS CocoaPods (macOS only)

```bash
cd ios
pod install
cd ..
```

---

## Configuration

All app-level configuration lives in `lib/utils/app_constants.dart`.

### Backend URL

```dart
static const String baseUrl = 'https://admin.d360secure.com';
```

Change this value to point to a different environment (staging, local) and rebuild.

### App Identity

```dart
static const String appName    = 'D360 Bouncers';
static const String appUser    = 'Captain App';
static const String appVersion = '6.2';
```

### FCM Topic

The captain app subscribes to the `provider-admin` FCM topic for broadcast notifications:

```dart
static const String topic = 'provider-admin';
```

### Maintenance Mode

```dart
static const bool avoidMaintenanceMode = false;
```

Set to `true` to skip the maintenance screen during debug builds.

### Google Maps API Key

- **Android**: `android/app/src/main/AndroidManifest.xml`
  ```xml
  <meta-data android:name="com.google.android.geo.API_KEY"
             android:value="YOUR_MAPS_API_KEY"/>
  ```
- **iOS**: `ios/Runner/AppDelegate.swift`
  ```swift
  GMSServices.provideAPIKey("YOUR_MAPS_API_KEY")
  ```

---

## Running the App

### List connected devices

```bash
flutter devices
```

### Run in debug mode

```bash
# Default connected device
flutter run

# Specific device
flutter run -d <device-id>

# iOS Simulator (macOS only)
flutter run -d iPhone
```

### Hot reload & hot restart shortcuts

While the app is running in the terminal:

| Action | Key |
|---|---|
| Hot reload (preserve state) | `r` |
| Hot restart (reset state) | `R` |
| Open Flutter DevTools | `v` |
| Quit | `q` |

> **Note:** The app defaults to **dark mode** on first install. This is intentional and persisted via `SharedPreferences`.

---

## Building for Release

### Android APK

```bash
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk`

### Android App Bundle (recommended for Play Store)

```bash
flutter build appbundle --release
```

Output: `build/app/outputs/bundle/release/app-release.aab`

### iOS Archive (macOS only)

```bash
flutter build ios --release
```

Then in Xcode: **Product → Archive → Distribute App → App Store Connect**.

### Always clean before a release build

```bash
flutter clean
flutter pub get
flutter build appbundle --release
```

---

## Firebase Setup

The app uses Firebase project **`d360-8cc70`** (project number: `1018812968458`).

### Services used

| Firebase Service | Purpose |
|---|---|
| **Firebase Messaging (FCM)** | Push notifications — bookings, chat, bidding, system alerts |
| **Firebase Auth** | Phone number OTP verification |
| **Firebase Core** | Base SDK required by all other Firebase services |

### Push Notification Channels (Android)

| Channel ID | Name | Sound |
|---|---|---|
| `d360captain` | D360 Captain with sound | ✅ Yes |
| `d360captainWithoutSound` | D360 Captain without sound | ❌ No |

### Notification Icon

The system notification icon (status bar) is a vector drawable at:

```
android/app/src/main/res/drawable/notification_icon.xml
```

Renders as the **D360 Bouncers shield logo** in the Android status bar and notification shade.

### FCM Topic

The app subscribes to the `provider-admin` topic on login for broadcast push messages.

---

## API Reference

All requests go to `https://admin.d360secure.com`.

### Authentication Headers

```
Authorization: Bearer <token>
X-localization: <language-code>    (en / hi)
```

### Key Endpoint Groups

| Group | Base Path |
|---|---|
| Auth | `/api/v1/provider/auth/` |
| Config | `/api/v1/provider/config` |
| Dashboard | `/api/v1/provider/dashboard` |
| Bookings | `/api/v1/provider/booking/` |
| Services & Categories | `/api/v1/provider/category/` |
| Servicepeople | `/api/v1/provider/serviceman/` |
| Subscriptions | `/api/v1/provider/subscription/` |
| Wallet & Withdrawals | `/api/v1/provider/accounts/` |
| Chat | `/api/v1/provider/conversation/` |
| Reports | `/api/v1/provider/report/` |
| Advertisements | `/api/v1/provider/advertisement/` |
| Profile | `/api/v1/provider/profile/` |
| Notifications | `/api/v1/provider/notification/` |
| Custom Bidding | `/api/v1/provider/custom-post/` |

---

## Supported Languages

| Language | Code | Country |
|---|---|---|
| English | `en` | US |
| Hindi | `hi` | IN |

Language JSON files are in `assets/language/`. The selected language is stored in `SharedPreferences` under `demand_language_code`.

---

## App Screens & Navigation

The bottom navigation has **4 tabs**:

| Tab | Screen |
|---|---|
| Dashboard | Earnings, stats, recent activity |
| Requests | Incoming booking requests |
| Services | Available services & subscriptions |
| More | Bottom sheet — all secondary screens |

### Full Route Map

| Route | Screen |
|---|---|
| `/` | Home / Dashboard |
| `/splash` | Splash & entry router |
| `/sign-in` | Provider sign-in |
| `/sign-up` | Provider registration |
| `/profile` | Provider profile |
| `/booking-details` | Booking detail view |
| `/repeat-booking-details` | Repeat booking detail |
| `/service-screen` | Services list |
| `/chat-screen` | Chat conversation |
| `/chat-inbox` | Chat inbox |
| `/notification` | Notification list |
| `/notification-screen` | Notification settings |
| `/transactions` | Wallet & transactions |
| `/reporting` | Business reports |
| `/advertisement-list` | Advertisements |
| `/advertisement-details` | Advertisement detail |
| `/business-plan` | Business plan / subscription |
| `/payment-information` | Payment methods |
| `/my-subscription` | Active subscription |
| `/help-and-support` | Help & support |
| `/maintenance-screen` | Maintenance mode |
| `/update` | Forced app update |
| `/html` | HTML viewer (T&C, Privacy Policy, etc.) |
| `/first-time-setup` | Initial service subscription setup |

---

## Dependencies

| Package | Version | Purpose |
|---|---|---|
| `get` | git fork `old-4.7.0` | State management, routing, DI |
| `http` | `^1.5.0` | REST API communication |
| `shared_preferences` | `^2.5.3` | Local key-value storage |
| `firebase_core` | `^4.2.0` | Firebase base SDK |
| `firebase_messaging` | `^16.0.3` | Push notifications |
| `firebase_auth` | `^6.1.1` | Phone OTP authentication |
| `flutter_local_notifications` | `^19.5.0` | Local notification display |
| `google_maps_flutter` | `^2.13.1` | Map display and location |
| `geolocator` | `^14.0.2` | Device location access |
| `cached_network_image` | `^3.4.1` | Network image caching |
| `image_picker` | `^1.2.0` | Camera and gallery access |
| `flutter_svg` | `^1.1.6` | SVG asset rendering |
| `syncfusion_flutter_charts` | `^31.2.4` | Dashboard charts |
| `fl_chart` | `^1.1.1` | Additional chart widgets |
| `pdf` | `^3.11.3` | PDF invoice generation |
| `printing` | `^5.14.2` | PDF printing & sharing |
| `flutter_downloader` | `^1.12.0` | File download management |
| `permission_handler` | `^12.0.1` | Runtime permission requests |
| `connectivity_plus` | `^7.0.0` | Network connectivity monitoring |
| `intl` | `^0.20.2` | Internationalisation & date formatting |
| `showcaseview` | `^5.0.1` | First-use feature tutorials |
| `scroll_to_index` | `^3.0.1` | Auto-scroll in category lists |
| `video_player` | `^2.10.0` | Video playback |
| `chewie` | `^1.13.0` | Video player UI controls |
| `shimmer` | `^3.0.0` | Loading skeleton animations |
| `google_fonts` | `^6.2.1` | Font loading |
| `skeletonizer` | `^2.1.0+1` | Skeleton screen animations |

---

## Troubleshooting

### `flutter pub get` fails

```bash
flutter clean
flutter pub cache repair
flutter pub get
```

### Hot reload shows `PathNotFoundException` for a missing image

Flutter's build cache is stale. Run:

```bash
flutter clean
flutter pub get
flutter run
```

### Google Maps shows a blank / grey screen

- Add your Maps API key to `AndroidManifest.xml` and `AppDelegate.swift`
- Enable **Maps SDK for Android** and **Maps SDK for iOS** in the Google Cloud Console
- Confirm billing is active on the associated Google Cloud project

### Push notifications not received

- Verify `google-services.json` is present at `android/app/`
- Confirm the package name `com.captain.d360` matches in `google-services.json` and `build.gradle.kts`
- On physical Android devices, disable battery optimisation for the app

### iOS build fails with CocoaPods error

```bash
cd ios
pod deintegrate
pod install
cd ..
flutter clean
flutter run
```

### App shows light theme on first launch

Uninstall the app from the device and reinstall — `SharedPreferences` may have a stale value. Dark mode is the default on a clean install.

### Gradle build fails

```bash
cd android
./gradlew clean
cd ..
flutter build apk --release
```

---

## Client Handover Notes

| Item | Detail |
|---|---|
| **Backend Admin Panel** | `https://admin.d360secure.com/admin` |
| **Firebase Console** | [console.firebase.google.com](https://console.firebase.google.com) — project `d360-8cc70` |
| **Android Keystore** | Keep the `.jks` file and `key.properties` secure — loss means inability to publish updates to the same Play Store listing |
| **iOS Certificates** | Managed via Apple Developer account — ensure the client has owner/admin access |
| **Google Maps Key** | Restrict the key to `com.captain.d360` in the Google Cloud Console before production release |
| **Environment Config** | No `.env` file used — all config is in `lib/utils/app_constants.dart`. Change `baseUrl` to switch environments |
| **FCM Topic** | Broadcast notifications go to the `provider-admin` FCM topic — manageable from the Firebase Console |

---

*Developed by Abhishek — LYFAUX · D360 Bouncers Platform · 2025*
