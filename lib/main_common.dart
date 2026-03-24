import 'package:flutter/widgets.dart';

import 'app.dart';
import 'config/app_config.dart';

Future<void> bootstrap(AppConfig config) async {
  WidgetsFlutterBinding.ensureInitialized();

  // Em um app real, este e o ponto para inicializar Firebase com
  // arquivos/opcoes especificos de cada ambiente.
  runApp(EnvironmentApp(config: config));
}
