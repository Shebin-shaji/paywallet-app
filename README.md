# PayWallet

A Flutter fintech digital wallet showcase project built with **Feature-First Clean Architecture**, sandbox payment flows, and multi-platform Firebase setup.

> **Status:** Active work-in-progress (sandbox/portfolio build — no real transactions).

---

## Architecture

PayWallet separates app bootstrapping, shared core utilities, and isolated feature modules:

```text
lib/
├── main.dart                  # App entry point & Firebase initialization
├── firebase_options.dart      # FlutterFire platform configuration (Android / iOS)
├── app/
│   ├── app.dart               # Root MaterialApp, dark Material 3 theme, routing
│   ├── di/injection.dart      # Manual service locator (datasources, repos, use cases, BLoCs)
│   └── routes/                # Named routes & centralized AppRouter
├── core/
│   ├── constants/             # App & API endpoint constants
│   ├── errors/                # Exceptions & Failure abstractions
│   ├── network/               # DioClient HTTP stub & NetworkInfo
│   ├── theme/                 # Fintech dark color palette & ThemeData
│   ├── utils/                 # Validators, formatters, extensions
│   └── widgets/               # Reusable primary app bar & CTA button
└── features/
    ├── authentication/        # domain / data / presentation (OTP, MPIN, biometrics)
    ├── wallet/                # domain / data / presentation (wallet balance & home)
    ├── transactions/          # domain / data / presentation (history & details)
    ├── add_money/             # presentation BLoC & screen (domain/data scaffolded)
    └── send_money/            # presentation BLoC & screen (domain/data scaffolded)
```

### Layer Flow & State Management

- **Presentation:** Screens + lightweight `ValueNotifier`-based BLoCs (`AuthBloc`, `WalletBloc`, `TransactionBloc`, `AddMoneyBloc`, `SendMoneyBloc`) consuming typed events/states.
- **Domain:** Pure Dart entities, repository contracts, and single-responsibility use cases (`SendOtp`, `VerifyOtp`, `CreateMpin`, `VerifyMpin`, `AuthenticateBiometric`, `GetWalletBalance`, `GetTransactions`, `GetTransactionDetails`).
- **Data:** Models, repository implementations, and datasources (`AuthRemoteDataSourceImpl`, `AuthLocalDataSourceImpl`, `WalletRemoteDataSourceImpl`, `TransactionRemoteDataSourceImpl`) currently backed by stubbed `DioClient` and in-memory storage for sandbox flows.
- **Dependency Injection:** Wired centrally in `Injection` (`lib/app/di/injection.dart`) without external DI overhead.

---

## How Firebase Is Used

- **Bootstrap:** `lib/main.dart` initializes Firebase before `runApp()` via `Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)` using `firebase_core`.
- **Configuration:** Configured with FlutterFire (`firebase.json`, `lib/firebase_options.dart`, `android/app/google-services.json`, `ios/Runner/GoogleService-Info.plist`) targeting the `paywallet-development` Firebase project for **Android** and **iOS**.
- **Current Scope:** Only core Firebase initialization and platform configuration are integrated so far; auth, wallet, and transaction datasources currently run against local/stubbed sandbox mocks and are ready to swap to Firebase/backend services behind existing repository interfaces.

---

## Implemented So Far

- **App Foundation:** Dark Material 3 fintech theme (`AppTheme.dark`), centralized `AppRouter`, `Injection` service locator, validators/formatters, and core error abstractions.
- **Authentication Flow:** Splash screen, phone login, 6-digit OTP verification, 4-digit MPIN setup & verification, and biometric authentication hook.
- **Wallet & Payments UI:** Sandbox wallet home screen (`₹12,500.00` mock balance), Add Money flow, Send Money flow, and Transaction History screen.
- **Clean Architecture Modules:** Complete `domain`/`data`/`presentation` layers for `authentication`, `wallet`, and `transactions`; `presentation` + scaffolded directories for `add_money` and `send_money`.
- **Tests:** Widget test suites under `test/` for splash, OTP, MPIN setup/entry, and wallet home screens.
