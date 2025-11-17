class AppConstants {
  static const String appName = 'E-Shop';
  static const String appVersion = '1.0.0';
  
  // Collection names
  static const String usersCollection = 'users';
  static const String productsCollection = 'products';
  static const String categoriesCollection = 'categories';
  static const String ordersCollection = 'orders';
  static const String cartCollection = 'cart';
  static const String reviewsCollection = 'reviews';
  static const String addressesCollection = 'addresses';
  
  // Storage paths
  static const String productImagesPath = 'products';
  static const String userImagesPath = 'users';
  
  // Shared preferences keys
  static const String themeKey = 'theme_mode';
  static const String userIdKey = 'user_id';
  static const String isFirstTimeKey = 'is_first_time';
  
  // Pagination
  static const int productsPerPage = 20;
  static const int ordersPerPage = 10;
  
  // Order status
  static const String orderPending = 'pending';
  static const String orderProcessing = 'processing';
  static const String orderShipped = 'shipped';
  static const String orderDelivered = 'delivered';
  static const String orderCancelled = 'cancelled';
  
  // Payment methods
  static const String paymentCOD = 'Cash on Delivery';
  static const String paymentCard = 'Credit/Debit Card';
  static const String paymentUPI = 'UPI';
  static const String paymentWallet = 'Wallet';
}
