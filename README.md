# FoodieGo — Food Delivery App

A Flutter mobile food delivery app with restaurant browsing, menus, cart, checkout, and order tracking.

## Features

- **Home** — Browse restaurants, filter by category, search, featured carousel
- **Restaurant details** — View menu, add items to cart with quantity controls
- **Cart** — Review items, adjust quantities, see order summary
- **Checkout** — Delivery address, payment method selection, place order
- **Order tracking** — Live-style progress steps (placed → preparing → on the way → delivered)
- **Search** — Find restaurants and dishes by name or cuisine
- **Orders** — Order history
- **Profile** — User settings (mock data)

## Tech Stack

- **Flutter** 3.x
- **Provider** — Cart and order state management
- **Google Fonts** — Poppins typography
- Mock data (no backend required)

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.10+)
- Android Studio / Xcode (for emulators) or a physical device

### Run the app

```bash
cd my_project
flutter pub get
flutter run
```

### Build

```bash
# Android APK
flutter build apk

# iOS (macOS only)
flutter build ios
```

## Project Structure

```
lib/
├── main.dart              # App entry point
├── data/mock_data.dart    # Sample restaurants & menus
├── models/                # Restaurant, MenuItem, CartItem, Order
├── providers/             # CartProvider (state)
├── screens/               # UI screens
├── theme/app_theme.dart   # Colors & theme
└── widgets/               # Reusable components
```

## Screenshots Flow

1. Splash → Home
2. Tap restaurant → Add items → View cart FAB
3. Checkout → Place order → Track delivery
4. Orders tab shows history

## Next Steps (optional enhancements)

- Firebase / REST API backend
- Real authentication
- Push notifications for order updates
- Maps & live driver tracking
- Payment gateway integration (Stripe, etc.)

## License

MIT — free to use and modify.
