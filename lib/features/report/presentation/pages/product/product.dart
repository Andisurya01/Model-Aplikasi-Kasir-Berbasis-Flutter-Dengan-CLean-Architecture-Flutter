import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/features/report/presentation/controllers/report_controller.dart';
import 'package:project_skripsi/features/report/presentation/widgets/card_report_product.dart';
import 'package:project_skripsi/features/report/presentation/widgets/date_picker_range.dart';
import 'package:project_skripsi/core/widgets/pagination_widget.dart';
import 'package:project_skripsi/features/report/presentation/widgets/switch_data_chart.dart';

class ProductReport extends StatefulWidget {
  const ProductReport({super.key});

  @override
  State<ProductReport> createState() => _ProductReportState();
}

class _ProductReportState extends State<ProductReport> {
  ReportController get controller => Get.find<ReportController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product Report')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Obx(() {
            // Ambil data sesuai pilihan
            final data =
                controller.selectedProductChart.value == 'Slow Moving'
                    ? controller.slowMovingProducts.toList()
                    : controller.bestSellerProducts.toList();

            return Column(
              children: [
                // switcher Best Seller / Slow Moving
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            spacing: 8,
                            children: [
                              SizedBox(
                                width: 16,
                                height: 36,
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: Colors.blue,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ),
                              Text(
                                'Product',
                                style: Theme.of(
                                  context,
                                ).textTheme.bodyLarge?.copyWith(
                                  color: AppColors.textColorPrimary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),

                          SwitchDataChart(
                            selectedOption:
                                controller.selectedProductChart.value,
                            onOptionSelected: (option) {
                              controller.selectedProductChart.value = option;
                              if (option == 'Best Seller') {
                                controller.fetchBestSellerProducts();
                              } else {
                                controller.fetchSlowMovingProducts();
                              }
                            },
                          ),
                        ],
                      ),
                      // chart
                      SizedBox(
                        height: 300,
                        width: double.infinity,
                        child: BarChart(
                          BarChartData(
                            maxY:
                                data.isNotEmpty
                                    ? (data
                                            .map((e) => e.totalQuantity ?? 0)
                                            .reduce((a, b) => a > b ? a : b) *
                                        1.2)
                                    : 10,
                            barGroups:
                                data.asMap().entries.map((entry) {
                                  return BarChartGroupData(
                                    x: entry.key,
                                    barRods: [
                                      BarChartRodData(
                                        toY:
                                            entry.value.totalQuantity
                                                ?.toDouble() ??
                                            0,
                                        color: Colors.blue,
                                        width: 16,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ],
                                  );
                                }).toList(),
                            titlesData: FlTitlesData(
                              leftTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  reservedSize: 40,
                                  getTitlesWidget: (value, meta) {
                                    return Text(
                                      "${(value ~/ 1000000)}Jt",
                                      style: Theme.of(
                                        Get.context!,
                                      ).textTheme.bodySmall?.copyWith(
                                        color: AppColors.textColorPrimary,
                                      ),
                                    );
                                  },
                                ),
                              ),
                              bottomTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  reservedSize: 20,
                                  getTitlesWidget: (value, meta) {
                                    const style = TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    );
                                    return RotatedBox(
                                      quarterTurns: 3,
                                      child: Text(
                                        "P${value.toInt()}",
                                        style: style,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.backgroundWhite,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Row(
                        spacing: 8,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 16,
                            height: 36,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: Colors.blue,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Top Product',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.bodyLarge?.copyWith(
                                    color: AppColors.textColorPrimary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                DateRangePickerField(),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'Product',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textColorSecondary,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'Revenue & Sold',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textColorSecondary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Divider(),
                        ],
                      ),
                      ListView(
                        shrinkWrap: true,
                        padding: const EdgeInsets.only(top: 8),
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          if (controller.topProducts.isEmpty)
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Text(
                                'No products found.',
                                style: Theme.of(
                                  context,
                                ).textTheme.bodyMedium?.copyWith(
                                  color: AppColors.textColorSecondary,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            )
                          else
                            ...controller.topProducts.map((product) {
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 4.0),
                                child: CardReportProduct(
                                  productName: product.productName ?? 'Unknown',
                                  productPrice:
                                      product.totalRevenue?.toStringAsFixed(0) ??
                                          '0',
                                  quantity:
                                      product.totalQuantity?.toString() ?? '0',
                                ),
                              );
                            }).toList(),
                        ],
                      ),
                    ],
                  ),
                ),

                PaginationWidget(
                  controller: controller,
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
