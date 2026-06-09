import 'package:flutter/material.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Portfolio',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const PortfolioHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PortfolioHomePage extends StatefulWidget {
  const PortfolioHomePage({super.key});

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  bool showFunMode = false;
  int selectedProjectIndex = -1;

  static const projects = [
    {
      'title': 'Calculator App',
      'description': 'A clean calculator with custom theme and animation.',
      'tech': 'Flutter, Dart',
    },
    {
      'title': 'To-Do App',
      'description': 'Task management with drag-and-drop and local storage.',
      'tech': 'Flutter, Provider',
    },
    {
      'title': 'Weather App',
      'description': 'Animated weather dashboard with live city search.',
      'tech': 'Flutter, HTTP, JSON',
    },
    {
      'title': 'Portfolio App',
      'description': 'This app: built in Flutter to showcase work and skills.',
      'tech': 'Flutter, Material 3',
    },
  ];

  static const skills = [
    'Flutter',
    'Dart',
    'UI Design',
    'Firebase',
    'Animations',
    'Responsive Layouts',
  ];

  void toggleFunMode() {
    setState(() {
      showFunMode = !showFunMode;
    });
  }

  void selectProject(int index) {
    setState(() {
      selectedProjectIndex = selectedProjectIndex == index ? -1 : index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final accentColor = showFunMode ? Colors.amber : colorScheme.secondary;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Portfolio'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(showFunMode ? Icons.celebration : Icons.light_mode),
            tooltip: showFunMode ? 'Normal mode' : 'Fun mode',
            onPressed: toggleFunMode,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: toggleFunMode,
        child: Icon(showFunMode ? Icons.close : Icons.rocket_launch),
      ),
      body: Stack(
        children: [
          if (showFunMode) const _FunBubbles(),
          ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            children: [
              PortfolioHeader(showFunMode: showFunMode),
              const SizedBox(height: 20),
              const SectionTitle(title: 'Featured Projects'),
              const SizedBox(height: 12),
              ...projects.asMap().entries.map(
                (entry) => ProjectCard(
                  project: entry.value,
                  isSelected: entry.key == selectedProjectIndex,
                  onTap: () => selectProject(entry.key),
                  showFunMode: showFunMode,
                ),
              ),
              const SizedBox(height: 20),
              const SectionTitle(title: 'Skills & Technologies'),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: skills
                    .map((skill) => Chip(label: Text(skill)))
                    .toList(),
              ),
              const SizedBox(height: 20),
              const SectionTitle(title: 'About Me'),
              const SizedBox(height: 12),
              AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                decoration: BoxDecoration(
                  color: showFunMode
                      ? Colors.indigo.shade50
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(16),
                child: Text(
                  showFunMode
                      ? 'Let’s make this portfolio pop with playful colors, glowing cards, and tap-to-highlight interactivity! Have fun exploring the app.'
                      : 'I build polished Flutter experiences with smooth animations, responsive layouts, and clean code. This portfolio app demonstrates how a developer can present projects, skills, and contact links in a modern mobile interface.',
                  style: const TextStyle(fontSize: 16, height: 1.5),
                ),
              ),
              const SizedBox(height: 20),
              const SectionTitle(title: 'Contact'),
              const SizedBox(height: 12),
              ContactCard(accentColor: accentColor),
              const SizedBox(height: 24),
            ],
          ),
        ],
      ),
    );
  }
}

class PortfolioHeader extends StatelessWidget {
  const PortfolioHeader({super.key, required this.showFunMode});

  final bool showFunMode;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: showFunMode
              ? [colorScheme.primary, Colors.pinkAccent]
              : [colorScheme.primary, colorScheme.primaryContainer],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color.fromRGBO(0, 0, 0, 0.15),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 500),
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: showFunMode ? Colors.white : Colors.black,
            ),
            child: const Text('Hello, I’m Alex'),
          ),
          const SizedBox(height: 8),
          Text(
            'Flutter Developer & Designer',
            style: TextStyle(
              fontSize: 18,
              color: showFunMode ? Colors.white70 : Colors.black54,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            showFunMode
                ? 'Tap a project card to make it glow. Use the rocket button for extra fun mode!'
                : 'I turn ideas into elegant mobile apps with Flutter. Explore my apps, skills, and the portfolio UI that I built right here.',
            style: TextStyle(
              fontSize: 16,
              height: 1.5,
              color: showFunMode ? Colors.white70 : Colors.black87,
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 10,
            children: const [
              PortfolioChip(label: 'Mobile UI'),
              PortfolioChip(label: 'Animation'),
              PortfolioChip(label: 'Clean Code'),
            ],
          ),
        ],
      ),
    );
  }
}

class PortfolioChip extends StatelessWidget {
  const PortfolioChip({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Chip(
      label: Text(label),
      backgroundColor: colorScheme.primary.withAlpha(31),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: Theme.of(context).colorScheme.primary,
      ),
    );
  }
}

class ProjectCard extends StatelessWidget {
  const ProjectCard({
    super.key,
    required this.project,
    required this.isSelected,
    required this.onTap,
    required this.showFunMode,
  });

  final Map<String, String> project;
  final bool isSelected;
  final VoidCallback onTap;
  final bool showFunMode;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSelected ? colorScheme.secondary : Colors.transparent,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, isSelected ? 0.18 : 0.08),
            blurRadius: isSelected ? 18 : 10,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: showFunMode ? Colors.white : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project['title']!,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: isSelected ? colorScheme.secondary : Colors.black,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  project['description']!,
                  style: TextStyle(
                    fontSize: 15,
                    color: showFunMode ? Colors.black87 : Colors.black54,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  project['tech']!,
                  style: TextStyle(
                    fontSize: 13,
                    color: isSelected
                        ? colorScheme.secondary
                        : colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ContactCard extends StatelessWidget {
  const ContactCard({super.key, required this.accentColor});

  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Get in touch',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: accentColor,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.code, size: 20),
                const SizedBox(width: 10),
                Text(
                  'github.com/yourusername',
                  style: TextStyle(color: accentColor.darken()),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.email, size: 20),
                const SizedBox(width: 10),
                Text(
                  'hello@example.com',
                  style: TextStyle(color: accentColor.darken()),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.phone, size: 20),
                const SizedBox(width: 10),
                Text(
                  '+123 456 7890',
                  style: TextStyle(color: accentColor.darken()),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

extension ColorHelpers on Color {
  Color darken([double amount = .2]) {
    final hsl = HSLColor.fromColor(this);
    return hsl
        .withLightness((hsl.lightness - amount).clamp(0.0, 1.0))
        .toColor();
  }
}

class _FunBubbles extends StatelessWidget {
  const _FunBubbles();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: [
          Positioned(
            top: 80,
            left: 20,
            child: _Bubble(size: 90, color: Colors.pinkAccent.withAlpha(41)),
          ),
          Positioned(
            top: 160,
            right: 30,
            child: _Bubble(size: 60, color: Colors.amber.withAlpha(41)),
          ),
          Positioned(
            bottom: 120,
            left: 40,
            child: _Bubble(size: 70, color: Colors.cyan.withAlpha(36)),
          ),
          Positioned(
            bottom: 200,
            right: 60,
            child: _Bubble(size: 100, color: Colors.deepPurple.withAlpha(31)),
          ),
        ],
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
