import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../api/order_model.dart';
import '../../controllers/providers/order_details_provider.dart';
import '../../helper/app_colors.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../api/api_constants.dart';
import 'package:intl/intl.dart';
import '../../helper/text_helper.dart';

class OrderDetailsScreen extends ConsumerStatefulWidget {
  final OrderModel order;

  const OrderDetailsScreen({super.key, required this.order});

  @override
  ConsumerState<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends ConsumerState<OrderDetailsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref
          .read(orderDetailsProvider(widget.order.id).notifier)
          .fetchDetails(
            widget.order.userId,
            widget.order.productId,
            widget.order.cityId,
            widget.order.id,
            widget.order.haveACardGift.toLowerCase() == 'yes',
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(orderDetailsProvider(widget.order.id));

    return Scaffold(
      appBar: AppBar(title: Text('تفاصيل الطلب #${widget.order.id}')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('معلومات التوصيل'),
            const SizedBox(height: 12),
            _buildInfoCard([
              _buildInfoRow(
                LucideIcons.mapPin,
                'العنوان',
                widget.order.address,
              ),
              _buildInfoRow(
                LucideIcons.clock,
                'وقت التوصيل',
                TextHelper.translateDeliveryTime(widget.order.deliveryTime),
              ),
              _buildInfoRow(
                LucideIcons.calendar,
                'تاريخ الإنشاء',
                _formatDate(widget.order.createdAt),
              ),
              _buildInfoRow(
                LucideIcons.creditCard,
                'طريقة الدفع',
                TextHelper.translatePaymentMethod(widget.order.paymentMethod),
              ),
              // City details will be loaded async, but for now we put order data
            ]),
            const SizedBox(height: 12),
            state.when(
              data: (data) => data.city != null
                  ? _buildInfoCard([
                      _buildInfoRow(
                        LucideIcons.building,
                        'المدينة',
                        data.city!.name,
                      ),
                      _buildInfoRow(
                        LucideIcons.truck,
                        'تكلفة التوصيل',
                        data.city!.deliveryFee,
                      ),
                    ])
                  : const SizedBox(),
              loading: () => const SizedBox(),
              error: (_, __) => const SizedBox(),
            ),
            const SizedBox(height: 24),

            _buildSectionTitle('معلومات العميل'),
            const SizedBox(height: 12),
            state.when(
              data: (data) => _buildInfoCard([
                _buildInfoRow(
                  LucideIcons.user,
                  'الاسم',
                  data.user?.name ?? 'غير متوفر',
                ),
                _buildInfoRow(
                  LucideIcons.phone,
                  'رقم الهاتف',
                  data.user?.phone ?? 'غير متوفر',
                ),
              ]),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, stack) => Text(
                'Error: $err',
                style: const TextStyle(color: Colors.red),
              ),
            ),
            const SizedBox(height: 24),

            const SizedBox(height: 24),

            state.when(
              data: (data) {
                if (data.giftCard != null) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionTitle('رسالة الهدية'),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.purple.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.purple.withOpacity(0.2),
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              LucideIcons.gift,
                              color: Colors.purple,
                              size: 24,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                data.giftCard!.message,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.purple,
                                  fontStyle: FontStyle.italic,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  );
                }
                return const SizedBox();
              },
              loading: () => const SizedBox(),
              error: (_, __) => const SizedBox(),
            ),

            _buildSectionTitle('تفاصيل المنتج'),
            const SizedBox(height: 12),
            state.when(
              data: (data) => Column(
                children: [
                  if (data.product != null && data.product!.media.isNotEmpty)
                    Container(
                      height: 200,
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: NetworkImage(
                            '${ApiConstants.storageUrl}/${data.product!.media}',
                          ),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  _buildInfoCard([
                    _buildInfoRow(
                      LucideIcons.package,
                      'اسم المنتج',
                      data.product?.name ?? 'غير متوفر',
                    ),
                    _buildInfoRow(
                      LucideIcons.fileText,
                      'الوصف',
                      data.product?.description ?? 'غير متوفر',
                    ),
                    _buildInfoRow(
                      LucideIcons.dollarSign,
                      'السعر',
                      '${data.product?.price ?? 0}',
                    ),
                  ]),
                ],
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, stack) => const SizedBox(),
            ),
            const SizedBox(height: 24),

            state.when(
              data: (data) {
                if (data.product != null && data.city != null) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionTitle('ملخص الدفع'),
                      const SizedBox(height: 12),
                      _buildInfoCard([
                        _buildInfoRow(
                          LucideIcons.dollarSign,
                          'سعر المنتج',
                          data.product!.price,
                        ),
                        _buildInfoRow(
                          LucideIcons.truck,
                          'روم التوصيل',
                          data.city!.deliveryFee,
                        ),
                        const Divider(),
                        _buildInfoRow(
                          LucideIcons.calculator,
                          'الإجمالي',
                          _calculateTotal(
                            data.product!.price,
                            data.city!.deliveryFee,
                          ),
                        ),
                      ]),
                      const SizedBox(height: 24),
                    ],
                  );
                }
                return const SizedBox();
              },
              loading: () => const SizedBox(),
              error: (_, __) => const SizedBox(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryText,
      ),
    );
  }

  Widget _buildInfoCard(List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(children: children),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppColors.secondaryText),
          const SizedBox(width: 8),
          Text(
            '$label: ',
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.secondaryText,
              fontWeight: FontWeight.w500,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.primaryText,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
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

  String _calculateTotal(String productPrice, String deliveryFee) {
    try {
      double price = double.parse(productPrice);
      double fee = double.parse(deliveryFee);
      return (price + fee).toStringAsFixed(2);
    } catch (e) {
      return '0.00';
    }
  }
}
