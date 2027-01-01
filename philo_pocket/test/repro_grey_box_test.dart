import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/student_level.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';
import 'package:philo_pocket/screens/cours/course_viewer_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FixedStudentNotifier extends StudentNotifier {
  final StudentState fixedState;
  _FixedStudentNotifier(this.fixedState) : super();

  @override
  Future<void> loadStudentData() async {
    state = fixedState;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('CourseViewerScreen grands_courants 390x844', (tester) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    const state = StudentState(
      tier: SubscriptionTier.gratuit,
      niveau: '1ère',
      serie: 'A1',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          studentProvider.overrideWith((_) => _FixedStudentNotifier(state)),
        ],
        child: const MaterialApp(
          home: CourseViewerScreen(
            notion: "Le matérialisme, l'idéalisme, l'empirisme et le rationalisme",
            discipline: 'philo',
            niveau: '1ère',
            serie: 'A',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(CourseViewerScreen), findsOneWidget);
  });
}
