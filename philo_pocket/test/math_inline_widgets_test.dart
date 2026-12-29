import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/widgets/math_inline_widgets.dart';

void main() {
  group('prepareRichMathMarkdown', () {
    test('ne met jamais de fleche vecteur sur ET dans VECTEURS ET', () {
      const title =
          '# SÉQUENCE 17 : COORDONNÉES DE VECTEURS ET APPLICATIONS AFFINES';
      final result = prepareRichMathMarkdown(title);
      expect(result, isNot(contains('⟦vec:ET⟧')));
      expect(result, contains('VECTEURS ET APPLICATIONS'));
    });

    test('uniformise mes(AMB) et \\widehat{AOB} en jetons angle', () {
      const text = r'mes($\widehat{AOB}$) = 2 × mes(AMB)';
      final result = prepareRichMathMarkdown(text);
      expect(result, contains('⟦angle:AOB⟧'));
      expect(result, contains('⟦angle:AMB⟧'));
    });

    test('ne coupe pas les decimaux 4,2 / 7 ou notes 11,93 / 20 en fractions', () {
      expect(prepareRichMathMarkdown('4,2 / 7'), '4,2 / 7');
      expect(prepareRichMathMarkdown('11,93 / 20'), '11,93 / 20');
      expect(prepareRichMathMarkdown('7,0 / 7'), '7,0 / 7');
    });

    test('lie les delimiteurs et gere norme et racine de quotient', () {
      final lineSub = prepareRichMathMarkdown(r'la droite ($d_1$)');
      expect(lineSub, contains('(d₁)'));

      final xSub = prepareRichMathMarkdown(r'abscisse ($x_A$)');
      expect(xSub, contains('(\u2060⟦sub:x¦A⟧\u2060)'));

      final norm = prepareRichMathMarkdown(r'$\|\vec{u}\|$');
      expect(norm, contains('‖\u2060⟦vec:u⟧\u2060‖'));

      final sqrtFrac = prepareRichMathMarkdown(r'$\sqrt{\dfrac{a}{b}}$');
      expect(sqrtFrac, contains('⟦sqrt:a/b⟧'));
    });
  });

  group('MarkdownBody + buildMathMarkdownBuilders', () {
    testWidgets(
      'rend vecteurs, angles, indices et racines inline sans retour a la ligne',
      (WidgetTester tester) async {
        const raw = r'''
Le vecteur $\vec{u}$(3 ; 4), l'angle $\widehat{AOB}$, la droite (d_1) et la norme $\sqrt{x^{2} + y^{2}}$ restent sur la même ligne.
''';
        final prepared = prepareRichMathMarkdown(raw.trim());

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: MarkdownBody(
                data: prepared,
                extensionSet: buildMathMarkdownExtensionSet(),
                builders: buildMathMarkdownBuilders(),
              ),
            ),
          ),
        );

        // Tous les éléments inline doivent être fusionnés dans un seul RichText
        // du paragraphe (plus les RichText internes de chaque WidgetSpan).
        final vecFinder = find.byType(MathVectorWidget);
        final angleFinder = find.byType(MathAngleWidget);
        final subFinder = find.byType(MathSubscriptWidget);
        final sqrtFinder = find.byType(MathSqrtWidget);

        expect(vecFinder, findsOneWidget);
        expect(angleFinder, findsOneWidget);
        expect(subFinder, findsOneWidget);
        expect(sqrtFinder, findsOneWidget);

        // Vérifier que le RichText parent contient bien des WidgetSpan inline
        // (et non une séparation en plusieurs blocs Column).
        final richTexts = tester.widgetList<RichText>(find.byType(RichText));
        final paragraphRichText = richTexts.firstWhere(
          (rt) => rt.text.toPlainText().contains('Le vecteur'),
        );
        final widgetSpans = <WidgetSpan>[];
        paragraphRichText.text.visitChildren((span) {
          if (span is WidgetSpan) {
            widgetSpans.add(span);
          }
          return true;
        });

        expect(widgetSpans.length, 4);
        expect(
          paragraphRichText.text.toPlainText(),
          contains('restent sur la même ligne.'),
        );
      },
    );
  });
}
