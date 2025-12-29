import 'package:flutter/material.dart';
import 'package:project_skripsi/core/constant/colors.dart';

class CardReportProduct extends StatelessWidget {
  final String productName;
  final String productPrice;

  CardReportProduct({
    super.key,
    required this.productName,
    required this.productPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // SizedBox(
          //   width: 64,
          //   height: 64,
          //   child: ClipRRect(
          //     borderRadius: BorderRadius.circular(8),
          //     child: Image.network(
          //       'https://oarfish-game-warthog.ngrok-free.app/api/uploads/1756986508507-385818711.png', // Ganti dengan URL gambar produk
          //       fit: BoxFit.cover,
          //     ),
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
                Text(
                  'Rp.$productPrice',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}