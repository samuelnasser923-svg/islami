import 'package:flutter_test/flutter_test.dart';

import 'package:islami/main.dart';
import 'package:islami/widgets/glyphs.dart';

void main() {
  testWidgets('Islami shell renders the Quran tab', (tester) async {
    await tester.pumpWidget(const IslamiApp());
    await tester.pump();

    expect(find.text('Most Recently'), findsOneWidget);
    expect(find.text('Suras List'), findsOneWidget);
    expect(find.byType(NavGlyph), findsNWidgets(5));
  });
}
