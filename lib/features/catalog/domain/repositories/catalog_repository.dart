import '../entities/catalog_item.dart';

abstract class CatalogRepository {
  Future<List<CatalogItem>> getItems();
  Future<void> createItem(CatalogItem item);
  Future<void> updateItem(CatalogItem item);
  Future<void> deleteItem(String id);
}
