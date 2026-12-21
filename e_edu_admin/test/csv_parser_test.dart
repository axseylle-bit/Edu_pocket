import 'package:e_edu_admin/core/utils/csv_parser.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parseCsvTable gère UTF-8 BOM, guillemets, virgules et retours à la ligne', () {
    const sample = '\uFEFFHorodateur,Classe,"Votre avis, libre"\r\n'
        '20/12/2026 10:00,Tle A1,"Super appli,\ntrès claire !"\r\n'
        '20/12/2026 11:30,1ère S,"Bien ""mais"" ajoutez plus d\'exemples"\r\n';

    final table = parseCsvTable(sample);
    expect(table.headers, ['Horodateur', 'Classe', 'Votre avis, libre']);
    expect(table.rows.length, 2);
    expect(table.rows[0][2], 'Super appli,\ntrès claire !');
    expect(table.rows[1][2], 'Bien "mais" ajoutez plus d\'exemples');
  });

  test('parseCsvTable détecte le séparateur point-virgule', () {
    const sample = 'Horodateur;Classe;Note\n20/12/2026;Tle D;5\n';
    final table = parseCsvTable(sample);
    expect(table.headers, ['Horodateur', 'Classe', 'Note']);
    expect(table.rows.single, ['20/12/2026', 'Tle D', '5']);
  });
}
