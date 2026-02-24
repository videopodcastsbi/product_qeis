import 'package:flutter/material.dart';
import 'package:smk_product_app/data/dummy_kurir.dart';
import 'package:smk_product_app/data/dummy_metode.dart';
import 'package:smk_product_app/models/kurir.dart';
import 'package:smk_product_app/models/metode.dart';

class CheckoutProvider with ChangeNotifier {
  List<Kurir> _couriers = [];
  List<MetodeBayar> _paymentMethods = [];
  
  Kurir? _selectedKurir;
  MetodeBayar? _selectedMetode;
  
  bool _isLoading = false;

  List<Kurir> get couriers => _couriers;
  List<MetodeBayar> get paymentMethods => _paymentMethods;
  Kurir? get selectedKurir => _selectedKurir;
  MetodeBayar? get selectedMetode => _selectedMetode;
  bool get isLoading => _isLoading;

  CheckoutProvider() {
    _loadData();
  }

  void _loadData() {
    // Simulate loading data if needed, or just load directly
    _couriers = dummyKurir;
    _paymentMethods = dummyMetode;
    
    // Set default selection if desired, or leave null
    if (_couriers.isNotEmpty) {
      _selectedKurir = _couriers[0];
    }
    if (_paymentMethods.isNotEmpty) {
      _selectedMetode = _paymentMethods[0];
    }
    notifyListeners();
  }

  void setKurir(Kurir? kurir) {
    _selectedKurir = kurir;
    notifyListeners();
  }

  void setMetode(MetodeBayar? metode) {
    _selectedMetode = metode;
    notifyListeners();
  }

  // Helper to calculate total including shipping
  // Assuming you pass the cart subtotal here
  int calculateTotal(int subtotal) {
    int shippingCost = _selectedKurir?.harga ?? 0;
    return subtotal + shippingCost;
  }

  Future<bool> processCheckout() async {
    _isLoading = true;
    notifyListeners();

    // Simulate network delay for processing
    await Future.delayed(const Duration(seconds: 2));

    _isLoading = false;
    notifyListeners();

    return true; // Return true if success
  }
}
