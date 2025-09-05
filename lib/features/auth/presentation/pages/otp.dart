import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/utils/validator/validator_input.dart';
import 'package:project_skripsi/features/auth/presentation/controllers/auth_controller.dart';

class OtpPage extends StatelessWidget {
  final controller = Get.find<AuthController>();

  OtpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                Text(
                  "Enter the 6-digit OTP sent to your email",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.textColorPrimary,
                  ),
                ),
                SizedBox(height: 8,),
                PinCodeTextField(
                  
                  textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.textColorPrimary,
                  ),
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(12),
                    borderWidth: 1,
                    activeColor: AppColors.primary,
                    fieldHeight: 50,
                    fieldWidth: 40,
                    inactiveColor: AppColors.backgroundGrey,
                    errorBorderColor: AppColors.error,
                  ),
                  validator: ValidatorInput.notEmpty,
                  animationType: AnimationType.fade,

                  length: 6,
                  appContext: context,
                  onChanged: (value) => controller.otp.value = value,
                  onCompleted: (_) => controller.verifyOtp(),
                ),
                Obx(
                  () =>
                      controller.isLoading.value
                          ? CircularProgressIndicator()
                          : OutlinedButton(
                            onPressed: controller.verifyOtp,
                            child: Text("Verify OTP"),
                          ),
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
                Get.back();
              },
            ),
          ),
        ],
      ),
    );
  }
}
