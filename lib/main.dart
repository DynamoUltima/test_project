import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/instance_manager.dart';
import 'package:get/state_manager.dart';
import 'package:test_project/controller/product_controller.dart';
import 'package:test_project/model/product.dart';
import 'package:test_project/repositories/product_repository.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final ProductController productController = Get.put(ProductController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Get.put(ProductController());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
          backgroundColor: Colors.white,
          body: Container(
            padding: const EdgeInsets.all(26.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Popular products',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                    ),
                    Row(
                      children: [
                        OutlinedButton(
                          style: ButtonStyle(
                            shape:
                                MaterialStateProperty.all<RoundedRectangleBorder>(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                          ),
                          onPressed: () {},
                          child: Text('Filter'),
                        ),
                        SizedBox(width: 8.0),
                        OutlinedButton(
                          style: ButtonStyle(
                            shape:
                                MaterialStateProperty.all<RoundedRectangleBorder>(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                          ),
                          onPressed: () {},
                          child: Text('Sort By'),
                        ),
                      ],
                    )
                  ],
                ),
                const SizedBox(height: 16.0),
                Obx(
                  () => Container(
                    margin: const EdgeInsets.only(top: 16.0),
                    height: 800,
                        
                    // color: Colors.grey[300],
                    child: GridView.builder(
                      itemCount: productController.products.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.8,
                        crossAxisSpacing: 8.0,
                        mainAxisSpacing: 8.0,
                      ),
                      itemBuilder: (context, index) {
                        return Obx(
                          ()=> Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  border:
                                      Border.all(color: Colors.grey.shade100)),
                              padding: EdgeInsets.all(8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: ClipRRect(
                                      clipBehavior: Clip.hardEdge,
                                      borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(8),
                                          topRight: Radius.circular(8)),
                                      child: Image.network(
                                        'https://images.unsplash.com/photo-1691096671014-b00e1923d288?q=80&w=1065&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                                        fit: BoxFit.cover,
                                        width: double.infinity,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8.0),
                                  Text(productController.products[index].title.toString(),
                                      style:
                                          TextStyle(fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 4.0),
                                  Row(
                                    mainAxisAlignment:MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('GHS ${productController.products[index].price.toString() }',
                                          style: TextStyle(color: Colors.green)),
                                           Row(
                                             children: [
                                               Text(' ${productController.products[index].ratings.toString()}',
                                                   style: TextStyle(color: Colors.green)),
                                                   SizedBox(width: 4.0),
                                               Icon(Icons.star, color: Colors.yellow, size: 16.0,)
                                             ],
                                           )
                                    ],
                                  ),
                                ],
                              )),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          )
          // This trailing comma makes auto-formatting nicer for build methods.
          )
    ;
  }
}
