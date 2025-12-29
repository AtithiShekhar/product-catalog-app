# Architecture Documentation

## MVVM Architecture Overview

This project implements the **Model-View-ViewModel (MVVM)** architectural pattern, providing clear separation of concerns and making the codebase maintainable and testable.

## Architecture Layers

### 1. Presentation Layer (View + ViewModel)

#### View (UI Components)
- **Location**: `lib/presentation/screens/` and `lib/presentation/widgets/`
- **Responsibility**: Display UI and handle user interactions
- **Examples**:
  - `LoginScreen` - Authentication UI
  - `HomeScreen` - Product listing UI
  - `ProductDetailScreen` - Product details UI
  - `ProductCard` - Reusable product card widget

**Key Principles**:
- Views should be dumb - no business logic
- Views observe ViewModels for state changes
- Views trigger ViewModel methods on user actions
- Use `Consumer` or `context.watch()` to listen to state changes

#### ViewModel (Business Logic)
- **Location**: `lib/presentation/viewmodels/`
- **Responsibility**: Business logic, state management, and data transformation
- **Examples**:
  - `AuthViewModel` - Authentication logic and state
  - `ProductViewModel` - Product listing, filtering, and search logic

**Key Principles**:
- ViewModels extend `ChangeNotifier`
- Expose state and methods to Views
- Call Repository methods for data
- Transform data for UI consumption
- Handle loading, error, and success states
- No direct UI dependencies (no BuildContext, widgets, etc.)

**ViewModel Structure**:
```dart
class ProductViewModel extends ChangeNotifier {
  // Dependencies
  final ProductRepository _repository;
  
  // State
  ProductState _state = ProductState.initial;
  List<Product> _products = [];
  String? _errorMessage;
  
  // Getters
  ProductState get state => _state;
  List<Product> get products => _products;
  
  // Methods
  Future<void> loadProducts() async {
    _state = ProductState.loading;
    notifyListeners();
    
    try {
      _products = await _repository.getProducts();
      _state = ProductState.loaded;
    } catch (e) {
      _state = ProductState.error;
      _errorMessage = e.toString();
    }
    notifyListeners();
  }
}
```

### 2. Data Layer

#### Models
- **Location**: `lib/data/models/`
- **Responsibility**: Data structures and serialization
- **Examples**:
  - `Product` - Product entity
  - `User` - User entity
  - `Rating` - Rating entity

**Key Principles**:
- Immutable data classes
- Use `Equatable` for value equality
- Include `fromJson` and `toJson` for serialization
- No business logic in models

#### Repositories
- **Location**: `lib/data/repositories/`
- **Responsibility**: Abstract data sources and provide clean API for data access
- **Examples**:
  - `ProductRepository` - Product data operations
  - `AuthRepository` - Authentication data operations

**Key Principles**:
- Single responsibility - one repository per domain entity
- Abstract the data source (API, local storage, etc.)
- Handle data transformation between API and Models
- Throw meaningful exceptions
- No UI-related code

**Repository Structure**:
```dart
class ProductRepository {
  final DioClient _dioClient;
  
  ProductRepository(this._dioClient);
  
  Future<List<Product>> getProducts() async {
    try {
      final response = await _dioClient.get('/products');
      return (response.data as List)
          .map((json) => Product.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to load products: $e');
    }
  }
}
```

### 3. Core Layer

#### Constants
- **Location**: `lib/core/constants/`
- **Responsibility**: App-wide constants and strings
- **Examples**: API URLs, storage keys, mock credentials

#### Theme
- **Location**: `lib/core/theme/`
- **Responsibility**: App styling and theming
- **Features**: Colors, text styles, component themes

#### Network
- **Location**: `lib/core/network/`
- **Responsibility**: HTTP client configuration
- **Examples**: Dio client with interceptors

#### Utils
- **Location**: `lib/core/utils/`
- **Responsibility**: Utility functions
- **Examples**: Validators, formatters, helpers

### 4. Services Layer

- **Location**: `lib/services/`
- **Responsibility**: Platform services and cross-cutting concerns
- **Examples**:
  - `StorageService` - SharedPreferences wrapper
  - Could include: Analytics, Logging, Push Notifications, etc.

## State Management with Provider

### Why Provider?

1. **Officially recommended** by Flutter team
2. **Simple and intuitive** API
3. **Good performance** with minimal rebuilds
4. **Type-safe** dependency injection
5. **Well-documented** and widely adopted
6. **Easy to test** with mocking

### Provider Setup

#### 1. Dependency Injection (main.dart)
```dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(
      create: (_) => AuthViewModel(authRepository),
    ),
    ChangeNotifierProvider(
      create: (_) => ProductViewModel(productRepository),
    ),
  ],
  child: MaterialApp(...),
)
```

#### 2. Accessing ViewModels

**Reading (triggers rebuild)**:
```dart
// Using Consumer
Consumer<ProductViewModel>(
  builder: (context, viewModel, child) {
    return Text(viewModel.state.toString());
  },
)

// Using context.watch
final viewModel = context.watch<ProductViewModel>();
```

**Calling methods (no rebuild)**:
```dart
// Using context.read
context.read<ProductViewModel>().loadProducts();

// Using Provider.of
Provider.of<ProductViewModel>(context, listen: false).loadProducts();
```

## Data Flow

```
User Action → View → ViewModel → Repository → API/Storage
                ↓         ↓
            notifyListeners()
                ↓
            UI Update (Consumer rebuilds)
```

### Example Flow: Loading Products

1. **User opens HomeScreen**
2. **View** calls `productViewModel.loadProducts()`
3. **ViewModel** sets state to `loading`, calls `notifyListeners()`
4. **View** rebuilds showing loading indicator
5. **ViewModel** calls `productRepository.getProducts()`
6. **Repository** makes API call via DioClient
7. **Repository** transforms JSON to Product models
8. **ViewModel** receives products, sets state to `loaded`
9. **ViewModel** calls `notifyListeners()`
10. **View** rebuilds showing product list

## Error Handling Strategy

### ViewModel Level
- Catch exceptions from repositories
- Set error state
- Store error message
- Notify listeners

### Repository Level
- Catch network/parsing errors
- Throw meaningful exceptions with context
- Don't expose implementation details

### View Level
- Show error UI states
- Provide retry actions
- Display user-friendly messages

## Testing Strategy

### Unit Tests (ViewModels)
- Test state transitions
- Test business logic
- Mock repositories
- Verify method calls
- Check error handling

**Example**:
```dart
test('login with valid credentials should succeed', () async {
  when(mockAuthRepository.login(email, password))
      .thenAnswer((_) async => mockUser);
  
  final result = await authViewModel.login(email, password);
  
  expect(result, isTrue);
  expect(authViewModel.state, AuthState.authenticated);
  verify(mockAuthRepository.login(email, password)).called(1);
});
```

### Widget Tests (Future Enhancement)
- Test UI components
- Test user interactions
- Test navigation
- Test form validations

### Integration Tests (Future Enhancement)
- End-to-end user flows
- API integration testing

## Design Decisions

### 1. Why MVVM over other patterns?

**Alternatives Considered**:
- **MVC**: Tight coupling between View and Controller
- **MVP**: Requires explicit View interface
- **Clean Architecture**: Too complex for this scope
- **Bloc**: More boilerplate than needed

**Why MVVM**:
- ✅ Clear separation of concerns
- ✅ Easy to understand and implement
- ✅ Works naturally with Provider
- ✅ ViewModels are easily testable
- ✅ No circular dependencies
- ✅ Scales well for medium apps

### 2. Why Provider over other state management?

**Alternatives Considered**:
- **Bloc**: More boilerplate, steeper learning curve
- **Riverpod**: Newer, less community resources
- **GetX**: Service locator pattern, testing concerns
- **Redux**: Too much boilerplate

**Why Provider**:
- ✅ Flutter team recommended
- ✅ Simple and intuitive
- ✅ Great with MVVM
- ✅ Easy to test
- ✅ Good documentation

### 3. Why Dio over http package?

- ✅ Interceptors for logging/auth
- ✅ Better error handling
- ✅ Request cancellation
- ✅ File upload/download support
- ✅ More features out of the box

### 4. File/Folder Structure

**Organized by feature AND layer**:
- Easy to navigate
- Clear responsibility
- Scales with team size
- Easy to find related files

## Best Practices Implemented

1. ✅ **Dependency Injection**: All dependencies injected through constructors
2. ✅ **Single Responsibility**: Each class has one clear purpose
3. ✅ **Immutable Models**: Using `const` constructors and `Equatable`
4. ✅ **Null Safety**: Fully null-safe codebase
5. ✅ **Error Handling**: Comprehensive error handling at all layers
6. ✅ **Type Safety**: Strong typing throughout
7. ✅ **Code Reusability**: Reusable widgets and utilities
8. ✅ **Separation of Concerns**: Clear layer boundaries
9. ✅ **Testability**: Easy to mock and test
10. ✅ **Documentation**: Well-documented code

## Future Enhancements

1. **Repository Pattern Extension**
   - Add caching layer
   - Implement offline-first strategy
   - Add data synchronization

2. **Advanced State Management**
   - Add undo/redo functionality
   - Implement optimistic updates
   - Add state persistence

3. **Testing**
   - Add widget tests
   - Add integration tests
   - Achieve 80%+ code coverage

4. **Architecture**
   - Consider UseCase layer for complex business logic
   - Add domain layer if needed
   - Implement event bus for cross-feature communication

---

This architecture provides a solid foundation that's:
- ✅ Maintainable
- ✅ Testable
- ✅ Scalable
- ✅ Easy to understand
- ✅ Industry-standard
