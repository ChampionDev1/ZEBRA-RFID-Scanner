import 'package:flutter/material.dart';
import 'package:scalex_rfid_scanner/core/theme/app_colors.dart';

class LocateRfidItemWidget extends StatelessWidget {
  final String rfidSN;
  final String title;
  final String SKU;
  final VoidCallback? onLocateTap;

  const LocateRfidItemWidget({
    super.key,
    required this.rfidSN,
    required this.title,
    required this.SKU,
    this.onLocateTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      decoration: BoxDecoration(
        color: AppColors.transparentGrey,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Row(
        children: [
          // RFID SN text
          Expanded(
            child: Text(
              rfidSN,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.secondaryGreyMiddle,
              ),
            ),
          ),
          // Locate button
          SizedBox(
            width: 100,
            height: 38,
            child: ElevatedButton(
              onPressed: onLocateTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.mainWhite,
                foregroundColor: AppColors.mainBlack,
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              child: const Text(
                'Locate',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
