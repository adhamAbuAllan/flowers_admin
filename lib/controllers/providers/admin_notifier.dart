import 'package:flutter_riverpod/legacy.dart';
import '../../api/admin_api.dart';
import '../status/admin_state.dart';

final highPriorityOrdersProvider =
    StateNotifierProvider<HighPriorityOrdersNotifier, AdminState>((ref) {
      return HighPriorityOrdersNotifier();
    });

class HighPriorityOrdersNotifier extends StateNotifier<AdminState> {
  final AdminApi _api = AdminApi();

  HighPriorityOrdersNotifier() : super(AdminInitial());

  Future<void> fetchOrders() async {
    state = AdminLoading();
    try {
      final orders = await _api.getHighPriorityOrders();
      state = AdminSuccess(orders);
    } catch (e) {
      state = AdminError(e.toString());
    }
  }
}

final allHighPriorityOrdersProvider =
    StateNotifierProvider<AllHighPriorityOrdersNotifier, AdminState>((ref) {
      return AllHighPriorityOrdersNotifier();
    });

class AllHighPriorityOrdersNotifier extends StateNotifier<AdminState> {
  final AdminApi _api = AdminApi();

  AllHighPriorityOrdersNotifier() : super(AdminInitial());

  Future<void> fetchOrders() async {
    state = AdminLoading();
    try {
      final orders = await _api.getAllHighPriorityOrders();
      state = AdminSuccess(orders);
    } catch (e) {
      state = AdminError(e.toString());
    }
  }
}

final ordersMostNearbyDateProvider =
    StateNotifierProvider<OrdersMostNearbyDateNotifier, AdminState>((ref) {
      return OrdersMostNearbyDateNotifier();
    });

class OrdersMostNearbyDateNotifier extends StateNotifier<AdminState> {
  final AdminApi _api = AdminApi();

  OrdersMostNearbyDateNotifier() : super(AdminInitial());

  Future<void> fetchOrders() async {
    state = AdminLoading();
    try {
      final orders = await _api.getOrdersMostNearbyDate();
      state = AdminSuccess(orders);
    } catch (e) {
      state = AdminError(e.toString());
    }
  }
}

final ordersByStatusProvider =
    StateNotifierProvider<OrdersByStatusNotifier, AdminState>((ref) {
      return OrdersByStatusNotifier();
    });

class OrdersByStatusNotifier extends StateNotifier<AdminState> {
  final AdminApi _api = AdminApi();
  int _currentStatusId = 1;

  OrdersByStatusNotifier() : super(AdminInitial());

  Future<void> fetchOrders(int statusId) async {
    _currentStatusId = statusId;
    state = AdminLoading();
    try {
      final orders = await _api.getOrdersByStatus(statusId);
      state = AdminSuccess(orders);
    } catch (e) {
      state = AdminError(e.toString());
    }
  }

  int get currentStatusId => _currentStatusId;

  Future<void> updateStatus(int orderId, int newStatusId) async {
    // Optimistic update or just refresh
    try {
      final success = await _api.updateOrderStatus(orderId, newStatusId);
      if (success) {
        // Refresh the list as the order might move to another status
        fetchOrders(_currentStatusId);
      }
    } catch (e) {
      // Handle error, maybe show snackbar
    }
  }
}
