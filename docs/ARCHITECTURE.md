# Shareva Architecture

Shareva follows a feature-first Flutter architecture:

- `lib/core/` — Shared constants, routes, theme (light & dark), validators, formatters, reusable widgets, and Firebase service wrappers.
- `lib/data/` — Domain models (`ToolItem`, `CommunityMember`, `BorrowRequest`, `AppNotification`, `ChatMessage`), repositories, and sample mock data.
- `lib/features/` — Self-contained UI modules for Splash, Onboarding, Auth, Home, Discover, Tools, Share Tool, Requests, Owner Dashboard, Tool Returns, Notifications, Community, Messages, Profile, Settings, and Guidelines.

## Firebase Setup
1. Install FlutterFire CLI: `dart pub global activate flutterfire_cli`
2. Configure your project: `flutterfire configure`
3. Enable **Email/Password** in Firebase Authentication.
4. Create **Cloud Firestore** collections: `users`, `tools`, `borrow_requests`.
5. Enable **Firebase Storage** for `tool_images/`.
