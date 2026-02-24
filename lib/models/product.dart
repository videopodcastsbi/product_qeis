class Product {
  final String id;
  final String productCode;
  final String name;
  final String category;
  final String unit;
  final int stockQuantity;
  final int minimumStock;
  final int
  price; // Changed to int to match original requirement, but fromJson handles num
  final String description;
  final String manufacturer;
  final String expiredDate;
  final bool isBpjsCovered;
  final bool isActive;
  final String? imageUrl;

  const Product({
    required this.id,
    required this.productCode,
    required this.name,
    required this.category,
    required this.unit,
    required this.stockQuantity,
    required this.minimumStock,
    required this.price,
    required this.description,
    required this.manufacturer,
    required this.expiredDate,
    required this.isBpjsCovered,
    required this.isActive,
    this.imageUrl,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id']?.toString() ?? '',
      productCode: json['product_code'] ?? '',
      name: json['name'] ?? json['product_name'] ?? '',
      category: json['category'] ?? '',
      unit: json['unit'] ?? 'Pcs',
      stockQuantity: json['stock_quantity'] ?? 0,
      minimumStock: json['minimum_stock'] ?? 0,
      price: (json['price'] as num?)?.toInt() ?? 0,
      description: json['description'] ?? '',
      manufacturer: json['manufacturer'] ?? '',
      expiredDate: json['expired_date'] ?? '',
      isBpjsCovered: json['is_bpjs_covered'] ?? false,
      isActive: json['is_active'] ?? true,
      imageUrl: json['image'] ?? json['image_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'category': category,
      'price': price,
      'description': description,
      'image': imageUrl,
      // Keeping other fields for local compatibility if needed,
      // but API only uses the ones above.
      'product_code': productCode,
      'unit': unit,
      'stock_quantity': stockQuantity,
      'minimum_stock': minimumStock,
      'manufacturer': manufacturer,
      'expired_date': expiredDate,
      'is_bpjs_covered': isBpjsCovered,
      'is_active': isActive,
    };
  }
}
