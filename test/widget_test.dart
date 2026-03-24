import 'package:aula_firebase_dev_prod/app.dart';
import 'package:aula_firebase_dev_prod/config/app_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows dev environment details', (tester) async {
    await tester.pumpWidget(const EnvironmentApp(config: devConfig));

    expect(find.text('Aula Firebase - DEV'), findsOneWidget);
    expect(find.text('DEV'), findsOneWidget);
    expect(find.text('aula-firebase-dev'), findsOneWidget);
    expect(find.text('https://dev.api.exemplo.com'), findsOneWidget);
    expect(find.text('pedidos_dev'), findsOneWidget);
  });
}
