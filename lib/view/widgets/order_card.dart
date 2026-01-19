import 'package:flutter/material.dart';
import '../../api/order_model.dart';
import '../../helper/app_colors.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:intl/intl.dart';
import '../../helper/text_helper.dart';

class OrderCard extends StatelessWidget {
  final OrderModel order;
  final VoidCallback? onTap;
  final Function(int statusId)? onEditStatus;

  const OrderCard({
    super.key,
    required this.order,
    this.onTap,
    this.onEditStatus,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'طلب #${order.id}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    _buildStatusBadge(order.orderStatusId),
                  ],
                ),
                if (onEditStatus != null) ...[
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: () {
                      _showStatusBottomSheet(context);
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          LucideIcons.pencil,
                          size: 14,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 4),
                        const Text(
                          'تعديل الحالة',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                _buildInfoRow(LucideIcons.mapPin, order.address),
                const SizedBox(height: 8),
                _buildInfoRow(
                  LucideIcons.clock,
                  TextHelper.translateDeliveryTime(order.deliveryTime),
                ),
                const SizedBox(height: 8),
                _buildInfoRow(
                  LucideIcons.calendar,
                  _formatDate(order.createdAt),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    if (order.haveACardGift.toLowerCase() == 'yes')
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.purple.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              LucideIcons.gift,
                              size: 14,
                              color: Colors.purple,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'بطاقة هدية',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.purple,
                              ),
                            ),
                          ],
                        ),
                      ),
                    const Spacer(),
                    Text(
                      TextHelper.translatePaymentMethod(order.paymentMethod),
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.secondaryText,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.secondaryText),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 14, color: AppColors.primaryText),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildStatusBadge(int statusId) {
    // Basic mapping, can be expanded or moved to a utility
    Color color;
    String text;

    switch (statusId) {
      case 1:
        color = Colors.orange;
        text = 'تم إرسال طلبك';
        break;
      case 2:
        color = Colors.blue;
        text = 'تم تأكيد طلبك';
        break;
      case 3:
        color = Colors.purple;
        text = 'جاري تحضير طلبك';
        break;
      case 4:
        color = Colors.indigo;
        text = 'طلبك قيد التوصيل';
        break;
      case 5:
        color = Colors.green;
        text = 'تم إستيلام طلبك';
        break;
      case 6:
        color = Colors.red;
        text = 'تم إلغاء طلبك';
        break;
      default:
        color = Colors.grey;
        text = 'غير محدد';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  String _formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('yyyy-MM-dd HH:mm').format(date);
    } catch (e) {
      return dateStr;
    }
  }

  void _showStatusBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final filters = [
          {'id': 1, 'name': 'تم إرسال طلبك'},
          {'id': 2, 'name': 'تم تأكيد طلبك'},
          {'id': 3, 'name': 'جاري تحضير طلبك'},
          {'id': 4, 'name': 'طلبك قيد التوصيل'},
          {'id': 5, 'name': 'تم إستيلام طلبك'},
          {'id': 6, 'name': 'تم إلغاء طلبك'},
        ];

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'تحديث حالة الطلب',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ...filters.map(
                (filter) => ListTile(
                  title: Text(filter['name'] as String),
                  onTap: () {
                    Navigator.pop(context);
                    if (onEditStatus != null) {
                      onEditStatus!(filter['id'] as int);
                    }
                  },
                  selected: order.orderStatusId == filter['id'],
                  selectedColor: AppColors.primary,
                  trailing: order.orderStatusId == filter['id']
                      ? const Icon(Icons.check, color: AppColors.primary)
                      : null,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
