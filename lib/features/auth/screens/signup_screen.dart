import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:tafseel_app/core/helpers/extensions.dart';
import 'package:tafseel_app/core/routing/routes.dart';
import 'package:tafseel_app/core/theming/colors.dart';
import 'package:tafseel_app/core/widgets/custom_text.dart';
import 'package:tafseel_app/features/auth/data/cubit/auth_cubit.dart';
import 'package:tafseel_app/features/auth/widgets/custom_button.dart';
import 'package:tafseel_app/features/auth/widgets/custom_text_field.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirmPassword = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _name.dispose();
    _confirmPassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: PopScope(
        canPop: true,
        child: Scaffold(
          resizeToAvoidBottomInset: true,
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 18.w),
                child: BlocConsumer<AuthCubit, AuthState>(
                  listener: (context, state) {
                    if (state is SignupSuccess) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: CustomText(
                            "تم انشاء الحساب بنجاح",
                            color: Colors.white,
                          ),
                        ),
                      );

                      context.pushReplacementNamed(Routes.homeScreen);
                    } else if (state is AuthError) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: CustomText(
                            "فشل انشاء الحساب",
                            // state.errorMessage,
                            color: Colors.white,
                          ),
                        ),
                      );
                    }
                  },
                  builder: (context, state) {
                    return Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          Image.asset("assets/images/logo.png", width: 220.w),

                          Align(
                            alignment: Alignment.topRight,
                            child: CustomText(
                              "اسمك",
                              color: Colors.black87,
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Gap(12.h),
                          //Name
                          CustomTextField(
                            controller: _name,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Field is Required";
                              }
                              return null;
                            },
                            hint: "مثال : محمد",
                            prefixIcon: Icons.person_outline_rounded,
                            obscureText: false,
                          ),
                          Gap(12.h),
                          // Email
                          Align(
                            alignment: Alignment.topRight,
                            child: CustomText(
                              "البريد الالكتروني",
                              color: Colors.black87,
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Gap(12.h),
                          //Email
                          CustomTextField(
                            controller: _email,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Field is Required";
                              }
                              if (!value.endsWith("@gmail.com")) {
                                return "Please Write Email in Right Format";
                              }
                              return null;
                            },
                            hint: "example@gmail.com",
                            prefixIcon: Icons.email_outlined,
                            obscureText: false,
                          ),
                          Gap(12.h),
                          Align(
                            alignment: Alignment.topRight,
                            child: CustomText(
                              "كلمة المرور",
                              color: Colors.black87,
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Gap(12.h),
                          // Password
                          CustomTextField(
                            hint: '**********',
                            inputFormatters: [
                              FilteringTextInputFormatter.deny(RegExp(r"\s")),
                            ],
                            obscureText: !isPasswordVisible,
                            prefixIcon: Icons.lock_outline,
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  isPasswordVisible = !isPasswordVisible;
                                });
                              },
                              icon: Icon(
                                isPasswordVisible
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                size: 25,
                              ),
                            ),
                            controller: _password,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Field is Required";
                              }
                              if (value.contains(" ")) {
                                return "Password Cannot Contains Spaces";
                              }
                              if (value.length < 6) {
                                return "Password must be at least 6 characters";
                              }
                              return null;
                            },
                          ),

                          Gap(12.h),
                          Align(
                            alignment: Alignment.topRight,
                            child: CustomText(
                              "تأكيد كلمة المرور",
                              color: Colors.black87,
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Gap(12.h),
                          // Confirm Password
                          CustomTextField(
                            hint: '**********',
                            inputFormatters: [
                              FilteringTextInputFormatter.deny(RegExp(r"\s")),
                            ],
                            obscureText: !isConfirmPasswordVisible,
                            prefixIcon: Icons.lock_outline,
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  isConfirmPasswordVisible =
                                      !isConfirmPasswordVisible;
                                });
                              },
                              icon: Icon(
                                isConfirmPasswordVisible
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                size: 25,
                              ),
                            ),
                            controller: _confirmPassword,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Field is Required";
                              }
                              if (value.contains(" ")) {
                                return "Password Cannot Contains Spaces";
                              }
                              if (value.trim() != _password.text.trim()) {
                                return "Passwords do not match";
                              }
                              return null;
                            },
                          ),

                          Gap(25.h),
                          state is AuthLoading
                              ? CupertinoActivityIndicator(
                                  color: ColorsManager.mainGreenColor,
                                )
                              : CustomButton(
                                  title: "انشاء الحساب",
                                  onPressed: () {
                                    if (_formKey.currentState!.validate()) {
                                      context.read<AuthCubit>().signUp(
                                        name: _name.text.trim(),
                                        email: _email.text.trim(),
                                        password: _password.text.trim(),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          backgroundColor: Colors.grey.shade800,
                                          content: CustomText(
                                            "Please fill all fields correctly",
                                            color: Colors.white,
                                          ),
                                        ),
                                      );
                                    }
                                  },
                                ),
                          Gap(30.h),

                          // If you  have an Account
                          Row(
                            spacing: 6.w,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CustomText(
                                "هل لديك حساب بالفعل؟",
                                color: Colors.black54,
                                fontSize: 12.sp,
                              ),
                              GestureDetector(
                                onTap: () =>
                                    context.pushNamed(Routes.loginScreen),
                                child: CustomText(
                                  "تسجيل الدخول",
                                  color: ColorsManager.mainGreenColor,
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Gap(80.h),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
