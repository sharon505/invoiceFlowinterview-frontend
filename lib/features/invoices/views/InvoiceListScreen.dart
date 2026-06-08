import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_padding.dart';
import '../../../utils/constants/app_text_styles.dart';
import '../models/invoice_model.dart';
import '../viewmodels/invoice_provider.dart';
import 'add_invoice_screen.dart';

class InvoiceListScreen extends StatefulWidget {
  const InvoiceListScreen({super.key});

  @override
  State<InvoiceListScreen> createState() => _InvoiceListScreenState();
}

class _InvoiceListScreenState extends State<InvoiceListScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<InvoiceProvider>().getInvoices();
    });
  }

  Future<void> _deleteInvoice(int invoiceId) async {
    final provider = context.read<InvoiceProvider>();

    final success = await provider.deleteInvoice(invoiceId);

    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            success
                ? "Invoice Deleted Successfully"
                : "Failed To Delete Invoice",
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,

      appBar: AppBar(title: const Text("Invoices"), centerTitle: true),

      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddInvoiceScreen()),
          ).then((_) {
            context.read<InvoiceProvider>().getInvoices();
          });
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),

      body: Consumer<InvoiceProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.invoices.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.receipt_long,
                    size: 80.sp,
                    color: AppColors.hintText,
                  ),

                  SizedBox(height: 12.h),

                  Text("No Invoices Found", style: AppTextStyles.title),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () => provider.getInvoices(),
            child: ListView.builder(
              padding: AppPadding.screen,
              itemCount: provider.invoices.length,
              itemBuilder: (context, index) {
                final invoice = provider.invoices[index];

                return InvoiceCard(
                  invoice: invoice,
                  onDelete: () {
                    _deleteInvoice(invoice.id!);
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class InvoiceCard extends StatelessWidget {
  final InvoiceModel invoice;
  final VoidCallback onDelete;

  const InvoiceCard({super.key, required this.invoice, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(14.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(.1),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Icon(
                    Icons.receipt_long,
                    color: AppColors.primary,
                    size: 20.sp,
                  ),
                ),

                SizedBox(width: 10.w),

                Expanded(
                  child: Text(
                    invoice.customerName,
                    style: AppTextStyles.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                InkWell(
                  onTap: onDelete,
                  borderRadius: BorderRadius.circular(20.r),
                  child: Container(
                    padding: EdgeInsets.all(6.w),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.delete_outline,
                      color: Colors.red,
                      size: 18.sp,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 12.h),

            Row(
              children: [
                Expanded(
                  child: _infoTile(
                    "Email",
                    invoice.email,
                    Icons.email_outlined,
                  ),
                ),
              ],
            ),

            SizedBox(height: 8.h),

            Row(
              children: [
                Expanded(
                  child: _infoTile(
                    "Phone",
                    invoice.phone,
                    Icons.phone_outlined,
                  ),
                ),
                Expanded(
                  child: _infoTile(
                    "Item ID",
                    invoice.item.toString(),
                    Icons.inventory_2_outlined,
                  ),
                ),
              ],
            ),

            SizedBox(height: 8.h),

            _infoTile("Address", invoice.address, Icons.location_on_outlined),

            SizedBox(height: 10.h),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(.08),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.calendar_month,
                    color: AppColors.primary,
                    size: 18.sp,
                  ),

                  SizedBox(width: 8.w),

                  Text(invoice.invoiceDate, style: AppTextStyles.bodyMedium),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoTile(String title, String value, IconData icon) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16.sp, color: AppColors.primary),

        SizedBox(width: 6.w),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.caption),
              Text(
                value,
                style: AppTextStyles.bodySmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
