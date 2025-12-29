# 📱 Flutter Chat Frontend

A modern, real-time chat application built with Flutter following Clean Architecture principles.

## 🏗️ Architecture

This app implements **Clean Architecture** with clear separation of concerns:

### Layer Structure

```
lib/
├── core/
│   └── constants/
│       └── app_constants.dart          # Platform-specific URLs, configs
│
├── domain/                              # Business Logic Layer
│   ├── entities/
│   │   └── message.dart                # Pure Dart entity
│   └── repositories/
│       └── chat_repository.dart        # Repository interface
│
├── data/                                # Data Layer
│   ├── models/
│   │   └── message_model.dart          # Data model with JSON serialization
│   ├── datasources/
│   │   └── socket_remote_datasource.dart  # Socket.IO implementation
│   └── repositories/
│       └── chat_repository_impl.dart   # Repository implementation
│
└── presentation/                        # Presentation Layer
    ├── providers/
    │   └── chat_provider.dart          # State management (Provider)
    ├── widgets/
    │   ├── message_bubble.dart         # Message UI component
    │   └── chat_input.dart             # Input field component
    └── pages/
        └── chat_page.dart              # Main chat screen
```

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  socket_io_client: ^3.1.3    # WebSocket communication
  provider: ^6.1.1             # State management
```

## 🚀 Getting Started

### Installation

```bash
# Install dependencies
flutter pub get

# Run on your device/emulator
flutter run
```

### Platform-Specific Setup

#### Android Emulator
No additional setup needed. The app automatically uses `http://10.0.2.2:3000`

#### iOS Simulator
No additional setup needed. The app automatically uses `http://localhost:3000`

#### Physical Device
1. Find your computer's IP address:
   ```bash
   # macOS/Linux
   ifconfig | grep "inet " | grep -v 127.0.0.1
   
   # Windows
   ipconfig
   ```

2. Update `lib/core/constants/app_constants.dart`:
   ```dart
   static String get serverUrl => 'http://YOUR_IP:3000';
   ```

3. Ensure your device is on the same WiFi network as your computer

## 🎯 Features

### Implemented
- ✅ Real-time messaging
- ✅ Message ownership detection (your messages vs others)
- ✅ Connection status indicator
- ✅ Modern chat bubble UI
- ✅ Cross-platform support
- ✅ Clean architecture
- ✅ State management with Provider

### UI Components

#### Message Bubble
- **Your messages:** Right-aligned, blue background, white text
- **Others' messages:** Left-aligned, grey background, dark text
- Rounded corners, max width 70% of screen

#### Connection Status
- Green dot + "Connected" when online
- Red dot + "Disconnected" when offline
- Displayed in app bar

## 🔧 Configuration

### Server URL
Edit `lib/core/constants/app_constants.dart`:

```dart
class AppConstants {
  static String get serverUrl => Platform.isAndroid 
      ? 'http://10.0.2.2:3000'      // Android emulator
      : 'http://localhost:3000';     // iOS simulator
}
```

### Socket.IO Options
Modify in `app_constants.dart`:

```dart
static const List<String> transports = ['websocket'];
static const bool autoConnect = false;
```

## 🧪 Testing

```bash
# Run unit tests
flutter test

# Run integration tests
flutter test integration_test
```

## 🏃 Running

```bash
# Development mode
flutter run

# Release mode (Android)
flutter run --release

# Specific device
flutter run -d <device_id>

# List available devices
flutter devices
```

## 📱 Build

### Android APK
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## 🎨 Customization

### Change Message Colors
Edit `lib/presentation/widgets/message_bubble.dart`:

```dart
color: message.isMine ? Colors.blue[600] : Colors.grey[300],
```

### Modify Chat UI
Main chat screen: `lib/presentation/pages/chat_page.dart`

## 🐛 Troubleshooting

### Connection Timeout
- Ensure server is running on `http://localhost:3000`
- Check firewall settings
- Verify correct IP address for physical devices

### Hot Reload Issues
After major changes, use hot restart:
```bash
# Press 'R' in terminal, or
flutter run
```

### Platform Detection
The app automatically detects Android/iOS and uses the correct URL. No manual configuration needed for emulators/simulators.

## 📚 Learn More

- [Flutter Documentation](https://docs.flutter.dev/)
- [Provider Package](https://pub.dev/packages/provider)
- [Socket.IO Client](https://pub.dev/packages/socket_io_client)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)

## 🔄 State Management Flow

```
User Action → ChatProvider → Repository → DataSource → Socket.IO
                    ↓
              Update UI ← Stream ← Repository ← DataSource ← Socket.IO
```

## 📝 Code Quality

- ✅ Clean Architecture principles
- ✅ SOLID principles
- ✅ Separation of concerns
- ✅ Dependency injection
- ✅ Testable code structure

---

**Made with Flutter 💙**
