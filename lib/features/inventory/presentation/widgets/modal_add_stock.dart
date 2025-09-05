import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/features/inventory/presentation/controllers/detail_product_inventory_controller.dart';

class ModalAddStock extends StatefulWidget {
  ModalAddStock({super.key});

  final DetailProductController controller =
      Get.find<DetailProductController>();

  @override
  State<ModalAddStock> createState() => _ModalAddStockState();
}

class _ModalAddStockState extends State<ModalAddStock> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background hitam transparan
        Positioned.fill(
          child: GestureDetector(
            onTap: () {
              // Tutup modal saat background ditekan
              widget.controller.isModalStock.value = false;
            },
            child: Container(
              color: const Color(0x80000000), // Warna hitam dengan opacity 50%
            ),
          ),
        ),
        // Kontainer isi di tengah
        Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFFFF), // Warna putih
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  blurRadius: 20,
                  color: const Color(0xFF000000).withOpacity(0.2),
                ),
              ],
            ),
            height: 150,
            width: MediaQuery.of(context).size.width * 0.6, // responsif
            child: Column(
              spacing: 16,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      onPressed: () {
                        if (widget.controller.stockInput.value > 0) {
                          widget.controller.stockInput.value--;
                        }
                      },
                      icon: const Icon(Icons.remove),
                    ),
                    Obx(
                      () => Text(
                        widget.controller.stockInput.value.toString(),
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textColorPrimary,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        widget.controller.stockInput.value++;
                      },
                      icon: const Icon(Icons.add),
                    ),
                  ],
                ),
                OutlinedButton(onPressed: () {
                  widget.controller.addStock(
                    widget.controller.product.value!.id,
                    widget.controller.stockInput.value,
                  );
                  widget.controller.stockInput.value = 0;
                  widget.controller.isModalStock.value = false;
                }, child: const Text("Add")),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
