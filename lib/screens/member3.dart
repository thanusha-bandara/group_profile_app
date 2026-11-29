import 'package:flutter/material.dart';

class Member3Screen extends StatelessWidget {
  const Member3Screen({super.key});

  static const displayName = 'Malidu Amarakoon';
  static const accentColor = Color(0xFF216F68);
  static const _photoAsset = 'lib/assets/malidu_amarakoon.jpg';
  static const _profile =
      'I am currently studying Information Technology at the Institute of '
      'Technology, University of Moratuwa. I have a foundation in programming, '
      'web development, databases, and software engineering. I am a quick '
      'learner and team player, interested in learning new technologies, and '
      'seeking practical experience as a Software Engineer.';
  static const _contactDetails = [
    (icon: Icons.phone_outlined, label: 'Phone', value: '+94 74 119 5690'),
    (icon: Icons.email_outlined, label: 'Email', value: 'malidud177@gmail.com'),
    (
      icon: Icons.location_on_outlined,
      label: 'Address',
      value: 'No. 90, Colombo Road, Polgahawela',
    ),
  ];
  static const _educationDetails = [
    (
      icon: Icons.school_outlined,
      label: 'Diploma in Information Technology · 2025–2027',
      value: 'Institute of Technology, University of Moratuwa',
    ),
    (
      icon: Icons.school_outlined,
      label: 'G.C.E. Advanced Level · 2022',
      value: 'Parakramabahu National School, Polgahawela',
    ),
    (
      icon: Icons.school_outlined,
      label: 'G.C.E. Ordinary Level · 2017',
      value: 'Parakramabahu National School, Polgahawela',
    ),
  ];
  static const _projectDetails = [
    (
      icon: Icons.event_note_outlined,
      label: 'Student Event Management System · 2025–2027',
      value:
          'A web application for managing university student events, built '
          'with HTML5, CSS3, JavaScript, PHP, and MySQL.',
    ),
    (
      icon: Icons.point_of_sale_outlined,
      label: 'H&M Fashion House POS System',
      value:
          'A full-stack point-of-sale and inventory management system for '
          'clothing shops, covering products, categories, customers, sales, '
          'stock quantities, and daily retail operations.',
    ),
  ];
  static const _skillDetails = [
    (
      icon: Icons.code_outlined,
      label: 'Technical skills',
      value:
          'Programming languages, database management systems, web '
          'development, and software engineering.',
    ),
    (
      icon: Icons.groups_outlined,
      label: 'Personal skills',
      value: 'Teamwork, time management, leadership, and critical thinking.',
    ),
  ];
  static const _certificateDetails = [
    (
      icon: Icons.workspace_premium_outlined,
      label: 'AI for Business Professionals · HP LIFE · 2025',
      value:
          'Prompt engineering, workplace AI integration, business automation '
          'tools, and ethical AI implementation.',
    ),
    (
      icon: Icons.workspace_premium_outlined,
      label: 'Introduction to Modern AI · Cisco Networking Academy · 2026',
      value:
          'Generative AI techniques, LLM prompting, AI-assisted development '
          'tools, and foundational machine learning.',
    ),
  ];
  static const _referenceDetails = [
    (
      icon: Icons.person_outline,
      label: 'Uthpala Athukorala · Head of IT, ITUM',
      value: 'Phone: +94 77 266 6602\nEmail: head-it@itum.mrt.ac.lk',
    ),
    (
      icon: Icons.person_outline,
      label: 'Shashika Ruwanmini · Lecturer, ITUM',
      value: 'Phone: +94 77 855 8303\nEmail: ruwanminis@itum.mrt.ac.lk',
    ),
  ];

  Widget _buildDetails(
    Iterable<({IconData icon, String label, String value})> details,
  ) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      children: [
        for (final detail in details)
          ListTile(
            leading: Icon(detail.icon, color: accentColor),
            title: Text(detail.label),
            subtitle: Text(detail.value),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    const photoSize = 112.0;
    final placeholder = ColoredBox(
      color: accentColor.withValues(alpha: 0.15),
      child: const Icon(
        Icons.person_outline,
        color: accentColor,
        size: photoSize / 2,
      ),
    );
    final photo = ClipRRect(
      borderRadius: BorderRadius.circular(photoSize / 2),
      child: SizedBox.square(
        dimension: photoSize,
        child: Image.asset(
          _photoAsset,
          fit: BoxFit.cover,
          excludeFromSemantics: true,
          errorBuilder: (_, _, _) => placeholder,
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(displayName)),
      body: DefaultTabController(
        length: 5,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
              child: Column(
                children: [
                  photo,
                  const SizedBox(height: 12),
                  Text(
                    displayName,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text(
                    'IT Student · Software Engineer',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const TabBar(
              isScrollable: true,
              tabs: [
                Tab(text: 'Profile'),
                Tab(text: 'Education'),
                Tab(text: 'Projects'),
                Tab(text: 'Skills'),
                Tab(text: 'More'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  ListView(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    children: [
                      ListTile(
                        leading: const Icon(
                          Icons.person_outline,
                          color: accentColor,
                        ),
                        title: const Text('Profile'),
                        subtitle: Text(_profile),
                      ),
                      ..._contactDetails.map(
                        (detail) => ListTile(
                          leading: Icon(detail.icon, color: accentColor),
                          title: Text(detail.label),
                          subtitle: Text(detail.value),
                        ),
                      ),
                    ],
                  ),
                  _buildDetails(_educationDetails),
                  _buildDetails(_projectDetails),
                  _buildDetails(_skillDetails),
                  ListView(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    children: [
                      const ListTile(
                        title: Text('Certificates'),
                        titleTextStyle: TextStyle(
                          color: accentColor,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      ..._certificateDetails.map(
                        (detail) => ListTile(
                          leading: Icon(detail.icon, color: accentColor),
                          title: Text(detail.label),
                          subtitle: Text(detail.value),
                        ),
                      ),
                      const ListTile(
                        title: Text('References'),
                        titleTextStyle: TextStyle(
                          color: accentColor,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      ..._referenceDetails.map(
                        (detail) => ListTile(
                          leading: Icon(detail.icon, color: accentColor),
                          title: Text(detail.label),
                          subtitle: Text(detail.value),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
