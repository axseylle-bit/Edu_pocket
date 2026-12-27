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
    'ResponsiveMarkdownBody rend uniformément les 5 notations mathématiques graphiques (angle, racine, vecteur, quotient, indice)',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      const mathSample = r'''
Angles : mes $\widehat{ABC} = 60^\circ$, l'angle A'B'C', cos(BÂC) et mes P^ = 102°.

Racines carrées : $\sqrt{a}$, √(16 + 9) = 5, √(a / b) = √a / √b et sin 60° = √3/2.

Vecteurs : Vecteur u, vecteurs AB et AC, vecteurs u(3 ; -2) et v(-6 ; 4), vecteur(OM') = -3 × vecteur(OM), AB(xB - xA ; yB - yA), le vecteur AB = 2 u, vecteur nul 0.

Quotients : AM/AB = AN/AC, $\frac{a}{b} = 3/4$, √12 / √3 (programme 2026/2027, IPN/IGS, note 20/20 pts).

Indices : S_O, S_(d), $t_{\overrightarrow{AB}}$, x_A, |xB - xA|, (d1) // (d2), A1B1 = 6 cm, n1, np, xp (Critère C1).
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
      // 4 angles (ABC, A'B'C', BAC, P)
      expect(find.byType(MathAngleWidget), findsNWidgets(4));
      // Racines carrées (a, 16+9, a/b, √a et √b dans fraction, √3 dans fraction, √12 et √3 dans fraction)
      expect(find.byType(MathSqrtWidget), findsNWidgets(8));
      // Vecteurs (u, AB, AC, u, v, OM', OM, AB coords, AB, u, 0, + AB dans t_AB)
      expect(find.byType(MathVectorWidget), findsNWidgets(12));
      // Quotients (a/b sous radical, √a/√b, √3/2, AM/AB, AN/AC, a/b, 3/4, √12/√3)
      expect(find.byType(MathFractionWidget), findsNWidgets(8));
      // Indices (xB, xA, yB, yA dans AB(...) + S_O, S_(d), t_AB, x_A, xB, xA, d1, d2, A1, B1, n1, np, xp)
      expect(find.byType(MathSubscriptWidget), findsNWidgets(17));
      // Zéro faux positif sur dates, sigles, barèmes et critères C1
      expect(find.textContaining('2026/2027'), findsOneWidget);
      expect(find.textContaining('IPN/IGS'), findsOneWidget);
      expect(find.textContaining('20/20 pts'), findsOneWidget);
      expect(find.textContaining('Critère C1'), findsOneWidget);

      // Zéro flèche de vecteur sur les mots français ("vecteurs et", "vecteur de", "vecteur en", "vecteurs ET")
      final frenchProbe = prepareRichMathMarkdown(
        'Les vecteurs et les translations, un vecteur de longueur 4, un vecteur en géométrie, vecteurs ET points.',
      );
      expect(frenchProbe, isNot(contains('⟦vec:')));
    },
  );
}
