class AppRoutes {
  // Nama route (untuk goNamed/pushNamed)
  static const String productsName = 'products';
  static const String productDetailName = 'product-detail';
  static const String profileName = 'profile';
  static const String dataProductName = 'data-product';
  static const String formProductName = 'form-product';
  static const String cartName = 'cart';
  static const String loginName = 'login';
  static const String registerName = 'register';
  static const String checkoutName = 'checkout';

  // Path route (hindari hardcode di banyak tempat)
  static const String rootPath = '/';
  static const String productsPath = '/products';
  static const String productDetailPath = ':productId'; // nested di bawah /products
  static const String profilePath = '/profile';
  static const String dataProductPath = '/data-product';
  static const String formProductPath = '/form-product';
  static const String cartPath = '/cart';
  static const String loginPath = '/login';
  static const String registerPath = '/register';
  static const String checkoutPath = '/checkout';
}
