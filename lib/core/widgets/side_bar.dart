import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/services/local_storage_service.dart';
import 'package:project_skripsi/features/auth/presentation/controllers/auth_controller.dart';

class SideBar extends StatefulWidget {
  const SideBar({super.key});

  @override
  State<SideBar> createState() => _SideBarState();
}

class _SideBarState extends State<SideBar> {
  bool isExpanded = false;
  bool isReportExpanded = false;
  int selectedMenu = 0;
  int? selectedReportSubMenu;
  String? role;

  LocalStorageService localStorage = Get.find<LocalStorageService>();

  AuthController authController = Get.find<AuthController>();

  @override
  void initState() {
    super.initState();
    role = localStorage.getRole();
    print(role);
  }

  final List<Map<String, dynamic>> allMenuList = [
    {'icon': Icons.home_max_outlined, 'title': 'Home', 'route': '/main'},
    {
      'icon': Icons.inventory_2_outlined,
      'title': 'Inventory',
      'route': '/inventory',
      'adminOnly': true,
    },
    {
      'icon': Icons.bar_chart_rounded,
      'title': 'Report',
      'route': null,
      'adminOnly': true,
    },
    {
      'icon': Icons.category_outlined,
      'title': 'Category',
      'route': '/category',
      'adminOnly': true,
    },
  ];

  List<Map<String, dynamic>> get menuList {
    if (role == 'ADMIN') {
      return allMenuList;
    }

    return allMenuList.where((menu) => menu['adminOnly'] != true).toList();
  }

  final reportSubMenu = [
    {
      'icon': Icons.attach_money,
      'title': 'Revenue',
      'route': '/report/revenue',
    },
    {
      'icon': Icons.shopping_cart,
      'title': 'Product',
      'route': '/report/product',
    },
    // {
    //   'icon': Icons.inventory,
    //   'title': 'Inventory',
    //   'route': '/report/inventory',
    // },
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: isExpanded ? 200 : 20,
          transformAlignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.backgroundWhite,
            borderRadius: const BorderRadius.only(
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // tombol collapse
                            Container(
                              decoration: BoxDecoration(
                                color: AppColors.backgroundLight,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: IconButton(
                                icon: Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  color: AppColors.primary,
                                ),
                                onPressed: () {
                                  setState(() {
                                    isExpanded = !isExpanded;
                                  });
                                },
                              ),
                            ),
                            // menu utama
                            Column(
                              children: List.generate(menuList.length, (index) {
                                final item = menuList[index];
                                final isSelected = selectedMenu == index;

                                // kalau Report, kasih toggle dropdown
                                if (item['title'] == 'Report') {
                                  return Column(
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          setState(() {
                                            isReportExpanded =
                                                !isReportExpanded;
                                          });
                                        },
                                        child: _buildNavItem(
                                          Icon(
                                            size: 18,
                                            item['icon'] as IconData,
                                            color: AppColors.textColorSecondary,
                                          ),
                                          item['title'] as String,
                                          null,
                                          isSelected,
                                          isDropdown: true,
                                          isExpanded: isReportExpanded,
                                        ),
                                      ),
                                      if (isReportExpanded)
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: 16,
                                          ),
                                          child: Column(
                                            children:
                                                reportSubMenu.asMap().entries.map((
                                                  entry,
                                                ) {
                                                  final subIndex = entry.key;
                                                  final sub = entry.value;

                                                  return InkWell(
                                                    onTap: () {
                                                      setState(() {
                                                        selectedMenu =
                                                            index; // untuk mark parent Report aktif
                                                        selectedReportSubMenu =
                                                            subIndex; // untuk mark submenu aktif
                                                      });
                                                      print(sub['route']);
                                                      Get.toNamed(
                                                        sub['route']!
                                                            .toString(),
                                                      );
                                                    },
                                                    child: _buildNavItem(
                                                      Icon(
                                                        size: 16,
                                                        sub['icon'] as IconData,
                                                        color:
                                                            selectedReportSubMenu ==
                                                                    subIndex
                                                                ? AppColors
                                                                    .textColorPrimary
                                                                : AppColors
                                                                    .textColorSecondary,
                                                      ),
                                                      sub['title'] as String,
                                                      sub['route'] as String,
                                                      selectedReportSubMenu ==
                                                          subIndex, // kasih state submenu
                                                      isSubMenu: true,
                                                    ),
                                                  );
                                                }).toList(),
                                          ),
                                        ),
                                    ],
                                  );
                                }

                                // default menu
                                return InkWell(
                                  onTap: () {
                                    setState(() {
                                      selectedMenu = index;
                                    });
                                    print(item['route']);
                                    if (item['route'] != null) {
                                      Get.toNamed(item['route']!.toString());
                                    }
                                  },
                                  child: _buildNavItem(
                                    Icon(
                                      size: 18,
                                      item['icon'] as IconData,
                                      color:
                                          isSelected
                                              ? AppColors.textColorPrimary
                                              : AppColors.textColorSecondary,
                                    ),
                                    item['title'] as String,
                                    item['route'] as String?,
                                    isSelected,
                                  ),
                                );
                              }),
                            ),
                          ],
                        ),
                      ),
                      // tombol logout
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
                              spacing: 8,
                              children: [
                                const Icon(Icons.logout_rounded),
                                if (isExpanded)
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
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                  : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Transform.rotate(
                        angle: 1.5708,
                        child: GestureDetector(
                          child: Icon(
                            size: 32,
                            color: AppColors.primary,
                            Icons.remove,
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
    );
  }

  Widget _buildNavItem(
    Widget icon,
    String title,
    String? route,
    bool isSelected, {
    bool isDropdown = false,
    bool isExpanded = false,
    bool isSubMenu = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color:
            isSelected && !isSubMenu
                ? AppColors.backgroundLight
                : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        spacing: 8,
        children: [
          icon,
          if (this.isExpanded) ...[
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textColorSecondary,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
            if (isDropdown)
              Icon(
                isExpanded
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down,
                size: 16,
                color: AppColors.textColorSecondary,
              ),
          ],
        ],
      ),
    );
  }
}
