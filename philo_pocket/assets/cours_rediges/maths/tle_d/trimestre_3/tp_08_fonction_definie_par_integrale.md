# TP 8 : FONCTION DÉFINIE PAR UNE INTÉGRALE

**Discipline :** Mathématiques  
**Classe :** Terminale D (Tle D) – Lycée  
**Trimestre :** 3ème Trimestre  
**Semaine de l'année :** Semaine 1 du 3ème Trimestre  
**Quota horaire :** 8 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de ce travail pratique, l'élève de Terminale D doit être capable de :
1. **Connaître le théorème fondamental** : si $f$ est continue sur $I$ et $a \in I$, la fonction $F(x) = \displaystyle\int_{a}^{x} f(t)\,dt$ est l'**unique primitive** de $f$ sur $I$ s'annulant en $a$ ($F'(x) = f(x)$ et $F(a) = 0$).
2. **Dériver une fonction composée** du type $G(x) = \displaystyle\int_{a}^{u(x)} f(t)\,dt$ : $G'(x) = u'(x) \cdot f(u(x))$.
3. **Étudier les variations et encadrer** une fonction définie par une intégrale sans forcément calculer explicitement l'intégrale.

---

## I. Activité préparatoire
Soit $F(x) = \displaystyle\int_{1}^{x} \dfrac{1}{t}\,dt$ pour $x > 0$.
1. Que vaut $F(1)$ ? Quelle est la dérivée $F'(x)$ sur $]0 ; +\infty[$ ?
2. Quelle fonction usuelle reconnaît-on en $F$ ?

---

## II. Savoir-faire essentiels

1. **Dérivation directe :** Si $F(x) = \displaystyle\int_{a}^{x} f(t)\,dt$ ($f$ continue sur $I$, $a \in I$), alors $F$ est dérivable sur $I$, $F(a) = 0$ et **$F'(x) = f(x)$**.
2. **Dérivation avec borne $u(x)$ :** Si $G(x) = \displaystyle\int_{a}^{u(x)} f(t)\,dt$ ($u$ dérivable à valeurs dans $I$), alors :
   $$G'(x) = u'(x) \cdot f(u(x))$$
   Et si $H(x) = \displaystyle\int_{u(x)}^{v(x)} f(t)\,dt$, alors $H'(x) = v'(x)f(v(x)) - u'(x)f(u(x))$.
3. **Signe et variations :** Le signe de $F'(x) = f(x)$ donne directement le sens de variation de $F$ ; le signe de $F(x)$ s'obtient par comparaison de $x$ et $a$ (si $f \ge 0$, $F(x) \ge 0$ pour $x \ge a$ et $F(x) \le 0$ pour $x \le a$).

---

## III. Exercices d'entraînement & Corrigés

### Exercice 1 : Étude de $F(x) = \displaystyle\int_{0}^{x} e^{-t^{2}}\,dt$
Soit $F$ définie sur $\mathbb{R}$ par $F(x) = \displaystyle\int_{0}^{x} e^{-t^{2}}\,dt$.
1. Justifier que $F$ est dérivable sur $\mathbb{R}$, calculer $F'(x)$ et dresser le sens de variation de $F$.
2. Montrer que $F$ est impaire.
3. On pose $G(x) = \displaystyle\int_{x}^{2x} e^{-t^{2}}\,dt$. Calculer $G'(x)$.

**Corrigé :**
1. La fonction $t \mapsto e^{-t^{2}}$ est continue sur $\mathbb{R}$, donc $F$ est dérivable sur $\mathbb{R}$ et $F'(x) = e^{-x^{2}} > 0$ pour tout $x \in \mathbb{R}$. Ainsi $F$ est strictement croissante sur $\mathbb{R}$ (et $F(0) = 0$).
2. $F(-x) = \displaystyle\int_{0}^{-x} e^{-t^{2}}\,dt$. En posant $s = -t$ ($dt = -ds$) :
   $$F(-x) = \int_{0}^{x} e^{-s^{2}}(-ds) = -\int_{0}^{x} e^{-s^{2}}\,ds = -F(x)$$
   Donc $F$ est impaire.
3. $G(x) = F(2x) - F(x) \Rightarrow G'(x) = 2F'(2x) - F'(x) = 2e^{-4x^{2}} - e^{-x^{2}}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La dérivée de $F(x) = \displaystyle\int_{2}^{x} \sqrt{t^{2} + 1}\,dt$ sur $\mathbb{R}$ est :  
A. $\sqrt{x^{2} + 1} - \sqrt{5}$  
B. $\sqrt{x^{2} + 1}$  
C. $\dfrac{x}{\sqrt{x^{2} + 1}}$  
D. $0$  
*Réponse correcte :* B — *Explication :* $F'(x) = f(x) = \sqrt{x^{2} + 1}$.

**Question 2 :** La dérivée de $G(x) = \displaystyle\int_{1}^{x^{2}} \ln(t)\,dt$ sur $]0 ; +\infty[$ est :  
A. $\ln(x^{2})$  
B. $2x\,\ln(x^{2})$  
C. $\dfrac{1}{x^{2}}$  
D. $2x\,\ln(x)$  
*Réponse correcte :* B — *Explication :* $G'(x) = (x^{2})' \cdot \ln(x^{2}) = 2x\,\ln(x^{2}) = 4x\,\ln(x)$.
