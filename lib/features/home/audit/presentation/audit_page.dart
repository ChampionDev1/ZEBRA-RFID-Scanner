import 'package:flutter/material.dart';
import 'package:scalex_rfid_scanner/core/constants/app_strings.dart';
import 'package:scalex_rfid_scanner/core/theme/app_colors.dart';
import 'package:scalex_rfid_scanner/shared/models/audit_schedule_model.dart';
import 'package:scalex_rfid_scanner/features/home/audit/presentation/audit_schedule_item_widget.dart';

class AuditPage extends StatelessWidget {
  const AuditPage({super.key});

  @override
  Widget build(BuildContext context) {
    final audits = [
      AuditScheduleModel(
        title: 'Quick Audit',
        scheduledTime: '8:00 AM - 9:00 AM',
        status: AuditScheduleStatus.delayed,
      ),
      AuditScheduleModel(
        title: 'Inventory Check',
        scheduledTime: '10:00 AM - 11:00 AM',
        status: AuditScheduleStatus.paused,
      ),
      AuditScheduleModel(
        title: 'Monthly Review',
        scheduledTime: '2:00 PM - 3:00 PM',
        status: AuditScheduleStatus.inQueue,
      ),
      AuditScheduleModel(
        title: 'Quick Audit',
        scheduledTime: '8:00 AM - 9:00 AM',
        status: AuditScheduleStatus.paused,
      ),
      AuditScheduleModel(
        title: 'Inventory Check',
        scheduledTime: '10:00 AM - 11:00 AM',
        status: AuditScheduleStatus.inQueue,
      ),
      AuditScheduleModel(
        title: 'Monthly Review',
        scheduledTime: '2:00 PM - 3:00 PM',
        status: AuditScheduleStatus.inQueue,
      ),

      AuditScheduleModel(
        title: 'Quick Audit',
        scheduledTime: '8:00 AM - 9:00 AM',
        status: AuditScheduleStatus.delayed,
      ),
      AuditScheduleModel(
        title: 'Inventory Check',
        scheduledTime: '10:00 AM - 11:00 AM',
        status: AuditScheduleStatus.inQueue,
      ),
      AuditScheduleModel(
        title: 'Monthly Review',
        scheduledTime: '2:00 PM - 3:00 PM',
        status: AuditScheduleStatus.inQueue,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            AuditStrings.title,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.mainWhite,
            ),
          ),
          const Text(
            AuditStrings.subTitle,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.secondaryGrey,
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 16),
              itemCount: audits.length,
              itemBuilder: (context, index) {
                final audit = audits[index];
                return AuditScheduleItemWidget(audit: audit);
              },
              separatorBuilder: (context, index) {
                return const SizedBox(height: 8);
              },
            ),
          )
        ],
      ),
    );
  }
}