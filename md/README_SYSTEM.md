# 📖 README - Système de validation bilingue des documents (TYPE + CATÉGORIE)

## 🎯 Résumé exécutif

Ce projet implémente un **système intelligent de validation des documents obligatoires** pour les demandes de visa Transformable. 

**Particulièrement:** La validation combine **deux sources d'obligations**:
1. **Type de visa** (Transformable nécessite certains docs)
2. **Catégorie de visa** (Travailleur vs Investisseur ont leurs propres exigences)

Un document n'est **accepté QUE si TOUS les docs obligatoires (type + catégorie)** sont fournis.

---

## 📁 Documentation

| Fichier | Contenu |
|---------|---------|
| **RESUME_COMPLET.md** | Vue complète avec exemples concrets |
| **MODIFICATIONS.md** | Détails techniques par fichier modifié |
| **DIAGRAMMES.md** | Schémas ASCII et visualisations |
| **GUIDE_UTILISATION.md** | Manuel utilisateur et dépannage |
| **README.md** | Ce fichier |

👉 **Commencez par:** `RESUME_COMPLET.md` pour comprendre le système

---

## 🔧 Architecture haute niveau

```
┌─────────────────────┐
│  Formulaire JSP     │
│  (accueil.jsp)      │
└──────────┬──────────┘
           │
   ┌───────┴──────────┐
   │ Type = 1         │ Catégorie = 1|2
   │ (Transformable)  │ (Trav|Invest)
   │                  │
   └───────┬──────────┘
           ▼
┌─────────────────────────────────────────┐
│  SaveDemandeController                   │
│  POST /saveDemande                       │
└──────────────┬──────────────────────────┘
               │
               ▼
┌──────────────────────────────────────────────────┐
│  TraitementVisaTransfomableService               │
│                                                  │
│  1. validateRequiredFields()  → Champs obligatoires
│  2. checkDocumentsObligatoires(docs, type, categ)
│     │                                            │
│     ├─ getDocumentsObligatoiresByTypeAndCategorie()
│     │   ├─ Docs type (contrainte_document_type_visa)
│     │   ├─ Docs catégorie (contrainte_document)
│     │   └─ UNION → liste complète à valider     │
│     │                                            │
│     └─ Vérifie TOUS fournis → OK ou ERREUR      │
└──────────────┬───────────────────────────────────┘
               │
        ┌──────┴──────┐
        │             │
    ✅ OK         ❌ ERREUR
        │             │
        ▼             ▼
    Sauvegarde    Affiche
    Status=1      Erreurs JSP
```

---

## ✨ Points clés

### 1. Validation combinée (Type + Catégorie)

```javascript
// Exemple: Visa Transformable + Catégorie Investisseur

Docs obligatoires TYPE (Transformable):
  - Photo ✓
  - Passeport ✓
  - Justificatif ✓
  - Contrat ✓

Docs obligatoires CATÉGORIE (Investisseur):
  - Photo ✓
  - Passeport ✓
  - Justificatif ✓
  - Preuve investissement ✓

RÉSULTAT: Union = [Photo, Passeport, Justif., Contrat, Preuve inv.]
→ TOUS les 5 doivent être fournis!
```

### 2. Affichage dynamique

```javascript
// JavaScript met à jour les documents affichés
// quand la catégorie change (sans rechargement page)

GET /api/documents-categorie/1  → [Photo, Passeport, Justif., Contrat]
GET /api/documents-categorie/2  → [Photo, Passeport, Justif., Preuve inv.]
```

### 3. Messages d'erreur précis

```
❌ Erreur: "Documents obligatoires manquants: 
   Contrat de travail, Preuve d'investissement"
```

---

## 🚀 Démarrage rapide

### 1. Vérifier les fichiers modifiés

```bash
# Repository
src/main/java/com/visa/visa/repository/ContrainteDocumentRepository.java

# Service
src/main/java/com/visa/visa/service/TraitementVisaTransfomableService.java

# Controllers
src/main/java/com/visa/visa/controller/PageAccueilController.java
src/main/java/com/visa/visa/controller/SaveDemandeController.java

# Entity
src/main/java/com/visa/visa/entities/DateVisa.java

# Vue
src/main/webapp/WEB-INF/views/accueil.jsp
```

### 2. Compiler
```bash
mvn clean compile
```

### 3. Lancer
```bash
mvn spring-boot:run
```

### 4. Tester
```
http://localhost:8088/
```

---

## 📚 Fonctions principales créées

### Repository: `ContrainteDocumentRepository`

```java
// Récupère TOUS les docs d'une catégorie
List<ContrainteDocument> findByCategorie(int categorieVisaId);

// Récupère UNIQUEMENT les docs obligatoires d'une catégorie
List<ContrainteDocument> findObligatoiresByCategorie(int categorieVisaId);
```

### Service: `TraitementVisaTransfomableService`

```java
// Récupère docs à afficher selon catégorie
public List<Document> getDocumentsByCategorieVisa(int categorieVisaId)

// Combine docs obligatoires type + catégorie
public List<Document> getDocumentsObligatoiresByTypeAndCategorie(
    int typeVisaId, int categorieVisaId)

// Valide que tous les docs obligatoires sont fournis
private DocumentValidationResult checkDocumentsObligatoires(
    List<Integer> documentsProvidedIds, int typeVisaId, int categorieVisaId)
```

### Controller: `PageAccueilController`

```java
// Charge formulaire avec docs de catégorie défaut
@GetMapping("/")
public String showForm(Model model)

// API AJAX pour récupérer docs par catégorie
@GetMapping("/api/documents-categorie/{categorieId}")
@ResponseBody
public List<?> getDocumentsByCategorie(@PathVariable int categorieId)
```

---

## 🧪 Scénarios de test

### ✅ Succès: Travailleur complet
```
Catégorie: Travailleur (1)
Docs requis: Photo, Passeport, Justif., Contrat
Docs fournis: Photo, Passeport, Justif., Contrat
Résultat: ✅ "Demande créée avec succès"
```

### ❌ Erreur: Investisseur incomplet
```
Catégorie: Investisseur (2)
Docs requis: Photo, Passeport, Justif., Contrat (type), Preuve inv. (categ)
Docs fournis: Photo, Passeport, Justif.
Résultat: ❌ "Documents obligatoires manquants: Contrat de travail, Preuve d'investissement"
```

### ❌ Erreur: Champs obligatoires
```
Données: nom = vide
Résultat: ❌ "Le nom est obligatoire"
```

---

## 📊 Diagramme entités

```
        demande (1)
         ├─ id
         ├─ id_passeport
         ├─ id_type_visa ────┐
         └─ id_categorie_visa ┼───┐
                                  │
        ┌─────────────────────┐   │
        │ contrainte_document │   │
        │ (catégorie)         │   │
        ├─────────────────────┤   │
        │ id_categorie_visa ◄─┘   │
        │ id_document             │
        │ obligatoire             │
        └─────────────────────┘   │
                                  │
        ┌──────────────────────────────────────┐
        │ contrainte_document_type_visa         │
        │ (type)                               │
        ├──────────────────────────────────────┤
        │ id_type_visa ◄─────────────────────┘
        │ id_document
        │ obligatoire
        └──────────────────────────────────────┘
```

---

## 🔄 Flux complet

```
1. Utilisateur accède /
   → Chargé: Docs catégorie 1 (Travailleur)

2. Change catégorie en 2 (Investisseur)
   → JavaScript appelle /api/documents-categorie/2
   → Docs mis à jour dynamiquement

3. Remplit formulaire + sélectionne docs
   → POST /saveDemande

4. Service valide:
   a) Champs requis (nom, email, etc.)
   b) Documents obligatoires:
      - Type Transformable (1): Photo, Passeport, Justif., Contrat
      - Catégorie Investisseur (2): Photo, Passeport, Justif., Preuve inv.
      - UNION: Tous les 5 doivent être fournis

5. Si OK:
   → Sauvegarde demande
   → Status = 1 (Dossier créé)
   → Succès

6. Si Erreur:
   → Affiche JSP avec liste erreurs
   → Utilisateur peut corriger
```

---

## 📋 Vérification technique

### Base de données
```sql
-- Vérifier données type
SELECT * FROM contrainte_document_type_visa 
WHERE id_type_visa = 1;

-- Vérifier données catégories
SELECT * FROM contrainte_document 
WHERE id_categorie_visa IN (1, 2);

-- Vérifier colonne date_visa
\d date_visa
-- Doit avoir: id_demande (pas id_visa)
```

### Logs
```
[INFO] Docs obligatoires type: [1, 2, 3, 4]
[INFO] Docs obligatoires categ: [1, 2, 3, 5]
[INFO] Union: [1, 2, 3, 4, 5]
[INFO] Fournis: [1, 2, 3]
[INFO] Manquants: [4, 5]
[ERROR] Documents obligatoires manquants: Contrat de travail, Preuve d'investissement
```

---

## 🐛 Problèmes courants

| Problème | Cause | Solution |
|----------|-------|----------|
| Documents ne changent pas | AJAX échoue | Vérifier console F12, vérifier API endpoint |
| "could not execute statement" | Colonne id_visa | Vérifier DateVisa entity + migration BD |
| Docs manquants non détectés | Union incorrecte | Vérifier données BD contrainte_document* |
| Validation trop stricte | Service logique | Vérifier getDocumentsObligatoiresByTypeAndCategorie() |

---

## 📚 Documentation supplémentaire

Lire dans cet ordre:

1. **RESUME_COMPLET.md** ← COMMENCER ICI
   - Vue globale avec exemples
   - Explications fonction par fonction

2. **DIAGRAMMES.md**
   - Schémas visuels
   - Flux de données
   - Exemples numérotés

3. **MODIFICATIONS.md**
   - Code détaillé par classe
   - Avant/après pour chaque changement

4. **GUIDE_UTILISATION.md**
   - Manuel utilisateur
   - Cas d'usage
   - Dépannage pratique

---

## ✅ Checklist de mise en production

- [ ] Tous les fichiers modifiés en place
- [ ] Compilation sans erreurs
- [ ] Tests unitaires passent
- [ ] BD PostgreSQL configurée
- [ ] Documents test fournis au formulaire
- [ ] Messages d'erreur s'affichent correctement
- [ ] Données sauvegardées en BD
- [ ] Status=1 créé pour dossiers valides

---

## 🎯 Résultat attendu

```
✅ Application valide les documents basé sur TYPE + CATÉGORIE
✅ Affichage dynamique des documents selon catégorie
✅ Messages d'erreur précis sur docs manquants
✅ Sauvegarde complète si tous OK
✅ Status = 1 (Dossier créé) pour demandes valides
```

---

## 📞 Questions ?

Consulter les fichiers documentation ou les logs de l'application.

**Bonne chance! 🚀**

