import '../../domain/entities/catalog_item.dart';
import '../../domain/repositories/catalog_repository.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  final List<CatalogItem> _items = [
    const CatalogItem(
      id: '1',
      name: 'Kopi Susu Aren',
      description: 'Best seller catalog item.',
      price: 18000,
    ),
    const CatalogItem(
      id: '2',
      name: 'Matcha Latte',
      description: 'Smooth and creamy.',
      price: 22000,
    ),
  ];

  @override
  Future<List<CatalogItem>> getItems() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return List.unmodifiable(_items);
  }

  @override
  Future<void> createItem(CatalogItem item) async {
    await Future<void>.delayed(const Duration(milliseconds: 150));
    _items.add(item);
  }

  @override
  Future<void> updateItem(CatalogItem item) async {
    await Future<void>.delayed(const Duration(milliseconds: 150));
    final index = _items.indexWhere((e) => e.id == item.id);
    if (index == -1) return;
    _items[index] = item;
  }

  @override
  Future<void> deleteItem(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 150));
    _items.removeWhere((e) => e.id == id);
  }
}
