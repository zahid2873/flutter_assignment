import 'package:flutter/foundation.dart';
import 'package:flutter_assignment/presentation/home/model/product.dart';
import 'package:flutter_assignment/services/api_service.dart';

class ProductProvider extends ChangeNotifier {
  final _api = ApiService();

  List<Product> allProducts = [];
  bool allLoading = false;

  Future<void> refreshAll() async {
    allProducts = [];
    await fetchAll();
  }

  Future<void> fetchAll() async {
    allLoading = true;

    try {
      final data = await _api.getProducts();
      allProducts = data;
      allLoading = false;
    } catch (e) {
      allLoading = false;
    }

    notifyListeners();
  }
}
