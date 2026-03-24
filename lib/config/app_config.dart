import 'package:flutter/material.dart';

enum AppFlavor { dev, prod }

class AppConfig {
  const AppConfig({
    required this.flavor,
    required this.appTitle,
    required this.firebaseProjectId,
    required this.apiBaseUrl,
    required this.useFirebaseEmulator,
    required this.analyticsEnabled,
    required this.dataTarget,
    required this.themeColor,
  });

  final AppFlavor flavor;
  final String appTitle;
  final String firebaseProjectId;
  final String apiBaseUrl;
  final bool useFirebaseEmulator;
  final bool analyticsEnabled;
  final String dataTarget;
  final Color themeColor;

  String get flavorLabel => switch (flavor) {
    AppFlavor.dev => 'DEV',
    AppFlavor.prod => 'PROD',
  };

  String get environmentSummary => switch (flavor) {
    AppFlavor.dev => 'Seguro para teste, demo e validacao.',
    AppFlavor.prod => 'Conectado ao ambiente real do app.',
  };

  String get lessonText => switch (flavor) {
    AppFlavor.dev =>
      'Aqui voce pode testar sem medo: projeto separado, analytics desligado e dados isolados.',
    AppFlavor.prod =>
      'Aqui tudo vale de verdade: projeto real, analytics ligado e dados definitivos.',
  };
}

const devConfig = AppConfig(
  flavor: AppFlavor.dev,
  appTitle: 'Aula Firebase - DEV',
  firebaseProjectId: 'aula-firebase-dev',
  apiBaseUrl: 'https://dev.api.exemplo.com',
  useFirebaseEmulator: true,
  analyticsEnabled: false,
  dataTarget: 'pedidos_dev',
  themeColor: Color(0xFFE67E22),
);

const prodConfig = AppConfig(
  flavor: AppFlavor.prod,
  appTitle: 'Aula Firebase - PROD',
  firebaseProjectId: 'aula-firebase-prod',
  apiBaseUrl: 'https://api.exemplo.com',
  useFirebaseEmulator: false,
  analyticsEnabled: true,
  dataTarget: 'pedidos',
  themeColor: Color(0xFF0F766E),
);
