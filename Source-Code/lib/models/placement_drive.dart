import 'student_profile.dart';

enum DriveType { job, internship, campusDrive }

class PlacementDrive {
  PlacementDrive({
    required this.id,
    required this.company,
    required this.role,
    required this.type,
    required this.streams,
    required this.programmes,
    required this.degreeLevels,
    required this.minCgpa,
    required this.maxBacklogs,
    required this.requiredSkills,
    required this.location,
    required this.compensation,
    required this.deadlineDate,
    required this.driveDate,
    required this.description,
  });

  final String id;
  final String company;
  final String role;
  final DriveType type;
  final List<String> streams;
  final List<String> programmes;
  final List<DegreeLevel> degreeLevels;
  final double minCgpa;
  final int maxBacklogs;
  final List<String> requiredSkills;
  final String location;
  final String compensation;
  final DateTime deadlineDate;
  final DateTime driveDate;
  final String description;

  int daysUntilDeadline([DateTime? now]) {
    final today = now ?? DateTime.now();
    final a = DateTime(today.year, today.month, today.day);
    final b = DateTime(deadlineDate.year, deadlineDate.month, deadlineDate.day);
    return b.difference(a).inDays;
  }

  String get deadlineLabel {
    final days = daysUntilDeadline();
    if (days < 0) return 'Closed';
    if (days == 0) return 'Closes today';
    if (days == 1) return 'Closes tomorrow';
    return 'Closes in $days days';
  }

  String get deadlineDisplay => _formatDate(deadlineDate);

  String get driveDateLabel => _formatDate(driveDate);

  static String _formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  String get typeLabel {
    switch (type) {
      case DriveType.job:
        return 'Job';
      case DriveType.internship:
        return 'Internship';
      case DriveType.campusDrive:
        return 'Campus Drive';
    }
  }

  String get eligibilitySummary {
    final programmesLabel = programmes.isEmpty ? 'All programmes' : programmes.join(', ');
    return '$programmesLabel · Min $minCgpa CGPA';
  }

  /// Concise eligibility line used on placement cards.
  String get eligibilityDetail {
    final levels = degreeLevels.map(_levelLabel).join(' / ');
    final programmesLabel = programmes.isEmpty ? 'All programmes' : programmes.join(', ');
    return '$levels · $programmesLabel · Min $minCgpa CGPA · Max $maxBacklogs backlogs';
  }

  /// Presentational eligibility check used by the UI shell demo.
  List<String> eligibilityReasons(StudentProfile profile) {
    final reasons = <String>[];
    final streamOk = streams.isEmpty ||
        streams.any((s) => s.toLowerCase() == profile.stream.toLowerCase());
    final programmeOk = programmes.isEmpty ||
        programmes.any((p) => p.toLowerCase() == profile.programme.toLowerCase());

    if (!degreeLevels.contains(profile.degreeLevel)) {
      reasons.add('Requires ${degreeLevels.map(_levelLabel).join(' / ')} degree');
    }
    if (!streamOk && !programmeOk) {
      reasons.add('Your programme is not in the eligible list');
    }
    if (profile.cgpa < minCgpa) {
      reasons.add('Minimum CGPA required: $minCgpa');
    }
    if (profile.backlogs > maxBacklogs) {
      reasons.add('Maximum active backlogs: $maxBacklogs');
    }
    return reasons;
  }

  static String _levelLabel(DegreeLevel level) =>
      level == DegreeLevel.ug ? 'UG' : 'PG';
}
