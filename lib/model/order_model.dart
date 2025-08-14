class OrderModel {
  String? name;
  int? orderId;
  DateTime? dateTime;
  int? phoneNumber;
  String? address;
  Vendor? vendor;
  Items items;
  double? deliveryFee;
  String? status;
  String? PaymentRef;
  double? price;

  OrderModel(
      this.PaymentRef,
      this.address,
      this.dateTime,
      this.deliveryFee,
      this.items,
      this.name,
      this.orderId,
      this.phoneNumber,
      this.status,
      this.price,
      this.vendor);
}

class Vendor {
  String vendorName;
  int vendorNo;

  Vendor({required this.vendorName, required this.vendorNo});
}

class Items {
  String itemName;
  int itemQty;
  double price;

  Items(this.itemName, this.itemQty, this.price);
}
