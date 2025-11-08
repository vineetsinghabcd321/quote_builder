// ...existing code...
# Product Quote Builder (MVC) - Flutter

Simple, MVC-based Quote Builder app for Flutter.

## Overview
Is project mein MVC pattern use kiya gaya hai:
- Models: `lib/models` (Quote, LineItem)
- Controller: `lib/controllers/quote_controller.dart` (business logic, calculations, persistence)
- Views: `lib/views` (editor, preview, line item widget)

Features:
- Multiple dynamic line items (add / remove)
- Real-time calculations (per item, subtotal, tax, grand total)
- Tax inclusive / exclusive mode
- Currency formatting via `intl`
- Save & load locally using `shared_preferences`
- Responsive layout (narrow / wide screens)
- Printable-style preview

## Prerequisites
- Flutter SDK (recommend Flutter 3.x or later)
- Dart SDK bundled with Flutter
- Platform tooling for target device (Android Studio / Xcode) if running on mobile

## Run (Windows)
1. Open terminal in project root:
   flutter pub get
2. Launch app on a device/emulator:
   flutter run
   (Optional target: `flutter run -d chrome` or `flutter run -d emulator-5554`)

## Project structure
- lib/models — data classes (Quote, LineItem)
- lib/controllers — business logic & persistence (quote_controller.dart)
- lib/views — UI screens & widgets
- assets — (if any images/fonts)
- test — unit/widget tests

## Notes / Next steps
- Replace controller with Provider / Bloc for scalable state management.
- Add PDF export / Share using `printing` or `pdf` packages.
- Add input validation, formatters, and unit tests for production readiness.
- Consider CI to run tests and format checks.

## Testing
- Add unit tests under `test/` and run:
  flutter test

## License
Add a LICENSE file if this repo is public.
