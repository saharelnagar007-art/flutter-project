import 'package:flutter/material.dart';

class AppConstants {
  // App Information
  static const String appName = 'Flutter Shopping App';
  static const String appVersion = '1.0.0';
  
  // Colors
  static const Color primaryColor = Colors.blueAccent;
  static const Color secondaryColor = Colors.green;
  static const Color accentColor = Colors.indigo;
  static const Color errorColor = Colors.red;
  static const Color successColor = Colors.green;
  
  // Dimensions
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double borderRadius = 12.0;
  static const double cardElevation = 4.0;
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 300);
  static const Duration mediumAnimation = Duration(milliseconds: 500);
  static const Duration longAnimation = Duration(milliseconds: 1000);
  
  // Text Styles
  static const TextStyle headingStyle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    fontFamily: 'Suwannaphum',
  );
  
  static const TextStyle subheadingStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    fontFamily: 'Suwannaphum',
  );
  
  static const TextStyle bodyStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
  );
  
  static const TextStyle captionStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: Colors.grey,
  );
  
  // Validation
  static const int minPasswordLength = 6;
  static const int minNameLength = 2;
  
  // Network
  static const Duration networkTimeout = Duration(seconds: 30);
  
  // Image URLs (for demo purposes)
  static const String placeholderImageUrl = 'https://via.placeholder.com/300x200';
  
  // Error Messages
  static const String networkErrorMessage = 'Network error occurred. Please try again.';
  static const String genericErrorMessage = 'Something went wrong. Please try again.';
  
  // Success Messages
  static const String accountCreatedMessage = 'Account created successfully!';
  static const String signInSuccessMessage = 'Welcome back!';
  
  // Feature Flags
  static const bool enableAnalytics = false;
  static const bool enableCrashReporting = false;
  static const bool enableDebugMode = true;
}

class AppStrings {
  // Common
  static const String loading = 'Loading...';
  static const String retry = 'Retry';
  static const String cancel = 'Cancel';
  static const String ok = 'OK';
  static const String yes = 'Yes';
  static const String no = 'No';
  
  // Navigation
  static const String back = 'Back';
  static const String next = 'Next';
  static const String skip = 'Skip';
  static const String done = 'Done';
  
  // Shopping
  static const String addToCart = 'Add to Cart';
  static const String removeFromCart = 'Remove from Cart';
  static const String viewCart = 'View Cart';
  static const String checkout = 'Checkout';
  static const String continueShopping = 'Continue Shopping';
  
  // User Actions
  static const String save = 'Save';
  static const String edit = 'Edit';
  static const String delete = 'Delete';
  static const String share = 'Share';
  static const String favorite = 'Favorite';
  static const String unfavorite = 'Unfavorite';
}

class AppImages {
  static const String logoPath = 'assets/images/logo.png';
  static const String placeholderPath = 'assets/images/placeholder.png';
  static const String localImagePath = 'assets/images/local_image.png';
}

class AppRoutes {
  static const String welcome = '/';
  static const String signUp = '/signup';
  static const String signIn = '/signin';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String cart = '/cart';
  static const String productDetails = '/product-details';
  static const String settings = '/settings';
}

