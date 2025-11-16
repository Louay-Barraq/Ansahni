# Ansahni

A Flutter mobile application for facility discovery, reviews, and recommendations. Ansahni helps users discover local facilities like cafes, restaurants, hotels, and gas stations, read and write reviews, and get personalized suggestions based on their location.

## 📱 Features

- **Facility Discovery**: Browse and search various facility categories (cafes, restaurants, hotels, gas stations)
- **Social Reviews**: Read and write detailed reviews with emoji-based rating system
- **Location-Based Suggestions**: Get personalized facility recommendations based on your location
- **Social Feed**: Follow other users and see their reviews and posts in your feed
- **User Profiles**: Track your reviews, followers, and following
- **Advanced Filtering**: Filter posts by type and facilities by category
- **Modern UI**: Clean, intuitive interface with consistent design language

## 🚀 Getting Started

### Prerequisites

Before running this project, make sure you have the following installed:

- **Flutter SDK** (version 3.8.1 or higher)
- **Dart SDK** (included with Flutter)
- **Android Studio** or **VS Code** with Flutter extensions
- **Android SDK** (for Android development)
- **Xcode** (for iOS development - macOS only)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/your-username/ansahni.git
   cd ansahni
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Check Flutter setup**
   ```bash
   flutter doctor
   ```
   Make sure all required components are properly installed.

4. **Run the application**
   
   **For Android:**
   ```bash
   flutter run
   ```
   
   **For iOS (macOS only):**
   ```bash
   flutter run -d ios
   ```
   
   **For Web:**
   ```bash
   flutter run -d web-server
   ```
   
   **For Desktop (Windows/macOS/Linux):**
   ```bash
   flutter run -d windows    # Windows
   flutter run -d macos      # macOS  
   flutter run -d linux      # Linux
   ```

### Build for Production

**Android APK:**
```bash
flutter build apk --release
```

**Android App Bundle:**
```bash
flutter build appbundle --release
```

**iOS:**
```bash
flutter build ios --release
```

## 🛠 Tech Stack

- **Flutter** - Cross-platform mobile framework
- **Dart** - Programming language
- **Provider** - State management
- **Percent Indicator** - Progress indicators

## 📋 Current Status

This is the frontend-only version of the Ansahni application. The app currently uses mock data and local state management.

## 🔮 Future Improvements

- **Backend Integration**: Implement REST API or GraphQL backend for:
  - User authentication and authorization
  - Real-time data synchronization
  - Cloud storage for reviews and media
  - Push notifications
  
- **Enhanced Features**:
  - Real-time chat between users
  - Photo/video uploads for reviews
  - Advanced search with geolocation
  - Offline mode support
  - Multi-language support (Arabic, French, English)
  
- **Platform Integration**:
  - Google Maps integration for navigation
  - Social media sharing
  - Payment integration for premium features
  
- **Performance & Security**:
  - Data encryption
  - Rate limiting
  - Caching strategies
  - Performance optimization

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request. For major changes, please open an issue first to discuss what you would like to change.

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 📞 Support

If you have any questions or need support, please open an issue on GitHub.

---

**Note**: This project is currently in development and uses mock data. The backend implementation is planned for future releases.
