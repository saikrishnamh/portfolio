import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/custom_button.dart';
import '../constants/app_colors.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  Future<void> _launchEmail() async {
    final uri = Uri.parse('mailto:saikrishna@gmail.com');
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch email client');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 60),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.background, AppColors.surface],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 760;
          return Flex(
            direction: isMobile ? Axis.vertical : Axis.horizontal,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: isMobile ? 0 : 6,
                child: Column(
                  crossAxisAlignment: isMobile
                      ? CrossAxisAlignment.center
                      : CrossAxisAlignment.start,
                  children: [
                    Text('Hello, I am',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: AppColors.secondary,
                              letterSpacing: 1.5,
                            )),
                    const SizedBox(height: 12),
                    Text('SAIKRISHNA MH',
                        style:
                            Theme.of(context).textTheme.displayMedium?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  height: 1.1,
                                )),
                    const SizedBox(height: 16),
                    Text(
                        'Flutter Developer | Python Enthusiast | Web Developer',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: AppColors.textSecondary,
                                  height: 1.5,
                                )),
                    const SizedBox(height: 24),
                    Text(
                      'I design modern, responsive web experiences with Flutter and enjoy bringing elegant frontends to life.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                            height: 1.6,
                          ),
                    ),
                    const SizedBox(height: 32),
                    Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      children: [
                        CustomButton(
                          label: 'Hire Me',
                          onPressed: _launchEmail,
                        ),
                        CustomButton(
                          label: 'Contact Me',
                          onPressed: _launchEmail,
                          outline: true,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30, width: 30),
              Expanded(
                flex: isMobile ? 0 : 4,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 18, top: 18),
                    child: Container(
                      width: 280,
                      height: 320,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [AppColors.secondary, AppColors.accent],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.secondary.withOpacity(0.25),
                            blurRadius: 30,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),
                      child: CircleAvatar(
                        radius: 136,
                        backgroundColor: AppColors.background,
                        backgroundImage: const AssetImage(
                          'lib/assets/profile_photo.png',
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          );
        },
      ),
    );
  }
}
