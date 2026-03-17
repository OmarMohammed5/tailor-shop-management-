import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:tafseel_app/core/data/cubit/customer_cubit.dart';
import 'package:tafseel_app/core/helpers/extensions.dart';
import 'package:tafseel_app/core/routing/routes.dart';
import 'package:tafseel_app/core/theming/colors.dart';
import 'package:tafseel_app/core/widgets/custom_text.dart';
import 'package:tafseel_app/features/auth/data/cubit/auth_cubit.dart';
import 'package:tafseel_app/features/auth/widgets/create_account_button.dart';
import 'package:tafseel_app/features/auth/widgets/custom_button.dart';
import 'package:tafseel_app/features/auth/widgets/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  bool isPasswordVisible = false;
  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: PopScope(
        canPop: false,
        child: Scaffold(
          resizeToAvoidBottomInset: true,
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 18.w),
                child: BlocConsumer<AuthCubit, AuthState>(
                  listener: (context, state) {
                    if (state is LoginSuccess) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: CustomText(
                            "تم تسجيل الدخول بنجاح",
                            color: Colors.white,
                          ),
                        ),
                      );
                      context.read<CustomerCubit>().loadCustomers();
                      context.pushReplacementNamed(Routes.homeScreen);
                    } else if (state is AuthError) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: CustomText(
                            "البريد الإلكتروني أو كلمة المرور غير صحيحة. يرجى التحقق والمحاولة مرة أخرى",
                            fontSize: 11.sp,
                            color: Colors.white,
                          ),
                        ),
                      );
                      return;
                    }
                  },
                  builder: (context, state) {
                    return Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          Image.asset("assets/images/logo.png", width: 220.w),

                          CustomText(
                            "مرحبا بعودتك !",
                            color: Colors.black87,
                            fontWeight: FontWeight.bold,
                            fontSize: 18.sp,
                          ),
                          Gap(12.h),
                          CustomText(
                            "قم بتسجيل الدخول لمتابعة طلباتك",
                            color: Colors.black45,
                            fontSize: 13.sp,
                          ),
                          Gap(25.h),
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
                          CustomTextField(
                            controller: _email,
                            inputFormatters: [
                              FilteringTextInputFormatter.deny(RegExp(r"\s")),
                            ],
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Field is Required";
                              }
                              if (value.contains(" ")) {
                                return "Password Cannot Contains Spaces";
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

                          Gap(25.h),
                          state is AuthLoading
                              ? CupertinoActivityIndicator(
                                  color: ColorsManager.mainGreenColor,
                                )
                              : CustomButton(
                                  title: "تسجيل الدخول",
                                  onPressed: () {
                                    if (_formKey.currentState!.validate()) {
                                      context.read<AuthCubit>().logIn(
                                        email: _email.text,
                                        password: _password.text.trim(),
                                      );
                                    }
                                  },
                                ),
                          Gap(30.h),
                          // If you dont have an Account
                          CreateAccountButton(),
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
