import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../../network/api_end_points.dart';
import '../models/invoice_model.dart';

class InvoiceService {
  Future<List<InvoiceModel>> getInvoices() async {
    try {
      debugPrint("GET INVOICES URL : ${ApiEndpoints.invoices()}");

      final response = await http.get(ApiEndpoints.invoices());

      debugPrint("GET INVOICES STATUS : ${response.statusCode}");

      debugPrint("GET INVOICES RESPONSE : ${response.body}");

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);

        return data.map((e) => InvoiceModel.fromJson(e)).toList();
      }

      return [];
    } catch (e) {
      debugPrint("GET INVOICES ERROR : $e");

      return [];
    }
  }

  Future<bool> addInvoice(InvoiceModel invoice) async {
    try {
      debugPrint("ADD INVOICE URL : ${ApiEndpoints.invoices()}");

      debugPrint("ADD INVOICE REQUEST : ${jsonEncode(invoice.toJson())}");

      final response = await http.post(
        ApiEndpoints.invoices(),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(invoice.toJson()),
      );

      debugPrint("ADD INVOICE STATUS : ${response.statusCode}");

      debugPrint("ADD INVOICE RESPONSE : ${response.body}");

      return response.statusCode == 201;
    } catch (e) {
      debugPrint("ADD INVOICE ERROR : $e");

      return false;
    }
  }

  Future<bool> deleteInvoice(int invoiceId) async {
    try {
      debugPrint(
        "DELETE INVOICE URL : ${ApiEndpoints.deleteInvoice(invoiceId)}",
      );

      final response = await http.delete(ApiEndpoints.deleteInvoice(invoiceId));

      debugPrint("DELETE INVOICE STATUS : ${response.statusCode}");

      debugPrint("DELETE INVOICE RESPONSE : ${response.body}");

      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      debugPrint("DELETE INVOICE ERROR : $e");

      return false;
    }
  }
}
