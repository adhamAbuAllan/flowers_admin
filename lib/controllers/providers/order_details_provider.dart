import 'package:flaword_admin/api/admin_api.dart';
import 'package:flaword_admin/api/city_model.dart';
import 'package:flaword_admin/api/product_model.dart';
import 'package:flaword_admin/api/user_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../api/gift_card_model.dart';

final orderDetailsProvider = StateNotifierProvider.autoDispose
    .family<OrderDetailsNotifier, AsyncValue<OrderDetailsState>, int>((
      ref,
      id,
    ) {
      return OrderDetailsNotifier();
    });

class OrderDetailsState {
  final UserModel? user;
  final ProductModel? product;
  final CityModel? city;
  final GiftCardModel? giftCard;

  OrderDetailsState({this.user, this.product, this.city, this.giftCard});
}

class OrderDetailsNotifier
    extends StateNotifier<AsyncValue<OrderDetailsState>> {
  final AdminApi _api = AdminApi();

  OrderDetailsNotifier() : super(const AsyncValue.loading());

  Future<void> fetchDetails(
    int userId,
    int productId,
    int cityId,
    int orderId,
    bool hasGiftCard,
  ) async {
    state = const AsyncValue.loading();
    try {
      final user = await _api.getUser(userId);
      final product = await _api.getProduct(productId);
      final city = await _api.getCity(cityId);

      GiftCardModel? giftCard;
      if (hasGiftCard) {
        giftCard = await _api.getGiftCard(orderId);
      }

      state = AsyncValue.data(
        OrderDetailsState(
          user: user,
          product: product,
          city: city,
          giftCard: giftCard,
        ),
      );
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}
