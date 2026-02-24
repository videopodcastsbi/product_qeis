import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import '../providers/cart_provider.dart';
import '../providers/auth_provider.dart';
import '../routes/app_routes.dart';
import '../widgets/product_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late TextEditingController _searchC;

  @override
  void initState() {
    super.initState();
    _searchC = TextEditingController(
      text: context.read<ProductProvider>().searchQuery,
    );
    // Fetch products on initial load
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductProvider>().fetchProducts();
    });
  }

  @override
  void dispose() {
    _searchC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final productProvider = context.watch<ProductProvider>();
    final authProvider = context.watch<AuthProvider>();
    final filtered = productProvider.filteredProducts;
    final userName = authProvider.user?.name ?? "User";

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 180,
            backgroundColor: theme.colorScheme.primary,
            foregroundColor: theme.colorScheme.onPrimary,
            title: const Text("SMK Product App"),
            actions: [
              Consumer<CartProvider>(
                builder: (context, cart, child) => IconButton(
                  onPressed: () => context.pushNamed(AppRoutes.cartName),
                  icon: Badge(
                    label: Text(cart.itemCount.toString()),
                    isLabelVisible: cart.itemCount > 0,
                    child: const Icon(Icons.shopping_cart_outlined),
                  ),
                  tooltip: "Keranjang",
                ),
              ),
              IconButton(
                onPressed: () => context.pushNamed(AppRoutes.profileName),
                icon: const Icon(Icons.account_circle_outlined),
                tooltip: "Profile",
              ),
              const SizedBox(width: 8),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      theme.colorScheme.primary,
                      theme.colorScheme.tertiary,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 56, 16, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Pusat Katalog Produk",
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: theme.colorScheme.onPrimary,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Halo $userName, selamat datang di koleksi produk terbaik kami.",

                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onPrimary.withOpacity(0.9),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
              child: TextField(
                controller: _searchC,
                onChanged: (v) => productProvider.setSearchQuery(v),
                decoration: InputDecoration(
                  hintText: "Cari nama, kategori, atau deskripsi",
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _searchC.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchC.clear();
                            context.read<ProductProvider>().clearSearchQuery();
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: theme.colorScheme.surfaceVariant,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate((context, index) {
                final item = filtered[index];
                return ProductCard(
                  product: item,
                  onTap: () {
                    context.pushNamed(
                      AppRoutes.productDetailName,
                      pathParameters: {'productId': item.id},
                    );
                  },
                );
              }, childCount: filtered.length),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.74,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
