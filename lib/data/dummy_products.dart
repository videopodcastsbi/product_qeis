import '../models/product.dart';

const List<Product> dummyProducts = [
  Product(
    id: "p1",
    productCode: "KBD-001",
    name: "Keyboard Mechanical Aurora",
    category: "Aksesoris",
    unit: "Pcs",
    stockQuantity: 50,
    minimumStock: 10,
    price: 349000,
    description:
        "Keyboard mechanical dengan switch empuk, backlight RGB, dan build quality kokoh.",
    manufacturer: "Aurora Tech",
    expiredDate: "2030-12-31",
    isBpjsCovered: false,
    isActive: true,
    imageUrl: "https://loremflickr.com/800/600/keyboard,mechanical/all?lock=1",
  ),
  Product(
    id: "p2",
    productCode: "MS-002",
    name: "Mouse Wireless Pro",
    category: "Aksesoris",
    unit: "Pcs",
    stockQuantity: 100,
    minimumStock: 20,
    price: 179000,
    description:
        "Mouse wireless responsif dengan baterai awet, nyaman digenggam, dan sensor stabil.",
    manufacturer: "LogiTech",
    expiredDate: "2030-12-31",
    isBpjsCovered: false,
    isActive: true,
    imageUrl: "https://loremflickr.com/800/600/mouse,tech/all?lock=2",
  ),
];
