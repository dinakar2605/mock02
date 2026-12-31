import '../theme/app_colors.dart';

enum UpdateCategory { announcement, deadline, result, preparation }

class PlacementUpdate {
  const PlacementUpdate({
    required this.id,
    required this.category,
    required this.title,
    required this.body,
    required this.postedLabel,
    this.driveId,
  });

  final String id;
  final UpdateCategory category;
  final String title;
  final String body;
  final String postedLabel;
  final String? driveId;

  String get categoryLabel {
    switch (category) {
      case UpdateCategory.announcement:
        return 'Announcement';
      case UpdateCategory.deadline:
        return 'Deadline';
      case UpdateCategory.result:
        return 'Result';
      case UpdateCategory.preparation:
        return 'Preparation';
    }
  }

  StatusTone get tone {
    switch (category) {
      case UpdateCategory.announcement:
        return StatusTone.info;
      case UpdateCategory.deadline:
        return StatusTone.warning;
      case UpdateCategory.result:
        return StatusTone.success;
      case UpdateCategory.preparation:
        return StatusTone.neutral;
    }
  }
}
