class ApiEndpoints {
  ApiEndpoints._();

  // ---------------------------BASE URL----------------------------------------

  static const String baseUrl = "http://10.10.0.192:8000/api";

  static Uri _u(String path) => Uri.parse('$baseUrl/$path');

  // ---------------------------ACCOUNTS----------------------------------------

  static Uri register() => _u('accounts/register/');                ///completed

  static Uri login() => _u('accounts/login/');                      ///completed

  static Uri users() => _u('accounts/users/');

  static Uri approveUser(int id) => _u('accounts/approve/$id/');

  static Uri deleteUser(int id) => _u('accounts/delete/$id/');

  // -----------------------------ITEMS-----------------------------------------

  static Uri items() => _u('items/');                               ///completed

  static Uri deleteItem(int id) => _u('items/$id/');                ///completed

  // ---------------------------INVOICES----------------------------------------

  static Uri invoices() => _u('invoices/');                         ///completed

  static Uri deleteInvoice(int id) => _u('invoices/$id/');          ///completed
}