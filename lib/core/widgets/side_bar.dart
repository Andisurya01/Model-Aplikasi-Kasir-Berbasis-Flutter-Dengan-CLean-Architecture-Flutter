import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/features/auth/presentation/controllers/auth_controller.dart';

class SideBar extends StatefulWidget {
  const SideBar({super.key});

  @override
  State<SideBar> createState() => _SideBarState();
}

class _SideBarState extends State<SideBar> {
  bool isExpanded = false;
  int selectedMenu = 0;
  AuthController authController = Get.find<AuthController>();
  final menuList = [
    {'icon': Icons.home_max_outlined, 'title': 'Home', 'route': '/main'},
    {
      'icon': Icons.inventory_2_outlined,
      'title': 'Inventory',
      'route': '/inventory',
    },
    {'icon': Icons.bar_chart_rounded, 'title': 'Report', 'route': '/report'},
    {'icon': Icons.person_outline_rounded, 'title': 'User', 'route': '/user'},
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        children: [
          // Sidebar
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: isExpanded ? 200 : 20,
            transformAlignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.backgroundWhite,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
              border: Border(right: BorderSide(color: Colors.grey.shade300)),
            ),
            child:
                isExpanded
                    ? Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            spacing: 8,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: AppColors.backgroundLight,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: IconButton(
                                  icon: Icon(
                                    color: AppColors.primary,
                                    isExpanded
                                        ? Icons.arrow_back_ios_new_rounded
                                        : null,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      isExpanded = !isExpanded;
                                    });
                                  },
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  // color: AppColors.backgroundLight,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  children: List.generate(menuList.length, (
                                    index,
                                  ) {
                                    final item = menuList[index];
                                    return // di dalam List.generate
                                    InkWell(
                                      onTap: () {
                                        setState(() {
                                          selectedMenu = index;
                                        });
                                      },
                                      child: _buildNavItem(
                                        Icon(
                                          item['icon'] as IconData,
                                          color:
                                              selectedMenu == index
                                                  ? AppColors
                                                      .textColorPrimary // warna icon kalau dipilih
                                                  : AppColors
                                                      .textColorSecondary,
                                        ),
                                        item['title'] as String,
                                        item['route'] as String,
                                        selectedMenu ==
                                            index, // kirim status selected
                                      ),
                                    );
                                  }),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: GestureDetector(
                            onTap: () {
                              authController.logout();
                            },
                            child: Container(
                              padding: const EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                color: AppColors.backgroundLight,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.start,
                                spacing: 8,
                                children: [
                                  Icon(
                                    Icons.logout_rounded,
                                    // color: AppColors.textColorSecondary,
                                  ),
                                  if (isExpanded) ...[
                                    Text(
                                      "Logout",
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodyMedium?.copyWith(
                                        color: AppColors.textColorSecondary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                    : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Transform.rotate(
                          angle:
                              isExpanded ? 0 : 1.5708, // 90 degrees in radians
                          child: GestureDetector(
                            child: Icon(
                              size: 32,
                              color: AppColors.primary,
                              isExpanded ? null : Icons.remove,
                            ),
                            onTap: () {
                              setState(() {
                                isExpanded = !isExpanded;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
          ),
          if (isExpanded)
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    isExpanded = !isExpanded;
                  });
                },
                child: Container(
                  color: AppColors.backgroundLight.withOpacity(0.2),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    Widget icon,
    String title,
    String route,
    bool isSelected,
  ) {
    return GestureDetector(
      onTap: () => Get.toNamed(route),
      child: Container(
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.backgroundLight : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          spacing: 8,
          children: [
            icon,
            if (isExpanded) ...[
              Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color:
                      isSelected
                          ? AppColors.textColorPrimary
                          : AppColors.textColorSecondary,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
