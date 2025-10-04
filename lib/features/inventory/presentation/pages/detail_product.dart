import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/constant/crucial.dart';
import 'package:project_skripsi/features/inventory/presentation/controllers/detail_product_inventory_controller.dart';
import 'package:project_skripsi/features/inventory/presentation/controllers/inventory_controller.dart';
import 'package:project_skripsi/features/inventory/presentation/widgets/modal_add_stock.dart';

class DetailProductInventory extends StatefulWidget {
  const DetailProductInventory({super.key});

  @override
  State<DetailProductInventory> createState() => _DetailProductInventoryState();
}

class _DetailProductInventoryState extends State<DetailProductInventory> {
  DetailProductController get controller => Get.find<DetailProductController>();
  InventoryController get inventoryController =>
      Get.find<InventoryController>();

  @override
  void initState() {
    super.initState();
    final id = Get.parameters['id'];
    if (id != null) {
      controller.fetchProduct(id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.errorMessage.value != null) {
          return Center(child: Text(controller.errorMessage.value!));
        }
        final product = controller.product.value;
        if (product == null) {
          return const Center(child: Text("Produk tidak ditemukan"));
        }

        return Stack(
          children: [
            Positioned.fill(
              top: 0,
              child: Column(
                children: [
                  Expanded(
                    flex: 4,
                    child: Container(
                      width: double.infinity,
                      color: Colors.grey.shade300,
                      child: Image.network(
                        "${AppCrucial.baseImageUrl}uploads/1755537440467-759272933.png",
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const Expanded(flex: 6, child: SizedBox()),
                ],
              ),
            ),

            DraggableScrollableSheet(
              initialChildSize: 0.65,
              minChildSize: 0.65,
              maxChildSize: 0.95,

              builder: (context, scrollController) {
                return Expanded(
                  child: Container(
                    padding: const EdgeInsets.only(left: 21, right: 21),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 24.0, bottom: 16.0),
                      child: Column(
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      controller.product.value?.category?.name ??
                                          'No Category',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey.shade400,
                                      ),
                                    ),
                            
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(
                                          child: Text(
                                            product.name ?? '',
                                            style: Theme.of(
                                              context,
                                            ).textTheme.headlineLarge?.copyWith(
                                              color: AppColors.textColorPrimary,
                                            ),
                                          ),
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              "Rp.${product.price}",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .headlineMedium
                                                  ?.copyWith(
                                                    color:
                                                        AppColors
                                                            .textColorPrimary,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    Divider(
                                      color: Colors.grey.shade300,
                                      thickness: 1,
                                    ),
                                    Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade100,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Description",
                                            style: Theme.of(
                                              context,
                                            ).textTheme.titleLarge?.copyWith(
                                              color: AppColors.textColorPrimary,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            product.description ?? '',
                                            style: Theme.of(
                                              context,
                                            ).textTheme.titleSmall?.copyWith(
                                              color: AppColors.textColorPrimary,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                            
                                Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade100,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Column(
                                    children: [
                                      ElevatedButton(
                                        onPressed: () {
                                          controller.isModalStock.value = true;
                                        },
                                        child: Text("Add Stock"),
                                      ),
                                      const SizedBox(height: 100),
                                      Obx(() {
                                        return Switch(
                                          value: controller.isActive.value,
                                          onChanged:
                                              (_) => controller.changeStatus(
                                                controller.product.value?.id ??
                                                    '',
                                              ),
                                        );
                                      }),
                                    ],
                                  ),
                                ),
                            
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      controller.isActive.value
                                          ? "Aktif"
                                          : "Tidak Aktif",
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleLarge?.copyWith(
                                        color: AppColors.backgroundDark,
                                      ),
                                    ),
                                    Text(
                                      product.stock != null && product.stock! > 0
                                          ? "Stock ${product.stock}"
                                          : "Out of Stock",
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleLarge?.copyWith(
                                        color: AppColors.textColorPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),

            /// Tombol Back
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
            Positioned(
              top: 40,
              right: 16,
              child: IconButton(
                icon: const Icon(Icons.mode_edit_outlined),
                onPressed: () {
                  Get.toNamed(
                    '/inventory/edit/${controller.product.value?.id}',
                  );
                },
              ),
            ),

            if (controller.isModalStock.value) ModalAddStock(),
          ],
        );
      }),
    );
  }
}
