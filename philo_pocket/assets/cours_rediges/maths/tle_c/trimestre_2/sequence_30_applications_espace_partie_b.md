# SÉQUENCE 30 : APPLICATIONS DE L'ESPACE (PARTIE B : PROJECTION, TRANSLATION, HOMOTHÉTIE)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 6 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Définir et caractériser la projection orthogonale** sur un plan ou sur une droite de l'espace.
2. **Maîtriser les définitions, propriétés et expressions analytiques** de la **translation** ($t_{\vec{u}}$) et de l'**homothétie** ($h(\Omega, k)$) dans l'espace.

---

## I. Activité préparatoire
Dans l'espace, on donne $A(1 ; -1 ; 2)$ et $\vec{u}(2 ; 3 ; -1)$, et $\Omega(0 ; 1 ; 1)$.
1. Donner l'expression analytique de la translation $t_{\vec{u}}$.
2. Donner l'expression analytique de l'homothétie $h(\Omega, -2)$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Projection orthogonale sur un plan $\Pi$ :** $H = p_\Pi(M)$ est l'unique point de $\Pi$ tel que $\overrightarrow{HM} \perp \Pi$. Elle conserve les barycentres (application affine), mais n'est ni bijective ni une isométrie (elle contracte les longueurs : $H_1 H_2 \le M_1 M_2$).
- **Translation $t_{\vec{u}}$ :** $\overrightarrow{MM'} = \vec{u}$ ; analytiquement : $x' = x + a,\; y' = y + b,\; z' = z + c$. C'est une isométrie sans point invariant (si $\vec{u} \neq \vec{0}$).
- **Homothétie $h(\Omega, k)$ ($k \in \mathbb{R}^{*} \setminus \{1\}$) :** $\overrightarrow{\Omega M'} = k\,\overrightarrow{\Omega M}$ ; analytiquement : $x' - x_\Omega = k(x - x_\Omega)$ (idem pour $y', z'$). Elle multiplie les longueurs par $|k|$, les aires par $k^{2}$ et les volumes par $|k|^{3}$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Composée d'une translation et d'une homothétie dans l'espace
Soient $h = h(O, 3)$ et $t = t_{\vec{u}}$ avec $\vec{u}(2 ; -4 ; 6)$. Déterminer la nature et les éléments caractéristiques de $f = t \circ h$.

**Corrigé :**
Pour $M(x ; y ; z)$, $h(M) = M_1(3x ; 3y ; 3z)$, puis $M' = t(M_1)$ a pour coordonnées :
$$x' = 3x + 2, \qquad y' = 3y - 4, \qquad z' = 3z + 6$$
Cherchons un point invariant $\Omega(\omega_x ; \omega_y ; \omega_z)$ :
- $\omega_x = 3\omega_x + 2 \Rightarrow \omega_x = -1$ ;
- $\omega_y = 3\omega_y - 4 \Rightarrow \omega_y = 2$ ;
- $\omega_z = 3\omega_z + 6 \Rightarrow \omega_z = -3$.
Ainsi $x' - (-1) = 3(x + 1)$, $y' - 2 = 3(y - 2)$, $z' + 3 = 3(z + 3)$ : $f$ est l'**homothétie de centre $\Omega(-1 ; 2 ; -3)$ et de rapport $3$**.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Une homothétie de l'espace de rapport $k = -2$ multiplie les volumes par :  
A. $-2$  
B. $4$  
C. $8$  
D. $-8$  
*Réponse correcte :* C — *Explication :* Les volumes sont multipliés par $|k|^{3} = |-2|^{3} = 8$.

**Question 2 :** L'image d'un plan $\Pi$ par une homothétie de centre $\Omega \notin \Pi$ et de rapport $k \neq 1$ est :  
A. Le plan $\Pi$ lui-même  
B. Un plan strictement parallèle à $\Pi$  
C. Une droite  
D. Un plan perpendiculaire à $\Pi$  
*Réponse correcte :* B — *Explication :* Une homothétie conserve le parallélisme, et comme $\Omega \notin \Pi$, $\Pi' \neq \Pi$.
