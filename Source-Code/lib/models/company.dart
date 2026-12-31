import '../theme/app_colors.dart';

class Company {
  const Company({
    required this.id,
    required this.name,
    required this.sector,
    required this.description,
    required this.locations,
    required this.hiringStreams,
    required this.openRoles,
    required this.driveIds,
    this.isHiring = true,
  });

  final String id;
  final String name;
  final String sector;
  final String description;
  final List<String> locations;
  final List<String> hiringStreams;
  final int openRoles;
  final List<String> driveIds;
  final bool isHiring;

  String get initial => name.trim().isEmpty ? 'C' : name.trim()[0].toUpperCase();

  StatusTone get tone => isHiring ? StatusTone.success : StatusTone.neutral;
}
