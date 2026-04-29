class InvoiceData {
  final int orderId;
  final String customerName;
  final String driverName;
  final String customerAddress;
  final String customerPhone;
  final String receiveDate;
  final String deliveryDate;
  final List<InvoiceServiceItem> services;
  final int servicesTotal;
  final int shippingCost;
  final int discount;
  final int totalAmount;

  InvoiceData({
    required this.orderId,
    required this.customerName,
    required this.driverName,
    required this.customerAddress,
    required this.customerPhone,
    required this.receiveDate,
    required this.deliveryDate,
    required this.services,
    required this.servicesTotal,
    required this.shippingCost,
    required this.discount,
    required this.totalAmount,
  });
}

class InvoiceServiceItem {
  final String serviceName;
  final String? description;
  final int count;
  final int unitPrice;
  final int total;
  final int? meter; // تعداد متر برای سرویس‌های count_meter

  InvoiceServiceItem({
    required this.serviceName,
    this.description,
    required this.count,
    required this.unitPrice,
    required this.total,
    this.meter,
  });
}
