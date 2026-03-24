import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../constants/app_colors.dart';
import '../../data/models/brand_request_model.dart';
import '../../data/repositories/firebase/firebase_brand_repository.dart';
import 'vibe_snackbar.dart';

class BrandRequestSheet extends StatefulWidget {
  const BrandRequestSheet({super.key});

  @override
  State<BrandRequestSheet> createState() => _BrandRequestSheetState();
}

class _BrandRequestSheetState extends State<BrandRequestSheet> {
  final _formKey = GlobalKey<FormState>();
  final _brandNameController = TextEditingController();
  final _userNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _ageController = TextEditingController();
  final _professionController = TextEditingController();
  final _cityController = TextEditingController();
  final _provinceController = TextEditingController();
  final _reasonController = TextEditingController();

  String _selectedGender = 'Male';
  String _selectedOrigin = 'Pakistan';
  bool _isLoading = false;

  final List<String> _genders = ['Male', 'Female', 'Other'];
  final List<String> _origins = ['Pakistan', 'Overseas Pakistani'];

  @override
  void dispose() {
    _brandNameController.dispose();
    _userNameController.dispose();
    _emailController.dispose();
    _ageController.dispose();
    _professionController.dispose();
    _cityController.dispose();
    _provinceController.dispose();
    _reasonController.dispose();
    super.dispose();
  }

  Future<void> _submitRequest() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final user = FirebaseAuth.instance.currentUser;

      final request = BrandRequestModel(
        id: '',
        brandName: _brandNameController.text.trim(),
        userName: _userNameController.text.trim(),
        email: _emailController.text.trim(),
        age: _ageController.text.trim(),
        gender: _selectedGender,
        profession: _professionController.text.trim(),
        city: _cityController.text.trim(),
        province: _provinceController.text.trim(),
        origin: _selectedOrigin,
        reason: _reasonController.text.trim(),
        status: 'pending',
        createdAt: DateTime.now(),
      );

      await FirebaseBrandRepository().submitBrandRequest(request);

      // Award 50 vibe coins
      if (user != null && !user.isAnonymous) {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .update({'vibeCoins': FieldValue.increment(50)});
      }

      if (mounted) {
        Navigator.pop(context);
        VibeSnackbar.gold('Request submitted! You earned 50 Vibe Coins 🎉');
      }
    } catch (e) {
      VibeSnackbar.error('Failed to submit request. Please try again.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      decoration: const BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.gold.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'REQUEST A BRAND',
                style: GoogleFonts.manrope(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Earn 50 Vibe Coins for every submission!',
                style: GoogleFonts.manrope(
                  fontSize: 12,
                  color: AppColors.gold,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 24),
              _buildTextField('Brand Name *', _brandNameController,
                  'Enter brand name'),
              const SizedBox(height: 16),
              _buildTextField(
                  'Your Name *', _userNameController, 'Enter your name'),
              const SizedBox(height: 16),
              _buildTextField('Email *', _emailController, 'Enter email',
                  keyboardType: TextInputType.emailAddress),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                        'Age *', _ageController, 'Age',
                        keyboardType: TextInputType.number),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Gender *',
                          style: GoogleFonts.manrope(
                            fontSize: 11,
                            color: AppColors.textMuted,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _selectedGender,
                              isExpanded: true,
                              dropdownColor: AppColors.surface,
                              style: GoogleFonts.manrope(
                                fontSize: 14,
                                color: AppColors.textPrimary,
                              ),
                              items: _genders
                                  .map((g) => DropdownMenuItem(
                                        value: g,
                                        child: Text(g),
                                      ))
                                  .toList(),
                              onChanged: (v) =>
                                  setState(() => _selectedGender = v!),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildTextField('Profession *', _professionController,
                  'e.g. Student, Designer'),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                        'City *', _cityController, 'City'),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                        'Province', _provinceController, 'Province'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                'Origin *',
                style: GoogleFonts.manrope(
                  fontSize: 11,
                  color: AppColors.textMuted,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: _origins.map((origin) {
                  final isSelected = _selectedOrigin == origin;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () =>
                          setState(() => _selectedOrigin = origin),
                      child: Container(
                        margin: EdgeInsets.only(
                          right: origin == _origins.first ? 8 : 0,
                          left: origin == _origins.last ? 8 : 0,
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.gold
                              : AppColors.surface,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            origin,
                            style: GoogleFonts.manrope(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: isSelected
                                  ? AppColors.background
                                  : AppColors.textMuted,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              _buildTextField(
                'Why should we add this brand?',
                _reasonController,
                'Tell us why...',
                maxLines: 3,
                isRequired: false,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _submitRequest,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.gold,
                    foregroundColor: AppColors.background,
                    disabledBackgroundColor: AppColors.gold.withValues(alpha: 0.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.background,
                          ),
                        )
                      : Text(
                          'SUBMIT REQUEST',
                          style: GoogleFonts.manrope(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.5,
                          ),
                        ),
                ),
              ),
              SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    String hint, {
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    bool isRequired = true,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.manrope(
            fontSize: 11,
            color: AppColors.textMuted,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          style: GoogleFonts.manrope(
            fontSize: 14,
            color: AppColors.textPrimary,
          ),
          decoration: InputDecoration(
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
              borderSide: const BorderSide(color: AppColors.gold, width: 1),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
          validator: isRequired
              ? (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'This field is required';
                  }
                  return null;
                }
              : null,
        ),
      ],
    );
  }
}
