import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../controllers/status/admin_state.dart';
import '../../helper/app_colors.dart';
import '../widgets/order_card.dart';
import '../orders/order_details_screen.dart';

class GenericOrdersScreen extends ConsumerStatefulWidget {
  final String title;
  final StateNotifierProvider<StateNotifier<AdminState>, AdminState> provider;
  final Future<void> Function(WidgetRef ref) fetchFunction;

  const GenericOrdersScreen({
    super.key,
    required this.title,
    required this.provider,
    required this.fetchFunction,
  });

  @override
  ConsumerState<GenericOrdersScreen> createState() =>
      _GenericOrdersScreenState();
}

class _GenericOrdersScreenState extends ConsumerState<GenericOrdersScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => widget.fetchFunction(ref));
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(widget.provider);

    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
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
            'لا توجد طلبات حالياً',
            style: TextStyle(fontSize: 16, color: AppColors.secondaryText),
          ),
        );
      }
      return RefreshIndicator(
        onRefresh: () async {
          await widget.fetchFunction(ref);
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
            );
          },
        ),
      );
    }
    return const SizedBox();
  }
}
