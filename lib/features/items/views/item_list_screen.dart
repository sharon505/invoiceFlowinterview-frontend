import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_padding.dart';
import '../../../utils/constants/app_text_styles.dart';
import '../models/item_model.dart';
import '../viewmodels/item_provider.dart';

class ItemListScreen extends StatefulWidget {
  const ItemListScreen({super.key});

  @override
  State<ItemListScreen> createState() => _ItemListScreenState();
}

class _ItemListScreenState extends State<ItemListScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ItemProvider>().getItems();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,

      appBar: AppBar(title: const Text("Items"), centerTitle: true),

      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/AddItem'),
        child: const Icon(Icons.add),
      ),

      body: Consumer<ItemProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.items.isEmpty) {
            return Center(
              child: Text("No Items Found", style: AppTextStyles.title),
            );
          }

          return RefreshIndicator(
            onRefresh: provider.refresh,
            child: ListView.separated(
              padding: AppPadding.screen,
              itemCount: provider.items.length,
              separatorBuilder: (_, __) => SizedBox(height: 12.h),
              itemBuilder: (context, index) {
                final item = provider.items[index];

                return ItemCard(
                  item: item,
                  onDelete: () async {
                    final success =
                    await provider.deleteItem(
                      item.id!,
                    );

                    if (!context.mounted) return;

                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      SnackBar(
                        content: Text(
                          success
                              ? "Item Deleted"
                              : "Delete Failed",
                        ),
                      ),
                    );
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


class ItemCard extends StatelessWidget {
  final ItemModel item;
  final VoidCallback onDelete;

  const ItemCard({
    super.key,
    required this.item,
    required this.onDelete,
  });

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
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Header
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(.1),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Icon(
                    Icons.inventory_2_outlined,
                    color: AppColors.primary,
                    size: 20.sp,
                  ),
                ),

                SizedBox(width: 10.w),

                Expanded(
                  child: Text(
                    item.name,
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

            if (item.description.isNotEmpty) ...[
              SizedBox(height: 8.h),

              Text(
                item.description,
                style: AppTextStyles.bodySmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],

            SizedBox(height: 12.h),

            /// Chips
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: [
                _chip(
                  icon: Icons.category_outlined,
                  text: item.itemType,
                ),

                _chip(
                  icon: Icons.receipt_long_outlined,
                  text: item.taxStatus,
                ),
              ],
            ),

            SizedBox(height: 12.h),

            /// Details
            Row(
              children: [
                Expanded(
                  child: _infoTile(
                    title: "HSN/SAC",
                    value: item.hsnSac,
                  ),
                ),

                Expanded(
                  child: _infoTile(
                    title: "Qty",
                    value: item.quantity.toString(),
                  ),
                ),

                Expanded(
                  child: _infoTile(
                    title: "Price",
                    value: "₹${item.price}",
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip({
    required IconData icon,
    required String text,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 10.w,
        vertical: 5.h,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(.08),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 14.sp,
            color: AppColors.primary,
          ),

          SizedBox(width: 4.w),

          Text(
            text,
            style: AppTextStyles.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _infoTile({
    required String title,
    required String value,
  }) {
    return Column(
      children: [
        Text(
          title,
          style: AppTextStyles.caption,
        ),

        SizedBox(height: 2.h),

        Text(
          value,
          style: AppTextStyles.bodyMedium,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
