import 'package:flutter_test/flutter_test.dart';

void setUpTestEnvironment() {
  TestWidgetsFlutterBinding.ensureInitialized();
}

void tearDownTestEnvironment() {
  // TestWidgetsFlutterBinding.instance?.clearAllTestAppBindings();
  // Method deprecated/removed in newer Flutter versions
}

Future<void> wait(Duration duration) async {
  await Future.delayed(duration);
}

void expectWidgetExists(Finder finder) {
  expect(finder, findsOneWidget);
}

void expectWidgetNotExists(Finder finder) {
  expect(finder, findsNothing);
}
