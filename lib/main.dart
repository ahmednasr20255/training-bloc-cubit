import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'products/cubit/product_cubit.dart';
import 'products/repositories/product_repository.dart';
import 'products/pages/products_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Counter Cubit Training',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // Provide ProductCubit above ProductsPage so the UI can access it.
      // ProductsPage automatically calls fetchProducts() when the Cubit is created.
      home: BlocProvider(
        create: (_) => ProductCubit(ProductRepository())..fetchProducts(),
        child: const ProductsPage(),
      ),
    );
  }
}
