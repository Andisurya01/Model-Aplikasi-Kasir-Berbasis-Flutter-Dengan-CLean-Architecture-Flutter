import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/features/report/presentation/controllers/report_controller.dart';

class SwitchDataChart extends StatefulWidget {
  SwitchDataChart({
    super.key,
    this.options,
    required this.selectedOption,
    required this.onOptionSelected,
  });

  final List<String>? options;
  final String selectedOption;
  final ValueChanged<String> onOptionSelected;

  @override
  State<SwitchDataChart> createState() => _SwitchDataChartState();
}

class _SwitchDataChartState extends State<SwitchDataChart> {
  final List<String> options = ['Best Seller', 'Slow Moving'];

  ReportController get controller => Get.find<ReportController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.0),
        color: AppColors.backgroundLight,
      ),
      padding: const EdgeInsets.all(4.0),
      height: 40,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children:
            options.map((option) {
              final isSelected =
                  option == controller.selectedProductChart.value;
              return ChoiceChip(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  side: const BorderSide(color: Colors.transparent),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 8.0,
                  vertical: 4.0,
                ),
                showCheckmark: false,
                label: Text(
                  option,
                  style: TextStyle(
                    color:
                        isSelected
                            ? AppColors.textColorPrimary
                            : AppColors.textColorSecondary,
                  ),
                ),
                selected: isSelected,
                selectedColor: AppColors.backgroundWhite,
                backgroundColor: AppColors.backgroundLight,
                elevation: 0,
                onSelected: (selected) {
                  if (selected) {
                    controller.selectedProductChart.value = option;
                    controller.printSwitch();
                    widget.onOptionSelected(option);
                  }
                },
              );
            }).toList(),
      ),
    );
  }
}
