import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:tafseel_app/core/routing/routes.dart';
import 'package:tafseel_app/core/theming/colors.dart';
import 'package:tafseel_app/core/widgets/custom_app_bar.dart';
import 'package:tafseel_app/core/widgets/custom_text.dart';
import 'package:tafseel_app/features/auth/data/cubit/auth_cubit.dart';
import 'package:tafseel_app/features/auth/data/cubit/profile_cubit.dart';
import 'package:tafseel_app/core/helpers/extensions.dart';
import 'package:tafseel_app/features/auth/widgets/info_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().loadUserProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: CustomAppBar(
        leading: true,
        actions: false,
        widget: CustomText(
          "الملف الشخصي",
          fontSize: 16.sp,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthLoggedOut) {
            context.pushReplacementNamed(Routes.loginScreen);
          }
        },
        builder: (context, authState) {
          return BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, state) {
              if (state is ProfileLoading) {
                return Center(
                  child: CupertinoActivityIndicator(
                    color: ColorsManager.mainGreenColor,
                  ),
                );
              }

              if (state is ProfileError) {
                return Center(
                  child: CustomText(state.message, color: Colors.red),
                );
              }

              if (state is ProfileLoaded) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    children: [
                      Gap(30.h),

                      // Avatar
                      CircleAvatar(
                        radius: 45.r,
                        backgroundColor: ColorsManager.mainGreenColor,
                        child: CustomText(
                          state.name.isNotEmpty
                              ? state.name[0].toUpperCase()
                              : "?",
                          fontSize: 36.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Gap(16.h),

                      // Name
                      CustomText(
                        state.name,
                        fontSize: 17.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),

                      Gap(30.h),

                      InfoCard(name: state.name, email: state.email),
                      Spacer(),

                      // Logout Button
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () => _showLogoutDialog(context),
                          icon: Icon(Icons.logout, color: Colors.red),
                          label: CustomText(
                            "تسجيل الخروج",
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                            fontSize: 15.sp,
                          ),
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 14.h),
                            side: BorderSide(color: Colors.red, width: 1.5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16.r),
                            ),
                          ),
                        ),
                      ),

                      Gap(30.h),
                    ],
                  ),
                );
              }

              return SizedBox();
            },
          );
        },
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        title: CustomText(
          "تسجيل الخروج",
          fontWeight: FontWeight.bold,
          fontSize: 15.sp,
          color: Colors.black87,
        ),
        content: CustomText(
          "هل أنت متأكد أنك تريد تسجيل الخروج؟",
          color: Colors.black54,
          fontSize: 11.sp,
        ),
        actions: [
          // Cancel
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: CustomText(
              "إلغاء",
              color: Colors.black54,
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          // Confirm Logout
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.read<AuthCubit>().logout(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: CustomText(
                    "تم تسجيل الخروج",
                    fontSize: 13.sp,
                    color: Colors.white,
                  ),
                ),
              );
            },
            child: CustomText(
              "تسجيل الخروج",
              fontSize: 13.sp,
              color: Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
