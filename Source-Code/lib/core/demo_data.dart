import '../models/application_record.dart';
import '../models/company.dart';
import '../models/interview_schedule.dart';
import '../models/placement_drive.dart';
import '../models/placement_update.dart';
import '../models/prep_resource.dart';
import '../models/prep_task.dart';
import '../models/recruitment_round.dart';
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

  /// Stage-by-stage recruitment pipelines for the seeded applications.
  static List<RecruitmentPipeline> get recruitmentPipelines => [
        RecruitmentPipeline(
          driveId: 'd1',
          company: 'Northstar Digital',
          role: 'Associate Software Engineer',
          rounds: [
            RecruitmentRound(
              id: 'r1-1',
              driveId: 'd1',
              company: 'Northstar Digital',
              role: 'Associate Software Engineer',
              stage: RecruitmentStage.screening,
              title: 'Application & profile screening',
              status: RoundStatus.completed,
              scheduleLabel: 'Completed · 6 days ago',
              modeLabel: 'Online portal',
              summary: 'Resume, CGPA and programme eligibility verified.',
              tip: 'Keep your resume and academic details consistent across every form.',
            ),
            RecruitmentRound(
              id: 'r1-2',
              driveId: 'd1',
              company: 'Northstar Digital',
              role: 'Associate Software Engineer',
              stage: RecruitmentStage.aptitude,
              title: 'Aptitude & problem solving',
              status: RoundStatus.completed,
              scheduleLabel: 'Completed · 3 days ago',
              modeLabel: 'Online · 45 min',
              summary: 'Quantitative reasoning, logic and basic coding fundamentals.',
              tip: 'Time-box each question and revisit flagged items at the end.',
            ),
            RecruitmentRound(
              id: 'r1-3',
              driveId: 'd1',
              company: 'Northstar Digital',
              role: 'Associate Software Engineer',
              stage: RecruitmentStage.technical,
              title: 'Technical Round 1',
              status: RoundStatus.active,
              scheduleLabel: 'Scheduled · ${interviews.first.dateLabel}, ${interviews.first.timeLabel}',
              modeLabel: 'Online video · 60 min',
              summary: 'Project walkthrough, data structures and practical debugging.',
              tip: 'Prepare one project story: problem, approach, trade-offs and outcome.',
            ),
            RecruitmentRound(
              id: 'r1-4',
              driveId: 'd1',
              company: 'Northstar Digital',
              role: 'Associate Software Engineer',
              stage: RecruitmentStage.hr,
              title: 'HR & culture conversation',
              status: RoundStatus.upcoming,
              scheduleLabel: 'To be announced',
              modeLabel: 'Online video · 30 min',
              summary: 'Motivation, collaboration and campus learning experiences.',
              tip: 'Use specific examples from teamwork, coursework or volunteering.',
            ),
            RecruitmentRound(
              id: 'r1-5',
              driveId: 'd1',
              company: 'Northstar Digital',
              role: 'Associate Software Engineer',
              stage: RecruitmentStage.offer,
              title: 'Offer & onboarding',
              status: RoundStatus.upcoming,
              scheduleLabel: 'After final round',
              modeLabel: 'Placement cell',
              summary: 'Offer letter, joining timeline and documentation.',
              tip: 'Review compensation, location and joining date before accepting.',
            ),
          ],
        ),
        RecruitmentPipeline(
          driveId: 'd2',
          company: 'Veritas Analytics',
          role: 'Data & Insights Intern',
          rounds: [
            RecruitmentRound(
              id: 'r2-1',
              driveId: 'd2',
              company: 'Veritas Analytics',
              role: 'Data & Insights Intern',
              stage: RecruitmentStage.screening,
              title: 'Shortlist announcement',
              status: RoundStatus.completed,
              scheduleLabel: 'Completed · 2 days ago',
              modeLabel: 'Online portal',
              summary: 'Shortlisted from Science, Commerce and Engineering applicants.',
              tip: 'Watch the placement portal for your interview slot.',
            ),
            RecruitmentRound(
              id: 'r2-2',
              driveId: 'd2',
              company: 'Veritas Analytics',
              role: 'Data & Insights Intern',
              stage: RecruitmentStage.aptitude,
              title: 'Aptitude & case discussion',
              status: RoundStatus.active,
              scheduleLabel: 'Scheduled · ${interviews[1].dateLabel}, ${interviews[1].timeLabel}',
              modeLabel: 'On-campus · 90 min',
              summary: 'Group case study on campus data with a short written summary.',
              tip: 'Structure your case answer: context, method, insight and recommendation.',
            ),
            RecruitmentRound(
              id: 'r2-3',
              driveId: 'd2',
              company: 'Veritas Analytics',
              role: 'Data & Insights Intern',
              stage: RecruitmentStage.technical,
              title: 'Excel & SQL practical',
              status: RoundStatus.upcoming,
              scheduleLabel: 'After case discussion',
              modeLabel: 'On-campus lab',
              summary: 'Hands-on spreadsheet cleaning and simple queries.',
              tip: 'Revise joins, grouping, pivot tables and chart selection.',
            ),
            RecruitmentRound(
              id: 'r2-4',
              driveId: 'd2',
              company: 'Veritas Analytics',
              role: 'Data & Insights Intern',
              stage: RecruitmentStage.hr,
              title: 'Mentor conversation',
              status: RoundStatus.upcoming,
              scheduleLabel: 'To be announced',
              modeLabel: 'On-campus',
              summary: 'Discussion of availability, learning goals and internship plan.',
              tip: 'Be clear about your summer availability and coursework schedule.',
            ),
          ],
        ),
        RecruitmentPipeline(
          driveId: 'd3',
          company: 'Civic Story Studio',
          role: 'Content & Outreach Associate',
          rounds: [
            RecruitmentRound(
              id: 'r3-1',
              driveId: 'd3',
              company: 'Civic Story Studio',
              role: 'Content & Outreach Associate',
              stage: RecruitmentStage.screening,
              title: 'Portfolio & writing sample review',
              status: RoundStatus.completed,
              scheduleLabel: 'Completed · 5 days ago',
              modeLabel: 'Online portal',
              summary: 'Reviewed submitted writing sample and academic background.',
              tip: 'Link a clean portfolio or sample that shows your voice.',
            ),
            RecruitmentRound(
              id: 'r3-2',
              driveId: 'd3',
              company: 'Civic Story Studio',
              role: 'Content & Outreach Associate',
              stage: RecruitmentStage.technical,
              title: 'Editorial exercise',
              status: RoundStatus.upcoming,
              scheduleLabel: 'Drive date to be confirmed',
              modeLabel: 'Remote · 60 min',
              summary: 'Rewrite a public-interest brief for a general audience.',
              tip: 'Lead with the reader takeaway and cut unnecessary jargon.',
            ),
            RecruitmentRound(
              id: 'r3-3',
              driveId: 'd3',
              company: 'Civic Story Studio',
              role: 'Content & Outreach Associate',
              stage: RecruitmentStage.hr,
              title: 'Team interview',
              status: RoundStatus.upcoming,
              scheduleLabel: 'After editorial exercise',
              modeLabel: 'Remote · 30 min',
              summary: 'Discuss outreach ideas, collaboration and community impact.',
              tip: 'Bring two campaign ideas tailored to your campus or community.',
            ),
          ],
        ),
        RecruitmentPipeline(
          driveId: 'd4',
          company: 'Helix BioLabs',
          role: 'Quality & Lab Analyst',
          rounds: [
            RecruitmentRound(
              id: 'r4-1',
              driveId: 'd4',
              company: 'Helix BioLabs',
              role: 'Quality & Lab Analyst',
              stage: RecruitmentStage.screening,
              title: 'Eligibility & documentation check',
              status: RoundStatus.upcoming,
              scheduleLabel: 'Opens after application',
              modeLabel: 'Online portal',
              summary: 'Verify UG/PG Science or Pharmacy background and CGPA.',
              tip: 'Keep your mark sheets and lab course records ready.',
            ),
            RecruitmentRound(
              id: 'r4-2',
              driveId: 'd4',
              company: 'Helix BioLabs',
              role: 'Quality & Lab Analyst',
              stage: RecruitmentStage.aptitude,
              title: 'Domain & reasoning test',
              status: RoundStatus.upcoming,
              scheduleLabel: 'Drive day · morning',
              modeLabel: 'On-campus · 60 min',
              summary: 'Basic laboratory concepts, documentation accuracy and reasoning.',
              tip: 'Revise quality basics, standard operating procedures and units.',
            ),
            RecruitmentRound(
              id: 'r4-3',
              driveId: 'd4',
              company: 'Helix BioLabs',
              role: 'Quality & Lab Analyst',
              stage: RecruitmentStage.hr,
              title: 'Panel interview',
              status: RoundStatus.upcoming,
              scheduleLabel: 'Drive day · afternoon',
              modeLabel: 'On-campus · 30 min',
              summary: 'Lab safety awareness, attention to detail and career goals.',
              tip: 'Prepare examples showing careful documentation and teamwork.',
            ),
          ],
        ),
      ];

  static const List<PrepResource> prepResources = [
    PrepResource(
      id: 'pr1',
      category: PrepCategory.aptitude,
      format: ResourceFormat.practice,
      title: 'Timed quantitative & reasoning set',
      subtitle: '30 questions with answer keys',
      description:
          'Practice ratios, percentages, number series and logical reasoning under exam timing.',
      estimatedMinutes: 45,
      streamLabel: 'All UG / PG streams',
      tags: ['Numbers', 'Logic', 'Timed'],
    ),
    PrepResource(
      id: 'pr2',
      category: PrepCategory.technical,
      format: ResourceFormat.guide,
      title: 'Project & coursework walkthrough guide',
      subtitle: 'A simple four-part storytelling framework',
      description:
          'Explain the problem, your approach, trade-offs and measurable outcome for any discipline.',
      estimatedMinutes: 20,
      streamLabel: 'Engineering · Science · Arts · Commerce',
      tags: ['Projects', 'Storytelling'],
    ),
    PrepResource(
      id: 'pr3',
      category: PrepCategory.resume,
      format: ResourceFormat.template,
      title: 'One-page UG / PG resume template',
      subtitle: 'Clean layout for campus applications',
      description:
          'Sections for education, skills, projects, internships and achievements without paid tools.',
      estimatedMinutes: 25,
      streamLabel: 'All degree programmes',
      tags: ['Resume', 'Template'],
    ),
    PrepResource(
      id: 'pr4',
      category: PrepCategory.hr,
      format: ResourceFormat.guide,
      title: 'Behavioural answer bank',
      subtitle: 'Teamwork, conflict, leadership and goals',
      description:
          'Structure responses with situation, action and result using examples from campus life.',
      estimatedMinutes: 30,
      streamLabel: 'All UG / PG streams',
      tags: ['STAR', 'HR'],
    ),
    PrepResource(
      id: 'pr5',
      category: PrepCategory.technical,
      format: ResourceFormat.checklist,
      title: 'Domain revision checklist',
      subtitle: 'Tailor core concepts to your stream',
      description:
          'Review fundamentals from your syllabus and map two coursework examples to the job role.',
      estimatedMinutes: 40,
      streamLabel: 'Engineering · Science · Pharmacy · Law',
      tags: ['Syllabus', 'Domain'],
    ),
    PrepResource(
      id: 'pr6',
      category: PrepCategory.resume,
      format: ResourceFormat.checklist,
      title: 'Application submission checklist',
      subtitle: 'Avoid last-minute deadline mistakes',
      description:
          'Verify eligibility, resume, academic details, preferred locations and portal submission.',
      estimatedMinutes: 10,
      streamLabel: 'All UG / PG streams',
      tags: ['Deadlines', 'Documents'],
    ),
    PrepResource(
      id: 'pr7',
      category: PrepCategory.aptitude,
      format: ResourceFormat.practice,
      title: 'Case & data interpretation worksheet',
      subtitle: 'Charts, tables and written recommendations',
      description:
          'Practise turning a short business or community dataset into three clear findings.',
      estimatedMinutes: 35,
      streamLabel: 'Commerce · Management · Science · Arts',
      tags: ['Case study', 'Data'],
    ),
    PrepResource(
      id: 'pr8',
      category: PrepCategory.hr,
      format: ResourceFormat.checklist,
      title: 'Interview day readiness list',
      subtitle: 'Logistics, documents and questions to ask',
      description:
          'Check video link or venue, resume copies, ID, timings and two thoughtful questions.',
      estimatedMinutes: 10,
      streamLabel: 'All UG / PG streams',
      tags: ['Interview', 'Checklist'],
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
