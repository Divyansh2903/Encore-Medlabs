# Encore Medlabs

![Encore Medlabs product mockup](assets/encore_mockup.png)

**A healthcare companion for lab tests, medicines, and care at your doorstep.** Patients browse 100+ diagnostic tests by category, add profiles to a cart, check out with home sample collection, track orders, and reach doctors or support via WhatsApp. A separate vendor app lets the lab team manage incoming orders, update statuses, and refresh home-screen banners in real time over Firebase.

*Freelance project built for a local diagnostic lab client.*

---

## Tech Stack

**Customer app** (`encore_medlabs/`)
- Flutter 3 + Dart 3
- Firebase Auth (phone OTP), Cloud Firestore, Firebase Core
- `provider` for auth and cart state
- `flutter_screenutil` for responsive layout
- UI: `velocity_x`, `flutter_animate`, `lottie`, `carousel_slider`, `cached_network_image`, `glassmorphism`
- `whatsapp_unilink` + `url_launcher` for support links

**Vendor / admin app** (`encore_admin_app/`)
- Flutter 3 + Dart 3
- Cloud Firestore (live order stream), Firebase Auth, Firebase Storage, Firebase Cloud Messaging
- Order dashboard with status workflow (processing → sample collected → report → completed)
- Banner and promo management (image upload to Storage, metadata in Firestore)

**Backend**
- Firebase (Firestore collections: `orders`, `users`, `banners`, `errors`; FCM topic `vendor_orders`)
- Optional Cloud Functions (`encore_admin_app/functions/`) — Node 18 + `firebase-admin`

---

## Quick Start

### Prerequisites
- Flutter SDK 3.x (`flutter doctor` clean)
- Xcode (iOS) and/or Android Studio (Android)
- A Firebase project with Auth (Phone), Firestore, Storage, and Cloud Messaging enabled
- FlutterFire CLI or manually generated `firebase_options.dart` in each app

### 1. Clone

```bash
git clone <repo-url> encore-medlabs
cd encore-medlabs
```

### 2. Customer app

```bash
cd encore_medlabs
flutter pub get
```

Configure Firebase for this app (if not already present):

```bash
flutterfire configure
```

Run on a device or emulator:

```bash
flutter run
```

### 3. Vendor / admin app

```bash
cd encore_admin_app
flutter pub get
flutterfire configure   # if needed
flutter run
```

The vendor app subscribes to the `vendor_orders` FCM topic for new-order notifications.

### 4. Cloud Functions (optional)

```bash
cd encore_admin_app/functions
npm install
firebase deploy --only functions
```

---

## App Flow

### Customer (`encore_medlabs`)

1. **Splash** → animated intro, then **landing** with app tour (lab tests at home, medicine delivery).
2. **Sign in** — phone number + OTP via Firebase Auth; profile stored in Firestore.
3. **Home dashboard** — banners from Firestore, shortcuts for lab tests, medicines, doctors, and WhatsApp support; top picks and categories (biochemistry, hematology, thyroid, profiles, organ-specific panels, etc.).
4. **Browse & cart** — add test profiles, apply discounts, proceed to checkout with patient details and address.
5. **Orders** — view order history and status updates synced from the vendor app.
6. **Support** — contact screen and one-tap WhatsApp link.

### Vendor (`encore_admin_app`)

1. **Dashboard** — real-time list of orders from Firestore, sorted by date.
2. **Status updates** — move orders through processing, sample collected / paid, report delivered, completed, or canceled.
3. **Banners** — upload promotional images and copy; customer app reads the `banners` collection on the home screen.
4. **Push** — FCM alerts on the `vendor_orders` topic when new orders arrive.

---

## Project Structure

```
encore-medlabs/
├── assets/
│   └── encore_mockup.png       # README product mockup
├── encore_medlabs/             # Patient-facing Flutter app (v1.2.0)
│   ├── lib/
│   │   ├── screens/            # auth, home, lab tests, cart, orders, medicine, doctors
│   │   ├── services/           # Firebase auth & orders
│   │   ├── constants/          # test catalogs by specialty
│   │   └── models/
│   └── assets/images/          # logos, tour art, UI assets
├── encore_admin_app/           # Lab vendor / admin Flutter app
│   ├── lib/
│   │   └── screens/            # order dashboard, banner management
│   └── functions/              # optional Firebase Cloud Functions
├── .gitignore
└── LICENSE
```

---

## License

MIT. See [LICENSE](LICENSE).
