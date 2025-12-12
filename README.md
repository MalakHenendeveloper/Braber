# ✂️ Braber - Barber Booking App

A modern, feature-rich barber booking application built with Flutter, showcasing a stunning **Glassmorphism UI design** with beautiful animations and smooth user experience.

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![License](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)

</div>

---

## 📱 Screenshots

### Onboarding & Authentication
<div align="center">
  <img src="screenshots/onboarding.png" width="250" alt="Onboarding">
  <img src="screenshots/login.png" width="250" alt="Login">
  <img src="screenshots/admin_auth.png" width="250" alt="Admin Authentication">
</div>

### Main Features
<div align="center">
  <img src="screenshots/home.png" width="250" alt="Home">
  <img src="screenshots/services.png" width="250" alt="Services">
  <img src="screenshots/booking.png" width="250" alt="Booking">
</div>

### Admin Dashboard
<div align="center">
  <img src="screenshots/admin_dashboard.png" width="250" alt="Admin Dashboard">
  <img src="screenshots/manage_barbers.png" width="250" alt="Manage Barbers">
  <img src="screenshots/analytics.png" width="250" alt="Analytics">
</div>

---

## ✨ Features

### 🎨 Modern UI/UX
- **Glassmorphism Design**: Beautiful frosted glass effects with backdrop blur
- **Dark Theme**: Stunning gradient backgrounds with vibrant orange accents
- **Smooth Animations**: Micro-interactions and transitions throughout the app using Animate Do and Lottie
- **Responsive Design**: Optimized for all screen sizes using flutter_screenutil
- **Shimmer Loading**: Beautiful loading states for better user experience

### 💈 Core Functionality
- **Service Browsing**: Browse barber services by categories
  - Classic Shaving
  - Hair Washing
  - Beard Trimming
  - Facials
  - Kids Haircutting
  - Hair Cutting
- **Booking System**: Schedule appointments with preferred barbers
- **Real-time Updates**: Live booking status and notifications
- **User Profile**: Manage account settings and booking history

### 👨‍💼 Admin Panel
- **Admin Dashboard**: Comprehensive dashboard with analytics and statistics
- **Barber Management**: Add, edit, and remove barbers from the system
- **Booking Management**: View and manage all customer bookings
- **Analytics Charts**: Visual representation of business data using FL Chart
- **Separate Admin Authentication**: Secure admin login system

### 🔐 Authentication
- **Firebase Auth**: Email/password authentication for users
- **Admin Authentication**: Separate secure authentication for administrators
- **User Management**: Profile creation and management
- **Secure Sessions**: Token-based authentication

---

## 🏗️ Architecture

This project follows **Clean Architecture** principles with separation of concerns:

```
lib/
├── Core/                   # Core utilities and constants
│   ├── injectable/        # Dependency injection configuration
│   ├── Routes/            # Navigation routes
│   ├── sources/           # Images and assets management
│   ├── Theme/             # App theme, colors, and styles
│   └── Widget/            # Reusable core widgets
│
├── data/                   # Data layer
│   ├── model/             # Data models (DTOs)
│   ├── repository/        # Repository implementations
│   └── datasource/        # Remote and local data sources
│
├── domain/                 # Domain layer
│   ├── Repository/        # Repository interfaces
│   └── Usecase/           # Business logic use cases
│
└── ui/                     # Presentation layer
    ├── auth/              # Authentication screens
    │   ├── Admin/         # Admin authentication
    │   └── User/          # User authentication
    ├── Home/              # Home screen with services
    │   ├── Cubit/         # State management
    │   └── widgets/       # Home screen widgets
    ├── Booking/           # Booking management
    ├── AdminPage/         # Admin dashboard
    │   └── ManageBarbers/ # Barber management
    └── oneboarding/       # App introduction
```

### State Management
- **Flutter Bloc (Cubit)**: For efficient state management
- **Dependency Injection**: Using `get_it` and `injectable`

---

## 🛠️ Tech Stack

### Frontend
- **Flutter**: Cross-platform mobile framework (SDK ^3.6.0)
- **Dart**: Programming language
- **flutter_screenutil**: Responsive UI scaling (^5.9.3)
- **flutter_bloc**: State management (^9.0.0)
- **get_it**: Service locator for dependency injection (^8.0.3)
- **injectable**: Code generation for DI (^2.5.0)

### Backend & Services
- **Firebase Core**: Firebase configuration (^3.10.0)
- **Firebase Auth**: User authentication (^5.4.0)
- **Cloud Firestore**: NoSQL database (^5.6.1)

### UI Libraries & Animations
- **animate_do**: Beautiful pre-built animations (^3.3.4)
- **shimmer**: Shimmer loading effects (^3.0.0)
- **lottie**: JSON-based animations (^3.1.3)
- **fl_chart**: Interactive charts for analytics (^0.69.0)

### Additional Tools
- **dartz**: Functional programming (Either) (^0.10.1)
- **build_runner**: Code generation (^2.4.14)
- **injectable_generator**: DI code generation (^2.7.0)

---

## 📦 Installation

### Prerequisites
- Flutter SDK (3.6.0 or higher)
- Dart SDK (3.6.0 or higher)
- Android Studio / VS Code
- Firebase project setup

### Setup Steps

1. **Clone the repository**
```bash
git clone https://github.com/MalakHenendeveloper/Braber.git
cd Braber
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Firebase Configuration**
   - Create a Firebase project at [Firebase Console](https://console.firebase.google.com)
   - Enable Authentication (Email/Password)
   - Create a Firestore Database
   - Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
   - Place them in the appropriate directories:
     - Android: `android/app/google-services.json`
     - iOS: `ios/Runner/GoogleService-Info.plist`

4. **Generate Dependency Injection Code**
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

5. **Run the app**
```bash
flutter run
```

---

## 📋 Dependencies

### Core Dependencies
```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  
  # State Management
  flutter_bloc: ^9.0.0
  
  # Dependency Injection
  get_it: ^8.0.3
  injectable: ^2.5.0
  
  # Responsive Design
  flutter_screenutil: ^5.9.3
  
  # Backend & Database
  firebase_core: ^3.10.0
  firebase_auth: ^5.4.0
  cloud_firestore: ^5.6.1
  
  # Functional Programming
  dartz: ^0.10.1
  
  # Animation & UI Enhancement
  animate_do: ^3.3.4
  shimmer: ^3.0.0
  lottie: ^3.1.3
  
  # Charts & Data Visualization
  fl_chart: ^0.69.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^5.0.0
  build_runner: ^2.4.14
  injectable_generator: ^2.7.0
```

---

## 🎨 Design System

### Color Palette
```dart
Primary: #FA5A00  (Vibrant Orange)
Dark Background: #1A1A2E → #16213E → #0F3460 (Dark Gradient)
Card Background: rgba(255, 255, 255, 0.1) (Glassmorphism)
Text White: #FFFFFF
Text Grey: #B0B0B0
Error: #FF4444
```

### Typography
- **Heading 1**: 32sp, Bold, White
- **Heading 2**: 24sp, Bold, White
- **Heading 3**: 20sp, Semi-Bold, White
- **Body Text**: 16sp, Normal, White
- **Caption**: 14sp, Medium, Grey

### Glassmorphism Style
```dart
- Background: Colors.white.withOpacity(0.1)
- Border: Colors.white.withOpacity(0.2)
- Blur: Backdrop filter with blur effect
- Shadow: Multiple layered shadows for depth
- Border Radius: 20px for cards, 15px for buttons
```

### Animation Timings
- **Fast**: 200ms - For micro-interactions
- **Normal**: 300ms - For standard transitions
- **Slow**: 500ms - For complex animations

---

## 📂 Project Structure

### Key Directories

#### `/lib/Core`
- **injectable**: Dependency injection setup
- **Routes**: App navigation and routing
- **sources**: Image assets management
- **Theme**: App-wide theme, colors, and text styles
- **Widget**: Reusable UI components

#### `/lib/data`
- **model**: Data models and DTOs (Services, Booking, User)
- **repository**: Repository pattern implementations
- **datasource**: Firebase and local data sources

#### `/lib/domain`
- **Repository**: Abstract repository interfaces
- **Usecase**: Business logic use cases

#### `/lib/ui`
- **auth**: Authentication screens (User & Admin)
- **Home**: Home screen with service listings
- **Booking**: Booking creation and management
- **AdminPage**: Admin dashboard and management tools
- **oneboarding**: App introduction screens

---

## 🚀 Features Breakdown

### 1. User Authentication
- Email/Password registration and login
- Secure user session management
- Profile creation and updates
- Password recovery

### 2. Service Discovery
- Browse available barber services
- View service details with images
- Category-based organization
- Beautiful card-based UI with glassmorphism

### 3. Booking System
- Select preferred service
- Choose available time slots
- Book appointment with barber
- View booking history
- Booking status tracking

### 4. Admin Dashboard
- Overview statistics and analytics
- Revenue tracking with charts
- Booking management
- User management
- Business insights

### 5. Barber Management (Admin)
- Add new barbers to the system
- Edit barber information
- Manage barber availability
- View barber performance
- Remove barbers

---

## 🧪 Testing

```bash
# Run unit tests
flutter test

# Run with coverage
flutter test --coverage

# Generate dependency injection code
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## 🔧 Configuration

### Firebase Setup
1. Create a Firebase project
2. Enable Email/Password authentication
3. Create a Firestore database with the following collections:
   - `users`: User profiles
   - `barbers`: Barber information
   - `bookings`: Appointment bookings
   - `services`: Available services

### Firestore Security Rules Example
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    match /barbers/{barberId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null; // Add admin check
    }
    match /bookings/{bookingId} {
      allow read, write: if request.auth != null;
    }
    match /services/{serviceId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null; // Add admin check
    }
  }
}
```

---

## 📱 Supported Platforms
- ✅ Android (API 21+)
- ✅ iOS (iOS 12+)
- ✅ Web (Beta)
- ✅ Windows (Beta)
- ✅ macOS (Beta)
- ✅ Linux (Beta)

---

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

### Coding Standards
- Follow Flutter/Dart style guide
- Use meaningful variable and function names
- Add comments for complex logic
- Maintain clean architecture principles
- Write unit tests for new features

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 👨‍💻 Author

**Malak Henen**
- GitHub: [@MalakHenendeveloper](https://github.com/MalakHenendeveloper)
- LinkedIn: [Malak Henen](https://linkedin.com/in/malak-henen-600a1431a)
- Email: malakhenen92@gmail.com

---

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Firebase for backend services
- The open-source community for amazing packages:
  - flutter_bloc for state management
  - animate_do for beautiful animations
  - fl_chart for data visualization
- All contributors and supporters

---

## 📞 Support

For support, email malakhenen92@gmail.com or open an issue in the repository.

---

## 🗺️ Roadmap

- [ ] Add payment integration for advance booking
- [ ] Implement real-time chat between user and barber
- [ ] Add push notifications for booking reminders
- [ ] Implement rating and review system
- [ ] Add multi-language support
- [ ] Integrate Google Maps for salon location
- [ ] Add loyalty points system
- [ ] Implement dark/light theme toggle

---

<div align="center">

### ⭐ Star this repo if you like it!

Made with ❤️ using Flutter

</div>
