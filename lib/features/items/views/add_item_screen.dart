import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_padding.dart';
import '../../../utils/constants/app_text_styles.dart';

import '../../auth/viewmodels/auth_provider.dart';
import '../../auth/widgets/email_field.dart';
import '../../auth/widgets/login_button.dart';
import '../models/item_model.dart';
import '../viewmodels/item_provider.dart';

class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();

  final TextEditingController hsnSacController = TextEditingController();

  final TextEditingController priceController = TextEditingController();

  final TextEditingController descriptionController = TextEditingController();

  final TextEditingController quantityController = TextEditingController();

  String? selectedItemType;
  String? selectedTaxStatus;


  @override
  void dispose() {
    nameController.dispose();
    hsnSacController.dispose();
    priceController.dispose();
    descriptionController.dispose();
    quantityController.dispose();
    super.dispose();
  }

  Future<void> _saveItem() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final itemProvider = context.read<ItemProvider>();
    final authProvider = context.read<AuthProvider>();

    debugPrint(
      "USER ID : ${authProvider.userId}",
    );

    debugPrint(
      "ITEM TYPE : $selectedItemType",
    );

    debugPrint(
      "TAX STATUS : $selectedTaxStatus",
    );

    if (authProvider.userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "User not logged in. Please login again.",
          ),
        ),
      );
      return;
    }

    if (selectedItemType == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Please select item type",
          ),
        ),
      );
      return;
    }

    if (selectedTaxStatus == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Please select tax status",
          ),
        ),
      );
      return;
    }

    final success = await itemProvider.addItem(
      ItemModel(
        name: nameController.text.trim(),
        description: "",
        quantity: 0,
        price: double.parse(
          priceController.text.trim(),
        ),
        itemType: selectedItemType!,
        hsnSac: hsnSacController.text.trim(),
        taxStatus: selectedTaxStatus!,
        createdBy: authProvider.userId!,
      ),
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            success
                ? "Item Added Successfully"
                : "Failed To Add Item",
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );

    if (success) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,

      appBar: AppBar(title: const Text("Add Item"), centerTitle: true),

      body: Consumer<ItemProvider>(
        builder: (context, provider, child) {
          return SingleChildScrollView(
            padding: AppPadding.screen,
            child: Form(
              key: _formKey,
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Padding(
                  padding: EdgeInsets.all(20.w),
                  child: Column(
                    children: [
                      Icon(
                        Icons.inventory_2,
                        size: 70.sp,
                        color: AppColors.primary,
                      ),

                      SizedBox(height: 16.h),

                      Text("Create Item", style: AppTextStyles.title),

                      SizedBox(height: 24.h),

                      AppTextField(
                        controller: nameController,
                        label: "Item Name",
                        hint: "Enter Item Name",
                        icon: Icons.inventory,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Enter item name";
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: 16.h),

                      DropdownButtonFormField<String>(
                        value: selectedItemType,
                        decoration: InputDecoration(
                          labelText: "Item Type",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: "Goods",
                            child: Text("Goods"),
                          ),
                          DropdownMenuItem(
                            value: "Service",
                            child: Text("Service"),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() {
                            selectedItemType = value;
                          });
                        },
                        validator: (value) {
                          if (value == null) {
                            return "Select item type";
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: 16.h),

                      AppTextField(
                        controller: hsnSacController,
                        label: selectedItemType == "Goods" ? "HSN" : "SAC",
                        hint: selectedItemType == "Goods"
                            ? "Enter HSN"
                            : "Enter SAC",
                        icon: Icons.qr_code,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Required";
                          }

                          if (!RegExp(r'^\d{6}$').hasMatch(value.trim())) {
                            return "Must be exactly 6 digits";
                          }

                          return null;
                        },
                      ),

                      SizedBox(height: 16.h),

                      AppTextField(
                        controller: descriptionController,
                        label: "Description",
                        hint: "Enter Description",
                        icon: Icons.description_outlined,
                        maxLines: 3,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Enter description";
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: 16.h),

                      AppTextField(
                        controller: quantityController,
                        label: "Quantity",
                        hint: "Enter Quantity",
                        icon: Icons.numbers,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Enter quantity";
                          }

                          if (int.tryParse(value) == null) {
                            return "Invalid quantity";
                          }

                          return null;
                        },
                      ),
                      SizedBox(height: 16.h),

                      DropdownButtonFormField<String>(
                        value: selectedTaxStatus,
                        decoration: InputDecoration(
                          labelText: "Tax Status",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: "Taxable",
                            child: Text("Taxable"),
                          ),
                          DropdownMenuItem(
                            value: "Non-taxable",
                            child: Text("Non-taxable"),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() {
                            selectedTaxStatus = value;
                          });
                        },
                        validator: (value) {
                          if (value == null) {
                            return "Select tax status";
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: 16.h),

                      AppTextField(
                        controller: priceController,
                        label: "Price",
                        hint: "Enter Price",
                        icon: Icons.currency_rupee,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Enter price";
                          }

                          if (double.tryParse(value) == null) {
                            return "Invalid price";
                          }

                          return null;
                        },
                      ),

                      SizedBox(height: 30.h),

                      LoginButton(
                        text: "Save Item",
                        isLoading: provider.isLoading,
                        onPressed: _saveItem,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
