# Shareva

**Shareva** is a modern local community tool sharing platform built with **Flutter** and **Dart**. It helps neighbors share, borrow, and discover tools within their community—saving money, reducing waste, and building trust.

## Features
- **Home Feed**: Quick stats, nearby tools, and category shortcuts.
- **Discover**: Search and filter tools by category and availability.
- **Share a Tool**: Simple form to list a tool for your community.
- **Tool Details**: View tool condition, owner info, neighborhood distance, and request to borrow.
- **Borrow Requests**: Track incoming and outgoing borrow requests.
- **Profile**: View your community reputation, shared tools, and activity.

## Project Structure
```text
lib/
├── main.dart
├── core/
│   ├── constants/       # App-wide constants and categories
│   ├── theme/           # Material 3 color palette and typography
│   └── widgets/         # Reusable UI components (cards, chips)
├── data/
│   ├── models/          # Data models (ToolItem, CommunityMember, BorrowRequest)
│   └── mock/            # Sample neighborhood data for local development
└── features/
    ├── navigation/      # Bottom navigation shell
    ├── home/            # Home dashboard
    ├── discover/        # Search and filter tools
    ├── share_tool/      # Add a new tool listing
    ├── tool_detail/     # Detailed tool view & borrow action
    ├── requests/        # Borrow & lend request management
    └── profile/         # Member profile & stats
```

## Getting Started
1. Install [Flutter](https://docs.flutter.dev/get-started/install) (Dart SDK `>=3.3.0 <4.0.0`).
2. Run `flutter create .` inside the `Shareva` folder to generate platform runners (`android/`, `ios/`, etc.) while keeping `lib/` and `pubspec.yaml`.
3. Fetch dependencies:
   ```bash
   flutter pub get
   ```
4. Launch the app:
   ```bash
   flutter run
   ```
