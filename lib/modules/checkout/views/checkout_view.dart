import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/checkout_controller.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/circul_vibe_logo.dart';
import '../../cart/controllers/cart_controller.dart';

class CheckoutView extends GetView<CheckoutController> {
  const CheckoutView({super.key});

  @override
  Widget build(BuildContext context) {
    final cartCtrl = Get.find<CartController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.gold),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'CHECKOUT',
          style: GoogleFonts.manrope(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
            letterSpacing: 1.5,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('DELIVERY DETAILS'),
              const SizedBox(height: 16),
              _buildTextField('Full Name', controller.nameController, 'John Doe'),
              const SizedBox(height: 12),
              _buildTextField('Phone', controller.phoneController, '+92 3XX XXXXXXX',
                  keyboardType: TextInputType.phone),
              const SizedBox(height: 12),
              _buildTextField('Address', controller.addressController,
                  'House #, Street, Area'),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                        'City', controller.cityController, 'City'),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                        'Province', controller.provinceController, 'Province'),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _buildSectionTitle('ORDER NOTES'),
              const SizedBox(height: 12),
              TextFormField(
                controller: controller.notesController,
                maxLines: 3,
                style: GoogleFonts.manrope(
                  fontSize: 14,
                  color: AppColors.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: 'Any special instructions...',
                  hintStyle: GoogleFonts.manrope(
                    fontSize: 14,
                    color: AppColors.textMuted.withValues(alpha: 0.5),
                  ),
                  filled: true,
                  fillColor: AppColors.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: AppColors.gold),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildSectionTitle('ORDER SUMMARY'),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Obx(() => _buildSummaryRow(
                        'Items (${cartCtrl.itemCount})',
                        'PKR ${cartCtrl.subtotal.toStringAsFixed(0)}')),
                    const SizedBox(height: 8),
                    Obx(() => _buildSummaryRow('Delivery',
                        'PKR ${cartCtrl.deliveryFee.toStringAsFixed(0)}')),
                    const Divider(color: AppColors.background, height: 20),
                    Obx(() => _buildSummaryRow(
                          'Total',
                          'PKR ${cartCtrl.totalAmount.toStringAsFixed(0)}',
                          isBold: true,
                          isGold: true,
                        )),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _buildSectionTitle('PAYMENT METHOD'),
              const SizedBox(height: 12),
              Obx(() => Column(
                    children: [
                      _buildPaymentOption('cod', 'Cash on Delivery',
                          Icons.money),
                      const SizedBox(height: 8),
                      _buildPaymentOption(
                          'card', 'Credit/Debit Card', Icons.credit_card),
                      const SizedBox(height: 8),
                      _buildPaymentOption(
                          'jazzcash', 'JazzCash', Icons.phone_android),
                      const SizedBox(height: 8),
                      _buildPaymentOption(
                          'easypaisa', 'Easypaisa', Icons.phone_android),
                    ],
                  )),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: Obx(() => ElevatedButton(
                      onPressed: controller.isPlacingOrder.value
                          ? null
                          : controller.placeOrder,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.gold,
                        foregroundColor: AppColors.background,
                        disabledBackgroundColor: AppColors.gold.withValues(alpha: 0.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: controller.isPlacingOrder.value
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.background,
                              ),
                            )
                          : Text(
                              'PLACE ORDER',
                              style: GoogleFonts.manrope(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.5,
                              ),
                            ),
                    )),
              ),
              const SizedBox(height: 16),
              const Center(
                child: CirculVibeLogo(fontSize: 8, color: AppColors.textMuted),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.manrope(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: AppColors.textMuted,
        letterSpacing: 1.5,
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController textController,
    String hint, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: textController,
      keyboardType: keyboardType,
      style: GoogleFonts.manrope(fontSize: 14, color: AppColors.textPrimary),
      validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.manrope(
          fontSize: 12,
          color: AppColors.textMuted,
        ),
        hintText: hint,
        hintStyle: GoogleFonts.manrope(
          fontSize: 14,
          color: AppColors.textMuted.withValues(alpha: 0.5),
        ),
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.gold),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.red),
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value,
      {bool isBold = false, bool isGold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.manrope(
            fontSize: isBold ? 15 : 13,
            fontWeight: isBold ? FontWeight.w800 : FontWeight.w400,
            color: AppColors.textPrimary,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.manrope(
            fontSize: isBold ? 15 : 13,
            fontWeight: isBold ? FontWeight.w800 : FontWeight.w600,
            color: isGold ? AppColors.gold : AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentOption(String value, String label, IconData icon) {
    return GestureDetector(
      onTap: () => controller.selectedPayment.value = value,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: controller.selectedPayment.value == value
              ? AppColors.gold.withValues(alpha: 0.1)
              : AppColors.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: controller.selectedPayment.value == value
                ? AppColors.gold
                : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            Icon(icon,
                color: controller.selectedPayment.value == value
                    ? AppColors.gold
                    : AppColors.textMuted,
                size: 20),
            const SizedBox(width: 12),
            Text(
              label,
              style: GoogleFonts.manrope(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: controller.selectedPayment.value == value
                    ? AppColors.gold
                    : AppColors.textPrimary,
              ),
            ),
            const Spacer(),
            if (controller.selectedPayment.value == value)
              const Icon(Icons.check_circle, color: AppColors.gold, size: 20),
          ],
        ),
      ),
    );
  }
}
