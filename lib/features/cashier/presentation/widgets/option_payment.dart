import 'package:flutter/material.dart';
import 'package:project_skripsi/core/constant/colors.dart';

class OptionPayment extends StatelessWidget {
  final VoidCallback onCash;
  final VoidCallback onNonCash;

  const OptionPayment({
    super.key,
    required this.onCash,
    required this.onNonCash,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.8,
      height: 150,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        spacing: 12,
        children: [
          Expanded(
            child: GestureDetector(
              onTap: onCash,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.backgroundWhite,
                  border: Border.all(color: AppColors.bluePrimary, width: 1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 8,
                  children: [
                    Icon(Icons.monetization_on_outlined, color: AppColors.primary),
                    Text(
                      "Cash",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.bluePrimary,
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: onNonCash,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 8,
                  children: [
                    Icon(Icons.payment, color: AppColors.backgroundWhite),
                    Text(
                      "Non Cash",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.backgroundWhite,
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
