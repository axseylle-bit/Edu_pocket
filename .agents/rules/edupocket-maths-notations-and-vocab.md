---
description: Charte officielle des notations mathématiques collège (6e–3e), vocabulaire IPN Gabon, garde-fou anti-faux-positifs (mots français) et fraîcheur PWA des cours Markdown.
---

# Charte des notations mathématiques & vocabulaire IPN (Collège 6e–3e)

Ces règles s'appliquent impérativement à toute création, révision ou rendu des cours et fiches de Mathématiques (6e à 3e) dans `philo_pocket/assets/cours_rediges/maths/` ainsi qu'au moteur de rendu `philo_pocket/lib/core/widgets/math_inline_widgets.dart` (référence complète : `CHARTE_NOTATIONS.md`) :

1. **Notations mathématiques canoniques en LaTeX (`$...$`)** :
   - **Angles** : `$\widehat{ABC}$` (chapeau couvrant les 3 lettres, extrémités incluses) ; mesure `$\widehat{ABC} = 60^\circ$`.
   - **Objets géométriques** : segment `$[AB]$`, droite `$(AB)$` / `$(d)$`, demi-droite `$[AB)$`, longueur `$AB$`.
   - **Parallélisme et perpendicularité** : parallélisme **oblique** `$(AB) // (CD)$` (jamais vertical `∥`), perpendicularité `$(AB) \perp (CD)$`.
   - **Quotients et racines** : toujours `$\dfrac{a}{b}$` (jamais `a/b`), `$\sqrt{a}$` (jamais `√a`), et quotient sous radical en fraction empilée `$\sqrt{\dfrac{a}{b}} = \dfrac{\sqrt{a}}{\sqrt{b}}$`.
   - **Vecteurs** : `$\overrightarrow{AB}$`, `$\vec{u}$`, `$\vec{0}$` (jamais `vecteur AB` ou `0 avec une flèche` en texte brut).
   - **Indices et exposants** : vrais indices abaissés `$A_1$`, `$x_A$`, `$x_B$`, `$y_M$`, `$S_O$`, `$S_{(d)}$`, `$t_{\overrightarrow{AB}}$`, `$n_1$`, `$n_p$` ; exposants `$x^{2}$`, `$3 \times 10^{-4}$`.
   - **Nombres et multiplication** : virgule décimale `$3{,}5$` (jamais `3.5`), espace fine des milliers `$12\,500$`, multiplication `$\times$` (jamais `*` ni `x`).
   - **Exclusions strictes** : ne jamais convertir en fraction/indice les dates (`2026/2027`), sigles (`IPN/IGS`), barèmes (`20/20`), critères (`C1`–`C4`), ni unités courantes en prose (`km/h`, `m/s`).

2. **Vocabulaire et rigueur IPN Gabon (6e–3e)** :
   - Ne jamais employer les termes `isométrie` ou `glissement` pour désigner une transformation géométrique au collège (6e–3e).
   - Dans toute définition de translation, introduire explicitement deux points distincts $A$ et $B$ avant d'écrire $\overrightarrow{MM'} = \overrightarrow{AB}$ et le parallélogramme $ABM'M$ (lorsque $M \notin (AB)$).

3. **Zéro annotation mathématique sur les mots français (`math_inline_widgets.dart`)** :
   - Ne jamais activer `caseSensitive: false` sur une expression régulière contenant `[A-Z]{2}` (sinon des mots français de 2 lettres comme `et`, `de`, `en`, `du`, `un` reçoivent une flèche de vecteur).
   - Conserver la liste de garde-fou des mots français de 2 lettres et le test de non-régression dans `test/responsive_markdown_body_test.dart`.

4. **Fraîcheur des cours `.md` dans le Service Worker (`edupocket_sw.js`)** :
   - Garder les fichiers `.md` en stratégie **Network-First** (avec repli cache hors-ligne) et les inclure dans `clearCompiledCodeCache()`, afin qu'aucun téléphone ne serve d'anciens cours en cache après un déploiement.

5. **Paliers officiels du Pôle Sciences 1er cycle (Collège 6e–3e)** :
   - Au **1er cycle (6e–3e)**, **SVT**, **Mathématiques** et **Physique-Chimie** forment un **pack indissociable de 3** (`SubscriptionPole.sciences`).
   - Noms officiels par ordre de difficulté (un seul nom par palier, zéro doublon avec la Philosophie ou le Technique) :
     - **Pythagore** (`Gratuit` — Élémentaire)
     - **Darwin** (`Essentiel` — 2 500 FCFA/mois)
     - **Newton** (`Confort` — 5 000 FCFA/mois)
   - Ne jamais réintroduire les anciens noms (`Thalès & Pythagore`, `Galilée & Newton`, `Albert Einstein`) pour le 1er cycle. Les noms et l'option à la carte du **2nd cycle** seront définis ultérieurement.

6. **Cadre pédagogique IPN Gabon : Collège = APC / Lycée = PPO** :
   - **1er cycle (Collège : 6e, 5e, 4e, 3e)** : appliquer strictement l'**APC** (Approche Par les Compétences — paliers, moments didactiques, situations d'intégration, grille critériée `C1`–`C4`).
   - **2nd cycle (Lycée : 2nde, 1ère, Terminale)** : il n'y a **pas d'APC**. Appliquer strictement la **PPO** (Pédagogie Par Objectifs — *objectifs spécifiques*, déroulement par *étapes & durée*, *exercices d'application*, *problèmes de synthèse* et *barème analytique sur 20 points* question par question, **jamais** de grille `C1`–`C4`, de *paliers* ni de *situations d'intégration*).
