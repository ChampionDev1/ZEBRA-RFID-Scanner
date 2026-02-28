import 'package:flutter/material.dart';
import 'package:scalex_rfid_scanner/core/constants/app_strings.dart';
import 'package:scalex_rfid_scanner/core/theme/app_colors.dart';

class AuditScheduleModel {
  final String title;
  final String scheduledTime;
  final AuditScheduleStatus status;

  AuditScheduleModel({
    required this.title,
    required this.scheduledTime,
    required this.status,
  });


  String get buttonLabel {
    switch (status) {
      case AuditScheduleStatus.delayed:
      case AuditScheduleStatus.inQueue:
        return AuditStrings.buttonTextStart;
      case AuditScheduleStatus.paused:
        return AuditStrings.buttonTextContinue;
    }
  }
}

enum AuditScheduleStatus {
  delayed,
  paused,
  inQueue;

  String get label {
    switch (this) {
      case AuditScheduleStatus.delayed:
        return AuditStrings.auditStatusDelayed;
      case AuditScheduleStatus.paused:
        return AuditStrings.auditStatusPaused;
      case AuditScheduleStatus.inQueue:
        return AuditStrings.auditStatusPaused;
    }
  }

  Color get color {
    switch (this) {
      case AuditScheduleStatus.delayed:
        return AppColors.helpRed;
      case AuditScheduleStatus.paused:
        return AppColors.helpOrange;
      case AuditScheduleStatus.inQueue:
        return AppColors.secondaryGreyMiddle;
    }
  }
}
