import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_padding.dart';
import '../../../utils/constants/app_text_styles.dart';
import '../models/register_model.dart';
import '../viewmodels/auth_provider.dart';
import '../widgets/email_field.dart';
import '../widgets/login_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();

  final TextEditingController usernameController = TextEditingController();

  final TextEditingController emailController = TextEditingController();

  final TextEditingController phoneController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  bool obscureText = true;

  @override
  void dispose() {
    nameController.dispose();
    usernameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final provider = context.read<AuthProvider>();

    final success = await provider.register(
      RegisterModel(
        name: nameController.text.trim(),
        username: usernameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        password: passwordController.text.trim(),
      ),
    );

    if (!mounted) return;

    final message =
        provider.registerResponse?.message ?? "Something went wrong";

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );

    if (success) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: Consumer<AuthProvider>(
          builder: (context, provider, child) {
            return SingleChildScrollView(
              padding: AppPadding.screen,
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    SizedBox(height: 30.h),

                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 30.h),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 40.r,
                            backgroundColor: Colors.white,
                            child: Icon(
                              Icons.person_add_alt_1,
                              size: 40.sp,
                              color: AppColors.primary,
                            ),
                          ),

                          SizedBox(height: 12.h),

                          Text(
                            "Create Account",
                            style: AppTextStyles.heading2.copyWith(
                              color: Colors.white,
                            ),
                          ),

                          SizedBox(height: 4.h),

                          Text(
                            "Register to continue",
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 25.h),

                    Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(20.w),
                        child: Column(
                          children: [
                            AppTextField(
                              controller: nameController,
                              label: "Name",
                              hint: "Enter Name",
                              icon: Icons.person_outline,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Please enter name";
                                }
                                return null;
                              },
                            ),

                            SizedBox(height: 16.h),

                            AppTextField(
                              controller: usernameController,
                              label: "Username",
                              hint: "Enter Username",
                              icon: Icons.badge_outlined,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Please enter username";
                                }
                                return null;
                              },
                            ),

                            SizedBox(height: 16.h),

                            AppTextField(
                              controller: emailController,
                              label: "Email",
                              hint: "Enter Email",
                              icon: Icons.email_outlined,
                              keyboardType: TextInputType.emailAddress,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Please enter email";
                                }

                                final emailRegex = RegExp(
                                  r'^[\w\-\.]+@([\w\-]+\.)+[\w\-]{2,4}$',
                                );

                                if (!emailRegex.hasMatch(value.trim())) {
                                  return "Enter valid email";
                                }

                                return null;
                              },
                            ),

                            SizedBox(height: 16.h),

                            AppTextField(
                              controller: phoneController,
                              label: "Phone",
                              hint: "Enter Phone Number",
                              icon: Icons.phone_outlined,
                              keyboardType: TextInputType.phone,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Please enter phone number";
                                }

                                if (value.trim().length != 10) {
                                  return "Phone must be 10 digits";
                                }

                                return null;
                              },
                            ),

                            SizedBox(height: 16.h),

                            AppTextField(
                              controller: passwordController,
                              label: "Password",
                              hint: "Enter Password",
                              icon: Icons.lock_outline,
                              obscureText: obscureText,
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    obscureText = !obscureText;
                                  });
                                },
                                icon: Icon(
                                  obscureText
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Please enter password";
                                }

                                if (value.length < 6) {
                                  return "Minimum 6 characters";
                                }

                                return null;
                              },
                            ),

                            SizedBox(height: 24.h),

                        LoginButton(
                          text: "Register",
                          isLoading: provider.isLoading,
                          onPressed: _register,
                        ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 20.h),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Already have an account?",
                          style: AppTextStyles.bodyMedium,
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text("Login"),
                        ),
                      ],
                    ),

                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
