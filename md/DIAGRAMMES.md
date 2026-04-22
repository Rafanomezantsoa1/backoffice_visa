# 🎨 Diagrammes et visualisations

## 🔄 Architecture de validation bilingue

```
                          FORMULAIRE UTILISATEUR
                                  │
                    ┌─────────────┼─────────────┐
                    │             │             │
                ┌───▼───┐    ┌────▼────┐  ┌───▼────┐
                │ Type  │    │Catégorie│  │Docs□   │
                │Visa:1 │    │Visa:1|2 │  │        │
                └───────┘    └────┬────┘  └───┬────┘
                                  │            │
                                  ▼            ▼
                    ┌──────────────────────────────┐
                    │   POST /saveDemande          │
                    │   (SaveDemandeController)    │
                    └──────────────────────────────┘
                                  │
                ┌─────────────────┼─────────────────┐
                │                 │                 │
                ▼                 ▼                 ▼
        ┌───────────────┐ ┌────────────┐  ┌──────────────────┐
        │  Validation   │ │  Validation│  │Validation docs   │
        │   champs      │ │    docs    │  │(type + catégorie)│
        │   requis      │ │ obligatoire│  └────────┬─────────┘
        └───────┬───────┘ └────────────┘           │
                │                                  │
                │                    ┌─────────────┘
                │                    │
                │   ┌────────────────┼────────────────┐
                │   │                │                │
                ▼   ▼                ▼                ▼
        ┌─────────────────────────────────────────────────┐
        │ checkDocumentsObligatoires(docs, type, categ)  │
        │                                                │
        │ 1. getDocumentsObligatoiresByTypeAndCategorie()│
        │    ├─ Récupère docs type (contrainte_doc....) │
        │    ├─ Récupère docs catégorie                  │
        │    └─ UNION (combine sans doublons)            │
        │                                                │
        │ 2. Pour chaque doc obligatoire:               │
        │    ├─ Vérifie si fourni par utilisateur       │
        │    └─ Ajoute à "manquants" si absent          │
        │                                                │
        │ 3. Si manquants > 0: ERROR                    │
        │    Sinon: OK                                  │
        └─────────────┬───────────────────────────────┘
                      │
              ┌───────┴────────┐
              │                │
         ▼ (Erreur)       ▼ (OK)
    Retour JSP        Sauvegarde
    Avec erreurs      BD complète
         │              │
         │              ▼
         │         Demande.status = 1
         │         ✅ Création réussie
         │
         ▼
    Affiche JSP
    +
    Liste erreurs
    (Documents manquants)
```

---

## 📊 Tables de données impliquées

```
┌─────────────────────────────────────┐
│       TABLE: demande                │
├─────────────────────────────────────┤
│ id (PK)                             │
│ id_passeport (FK)                   │
│ id_type_visa (FK) ─────────────┐    │
│ id_categorie_visa (FK) ───────┐│    │
└─────────────────────────────────────┘
                                │ │
                   ┌────────────┘ │
                   │              │
        ┌──────────▼──────────┐   │
        │ TABLE: type_visa    │   │
        ├────────────────────┤    │
        │ id = 1             │    │
        │ nom = "Transformab"│    │
        │ id = 2             │    │
        │ nom = "Non-transf" │    │
        └────────────────────┘    │
                                   │
          ┌────────────────────────┤
          │                        │
          ▼                        ▼
┌──────────────────────────────────────────────────────────┐
│  TABLE: contrainte_document_type_visa                    │
├──────────────────────────────────────────────────────────┤
│ id │ id_type_visa │ id_document │ obligatoire           │
├────┼──────────────┼─────────────┼─────────────────────┤
│ 1  │      1       │      1      │ true (Photo)        │
│ 2  │      1       │      2      │ true (Passeport)    │
│ 3  │      1       │      3      │ true (Just. domicil)│
│ 4  │      1       │      4      │ true (Contrat)      │
│ 5  │      1       │      5      │ false (Preuve inv)  │
│ 6  │      2       │      1      │ true                │
│ 7  │      2       │      2      │ true                │
│ 8  │      2       │      3      │ true                │
│ 9  │      2       │      4      │ false               │
│ 10 │      2       │      5      │ true                │
└──────────────────────────────────────────────────────────┘
          ▲
          │
          └────────── Filtrée dans service:
                      "getDocumentsObligatoiresByTypeAndCategorie()"
                      WHERE id_type_visa = ? AND obligatoire = true
                      
┌──────────────────────────────────────────────────────────┐
│  TABLE: categorie_visa                                   │
├──────────────────────────────────────────────────────────┤
│ id │ nom                                                 │
├────┼─────────────────────────────────────────────────────┤
│ 1  │ travailleur                                         │
│ 2  │ investisseur                                        │
└──────────────────────────────────────────────────────────┘
          ▲
          │
          └────────── Liaison vers:
                      
┌──────────────────────────────────────────────────────────┐
│  TABLE: contrainte_document                              │
├──────────────────────────────────────────────────────────┤
│ id │ id_categorie_visa │ id_document │ obligatoire       │
├────┼───────────────────┼─────────────┼──────────────────┤
│ 1  │        1          │      1      │ true (Photo)     │
│ 2  │        1          │      2      │ true (Passeport) │
│ 3  │        1          │      3      │ true (Just.)     │
│ 4  │        1          │      4      │ true (Contrat)   │
│ 5  │        1          │      5      │ false            │
│ 6  │        2          │      1      │ true             │
│ 7  │        2          │      2      │ true             │
│ 8  │        2          │      3      │ true             │
│ 9  │        2          │      4      │ false            │
│ 10 │        2          │      5      │ true ← Important!│
└──────────────────────────────────────────────────────────┘
          ▲
          │
          └────────── Filtrée dans service:
                      "findObligatoiresByCategorie()"
                      WHERE id_categorie_visa = ? AND obligatoire = true
```

---

## 🔀 Union des documents obligatoires

```
Type Transformable (type_visa=1):        Catégorie Travailleur (categorie_visa=1):
┌─────────────────────┐                  ┌──────────────────────┐
│ Photo       (id=1)  │                  │ Photo       (id=1)   │
│ Passeport   (id=2)  │                  │ Passeport   (id=2)   │
│ Justif.     (id=3)  │                  │ Justif.     (id=3)   │
│ Contrat     (id=4)  │                  │ Contrat     (id=4)   │
│ (Investiss. (id=5)) │←─ optionnel      │ (Investiss. (id=5))  │←─ optionnel
└─────────────────────┘                  └──────────────────────┘
         │                                         │
         │         UNION (∪) sans doublons        │
         └────────────────┬────────────────────────┘
                          ▼
                 ┌──────────────────┐
                 │ Photo      (id=1)│
                 │ Passeport  (id=2)│
                 │ Justif.    (id=3)│
                 │ Contrat    (id=4)│
                 └──────────────────┘
                 (4 documents)
                   
                 Différence avec Investisseur:
                 ┌──────────────────────────────┐
                 │ Photo          (id=1)        │
                 │ Passeport      (id=2)        │
                 │ Justif.        (id=3)        │
                 │ Contrat        (id=4) ← TYPE│
                 │ Investiss.     (id=5) ← CAT │
                 └──────────────────────────────┘
                 (5 documents!)
```

---

## 🌐 Appels API

### 1️⃣ Chargement initial (GET /)

```
Request:  GET /
Response: HTML (accueil.jsp)
Model:    {
            documentsType: [...],           // Tous docs Transformable
            documentsCat: [                 // Docs catégorie 1 (défaut)
              {id: 1, nom: "Photo"},
              {id: 2, nom: "Passeport"},
              {id: 3, nom: "Justificatif de domicile"},
              {id: 4, nom: "Contrat de travail"}
            ]
          }
```

### 2️⃣ Changement catégorie (AJAX)

```
Request:  GET /api/documents-categorie/2
Response: [
            {id: 1, nom: "Photo"},
            {id: 2, nom: "Passeport"},
            {id: 3, nom: "Justificatif de domicile"},
            {id: 5, nom: "Preuve d'investissement"}
          ]

JavaScript met à jour le DOM dynamiquement
```

### 3️⃣ Soumission (POST /saveDemande)

```
Request:  POST /saveDemande
Body:     nom=Jean&prenom=Dupont&...&documents=1&documents=2&documents=3&documents=4&documents=5

Validation:
1. validateRequiredFields()
2. checkDocumentsObligatoires(
     documents=[1,2,3,4,5],
     typeVisa=1,
     categorieVisa=2
   )
   ├─ Union docs obligatoires = [1,2,3,4,5]
   ├─ Fournis = [1,2,3,4,5]
   └─ Manquants = [] ✅

Response: Redirect /accueil?success=true
```

---

## 📈 Graphique de flux

```
                    CHARGEMENT
                        │
           Affiche docs catégorie défaut
                        │
                        ▼
              ┌──────────────────┐
              │ Sélection change │
              └────────┬─────────┘
                       │
                       ▼
            fetch('/api/documents...')
                       │
                       ▼
            API retourne JSON docs
                       │
                       ▼
            updateDocuments() met à jour DOM
                       │
                       ▼
              ┌────────────────────┐
              │ Utilisateur remplit│
              │ Sélectionne docs   │
              └────────┬───────────┘
                       │
                       ▼
              ┌────────────────────┐
              │ Clique "Envoyer"   │
              │ POST /saveDemande  │
              └────────┬───────────┘
                       │
         ┌─────────────┼─────────────┐
         │             │             │
    ▼ (Erreur 1)  ▼ (Erreur 2)  ▼ (OK)
 Champs vides   Docs manquants  Sauvegarde
     │              │               │
     │              │         ✅ Succès
     │              │         Status=1
     └──────┬───────┘
            │
            ▼
    Retour JSP accueil
    + Affichage erreurs
```

---

## 🧮 Exemple numérique complet

### État initial
```
Utilisateur accède à /
→ Catégorie par défaut = 1 (Travailleur)
→ Affiche 4 documents:
  ☐ Photo (id=1)
  ☐ Passeport (id=2)
  ☐ Justificatif domicile (id=3)
  ☐ Contrat de travail (id=4)
```

### Changement catégorie
```
Utilisateur sélectionne "Investisseur" (id=2)
→ onchange déclenché
→ fetch /api/documents-categorie/2
→ Service: getDocumentsByCategorieVisa(2)
→ Repository: findByCategorie(2)
→ Retourne: [1,2,3,5]
→ Affichage change à:
  ☐ Photo (id=1)
  ☐ Passeport (id=2)
  ☐ Justificatif domicile (id=3)
  ☐ Preuve d'investissement (id=5)  ← Changé!
```

### Soumission CORRECTE (Investisseur)
```
Utilisateur coche tout et envoie:
  ✓ Photo (id=1)
  ✓ Passeport (id=2)
  ✓ Justificatif domicile (id=3)
  ✓ Preuve d'investissement (id=5)

Service validation:
1. Champs OK ✓
2. Documents:
   - Requis = union(type=1 + categ=2)
            = [1, 2, 3, 4, 5]  ← Type + Categ!
   - Fournis = [1, 2, 3, 5]
   - Manquants = [4] ❌

Erreur: "Documents obligatoires manquants: Contrat de travail"
(car le type Transformable en TOUS les cas exige le contrat)
```

### Soumission COMPLÈTE (Investisseur)
```
Utilisateur coche tout:
  ✓ Photo (id=1)
  ✓ Passeport (id=2)
  ✓ Justificatif domicile (id=3)
  ✓ Contrat de travail (id=4)    ← Type!
  ✓ Preuve d'investissement (id=5)← Categ!

Service validation:
1. Champs OK ✓
2. Documents:
   - Requis = union(type=1 + categ=2)
            = [1, 2, 3, 4, 5]
   - Fournis = [1, 2, 3, 4, 5]
   - Manquants = [] ✓

Sauvegarde complète ✅
Demande créée avec status=1
```

