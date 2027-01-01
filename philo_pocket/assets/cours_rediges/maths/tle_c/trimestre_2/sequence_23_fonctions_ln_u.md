# SÉQUENCE 23 : FONCTIONS DU TYPE $\ln \circ u$ ET PRIMITIVES DE $\dfrac{u'}{u}$

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 3 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Déterminer l'ensemble de définition et la dérivée** de $\ln(u(x))$ et $\ln|u(x)|$ : $(\ln|u|)' = \dfrac{u'}{u}$.
2. **Calculer les primitives des fonctions du type $\dfrac{u'}{u}$** ($\ln|u| + C$).

---

## I. Activité préparatoire
Déterminer une primitive de $f(x) = \dfrac{1}{x\,\ln x}$ sur $]1 ; +\infty[$ en posant $u(x) = \ln(x)$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Domaine :** $\ln(u(x))$ existe pour $u(x) > 0$ ; $\ln|u(x)|$ existe pour $u(x) \neq 0$.
- **Dérivée :** $(\ln|u|)' = \dfrac{u'}{u}$ sur tout intervalle où $u$ est dérivable et $u \neq 0$.
- **Primitives :** Sur tout intervalle où $u$ est dérivable et ne s'annule pas, les primitives de $\dfrac{u'(x)}{u(x)}$ sont $\ln|u(x)| + C$ ($C \in \mathbb{R}$).

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Étude de $\ln|u|$ et primitive
1. Déterminer le domaine et la dérivée de $f(x) = \ln|x^{2} - 1|$.
2. Déterminer une primitive sur $\mathbb{R}$ de $g(x) = \dfrac{e^x - e^{-x}}{e^x + e^{-x}}$.

**Corrigé :**
1. $x^{2} - 1 \neq 0 \Leftrightarrow D_f = \mathbb{R} \setminus \{-1 ; 1\}$.
   Sur chaque intervalle de $D_f$, $f'(x) = \dfrac{2x}{x^{2} - 1}$.
2. On pose $u(x) = e^x + e^{-x} > 0$ sur $\mathbb{R}$ ; $u'(x) = e^x - e^{-x}$.
   Donc $g(x) = \dfrac{u'(x)}{u(x)} \Rightarrow G(x) = \ln(e^x + e^{-x})$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Une primitive de $\dfrac{1}{2x - 4}$ sur $]-\infty ; 2[$ est :  
A. $\dfrac{1}{2}\ln(2x - 4)$  
B. $\dfrac{1}{2}\ln(4 - 2x)$  
C. $\ln|2x - 4|$  
D. $-\dfrac{2}{(2x - 4)^{2}}$  
*Réponse correcte :* B — *Explication :* Sur $]-\infty ; 2[$, $2x - 4 < 0$, donc $|2x - 4| = 4 - 2x$, et $\dfrac{1}{2}\ln|2x - 4| = \dfrac{1}{2}\ln(4 - 2x)$.

**Question 2 :** La dérivée de $\ln(x + \sqrt{x^{2} + 1})$ sur $\mathbb{R}$ vaut :  
A. $\dfrac{1}{\sqrt{x^{2} + 1}}$  
B. $\dfrac{1}{x + \sqrt{x^{2} + 1}}$  
C. $\dfrac{2x}{\sqrt{x^{2} + 1}}$  
D. $\dfrac{x}{\sqrt{x^{2} + 1}}$  
*Réponse correcte :* A — *Explication :* $\dfrac{1 + \dfrac{x}{\sqrt{x^{2}+1}}}{x + \sqrt{x^{2}+1}} = \dfrac{1}{\sqrt{x^{2} + 1}}$.
