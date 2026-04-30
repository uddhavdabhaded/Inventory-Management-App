# 📦 Inventory Management — Inventory & Voice Search App

A modern Flutter application for managing inventory with voice-powered search. Built with **BLoC** state management, **Hive** local storage, and **Speech-to-Text** voice recognition.

---

## ✨ Features

- 🏠 **Home Screen** — Clean dashboard with two intuitive navigation cards
- 📋 **Inventory Management** — Add, view, and delete inventory items
- 🎙️ **Voice Search** — Speak an item name to instantly find it in inventory
- 💾 **Offline Storage** — All data persisted locally with Hive (no internet needed)
- 🎨 **Modern UI** — White and Blue theme with smooth animations

---

## 📱 Screens

| Screen | Description |
|--------|-------------|
| Home | Two cards: Inventory and Estimate |
| Inventory | ListView of all items with FAB to add |
| Add Item | Form with validation (Name, Qty, Price) |
| Estimate | Mic button → Speech → Search → Result |

---

## 🏗️ Architecture

```
lib/
├── bloc/
│   ├── inventory/
│   │   ├── inventory_bloc.dart
│   │   ├── inventory_event.dart
│   │   └── inventory_state.dart
│   └── voice_search/
│       ├── voice_search_bloc.dart
│       ├── voice_search_event.dart
│       └── voice_search_state.dart
├── core/
│   └── theme/
│       └── app_theme.dart
├── data/
│   ├── models/
│   │   ├── item_model.dart
│   │   └── item_model.g.dart
│   └── repositories/
│       └── inventory_repository.dart
└── presentation/
    └── screens/
        ├── home_screen.dart
        ├── inventory_screen.dart
        ├── add_item_screen.dart
        └── estimate_screen.dart
```

---

## 🔧 Tech Stack

| Technology | Purpose |
|------------|---------|
| Flutter | UI Framework |
| flutter_bloc | State Management (BLoC pattern) |
| equatable | Value equality for BLoC states/events |
| hive + hive_flutter | Local database (offline storage) |
| speech_to_text | Voice recognition / Speech-to-Text |
| google_fonts | Typography (Poppins font) |

---

## 🚀 Setup Instructions

### Prerequisites
- Flutter SDK (latest stable)
- Android Studio or VS Code
- Android device or emulator (API 21+)
- Developer Mode enabled on Windows (for symlinks)

### Steps

1. Clone the repository

```bash
git clone <your-repo-url>
cd inventory_voice_app
```

2. Enable Developer Mode (Windows only)
   - Go to Settings -> Privacy & Security -> For Developers
   - Enable "Developer Mode"

3. Install dependencies

```bash
flutter pub get
```

4. Run the app

```bash
flutter run
```

5. Build APK

```bash
flutter build apk --release
```

---

## 📋 Assumptions

1. Storage: Hive is used for offline-first local storage (no backend required)
2. Voice: Uses device's built-in speech recognition via speech_to_text package
3. Permissions: RECORD_AUDIO permission is requested at runtime on Android
4. Search: Voice search matches item names using case-insensitive contains logic
5. Currency: Prices displayed in Indian Rupees
6. ID Generation: Item IDs generated using timestamp (millisecondsSinceEpoch)

---

## 🎯 State Management (BLoC)

### InventoryBloc

| Event | State |
|-------|-------|
| LoadItems | InventoryLoading → InventoryLoaded |
| AddItem | ItemAdded |
| DeleteItem | InventoryLoaded |

### VoiceSearchBloc

| Event | State |
|-------|-------|
| StartListening | VoiceListening |
| SpeechResult | VoiceListening(text) |
| SearchItem | VoiceSearching → VoiceSearchFound / VoiceSearchNotFound |
| StopListening | VoiceSearchInitial |

---

## 👨‍💻 Developer

uddhav — Flutter Developer 
