// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_app/main.dart';
import 'package:todo_app/models/todo.dart';
import 'package:todo_app/services/todo_service.dart';

void main() {
  testWidgets('TODO app shows the main list', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(MyApp(todoService: TodoService(prefs)));

    expect(find.text('TODOリスト'), findsOneWidget);
  });

  testWidgets('TODO can be deleted after confirmation', (WidgetTester tester) async {
    await initializeDateFormatting('ja');
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final service = TodoService(prefs);
    await service.saveTodos([
      Todo(
        id: 'todo-1',
        title: '買い物',
        detail: 'キャベツ買う',
        dueDate: DateTime(2026, 12, 30),
      ),
    ]);

    await tester.pumpWidget(MyApp(todoService: service));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('TODOを削除'));
    await tester.pumpAndSettle();
    expect(find.text('TODOを削除しますか？'), findsOneWidget);

    await tester.tap(find.widgetWithText(TextButton, '削除'));
    await tester.pumpAndSettle();
    expect(find.text('買い物'), findsNothing);
    expect(await service.getTodos(), isEmpty);
  });
}
