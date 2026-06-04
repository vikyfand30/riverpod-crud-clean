import '../entities/catalog_item.dart';
import '../repositories/catalog_repository.dart';

class GetCatalogItems {
  final CatalogRepository repository;
  GetCatalogItems(this.repository);

  Future<List<CatalogItem>> call() {
    return repository.getItems();
  }
}
