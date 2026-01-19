import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../controllers/providers/admin_notifier.dart';
import '../../controllers/status/admin_state.dart';
import '../../helper/app_colors.dart';
import '../widgets/order_card.dart';
import 'order_details_screen.dart';

class OrdersByStatusScreen extends ConsumerStatefulWidget {
  const OrdersByStatusScreen({super.key});

  @override
  ConsumerState<OrdersByStatusScreen> createState() =>
      _OrdersByStatusScreenState();
}

class _OrdersByStatusScreenState extends ConsumerState<OrdersByStatusScreen> {
  final List<Map<String, dynamic>> _statusFilters = [
    {'id': 1, 'name': 'تم إرسال طلبك'},
    {'id': 2, 'name': 'تم تأكيد طلبك'},
    {'id': 3, 'name': 'جاري تحضير طلبك'},
    {'id': 4, 'name': 'طلبك قيد التوصيل'},
    {'id': 5, 'name': 'تم إستيلام طلبك'},
    {'id': 6, 'name': 'تم إلغاء طلبك'},
  ];

  int _selectedStatusId = 1;

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref
          .read(ordersByStatusProvider.notifier)
          .fetchOrders(_selectedStatusId),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(ordersByStatusProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('الطلبات حسب الحالة')),
      body: Column(
        children: [
          _buildFilterList(),
          Expanded(child: _buildBody(state)),
        ],
      ),
    );
  }

  Widget _buildFilterList() {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: _statusFilters.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final filter = _statusFilters[index];
          final bool isSelected = filter['id'] == _selectedStatusId;
          return ChoiceChip(
            label: Text(
              filter['name'],
              style: TextStyle(
                color: isSelected ? Colors.white : AppColors.primaryText,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            selected: isSelected,
            onSelected: (bool selected) {
              if (selected) {
                setState(() {
                  _selectedStatusId = filter['id'];
                });
                ref
                    .read(ordersByStatusProvider.notifier)
                    .fetchOrders(_selectedStatusId);
              }
            },
            selectedColor: AppColors.primary,
            backgroundColor: AppColors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(
                color: isSelected ? Colors.transparent : AppColors.border,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBody(AdminState state) {
    if (state is AdminLoading) {
      return const Center(child: CircularProgressIndicator());
    } else if (state is AdminError) {
      return Center(child: Text('Error: ${state.message}'));
    } else if (state is AdminSuccess) {
      if (state.orders.isEmpty) {
        return const Center(
          child: Text(
            'لا توجد طلبات بهذه الحالة',
            style: TextStyle(fontSize: 16, color: AppColors.secondaryText),
          ),
        );
      }
      return RefreshIndicator(
        onRefresh: () async {
          await ref
              .read(ordersByStatusProvider.notifier)
              .fetchOrders(_selectedStatusId);
        },
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: state.orders.length,
          itemBuilder: (context, index) {
            final order = state.orders[index];
            return OrderCard(
              order: order,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => OrderDetailsScreen(order: order),
                  ),
                );
              },
              onEditStatus: (newStatusId) {
                ref
                    .read(ordersByStatusProvider.notifier)
                    .updateStatus(order.id, newStatusId)
                    .then((_) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('تم تحديث الحالة بنجاح')),
                      );
                    });
              },
            );
          },
        ),
      );
    }
    return const SizedBox();
  }
}
