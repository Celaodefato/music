import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:music_reader/core/models/folder.dart';
import 'package:music_reader/features/folders/folders_list_screen.dart';

void main() {
  group('FoldersListScreen', () {
    testWidgets('shows no folders message when the list is empty',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: FoldersListScreen(
            folders: [],
            onAddFolder: () {},
          ),
        ),
      );

      expect(find.text('Pastas'), findsOneWidget);
      expect(find.text('Nenhuma pasta encontrada.'), findsOneWidget);
    });

    testWidgets('shows a list of folders', (WidgetTester tester) async {
      final folders = [
        Folder(name: 'Louvores'),
        Folder(name: 'Estudos'),
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: FoldersListScreen(
            folders: folders,
            onAddFolder: () {},
          ),
        ),
      );

      expect(find.text('Louvores'), findsOneWidget);
      expect(find.text('Estudos'), findsOneWidget);
      expect(find.text('Nenhuma pasta encontrada.'), findsNothing);
    });
  });
}
