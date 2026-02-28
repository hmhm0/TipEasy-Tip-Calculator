# TipEasy - Tip Calculator & Bill Splitter

![TipEasy Banner](store_assets/feature_graphic_1024x500.png)

**TipEasy** is a premium, minimalist tip calculator and bill splitter designed for modern Android devices. Built with Flutter and Material 3, it offers a fast, reactive experience for splitting checks and calculating tips with absolute precision.

## ✨ Features

- **Real-Time Calculations**: See your total, tip, and per-person breakdown instantly as you type.
- **Smart Bill Splitting**: Split the check among up to 20 people.
- **Advanced Rounding**: Choose between rounding the total bill or the per-person amount for clean, hassle-free payments.
- **Global Currency Support**: Supports major global currencies ($, €, £, ¥, ₹) or uses your system locale automatically.
- **Calculation History**: Automatically logs your calculations locally so you can refer back to them later.
- **Premium Upgrades**: Remove ads and unlock custom tip presets with a simple one-time purchase.
- **Privacy First**: Works 100% offline. No data is ever sent to a server.

## 🛠 Tech Stack

- **Framework**: [Flutter](https://flutter.dev)
- **State Management**: [Riverpod](https://riverpod.dev) (Generator + Annotation)
- **Local Persistence**: [SharedPreferences](https://pub.dev/packages/shared_preferences)
- **Calculations**: Separated into a dedicated, unit-tested Service Layer.
- **Monetization**: Google Mobile Ads (AdMob) & In-App Purchases (IAP).

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.10.x or higher)
- Android Studio / VS Code
- An AdMob account (for Ads)
- A Google Play Console account (for IAP)

### Installation

1. **Clone the repository**:
   ```bash
   git clone https://github.com/YOUR_USERNAME/tip-calculator.git
   cd tip-calculator
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Run Code Generation**:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app**:
   ```bash
   flutter run
   ```

## 🏗 Building for Production

To generate an obfuscated and optimized App Bundle:

```bash
flutter build appbundle --obfuscate --split-debug-info=./debug_info
```

*Note: Ensure you have your `key.properties` and keystore configured in the `android/` folder (these are excluded from this repo for security).*

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

Made with ❤️ by TipEasy Dev
