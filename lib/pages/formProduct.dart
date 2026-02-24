import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/product_provider.dart';

class FormProductPage extends StatefulWidget {
  final Product? product;

  const FormProductPage({super.key, this.product});

  @override
  State<FormProductPage> createState() => _FormProductPageState();
}

class _FormProductPageState extends State<FormProductPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _productCodeController;
  late TextEditingController _categoryController;
  late TextEditingController _unitController;
  late TextEditingController _stockQuantityController;
  late TextEditingController _minimumStockController;
  late TextEditingController _priceController;
  late TextEditingController _descriptionController;
  late TextEditingController _manufacturerController;
  late TextEditingController _expiredDateController;
  late TextEditingController _imageUrlController;
  bool _isBpjsCovered = false;
  bool _isActive = true;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.product?.name ?? '');
    _productCodeController = TextEditingController(
      text: widget.product?.productCode ?? '',
    );
    _categoryController = TextEditingController(
      text: widget.product?.category ?? '',
    );
    _unitController = TextEditingController(
      text: widget.product?.unit ?? 'Pcs',
    );
    _stockQuantityController = TextEditingController(
      text: widget.product?.stockQuantity.toString() ?? '0',
    );
    _minimumStockController = TextEditingController(
      text: widget.product?.minimumStock.toString() ?? '0',
    );
    _priceController = TextEditingController(
      text: widget.product?.price.toString() ?? '',
    );
    _descriptionController = TextEditingController(
      text: widget.product?.description ?? '',
    );
    _manufacturerController = TextEditingController(
      text: widget.product?.manufacturer ?? '',
    );
    _expiredDateController = TextEditingController(
      text: widget.product?.expiredDate ?? '',
    );
    _imageUrlController = TextEditingController(
      text: widget.product?.imageUrl ?? '',
    );
    _isBpjsCovered = widget.product?.isBpjsCovered ?? false;
    _isActive = widget.product?.isActive ?? true;

    _imageUrlController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _nameController.dispose();
    _productCodeController.dispose();
    _categoryController.dispose();
    _unitController.dispose();
    _stockQuantityController.dispose();
    _minimumStockController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _manufacturerController.dispose();
    _expiredDateController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  void _saveForm() async {
    if (_formKey.currentState!.validate()) {
      final productProvider = context.read<ProductProvider>();
      final isEdit = widget.product != null;

      final product = Product(
        id: isEdit ? widget.product!.id : productProvider.nextId,
        productCode: _productCodeController.text,
        name: _nameController.text,
        category: _categoryController.text,
        unit: _unitController.text,
        stockQuantity: int.tryParse(_stockQuantityController.text) ?? 0,
        minimumStock: int.tryParse(_minimumStockController.text) ?? 0,
        price: int.tryParse(_priceController.text) ?? 0,
        description: _descriptionController.text,
        manufacturer: _manufacturerController.text,
        expiredDate: _expiredDateController.text,
        isBpjsCovered: _isBpjsCovered,
        isActive: _isActive,
        imageUrl: _imageUrlController.text.isEmpty
            ? null
            : _imageUrlController.text,
      );

      bool success;
      if (isEdit) {
        success = await productProvider.updateProduct(product);
      } else {
        success = await productProvider.addProduct(product);
      }

      if (success && mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(isEdit ? "Produk diperbarui" : "Produk ditambahkan"),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.product != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Produk' : 'Tambah Produk Baru'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                isEdit ? "Perbarui Detail Produk" : "Masukkan Informasi Produk",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              _buildImagePreview(),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _productCodeController,
                      label: 'Kode Produk',
                      icon: Icons.qr_code,
                      validator: (value) =>
                          value?.isEmpty ?? true ? 'Wajib diisi' : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildTextField(
                      controller: _unitController,
                      label: 'Satuan (Unit)',
                      icon: Icons.inventory_2_outlined,
                      validator: (value) =>
                          value?.isEmpty ?? true ? 'Wajib diisi' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildTextField(
                controller: _nameController,
                label: 'Nama Produk',
                icon: Icons.shopping_bag_outlined,
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _categoryController,
                      label: 'Kategori',
                      icon: Icons.category_outlined,
                      validator: (value) =>
                          value?.isEmpty ?? true ? 'Wajib diisi' : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildTextField(
                      controller: _priceController,
                      label: 'Harga',
                      icon: Icons.payments_outlined,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value?.isEmpty ?? true) return 'Wajib diisi';
                        if (int.tryParse(value!) == null) return 'Tidak valid';
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _stockQuantityController,
                      label: 'Stok Saat Ini',
                      icon: Icons.storage,
                      keyboardType: TextInputType.number,
                      validator: (value) => int.tryParse(value ?? '') == null
                          ? 'Wajib angka'
                          : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildTextField(
                      controller: _minimumStockController,
                      label: 'Stok Minimum',
                      icon: Icons.warning_amber_outlined,
                      keyboardType: TextInputType.number,
                      validator: (value) => int.tryParse(value ?? '') == null
                          ? 'Wajib angka'
                          : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildTextField(
                controller: _manufacturerController,
                label: 'Produsen/Manufacturer',
                icon: Icons.factory_outlined,
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              _buildTextField(
                controller: _expiredDateController,
                label: 'Tanggal Kadaluarsa (YYYY-MM-DD)',
                icon: Icons.event_busy,
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              _buildTextField(
                controller: _imageUrlController,
                label: 'URL Gambar',
                icon: Icons.link,
              ),
              const SizedBox(height: 16),
              _buildTextField(
                controller: _descriptionController,
                label: 'Deskripsi',
                icon: Icons.description_outlined,
                maxLines: 3,
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                title: const Text("Tersedia untuk BPJS"),
                value: _isBpjsCovered,
                onChanged: (val) => setState(() => _isBpjsCovered = val),
              ),
              SwitchListTile(
                title: const Text("Status Aktif"),
                value: _isActive,
                onChanged: (val) => setState(() => _isActive = val),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _saveForm,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  isEdit ? 'SIMPAN PERUBAHAN' : 'TAMBAH PRODUK',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImagePreview() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: _imageUrlController.text.isNotEmpty
            ? Image.network(
                _imageUrlController.text,
                fit: BoxFit.cover,
                errorBuilder: (ctx, err, st) => const Icon(
                  Icons.broken_image,
                  size: 50,
                  color: Colors.grey,
                ),
              )
            : const Center(
                child: Text(
                  "Preview Gambar",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.grey.shade50,
      ),
      validator: validator,
    );
  }
}
