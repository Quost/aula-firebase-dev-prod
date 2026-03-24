import 'package:flutter/material.dart';

import 'config/app_config.dart';

class EnvironmentApp extends StatelessWidget {
  const EnvironmentApp({super.key, required this.config});

  final AppConfig config;

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(seedColor: config.themeColor);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: config.appTitle,
      theme: ThemeData(
        colorScheme: scheme,
        scaffoldBackgroundColor: const Color(0xFFF7F4ED),
        appBarTheme: AppBarTheme(
          backgroundColor: config.themeColor,
          foregroundColor: Colors.white,
        ),
        cardTheme: const CardThemeData(
          color: Colors.white,
          elevation: 0,
          margin: EdgeInsets.zero,
        ),
      ),
      home: EnvironmentPage(config: config),
    );
  }
}

class EnvironmentPage extends StatelessWidget {
  const EnvironmentPage({super.key, required this.config});

  final AppConfig config;

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(
      context,
    ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700);

    return Scaffold(
      appBar: AppBar(title: Text(config.appTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _HeroCard(config: config),
                const SizedBox(height: 16),
                Text('O que muda entre DEV e PROD', style: titleStyle),
                const SizedBox(height: 12),
                _InfoCard(
                  icon: Icons.cloud_outlined,
                  label: 'Firebase projectId',
                  value: config.firebaseProjectId,
                ),
                const SizedBox(height: 12),
                _InfoCard(
                  icon: Icons.link,
                  label: 'API base URL',
                  value: config.apiBaseUrl,
                ),
                const SizedBox(height: 12),
                _InfoCard(
                  icon: Icons.storage_outlined,
                  label: 'Destino dos dados',
                  value: config.dataTarget,
                ),
                const SizedBox(height: 12),
                _InfoCard(
                  icon: Icons.analytics_outlined,
                  label: 'Analytics',
                  value: config.analyticsEnabled ? 'Ligado' : 'Desligado',
                ),
                const SizedBox(height: 12),
                _InfoCard(
                  icon: Icons.developer_mode_outlined,
                  label: 'Emulador Firebase',
                  value: config.useFirebaseEmulator ? 'Ligado' : 'Desligado',
                ),
                const SizedBox(height: 16),
                _LessonCard(config: config),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.config});

  final AppConfig config;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          colors: [
            config.themeColor,
            Color.lerp(config.themeColor, Colors.black, 0.22)!,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              config.flavorLabel,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Mesmo app, comportamento diferente.',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            config.environmentSummary,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                icon,
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: const Color(0xFF5F5A52),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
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

class _LessonCard extends StatelessWidget {
  const _LessonCard({required this.config});

  final AppConfig config;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBF2),
        border: Border.all(color: const Color(0xFFE9DEC7)),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Explicacao rapida da aula',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          Text(
            config.lessonText,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.4),
          ),
          const SizedBox(height: 12),
          const Text(
            'Regra pratica: o codigo pode ser o mesmo, mas as configuracoes criticas nao devem apontar para o mesmo lugar.',
          ),
        ],
      ),
    );
  }
}
