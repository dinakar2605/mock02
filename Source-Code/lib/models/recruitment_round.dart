import '../theme/app_colors.dart';

enum RecruitmentStage { screening, aptitude, technical, hr, offer }

enum RoundStatus { completed, active, upcoming }

/// One stage in a company's campus selection process.
class RecruitmentRound {
  const RecruitmentRound({
    required this.id,
    required this.driveId,
    required this.company,
    required this.role,
    required this.stage,
    required this.title,
    required this.status,
    required this.scheduleLabel,
    required this.modeLabel,
    required this.summary,
    required this.tip,
  });

  final String id;
  final String driveId;
  final String company;
  final String role;
  final RecruitmentStage stage;
  final String title;
  final RoundStatus status;
  final String scheduleLabel;
  final String modeLabel;
  final String summary;
  final String tip;

  String get stageLabel {
    switch (stage) {
      case RecruitmentStage.screening:
        return 'Screening';
      case RecruitmentStage.aptitude:
        return 'Aptitude';
      case RecruitmentStage.technical:
        return 'Technical / Case';
      case RecruitmentStage.hr:
        return 'HR Interview';
      case RecruitmentStage.offer:
        return 'Offer';
    }
  }

  String get statusLabel {
    switch (status) {
      case RoundStatus.completed:
        return 'Completed';
      case RoundStatus.active:
        return 'In progress';
      case RoundStatus.upcoming:
        return 'Upcoming';
    }
  }

  StatusTone get tone {
    switch (status) {
      case RoundStatus.completed:
        return StatusTone.success;
      case RoundStatus.active:
        return StatusTone.warning;
      case RoundStatus.upcoming:
        return StatusTone.info;
    }
  }
}

/// A company's full round sequence for one placement drive.
class RecruitmentPipeline {
  const RecruitmentPipeline({
    required this.driveId,
    required this.company,
    required this.role,
    required this.rounds,
  });

  final String driveId;
  final String company;
  final String role;
  final List<RecruitmentRound> rounds;

  int get completedCount =>
      rounds.where((round) => round.status == RoundStatus.completed).length;

  RecruitmentRound? get activeRound {
    for (final round in rounds) {
      if (round.status == RoundStatus.active) return round;
    }
    return null;
  }

  double get progress => rounds.isEmpty ? 0 : completedCount / rounds.length;
}
