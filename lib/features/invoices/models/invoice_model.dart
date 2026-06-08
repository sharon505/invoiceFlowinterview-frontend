class InvoiceModel {
  final int? id;

  final int item;

  final String customerName;

  final String email;

  final String phone;

  final String address;

  final String invoiceDate;

  final int createdBy;

  InvoiceModel({
    this.id,
    required this.item,
    required this.customerName,
    required this.email,
    required this.phone,
    required this.address,
    required this.invoiceDate,
    required this.createdBy,
  });

  factory InvoiceModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return InvoiceModel(
      id: json["id"],
      item: json["item"] ?? 0,
      customerName:
      json["customer_name"] ?? "",
      email: json["email"] ?? "",
      phone: json["phone"] ?? "",
      address: json["address"] ?? "",
      invoiceDate:
      json["invoice_date"] ?? "",
      createdBy:
      json["created_by"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "item": item,
      "customer_name": customerName,
      "email": email,
      "phone": phone,
      "address": address,
      "invoice_date": invoiceDate,
      "created_by": createdBy,
    };
  }
}