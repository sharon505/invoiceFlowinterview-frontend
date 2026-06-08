import 'package:flutter/material.dart';

import '../models/invoice_model.dart';
import '../services/invoice_service.dart';

class InvoiceProvider extends ChangeNotifier {
  final InvoiceService _invoiceService = InvoiceService();

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  List<InvoiceModel> _invoices = [];

  List<InvoiceModel> get invoices => _invoices;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  // ---------------- GET INVOICES ----------------

  Future<void> getInvoices() async {
    _setLoading(true);

    _invoices = await _invoiceService.getInvoices();

    _setLoading(false);
  }

  // ---------------- ADD INVOICE ----------------

  Future<bool> addInvoice(InvoiceModel invoice) async {
    _setLoading(true);

    final success = await _invoiceService.addInvoice(invoice);

    if (success) {
      await getInvoices();
    }

    _setLoading(false);

    return success;
  }

  // ---------------- DELETE INVOICE ----------------

  Future<bool> deleteInvoice(int invoiceId) async {
    _setLoading(true);

    final success = await _invoiceService.deleteInvoice(invoiceId);

    if (success) {
      _invoices.removeWhere((invoice) => invoice.id == invoiceId);

      notifyListeners();
    }

    _setLoading(false);

    return success;
  }

  // ---------------- REFRESH ----------------

  Future<void> refresh() async {
    await getInvoices();
  }

  // ---------------- CLEAR ----------------

  void clear() {
    _invoices.clear();
    notifyListeners();
  }
}
