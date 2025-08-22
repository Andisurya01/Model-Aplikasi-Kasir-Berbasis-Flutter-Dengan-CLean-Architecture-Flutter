import 'package:flutter/material.dart';
import 'package:project_skripsi/core/constant/colors.dart';

class ProductCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String price;
  final String category;
  final int stock;
  final VoidCallback onDetail;

  const ProductCard({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.price,
    required this.category,
    required this.stock,
    required this.onDetail,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.0,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Container(
            height: 64,
            width: 64,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: AppColors.backgroundLight,
            ),
            child: Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(imageUrl, width: 64, fit: BoxFit.cover),
              ),
            ),
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
            
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.textColorPrimary,
                      ),
                    ),
                    Text(
                      "Rp$price",
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textColorPrimary,
                      ),
                    ),
                    Text(
                      category,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: AppColors.textColorSecondary,
                      ),
                    ),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "Stock $stock",
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.textColorPrimary,
                      ),
                    ),
                    GestureDetector(
                      onTap: onDetail,
                      child: Container(
                        padding: const EdgeInsets.symmetric( vertical: 4, horizontal: 8),
                        decoration: BoxDecoration(
                          color: AppColors.backgroundWhite,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                            color: AppColors.bluePrimary,
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Text(
                              "Detail",
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward_sharp,
                              color: AppColors.primary,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
