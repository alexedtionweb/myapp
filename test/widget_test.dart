import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/main.dart';
import 'package:provider/provider.dart';
import 'package:network_image_mock/network_image_mock.dart';

void main() {
  testWidgets('UserListMockScreen has a title and search field', (WidgetTester tester) async {
    mockNetworkImagesFor(() async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (context) => ThemeProvider(),
          child: const MyApp(),
        ),
      );

      // Verify that our screen has a title.
      expect(find.text('Lista de Usuários'), findsOneWidget);

      // Verify that our screen has a search field.
      expect(find.byType(TextField), findsOneWidget);
    });
  });
}
