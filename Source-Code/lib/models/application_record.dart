import '../theme/app_colors.dart';

enum ApplicationStatus { saved, applied, shortlisted, interview, offered, rejected }

class ApplicationRecord {
  const ApplicationRecord({
    required this.id,
    required this.driveId,
    required this.company,
    required this.role,
    required this.status,
    required this.updatedLabel,
  });

  final String id;
  final String driveId;
  final String company;
  final String role;
  final ApplicationStatus status;
  final String updatedLabel;

  String get statusLabel {
    switch (status) {
      case ApplicationStatus.saved:
        return 'Saved';
      case ApplicationStatus.applied:
        return 'Applied';
      case ApplicationStatus.shortlisted:
        return 'Shortlisted';
      case ApplicationStatus.interview:
        return 'Interview';
      case ApplicationStatus.offered:
        return 'Offered';
      case ApplicationStatus.rejected:
        return 'Not selected';
    }
  }

  StatusTone get tone {
    switch (status) {
      case ApplicationStatus.saved:
        return StatusTone.neutral;
      case ApplicationStatus.applied:
        return StatusTone.info;
      case ApplicationStatus.shortlisted:
      case ApplicationStatus.offered:
        return StatusTone.success;
      case ApplicationStatus.interview:
        return StatusTone.warning;
      case ApplicationStatus.rejected:
        return StatusTone.danger;
    }
  }
}
