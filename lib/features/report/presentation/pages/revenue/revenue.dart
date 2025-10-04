import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/features/dashboard/presentation/controllers/dashboard_controller.dart';
import 'package:project_skripsi/features/report/presentation/controllers/report_controller.dart';
import 'package:project_skripsi/features/report/presentation/widgets/date_picker_range.dart';

class RevenueReport extends StatelessWidget {
  const RevenueReport({super.key});

  ReportController get controller => Get.find<ReportController>();
  DashboardController get dashboardController =>
      Get.find<DashboardController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Revenue Report')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Obx(() {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              Row(
                children: [
                  // Cash
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.red.shade50,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.trending_down_rounded,
                              color: Colors.red,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Cash",
                                style: Theme.of(
                                  context,
                                ).textTheme.bodyMedium?.copyWith(
                                  color: Colors.grey.shade600,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                controller.cashRevenue.toString(),
                                style: Theme.of(
                                  context,
                                ).textTheme.titleLarge?.copyWith(
                                  color: Colors.black87,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Non-Cash
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      margin: const EdgeInsets.only(left: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade200,
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.green.shade50,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.trending_up_rounded,
                              color: Colors.green,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Non-Cash",
                                style: Theme.of(
                                  context,
                                ).textTheme.bodyMedium?.copyWith(
                                  color: Colors.grey.shade600,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                controller.nonCashRevenue.toString(),
                                style: Theme.of(
                                  context,
                                ).textTheme.titleLarge?.copyWith(
                                  color: Colors.black87,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  spacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Revenue Report',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: AppColors.textColorPrimary),
                        ),
                        DateRangePickerField(),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 0,
                      children: [
                        Text(
                          'Total revenue',
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(color: AppColors.textColorSecondary),
                        ),
                        Text(
                          "Rp.${controller.totalRevenue.value.toString()}",
                          style: Theme.of(
                            context,
                          ).textTheme.bodyLarge?.copyWith(
                            color: AppColors.textColorPrimary,
                            fontSize: 32,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 300,
                      child: LineChart(
                        duration: Duration(milliseconds: 500),
                        LineChartData(
                          showingTooltipIndicators: const [],
                          backgroundColor: Colors.white,
                          lineTouchData: LineTouchData(
                            touchTooltipData: LineTouchTooltipData(
                              getTooltipColor:
                                  (spot) =>
                                      AppColors
                                          .backgroundLight, // biar bisa custom pakai BoxDecoration
                              getTooltipItems: (touchedSpots) {
                                return touchedSpots.map((spot) {
                                  return LineTooltipItem(
                                    "Rp.${(spot.y)}",
                                    const TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),

                                    textAlign: TextAlign.center,
                                  );
                                }).toList();
                              },
                              fitInsideHorizontally: true,
                              fitInsideVertically: true,
                              tooltipBorderRadius: BorderRadius.circular(8),
                              tooltipPadding: const EdgeInsets.all(8),
                              tooltipMargin: 8,
                              tooltipBorder: BorderSide(
                                color: Colors.grey.shade300,
                              ),
                            ),
                          ),
                          titlesData: FlTitlesData(
                            leftTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                reservedSize: 40,
                                getTitlesWidget: (value, meta) {
                                  if (value == 0) return const Text("0");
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
                                reservedSize: 64,
                                interval: 1,

                                getTitlesWidget: (value, meta) {
                                  int index = value.toInt();
                                  if (index < 0 ||
                                      index >=
                                          controller.summaryRevenue.length) {
                                    return const Text('');
                                  }

                                  final rawDate =
                                      controller.summaryRevenue[index].date;
                                  if (rawDate == null) return const Text('');

                                  final dateTime = DateTime.parse(
                                    rawDate.toString(),
                                  );
                                  final formatted = DateFormat(
                                    "M/d",
                                  ).format(dateTime);

                                  return RotatedBox(
                                    quarterTurns: 3,
                                    child: Text(
                                      formatted,
                                      style: Theme.of(
                                        Get.context!,
                                      ).textTheme.bodySmall?.copyWith(
                                        color: AppColors.textColorPrimary,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          gridData: FlGridData(
                            show: true,
                            drawVerticalLine: false,
                            horizontalInterval: 1000000,
                            getDrawingHorizontalLine: (value) {
                              return FlLine(
                                color: AppColors.backgroundGrey,
                                strokeWidth: 1,
                              );
                            },
                          ),
                          borderData: FlBorderData(show: false),
                          lineBarsData: [
                            LineChartBarData(
                              isCurved: true,
                              color: Colors.blue,
                              barWidth: 3,
                              dotData: FlDotData(show: true),
                              belowBarData: BarAreaData(
                                show: true,
                                color: Colors.blue.withOpacity(0.2),
                              ),
                              spots:
                                  controller.summaryRevenue.asMap().entries.map(
                                    (e) {
                                      int index = e.key;
                                      double sales =
                                          (e.value.totalRevenue as num)
                                              .toDouble();
                                      return FlSpot(index.toDouble(), sales);
                                    },
                                  ).toList(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
