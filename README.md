# catalog_crud_riverpod_clean

Mini CRUD catalog Flutter app dengan clean architecture.

## Run

```bash
flutter pub get
flutter run
```

## Layer

- `domain`: entity, repository contract, use cases
- `data`: repository implementation
- `presentation`: page, state management, widgets

Data masih in-memory supaya fokus belajar arsitektur. Untuk production, ganti `CatalogRepositoryImpl` menjadi API/local database repository.
# riverpod-crud-clean
