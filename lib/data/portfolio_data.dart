import 'package:flutter/material.dart';

/// Section identifiers used for sticky navigation and smooth scrolling.
abstract final class SectionIds {
  static const String top = 'top';
  static const String about = 'about';
  static const String work = 'work';
  static const String showcase = 'showcase';
  static const String projects = 'projects';
  static const String skills = 'skills';
  static const String education = 'education';
  static const String contact = 'contact';

  static const List<String> all = [
    top,
    about,
    work,
    showcase,
    projects,
    skills,
    education,
    contact,
  ];
}

/// External profile and contact links.
abstract final class PortfolioLinks {
  static const String resumePdfUrl = 'resume/Arun_K_Flutter_Developer.pdf';
  static const String resumeWordUrl = 'resume/Arun_K_Flutter_Developer.docx';
  static const String resumeUrl = resumePdfUrl;
  static const String linkedinUrl =
      'https://www.linkedin.com/in/arun-k-b432411ba';
  static const String githubUrl = 'https://github.com/arunk13398';
  static const String equipoCarePlayStoreUrl =
      'https://play.google.com/store/apps/details?id=com.physician.equipocare&hl=en_IN';
  static const String equipoCareAppStoreUrl =
      'https://apps.apple.com/in/app/equipo-care/id1387824308';
  static const String contigoAppStoreUrl =
      'https://apps.apple.com/in/app/contigo/id6479593045';
  static const String contigoPlayStoreUrl =
      'https://play.google.com/store/apps/details?id=com.myhealth360&hl=en_IN';
  static const String ammabhojPlayStoreUrl =
      'https://play.google.com/store/apps/details?id=com.socianexlabs.ammabhoj&hl=en_IN';
  static const String emailAddress = 'arunkckd@gmail.com';
  static const String phoneNumber = '+919562592737';
  static const String phoneDisplay = '+91 95625 92737';

  static String gmailComposeUrl({
    String subject = 'Portfolio enquiry',
    String body = '',
  }) {
    final params = <String, String>{
      'view': 'cm',
      'fs': '1',
      'to': emailAddress,
      'su': subject,
      if (body.isNotEmpty) 'body': body,
    };
    return Uri.https('mail.google.com', '/mail/', params).toString();
  }

  static String mailtoUrl({
    String subject = 'Portfolio enquiry',
    String body = '',
  }) {
    final query = <String, String>{
      'subject': subject,
      if (body.isNotEmpty) 'body': body,
    };
    return Uri(
      scheme: 'mailto',
      path: emailAddress,
      queryParameters: query,
    ).toString();
  }
}

class NavLinkItem {
  final String label;
  final String sectionId;
  const NavLinkItem(this.label, this.sectionId);
}

class HeroHighlightItem {
  final IconData icon;
  final String label;
  final String targetSection;
  const HeroHighlightItem(this.icon, this.label, this.targetSection);
}

class StatItem {
  final IconData icon;
  final String label;
  final String value;
  const StatItem(this.icon, this.label, this.value);
}

class ExperienceItem {
  final String role;
  final String meta;
  final List<String> bullets;
  const ExperienceItem(this.role, this.meta, this.bullets);
}

enum ShowcaseMockupKind {
  equipoCare,
  contigo,
  spenderPro,
  ammabhoj,
  spread,
  mCare,
}

class ShowcaseAction {
  final String label;
  final String url;
  final IconData? icon;
  const ShowcaseAction(this.label, this.url, {this.icon});
}

class ShowcaseItem {
  final String tag;
  final String title;
  final String description;
  final List<String> bullets;
  final List<String> tags;
  final ShowcaseMockupKind mockupKind;
  final String? iconAsset;
  final List<String> screenshotAssets;
  final List<ShowcaseAction> actions;

  const ShowcaseItem({
    required this.tag,
    required this.title,
    required this.description,
    required this.bullets,
    required this.tags,
    required this.mockupKind,
    this.iconAsset,
    this.screenshotAssets = const [],
    this.actions = const [],
  });
}

class ProjectItem {
  final String category;
  final String title;
  final String description;
  final List<String> tags;
  const ProjectItem({
    required this.category,
    required this.title,
    required this.description,
    required this.tags,
  });
}

class CoreSkillItem {
  final IconData icon;
  final String label;
  const CoreSkillItem(this.icon, this.label);
}

class SkillChipData {
  final String label;
  final bool highlighted;
  const SkillChipData(this.label, {this.highlighted = false});
}

class SkillCategoryItem {
  final IconData icon;
  final String title;
  final List<SkillChipData> chips;
  const SkillCategoryItem(this.icon, this.title, this.chips);
}

class EducationItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final List<SkillChipData> chips;
  const EducationItem(
    this.icon,
    this.title,
    this.subtitle, [
    this.chips = const [],
  ]);
}

/// Centralized copy and structured data for the entire portfolio.
abstract final class PortfolioData {
  static const String brandName = 'ARUN K';
  static const String pageTitle = 'Arun K – Flutter Developer';
  static const String footerText =
      '© 2026 Arun K · Trivandrum, Kerala, India';

  static const List<NavLinkItem> navLinks = [
    NavLinkItem('About', SectionIds.about),
    NavLinkItem('Work', SectionIds.work),
    NavLinkItem('Showcase', SectionIds.showcase),
    NavLinkItem('Projects', SectionIds.projects),
    NavLinkItem('Skills', SectionIds.skills),
    NavLinkItem('Education', SectionIds.education),
    NavLinkItem('Contact', SectionIds.contact),
  ];

  // Hero copy
  static const String heroGreeting = 'Hey! I’m Arun 👋';
  static const String heroLine1 = 'I BUILD MOBILE\n';
  static const String heroLine2 = 'EXPERIENCES\n';
  static const String heroLine3 = 'THAT MATTER.';
  static const String heroSubtitle =
      'Flutter & Dart developer crafting fast, responsive cross-platform apps for iOS and Android.';
  static const String heroPrimaryCta = 'Download Resume ⤓';
  static const String heroSecondaryCta = 'View LinkedIn ↗';
  static const String characterAsset = 'assets/character.png';

  static const List<HeroHighlightItem> heroHighlights = [
    HeroHighlightItem(Icons.code, 'FLUTTER\nDEVELOPER', SectionIds.showcase),
    HeroHighlightItem(
      Icons.design_services_outlined,
      'PRODUCT & UI\nDESIGNER',
      SectionIds.about,
    ),
    HeroHighlightItem(
      Icons.layers_outlined,
      'CLEAN\nARCHITECTURE',
      SectionIds.skills,
    ),
    HeroHighlightItem(Icons.bolt, 'CI/CD\nAUTOMATION', SectionIds.work),
  ];

  static const List<String> characterSpeechLines = [
    'Hi, I’m Arun! 👋',
    'Flutter dev from Kerala 🇮🇳',
    '4+ years, 2 live apps 📱',
    'Let’s build something great 🚀',
    'See my work below ↓',
  ];

  // About section
  static const String aboutTag = 'About me';
  static const String aboutBefore = 'Building ideas into';
  static const String aboutHighlight = 'powerful mobile apps.';
  static const String aboutBio =
      'Mobile developer crafting fast, maintainable iOS and Android apps with Flutter & Dart. I built and own Equipo Care from scratch and maintain live production releases for Equipo Care and Contigo.';

  static const List<StatItem> aboutStats = [
    StatItem(Icons.schedule, 'Experience', '4+ Years'),
    StatItem(Icons.phone_iphone, 'Live apps', '2'),
    StatItem(Icons.terminal, 'Projects', '4+'),
    StatItem(Icons.place_outlined, 'Based in', 'Kerala, India'),
  ];

  static const String flutterExpTitle = 'Flutter Experience';
  static const String flutterExpDuration = '3+ Years Production';
  static const String flutterExpDetail =
      'End-to-end ownership from architecture and BLoC business logic to CI/CD automation and App Store / Google Play releases.';
  static const List<String> flutterExpTags = [
    'Clean Architecture',
    'BLoC',
    'REST APIs',
    'Firebase',
    'CI/CD',
  ];

  // Experience section
  static const String experienceTag = 'Experience';
  static const String experienceBefore = 'Where I’ve';
  static const String experienceHighlight = 'worked';

  static const List<ExperienceItem> experiences = [
    ExperienceItem(
      'Flutter Developer & Application Designer',
      'Equipo Health, Trivandrum · Apr 2024 – Present',
      [
        'Built and managed Equipo Care from scratch in Flutter with a brand-new codebase and BLoC business logic.',
        'Took full ownership of architecture, development, QA and maintenance for Equipo Care and Contigo on iOS and Android.',
        'Integrated Firebase Auth, Cloud Firestore and REST APIs; shipped App Store and Play Store releases.',
        'Set up GitHub Actions CI/CD and built Android and iOS home-screen widgets.',
      ],
    ),
    ExperienceItem(
      'Angular Developer (Intern)',
      'Appsteams, Infopark, Kochi · 2024 (3 months)',
      [
        'Delivered frontend features and UI enhancements with Angular and TypeScript.',
      ],
    ),
    ExperienceItem(
      'Junior Software Developer',
      'Spinecodes Solutions LLP, Malappuram · Jul 2020 – Sep 2021',
      [
        'Built Flutter, Android (Java) and responsive web projects for clients.',
      ],
    ),
  ];

  // Showcase section
  static const String showcaseTag = 'Work showcase';
  static const String showcaseBefore = 'Apps I’ve';
  static const String showcaseHighlight = 'designed & shipped';
  static const String showcaseSubtitle =
      'Live Play Store screens for shipped apps and illustrative screens for other projects.';

  static const List<ShowcaseItem> showcaseItems = [
    ShowcaseItem(
      tag: 'Equipo Health · Live app',
      title: 'Equipo Care',
      description:
          'A live healthcare app on the App Store and Google Play, built and managed from scratch in Flutter with a new codebase, BLoC business logic, and full end-to-end ownership.',
      bullets: [
        'Architected a brand-new Flutter codebase from scratch with Clean Architecture',
        'Implemented core business logic and state management using BLoC',
        'Full ownership across Firebase Auth, Firestore, REST APIs, and home-screen widgets',
      ],
      tags: ['Flutter', 'BLoC', 'Clean Architecture', 'Firebase'],
      mockupKind: ShowcaseMockupKind.equipoCare,
      iconAsset: 'assets/store/equipocare_icon.png',
      screenshotAssets: [
        'assets/store/equipocare_shot1.png',
        'assets/store/equipocare_shot2.png',
      ],
      actions: [
        ShowcaseAction(
          'App Store ↗',
          PortfolioLinks.equipoCareAppStoreUrl,
          icon: Icons.apple,
        ),
        ShowcaseAction(
          'Google Play ↗',
          PortfolioLinks.equipoCarePlayStoreUrl,
          icon: Icons.shop_outlined,
        ),
      ],
    ),
    ShowcaseItem(
      tag: 'Equipo Health · Live app',
      title: 'Contigo',
      description:
          'A second live cross-platform app I develop, test and maintain for iOS and Android.',
      bullets: [
        'End-to-end delivery: features, QA and store releases',
        'Push notifications with Firebase Cloud Messaging',
      ],
      tags: ['Flutter', 'Dart', 'FCM'],
      mockupKind: ShowcaseMockupKind.contigo,
      iconAsset: 'assets/store/contigo_icon.png',
      screenshotAssets: [
        'assets/store/contigo_shot1.png',
        'assets/store/contigo_shot2.png',
      ],
      actions: [
        ShowcaseAction(
          'App Store ↗',
          PortfolioLinks.contigoAppStoreUrl,
          icon: Icons.apple,
        ),
        ShowcaseAction(
          'Google Play ↗',
          PortfolioLinks.contigoPlayStoreUrl,
          icon: Icons.shop_outlined,
        ),
      ],
    ),
    ShowcaseItem(
      tag: 'Flutter · Dart',
      title: 'Spender Pro',
      description:
          'A personal finance app to track income and expenses and plan monthly budgets.',
      bullets: [
        'Clean, glanceable dashboards',
        'Currently in Google Play closed testing',
      ],
      tags: ['Flutter', 'Dart'],
      mockupKind: ShowcaseMockupKind.spenderPro,
      screenshotAssets: [
        'assets/store/spender_pro_shot1.jpg',
        'assets/store/spender_pro_shot2.jpg',
      ],
    ),
    ShowcaseItem(
      tag: 'Freelance',
      title: 'AmmaBhoj',
      description:
          'A home-cooked meals marketplace built as a freelance Flutter project with multi-user management and payment integration.',
      bullets: [
        'Multi-user role management for customers, home-chefs, and delivery partners',
        'Location-based chef discovery, order tracking, and payment integration',
      ],
      tags: [
        'Flutter',
        'Dart',
        'Payment Integration',
        'Multi-User',
        'Location Services',
        'REST APIs',
      ],
      mockupKind: ShowcaseMockupKind.ammabhoj,
      iconAsset: 'assets/store/ammabhoj_icon.png',
      screenshotAssets: [
        'assets/store/ammabhoj_shot1.jpg',
        'assets/store/ammabhoj_shot2.jpg',
      ],
      actions: [
        ShowcaseAction(
          'Google Play ↗',
          PortfolioLinks.ammabhojPlayStoreUrl,
          icon: Icons.shop_outlined,
        ),
      ],
    ),
    ShowcaseItem(
      tag: 'B.Tech final-year project',
      title: 'SPREAD',
      description:
          'A college community app with real-time messaging, event management and secure sign-in.',
      bullets: [
        'Real-time chat with Cloud Firestore',
        'Firebase Authentication',
      ],
      tags: ['Flutter', 'Firebase'],
      mockupKind: ShowcaseMockupKind.spread,
    ),
    ShowcaseItem(
      tag: 'B.Tech mini project',
      title: 'M-Care',
      description:
          'An assistance app for women and mothers, built around resource discovery and community support.',
      bullets: ['Two user groups with tailored content'],
      tags: ['Flutter', 'Firebase'],
      mockupKind: ShowcaseMockupKind.mCare,
    ),
  ];

  // Selected projects section
  static const String projectsTag = 'Projects';
  static const String projectsBefore = 'Selected';
  static const String projectsHighlight = 'work';

  static const List<ProjectItem> projects = [
    ProjectItem(
      category: 'Personal App',
      title: 'Spender Pro',
      description:
          'Personal finance and budget-planning app for tracking income and expenses. In Google Play closed testing.',
      tags: ['Flutter', 'Dart'],
    ),
    ProjectItem(
      category: 'Freelance',
      title: 'AmmaBhoj',
      description:
          'Freelance Flutter marketplace with multi-user role management, location services, payment integration, and live order tracking.',
      tags: ['Flutter', 'Payment Integration', 'Multi-User', 'Location Services'],
    ),
    ProjectItem(
      category: 'Academic · Final Year',
      title: 'SPREAD',
      description:
          'College community app with real-time messaging, event management and Firebase auth. Final-year B.Tech project.',
      tags: ['Flutter', 'Firebase'],
    ),
    ProjectItem(
      category: 'Academic · Mini Project',
      title: 'M-Care',
      description:
          'Assistance app for women and mothers focused on resource discovery and community support.',
      tags: ['Flutter', 'Firebase'],
    ),
  ];

  // Skills section
  static const String skillsTag = 'Skills';
  static const String skillsBefore = 'My';
  static const String skillsHighlight = 'toolkit';

  static const List<CoreSkillItem> coreSkills = [
    CoreSkillItem(Icons.flutter_dash, 'Flutter'),
    CoreSkillItem(Icons.code, 'Dart'),
    CoreSkillItem(Icons.local_fire_department_outlined, 'Firebase'),
    CoreSkillItem(Icons.layers_outlined, 'BLoC'),
    CoreSkillItem(Icons.swap_horiz, 'REST API'),
    CoreSkillItem(Icons.bolt, 'CI/CD'),
  ];

  static const List<SkillCategoryItem> skillCategories = [
    SkillCategoryItem(Icons.phone_android, 'Mobile', [
      SkillChipData('Flutter', highlighted: true),
      SkillChipData('Dart', highlighted: true),
      SkillChipData('iOS'),
      SkillChipData('Android (Java)'),
      SkillChipData('Objective-C'),
      SkillChipData('Native Languages'),
      SkillChipData('Home Widgets'),
      SkillChipData('QR Scanner'),
    ]),
    SkillCategoryItem(Icons.layers_outlined, 'Architecture', [
      SkillChipData('BLoC', highlighted: true),
      SkillChipData('Riverpod'),
      SkillChipData('Provider'),
      SkillChipData('Clean Architecture', highlighted: true),
      SkillChipData('MVVM'),
      SkillChipData('MVC'),
    ]),
    SkillCategoryItem(Icons.storage_outlined, 'Backend & Storage', [
      SkillChipData('REST'),
      SkillChipData('JSON'),
      SkillChipData('Firebase Auth', highlighted: true),
      SkillChipData('Firestore', highlighted: true),
      SkillChipData('Push Notifications'),
      SkillChipData('Crashlytics'),
      SkillChipData('Stripe'),
      SkillChipData('SQLite'),
      SkillChipData('Hive'),
      SkillChipData('SharedPreferences'),
    ]),
    SkillCategoryItem(Icons.brush_outlined, 'UI/UX & DevOps', [
      SkillChipData('Figma'),
      SkillChipData('Photoshop'),
      SkillChipData('Git'),
      SkillChipData('GitHub Actions'),
      SkillChipData('Xcode'),
      SkillChipData('Android Studio'),
    ]),
  ];

  // Education section
  static const String educationTag = 'Education';
  static const String educationBefore = 'Academic';
  static const String educationHighlight = 'background';

  static const List<EducationItem> degrees = [
    EducationItem(
      Icons.school_outlined,
      'B.Tech in Computer Science and Engineering',
      'Govt. Engineering College Wayanad',
      [
        SkillChipData('Oct 2020 – Jul 2023', highlighted: true),
        SkillChipData('CGPA 7.12 / 10'),
      ],
    ),
    EducationItem(
      Icons.school_outlined,
      'Diploma in Computer Engineering',
      'Madin Polytechnic College, Malappuram',
      [
        SkillChipData('Aug 2017 – May 2020', highlighted: true),
        SkillChipData('CGPA 8.94 / 10'),
      ],
    ),
  ];

  static const List<EducationItem> credentials = [
    EducationItem(
      Icons.workspace_premium_outlined,
      'Application Development using Android',
      'Certification',
    ),
    EducationItem(
      Icons.workspace_premium_outlined,
      'APTIS English Proficiency Assessment',
      'British Council',
    ),
    EducationItem(
      Icons.language,
      'Languages',
      '',
      [
        SkillChipData('English (fluent)', highlighted: true),
        SkillChipData('Malayalam (native)'),
        SkillChipData('Tamil (spoken)'),
      ],
    ),
  ];

  // Contact section
  static const String contactTag = 'CONTACT';
  static const String contactSubtitle =
      'Currently serving notice period and open to new opportunities.';
}
