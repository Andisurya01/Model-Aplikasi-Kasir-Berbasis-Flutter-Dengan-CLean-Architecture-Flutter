import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_skripsi/core/utils/validator/validator_input.dart';
import 'package:project_skripsi/core/widgets/dropdown_field.dart';
import 'package:project_skripsi/core/widgets/number_field.dart';
import 'package:project_skripsi/core/widgets/text_field.dart';
import 'package:project_skripsi/features/inventory/presentation/controllers/inventory_controller.dart';

class CreateProductPage extends StatefulWidget {
  const CreateProductPage({super.key});

  @override
  State<CreateProductPage> createState() => _CreateProductPageState();
}

class _CreateProductPageState extends State<CreateProductPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final _priceController = TextEditingController();

  InventoryController get controller => Get.find<InventoryController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Product")),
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
                  // spacing: 16,
                  children: [
                    // Preview gambar
                    file == null
                        ? Container(
                          width: 150,
                          height: 150,
                          color: Colors.grey.shade200,
                          child: const Icon(
                            Icons.image,
                            size: 50,
                            color: Colors.grey,
                          ),
                        )
                        : Image.file(
                          file,
                          width: 150,
                          height: 150,
                          fit: BoxFit.cover,
                        ),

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
                      validator: ValidatorInput.notEmptyWithName(
                        "Product Name",
                      ),
                    ),
                    CustomTextField(
                      controller: _descController,
                      labelText: "Description",
                      hintText: "Masukkan deskripsi produk",
                      validator: ValidatorInput.notEmptyWithName("Description"),
                    ),
                    CustomNumberField(
                      controller: _priceController,
                      labelText: "Price",
                      hintText: "Masukkan harga produk",
                      validator: ValidatorInput.notEmptyWithName("Price"),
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
                onPressed:
                    controller.isLoading.value
                        ? null
                        : () {
                          if (_formKey.currentState!.validate()) {
                            controller.submitCreate(
                              _nameController.text.trim(),
                              _descController.text.trim(),
                              int.tryParse(_priceController.text.trim()) ?? 0,
                            );
                          }
                        },
                child: const Text("Save Product"),
              ),
            ],
          );
        }),
      ),
    );
  }
}
