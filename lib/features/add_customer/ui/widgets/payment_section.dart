import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:tafseel_app/core/theming/colors.dart';
import 'package:tafseel_app/core/widgets/custom_text.dart';
import 'package:tafseel_app/features/add_customer/ui/widgets/build_text_field.dart';

class PaymentSection extends StatefulWidget {
  const PaymentSection({
    super.key,
    required this.priceController,
    required this.paidController,
  });

  final TextEditingController priceController;
  final TextEditingController paidController;

  @override
  State<PaymentSection> createState() => _PaymentSectionState();
}

class _PaymentSectionState extends State<PaymentSection> {
  final FocusNode _priceFocus = FocusNode();
  final FocusNode _paidFocus = FocusNode();

  double _totalPrice = 0.0;
  double _paidAmount = 0.0;

  @override
  void initState() {
    super.initState();

    _updatePaymentSummary();

    widget.priceController.addListener(_updatePaymentSummary);
    widget.paidController.addListener(_updatePaymentSummary);
  }

  @override
  void dispose() {
    widget.priceController.removeListener(_updatePaymentSummary);
    widget.paidController.removeListener(_updatePaymentSummary);

    _priceFocus.dispose();
    _paidFocus.dispose();

    super.dispose();
  }

  void _updatePaymentSummary() {
    final total = double.tryParse(widget.priceController.text.trim()) ?? 0.0;
    final paid = double.tryParse(widget.paidController.text.trim()) ?? 0.0;

    if (mounted) {
      setState(() {
        _totalPrice = total;
        _paidAmount = paid;
      });
    }
  }

  double get _remaining =>
      (_totalPrice - _paidAmount).clamp(0, double.infinity);

  String get _status {
    if (_paidAmount <= 0) return "لم يدفع";
    if (_paidAmount >= _totalPrice && _totalPrice > 0) return "خالص";
    return "دفع جزء";
  }

  Color get _statusColor {
    switch (_status) {
      case "خالص":
        return Colors.green.shade600;
      case "دفع جزء":
        return Colors.orange.shade600;
      default:
        return Colors.red.shade600;
    }
  }

  IconData get _statusIcon {
    switch (_status) {
      case "خالص":
        return Icons.check_circle_outline;
      case "دفع جزء":
        return Icons.timelapse_outlined;
      default:
        return Icons.cancel_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Header
        Row(
          children: [
            Icon(
              Icons.price_change,
              color: ColorsManager.mainGreenColor,
              size: 18.sp,
            ),
            Gap(6.w),
            CustomText(
              "الحساب",
              fontSize: 15.sp,
              color: ColorsManager.mainGreenColor,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),

        Gap(16.h),

        /// Inputs
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText("السعر الكلي", fontSize: 13.sp),
                  Gap(6.h),
                  BuildTextField(
                    controller: widget.priceController,
                    focusNode: _priceFocus,
                    hintText: '0.0',
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    prefixIcon: Icon(
                      Icons.receipt_long_outlined,
                      color: ColorsManager.mainGreenColor,
                      size: 18.sp,
                    ),
                    onSubmitted: (_) =>
                        FocusScope.of(context).requestFocus(_paidFocus),
                  ),
                ],
              ),
            ),

            Gap(12.w),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText("المبلغ المدفوع", fontSize: 13.sp),
                  Gap(6.h),
                  BuildTextField(
                    controller: widget.paidController,
                    focusNode: _paidFocus,
                    hintText: '0.0',
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    prefixIcon: Icon(
                      Icons.payments_outlined,
                      color: Colors.green.shade500,
                      size: 18.sp,
                    ),
                    onSubmitted: (_) => FocusScope.of(context).unfocus(),
                  ),
                ],
              ),
            ),
          ],
        ),

        Gap(16.h),

        /// Summary Card
        _buildPaymentSummaryCard(),
      ],
    );
  }

  Widget _buildPaymentSummaryCard() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: _statusColor.withValues(alpha: .05),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: _statusColor.withValues(alpha: .3),
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          /// Status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText("الحالة", fontSize: 13.sp, color: Colors.black54),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: _statusColor.withValues(alpha: .12),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(_statusIcon, color: _statusColor, size: 14.sp),
                    Gap(4.w),
                    CustomText(
                      _status,
                      fontSize: 12.sp,
                      color: _statusColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ],
                ),
              ),
            ],
          ),

          Gap(10.h),
          Divider(color: _statusColor.withValues(alpha: .2)),
          Gap(10.h),

          _buildSummaryRow(
            label: "السعر الكلي",
            value: "${_totalPrice.toStringAsFixed(1)} ج",
            color: Colors.black87,
          ),

          Gap(6.h),

          _buildSummaryRow(
            label: "المدفوع",
            value: "${_paidAmount.toStringAsFixed(1)} ج",
            color: Colors.green.shade600,
          ),

          Gap(6.h),

          _buildSummaryRow(
            label: "الباقي",
            value: "${_remaining.toStringAsFixed(1)} ج",
            color: _remaining > 0 ? Colors.red.shade600 : Colors.green.shade600,
            isBold: true,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow({
    required String label,
    required String value,
    required Color color,
    bool isBold = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(label, fontSize: 13.sp, color: Colors.black54),
        CustomText(
          value,
          fontSize: 13.sp,
          color: color,
          fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
        ),
      ],
    );
  }
}
