import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_padding.dart';
import '../../../utils/constants/app_text_styles.dart';
import '../models/login_model.dart';

import '../viewmodels/auth_provider.dart';
import '../widgets/email_field.dart';
import '../widgets/login_button.dart';
import '../widgets/password_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController(
    text: 'sam'
  );

  final TextEditingController passwordController = TextEditingController(
      text: '123456'
  );

  bool obscurePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final provider = context.read<AuthProvider>();

    final success = await provider.login(
      LoginModel(
        username: emailController.text.trim(),
        password: passwordController.text.trim(),
      ),
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            provider.loginResponse?.message ?? "Something went wrong",
          ),
        ),
      );

    if (success) {
      Navigator.pushReplacementNamed(context, "/dashboard");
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
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 60.h),

                    Container(
                      height: 100.h,
                      width: 100.w,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(24.r),
                      ),
                      child: Icon(
                        Icons.receipt_long,
                        size: 50.sp,
                        color: Colors.white,
                      ),
                    ),

                    SizedBox(height: 24.h),

                    Text("InvoiceFlow", style: AppTextStyles.heading2),

                    SizedBox(height: 8.h),

                    Text("Sign in to continue", style: AppTextStyles.subtitle),

                    SizedBox(height: 40.h),

                  AppTextField(
                    controller: emailController,
                    label: "Username",
                    hint: "Enter Username",
                    icon: Icons.person_outline,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Please enter username";
                      }

                      if (value.trim().length < 3) {
                        return "Username must be at least 3 characters";
                      }

                      return null;
                    },
                  ),

                    SizedBox(height: 16.h),

                    PasswordField(
                      controller: passwordController,
                      obscurePassword: obscurePassword,
                      onToggle: () {
                        setState(() {
                          obscurePassword = !obscurePassword;
                        });
                      },
                    ),

                    SizedBox(height: 30.h),

                    LoginButton(
                      text: 'Login',
                      isLoading: provider.isLoading,
                      onPressed: _login,
                    ),

                    SizedBox(height: 24.h),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account?",
                          style: AppTextStyles.bodyMedium,
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/Register');
                          },
                          child: Text(
                            "Register",
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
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
