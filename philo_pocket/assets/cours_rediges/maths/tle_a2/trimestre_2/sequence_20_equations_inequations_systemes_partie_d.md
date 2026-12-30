# SÉQUENCE 20 : ÉQUATIONS, INÉQUATIONS ET SYSTÈMES (PARTIE D : ÉQUATIONS ET INÉQUATIONS AVEC $\exp$)

**Discipline :** Mathématiques  
**Classe :** Terminale A2 (Tle A2) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 10 du 2ème Trimestre  
**Quota horaire :** 2 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale A2 doit être capable de :
1. **Résoudre des équations et inéquations** du type $e^{u(x)} = e^{v(x)}$, $e^{u(x)} = k$, $e^{u(x)} \le k$.
2. **Résoudre des équations du 2nd degré en $e^x$** par changement de variable $X = e^x$ (en vérifiant $X > 0$).

---

## I. Activité préparatoire
Résoudre dans $\mathbb{R}$ :
1. $e^{x + 2} = e^{5}$
2. $e^x = 1$
3. $e^x = -4$

---

## II. Méthodes de résolution

La fonction $x \mapsto e^x$ est strictement croissante et strictement positive sur $\mathbb{R}$ :
- **Pour tous réels $a$ et $b$ :**
  $$e^a = e^b \Longleftrightarrow a = b \qquad \text{et} \qquad e^a < e^b \Longleftrightarrow a < b$$
- **Avec une constante $k \in \mathbb{R}$ :**
  - Si $k \le 0$ : $e^{u(x)} = k$ et $e^{u(x)} \le k$ n'ont **aucune solution** ($S = \varnothing$).
  - Si $k > 0$ : $e^{u(x)} = k \Longleftrightarrow u(x) = \ln(k)$ et $e^{u(x)} > k \Longleftrightarrow u(x) > \ln(k)$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Équations et inéquations avec $e^x$
Résoudre dans $\mathbb{R}$ :
1. $e^{2x - 3} = e^{x + 1}$
2. $e^{3x} \le 7$
3. $e^{2x} - 5e^x + 4 = 0$

**Corrigé :**
1. $2x - 3 = x + 1 \Leftrightarrow x = 4$. Donc $S = \{4\}$.
2. $3x \le \ln(7) \Leftrightarrow x \le \dfrac{\ln(7)}{3}$. Donc $S = \left]-\infty ; \dfrac{\ln(7)}{3}\right]$.
3. On pose $X = e^x > 0$ : $X^{2} - 5X + 4 = 0 \Leftrightarrow (X - 1)(X - 4) = 0 \Leftrightarrow X = 1$ ou $X = 4$ (tous deux $> 0$).
   - $e^x = 1 \Leftrightarrow x = 0$ ;
   - $e^x = 4 \Leftrightarrow x = \ln(4)$.
   Donc $S = \{0 ; \ln(4)\}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** L'équation $e^{2x} = 9$ a pour solution dans $\mathbb{R}$ :  
A. $x = \dfrac{\ln 9}{2} = \ln 3$  
B. $x = 4{,}5$  
C. $x = 3$  
D. $\varnothing$  
*Réponse correcte :* A — *Explication :* $2x = \ln(9) = 2\,\ln(3) \Leftrightarrow x = \ln(3)$.

**Question 2 :** L'ensemble des solutions de $e^x > -2$ dans $\mathbb{R}$ est :  
A. $\varnothing$  
B. $]0 ; +\infty[$  
C. $\mathbb{R}$  
D. $]-2 ; +\infty[$  
*Réponse correcte :* C — *Explication :* Pour tout $x \in \mathbb{R}$, $e^x > 0 > -2$.
