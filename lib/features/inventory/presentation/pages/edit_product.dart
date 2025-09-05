import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/utils/validator/validator_input.dart';
import 'package:project_skripsi/core/widgets/dropdown_field.dart';
import 'package:project_skripsi/core/widgets/number_field.dart';
import 'package:project_skripsi/core/widgets/text_field.dart';
import 'package:project_skripsi/features/inventory/presentation/controllers/inventory_controller.dart';

class EditProductPage extends StatefulWidget {
  const EditProductPage({super.key});

  @override
  State<EditProductPage> createState() => _EditProductPageState();
}

class _EditProductPageState extends State<EditProductPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _descController;
  late TextEditingController _priceController;

  InventoryController get controller => Get.find<InventoryController>();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: controller.product.value?.name,
    );
    _descController = TextEditingController(
      text: controller.product.value?.description,
    );
    _priceController = TextEditingController(
      text: controller.product.value?.price.toString(),
    );

    final id = Get.parameters['id'];
    if (id != null) {
      controller.id.value = id;
    }

    // kalau ada gambar lama, set ke controller
    if (controller.product.value?.imageUrl != null) {
      controller.setInitialImage(controller.product.value!.imageUrl!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Product")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Obx(() {
          final file = controller.selectedImage.value;
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }
          return Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Form(
                key: _formKey,
                child: Column(
                  spacing: 8,
                  children: [
                    file != null
                        ? Image.file(
                          file,
                          width: 150,
                          height: 150,
                          fit: BoxFit.cover,
                        )
                        : (controller.product.value?.imageUrl != null &&
                                controller.product.value!.imageUrl!.isNotEmpty
                            ? Image.network(
                              controller.product.value!.imageUrl!,
                              width: 150,
                              height: 150,
                              fit: BoxFit.cover,
                            )
                            : Container(
                              width: 150,
                              height: 150,
                              color: Colors.grey.shade200,
                              child: const Icon(
                                Icons.image,
                                size: 50,
                                color: Colors.grey,
                              ),
                            )),

                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.photo),
                            label: const Text("Pilih dari Galeri"),
                            onPressed: controller.pickImageFromGallery,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.delete),
                            label: const Text("Hapus"),
                            onPressed: controller.clearImage,
                          ),
                        ),
                      ],
                    ),

                    CustomTextField(
                      controller: _nameController,
                      labelText: "Product Name",
                      hintText: "Masukkan nama produk",
                      onChanged: (value) => controller.nameCtrl.value = value,
                      // validator: ValidatorInput.notEmptyWithName(
                      //   "Product Name",
                      // ),
                    ),
                    CustomTextField(
                      controller: _descController,
                      labelText: "Description",
                      hintText: "Masukkan deskripsi produk",
                      onChanged: (value) => controller.descCtrl.value = value,
                      // validator: ValidatorInput.notEmptyWithName("Description"),
                    ),
                    CustomNumberField(
                      controller: _priceController,
                      labelText: "Price",
                      hintText: "Masukkan harga produk",
                      onChanged:
                          (value) =>
                              controller.priceCtrl.value =
                                  int.tryParse(value) ?? 0,
                      // validator: ValidatorInput.notEmptyWithName("Price"),
                    ),

                    CustomDropdownField(
                      labelText: "Kategori",
                      hintText: "Pilih kategori produk",
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  controller.submitUpdate();
                },
                child: const Text("Update Product"),
              ),
            ],
          );
        }),
      ),
    );
  }
}
