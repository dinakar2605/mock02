import '../models/application_record.dart';
import '../models/company.dart';
import '../models/interview_schedule.dart';
import '../models/placement_drive.dart';
import '../models/placement_update.dart';
import '../models/prep_task.dart';
import '../models/student_profile.dart';

/// Seed content for the CampusPlace UI showcase.
/// All-degree coverage is intentional: Engineering, Arts, Science, Commerce,
/// Management, Computer Applications and PG programmes.
abstract final class DemoData {
  static const StudentProfile profile = StudentProfile(
    name: 'Aarav Sharma',
    degreeLevel: DegreeLevel.ug,
    stream: 'Science',
    programme: 'B.Sc. Computer Science',
    batch: '2027',
    cgpa: 8.4,
    backlogs: 0,
    skills: ['Dart', 'Flutter', 'SQL', 'Communication'],
    preferredLocations: ['Bengaluru', 'Hyderabad', 'Remote'],
    resumeReady: true,
  );

  static const List<String> streams = [
    'Engineering',
    'Arts',
    'Science',
    'Commerce',
    'Management',
    'Computer Applications',
    'Pharmacy',
    'Education',
    'Law',
    'Other UG / PG',
  ];

  static DateTime _dayFromNow(int days, {int hour = 17, int minute = 0}) {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day + days, hour, minute);
  }

  /// Dates are relative to today so upcoming drives and deadlines stay fresh.
  static List<PlacementDrive> get drives => [
        PlacementDrive(
          id: 'd1',
          company: 'Northstar Digital',
          role: 'Associate Software Engineer',
          type: DriveType.campusDrive,
          streams: ['Engineering', 'Science', 'Computer Applications'],
          programmes: [
            'B.Sc. Computer Science',
            'B.Tech CSE',
            'BCA',
            'MCA',
          ],
          degreeLevels: [DegreeLevel.ug, DegreeLevel.pg],
          minCgpa: 7.5,
          maxBacklogs: 0,
          requiredSkills: ['Flutter', 'SQL', 'Problem Solving'],
          location: 'Bengaluru · Hybrid',
          compensation: '₹6.5 LPA',
          deadlineDate: _dayFromNow(3),
          driveDate: _dayFromNow(10),
          description:
              'Build and ship cross-platform campus products with a supportive engineering team.',
        ),
        PlacementDrive(
          id: 'd2',
          company: 'Veritas Analytics',
          role: 'Data & Insights Intern',
          type: DriveType.internship,
          streams: ['Science', 'Commerce', 'Engineering'],
          programmes: ['B.Sc.', 'B.Com', 'B.Tech', 'M.Sc.'],
          degreeLevels: [DegreeLevel.ug, DegreeLevel.pg],
          minCgpa: 7.0,
          maxBacklogs: 1,
          requiredSkills: ['Excel', 'SQL', 'Statistics'],
          location: 'Hyderabad · On-site',
          compensation: '₹25k / month',
          deadlineDate: _dayFromNow(5),
          driveDate: _dayFromNow(14),
          description:
              'Turn campus and market datasets into clear reports and dashboards for decision makers.',
        ),
        PlacementDrive(
          id: 'd3',
          company: 'Civic Story Studio',
          role: 'Content & Outreach Associate',
          type: DriveType.job,
          streams: ['Arts', 'Education', 'Other UG / PG'],
          programmes: ['B.A.', 'M.A.', 'B.Ed', 'Journalism'],
          degreeLevels: [DegreeLevel.ug, DegreeLevel.pg],
          minCgpa: 6.5,
          maxBacklogs: 2,
          requiredSkills: ['Writing', 'Research', 'Communication'],
          location: 'Remote',
          compensation: '₹3.8 LPA',
          deadlineDate: _dayFromNow(8),
          driveDate: _dayFromNow(19),
          description:
              'Create accessible stories and community campaigns for public-interest programmes.',
        ),
        PlacementDrive(
          id: 'd4',
          company: 'Helix BioLabs',
          role: 'Quality & Lab Analyst',
          type: DriveType.campusDrive,
          streams: ['Science', 'Pharmacy'],
          programmes: ['B.Sc.', 'M.Sc.', 'B.Pharm', 'M.Pharm'],
          degreeLevels: [DegreeLevel.ug, DegreeLevel.pg],
          minCgpa: 7.2,
          maxBacklogs: 0,
          requiredSkills: ['Lab Practice', 'Documentation', 'Analytical Thinking'],
          location: 'Pune · On-site',
          compensation: '₹4.6 LPA',
          deadlineDate: _dayFromNow(12),
          driveDate: _dayFromNow(24),
          description:
              'Support quality assurance and laboratory documentation in a regulated environment.',
        ),
      ];

  static List<PlacementDrive> get upcomingDrives {
    final list = List<PlacementDrive>.from(drives);
    list.sort((a, b) => a.deadlineDate.compareTo(b.deadlineDate));
    return list;
  }

  static List<Company> get companies => [
        Company(
          id: 'c1',
          name: 'Northstar Digital',
          sector: 'Product Engineering',
          description:
              'Builds accessible cross-platform campus and learning products.',
          locations: ['Bengaluru', 'Hybrid'],
          hiringStreams: ['Engineering', 'Science', 'Computer Applications'],
          openRoles: 3,
          driveIds: ['d1'],
        ),
        Company(
          id: 'c2',
          name: 'Veritas Analytics',
          sector: 'Data & Consulting',
          description:
              'Turns complex datasets into practical insights for public and private teams.',
          locations: ['Hyderabad', 'Pune'],
          hiringStreams: ['Science', 'Commerce', 'Engineering'],
          openRoles: 2,
          driveIds: ['d2'],
        ),
        Company(
          id: 'c3',
          name: 'Civic Story Studio',
          sector: 'Media & Community',
          description:
              'Creates research-led stories and outreach campaigns for social impact.',
          locations: ['Remote'],
          hiringStreams: ['Arts', 'Education', 'Other UG / PG'],
          openRoles: 2,
          driveIds: ['d3'],
        ),
        Company(
          id: 'c4',
          name: 'Helix BioLabs',
          sector: 'Life Sciences',
          description:
              'Quality-focused laboratory and documentation services for healthcare.',
          locations: ['Pune'],
          hiringStreams: ['Science', 'Pharmacy'],
          openRoles: 2,
          driveIds: ['d4'],
        ),
        Company(
          id: 'c5',
          name: 'Meridian Education Trust',
          sector: 'Education & Skills',
          description:
              'Runs inclusive learning and placement-readiness programmes for campuses.',
          locations: ['Chennai', 'Remote'],
          hiringStreams: ['Education', 'Arts', 'Management'],
          openRoles: 1,
          driveIds: [],
          isHiring: false,
        ),
      ];

  static const List<ApplicationRecord> applications = [
    ApplicationRecord(
      id: 'a1',
      driveId: 'd1',
      company: 'Northstar Digital',
      role: 'Associate Software Engineer',
      status: ApplicationStatus.interview,
      updatedLabel: 'Interview scheduled · 12 Jan',
    ),
    ApplicationRecord(
      id: 'a2',
      driveId: 'd2',
      company: 'Veritas Analytics',
      role: 'Data & Insights Intern',
      status: ApplicationStatus.shortlisted,
      updatedLabel: 'Shortlisted · 2 days ago',
    ),
    ApplicationRecord(
      id: 'a3',
      driveId: 'd3',
      company: 'Civic Story Studio',
      role: 'Content & Outreach Associate',
      status: ApplicationStatus.applied,
      updatedLabel: 'Applied · 5 days ago',
    ),
    ApplicationRecord(
      id: 'a4',
      driveId: 'd4',
      company: 'Helix BioLabs',
      role: 'Quality & Lab Analyst',
      status: ApplicationStatus.saved,
      updatedLabel: 'Saved for later',
    ),
  ];

  static Map<ApplicationStatus, int> get applicationStatusCounts {
    final counts = <ApplicationStatus, int>{
      for (final status in ApplicationStatus.values) status: 0,
    };
    for (final record in applications) {
      counts[record.status] = (counts[record.status] ?? 0) + 1;
    }
    return counts;
  }

  static List<InterviewSchedule> get interviews => [
        InterviewSchedule(
          id: 'i1',
          driveId: 'd1',
          company: 'Northstar Digital',
          role: 'Associate Software Engineer',
          round: 'Technical Round 1',
          startsAt: _dayFromNow(2, hour: 10, minute: 30),
          mode: InterviewMode.online,
          location: 'Video link shared on portal',
          durationMinutes: 60,
        ),
        InterviewSchedule(
          id: 'i2',
          driveId: 'd2',
          company: 'Veritas Analytics',
          role: 'Data & Insights Intern',
          round: 'Aptitude & Case Discussion',
          startsAt: _dayFromNow(6, hour: 14, minute: 0),
          mode: InterviewMode.onCampus,
          location: 'Seminar Hall B · Placement Cell',
          durationMinutes: 90,
        ),
      ];

  static const List<PlacementUpdate> updates = [
    PlacementUpdate(
      id: 'u1',
      category: UpdateCategory.deadline,
      title: 'Northstar Digital applications close soon',
      body: 'Submit before the deadline to be considered for the technical round.',
      postedLabel: 'Today · 9:30 AM',
      driveId: 'd1',
    ),
    PlacementUpdate(
      id: 'u2',
      category: UpdateCategory.result,
      title: 'Shortlist published for Veritas Analytics',
      body: 'Check your application status and prepare for the campus case discussion.',
      postedLabel: 'Yesterday · 4:15 PM',
      driveId: 'd2',
    ),
    PlacementUpdate(
      id: 'u3',
      category: UpdateCategory.announcement,
      title: 'New Arts & Humanities opportunities added',
      body: 'Content, outreach and community roles are now open across UG and PG streams.',
      postedLabel: '2 days ago',
      driveId: 'd3',
    ),
    PlacementUpdate(
      id: 'u4',
      category: UpdateCategory.preparation,
      title: 'Interview readiness workshop',
      body: 'Resume review and mock HR sessions are available in the Prep section.',
      postedLabel: '3 days ago',
    ),
  ];

  /// Combined deadline timeline from drive closures and scheduled interviews.
  static List<DashboardDeadline> get deadlines {
    final items = <DashboardDeadline>[];
    for (final drive in drives) {
      items.add(
        DashboardDeadline(
          id: 'deadline-${drive.id}',
          title: '${drive.company} · ${drive.role}',
          subtitle: 'Application deadline',
          date: drive.deadlineDate,
          kind: DashboardDeadlineKind.driveDeadline,
          drive: drive,
        ),
      );
    }
    for (final interview in interviews) {
      items.add(
        DashboardDeadline(
          id: 'interview-${interview.id}',
          title: '${interview.company} · ${interview.round}',
          subtitle: 'Interview schedule',
          date: interview.startsAt,
          kind: DashboardDeadlineKind.interview,
        ),
      );
    }
    items.sort((a, b) => a.date.compareTo(b.date));
    return items;
  }

  static const List<PrepTask> prepTasks = [
    PrepTask(
      id: 'p1',
      category: PrepCategory.aptitude,
      title: 'Quantitative & logical practice set',
      subtitle: '30 timed questions · numbers, ratios and reasoning',
      estimatedMinutes: 45,
      completed: true,
    ),
    PrepTask(
      id: 'p2',
      category: PrepCategory.technical,
      title: 'Core concepts & project walkthrough',
      subtitle: 'Prepare to explain one project end-to-end',
      estimatedMinutes: 60,
    ),
    PrepTask(
      id: 'p3',
      category: PrepCategory.resume,
      title: 'Tailor resume for the role',
      subtitle: 'Highlight relevant coursework, skills and outcomes',
      estimatedMinutes: 30,
    ),
    PrepTask(
      id: 'p4',
      category: PrepCategory.hr,
      title: 'HR & behavioural answers',
      subtitle: 'Strengths, teamwork, goals and campus experience',
      estimatedMinutes: 25,
    ),
  ];
}

enum DashboardDeadlineKind { driveDeadline, interview }

class DashboardDeadline {
  const DashboardDeadline({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.date,
    required this.kind,
    this.drive,
  });

  final String id;
  final String title;
  final String subtitle;
  final DateTime date;
  final DashboardDeadlineKind kind;
  final PlacementDrive? drive;

  int daysUntil([DateTime? now]) {
    final today = now ?? DateTime.now();
    final a = DateTime(today.year, today.month, today.day);
    final b = DateTime(date.year, date.month, date.day);
    return b.difference(a).inDays;
  }

  String get countdownLabel {
    final days = daysUntil();
    if (days < 0) return 'Passed';
    if (days == 0) return 'Today';
    if (days == 1) return 'Tomorrow';
    return 'In $days days';
  }
}
