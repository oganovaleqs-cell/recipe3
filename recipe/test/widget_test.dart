import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:recipe/my_app.dart';
import 'package:recipe/providers/favorites_provider.dart';

void main() {
  testWidgets('App builds', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider<FavoritesProvider>(
        create: (_) => FavoritesProvider(),
        child: const MyApp(),
      ),
    );

    await tester.pump();
    expect(find.text('Բաղադրատոմսեր'), findsWidgets);
  });
}
