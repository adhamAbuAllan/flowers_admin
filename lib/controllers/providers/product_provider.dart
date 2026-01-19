import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../api/admin_api.dart';
import '../../api/occasion_model.dart';

// Occasions Provider
final occasionsProvider =
    StateNotifierProvider<OccasionsNotifier, AsyncValue<List<OccasionModel>>>((
      ref,
    ) {
      return OccasionsNotifier();
    });

class OccasionsNotifier extends StateNotifier<AsyncValue<List<OccasionModel>>> {
  final AdminApi _api = AdminApi();

  OccasionsNotifier() : super(const AsyncValue.loading()) {
    fetchOccasions();
  }

  Future<void> fetchOccasions() async {
    state = const AsyncValue.loading();
    try {
      final occasions = await _api.getOccasions();
      state = AsyncValue.data(occasions);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}

// Add Product Provider
final addProductProvider =
    StateNotifierProvider<AddProductNotifier, AsyncValue<void>>((ref) {
      return AddProductNotifier(ref);
    });

class AddProductNotifier extends StateNotifier<AsyncValue<void>> {
  final AdminApi _api = AdminApi();
  final Ref _ref;

  AddProductNotifier(this._ref) : super(const AsyncValue.data(null));

  Future<void> addProductWithOccasion({
    required String name,
    required String description,
    required String price,
    required String imagePath,
    required int occasionId,
    required int priority,
  }) async {
    state = const AsyncValue.loading();
    try {
      // 1. Add Product
      final product = await _api.addProduct(
        name: name,
        description: description,
        price: price,
        imagePath: imagePath,
      );

      // 2. Associate with Occasion
      await _api.addOccasionProduct(
        productId: product.id,
        occasionId: occasionId,
        priority: priority,
      );

      state = const AsyncValue.data(null);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}
