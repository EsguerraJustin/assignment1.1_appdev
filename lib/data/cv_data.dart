class CvData {
  const CvData._();

  static const String profileAsset = 'assets/profile.jpg';
  static const String initials = 'JE';

  static const String name = 'Esguerra, Justin Curby P.';
  static const String title = 'Software Developer';

  static const String phone = '+63 9667 943 049';
  static const String email = 'qjcpesguerra@tip.edu.ph';
  static const String facebook = 'https://www.facebook.com/justinesguerra.92';

  static const String about =
      'Aspiring Information Technology professional with hands-on experience '
      'in web, mobile, backend, database, and game development. Skilled in '
      'React, Flutter, PHP, JavaScript, MySQL, and Unity, with a strong '
      'interest in AI-assisted development, prompt engineering, and building '
      'practical software solutions.';

  static const List<CvEntry> education = <CvEntry>[
    CvEntry(
      period: '2012-2018',
      text: 'Primary Education - Divine Mercy School of Antipolo (DMSA)',
    ),
    CvEntry(
      period: '2018-2024',
      text: 'Secondary Education - Sumulong Memorial High School '
          '(Junior High School to Senior High School)',
    ),
    CvEntry(
      period: '2024 to Present',
      text: 'Tertiary Education - Technological Institute of the Philippines',
    ),
  ];

  static const List<CvEntry> work = <CvEntry>[
    CvEntry(
      period: '2024',
      text: 'IT Support - Antipolo City Government, DSWD Department',
    ),
  ];

  static const List<String> skills = <String>[
    'React',
    'Ionic',
    'Flutter',
    'JavaScript',
    'Dart',
    'PHP',
    'Java',
    'C#',
    'jQuery',
    'Bootstrap',
    'HTML/CSS',
    'MySQL',
    'SQLite',
    'Oracle Database',
    'Firebase',
    'Supabase',
    'Unity',
    'Android Studio',
    'Git/GitHub',
    'REST API integration',
    'responsive web design',
    'database design',
    'ERD development',
  ];

  static const List<CvEntry> certificates = <CvEntry>[
    CvEntry(
      period: 'May 8, 2023',
      text: 'Maintaining Computer Systems and Networks',
    ),
    CvEntry(period: 'May 8, 2023', text: 'Setting Up Computer Servers'),
    CvEntry(period: 'May 4, 2023', text: 'Setting Up Computer Networks'),
    CvEntry(
      period: 'May 4, 2023',
      text: 'Installing and Configuring Computer Systems',
    ),
    CvEntry(
      period: 'May 3, 2023',
      text: 'Introduction to Computer Systems Servicing',
    ),
    CvEntry(period: 'August 26, 2026', text: 'freeCodeCamp COC to JavaScript'),
  ];

  static const List<CvReference> references = <CvReference>[
    CvReference(
      name: 'Mrs. Alicia Bautista',
      role: "DMSA's Directress",
      email: 'divinemercy402883@gmail.com',
      phone: '02 8 529-2519',
    ),
    CvReference(
      name: 'Mrs. Lolita C. Sausa',
      role: "SMHS's Principal",
      email: 'smhshs_antipolo_educ@yahoo.com.ph',
    ),
  ];
}

class CvEntry {
  const CvEntry({required this.period, required this.text});

  final String period;
  final String text;
}

class CvReference {
  const CvReference({
    required this.name,
    required this.role,
    required this.email,
    this.phone,
  });

  final String name;
  final String role;
  final String email;
  final String? phone;
}
