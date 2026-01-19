import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../controllers/providers/admin_notifier.dart';
import '../../controllers/status/admin_state.dart';
import '../../helper/app_colors.dart';
import '../widgets/order_card.dart';

class HighPriorityOrdersScreen extends ConsumerStatefulWidget {
  const HighPriorityOrdersScreen({super.key});

  @override
  ConsumerState<HighPriorityOrdersScreen> createState() =>
      _HighPriorityOrdersScreenState();
}

class _HighPriorityOrdersScreenState
    extends ConsumerState<HighPriorityOrdersScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(highPriorityOrdersProvider.notifier).fetchOrders(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(highPriorityOrdersProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('الطلبات ذات الأولوية العالية')),
      body: _buildBody(state),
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
            'لا توجد طلبات ذات أولوية عالية حالياً',
            style: TextStyle(fontSize: 16, color: AppColors.secondaryText),
          ),
        );
      }
      return RefreshIndicator(
        onRefresh: () async {
          await ref.read(highPriorityOrdersProvider.notifier).fetchOrders();
        },
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: state.orders.length,
          itemBuilder: (context, index) {
            final order = state.orders[index];
            return OrderCard(order: order);
          },
        ),
      );
    }
    return const SizedBox();
  }
}
