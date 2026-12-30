# SÉQUENCE 37 : SIMILITUDES PLANES DIRECTES (PARTIE A : DÉFINITION, FORME RÉDUITE, PROPRIÉTÉS)

**Discipline :** Mathématiques  
**Classe :** Terminale C & SI (Tle C & SI) – Lycée  
**Trimestre :** 2ème Trimestre  
**Semaine de l'année :** Semaine 10 du 2ème Trimestre  
**Quota horaire :** 10 heures hebdomadaires  
**Programme officiel :** IPN Gabon 2026–2027  

---

## Objectifs du chapitre
À l'issue de cette séquence, l'élève de Terminale C & SI doit être capable de :
1. **Définir géométriquement une similitude plane directe** de rapport $k > 0$ (conservation des angles orientés et multiplication des distances par $k$).
2. **Établir sa forme réduite** $s = h(\Omega, k) \circ r(\Omega, \theta) = r(\Omega, \theta) \circ h(\Omega, k)$ et utiliser ses propriétés de conservation.

---

## I. Activité préparatoire
Soit $s$ une similitude directe de centre $\Omega$, de rapport $k = 2$ et d'angle $\theta = \dfrac{\pi}{3}$.
1. Soit $A \neq \Omega$ et $A' = s(A)$. Quelle est la nature du triangle $\Omega A A'$ ?
2. Vérifier que $s = h(\Omega, 2) \circ r\left(\Omega, \dfrac{\pi}{3}\right)$.

---

## II. Cours structuré et Savoirs fondamentaux

- **Définition :** Une **similitude plane directe** de rapport $k > 0$ est une bijection du plan qui multiplie les distances par $k$ ($A'B' = k\,AB$) et **conserve les angles orientés** ($(\overrightarrow{A'B'}, \overrightarrow{C'D'}) \equiv (\overrightarrow{AB}, \overrightarrow{CD})\;[2\pi]$).
- **Forme réduite :** Toute similitude directe qui n'est pas une translation ($k \neq 1$ ou $\theta \not\equiv 0\;[2\pi]$) admet un unique **point invariant $\Omega$** (centre), et s'écrit de manière unique :
  $$s = h(\Omega, k) \circ r(\Omega, \theta) = r(\Omega, \theta) \circ h(\Omega, k)$$
- **Conservation et multiplication :** $s$ conserve l'alignement, les barycentres, le parallélisme, l'orthogonalité et les angles orientés ; elle multiplie les longueurs par $k$ et les aires par $k^{2}$.

---

## III. Exercices d'application & Corrigés

### Exercice 1 : Construction et triangle $\Omega A A'$
Soit $s$ la similitude directe de centre $\Omega$, de rapport $k = \sqrt{2}$ et d'angle $\dfrac{\pi}{4}$.
Pour tout point $M \neq \Omega$ et $M' = s(M)$, montrer que le triangle $\Omega M M'$ est rectangle isocèle en $M$.

**Corrigé :**
On a $\Omega M' = \sqrt{2}\,\Omega M$ et $(\overrightarrow{\Omega M}, \overrightarrow{\Omega M'}) = \dfrac{\pi}{4}\;[2\pi]$.
D'après le théorème d'Al-Kashi dans $\Omega M M'$ :
$$MM'^{2} = \Omega M^{2} + \Omega M'^{2} - 2\,\Omega M\,\Omega M'\cos\dfrac{\pi}{4} = \Omega M^{2} + 2\Omega M^{2} - 2\sqrt{2}\,\Omega M^{2} \cdot \dfrac{\sqrt{2}}{2} = \Omega M^{2}$$
Donc $MM' = \Omega M$ et $\Omega M'^{2} = \Omega M^{2} + MM'^{2}$ : le triangle $\Omega M M'$ est **rectangle isocèle en $M$**.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Toute similitude directe de rapport $k = 1$ est :  
A. Une homothétie  
B. Un déplacement (translation ou rotation)  
C. Une réflexion  
D. Une symétrie glissée  
*Réponse correcte :* B — *Explication :* $k = 1$ conserve les distances et les angles orientés : c'est un déplacement.

**Question 2 :** Dans la forme réduite $s = h(\Omega, k) \circ r(\Omega, \theta)$, les deux transformations :  
A. Ne commutent jamais  
B. Commutent car elles ont le même centre $\Omega$  
C. Donnent toujours une homothétie  
D. Sont des réflexions  
*Réponse correcte :* B — *Explication :* $h(\Omega, k) \circ r(\Omega, \theta) = r(\Omega, \theta) \circ h(\Omega, k)$.
