import 'prep_task.dart';
import '../theme/app_colors.dart';

enum ResourceFormat { guide, practice, template, checklist }

/// Curated offline-first preparation material relevant to any degree stream.
class PrepResource {
  const PrepResource({
    required this.id,
    required this.category,
    required this.format,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.estimatedMinutes,
    required this.streamLabel,
    required this.tags,
  });

  final String id;
  final PrepCategory category;
  final ResourceFormat format;
  final String title;
  final String subtitle;
  final String description;
  final int estimatedMinutes;
  final String streamLabel;
  final List<String> tags;

  String get formatLabel {
    switch (format) {
      case ResourceFormat.guide:
        return 'Study guide';
      case ResourceFormat.practice:
        return 'Practice set';
      case ResourceFormat.template:
        return 'Template';
      case ResourceFormat.checklist:
        return 'Checklist';
    }
  }

  StatusTone get tone => switch (category) {
        PrepCategory.aptitude => StatusTone.info,
        PrepCategory.technical => StatusTone.success,
        PrepCategory.hr => StatusTone.warning,
        PrepCategory.resume => StatusTone.neutral,
      };
}
