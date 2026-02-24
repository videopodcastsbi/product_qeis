import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:smk_product_app/providers/checkout_provider.dart';
import 'package:smk_product_app/providers/cart_provider.dart';
import 'package:smk_product_app/models/kurir.dart';
import 'package:smk_product_app/models/metode.dart';
import 'package:smk_product_app/routes/app_routes.dart';
import 'package:smk_product_app/utils/currency_formatter.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<CheckoutProvider, CartProvider>(
      builder: (context, checkout, cart, child) {
        final subtotal = cart.totalAmount;
        final shippingCost = checkout.selectedKurir?.harga ?? 0;
        final total = subtotal + shippingCost;
        final colorScheme = Theme.of(context).colorScheme;

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'Checkout',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded),
              onPressed: () => context.pop(),
            ),
          ),
          body: checkout.isLoading
              ? Center(
                  child: CircularProgressIndicator(color: colorScheme.primary),
                )
              : Stack(
                  children: [
                    SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Shipping Form Section
                            _buildSectionHeader(
                              context,
                              icon: Icons.location_on_outlined,
                              title: 'Alamat Pengiriman',
                            ),
                            const SizedBox(height: 12),
                            _buildShippingForm(context),

                            const SizedBox(height: 24),

                            // Courier Selection Section
                            _buildSectionHeader(
                              context,
                              icon: Icons.local_shipping_outlined,
                              title: 'Pilih Kurir',
                            ),
                            const SizedBox(height: 12),
                            _buildCourierSelection(context, checkout),

                            const SizedBox(height: 24),

                            // Payment Method Section
                            _buildSectionHeader(
                              context,
                              icon: Icons.payment_outlined,
                              title: 'Metode Pembayaran',
                            ),
                            const SizedBox(height: 12),
                            _buildPaymentSelection(context, checkout),

                            const SizedBox(height: 24),

                            // Order Summary
                            _buildSectionHeader(
                              context,
                              icon: Icons.receipt_long_outlined,
                              title: 'Ringkasan Pesanan',
                            ),
                            const SizedBox(height: 12),
                            _buildOrderSummary(
                              context,
                              cart,
                              subtotal,
                              shippingCost,
                              total,
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Bottom Action Bar
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: _buildBottomBar(context, total, checkout),
                    ),
                  ],
                ),
        );
      },
    );
  }

  Widget _buildSectionHeader(
    BuildContext context, {
    required IconData icon,
    required String title,
  }) {
    return Row(
      children: [
        Icon(icon, color: Theme.of(context).colorScheme.primary, size: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildShippingForm(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildTextField(
            controller: _nameController,
            label: 'Nama Penerima',
            icon: Icons.person_outline,
            validator: (v) => v!.isEmpty ? 'Nama wajib diisi' : null,
          ),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _phoneController,
            label: 'No. Handphone',
            icon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
            validator: (v) => v!.isEmpty ? 'No. HP wajib diisi' : null,
          ),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _addressController,
            label: 'Alamat Lengkap',
            icon: Icons.home_outlined,
            maxLines: 3,
            validator: (v) => v!.isEmpty ? 'Alamat wajib diisi' : null,
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF6D28D9), width: 2),
        ),
        filled: true,
        fillColor: Colors.grey.shade50,
      ),
    );
  }

  Widget _buildCourierSelection(
    BuildContext context,
    CheckoutProvider checkout,
  ) {
    return Column(
      children: checkout.couriers.map((kurir) {
        final isSelected = checkout.selectedKurir?.id == kurir.id;
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFF6D28D9).withOpacity(0.05)
                : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected
                  ? const Color(0xFF6D28D9)
                  : Colors.grey.shade200,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: RadioListTile<Kurir>(
            value: kurir,
            groupValue: checkout.selectedKurir,
            onChanged: (val) => checkout.setKurir(val),
            activeColor: const Color(0xFF6D28D9),
            title: Text(
              kurir.nama,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(
              '${kurir.estimasi} • ${kurir.harga.toRupiah()}',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
            ),
            secondary: Icon(
              Icons.local_shipping,
              color: isSelected ? const Color(0xFF6D28D9) : Colors.grey,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 4,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPaymentSelection(
    BuildContext context,
    CheckoutProvider checkout,
  ) {
    return SizedBox(
      height: 140,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: checkout.paymentMethods.length,
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final metode = checkout.paymentMethods[index];
          final isSelected = checkout.selectedMetode?.id == metode.id;

          return InkWell(
            onTap: () => checkout.setMetode(metode),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              width: 120,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF6D28D9).withOpacity(0.05)
                    : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFF6D28D9)
                      : Colors.grey.shade200,
                  width: isSelected ? 2 : 1,
                ),
                boxShadow: isSelected
                    ? []
                    : [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Image.network(
                      metode.imageUrl,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const Icon(
                        Icons.image_not_supported_outlined,
                        size: 40,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    metode.nama,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: isSelected
                          ? const Color(0xFF6D28D9)
                          : Colors.black87,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildOrderSummary(
    BuildContext context,
    CartProvider cart,
    num subtotal,
    num shippingCost,
    num total,
  ) {
    // Limit displayed items to 3 for brevity if needed, or show all
    final itemsToShow = cart.items.values.toList();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          ...itemsToShow.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      image:
                          (item.product.imageUrl != null &&
                              item.product.imageUrl!.isNotEmpty)
                          ? DecorationImage(
                              image: NetworkImage(item.product.imageUrl!),
                              fit: BoxFit.cover,
                            )
                          : null,
                      color: Colors.grey.shade100,
                    ),
                    child:
                        (item.product.imageUrl == null ||
                            item.product.imageUrl!.isEmpty)
                        ? const Center(
                            child: Icon(Icons.image_outlined, size: 20),
                          )
                        : null,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.product.name,
                          style: const TextStyle(fontWeight: FontWeight.w500),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          '${item.quantity} x ${item.product.price.toRupiah()}',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    (item.product.price * item.quantity).toRupiah(),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
          const Divider(height: 24),
          _summaryRow('Subtotal Produk', subtotal.toRupiah()),
          const SizedBox(height: 8),
          _summaryRow('Ongkos Kirim', shippingCost.toRupiah()),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1, thickness: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Pembayaran',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text(
                total.toRupiah(),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Color(0xFF6D28D9),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildBottomBar(
    BuildContext context,
    num total,
    CheckoutProvider checkout,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Total Tagihan',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  Text(
                    total.toRupiah(),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF6D28D9),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            ElevatedButton(
              onPressed: () async {
                if (_formKey.currentState!.validate()) {
                  if (checkout.selectedKurir == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Silakan pilih kurir pengiriman'),
                      ),
                    );
                    return;
                  }
                  if (checkout.selectedMetode == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Silakan pilih metode pembayaran'),
                      ),
                    );
                    return;
                  }

                  // Process checkout
                  // Process checkout
                  final success = await checkout.processCheckout();

                  if (!context.mounted) return;

                  if (success) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Transaksi Berhasil Disimpan!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                    // Navigate back to home or clear cart
                    context.read<CartProvider>().clear();
                    context.go(AppRoutes.productsPath);
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6D28D9),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Simpan Transaksi',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
