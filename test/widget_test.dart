import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:inventaris_mobile/app/modules/home/views/home_view.dart';

void main() {
  testWidgets('Test HomeView', (WidgetTester tester) async {

    await tester.pumpWidget(
      GetMaterialApp(
        home: const HomeView(),
      ),
    );

    expect(find.text("Dashboard Inventaris"), findsOneWidget);
  });
}