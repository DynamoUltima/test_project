
import 'package:get/state_manager.dart';
import 'package:test_project/model/product.dart';
import 'package:test_project/repositories/product_repository.dart';

class ProductController extends GetxController {
  var products = <Product>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  void fetchProducts() async {
    products.value = await ProductRepository().fetchAllProducts();
  }
}