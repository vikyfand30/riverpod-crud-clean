import '../repositories/catalog_repository.dart';

class DeleteCatalogItem {
  final CatalogRepository repository;
  DeleteCatalogItem(this.repository);

  Future<void> call(String id) {
    return repository.deleteItem(id);
  }
}
