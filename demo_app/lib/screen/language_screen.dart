import 'package:demo_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColour,
      body: SafeArea(
        child: Column(
          children: [
            // 66% Screen with Logo
            Expanded(
              flex: 2,
              child: Container(
                color: AppColors.backgroundColourWithLogo,
                child: Center(
                  child: Image.asset(
                    'assets/images/logo_bg_black.jpg',
                    width: 250.w, // slightly smaller for responsiveness
                    height: 250.w,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),

            // 34% Screen with Language Options
            Expanded(
              flex: 1,
              child: Container(
                color: AppColors.backgroundColour,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Preferred Language",
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    LanguageButton(language: "हिंदी", greeting: "नमस्ते"),
                    LanguageButton(language: "English", greeting: "Hello"),
                    LanguageButton(
                      language: "ਪੰਜਾਬੀ",
                      greeting: "ਸਤ ਸ੍ਰੀ ਅਕਾਲ",
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LanguageButton extends StatelessWidget {
  final String language;
  final String greeting;
  const LanguageButton({
    required this.language,
    required this.greeting,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
      child: SizedBox(
        width: 220.w,
        height: 52.h,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary.withValues(alpha: 0.85),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30.r),
            ),
            elevation: 5,
            shadowColor: AppColors.primary.withValues(alpha: 0.4),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const LanguageScreen()),
            );
          },
          child: Text(
            language,
            style: TextStyle(
              fontSize: 16.sp,
              color: AppColors.textLight,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
