import 'package:flutter/material.dart';

class Profile {
  static const name = 'Ahmed Awad';
  static const role = 'Flutter Developer';
  static const location = 'Cairo, Egypt';
  static const email = 'ahmedawad20041026@gmail.com';
  static const phone = '+20 106 717 2863';
  static const github = 'https://github.com/Ahmedawad200';
  static const linkedin = 'https://linkedin.com/in/ahmed-awad-4b6a97383';
  static const photo = 'assets/images/profile.jpg';

  static const tagline =
      'I build cross-platform mobile apps with Flutter and Dart, from the UI '
      'down to the offline data layer and the backend.';

  static const about =
      'Junior Flutter developer in Cairo with a Computer Science degree (2026) '
      'and four months of Flutter training at NTI, plus one month at ITI. '
      'On my graduation project I worked across the Flutter client, the '
      'offline data layer and the Supabase backend. I am looking for an '
      'internship or a junior role in Egypt or remote.';
}

class SkillGroup {
  final String title;
  final IconData icon;
  final List<String> items;
  const SkillGroup(this.title, this.icon, this.items);
}

const skillGroups = <SkillGroup>[
  SkillGroup('Flutter & Mobile', Icons.phone_iphone, [
    'Flutter',
    'Dart',
    'Android & iOS',
    'Responsive UI',
  ]),
  SkillGroup('State management', Icons.account_tree_outlined, ['BLoC']),
  SkillGroup('Backend & integrations', Icons.cloud_outlined, [
    'Supabase (RLS, real-time sync)',
    'Firebase',
    'REST API integration',
  ]),
  SkillGroup('Architecture & design', Icons.architecture, [
    'Clean architecture',
    'MVVM',
    'OOP',
    'SOLID',
  ]),
  SkillGroup('Data & release', Icons.storage_outlined, [
    'SQLite (offline-first)',
    'App deployment process',
  ]),
  SkillGroup('Ways of working', Icons.groups_outlined, [
    'AI-assisted development',
    'Prompt engineering',
    'Problem solving',
    'Collaboration',
    'Continuous learning',
  ]),
];

class Metric {
  final String value;
  final String label;
  const Metric(this.value, this.label);
}

class Project {
  static const title =
      'A Mobile System for Student Performance Monitoring and QR-Based Attendance';
  static const badges = <String>[
    'Graded Excellent',
    'MTI University · 2026',
    'Team of 8',
  ];
  static const summary =
      'A Flutter app for attendance, grade entry and dashboards that keeps '
      'working without a connection. Attendance combines a short-lived QR '
      'token with facial verification, and a regression model predicts '
      'student grades early in the semester.';

  static const myRole =
      'I worked across the stack: the Flutter client with BLoC, the offline '
      'SQLite layer and sync, the Supabase schema with row-level security, '
      'and the integration with the Flask / YOLOv8 / FaceNet service.';

  static const metrics = <Metric>[
    Metric('94.3%', 'True Acceptance Rate'),
    Metric('< 0.1%', 'False Acceptance Rate'),
    Metric('0 / 50', 'false acceptances in impostor attempts'),
    Metric('10 s', 'expiring HMAC QR token'),
    Metric('0.847', 'R² for grade prediction'),
    Metric('4.23', 'RMSE for grade prediction'),
    Metric('47', 'system test cases'),
  ];

  static const highlights = <String>[
    'Offline-first: a local SQLite store keeps the app usable without a '
        'connection and syncs when the network returns.',
    'Attendance pairs a 10-second expiring HMAC QR token with facial '
        'verification (YOLOv8-Face + FaceNet512).',
    'Grade prediction from a linear regression model, usable from week 3 of '
        'the semester.',
    'Validated with 47 system test cases and a live pilot with real students '
        'and teaching assistants.',
  ];

  static const stack = <String>[
    'Flutter',
    'Dart',
    'BLoC',
    'Supabase (RLS, real-time sync)',
    'SQLite offline-first',
    'Python Flask REST API',
    'PyTorch',
    'YOLOv8-Face',
    'FaceNet512',
  ];
}

class TimelineEntry {
  final String period;
  final String title;
  final String org;
  final List<String> points;
  const TimelineEntry(this.period, this.title, this.org, this.points);
}

const timeline = <TimelineEntry>[
  TimelineEntry(
    '4 months',
    'Mobile Development Trainee',
    'National Telecommunication Institute (NTI)',
    [
      'Intensive program in mobile app development; built a strong foundation in Dart and object-oriented programming.',
      'Developed cross-platform apps with responsive UI and local data storage.',
      'Integrated REST APIs and Firebase backend services.',
      'Worked with MVVM, SOLID principles and clean code practices, using AI-assisted development in the workflow.',
      'Learned the full app deployment process.',
    ],
  ),
  TimelineEntry(
    '1 month',
    'Mobile Development Trainee',
    'Information Technology Institute (ITI)',
    ['One-month mobile application development training program.'],
  ),
  TimelineEntry(
    '2026',
    'BSc Computer Science',
    'Modern University for Technology & Information (MTI), Cairo',
    ['Graduation project graded Excellent.'],
  ),
];
