# SÉQUENCE 19 : ANGLES ORIENTÉS (PARTIE B : MESURE PRINCIPALE)

**Discipline :** Mathématiques  
**Classe :** Seconde Scientifique (2nde S & STI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 5 du 2ème Trimestre  
**Quota horaire :** 6 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de 2nde S doit être capable de :
1. **Définir la mesure principale** d'un angle orienté dans l'intervalle $]-\pi ; \pi]$.
2. **Déterminer la mesure principale** associée à toute mesure $\theta = \dfrac{a\pi}{b}$.
3. **Appliquer la relation de Chasles** pour les angles orientés : $(\widehat{\vec{u} ; \vec{v}}) + (\widehat{\vec{v} ; \vec{w}}) = (\widehat{\vec{u} ; \vec{w}}) \pmod{2\pi}$.

---

## I. Activité préparatoire
Un point parcourt un angle total de $\dfrac{19\pi}{4}$ radians sur le cercle trigonométrique à partir de $I$.
1. Combien de tours complets ($2\pi$) peut-on retirer de $\dfrac{19\pi}{4}$ pour se rapprocher de $0$ ?
2. Trouver l'unique réel $\alpha \in ]-\pi ; \pi]$ tel que $\dfrac{19\pi}{4} = \alpha + 2k\pi$ ($k \in \mathbb{Z}$).

---

## II. Cours structuré et Savoirs fondamentaux

### A. Mesure principale d'un angle orienté
- Parmi toutes les mesures d'un angle orienté $(\widehat{\vec{u} ; \vec{v}})$ (toutes égales modulo $2\pi$), il en existe **une et une seule** appartenant à l'intervalle **$]-\pi ; \pi]$**. On l'appelle la **mesure principale** de l'angle orienté.
- **Méthode de calcul :** Pour trouver la mesure principale $\alpha \in ]-\pi ; \pi]$ d'une mesure $\theta$ :
  On cherche l'entier relatif $k \in \mathbb{Z}$ tel que $-\pi < \theta - 2k\pi \le \pi$, soit :
  $$-\dfrac{1}{2} + \dfrac{\theta}{2\pi} \le k < \dfrac{1}{2} + \dfrac{\theta}{2\pi}$$

### B. Relation de Chasles et propriétés des angles orientés
Pour tous vecteurs non nuls $\vec{u}, \vec{v}, \vec{w}$ :
1. **Relation de Chasles :** $(\widehat{\vec{u} ; \vec{w}}) = (\widehat{\vec{u} ; \vec{v}}) + (\widehat{\vec{v} ; \vec{w}}) \pmod{2\pi}$.
2. **Angles remarquables :**
   - $(\widehat{\vec{u} ; \vec{u}}) = 0 \pmod{2\pi}$ (vecteurs colinéaires de **même sens**).
   - $(\widehat{\vec{u} ; -\vec{u}}) = \pi \pmod{2\pi}$ (vecteurs colinéaires de **sens contraires**).
   - $(\widehat{\vec{v} ; \vec{u}}) = -(\widehat{\vec{u} ; \vec{v}}) \pmod{2\pi}$.

---

## III. Exercices d'application & Problèmes de synthèse

### Exercice 1 : Calcul de mesure principale
Déterminer la mesure principale de chacun des angles suivants :
1. $\theta_1 = \dfrac{17\pi}{3}$
2. $\theta_2 = -\dfrac{23\pi}{4}$
3. $\theta_3 = \dfrac{2027\pi}{6}$

### Exercice 2 : Relation de Chasles
On donne $(\widehat{\vec{u} ; \vec{v}}) = \dfrac{2\pi}{3} \pmod{2\pi}$ et $(\widehat{\vec{v} ; \vec{w}}) = \dfrac{5\pi}{6} \pmod{2\pi}$.
Déterminer la mesure principale de $(\widehat{\vec{u} ; \vec{w}})$ et de $(\widehat{\vec{w} ; \vec{u}})$.

---

## Corrigés détaillés

### Exercice 1
1. $\dfrac{17\pi}{3} = \dfrac{18\pi - \pi}{3} = 6\pi - \dfrac{\pi}{3} = -\dfrac{\pi}{3} + 3 \times 2\pi$. Comme $-\dfrac{\pi}{3} \in ]-\pi ; \pi]$, la mesure principale est $-\dfrac{\pi}{3}$.
2. $-\dfrac{23\pi}{4} = \dfrac{-24\pi + \pi}{4} = -6\pi + \dfrac{\pi}{4} = \dfrac{\pi}{4} - 3 \times 2\pi$. Mesure principale : $\dfrac{\pi}{4}$.
3. $2027 = 12 \times 168 + 11$, donc $\dfrac{2027\pi}{6} = 168 \times 2\pi + \dfrac{11\pi}{6} = 169 \times 2\pi - \dfrac{\pi}{6}$. Mesure principale : $-\dfrac{\pi}{6}$.

### Exercice 2
$(\widehat{\vec{u} ; \vec{w}}) = \dfrac{2\pi}{3} + \dfrac{5\pi}{6} = \dfrac{9\pi}{6} = \dfrac{3\pi}{2} \equiv -\dfrac{\pi}{2} \pmod{2\pi}$. Mesure principale : $-\dfrac{\pi}{2}$.  
$(\widehat{\vec{w} ; \vec{u}}) = -(\widehat{\vec{u} ; \vec{w}}) \equiv \dfrac{\pi}{2} \pmod{2\pi}$. Mesure principale : $\dfrac{\pi}{2}$.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** La mesure principale d'un angle orienté appartient toujours à :  
A. $[0 ; 2\pi[$  
B. $]-\pi ; \pi]$  
C. $[-\pi ; \pi]$  
D. $[0 ; \pi]$  
*Réponse correcte :* B — $-\pi$ est exclu, $\pi$ est inclus.

**Question 2 :** Quelle est la mesure principale de $\dfrac{7\pi}{3}$ ?  
A. $\dfrac{7\pi}{3}$  
B. $\dfrac{\pi}{3}$  
C. $-\dfrac{\pi}{3}$  
D. $\dfrac{4\pi}{3}$  
*Réponse correcte :* B — $\dfrac{7\pi}{3} = 2\pi + \dfrac{\pi}{3}$.

**Question 3 :** Quelle est la mesure principale de $-\dfrac{5\pi}{4}$ ?  
A. $-\dfrac{5\pi}{4}$  
B. $\dfrac{3\pi}{4}$  
C. $-\dfrac{\pi}{4}$  
D. $\dfrac{\pi}{4}$  
*Réponse correcte :* B — $-\dfrac{5\pi}{4} + 2\pi = \dfrac{3\pi}{4} \in ]-\pi ; \pi]$.

**Question 4 :** Si $(\widehat{\vec{u} ; \vec{v}}) = \pi \pmod{2\pi}$, alors $\vec{u}$ et $\vec{v}$ sont :  
A. Orthogonaux  
B. Colinéaires de même sens  
C. Colinéaires de sens contraires  
D. Égaux  
*Réponse correcte :* C — Un demi-tour correspond à des vecteurs de sens opposés.

**Question 5 :** Quelle est la mesure principale de $-3\pi$ ?  
A. $-3\pi$  
B. $-\pi$  
C. $\pi$  
D. $0$  
*Réponse correcte :* C — $-3\pi + 4\pi = \pi \in ]-\pi ; \pi]$ (et $-\pi$ est exclu).

**Question 6 :** Par la relation de Chasles, $(\widehat{\vec{a} ; \vec{b}}) + (\widehat{\vec{b} ; \vec{a}})$ vaut :  
A. $\pi \pmod{2\pi}$  
B. $0 \pmod{2\pi}$  
C. $\dfrac{\pi}{2} \pmod{2\pi}$  
D. $2\pi$ uniquement  
*Réponse correcte :* B — $(\widehat{\vec{a} ; \vec{a}}) = 0 \pmod{2\pi}$.

**Question 7 :** Quelle est la mesure principale de $\dfrac{15\pi}{2}$ ?  
A. $\dfrac{\pi}{2}$  
B. $-\dfrac{\pi}{2}$  
C. $\pi$  
D. $0$  
*Réponse correcte :* B — $\dfrac{15\pi}{2} = 8\pi - \dfrac{\pi}{2}$.

**Question 8 :** Deux vecteurs non nuls $\vec{u}$ et $\vec{v}$ sont orthogonaux si et seulement si leur mesure principale est :  
A. $0$ ou $\pi$  
B. $\dfrac{\pi}{2}$ ou $-\dfrac{\pi}{2}$  
C. $\dfrac{\pi}{4}$  
D. $\pi$  
*Réponse correcte :* B — Un quart de tour dans le sens direct ou indirect.
