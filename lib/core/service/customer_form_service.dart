import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tafseel_app/core/data/cubit/customer_cubit.dart';
import 'package:tafseel_app/core/data/models/customer_model.dart';
import 'package:tafseel_app/core/data/models/measurements_model.dart';
import 'package:tafseel_app/core/service/customer_form_data.dart';
import 'package:tafseel_app/core/widgets/custom_text.dart';

class CustomerFormService {
  Future<void> saveCustomer({
    required BuildContext context,
    required CustomerFormData data,
    CustomerModel? existingCustomer,
  }) async {
    final total = data.total;
    final paid = data.paid;

    String status;
    if (paid <= 0) {
      status = "لم يدفع";
    } else if (paid >= total && total > 0) {
      status = "خالص";
    } else {
      status = "دفع جزء";
    }

    if (existingCustomer == null) {
      final docId = FirebaseFirestore.instance.collection('customers').doc().id;

      final newCustomer = CustomerModel(
        id: docId,
        name: data.name,
        phone: data.phone,
        totalPrice: total,
        paidAmount: paid,
        remaining: (total - paid).clamp(0, double.infinity),
        status: status,
        createdAt: Timestamp.now(),
        measurements: MeasurementModel(
          length: data.length,
          shoulder: data.shoulder,
          chest: data.chest,
          waist: data.waist,
          neck: data.neck,
          sleeve: data.sleeve,
          width: data.width,
          elZeel: data.elZeel,
          notes: data.notes,
        ),
      );

      await context.read<CustomerCubit>().addCustomer(newCustomer);
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: CustomText(
            "تمت اضافة الزبون",
            color: Colors.white,
            fontSize: 13.sp,
          ),
        ),
      );
    } else {
      final updatedCustomer = CustomerModel(
        id: existingCustomer.id,
        name: data.name,
        phone: data.phone,
        totalPrice: total,
        paidAmount: paid,
        remaining: (total - paid).clamp(0, double.infinity),
        status: status,
        createdAt: existingCustomer.createdAt,
        measurements: MeasurementModel(
          length: data.length,
          shoulder: data.shoulder,
          chest: data.chest,
          waist: data.waist,
          neck: data.neck,
          sleeve: data.sleeve,
          width: data.width,
          elZeel: data.elZeel,
          notes: data.notes,
        ),
      );

      await context.read<CustomerCubit>().updateCustomer(updatedCustomer);
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: CustomText(
            "تم تحديث البيانات",
            color: Colors.white,
            fontSize: 13.sp,
          ),
        ),
      );
    }
  }
}
