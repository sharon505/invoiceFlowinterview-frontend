class InvoiceItemModel {
  final int itemId;
  final String itemName;

  final int quantity;
  final double price;
  final double tax;

  InvoiceItemModel({
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.price,
    required this.tax,
  });

  factory InvoiceItemModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return InvoiceItemModel(
      itemId: json["item_id"],
      itemName:
      json["item_name"] ?? "",
      quantity: json["quantity"] ?? 0,
      price: double.parse(
        json["price"].toString(),
      ),
      tax: double.parse(
        json["tax"].toString(),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "item_id": itemId,
      "item_name": itemName,
      "quantity": quantity,
      "price": price,
      "tax": tax,
    };
  }
}