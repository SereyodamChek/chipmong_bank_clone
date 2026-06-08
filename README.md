
<div align="center">
  <img src="https://www.chipmongbank.com/images/logo.png" alt="Chip Mong Bank Logo" width="240"/>
  
  # 🏦 Chip Mong Bank Clone
  
  *A professional Flutter UI replication for academic excellence*
  
  [![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev/)
  [![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev/)
  [![Academic](https://img.shields.io/badge/Academic-Project-FF6B6B?style=for-the-badge)](https://flutter.dev/)
  [![MIT License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
  
  <br/>
  
  <img src="Loading.png" width="70" alt="Loading" />
  <img src="Language.png" width="70" alt="Language Selection" />
  <img src="Phone.png" width="70" alt="Phone Input" />
  <img src="OTP Loading.png" width="70" alt="OTP Verification" />
  <img src="Register.png" width="70" alt="Register" />
  <img src="Login.png" width="70" alt="Login" />
  <img src="Home_Screen.png" width="70" alt="Home Screen" />
  <img src="QRCode.png" width="70" alt="QR Scanner" />
  
  <br/>
  
  ### 👨‍💻 Built by **SereyodamChek (Dom)**
  
  > 🎓 **ACADEMIC DISCLAIMER:** This project was developed **strictly for university assignment and educational purposes only**. It is **not affiliated with, endorsed by, or officially connected to Chip Mong Bank** in any way. All data, UI elements, and flows are **mock/static** and intended solely for learning Flutter development, UI/UX replication, and mobile app architecture.
</div>

---

## 📖 Overview

**Chip Mong Bank Clone** is a **Flutter-based mobile application** that meticulously replicates the user interface and navigation flow of a modern digital banking app.

Created as a university assignment, this project demonstrates mastery of responsive design, state management, form validation, and secure UI patterns — providing a realistic foundation for academic assessment and professional portfolio development.

---

## ✨ Features

| Category | Features |
|:--------:|----------|
| **🏁 Onboarding** | Smooth loading & splash screen with branding |
| **🌍 Localization** | Multi-language UI toggle (Khmer/English) |
| **🔐 Authentication** | Phone input, OTP verification, registration & login flows |
| **🏠 Dashboard** | Balance overview, quick actions & transaction preview |
| **📷 Payments** | Mock QR code scanner interface |
| **📱 Platforms** | Android, iOS, Web, Windows, macOS, Linux |
| **🎨 Design** | Pixel-accurate UI following modern banking standards |

---

## 🛠️ Technology Stack

<div align="center">

| Category | Technology |
|:--------:|:----------:|
| **Framework** | ![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white) |
| **Language** | ![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white) |
| **UI Design** | Material Design 3 |
| **Navigation** | `GoRouter` / `AutoRoute` / `Navigator 2.0` |
| **State Management** | `Riverpod` / `Provider` / `BLoC` / `GetX` |
| **Form Handling** | `flutter_form_builder` / Custom validators |

</div>

---

## 📂 Project Architecture

```
chipmong_bank_clone/
│
├── lib/
│   ├── main.dart              → App entry point & theme configuration
│   ├── core/                  → Constants, routing, utilities, themes
│   ├── features/              → Feature modules
│   │   ├── auth/              → Authentication screens
│   │   ├── home/              → Dashboard & overview
│   │   ├── qr/                → QR scanner & payments
│   │   └── settings/          → App preferences
│   └── shared/                → Reusable components
│       ├── widgets/           → Buttons, inputs, dialogs
│       └── constants/         → App-wide constants
│
├── assets/                    → Icons, fonts, mock data
│
├── Screenshots/               → UI previews
│   ├── Loading.png
│   ├── Language.png
│   ├── Phone.png
│   ├── OTP Loading.png
│   ├── Register.png
│   ├── Login.png
│   ├── Home_Screen.png
│   └── QRCode.png
│
├── android/                   → Android configuration
├── ios/                       → iOS configuration
├── web/                       → Web configuration
├── windows/                   → Windows Desktop
├── macos/                     → macOS Desktop
├── linux/                     → Linux Desktop
├── test/                      → Unit & widget tests
│
├── pubspec.yaml               → Dependencies & metadata
└── README.md                  → Documentation
```

---

## 🚀 Quick Start Guide

### Prerequisites

| Requirement | Version |
|-------------|---------|
| Flutter SDK | 3.x or later |
| Dart SDK | Latest stable |
| IDE | VS Code / Android Studio |
| Git | Latest |

### Installation Steps

**1. Clone the repository**

```bash
git clone https://github.com/SereyodamChek/chipmong_bank_clone.git
cd chipmong_bank_clone
```

**2. Install dependencies**

```bash
flutter pub get
```

**3. Run the application**

```bash
flutter run
```

### Platform-Specific Commands

```bash
flutter run -d chrome      # Web Browser
flutter run -d android     # Android Device/Emulator
flutter run -d ios         # iOS Simulator (macOS only)
flutter run -d windows     # Windows Desktop
flutter run -d macos       # macOS Desktop
flutter run -d linux       # Linux Desktop
```

---

## 🎯 Academic Objectives

| Objective | Description |
|-----------|-------------|
| **📚 Course Requirements** | Fulfill university mobile app development assignment |
| **🔄 UI Replication** | Practice recreating real-world banking interfaces |
| **✅ Form Validation** | Implement secure input validation patterns |
| **🧭 Navigation Flows** | Master complex screen transitions |
| **📊 State Management** | Demonstrate modern state management solutions |
| **🎨 Portfolio Building** | Create a polished academic showcase piece |

---

## 🗺️ Roadmap

### Current Features ✅
- [x] Loading & splash screens
- [x] Language selection (Khmer/English)
- [x] Phone input with validation
- [x] OTP verification flow
- [x] Registration & login forms
- [x] Home dashboard
- [x] QR scanner interface

### Future Enhancements 🚧
- [ ] 🔐 Biometric login simulation
- [ ] 🌐 Mock API integration with `dio`
- [ ] 📊 Transaction history with pagination
- [ ] 🔔 Local notifications for alerts
- [ ] 🌙 Dark mode with persistence
- [ ] 🧪 Comprehensive test coverage
- [ ] 📱 Responsive layout improvements

---

## ⚠️ Important Notice

<div align="center">
  
  | 🎓 Academic Use Only | 🔒 No Real Data | 🚫 Not for Production |
  |:---:|:---:|:---:|
  
  This project is **strictly educational** — all data is mock/static, no real banking APIs or credentials are used. Not intended for commercial deployment or real financial transactions.

</div>

---

## 📫 Connect With Me

<div align="center">
  
[![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/SereyodamChek)
[![Email](https://img.shields.io/badge/Email-D14836?style=for-the-badge&logo=gmail&logoColor=white)](mailto:sereyodamc011@gmail.com)
[![Portfolio](https://img.shields.io/badge/Portfolio-000000?style=for-the-badge&logo=vercel&logoColor=white)](http://www.cheksereyodam.site)

</div>

### Report Issues

🐛 [Open an Issue](https://github.com/SereyodamChek/chipmong_bank_clone/issues)

---

## 📄 License

Distributed under the **MIT License**. See [`LICENSE`](LICENSE) for more information.

---

<div align="center">
  
  ***⭐ Star this repository if you find it helpful for your academic journey! ⭐***
  
  *Built with dedication, clean code, and modern Flutter practices.* 🏦💙
  
  **© 2024 SereyodamChek (Dom) — Academic Project**
  
</div>
