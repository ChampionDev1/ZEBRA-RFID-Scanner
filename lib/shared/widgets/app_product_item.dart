import 'package:flutter/material.dart';
import 'package:scalex_rfid_scanner/core/theme/app_colors.dart';
import 'package:scalex_rfid_scanner/shared/models/locate_product_model.dart';

class AppProductItem extends StatelessWidget {
  final LocateProductModel product;
  final VoidCallback? onTap;

  const AppProductItem({
    super.key,
    required this.product,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.zero,
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 5.0),
        decoration: BoxDecoration(
          color: AppColors.transparentGrey,
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Row(
          children: [
            // Left rectangle
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: AppColors.transparentGrey,
                borderRadius: BorderRadius.circular(10.0),
                image: const DecorationImage(
                  image: AssetImage('assets/logo.svg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 10),
            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.mainWhite,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    product.sku,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.secondaryGreyMiddle,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    product.rfidSn,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.secondaryGreyMiddle,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
