import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/widgets/math_inline_widgets.dart';
import 'package:philo_pocket/core/widgets/responsive_markdown_body.dart';

const String _sample6eCourseMarkdown = '''
# SÉQUENCE 1 : ARITHMÉTIQUE — NOMBRES ENTIERS NATURELS

| FICHE DE PRÉPARATION PÉDAGOGIQUE — MATHÉMATIQUES 6ème |
| :--- |
| **Discipline :** Mathématiques | **Niveau :** 6ème | **Volume horaire :** 4 heures |
| **Matériel :**<br>• Tableau mural<br>• Jetons |

| Moments Didactiques | Activités du Professeur | Activités des Apprenants | Trace Écrite |
| :--- | :--- | :--- | :--- |
| **1. Motivation** *(15 min)* | • Écrit au tableau : 450 750 FCFA.<br>• Demande comment lire cette somme. | • Observent le montant sur leur ardoise.<br>• Tentent de lire par tranches. | **Problématique :**<br>Comment lire les grands nombres ? |

> [!TIP]
> Ne confonds jamais un chiffre et un nombre !

| Temps (minutes) | 0 | 2 | 4 | 6 | 8 | 10 | 12 | 14 |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| Température (°C) | 25 | 45 | 65 | 85 | 100 | 100 | 100 | 100 |

      | Compétence du Palier 3 | À la fin du palier 3, l'élève résout une situation problème sur le pavé droit. |

      | Matériel pédagogique | Boîte de craies, règle graduée, ciseaux. |

        | Moments d'apprentissage | Étape (Durée) | Activités du professeur | Activités des élèves |

        | 1. Explorer | Étape 1 : Prérequis (5 min) | Montre une boîte de craies et demande combien de faces elle possède. | Observent la boîte, identifient des rectangles et comptent 6 faces. |
''';

void main() {
  testWidgets(
    'ResponsiveMarkdownBody rend les tableaux 6e-3e sans colonnes écrasées sur smartphone 390x844',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: ResponsiveMarkdownBody(data: _sample6eCourseMarkdown),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Zéro erreur de débordement RenderFlex
      expect(tester.takeException(), isNull);

      // Cartouche : les 3 colonnes de la ligne métadonnées sont bien présentes
      expect(find.textContaining('FICHE DE PRÉPARATION PÉDAGOGIQUE'),
          findsOneWidget);
      expect(find.textContaining('Mathématiques'), findsWidgets);
      expect(find.textContaining('6ème'), findsWidgets);
      expect(find.textContaining('4 heures'), findsOneWidget);

      // Balises <br> et [!TIP] nettoyées
      expect(find.textContaining('<br>'), findsNothing);
      expect(find.textContaining('[!TIP]'), findsNothing);
      expect(find.textContaining('Astuce'), findsOneWidget);

      // Tableau 4 colonnes converti en cartes empilées sur mobile (< 640 px)
      expect(find.text('Activités du Professeur'), findsOneWidget);
      expect(find.text('Activités des Apprenants'), findsOneWidget);
      expect(find.text('Trace Écrite'), findsOneWidget);

      // Fiche APC indentée sans séparateur correctement rendue
      expect(find.text('Compétence du Palier 3'), findsOneWidget);
      expect(find.text('Activités des élèves'), findsOneWidget);

      // Le tableau numérique 9 colonnes reste un Table dans un scroll horizontal
      expect(find.byType(Table), findsOneWidget);
      expect(
        find.text('Fais glisser le tableau horizontalement pour tout lire'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'ResponsiveMarkdownBody rend les tableaux en format tableau sur PC 1366x600 sans débordement',
    (tester) async {
      tester.view.physicalSize = const Size(1366, 600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              padding: EdgeInsets.all(24),
              child: ResponsiveMarkdownBody(data: _sample6eCourseMarkdown),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      // Sur écran large (>= 640 px), les 3 tableaux de données (didactique,
      // numérique et APC 4 colonnes) sont rendus en vrais tableaux.
      expect(find.byType(Table), findsNWidgets(3));
    },
  );

  testWidgets(
    'ResponsiveMarkdownBody rend les 4 notations mathématiques graphiques (angle, racine, vecteur, quotient)',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      const mathSample = r'''
Angle : mes $\widehat{ABC} = 60^\circ$ et mes P^ = 102°.

Racine carrée : $\sqrt{a}$ et √(16 + 9) = 5.

Vecteur : $\overrightarrow{AB} = 2 \vec{u}$ et vecteur(OM') = -3 × vecteur(OM).

Quotient : $\frac{a}{b} = 3/4$ (programme 2026/2027, note 20/20 pts).
''';

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: ResponsiveMarkdownBody(data: mathSample),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.byType(MathAngleWidget), findsNWidgets(2));
      expect(find.byType(MathSqrtWidget), findsNWidgets(2));
      expect(find.byType(MathVectorWidget), findsNWidgets(4));
      expect(find.byType(MathFractionWidget), findsNWidgets(2));
      // Les dates 2026/2027 et notes 20/20 pts ne doivent pas être cassées
      expect(find.textContaining('2026/2027'), findsOneWidget);
      expect(find.textContaining('20/20 pts'), findsOneWidget);
    },
  );
}
