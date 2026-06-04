import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'features/catalog/presentation/pages/catalog_list_page.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Riverpod Catalog CRUD',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.purple),
      home: const CatalogListPage(),
    );
  }
}
