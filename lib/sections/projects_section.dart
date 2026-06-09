import 'package:flutter/material.dart';
import '../widgets/project_card.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  final projects = const [
    {
      'title': 'Portfolio Website',
      'description':
          'Personal portfolio built with Flutter Web to showcase projects and skills.',
      'tech': ['Flutter', 'Dart'],
      'github': 'https://github.com/saikrishna/portfolio',
      'demo': 'https://saikrishna.dev',
    },
    {
      'title': 'Calculator App',
      'description': 'Simple calculator with modern UI and smooth animations.',
      'tech': ['Flutter', 'Dart'],
      'github': 'https://github.com/saikrishna/calculator-app',
      'demo': 'https://saikrishna.dev/calculator',
    },
    {
      'title': 'Student Management System',
      'description':
          'Manage student records, attendance, and progress with Firebase integration.',
      'tech': ['Flutter', 'Firebase'],
      'github': 'https://github.com/saikrishna/student-management',
      'demo': 'https://saikrishna.dev/student-management',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 58),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Projects',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  )),
          const SizedBox(height: 18),
          Text(
            'Featured work that highlights my development experience and attention to detail.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFFB0B8D1),
                  height: 1.7,
                ),
          ),
          const SizedBox(height: 32),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth > 1100
                  ? 3
                  : constraints.maxWidth > 760
                      ? 2
                      : 1;
              return Wrap(
                spacing: 24,
                runSpacing: 24,
                children: projects.map((project) {
                  return SizedBox(
                    width: (constraints.maxWidth / columns) - (24 + 16),
                    child: ProjectCard(
                      title: project['title'] as String,
                      description: project['description'] as String,
                      technologies:
                          List<String>.from(project['tech'] as List<String>),
                      githubUrl: project['github'] as String,
                      demoUrl: project['demo'] as String,
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
