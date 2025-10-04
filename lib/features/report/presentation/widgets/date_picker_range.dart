import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/constant.dart';
import 'package:project_skripsi/features/report/presentation/controllers/report_controller.dart';

class DateRangePickerField extends StatelessWidget {
  DateRangePickerField({super.key});

  final ReportController controller = Get.find<ReportController>();

  Future<void> _pickDateRange(BuildContext context) async {
    final picked = await showCustomDateRangePicker(
      context,
      initialStartDate: controller.tesStartDate.value,
      initialEndDate: controller.tesEndDate.value,
    );

    if (picked != null) {
      controller.tesStartDate.value = picked.start;
      controller.tesEndDate.value = picked.end;

      controller.fetchSummaryRevenue();
      controller.fetchTopProductsByRevenue();
      controller.fetchTotalRevenue();
    }
  }

  Future<DateTimeRange?> showCustomDateRangePicker(
    BuildContext context, {
    DateTime? initialStartDate,
    DateTime? initialEndDate,
  }) {
    final now = DateTime.now();

    return showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 5),
      initialDateRange: DateTimeRange(
        start: initialStartDate ?? now,
        end: initialEndDate ?? now,
      ),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: Theme.of(context).copyWith(
            dialogBackgroundColor: Colors.transparent, // biar floating
            colorScheme: ColorScheme.light(
              primary: Colors.blue, // Warna utama
              onPrimary: Colors.white, // Warna teks utama
              surface: Colors.white, // Warna latar belakang
              onSurface: Colors.black, // Warna teks latar belakang
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Colors.blue, // Warna tombol
              ),
            ),
            textTheme: TextTheme(
              bodyMedium: TextStyle(color: Colors.black87), // Warna teks
            ),
          ),
          child: Stack(
            children: [
              // Background shadow
              Container(color: Colors.black54),
              // Center floating picker
              Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 160,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 16,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: child,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _pickDateRange(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade400),
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Pilih Tanggal",
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: AppColors.textColorSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
