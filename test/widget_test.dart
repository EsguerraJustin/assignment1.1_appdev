import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:assignment1/data/cv_data.dart';
import 'package:assignment1/main.dart';
import 'package:assignment1/widgets/profile_avatar.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    // Offline test double for the clipboard: no real platform call.
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform,
            (MethodCall call) async => null);
  });

  testWidgets('renders the CV and copies the email',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CvApp());

    // Header and every section are present.
    expect(find.text(CvData.name), findsOneWidget);
    expect(find.text(CvData.about), findsOneWidget);
    expect(find.text('EDUCATION'), findsOneWidget);
    expect(find.text('REFERENCES'), findsOneWidget);

    // One primary action, in the bottom thumb zone.
    expect(find.text('Email me'), findsOneWidget);

    // Success state: copy confirmation, then it dismisses itself.
    await tester.tap(find.text('Email me'));
    await tester.pumpAndSettle();
    expect(find.text('Email copied'), findsOneWidget);

    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(find.text('Email copied'), findsNothing);
  });

  testWidgets('missing photo falls back to an initials avatar',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: ProfileAvatar())),
    );

    // The declared asset loads in tests, so force the failure path.
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: ProfileAvatar(assetPath: 'assets/none.jpg')),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(CvData.initials), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
