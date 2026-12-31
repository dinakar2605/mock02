import '../theme/app_colors.dart';

enum PrepCategory { aptitude, technical, hr, resume }

class PrepTask {
  const PrepTask({
    required this.id,
    required this.category,
    required this.title,
    required this.subtitle,
    required this.estimatedMinutes,
    this.completed = false,
  });

  final String id;
  final PrepCategory category;
  final String title;
  final String subtitle;
  final int estimatedMinutes;
  final bool completed;

  String get categoryLabel {
    switch (category) {
      case PrepCategory.aptitude:
        return 'Aptitude';
      case PrepCategory.technical:
        return 'Technical';
      case PrepCategory.hr:
        return 'HR';
      case PrepCategory.resume:
        return 'Resume';
    }
  }

  StatusTone get tone {
    switch (category) {
      case PrepCategory.aptitude:
        return StatusTone.info;
      case PrepCategory.technical:
        return StatusTone.success;
      case PrepCategory.hr:
        return StatusTone.warning;
      case PrepCategory.resume:
        return StatusTone.neutral;
    }
  }
}
