import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mobilelab5cet149/screen/addform.dart';   // ✅ import AddForm

void main() {
  testWidgets('AddForm loads correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AddForm());

    // ตรวจสอบว่าเจอข้อความ "เพิ่มข้อมูล" ใน AppBar
    expect(find.text('เพิ่มข้อมูล'), findsOneWidget);

    // ตรวจสอบว่ามี TextFormField อย่างน้อย 1 ช่อง
    expect(find.byType(TextFormField), findsWidgets);
  });
}
