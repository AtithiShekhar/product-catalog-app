class AppConstants {
  // API
  static const String baseUrl = 'https://fakestoreapi.com';
  static const int connectionTimeout = 30000;
  static const int receiveTimeout = 30000;
  
  // Storage Keys
  static const String keyIsLoggedIn = 'is_logged_in';
  static const String keyUserEmail = 'user_email';
  static const String keyAuthToken = 'auth_token';
  
  // Pagination
  static const int itemsPerPage = 10;
  
  // Mock Credentials
  static const String mockEmail = 'admin@test.com';
  static const String mockPassword = 'Admin@123';
  
  // UI
  static const double defaultPadding = 16.0;
  static const double borderRadius = 12.0;
  static const double cardElevation = 2.0;
}

class AppStrings {
  // App
  static const String appName = 'Product Catalog';
  
  // Auth
  static const String login = 'Login';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String emailHint = 'Enter your email';
  static const String passwordHint = 'Enter your password';
  static const String loginSuccess = 'Login successful!';
  static const String logout = 'Logout';
  
  // Validation
  static const String emailRequired = 'Email is required';
  static const String emailInvalid = 'Please enter a valid email';
  static const String passwordRequired = 'Password is required';
  static const String passwordMinLength = 'Password must be at least 6 characters';
  static const String invalidCredentials = 'Invalid email or password';
  
  // Home
  static const String products = 'Products';
  static const String search = 'Search products...';
  static const String categories = 'Categories';
  static const String allProducts = 'All Products';
  
  // Product
  static const String productDetails = 'Product Details';
  static const String addToCart = 'Add to Cart';
  static const String price = 'Price';
  static const String rating = 'Rating';
  static const String category = 'Category';
  
  // Messages
  static const String loading = 'Loading...';
  static const String noData = 'No products found';
  static const String error = 'Something went wrong';
  static const String noInternet = 'No internet connection';
  static const String retry = 'Retry';
  static const String pullToRefresh = 'Pull to refresh';
}
