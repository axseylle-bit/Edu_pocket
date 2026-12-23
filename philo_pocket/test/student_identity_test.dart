import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/providers/student_provider.dart';

void main() {
  group('StudentState.hasCustomFirstName', () {
    test('détecte les noms génériques et numéros de téléphone', () {
      expect(const StudentState(userName: '').hasCustomFirstName, isFalse);
      expect(const StudentState(userName: 'Élève').hasCustomFirstName, isFalse);
      expect(
        const StudentState(userName: 'Élève 065 30 40 52').hasCustomFirstName,
        isFalse,
      );
      expect(
        const StudentState(userName: '065 30 40 52').hasCustomFirstName,
        isFalse,
      );
      expect(
        const StudentState(userName: 'Utilisateur').hasCustomFirstName,
        isFalse,
      );
    });

    test('accepte un vrai prénom et extrait uniquement le prénom public', () {
      const s = StudentState(userName: 'Marie Nguema');
      expect(s.hasCustomFirstName, isTrue);
      expect(s.publicFirstName, 'Marie');
    });
  });
}
