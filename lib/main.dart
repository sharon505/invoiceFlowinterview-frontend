import 'package:flutter/material.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import 'features/auth/viewmodels/auth_provider.dart';
import 'features/auth/views/login_screen.dart';
import 'features/auth/views/register_screen.dart';
import 'features/auth/views/splash_screen.dart';
import 'features/invoices/viewmodels/invoice_provider.dart';
import 'features/invoices/views/InvoiceListScreen.dart';
import 'features/invoices/views/add_invoice_screen.dart';
import 'features/invoices/views/dashboard_screen.dart';
import 'features/items/viewmodels/item_provider.dart';
import 'features/items/views/add_item_screen.dart';
import 'features/items/views/item_list_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(Phoenix(child: const MyApp()));
}

List<SingleChildWidget> providers = [
  // ---------------------------AUTH--------------------------------------------
  ChangeNotifierProvider(create: (_) => AuthProvider()),
  ChangeNotifierProvider(create: (_) => ItemProvider()),
  ChangeNotifierProvider(create: (_) => InvoiceProvider()),
];

Map<String, Widget Function(BuildContext)> routes = <String, WidgetBuilder>{
  '/':                    (context) => const SplashScreen(),
  '/Login':               (context) => const LoginScreen(),
  '/Register':            (context) => const RegisterScreen(),
  '/dashboard':           (context) => const DashboardScreen(),
  '/ItemList':            (context) => const ItemListScreen(),
  '/AddItem':             (context) => const AddItemScreen(),
  '/InvoiceList':         (context) => const InvoiceListScreen(),
  '/AddInvoice':          (context) => const AddInvoiceScreen(),
};

Size getDesignSize(BuildContext context) {
  final width = MediaQuery.of(context).size.width;
  return switch (width) {
  /// 10-inch tablet
    >= 900 => const Size(800, 1280),
  /// 7-inch tablet
    >= 600 => const Size(600, 1024),
  /// Mobile
    _ => const Size(375, 812),
  };
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers:providers,
      child: ScreenUtilInit(
        designSize: getDesignSize(context),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp(
            routes: routes,
            initialRoute: '/',
            debugShowCheckedModeBanner: false,
            title: 'invoice Flow',
            theme: ThemeData(
              primarySwatch: Colors.blue,
              scaffoldBackgroundColor: Colors.white,
              useMaterial3: false,
            ),
          );
        },
      ),
    );
  }
}