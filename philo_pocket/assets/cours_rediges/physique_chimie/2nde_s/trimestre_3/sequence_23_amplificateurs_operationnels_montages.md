# SÉQUENCE 23 : AMPLIFICATEURS OPÉRATIONNELS — MONTAGES ÉLECTRONIQUES SIMPLES

**Discipline :** Physique-Chimie  
**Classe :** Seconde S-STI (2nde S-STI) – Lycée (Pédagogie Par Objectifs - PPO)  
**Trimestre :** 3ème Trimestre (Semaine 30)  
**Programme officiel :** IPN Gabon 2026–2027  

---

## I. Objectifs d'apprentissage (PPO)
À l'issue de cette séquence, l'élève doit être capable de :
1. **Identifier les bornes d'un amplificateur opérationnel (AO)** : entrée non inverseuse ($E^+$), entrée inverseuse ($E^-$), sortie ($S$) et alimentation symétrique ($\pm V_{\text{cc}}$).
2. **Distinguer le régime linéaire** (contre-réaction négative, $\varepsilon = V_+ - V_- = 0$) du **régime saturé** ($V_S = \pm V_{\text{sat}}$).
3. **Calculer le gain en tension** $A_v = \dfrac{V_S}{V_e}$ des montages simples : suiveur, amplificateur non inverseur et amplificateur inverseur.

---

## II. Cours structuré et Savoirs fondamentaux

### 1. L'amplificateur opérationnel idéal
Un AO idéal possède :
- Des courants d'entrée nuls : **$i_+ = 0$** et **$i_- = 0$**.
- Une tension différentielle d'entrée $\varepsilon = V_+ - V_-$.
- **En régime linéaire** (boucle de rétroaction sur l'entrée inverseuse $E^-$) : **$\varepsilon = 0 \iff V_+ = V_-$** tant que $|V_S| < V_{\text{sat}}$.
- **En régime saturé** (boucle ouverte ou rétroaction positive) : $V_S = +V_{\text{sat}}$ si $\varepsilon > 0$, et $V_S = -V_{\text{sat}}$ si $\varepsilon < 0$.

### 2. Trois montages fondamentaux en régime linéaire
1. **Montage suiveur :** la sortie $S$ est reliée directement à $E^-$, et $V_e$ est appliquée sur $E^+$ :
   $$V_S = V_- = V_+ = V_e \qquad (A_v = 1)$$
2. **Amplificateur non inverseur :** $V_e$ sur $E^+$, pont diviseur $(R_1, R_2)$ entre $S$, $E^-$ et la masse :
   $$V_S = \left(1 + \dfrac{R_2}{R_1}\right) V_e \qquad \left(A_v = 1 + \dfrac{R_2}{R_1} > 1\right)$$
3. **Amplificateur inverseur :** $E^+$ à la masse ($V_+ = 0$), $V_e$ arrive via $R_1$ sur $E^-$ et $R_2$ relie $E^-$ à $S$ :
   $$V_S = -\dfrac{R_2}{R_1} V_e \qquad \left(A_v = -\dfrac{R_2}{R_1} < 0\right)$$

---

## III. Exercice d'application & Corrigé

**Exercice :** On réalise un amplificateur inverseur avec un AO idéal ($V_{\text{sat}} = 15\text{ V}$), $R_1 = 2{,}0\text{ k}\Omega$ et $R_2 = 10\text{ k}\Omega$. On applique $V_e = +1{,}5\text{ V}$.  
1. Calculer le gain en tension $A_v$ du montage.  
2. En déduire la tension de sortie $V_S$ et vérifier que l'AO fonctionne bien en régime linéaire.

**Corrigé :**  
1. $A_v = -\dfrac{R_2}{R_1} = -\dfrac{10}{2{,}0} = -5$.  
2. $V_S = A_v \cdot V_e = -5 \times 1{,}5 = -7{,}5\text{ V}$. Comme $|-7{,}5\text{ V}| < 15\text{ V}$, l'AO n'est pas saturé et reste bien en régime linéaire.

---

## IV. Auto-évaluation (Mini-Quiz QCM)

**Question 1 :** Pour un amplificateur opérationnel idéal en régime linéaire :  
A. $V_+ \neq V_-$ et $i_+ \neq 0$  
B. $V_+ = V_-$ et $i_+ = i_- = 0$  
C. $V_S = +V_{\text{sat}}$ toujours  
D. $V_S = 0$ toujours  
*Réponse correcte :* B — Règles d'or de l'AO idéal en régime linéaire.

**Question 2 :** Un montage suiveur donne toujours :  
A. $V_S = -V_e$  
B. $V_S = 2V_e$  
C. $V_S = V_e$  
D. $V_S = 0$  
*Réponse correcte :* C — Le suiveur recopie la tension d'entrée ($A_v = 1$).
