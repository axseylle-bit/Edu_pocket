import 'package:flutter_test/flutter_test.dart';
import 'package:philo_pocket/core/utils/math_text_formatter.dart';

void main() {
  group('MathTextFormatter', () {
    test('convertit les expressions inline et bloc sans laisser de dollars', () {
      const raw = r'Soit $f(x) = 2x^2 + 3$ et $$\Delta = b^2 - 4ac$$.';
      final formatted = MathTextFormatter.format(raw);

      expect(formatted, isNot(contains(r'$')));
      expect(formatted, equals('Soit f(x) = 2x² + 3 et Δ = b² - 4ac.'));
    });

    test('convertit les fractions imbriquées et racines carrées', () {
      const raw =
          r'Les solutions sont $x_1 = \frac{-b - \sqrt{\Delta}}{2a}$ et $\frac{\sqrt{2}}{2}$.';
      final formatted = MathTextFormatter.format(raw);

      expect(
        formatted,
        equals('Les solutions sont x₁ = (-b - √Δ)/(2a) et √2/2.'),
      );
    });

    test('gère les ensembles, symboles grecs, inégalités et vecteurs', () {
      const raw =
          r'Pour tout $x \in \mathbb{R} \setminus \{1\}$, $x \geq 0 \implies \overrightarrow{AB} \perp \vec{u}$.';
      final formatted = MathTextFormatter.format(raw);

      expect(
        formatted,
        equals(
          r'Pour tout x ∈ ℝ \ {1}, x ≥ 0 ⇒ vecteur AB ⊥ vecteur u.',
        ),
      );
    });

    test('gère les exposants négatifs, indices et unités physiques', () {
      const raw =
          r'La constante vaut $k = 9 \times 10^{9}\text{ N}\cdot\text{m}^2/\text{C}^2$ et $u_{n+1} = 10^{-3}$.';
      final formatted = MathTextFormatter.format(raw);

      expect(
        formatted,
        equals('La constante vaut k = 9 × 10⁹ N·m²/C² et uₙ₊₁ = 10⁻³.'),
      );
    });

    test('préserve les montants financiers en dollars', () {
      const raw = r'Le manuel coûte $15 et le cahier 5$ ou \$20.';
      final formatted = MathTextFormatter.format(raw);

      expect(formatted, equals(r'Le manuel coûte $15 et le cahier 5$ ou $20.'));
    });

    test('toSpeechText nettoie aussi le Markdown pour la synthèse vocale', () {
      const raw = r'Calcule **$\Delta = b^2 - 4ac$** puis vérifie $x \le 5$.';
      expect(
        MathTextFormatter.toSpeechText(raw),
        equals('Calcule Δ = b² - 4ac puis vérifie x ≤ 5.'),
      );
    });
  });
}
