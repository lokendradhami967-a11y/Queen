# Queen

> A cross-platform Flutter e-commerce app with separate customer and admin experiences, built with clean layered architecture.

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)
![Poppins](https://img.shields.io/badge/Typography-Poppins-2A2A2A)

## Highlights

- **Customer flow** — sign up / sign in, browse categories & products, product details, cart, address book, checkout with COD / UPI / Card, order history.
- **Admin flow** — dedicated admin login, dashboard, product management, category management, and order status management.
- **Clean architecture** — typed models, service layer, controllers, and centralized routes & constants.
- **Zero third-party state package** — shared state via `AppState` (`ChangeNotifier`) + `InheritedNotifier` scope.
- **REST-ready** — `ApiClient` wraps `dart:io` `HttpClient` with bearer-token auth, JSON encoding, timeouts, and `ApiException` error handling.
- **Polished UI** — Poppins font family and consistent status badges across customer and admin screens.

## Project Structure

```text
lib/
├── main.dart                 # App entry + AppStateScope
├── core/                     # Theme, routes, constants, shared AppState
├── models/                   # Product, Category, Cart, Order, Address, Payment
├── services/                 # ApiClient + domain services
├── controllers/              # Auth, Product, Cart, Address, Order, Payment, Admin
├── screens/
│   ├── auth/                 # Login / sign-up
│   ├── customer/             # Home, categories, product detail, cart, checkout, orders, addresses
│   └── admin/                # Admin login, dashboard, manage products/categories/orders
└── widgets/                  # Reusable product card, cart tile, status badge
```

## Getting Started

```bash
git clone https://github.com/lokendradhami967-a11y/Queen.git
cd Queen
flutter pub get
flutter run
```

> The API base URL is defined in `lib/core/constants.dart` (`AppConstants.baseUrl`). Point it at your backend to connect live data.

## Tech Stack

Flutter · Dart · `material_ui` · `google_fonts` · REST / JSON

---

Built by **Lokendra Singh Dhami** · Learning by building real-world apps.
