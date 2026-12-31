import '../models/application_record.dart';
import '../models/placement_drive.dart';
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

  static const List<PlacementDrive> drives = [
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
      deadlineLabel: 'Closes in 3 days',
      driveDateLabel: '12 Jan 2027',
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
      deadlineLabel: 'Closes in 5 days',
      driveDateLabel: '16 Jan 2027',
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
      deadlineLabel: 'Closes in 8 days',
      driveDateLabel: '21 Jan 2027',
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
      deadlineLabel: 'Closes in 12 days',
      driveDateLabel: '25 Jan 2027',
      description:
          'Support quality assurance and laboratory documentation in a regulated environment.',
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
