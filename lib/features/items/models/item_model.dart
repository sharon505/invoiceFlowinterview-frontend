class ItemModel {
  final int? id;
  final String name;
  final String description;
  final double price;
  final int quantity;
  final String itemType;
  final String hsnSac;
  final String taxStatus;
  final int createdBy;

  ItemModel({
    this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.quantity,
    required this.itemType,
    required this.hsnSac,
    required this.taxStatus,
    required this.createdBy,
  });

  factory ItemModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return ItemModel(
      id: json["id"],
      name: json["name"] ?? "",
      description: json["description"] ?? "",
      price: double.tryParse(
        json["price"].toString(),
      ) ??
          0.0,
      quantity: int.tryParse(
        json["quantity"].toString(),
      ) ??
          0,
      itemType: json["item_type"] ?? "",
      hsnSac: json["hsn_sac"] ?? "",
      taxStatus: json["tax_status"] ?? "",
      createdBy: int.tryParse(
        json["created_by"].toString(),
      ) ??
          0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "description": description,
      "price": price,
      "quantity": quantity,
      "item_type": itemType,
      "hsn_sac": hsnSac,
      "tax_status": taxStatus,
      "created_by": createdBy,
    };
  }
}