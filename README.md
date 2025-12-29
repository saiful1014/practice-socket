# 💬 Real-Time Chat Application

A full-stack real-time chat application built with **Flutter** (frontend) and **Node.js + Socket.IO** (backend). Features clean architecture, cross-platform support, and modern UI design.

## 🚀 Features

- ✅ Real-time messaging using Socket.IO
- ✅ Cross-platform support (Android, iOS, Web, Desktop)
- ✅ Clean Architecture implementation
- ✅ Message ownership detection (distinguish your messages from others)
- ✅ Modern chat UI with message bubbles
- ✅ Connection status indicator
- ✅ Platform-specific server URL handling

## 📁 Project Structure

```
socket_project/
├── Frontend/          # Flutter application (Clean Architecture)
│   ├── lib/
│   │   ├── core/           # Constants and utilities
│   │   ├── data/           # Data sources and repositories
│   │   ├── domain/         # Entities and repository interfaces
│   │   └── presentation/   # UI, widgets, and state management
│   └── pubspec.yaml
│
└── Server/            # Node.js Socket.IO server
    ├── server.js
    └── package.json
```

## 🛠️ Tech Stack

### Frontend
- **Flutter** - Cross-platform UI framework
- **Provider** - State management
- **socket_io_client** - WebSocket communication

### Backend
- **Node.js** - Runtime environment
- **Express** - Web framework
- **Socket.IO** - Real-time bidirectional communication

## 📋 Prerequisites

- **Flutter SDK** (3.9.0 or higher)
- **Node.js** (14.x or higher)
- **npm** or **yarn**

## 🚀 Getting Started

### 1. Start the Backend Server

```bash
cd Server
npm install
npm start
```

Server will run on `http://localhost:3000`

### 2. Run the Flutter App

```bash
cd Frontend
flutter pub get
flutter run
```

**Platform-specific URLs:**
- **Android Emulator:** Automatically uses `http://10.0.2.2:3000`
- **iOS Simulator:** Automatically uses `http://localhost:3000`
- **Physical Device:** Update server URL in `lib/core/constants/app_constants.dart` to your computer's IP

## 📱 Supported Platforms

- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows
- ✅ macOS
- ✅ Linux

## 🏗️ Architecture

The Flutter app follows **Clean Architecture** principles:

```
┌─────────────────────────────────────┐
│      Presentation Layer             │
│  (UI, Widgets, State Management)    │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│         Domain Layer                │
│  (Entities, Repository Interfaces)  │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│          Data Layer                 │
│ (Models, DataSources, Repositories) │
└─────────────────────────────────────┘
```

## 📖 Documentation

- [Frontend README](Frontend/README.md) - Detailed Flutter app documentation
- [Server Documentation](Server/README.md) - Backend server setup and API

## 🎨 Screenshots

The app features a modern chat interface with:
- Blue message bubbles for your messages (right-aligned)
- Grey message bubbles for others' messages (left-aligned)
- Connection status indicator in the app bar
- Clean, minimalist design

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 License

This project is open source and available under the [MIT License](LICENSE).

## 🐛 Known Issues

- None currently reported

## 💡 Future Enhancements

- [ ] User authentication
- [ ] Private messaging
- [ ] Message persistence (database)
- [ ] File/image sharing
- [ ] Typing indicators
- [ ] Read receipts
- [ ] User profiles with avatars

## 📧 Contact

For questions or support, please open an issue on GitHub.

---

**Built with ❤️ using Flutter and Socket.IO**
