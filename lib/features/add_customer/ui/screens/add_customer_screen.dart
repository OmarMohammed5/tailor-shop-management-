import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:tafseel_app/core/data/models/customer_model.dart';
import 'package:tafseel_app/core/service/customer_form_data.dart';
import 'package:tafseel_app/core/service/customer_form_service.dart';
import 'package:tafseel_app/core/widgets/custom_app_bar.dart';
import 'package:tafseel_app/core/widgets/custom_text.dart';
import 'package:tafseel_app/features/add_customer/ui/widgets/customer_data_section.dart';
import 'package:tafseel_app/features/add_customer/ui/widgets/measurements_data_section.dart';
import 'package:tafseel_app/features/add_customer/ui/widgets/payment_section.dart';
import 'package:tafseel_app/features/add_customer/ui/widgets/save_button.dart';

class AddCustomerScreen extends StatefulWidget {
  const AddCustomerScreen({super.key, this.customer});
  final CustomerModel? customer;

  @override
  State<AddCustomerScreen> createState() => _AddCustomerScreenState();
}

class _AddCustomerScreenState extends State<AddCustomerScreen> {
  final CustomerFormService _service = CustomerFormService();

  Future<void> _saveCustomer() async {
    if (_nameController.text.trim().isEmpty ||
        _phoneController.text.trim().isEmpty ||
        _priceController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("يرجى ادخال البيانات")));
      return;
    }

    final formData = CustomerFormData(
      name: _nameController.text.trim(),
      phone: _phoneController.text.trim(),
      total: double.tryParse(_priceController.text) ?? 0,
      paid: double.tryParse(_paidController.text) ?? 0,
      length: double.tryParse(_lengthController.text) ?? 0,
      shoulder: double.tryParse(_shoulderController.text) ?? 0,
      chest: double.tryParse(_chestController.text) ?? 0,
      waist: double.tryParse(_waistController.text) ?? 0,
      neck: double.tryParse(_neckController.text) ?? 0,
      sleeve: double.tryParse(_sleeveController.text) ?? 0,
      width: double.tryParse(_widthController.text) ?? 0,
      elZeel: double.tryParse(_elZeelController.text) ?? 0,
      notes: _notesController.text.trim(),
    );

    await _service.saveCustomer(
      context: context,
      data: formData,
      existingCustomer: widget.customer,
    );

    if (mounted) {
      Navigator.pop(context);
    }
  }

  // Controllers
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _priceController = TextEditingController();
  final _paidController = TextEditingController();
  final _lengthController = TextEditingController();
  final _shoulderController = TextEditingController();
  final _chestController = TextEditingController();
  final _waistController = TextEditingController();
  final _neckController = TextEditingController();
  final _sleeveController = TextEditingController();
  final _widthController = TextEditingController();
  final _elZeelController = TextEditingController();

  final _notesController = TextEditingController();
  final _scrollController = ScrollController();

  final FocusNode _nameFocus = FocusNode();
  final FocusNode _phoneFocus = FocusNode();
  final FocusNode _lengthFocus = FocusNode();
  final FocusNode _shoulderFocus = FocusNode();
  final FocusNode _chestFocus = FocusNode();
  final FocusNode _waistFocus = FocusNode();
  final FocusNode _neckFocus = FocusNode();
  final FocusNode _sleeveFocus = FocusNode();
  final FocusNode _widthFocus = FocusNode();
  final FocusNode _elZeelFocus = FocusNode();

  final FocusNode _notesFocus = FocusNode();

  @override
  void initState() {
    super.initState();

    if (widget.customer != null) {
      final c = widget.customer!;

      _nameController.text = c.name;
      _phoneController.text = c.phone;
      _priceController.text = c.totalPrice.toString();
      _paidController.text = c.paidAmount.toString();

      _lengthController.text = c.measurements.length.toString();
      _shoulderController.text = c.measurements.shoulder.toString();
      _chestController.text = c.measurements.chest.toString();
      _waistController.text = c.measurements.waist.toString();
      _neckController.text = c.measurements.neck.toString();
      _sleeveController.text = c.measurements.sleeve.toString();
      _notesController.text = c.measurements.notes;
    }
  }

  @override
  void dispose() {
    // Controllers
    _nameController.dispose();
    _phoneController.dispose();
    _priceController.dispose();
    _paidController.dispose();
    _lengthController.dispose();
    _shoulderController.dispose();
    _chestController.dispose();
    _waistController.dispose();
    _neckController.dispose();
    _sleeveController.dispose();
    _widthController.dispose();
    _elZeelController.dispose();
    _notesController.dispose();
    _scrollController.dispose();
    // Focus Node
    _nameFocus.dispose();
    _phoneFocus.dispose();
    _lengthFocus.dispose();
    _shoulderFocus.dispose();
    _chestFocus.dispose();
    _waistFocus.dispose();
    _neckFocus.dispose();
    _sleeveFocus.dispose();
    _widthFocus.dispose();
    _elZeelFocus.dispose();
    _notesFocus.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: CustomAppBar(
          widget: CustomText(
            widget.customer == null ? "إضافة زبون جديد" : "تعديل بيانات الزبون",
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
          ),
          leading: true,
          actions: false,
        ),
        body: SingleChildScrollView(
          controller: _scrollController,
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(10.h),

              /// Customer Section
              CustomerDataSection(
                nameController: _nameController,
                phoneController: _phoneController,
                nameFocus: _nameFocus,
                phoneFocus: _phoneFocus,
                lengthFocus: _lengthFocus,
              ),

              /// Measurements Section
              MeasurementsDataSection(
                lengthController: _lengthController,
                shoulderController: _shoulderController,
                chestController: _chestController,
                waistController: _waistController,
                neckController: _neckController,
                sleeveController: _sleeveController,
                notesController: _notesController,
                lengthFocus: _lengthFocus,
                shoulderFocus: _shoulderFocus,
                chestFocus: _chestFocus,
                waistFocus: _waistFocus,
                neckFocus: _neckFocus,
                sleeveFocus: _sleeveFocus,
                notesFocus: _notesFocus,
                widthController: _widthController,
                elZeelController: _elZeelController,
                widthFocus: _widthFocus,
                elZeelFocus: _elZeelFocus,
              ),

              /// Payment Section
              PaymentSection(
                priceController: _priceController,
                paidController: _paidController,
              ),

              Gap(20.h),

              SaveButton(
                title: widget.customer == null
                    ? "حفظ البيانات"
                    : "تعديل البيانات",
                onSave: () {
                  _saveCustomer();
                },
                icon: widget.customer == null ? Icons.save : Icons.edit,
              ),

              Gap(24.h),
            ],
          ),
        ),
      ),
    );
  }
}
