import 'package:flutter/material.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_padding.dart';
import '../../../utils/constants/app_text_styles.dart';
import '../../auth/viewmodels/auth_provider.dart';
import '../../invoices/viewmodels/invoice_provider.dart';
import '../../items/viewmodels/item_provider.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() =>
      _DashboardScreenState();
}

class _DashboardScreenState
    extends State<DashboardScreen> {

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance
        .addPostFrameCallback((_) {
      _loadData();
    });
  }

  Future<void> _loadData() async {
    await Future.wait([
      context.read<AuthProvider>().getUsers(),
      context.read<ItemProvider>().getItems(),
      context.read<InvoiceProvider>().getInvoices(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final authProvider =
    context.watch<AuthProvider>();

    final itemProvider =
    context.watch<ItemProvider>();

    final invoiceProvider =
    context.watch<InvoiceProvider>();

    return Scaffold(
      backgroundColor:
      AppColors.scaffoldBackground,

      appBar: AppBar(
        title: const Text(
          "InvoiceFlow",
        ),
        centerTitle: true,
      ),

      body: RefreshIndicator(
        onRefresh: _loadData,
        child: SingleChildScrollView(
          physics:
          const AlwaysScrollableScrollPhysics(),
          padding: AppPadding.screen,
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              Text(
                "Dashboard",
                style: AppTextStyles.heading2,
              ),

              SizedBox(height: 8.h),

              Text(
                "Manage Users, Items & Invoices",
                style: AppTextStyles.subtitle,
              ),

              SizedBox(height: 24.h),

              Row(
                children: [
                  Expanded(
                    child: _dashboardCard(
                      title: "Users",
                      count:
                      authProvider.isLoading
                          ? "..."
                          : authProvider
                          .users.length
                          .toString(),
                      icon: Icons.people,
                    ),
                  ),

                  SizedBox(width: 16.w),

                  Expanded(
                    child: _dashboardCard(
                      title: "Items",
                      count:
                      itemProvider.isLoading
                          ? "..."
                          : itemProvider
                          .items.length
                          .toString(),
                      icon:
                      Icons.inventory_2,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 16.h),

              Row(
                children: [
                  Expanded(
                    child: _dashboardCard(
                      title: "Invoices",
                      count: invoiceProvider
                          .isLoading
                          ? "..."
                          : invoiceProvider
                          .invoices.length
                          .toString(),
                      icon:
                      Icons.receipt_long,
                    ),
                  ),

                  SizedBox(width: 16.w),

                  Expanded(
                    child: _dashboardCard(
                      title: "Revenue",
                      count: "₹0",
                      icon: Icons
                          .currency_rupee,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 30.h),

              Text(
                "Quick Actions",
                style:
                AppTextStyles.title,
              ),

              SizedBox(height: 16.h),

              // _menuTile(
              //   title: "Manage Users",
              //   icon: Icons.people,
              //   onTap: () {
              //     Navigator.pushNamed(
              //       context,
              //       '/UserManagement',
              //     );
              //   },
              // ),

              _menuTile(
                title: "Manage Items",
                icon: Icons.inventory,
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    '/ItemList',
                  );
                },
              ),

              _menuTile(
                title: "Manage Invoices",
                icon: Icons.receipt_long,
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    '/InvoiceList',
                  );
                },
              ),

              // _menuTile(
              //   title: "Logout",
              //   icon: Icons.logout,
              //   onTap: () async {
              //
              //     WidgetsBinding.instance.addPostFrameCallback((_) {
              //       if (!mounted) return;
              //       Phoenix.rebirth(context);
              //     });
              //   },
              // ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dashboardCard({
    required String title,
    required String count,
    required IconData icon,
  }) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary,
            AppColors.primaryLight,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(.25),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.2),
              borderRadius:
              BorderRadius.circular(12.r),
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 24.sp,
            ),
          ),

          SizedBox(height: 18.h),

          Text(
            count,
            style: AppTextStyles.heading2.copyWith(
              color: Colors.white,
            ),
          ),

          SizedBox(height: 4.h),

          Text(
            title,
            style: AppTextStyles.bodyMedium.copyWith(
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuTile({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 14.h,
        ),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(.1),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                icon,
                color: AppColors.primary,
                size: 22.sp,
              ),
            ),

            SizedBox(width: 14.w),

            Expanded(
              child: Text(
                title,
                style: AppTextStyles.bodyLarge.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            Container(
              padding: EdgeInsets.all(6.w),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.arrow_forward_ios,
                size: 14.sp,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}