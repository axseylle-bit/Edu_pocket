import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/models/class_year_lock.dart';

void main() {
  group('ClassYearLock', () {
    test('calcule la bonne année académique (bascule le 1er juillet)', () {
      expect(
        ClassYearLock.academicYearForClassSelection(DateTime(2026, 12, 23)),
        '2026-2027',
      );
      expect(
        ClassYearLock.academicYearForClassSelection(DateTime(2027, 6, 30)),
        '2026-2027',
      );
      expect(
        ClassYearLock.academicYearForClassSelection(DateTime(2027, 7, 1)),
        '2027-2028',
      );
      expect(
        ClassYearLock.academicYearForClassSelection(DateTime(2027, 9, 10)),
        '2027-2028',
      );
    });

    test('autorise le choix initial si aucune classe enregistrée', () {
      expect(
        ClassYearLock.isLocked(
          hasSavedClass: false,
          lockedYear: '',
          isAdmin: false,
          now: DateTime(2026, 12, 23),
        ),
        isFalse,
      );
    });

    test('verrouille toute l’année académique en cours (y compris anciens comptes)', () {
      expect(
        ClassYearLock.isLocked(
          hasSavedClass: true,
          lockedYear: '2026-2027',
          isAdmin: false,
          now: DateTime(2026, 12, 23),
        ),
        isTrue,
      );
      expect(
        ClassYearLock.isLocked(
          hasSavedClass: true,
          lockedYear: '2026-2027',
          isAdmin: false,
          now: DateTime(2027, 3, 15),
        ),
        isTrue,
      );
      expect(
        ClassYearLock.isLocked(
          hasSavedClass: true,
          lockedYear: '',
          isAdmin: false,
          now: DateTime(2026, 12, 23),
        ),
        isTrue,
      );
    });

    test('se déverrouille le 1er juillet pour anticiper l’année suivante puis se reverrouille', () {
      expect(
        ClassYearLock.isLocked(
          hasSavedClass: true,
          lockedYear: '2026-2027',
          isAdmin: false,
          now: DateTime(2027, 7, 1),
        ),
        isFalse,
      );
      expect(
        ClassYearLock.isLocked(
          hasSavedClass: true,
          lockedYear: '2027-2028',
          isAdmin: false,
          now: DateTime(2027, 7, 15),
        ),
        isTrue,
      );
      expect(
        ClassYearLock.nextUnlockLabel(now: DateTime(2026, 12, 23)),
        '1er juillet 2027',
      );
      expect(
        ClassYearLock.nextUnlockLabel(now: DateTime(2027, 7, 15)),
        '1er juillet 2028',
      );
    });

    test('exempte toujours le Super Admin', () {
      expect(
        ClassYearLock.isLocked(
          hasSavedClass: true,
          lockedYear: '2026-2027',
          isAdmin: true,
          now: DateTime(2026, 12, 23),
        ),
        isFalse,
      );
    });
  });
}
