import 'package:get/get.dart';
import '../services/api_service.dart';
import '../models/product.dart';
import 'auth_controller.dart';

import 'package:get/get.dart';

class ProductController extends GetxController {
  var products = <Product>[].obs;
  var isLoading = false.obs;
  @override
  void onInit() {
    super.onInit();
    fetchProduct();
  }

  ///Fetching all products
  void fetchProduct() async {
    isLoading(true);
    try {
      var token = Get.find<AuthController>().token.value;
      var data = await ApiService.getProducts(token);
      products.assignAll(data.map((item) => Product.fromJson(item)).toList());
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch products: $e');
    } finally {
      isLoading(false);
    }
  }

  /// Add product
  Future<void> addProduct(String name, double price, String description) async {
    try {
      var token = Get.find<AuthController>().token.value;
      await ApiService.addProduct(token, {
        'name': name,
        'price': price,
        'description': description,
      });
      Get.snackbar('Succes', 'Product Added Successfully');
      fetchProduct(); // refresh list
    } catch (e) {
      Get.snackbar('Error', 'Failed to add product : $e');
    }
  }

  /// Update Product
  Future<void> updateProduct(
    int id,
    String name,
    double price,
    String description,
  ) async {
    try {
      var token = Get.find<AuthController>().token.value;
      await ApiService.updateProduct(token, id, {
        'name': name,
        'price': price,
        'description': description,
      });
      Get.snackbar('Success', 'Product updated successfully');
      fetchProduct(); // Refresh list
    } catch (e) {
      Get.snackbar('Error', 'Failed to update product: $e');
    }
  }

  /// Delete product
  Future<void> deleteProduct(int id) async {
    try {
      var token = Get.find<AuthController>().token.value;
      await ApiService.deleteProduct(token, id);
      Get.snackbar('Success', 'Product deleted successfully');
      fetchProduct(); // Refresh list
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete product: $e');
    }
  }
}
