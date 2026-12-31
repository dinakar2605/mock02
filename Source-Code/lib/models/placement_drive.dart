import 'student_profile.dart';

enum DriveType { job, internship, campusDrive }

class PlacementDrive {
  const PlacementDrive({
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
    required this.deadlineLabel,
    required this.driveDateLabel,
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
  final String deadlineLabel;
  final String driveDateLabel;
  final String description;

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
