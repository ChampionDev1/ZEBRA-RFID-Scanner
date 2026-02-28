import 'package:flutter/material.dart';
import 'package:scalex_rfid_scanner/core/theme/app_colors.dart';
import 'package:scalex_rfid_scanner/shared/models/audit_schedule_model.dart';


class AuditScheduleItemWidget extends StatelessWidget {
  final AuditScheduleModel audit;

  const AuditScheduleItemWidget({super.key, required this.audit});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      decoration: BoxDecoration(
        color: AppColors.transparentGrey,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Row(
        children: [
          // Left side: title, time, status
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  audit.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.mainWhite,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  audit.scheduledTime,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.secondaryGreyMiddle,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  audit.status.label,
                  style: TextStyle(
                    fontSize: 14,
                    color: audit.status.color,
                  ),
                ),
              ],
            ), 
          ),
          const SizedBox(width: 16),
          // Right side: button
           SizedBox(
            width: 100,
            child: ElevatedButton(
              onPressed: () {
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.mainWhite,
                foregroundColor: AppColors.mainBlack,
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 8,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              child: Text(audit.buttonLabel),
            ),
          ),
        ],
      ),
    );
  }
}