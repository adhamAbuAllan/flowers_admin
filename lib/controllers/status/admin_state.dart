import '../../api/order_model.dart';

abstract class AdminState {}

class AdminInitial extends AdminState {}

class AdminLoading extends AdminState {}

class AdminSuccess extends AdminState {
  final List<OrderModel> orders;
  AdminSuccess(this.orders);
}

class AdminError extends AdminState {
  final String message;
  AdminError(this.message);
}
