# Product Catalog App

A professional Flutter mobile application demonstrating clean MVVM architecture, state management with Provider, REST API integration, and modern UI/UX design.

## 📱 Features

### Core Functionality
- ✅ **Mock Authentication** - Secure login with validation and session management
- ✅ **Product Catalog** - Browse products with pagination and pull-to-refresh
- ✅ **Category Filtering** - Filter products by categories
- ✅ **Search** - Real-time product search functionality
- ✅ **Product Details** - Detailed product view with hero animations
- ✅ **State Management** - Efficient state management using Provider
- ✅ **Error Handling** - Graceful handling of loading, empty, and error states

### Technical Highlights
- 🏗️ **MVVM Architecture** - Clean separation of concerns
- 🎨 **Professional UI** - Modern, polished interface with Material Design 3
- 🔄 **API Integration** - RESTful API consumption using Dio
- 💾 **Local Storage** - Session persistence with SharedPreferences
- ✨ **Animations** - Smooth transitions and hero animations
- 🧪 **Unit Tests** - Comprehensive ViewModel testing
- 📱 **Responsive Design** - Works seamlessly on different screen sizes

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio / VS Code with Flutter extensions
- Git

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/yourusername/product_catalog_app.git
cd product_catalog_app
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
# For Android
flutter run

# For iOS (macOS only)
flutter run -d ios

# For specific device
flutter devices  # List available devices
flutter run -d <device-id>
```

4. **Run tests**
```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage

# Generate mocks (if needed)
flutter pub run build_runner build
```

## 📋 Demo Credentials

Use these credentials to login:
- **Email**: admin@test.com
- **Password**: Admin@123

## 🏗️ Project Architecture

The app follows **MVVM (Model-View-ViewModel)** architecture with clear separation of layers:

```
lib/
├── core/
│   ├── constants/       # App constants and strings
│   ├── network/         # Dio client configuration
│   ├── theme/          # App theme and styling
│   └── utils/          # Utility functions and validators
├── data/
│   ├── models/         # Data models
│   └── repositories/   # Data repositories
├── presentation/
│   ├── screens/        # UI screens
│   ├── viewmodels/     # Business logic (ViewModels)
│   └── widgets/        # Reusable widgets
└── services/           # Services (Storage, etc.)
```

### Architecture Layers

1. **Presentation Layer** - UI components and ViewModels
   - Screens (Views)
   - ViewModels (Business Logic)
   - Reusable Widgets

2. **Data Layer** - Data management
   - Models (Data structures)
   - Repositories (Data sources abstraction)

3. **Core Layer** - Shared utilities
   - Constants
   - Theme
   - Network configuration
   - Validators

4. **Services Layer** - Platform services
   - Storage Service
   - Other platform-specific services

## 🛠️ Tech Stack

| Category | Technology |
|----------|-----------|
| **Framework** | Flutter 3.x |
| **Language** | Dart 3.x |
| **State Management** | Provider |
| **Architecture** | MVVM |
| **HTTP Client** | Dio |
| **Local Storage** | SharedPreferences |
| **Image Caching** | CachedNetworkImage |
| **Testing** | flutter_test, Mockito |
| **API** | [Fake Store API](https://fakestoreapi.com/) |

## 📦 Dependencies

### Production Dependencies
```yaml
provider: ^6.1.1              # State management
dio: ^5.4.0                   # HTTP client
shared_preferences: ^2.2.2    # Local storage
cached_network_image: ^3.3.1  # Image caching
shimmer: ^3.0.0              # Loading effect
connectivity_plus: ^5.0.2     # Network connectivity
intl: ^0.19.0                # Internationalization
equatable: ^2.0.5            # Value equality
```

### Development Dependencies
```yaml
flutter_test: SDK
flutter_lints: ^3.0.0
mockito: ^5.4.4
build_runner: ^2.4.7
```

## 🎯 Key Implementation Details

### State Management
- **Provider** for dependency injection and state management
- **ChangeNotifier** for ViewModels
- Clean separation between UI and business logic

### API Integration
- Centralized Dio client with interceptors
- Proper error handling and timeout configuration
- Response parsing and model mapping

### Form Validation
- Email validation with regex
- Password strength validation
- Real-time error feedback

### Session Management
- Persistent login state
- Automatic session check on app launch
- Secure logout functionality

## 📸 Screenshots


### Login Screen
<img src="Screenshots/Screenshot 2025-12-29 203432.png" width="250">

*Professional login with form validation and demo credentials*

### Product Catalog
<img src="Screenshots/Screenshot 2025-12-29 203541.png" width="250">
<img src="Screenshots/Screenshot 2025-12-29 203554.png" width="250">

*Product listing with search, category filters, and pull-to-refresh*

### Product Details
<img src="Screenshots/Screenshot 2025-12-29 203741.png" width="250">

*Detailed product view with hero animations and rating display*

### Additional Features
<img src="Screenshots/Screenshot 2025-12-29 203751.png" width="250">

*Smooth navigation and professional UI*

## 🧪 Testing

The project includes unit tests for ViewModels:

```bash
# Run tests
flutter test

# Run with coverage
flutter test --coverage

# View coverage report
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

### Test Coverage
- ✅ AuthViewModel - Login, Logout, Session management
- ✅ ProductViewModel (can be extended)
- Mock repositories using Mockito

## 🔧 Configuration

### API Configuration
The app uses the [Fake Store API](https://fakestoreapi.com/). Base URL is configured in:
```dart
lib/core/constants/app_constants.dart
```

### Theme Customization
Theme colors and styles can be modified in:
```dart
lib/core/theme/app_theme.dart
```

## 📱 Platform Support

- ✅ Android
- ✅ iOS (requires macOS for building)
- ⚠️ **Note**: This project was developed on Windows. iOS build has not been tested but follows Flutter best practices for cross-platform compatibility.

## 🚨 Known Limitations

1. **iOS Testing**: Unable to test on iOS Simulator (Windows environment)
2. **Mock Authentication**: Uses hardcoded credentials (not production-ready)
3. **Network Errors**: Basic error handling (can be enhanced)

## 🔮 Future Enhancements

- [ ] Add shopping cart functionality
- [ ] Implement favorites/wishlist
- [ ] Add user profile screen
- [ ] Implement real authentication API
- [ ] Add product sorting options
- [ ] Implement offline mode with local caching
- [ ] Add more comprehensive tests
- [ ] Implement CI/CD pipeline

## 👨‍💻 Development Environment

- **Flutter Version**: 3.x (Stable Channel)
- **Dart Version**: 3.x
- **Platform**: Windows 11
- **IDE**: VS Code / Android Studio
- **State Management**: Provider

## 📝 Code Quality

- ✅ Follows Flutter style guide
- ✅ Proper naming conventions
- ✅ Modular and reusable code
- ✅ Commented where necessary
- ✅ Error handling implemented
- ✅ Null safety enabled

## 🤝 Contributing

This is an assessment project, but feedback and suggestions are welcome!

## 📄 License

This project is created for assessment purposes.

## 📧 Contact

For any queries regarding this project, please reach out through the HR team.

---

**Assessment Submission Checklist:**
- ✅ Clean MVVM architecture implemented
- ✅ Provider state management
- ✅ Mock authentication with validation
- ✅ API integration with Dio
- ✅ Product listing with pagination
- ✅ Product detail screen with navigation
- ✅ Form validation
- ✅ Error and loading states
- ✅ Pull-to-refresh functionality
- ✅ Search and filter features
- ✅ Unit tests for ViewModels
- ✅ Professional UI/UX
- ✅ Proper folder structure
- ✅ Comprehensive README
- ✅ No build errors

