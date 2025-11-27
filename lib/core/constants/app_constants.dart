class AppConstants {
  // API Configuration
  static const String baseUrl = 'http://localhost:8080';
  static const String apiPrefix = '/api';
  
  // API Endpoints
  static const String authEndpoint = '$apiPrefix/auth';
  static const String productsEndpoint = '$apiPrefix/products';
  static const String categoriesEndpoint = '$apiPrefix/categories';
  static const String cartEndpoint = '$apiPrefix/cart';
  static const String ordersEndpoint = '$apiPrefix/orders';
  static const String wishlistEndpoint = '$apiPrefix/wishlist';
  static const String addressesEndpoint = '$apiPrefix/addresses';
  static const String filesEndpoint = '$apiPrefix/files';
  static const String usersEndpoint = '$apiPrefix/users';
  
  // Storage Keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userKey = 'user';
  static const String onboardingKey = 'onboarding_completed';
  static const String rememberMeKey = 'remember_me';
  
  // Pagination
  static const int defaultPageSize = 10;
  static const int gridPageSize = 20;
  
  // Timeouts
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  
  // Validation
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 100;
  static const int minNameLength = 2;
  static const int maxNameLength = 100;
  static const int maxPhoneLength = 20;
  
  // Image
  static const int maxImageSizeInBytes = 5 * 1024 * 1024; // 5MB
  static const List<String> supportedImageFormats = ['jpg', 'jpeg', 'png'];
  
  // UI
  static const double gridSpacing = 8.0;
  static const double cardElevation = 2.0;
  static const double borderRadius = 12.0;
  static const int maxCartQuantity = 99;
  
  // Debounce
  static const Duration searchDebounce = Duration(milliseconds: 500);
}
