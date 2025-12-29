import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:project_skripsi/core/constant/constant.dart';
import 'package:project_skripsi/core/utils/formater.dart';
import 'package:project_skripsi/core/widgets/side_bar.dart';
import '../controllers/dashboard_controller.dart';
import '../widgets/custom_carousel.dart';

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  DashboardController get controller => Get.find<DashboardController>();
  late String _dayString;
  late String _timeString;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _updateDateTime();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        // pastikan widget masih ada
        _updateDateTime();
      }
    });
  }

  void _updateDateTime() {
    final now = DateTime.now();
    setState(() {
      _dayString = DateFormat('EEEE').format(now); // Nama hari (Sunday)
      _timeString = DateFormat('hh:mm a').format(now); // 12:20 PM
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // hentikan timer supaya tidak update lagi
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      
      var revenue = controller.revenueToday.value;
      ever(controller.revenueToday, (value) {
        revenue = value;
      });
      return Scaffold(
        body: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                bottom: 16.0,
                top: 26.0,
                right: 16.0,
                left: 36.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 24,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        _dayString,
                        style: Theme.of(context).textTheme.headlineLarge
                            ?.copyWith(color: AppColors.textColorPrimary),
                      ),
                      Text(
                        _timeString,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.textColorPrimary,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Today's revenue",
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: AppColors.textColorSecondary,
                        ),
                      ),

                      Text(
                        formatRupiah(revenue),
                        style: Theme.of(
                          context,
                        ).textTheme.displayLarge?.copyWith(
                          color: AppColors.textColorPrimary,
                          fontSize: 34,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 8,
                    children: [
                      Text(
                        "Quick Actions",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textColorPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        height: 175,
                        child: Row(
                          spacing: 8,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              flex: 3,
                              child: GestureDetector(
                                onTap: () => Get.toNamed('/cashier'),
                                child: Container(
                                  clipBehavior: Clip.hardEdge,
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: AppColors.bluePrimary,
                                      width: 1,
                                    ),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Cashier",
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodyLarge?.copyWith(
                                              color: AppColors.primary,
                                            ),
                                          ),
                                          Icon(
                                            Icons.arrow_outward_rounded,
                                            size: 32,
                                            color: AppColors.primary,
                                          ),
                                        ],
                                      ),
                                      Image.asset('assets/images/cashier.png'),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Column(
                                spacing: 8,
                                children: [
                                  _buildSmallCard(
                                    "Add New\nProduct",
                                    Colors.blue.shade100,
                                    () {
                                      Get.toNamed("/inventory/create");
                                    },
                                  ),
                                  _buildSmallCard(
                                    "Add New\nProduct",
                                    Colors.grey.shade100,
                                    () {
                                      Get.toNamed("/inventory/create");
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  CustomCarousel(),
                ],
              ),
            ),
            SideBar(),
          ],
        ),
      );
    });
  }

  Widget _buildSmallCard(String title, Color bgColor, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          width: double.infinity,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textColorPrimary,
                ),
              ),
              Icon(Icons.arrow_forward, color: Colors.black),
            ],
          ),
        ),
      ),
    );
  }
}
