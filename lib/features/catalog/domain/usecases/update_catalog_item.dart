import '../entities/catalog_item.dart';
import '../repositories/catalog_repository.dart';

class UpdateCatalogItem {
  final CatalogRepository repository;
  UpdateCatalogItem(this.repository);

  Future<void> call(CatalogItem item) {
    return repository.updateItem(item);
  }
}
