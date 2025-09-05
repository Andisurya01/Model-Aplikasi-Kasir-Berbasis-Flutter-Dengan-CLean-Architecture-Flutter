import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/utils/validator/validator_input.dart';
import 'package:project_skripsi/core/widgets/text_field.dart';
import 'package:project_skripsi/features/auth/presentation/controllers/auth_controller.dart';
import 'package:project_skripsi/features/auth/presentation/widgets/custom_modal.dart';

class EmailVerificationPage extends StatelessWidget {
  EmailVerificationPage({super.key});
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  AuthController get authController => Get.find<AuthController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(21.0),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      "I will send a password reset to the email address you provided.",
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textColorPrimary,
                      ),
                    ),
                    const SizedBox(height: 24),
                    CustomTextField(
                      controller: _emailController,
                      labelText: "Email",
                      hintText: "email@email.com",
                      validator: ValidatorInput.email,
                      onChanged: (value) {
                        authController.email.value = value;
                      },
                    ),

                    const SizedBox(height: 24),
                    // Tombol login
                    OutlinedButton(
                      onPressed: authController.isLoading.value
                          ? null
                          : () {
                              if (_formKey.currentState!.validate()) {
                                authController.requestOtp(
                                );
                              }
                            },
                      child: authController.isLoading.value
                          ? const CircularProgressIndicator(
                              color: Colors.white,
                            )
                          : const Text("Get OTP"),
                    ),
                  ],
                ),
              ),
            ),

            if (authController.errorMessage.value.isNotEmpty)
              CustomModal(
                onClose: () => authController.errorMessage.value = '',
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      authController.errorMessage.value,
                      style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            Positioned(
              top: 40,
              left: 16,
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded),
                onPressed: () {
                  // inventoryController.fetch();
                  Get.back();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
