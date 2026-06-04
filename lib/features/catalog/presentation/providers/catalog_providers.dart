import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/catalog_repository_impl.dart';
import '../../domain/entities/catalog_item.dart';
import '../../domain/repositories/catalog_repository.dart';
import '../../domain/usecases/create_catalog_item.dart';
import '../../domain/usecases/delete_catalog_item.dart';
import '../../domain/usecases/get_catalog_items.dart';
import '../../domain/usecases/update_catalog_item.dart';

final catalogRepositoryProvider = Provider<CatalogRepository>((ref) {
  return CatalogRepositoryImpl();
});

final getCatalogItemsProvider = Provider<GetCatalogItems>((ref) {
  return GetCatalogItems(ref.read(catalogRepositoryProvider));
});

final createCatalogItemProvider = Provider<CreateCatalogItem>((ref) {
  return CreateCatalogItem(ref.read(catalogRepositoryProvider));
});

final updateCatalogItemProvider = Provider<UpdateCatalogItem>((ref) {
  return UpdateCatalogItem(ref.read(catalogRepositoryProvider));
});

final deleteCatalogItemProvider = Provider<DeleteCatalogItem>((ref) {
  return DeleteCatalogItem(ref.read(catalogRepositoryProvider));
});

final catalogControllerProvider =
    AsyncNotifierProvider<CatalogController, List<CatalogItem>>(
  CatalogController.new,
);

class CatalogController extends AsyncNotifier<List<CatalogItem>> {
  @override
  Future<List<CatalogItem>> build() async {
    return ref.read(getCatalogItemsProvider)();
  }

  Future<void> addItem(CatalogItem item) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(createCatalogItemProvider)(item);
      return ref.read(getCatalogItemsProvider)();
    });
  }

  Future<void> editItem(CatalogItem item) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(updateCatalogItemProvider)(item);
      return ref.read(getCatalogItemsProvider)();
    });
  }

  Future<void> removeItem(String id) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(deleteCatalogItemProvider)(id);
      return ref.read(getCatalogItemsProvider)();
    });
  }
}
