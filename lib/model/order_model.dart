class OrderModel {
  String? customerName;
  int? orderId;
  DateTime? createdAt;
  int? customerPhone;
  String? customerAdd;
  int? vendorId;
  Items items;
  double? deliveryFee;
  String? status;
  String? paymentRef;
  double? totalPrice;
  double? grandTotal;

  OrderModel(
      this.paymentRef,
      this.customerAdd,
      this.createdAt,
      this.deliveryFee,
      this.items,
      this.customerName,
      this.orderId,
      this.customerPhone,
      this.status,
      this.totalPrice,
      this.vendorId);
}

class Items {
  String itemName;
  int itemQty;
  double price;

  Items(this.itemName, this.itemQty, this.price);
}
