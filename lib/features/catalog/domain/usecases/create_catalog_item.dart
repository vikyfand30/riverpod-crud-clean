import '../entities/catalog_item.dart';
import '../repositories/catalog_repository.dart';

class CreateCatalogItem {
  final CatalogRepository repository;
  CreateCatalogItem(this.repository);

  Future<void> call(CatalogItem item) {
    return repository.createItem(item);
  }
}
