import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:demo_flatter/Trang2.dart';

void main() {
  testWidgets('Thêm và đánh dấu hoàn thành công việc', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Trang2()),
    );

    expect(find.text('Học Dart cơ bản'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Ôn tập bài Lab 12');
    await tester.tap(find.text('Thêm'));
    await tester.pump();

    expect(find.text('Ôn tập bài Lab 12'), findsOneWidget);

    final checkbox = find.byType(Checkbox).first;
    expect(tester.widget<Checkbox>(checkbox).value, isFalse);
    await tester.tap(checkbox);
    await tester.pump();

    expect(tester.widget<Checkbox>(checkbox).value, isTrue);
  });

  testWidgets('Không thêm công việc rỗng', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Trang2()),
    );

    await tester.tap(find.text('Thêm'));
    await tester.pump();

    expect(find.byType(ListTile), findsNWidgets(2));
  });
}
