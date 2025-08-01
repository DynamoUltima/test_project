import 'package:dio/dio.dart';

import '../model/product.dart';

class ProductRepository {
  final dio = Dio();

  Future<List<Product>> fetchAllProducts() async {
    List products = [];
    List<Product> newProducts = [];
    final response = await dio.get('https://dummyjson.com/products');
    print({'Response  code': response});

    final res = response.data['products'] as List;
    products = res;
    
     for(int i = 0; i < products.length; i++) {
      print({products[i]['title']});
      newProducts.add(Product(price: products[i]['price'], title: products[i]['title'], imageSrc: '',ratings:  products[i]['rating']));

    }

    // print({'Products-----': newProducts[0].title});
    // // if (response.statusCode == 200) { 
    // //   return newProducts;
    // // } else {
    // //   throw Exception('Failed to load products');
    // // }

    return newProducts;
  }
}



    

  

