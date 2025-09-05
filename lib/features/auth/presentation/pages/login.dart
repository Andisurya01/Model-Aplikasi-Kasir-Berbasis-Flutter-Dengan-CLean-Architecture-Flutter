import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/widgets/password_field.dart';
import 'package:project_skripsi/core/widgets/text_field.dart';
import 'package:project_skripsi/features/auth/presentation/controllers/auth_controller.dart';
import 'package:project_skripsi/features/auth/presentation/widgets/custom_modal.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();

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
                  spacing: 8,
                  children: [
                    Text(
                      "Welcome back! Log in to continue your activities.",
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textColorPrimary,
                      ),
                    ),
                    const SizedBox(height: 24),
                    CustomTextField(
                      controller: _emailController,
                      labelText: "Email",
                      hintText: "Masukkan email",
                    ),
                    PasswordField(controller: _passwordController),
                    TextButton(
                      onPressed: () {
                        // Aksi ketika ditekan
                        Get.toNamed('/verification_email');
                        print("Link ditekan");
                      },
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero, // hilangkan padding default
                        minimumSize: const Size(0, 0), // hilangkan minimum size
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(
                        "Forget password?",
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: AppColors.textColorSecondary,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),
                    // Tombol login
                    OutlinedButton(
                      onPressed:
                          authController.isLoading.value
                              ? null
                              : () {
                                if (_formKey.currentState!.validate()) {
                                  authController.login(
                                    _emailController.text.trim(),
                                    _passwordController.text.trim(),
                                  );
                                }
                              },
                      child:
                          authController.isLoading.value
                              ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                              : const Text("Login"),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
