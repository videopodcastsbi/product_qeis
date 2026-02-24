import 'package:go_router/go_router.dart';
import '../models/product.dart';
import '../pages/home_page.dart';
import '../pages/detail_page.dart';
import '../pages/dataProduct.dart';
import '../pages/profile_page.dart';
import '../pages/error_page.dart';
import '../pages/formProduct.dart';
import '../pages/cart_page.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import '../providers/auth_provider.dart';
import '../pages/login_page.dart';
import '../pages/register_page.dart';
import '../pages/checkout_page.dart';
import 'app_routes.dart';

class AppRouter {
  static GoRouter createRouter(AuthProvider authProvider) {
    return GoRouter(
      initialLocation: AppRoutes.productsPath,
      refreshListenable: authProvider,
      debugLogDiagnostics: true,
      redirect: (context, state) {
        final isAuthenticated = authProvider.isAuthenticated;
        
        // Cek apakah user sedang di halaman login atau register
        final isAuthRoute = state.matchedLocation == AppRoutes.loginPath || 
                           state.matchedLocation == AppRoutes.registerPath;

        // Jika BELUM login dan TIDAK di halaman auth, lempar ke login
        if (!isAuthenticated && !isAuthRoute) {
          return AppRoutes.loginPath;
        }

        // Jika SUDAH login tapi mau ke halaman auth, lempar ke home
        if (isAuthenticated && isAuthRoute) {
          return AppRoutes.productsPath;
        }

        return null; // Tetap di halaman sekarang
      },
      routes: [
        GoRoute(
          path: AppRoutes.rootPath,
          redirect: (context, state) => AppRoutes.productsPath,
        ),
        GoRoute(
          path: AppRoutes.loginPath,
          name: AppRoutes.loginName,
          builder: (context, state) => const LoginPage(),
        ),
        GoRoute(
          path: AppRoutes.registerPath,
          name: AppRoutes.registerName,
          builder: (context, state) => const RegisterPage(),
        ),
        GoRoute(
          path: AppRoutes.productsPath,
          name: AppRoutes.productsName,
          builder: (context, state) => const HomePage(),
          routes: [
            GoRoute(
              path: AppRoutes.productDetailPath,
              name: AppRoutes.productDetailName,
              builder: (context, state) {
                final id = state.pathParameters['productId'] ?? '';
                final productProvider = context.read<ProductProvider>();
                final exists = productProvider.products.any((p) => p.id == id);
                if (!exists) {
                  return const ErrorPage(error: "Produk dengan ID tersebut tidak ditemukan.");
                }
                return DetailPage(productId: id);
              },
            ),
          ],
        ),
        GoRoute(
          path: AppRoutes.profilePath,
          name: AppRoutes.profileName,
          builder: (context, state) => const ProfilePage(),
        ),
        GoRoute(
          path: AppRoutes.dataProductPath,
          name: AppRoutes.dataProductName,
          builder: (context, state) => const DataProductPage(),
        ),
        GoRoute(
          path: AppRoutes.formProductPath,
          name: AppRoutes.formProductName,
          builder: (context, state) {
            final product = state.extra as Product?;
            return FormProductPage(product: product);
          },
        ),
        GoRoute(
          path: AppRoutes.cartPath,
          name: AppRoutes.cartName,
          builder: (context, state) => const CartPage(),
        ),
        GoRoute(
          path: AppRoutes.checkoutPath,
          name: AppRoutes.checkoutName,
          builder: (context, state) => const CheckoutPage(),
        ),
      ],
      errorBuilder: (context, state) => const ErrorPage(),
    );
  }
}


