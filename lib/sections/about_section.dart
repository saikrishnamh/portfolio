import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  Widget _buildInfoCard(String title, String content, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.secondary, size: 24),
              const SizedBox(width: 12),
              Text(title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                  )),
            ],
          ),
          const SizedBox(height: 16),
          Text(content,
              style: const TextStyle(
                color: AppColors.textSecondary,
                height: 1.7,
              )),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 58),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('About Me',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  )),
          const SizedBox(height: 18),
          Text(
            'I am a passionate Flutter developer interested in building beautiful mobile and web applications. I enjoy learning new technologies and creating user-friendly digital experiences.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                  height: 1.7,
                ),
          ),
          const SizedBox(height: 34),
          LayoutBuilder(
            builder: (context, constraints) {
              final isMobile = constraints.maxWidth < 860;
              return Flex(
                direction: isMobile ? Axis.vertical : Axis.horizontal,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: _buildInfoCard(
                      'Education',
                      'Bachelor of Computer Science focused on mobile-first development, responsive web design, and modern UI/UX patterns.',
                      Icons.school,
                    ),
                  ),
                  SizedBox(width: isMobile ? 0 : 24, height: isMobile ? 24 : 0),
                  Expanded(
                    child: _buildInfoCard(
                      'Skills',
                      'Flutter • Dart • Python • HTML • CSS • Firebase • Git • GitHub • VS Code',
                      Icons.code,
                    ),
                  ),
                  SizedBox(width: isMobile ? 0 : 24, height: isMobile ? 24 : 0),
                  Expanded(
                    child: _buildInfoCard(
                      'Interests',
                      'Building polished interfaces, exploring new frameworks, contributing to open-source, and improving developer workflows.',
                      Icons.lightbulb,
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
