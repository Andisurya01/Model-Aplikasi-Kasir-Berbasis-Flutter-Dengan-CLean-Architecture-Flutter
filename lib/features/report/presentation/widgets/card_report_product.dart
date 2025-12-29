import 'package:flutter/material.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/constant/crucial.dart';

class CardReportProduct extends StatelessWidget {
  final String productName;
  final String productPrice;
  final String quantity;
  // final String? imageUrl;

  const CardReportProduct({
    super.key,
    required this.productName,
    required this.productPrice,
    required this.quantity,
    // this.imageUrl
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 2,
            offset: const Offset(1, 1),
          ),
        ],
      ),
      width: double.infinity,
      child: Row(
        spacing: 8,
        children: [
          // Container(
          //   padding: const EdgeInsets.all(4),
          //   decoration: BoxDecoration(
          //     color: Colors.grey.shade200,
          //     borderRadius: BorderRadius.circular(8),
          //   ),
          //   width: 64,
          //   height: 64,
          //   child: ClipRRect(
          //     borderRadius: BorderRadius.circular(8),
          //     child: 
          //     SizedBox(
                
          //     )
          //     // Image.network(
          //     //   // "${AppCrucial.baseImageUrl}${imageUrl}",
          //     //   // 'https://oarfish-game-warthog.ngrok-free.app/api/uploads/1756986508507-385818711.png', // Ganti dengan URL gambar produk
          //     //   fit: BoxFit.cover,
          //     // ),
          //   ),
          // ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  productName,
                  
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textColorPrimary,
                      ),
                  overflow: TextOverflow.fade,
                  maxLines: 1,
                ),
                const SizedBox(height: 4),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Rp.$productPrice',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textColorSecondary,
                          ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(top: 4),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.blueQuinary,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.primary),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.shopping_bag_outlined,
                            size: 18,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            quantity,
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold,
                                    ),
                          ),
                        ],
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