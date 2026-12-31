import '../theme/app_colors.dart';

enum InterviewMode { online, onCampus, phone }

class InterviewSchedule {
  const InterviewSchedule({
    required this.id,
    required this.driveId,
    required this.company,
    required this.role,
    required this.round,
    required this.startsAt,
    required this.mode,
    required this.location,
    required this.durationMinutes,
  });

  final String id;
  final String driveId;
  final String company;
  final String role;
  final String round;
  final DateTime startsAt;
  final InterviewMode mode;
  final String location;
  final int durationMinutes;

  String get modeLabel {
    switch (mode) {
      case InterviewMode.online:
        return 'Online';
      case InterviewMode.onCampus:
        return 'On-campus';
      case InterviewMode.phone:
        return 'Phone';
    }
  }

  StatusTone get tone =>
      mode == InterviewMode.onCampus ? StatusTone.info : StatusTone.warning;

  String get timeLabel {
    final hour24 = startsAt.hour;
    final period = hour24 >= 12 ? 'PM' : 'AM';
    final hour12 = hour24 % 12 == 0 ? 12 : hour24 % 12;
    final minute = startsAt.minute.toString().padLeft(2, '0');
    return '$hour12:$minute $period';
  }

  String get dateLabel {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return '${weekdays[startsAt.weekday - 1]}, ${startsAt.day} ${months[startsAt.month - 1]}';
  }

  int daysUntil([DateTime? now]) {
    final today = now ?? DateTime.now();
    final a = DateTime(today.year, today.month, today.day);
    final b = DateTime(startsAt.year, startsAt.month, startsAt.day);
    return b.difference(a).inDays;
  }
}
