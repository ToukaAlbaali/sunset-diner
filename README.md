# Sunset Diner

An Android food ordering demo built with **Flutter**, **Provider**, and **Firebase**. Browse 25 dishes across five categories, customize a meal, and place a demo order. Each account has its own live order history.

| Browse the menu | Choose add-ons | Review the cart |
| :---: | :---: | :---: |
| ![Sunset Diner menu with five category tabs](screenshots/menu.jpg) | ![Classic Cheeseburger with optional cheese, bacon and avocado](screenshots/meal.jpg) | ![Four items with selected extras and quantity controls](screenshots/cart.jpg) |

**Demo checkout** validates the form and saves the order without charging a card. Use fictional details only. The delivery screen shows a sample ETA and driver, with no live tracking.

<details>
<summary><strong>More screenshots — search, receipts, accounts, and settings</strong></summary>

| Search meals | View a receipt | Revisit past orders |
| :---: | :---: | :---: |
| ![Searchable menu with photos and meal descriptions](screenshots/search.jpg) | ![Itemized receipt for a four-item demo order](screenshots/receipt.jpg) | ![Expanded order history sorted newest first](screenshots/history.jpg) |

| Sign in | Create an account | Switch themes |
| :---: | :---: | :---: |
| ![Empty sign-in form](screenshots/login.jpg) | ![Registration form with password confirmation](screenshots/register.jpg) | ![Dark mode enabled in Settings](screenshots/settings.jpg) |

</details>

## What to try

1. **Search across fields.** Type `burger avocado`. Each word can match a different part of a dish, including its name, category, description, or available extras.
2. **Compare two versions of a meal.** Add a Classic Cheeseburger twice with extra cheese, then add one without. The cart groups the two matching burgers and keeps the plain one separate.
3. **Check the receipt.** Complete a demo order, then open **Order history** from the side menu. Expand the newest entry to see quantities, add-ons, and the total.

## How it works

| Component | Implementation |
| --- | --- |
| [Menu search](lib/pages/menu_search.dart) | A Flutter `SearchDelegate` filters the local menu as the query changes. |
| [Cart](lib/models/resturant.dart) | Provider exposes a `ChangeNotifier` that tracks quantities, adds the cost of extras, and builds the receipt before clearing the cart. |
| [Accounts](lib/services/auth/auth_service.dart) | Firebase Authentication handles email and password sign-up, sign-in, and sign-out. |
| [Order storage](lib/services/orders.dart) | A Firestore transaction checks the order ID before writing. Retrying the same checkout after a lost response avoids a duplicate. Each order stores items, quantities, totals in cents, and a server timestamp. Card details stay out of the order document. |
| [Order history](lib/pages/order_history.dart) | A `StreamBuilder` displays Firestore updates for the signed-in user, newest first. [Firestore rules](firestore.rules) limit reads and creates to the account owner. |
| [Appearance](lib/themes/theme_provider.dart) | A separate provider switches between light and dark themes. |

## Run on Android

Use a Flutter SDK with Dart 3.11.4 or a compatible later 3.x release, an Android phone or emulator, and a separate Firebase test project.

### 1. Get the code

```sh
git clone https://github.com/ToukaAlbaali/sunset-diner.git
cd sunset-diner
flutter pub get
```

### 2. Connect your Firebase project

In the [Firebase console](https://console.firebase.google.com/), enable **Email/Password** in Authentication and create the default Cloud Firestore database. Open its **Rules** tab, paste the contents of [firestore.rules](firestore.rules), and publish them to the test project.

Install the [Firebase CLI and FlutterFire CLI](https://firebase.google.com/docs/flutter/setup) if needed. From the repository root, run the following and select your test project.

```sh
firebase login
flutterfire configure --platforms=android
```

The Android application ID is `com.example.delivery_app`. Check that `lib/firebase_options.dart` and `android/app/google-services.json` exist locally. The repository excludes project-specific Firebase configuration.

### 3. Start the app

```sh
flutter devices
flutter run
```

Choose the Android device if prompted, then register a test account.
