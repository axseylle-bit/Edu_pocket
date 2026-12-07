# Dictionnaire Technique de l'Informatique, Réseaux & Algorithmique
**Référence Terminologique et Conceptuelle pour les Sciences du Numérique**  
*Filières Cibles : Séries Scientifiques & Techniques, BTS SIO/Informatique, Écoles du Numérique*

---

## Architecture des Systèmes et Algorithmique
- **Algorithme** : Suite ordonnée, finie et non ambiguë d'instructions permettant de résoudre un problème donné à partir de données d'entrée.
- **Complexité Algorithmique** :
  - *Complexité temporelle* $\mathcal{O}(n)$ : Mesure du nombre d'opérations élémentaires en fonction de la taille $n$ des données.
  - *Complexité spatiale* $\mathcal{O}(1), \mathcal{O}(n)$ : Quantité de mémoire requise par l'exécution de l'algorithme.
- **Structures de Données** :
  - *Tableaux et Listes chaînées* : Accès direct par index $\mathcal{O}(1)$ ou séquentiel $\mathcal{O}(n)$.
  - *Piles (LIFO)* et *Files (FIFO)*.
  - *Arbres binaires de recherche (ABR)* et *Tables de hachage* (recherche en temps moyen $\mathcal{O}(1)$).

---

## Réseaux Informatiques : Modèle OSI vs Modèle TCP/IP
| Couche OSI | Rôle & Fonction | Protocoles associés | Unité de Donnée (PDU) |
|---|---|---|---|
| **7. Application** | Interface utilisateur et services réseau | HTTP, HTTPS, DNS, SMTP, SSH, FTP | Données brutes |
| **6. Présentation** | Chiffrement, compression, encodage (ASCII, UTF-8) | TLS/SSL, JPEG, JSON | Données |
| **5. Session** | Établissement et synchronisation des sessions | NetBIOS, RPC | Données |
| **4. Transport** | Connexion de bout en bout, contrôle de flux et d'erreur | TCP (fiable avec ACK), UDP (rapide temps réel) | Segment (TCP) / Datagramme (UDP) |
| **3. Réseau** | Adressage logique et routage mondial | IPv4, IPv6, ICMP, OSPF, BGP | Paquet IP |
| **2. Liaison de données** | Adressage physique MAC et contrôle d'accès au médium | Ethernet (802.3), Wi-Fi (802.11), ARP | Trame (Frame) |
| **1. Physique** | Transmission binaire des signaux électriques, optiques | RJ45, Fibre monomode/multimode, Ondes radio | Bits |

---

## Bases de Données Relationnelles et Langage SQL
- **Modèle Relationnel** : Données organisées sous forme de tables (relations) composées d'attributs (colonnes) et de tuples (lignes).
- **Clé primaire (PK)** : Identifiant unique et non nul d'un enregistrement dans une table.
- **Clé étrangère (FK)** : Attribut faisant référence à la clé primaire d'une autre table, assurant l'**intégrité référentielle**.
- **Requêtes fondamentales (CRUD)** :
```sql
-- Sélection avec jointure et filtre
SELECT eleve.nom, eleve.prenom, classe.libelle
FROM eleves AS eleve
INNER JOIN classes AS classe ON eleve.classe_id = classe.id
WHERE classe.filiere = 'Terminale D'
ORDER BY eleve.nom ASC;
```
