class TextHelper {
  static String translateDeliveryTime(String time) {
    if (time.toLowerCase().contains('as soon as')) {
      return 'بأسرع وقت';
    }
    return time;
  }

  static String translatePaymentMethod(String method) {
    switch (method.toLowerCase()) {
      case 'cash':
        return 'الدفع عند الاستيلام';
      case 'wallet':
        return 'المحفظة';
      case 'card':
      case 'credit card':
        return 'بطاقة ائتمان';
      default:
        return method;
    }
  }
}
