import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_text_styles.dart';

class LoginButton extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onPressed;
  final String text;

  const LoginButton({
    super.key,
    required this.isLoading,
    required this.onPressed,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: isLoading ? 0.98 : 1.0,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      child: SizedBox(
        width: double.infinity,
        height: 55.h,
        child: ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            disabledBackgroundColor:
            AppColors.buttonDisabled,
            elevation: isLoading ? 0 : 2,
            shape: RoundedRectangleBorder(
              borderRadius:
              BorderRadius.circular(12.r),
            ),
          ),
          child: AnimatedSwitcher(
            duration:
            const Duration(milliseconds: 300),
            child: isLoading
                ? SizedBox(
              key: const ValueKey(
                'loader',
              ),
              width: 24.w,
              height: 24.h,
              child:
              CircularProgressIndicator(
                strokeWidth: 2.5,
                valueColor:
                AlwaysStoppedAnimation<
                    Color>(
                  AppColors.textLight,
                ),
              ),
            )
                : Text(
              text.toUpperCase(),
              key:
              const ValueKey('text'),
              style:
              AppTextStyles.button,
            ),
          ),
        ),
      ),
    );
  }
}