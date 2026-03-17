import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:tafseel_app/core/data/cubit/customer_cubit.dart';
import 'package:tafseel_app/core/data/models/customer_model.dart';
import 'package:tafseel_app/core/helpers/extensions.dart';
import 'package:tafseel_app/core/routing/routes.dart';
import 'package:tafseel_app/core/theming/colors.dart';
import 'package:tafseel_app/core/widgets/custom_app_bar.dart';
import 'package:tafseel_app/core/widgets/custom_text.dart';

class CustomerDetailsScreen extends StatelessWidget {
  const CustomerDetailsScreen({super.key, required this.customer});
  final CustomerModel customer;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        leading: true,
        actions: false,
        widget: CustomText(
          "تفاصيل الزبون",
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            Gap(20.h),

            //  Profile Section
            CircleAvatar(
              radius: 45.r,
              backgroundColor: ColorsManager.mainGreenColor,
              child: CustomText(
                customer.name[0].toUpperCase(),
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20.sp,
              ),
            ),

            Gap(12.h),
            // Details
            BlocBuilder<CustomerCubit, CustomerState>(
              builder: (context, state) {
                if (state is CustomerLoaded) {
                  final updatedCustomer = state.customers.firstWhere(
                    (c) => c.id == customer.id,
                    orElse: () => customer,
                  );

                  return _buildBody(context, updatedCustomer);
                }
                return Center(
                  child: CupertinoActivityIndicator(
                    color: ColorsManager.mainGreenColor,
                  ),
                );
              },
            ),

            Gap(30.h),
          ],
        ),
      ),
    );
  }

  //  Widgets Helpers
  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerRight,
      child: CustomText(title, fontWeight: FontWeight.bold, fontSize: 16),
    );
  }

  Widget _cardContainer(Widget child) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.green.shade100),
      ),
      child: child,
    );
  }

  Widget _measurementRow(
    String title1,
    String value1,
    String title2,
    String value2,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _measurementItem(title1, value1),
          _measurementItem(title2, value2),
        ],
      ),
    );
  }

  Widget _measurementItem(String title, String value) {
    return Column(
      spacing: 10.h,
      children: [
        CustomText(title, color: Colors.grey.shade700),
        CustomText("$value سم", fontWeight: FontWeight.bold, fontSize: 13.sp),
      ],
    );
  }

  Widget _priceRow(String title, String value, Color color) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomText(title, fontSize: 13.sp),
          CustomText(
            value,
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 13.sp,
          ),
        ],
      ),
    );
  }

  // Body
  Widget _buildBody(BuildContext context, CustomerModel customer) {
    DateTime date = customer.createdAt.toDate();
    String formattedDate = DateFormat('d MMMM yyyy', 'ar').format(date);
    return Column(
      children: [
        // Name
        CustomText(customer.name, fontSize: 18, fontWeight: FontWeight.bold),

        Gap(10.h),
        // Phone
        CustomText(
          customer.phone,
          color: ColorsManager.mainGreenColor,
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.5,
        ),

        Gap(10.h),
        // Date
        CustomText(
          formattedDate,
          color: Colors.grey.shade600,
          fontSize: 13.sp,
          fontWeight: FontWeight.w500,
        ),

        Gap(20.h),

        //  Measurements Card
        _sectionTitle("المقاسات"),

        Gap(8.h),

        _cardContainer(
          Column(
            children: [
              _measurementRow(
                "الطول",
                customer.measurements.length.toString(),
                "الكتف",
                customer.measurements.shoulder.toString(),
              ),
              Divider(),
              _measurementRow(
                "الصدر",
                customer.measurements.chest.toString(),
                "الخصر",
                customer.measurements.waist.toString(),
              ),
              Divider(),
              _measurementRow(
                "الرقبة",
                customer.measurements.neck.toString(),
                "طول الكم",
                customer.measurements.sleeve.toString(),
              ),
              Divider(),
              _measurementRow(
                "العرض",
                customer.measurements.width.toString(),
                "الذيل",
                customer.measurements.elZeel.toString(),
              ),
            ],
          ),
        ),

        Gap(16.h),

        //  Notes Card
        _sectionTitle("ملاحظات إضافية"),

        Gap(8.h),

        _cardContainer(
          Padding(
            padding: EdgeInsets.all(12.w),
            child: CustomText(
              maxLines: 100,
              height: 1.5,
              customer.measurements.notes,
              fontSize: 13.sp,
            ),
          ),
        ),

        Gap(16.h),

        //  Price Card
        _sectionTitle("الحساب"),

        Gap(8.h),

        _cardContainer(
          Column(
            spacing: 7.h,
            children: [
              _priceRow(
                "إجمالي المبلغ",
                "${customer.totalPrice.toString()} ج",
                Colors.black,
              ),
              _priceRow(
                "المبلغ المدفوع",
                "${customer.paidAmount.toString()} ج",
                Colors.green,
              ),
              _priceRow(
                "المتبقي",
                "${customer.remaining.toString()} ج",
                Colors.red,
              ),
            ],
          ),
        ),

        Gap(20.h),

        //  Buttons
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () async {
                  final confirm = await showDialog<bool>(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      title: CustomText(
                        "حذف الزبون",
                        fontWeight: FontWeight.bold,
                        fontSize: 17.sp,
                        color: Colors.black87,
                      ),
                      content: CustomText(
                        "هل أنت متأكد أنك تريد حذف ${customer.name}؟",
                        color: Colors.black54,
                        fontSize: 14.sp,
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(ctx, false),
                          child: CustomText("إلغاء", color: Colors.black54),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(ctx, true),
                          child: CustomText(
                            "حذف",
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );

                  if (confirm != true) return;

                  if (context.mounted) {
                    context.read<CustomerCubit>().removeCustomer(customer.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: CustomText(
                          "تم حذف الزبون",
                          color: Colors.white,
                        ),
                      ),
                    );
                    context.pop();
                  }
                },

                child: Container(
                  height: 48.h,
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 4.w,
                      children: [
                        Icon(Icons.delete, color: Colors.red.shade700),
                        CustomText(
                          "حذف",
                          color: Colors.red,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Gap(12.w),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  context.pushNamed(
                    Routes.addCustomerScreen,
                    arguments: customer,
                  );
                },
                child: Container(
                  height: 48.h,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Row(
                      spacing: 4.w,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.edit_note_sharp, color: Colors.white),
                        CustomText(
                          "تعديل",
                          color: Colors.white,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
