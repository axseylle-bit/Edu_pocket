# Charte des notations mathématiques — Collège (6e à 3e)

> **Référence prioritaire :** Photos manuscrites et captures fournies par l'autrice, complétées par les règles éditoriales ci-dessous.
> **Périmètre :** Tous les cours et fiches de Mathématiques collège (`6e`, `5e`, `4e`, `3e`) dans `philo_pocket/assets/cours_rediges/maths/`.
> **Règle de rendu :** Toute notation mathématique doit être écrite en LaTeX canonique délimité par `$ ... $` (en ligne) ou `$$ ... $$` (centré).

---

## 1. Analyse des photos de référence

- **Lisibilité :** Tous les éléments des photos transmises sont parfaitement lisibles.
- **Contradictions détectées :** **Aucune contradiction** entre les photos et les règles écrites.
- **Compléments apportés par les photos (prioritaires) :**
  1. **Racine carrée :** la photo manuscrite impose la notation $\sqrt{a}$ avec barre horizontale supérieure (vinculum) couvrant l'intégralité du radicande ; les captures complémentaires imposent que tout quotient sous un radical soit affiché en fraction empilée $\sqrt{\dfrac{a}{b}} = \dfrac{\sqrt{a}}{\sqrt{b}}$ (jamais $\sqrt{a/b}$).
  2. **Vecteur :** la photo manuscrite précise les deux formes autorisées : $\overrightarrow{AB}$ (deux points) **ou** $\vec{u}$ (une lettre minuscule).
  3. **Angle :** la photo manuscrite confirme que le chapeau $\widehat{ABC}$ doit couvrir **les trois lettres d'une extrémité à l'autre** (de $A$ à $C$), jamais uniquement la lettre centrale.
  4. **Indices de coordonnées :** la capture de la Séquence 11 de 3ème impose la vraie notation indicielle abaissée pour les abscisses et ordonnées ($x_A$, $x_B$, $y_A$, $y_B$, etc.) plutôt que `xA`, `xB`.

---

## 2. Tableau officiel des règles de notation

| # | Notion | Notation correcte (rendu) | Code LaTeX canonique | Exemple interdit |
| :--- | :--- | :--- | :--- | :--- |
| 1 | **Angle (nom)** | $\widehat{ABC}$ (chapeau couvrant les 3 lettres) | `$\widehat{ABC}$` | `ABC`, `AB̂C`, `BÂC`, `angle ABC`, `P^` |
| 2 | **Angle (mesure)** | $\widehat{ABC} = 60^\circ$ *(ou $\text{mes}\,\widehat{ABC} = 60^\circ$ si validé)* | `$\widehat{ABC} = 60^\circ$` | `mes ABC = 60°`, `AB̂C = 60 deg`, `angle ABC = 60°` |
| 3 | **Segment** | $[AB]$ | `$[AB]$` | `segment AB`, `AB` (pour désigner l'objet géométrique) |
| 4 | **Droite** | $(AB)$ ou $(d)$ | `$(AB)$`, `$(d)$` | `droite AB` sans parenthèses, `d` seule pour une droite |
| 5 | **Demi-droite** | $[AB)$ | `$[AB)$` | `[AB`, `(AB]` pour l'origine en $A$ |
| 6 | **Longueur (distance)** | $AB$ (sans crochets ni parenthèses) | `$AB$` | `[AB] = 5 cm`, `(AB) = 5 cm` |
| 7 | **Parallélisme** | $(AB) \mathbin{/\!/} (CD)$ *(barres obliques `//`, usage français/IPN)* | `$(AB) // (CD)$` *(ou `$(AB) \mathbin{/\!/} (CD)$`)* | `(AB) ∥ (CD)` (barres verticales), `AB // CD` (sans parenthèses) |
| 8 | **Perpendicularité** | $(AB) \perp (CD)$ | `$(AB) \perp (CD)$` | `(AB) _|_ (CD)`, `AB perp CD` |
| 9 | **Quotient / Fraction** | $\dfrac{a}{b}$ | `$\dfrac{a}{b}$` | `a/b`, `(a+b)/c`, `3/4` dans une formule mathématique |
| 10 | **Racine carrée** *(photo)* | $\sqrt{a}$, $\sqrt{a+b}$ | `$\sqrt{a}$`, `$\sqrt{a + b}$` | `√a`, `√(a+b)`, `racine(a)` |
| 11 | **Quotient sous radical** *(captures)* | $\sqrt{\dfrac{a}{b}} = \dfrac{\sqrt{a}}{\sqrt{b}}$ | `$\sqrt{\dfrac{a}{b}} = \dfrac{\sqrt{a}}{\sqrt{b}}$` | `√(a/b)`, `$\sqrt{a/b}$`, `√a / √b` |
| 12 | **Vecteur** *(photo)* | $\overrightarrow{AB}$ ou $\vec{u}$ (et vecteur nul $\vec{0}$) | `$\overrightarrow{AB}$`, `$\vec{u}$`, `$\vec{0}$` | `vecteur AB`, `vecteur u`, `AB` sans flèche pour un vecteur, `0 avec une flèche` |
| 13 | **Indices** | $A_1$, $x_A$, $x_B$, $y_M$, $S_O$, $S_{(d)}$, $t_{\overrightarrow{AB}}$, $n_1$, $n_p$ | `$A_1$`, `$x_A$`, `$x_B$`, `$S_O$`, `$S_{(d)}$`, `$t_{\overrightarrow{AB}}$`, `$n_1$`, `$n_p$` | `A1`, `xA`, `xB`, `yM`, `S_O` hors `$...$`, `n1`, `np`, `xp` |
| 14 | **Exposants / Puissances** | $x^{2}$, $3 \times 10^{-4}$ | `$x^{2}$`, `$3 \times 10^{-4}$` | `x^2` hors `$...$`, `10^(-4)`, `3 * 10^-4`, `x2` |
| 15 | **Nombres décimaux** | $3{,}5$ (virgule décimale, jamais le point) | `$3{,}5$` | `3.5`, `$3,5$` (espace indésirable après la virgule en mode math) |
| 16 | **Séparateur des milliers** | $12\,500$ (espace fine insécable) | `$12\,500$` | `12500` (sans espace à partir de 5 chiffres), `12.500`, `12,500` |
| 17 | **Multiplication** | $a \times b$, $3 \times 10^{-4}$ | `$a \times b$`, `$3 \times 10^{-4}$` | `a * b`, `3 x 4`, `2x3` (lettre `x` ou astérisque `*`) |

---

## 3. Cas exclus (ne jamais transformer en notation mathématique)

- **Dates et années scolaires :** `2026/2027`, `15/09/2026` (ne pas convertir en fraction).
- **Sigles et barèmes :** `IPN/IGS`, `20/20 pts`, `6/20` (ne pas convertir en fraction).
- **Critères d'évaluation IPN :** `C1`, `C2`, `C3`, `C4` (ne pas mettre en indice).
- **Unités composées courantes en prose :** `km/h`, `m/s`, `FCFA/kg` (sauf si écrites explicitement comme quotient de grandeurs dans une formule).

---

## 4. Point de validation demandé avant l'Étape 2

1. **Mesure d'angle :** dans les cours actuels (conformément à l'usage IPN Gabon), on trouve parfois `mes \widehat{ABC} = 60^\circ`. Souhaites-tu uniformiser **strictement** sur `$\widehat{ABC} = 60^\circ$` (sans `mes`), ou garder `$\text{mes}\,\widehat{ABC} = 60^\circ$` quand le mot `mes` est déjà présent ?
2. **Séparateur des milliers :** appliquer l'espace fine `\,` à partir de 4 chiffres (`$1\,000$`) ou uniquement à partir de 5 chiffres (`$12\,500$`) ?
