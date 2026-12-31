enum DegreeLevel { ug, pg }

class StudentProfile {
  const StudentProfile({
    required this.name,
    required this.degreeLevel,
    required this.stream,
    required this.programme,
    required this.batch,
    required this.cgpa,
    required this.skills,
    required this.preferredLocations,
    this.backlogs = 0,
    this.resumeReady = false,
  });

  final String name;
  final DegreeLevel degreeLevel;
  final String stream;
  final String programme;
  final String batch;
  final double cgpa;
  final List<String> skills;
  final List<String> preferredLocations;
  final int backlogs;
  final bool resumeReady;

  String get initials => name
      .trim()
      .split(RegExp(r'\s+'))
      .take(2)
      .map((part) => part.isEmpty ? '' : part[0].toUpperCase())
      .join();

  /// Simple profile completeness percentage for the UI demo.
  int get completeness {
    var score = 0.0;
    if (name.trim().isNotEmpty) score += 20;
    if (programme.trim().isNotEmpty) score += 20;
    if (cgpa > 0) score += 15;
    if (batch.trim().isNotEmpty) score += 10;
    if (skills.isNotEmpty) score += 15;
    if (preferredLocations.isNotEmpty) score += 10;
    if (resumeReady) score += 10;
    return score.round().clamp(0, 100);
  }
}
