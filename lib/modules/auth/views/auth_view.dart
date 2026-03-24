import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/auth_controller.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/circul_vibe_logo.dart';
import '../../../routes/app_routes.dart';

class AuthView extends GetView<AuthController> {
  const AuthView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.authBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              const CirculVibeLogo(
                fontSize: 12,
                color: Colors.grey,
                dotColor: AppColors.green,
              ),
              const SizedBox(height: 40),
              Obx(() => RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: GoogleFonts.manrope(
                        fontSize: 32,
                        fontWeight: FontWeight.w300,
                        color: AppColors.authText,
                      ),
                      children: [
                        TextSpan(
                          text: controller.isLogin.value
                              ? 'Welcome\n'
                              : 'Create\n',
                        ),
                        TextSpan(
                          text: controller.isLogin.value ? 'Back' : 'Account',
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ],
                    ),
                  )),
              const SizedBox(height: 40),
              Obx(() => controller.isLogin.value
                  ? const SizedBox.shrink()
                  : _buildTextField(
                      controller: controller.nameController,
                      hint: 'Full Name',
                      icon: Icons.person_outline,
                    )),
              if (!controller.isLogin.value) const SizedBox(height: 16),
              _buildTextField(
                controller: controller.emailController,
                hint: 'Email',
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              Obx(() => _buildTextField(
                    controller: controller.passwordController,
                    hint: 'Password',
                    icon: Icons.lock_outline,
                    obscure: controller.isPasswordHidden.value,
                    suffixIcon: IconButton(
                      icon: Icon(
                        controller.isPasswordHidden.value
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: Colors.grey,
                        size: 20,
                      ),
                      onPressed: () => controller.isPasswordHidden.toggle(),
                    ),
                  )),
              const SizedBox(height: 12),
              Obx(() => controller.isLogin.value
                  ? Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () =>
                            Get.toNamed(AppRoutes.FORGOT_PASSWORD),
                        child: Text(
                          'Forgot Password?',
                          style: GoogleFonts.manrope(
                            fontSize: 12,
                            color: Colors.grey,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    )
                  : Row(
                      children: [
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: Checkbox(
                            value: controller.isAgreed.value,
                            onChanged: (v) =>
                                controller.isAgreed.value = v ?? false,
                            activeColor: AppColors.authText,
                            side: const BorderSide(color: Colors.grey),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'I agree to the Terms & Conditions',
                            style: GoogleFonts.manrope(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ],
                    )),
              const SizedBox(height: 24),
              Obx(() => SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: controller.isLoading.value
                          ? null
                          : () {
                              if (controller.isLogin.value) {
                                controller.login();
                              } else {
                                controller.register();
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.authText,
                        foregroundColor: AppColors.authBg,
                        disabledBackgroundColor: Colors.grey[300],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: controller.isLoading.value
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.authBg,
                              ),
                            )
                          : Text(
                              controller.isLogin.value
                                  ? 'LOGIN'
                                  : 'SIGN UP',
                              style: GoogleFonts.manrope(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.5,
                              ),
                            ),
                    ),
                  )),
              const SizedBox(height: 24),
              Row(
                children: [
                  const Expanded(child: Divider(color: Colors.grey)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'or continue with',
                      style: GoogleFonts.manrope(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  const Expanded(child: Divider(color: Colors.grey)),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildSocialButton(Icons.g_mobiledata),
                  const SizedBox(width: 16),
                  _buildSocialButton(Icons.apple),
                  const SizedBox(width: 16),
                  _buildSocialButton(Icons.facebook),
                ],
              ),
              const SizedBox(height: 24),
              GestureDetector(
                onTap: controller.guestLogin,
                child: Text(
                  'Continue as Guest',
                  style: GoogleFonts.manrope(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Obx(() => GestureDetector(
                    onTap: () => controller.isLogin.toggle(),
                    child: RichText(
                      text: TextSpan(
                        style: GoogleFonts.manrope(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                        children: [
                          TextSpan(
                            text: controller.isLogin.value
                                ? "Don't have an account? "
                                : 'Already have an account? ',
                          ),
                          TextSpan(
                            text: controller.isLogin.value
                                ? 'Sign Up'
                                : 'Login',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppColors.authText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool obscure = false,
    Widget? suffixIcon,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscure,
      style: GoogleFonts.manrope(
        fontSize: 14,
        color: AppColors.authText,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.manrope(
          fontSize: 14,
          color: Colors.grey,
        ),
        prefixIcon: Icon(icon, color: Colors.grey, size: 20),
        suffixIcon: suffixIcon,
        filled: false,
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey, width: 0.5),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.authText, width: 1),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
      ),
    );
  }

  Widget _buildSocialButton(IconData icon) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Icon(icon, color: Colors.grey[600], size: 24),
    );
  }
}
