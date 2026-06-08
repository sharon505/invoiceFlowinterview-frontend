import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_padding.dart';
import '../../../utils/constants/app_text_styles.dart';
import '../../auth/viewmodels/auth_provider.dart';
import '../../auth/widgets/email_field.dart';
import '../../auth/widgets/login_button.dart';
import '../../items/viewmodels/item_provider.dart';
import '../models/invoice_model.dart';
import '../viewmodels/invoice_provider.dart';

class AddInvoiceScreen extends StatefulWidget {
  const AddInvoiceScreen({super.key});

  @override
  State<AddInvoiceScreen> createState() =>
      _AddInvoiceScreenState();
}

class _AddInvoiceScreenState
    extends State<AddInvoiceScreen> {
  final _formKey = GlobalKey<FormState>();

  final customerNameController =
  TextEditingController();

  final emailController =
  TextEditingController();

  final phoneController =
  TextEditingController();

  final addressController =
  TextEditingController();

  final invoiceDateController =
  TextEditingController();

  int? selectedItemId;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance
        .addPostFrameCallback((_) {
      context
          .read<ItemProvider>()
          .getItems();
    });
  }

  @override
  void dispose() {
    customerNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    invoiceDateController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked =
    await showDatePicker(
      context: context,
      firstDate: DateTime(2024),
      lastDate: DateTime(2100),
      initialDate: DateTime.now(),
    );

    if (picked != null) {
      invoiceDateController.text =
          picked
              .toIso8601String()
              .split('T')
              .first;
    }
  }

  Future<void> _saveInvoice() async {
    if (!_formKey.currentState!
        .validate()) {
      return;
    }

    if (selectedItemId == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
          Text("Select an item"),
        ),
      );
      return;
    }

    final invoiceProvider =
    context.read<InvoiceProvider>();

    final authProvider =
    context.read<AuthProvider>();

    if (authProvider.userId ==
        null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Please login again",
          ),
        ),
      );
      return;
    }

    final success =
    await invoiceProvider
        .addInvoice(
      InvoiceModel(
        item: selectedItemId!,
        customerName:
        customerNameController.text
            .trim(),
        email: emailController.text
            .trim(),
        phone: phoneController.text
            .trim(),
        address:
        addressController.text
            .trim(),
        invoiceDate:
        invoiceDateController
            .text
            .trim(),
        createdBy:
        authProvider.userId!,
      ),
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            success
                ? "Invoice Created Successfully"
                : "Failed To Create Invoice",
          ),
        ),
      );

    if (success) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      AppColors.scaffoldBackground,

      appBar: AppBar(
        title:
        const Text("Create Invoice"),
        centerTitle: true,
      ),

      body: Consumer2<
          InvoiceProvider,
          ItemProvider>(
        builder: (
            context,
            invoiceProvider,
            itemProvider,
            child,
            ) {
          return SingleChildScrollView(
            padding:
            AppPadding.screen,
            child: Form(
              key: _formKey,
              child: Card(
                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius
                      .circular(
                    20.r,
                  ),
                ),
                child: Padding(
                  padding:
                  EdgeInsets.all(
                    20.w,
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.receipt_long,
                        size: 70.sp,
                        color: AppColors
                            .primary,
                      ),

                      SizedBox(
                          height: 20.h),

                      Text(
                        "Create Invoice",
                        style:
                        AppTextStyles
                            .title,
                      ),

                      SizedBox(
                          height: 24.h),

                      AppTextField(
                        controller:
                        customerNameController,
                        label:
                        "Customer Name",
                        hint:
                        "Enter Customer Name",
                        icon: Icons
                            .person_outline,
                        validator:
                            (value) {
                          if (value ==
                              null ||
                              value
                                  .trim()
                                  .isEmpty) {
                            return "Enter customer name";
                          }
                          return null;
                        },
                      ),

                      SizedBox(
                          height: 16.h),

                      AppTextField(
                        controller:
                        emailController,
                        label: "Email",
                        hint:
                        "Enter Email",
                        icon: Icons
                            .email_outlined,
                        validator:
                            (value) {
                          if (value ==
                              null ||
                              value
                                  .trim()
                                  .isEmpty) {
                            return "Enter email";
                          }
                          return null;
                        },
                      ),

                      SizedBox(
                          height: 16.h),

                      AppTextField(
                        controller:
                        phoneController,
                        label: "Phone",
                        hint:
                        "Enter Phone",
                        icon: Icons
                            .phone_outlined,
                        keyboardType:
                        TextInputType
                            .phone,
                        validator:
                            (value) {
                          if (value ==
                              null ||
                              value
                                  .trim()
                                  .isEmpty) {
                            return "Enter phone";
                          }
                          return null;
                        },
                      ),

                      SizedBox(
                          height: 16.h),

                      AppTextField(
                        controller:
                        addressController,
                        label:
                        "Address",
                        hint:
                        "Enter Address",
                        icon: Icons
                            .location_on_outlined,
                        maxLines: 3,
                        validator:
                            (value) {
                          if (value ==
                              null ||
                              value
                                  .trim()
                                  .isEmpty) {
                            return "Enter address";
                          }
                          return null;
                        },
                      ),

                      SizedBox(
                          height: 16.h),

                      TextFormField(
                        controller:
                        invoiceDateController,
                        readOnly: true,
                        onTap:
                        _pickDate,
                        decoration:
                        const InputDecoration(
                          labelText:
                          "Invoice Date",
                          prefixIcon:
                          Icon(Icons
                              .calendar_month),
                        ),
                        validator:
                            (value) {
                          if (value ==
                              null ||
                              value
                                  .isEmpty) {
                            return "Select invoice date";
                          }
                          return null;
                        },
                      ),

                      SizedBox(
                          height: 16.h),

                      DropdownButtonFormField<
                          int>(
                        value:
                        selectedItemId,
                        decoration:
                        const InputDecoration(
                          labelText:
                          "Select Item",
                        ),
                        items: itemProvider
                            .items
                            .map(
                              (item) =>
                              DropdownMenuItem<
                                  int>(
                                value:
                                item.id,
                                child:
                                Text(
                                  item.name,
                                ),
                              ),
                        )
                            .toList(),
                        onChanged:
                            (value) {
                          setState(() {
                            selectedItemId =
                                value;
                          });
                        },
                        validator:
                            (value) {
                          if (value ==
                              null) {
                            return "Select item";
                          }
                          return null;
                        },
                      ),

                      SizedBox(
                          height: 30.h),

                      LoginButton(
                        text:
                        "Create Invoice",
                        isLoading:
                        invoiceProvider
                            .isLoading,
                        onPressed:
                        _saveInvoice,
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
