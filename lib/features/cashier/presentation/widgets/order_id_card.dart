import 'package:flutter/material.dart';
import 'package:project_skripsi/core/constant/colors.dart';
import 'package:project_skripsi/core/utils/formater.dart';

class OrderIdCard extends StatefulWidget {
  final String? orderId;
  final String? cashierName;
  final String? paymentMethod;
  final String? dateTime;
  const OrderIdCard({super.key, this.orderId, this.cashierName, this.paymentMethod, this.dateTime});

  @override
  State<OrderIdCard> createState() => _OrderIdCardState();
}

class _OrderIdCardState extends State<OrderIdCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.insert_drive_file_outlined,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Order ID: ${widget.orderId}',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textColorPrimary,
                      ),
                    ),
                    Text(
                      widget.paymentMethod ?? '',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.textColorSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              const Divider(),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Cashier Name :",
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: AppColors.textColorSecondary,
                    ),
                  ),
                  Text(
                    widget.cashierName ?? '',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: AppColors.textColorPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                spacing: 4,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Date & Time :",
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: AppColors.textColorSecondary,
                    ),
                  ),
                  Text(
                    widget.dateTime != null
                        ? formatDateDetail(widget.dateTime)
                        : "",
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: AppColors.textColorPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
