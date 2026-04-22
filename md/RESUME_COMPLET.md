# 📚 RÉSUMÉ COMPLET - Système de validation bilingue des documents

## 🎯 Vue d'ensemble

Le système valide maintenant que **TOUS les documents obligatoires** sont fournis avant de créer une demande de visa. Cette validation combine deux sources:

1. **Documents obligatoires du TYPE de visa** (table `contrainte_document_type_visa`)
2. **Documents obligatoires de la CATÉGORIE** (table `contrainte_document`)

---

## 🔧 Modifications techniques par composant

### 1️⃣ **Repository Layer** (`ContrainteDocumentRepository.java`)

#### Nouvelles méthodes JPA:

```java
@Query("""
    SELECT c FROM ContrainteDocument c
    WHERE c.categorieVisa.id = :categorieVisaId
    """)
List<ContrainteDocument> findByCategorie(@Param("categorieVisaId") int categorieVisaId);
```
- **Récupère:** Tous les documents d'une catégorie (obligatoires ET optionnels)
- **Paramètre:** ID de la catégorie (1=Travailleur, 2=Investisseur)
- **Retour:** Liste complète de documents pour afficher dans le formulaire

---

```java
@Query("""
    SELECT c FROM ContrainteDocument c
    WHERE c.categorieVisa.id = :categorieVisaId AND c.obligatoire = true
    """)
List<ContrainteDocument> findObligatoiresByCategorie(@Param("categorieVisaId") int categorieVisaId);
```
- **Récupère:** UNIQUEMENT les documents obligatoires d'une catégorie
- **Paramètre:** ID de la catégorie
- **Retour:** Liste filtrée des documents obligatoires

---

### 2️⃣ **Service Layer** (`TraitementVisaTransfomableService.java`)

#### Nouvelle méthode A: `getDocumentsByCategorieVisa(int categorieVisaId)`

```java
public List<Document> getDocumentsByCategorieVisa(int categorieVisaId) {
    return contrainteDocumentRepository.findByCategorie(categorieVisaId).stream()
            .map(c -> c.getDocument())
            .distinct()
            .collect(Collectors.toList());
}
```

**Utilité:**
- Affichage dynamique des documents dans le formulaire JSP
- Changement en temps réel quand l'utilisateur change de catégorie
- API endpoint: `/api/documents-categorie/{categorieId}`

**Exemple:**
```
Sélectionne "Travailleur" → affiche: Photo, Passeport, Justificatif, Contrat
Sélectionne "Investisseur" → affiche: Photo, Passeport, Justificatif, Preuve investissement
```

---

#### Nouvelle méthode B: `getDocumentsObligatoiresByTypeAndCategorie(int typeVisa, int categorie)`

```java
public List<Document> getDocumentsObligatoiresByTypeAndCategorie(int typeVisaId, int categorieVisaId) {
    // 1. Documents obligatoires du type
    List<Document> docsTypeObligatoires = 
        contrainteDocumentTypeVisaRepository.findAll().stream()
        .filter(c -> c.getTypeVisa() != null && c.getTypeVisa().getId() == typeVisaId 
                && Boolean.TRUE.equals(c.getObligatoire()))
        .map(ContrainteDocumentTypeVisa::getDocument)
        .collect(Collectors.toList());

    // 2. Documents obligatoires de la catégorie
    List<Document> docsCategorieObligatoires = 
        contrainteDocumentRepository.findObligatoiresByCategorie(categorieVisaId).stream()
        .map(c -> c.getDocument())
        .collect(Collectors.toList());

    // 3. Fusion UNION (sans doublons)
    docsTypeObligatoires.addAll(docsCategorieObligatoires);
    return docsTypeObligatoires.stream().distinct().collect(Collectors.toList());
}
```

**Logique:**
1. Récupère docs obligatoires du type (Transformable=1)
2. Récupère docs obligatoires de la catégorie (Travailleur ou Investisseur)
3. Les combine (union mathématique) sans doublons
4. Retourne la liste complète à valider

**Exemple concret:**
```
Type Transformable documents obligatoires:
- Photo ✓
- Passeport ✓
- Justificatif ✓
- Contrat ✓

Catégorie Travailleur documents obligatoires:
- Photo ✓
- Passeport ✓
- Justificatif ✓
- Contrat ✓

UNION (union sans doublons):
- Photo ✓ (du type ET de la catégorie)
- Passeport ✓
- Justificatif ✓
- Contrat ✓
```

---

#### Méthode modifiée: `checkDocumentsObligatoires(...)`

**Avant:**
```java
private DocumentValidationResult checkDocumentsObligatoires(List<Integer> documentsProvidedIds) {
    // Valide uniquement le type
}
```

**Après:**
```java
private DocumentValidationResult checkDocumentsObligatoires(
    List<Integer> documentsProvidedIds, 
    int typeVisaId, 
    int categorieVisaId) {
    
    List<String> errors = new ArrayList<>();
    
    // Récupère l'union des docs obligatoires type + catégorie
    List<Document> docsObligatoires = 
        getDocumentsObligatoiresByTypeAndCategorie(typeVisaId, categorieVisaId);
    
    // Vérifie que chaque doc obligatoire est fourni
    List<Document> manquants = new ArrayList<>();
    for (Document doc : docsObligatoires) {
        if (documentsProvidedIds == null || !documentsProvidedIds.contains(doc.getId())) {
            manquants.add(doc);
        }
    }
    
    // Retourne erreur si docs manquants
    if (!manquants.isEmpty()) {
        String docNames = manquants.stream()
                .map(Document::getNom)
                .collect(Collectors.joining(", "));
        errors.add("Documents obligatoires manquants: " + docNames);
    }
    
    return new DocumentValidationResult(errors.isEmpty(), errors);
}
```

**Changements clés:**
- Accepte `typeVisaId` et `categorieVisaId` en paramètres
- Utilise `getDocumentsObligatoiresByTypeAndCategorie()` pour combiner les contraintes
- Valide TOUS les documents de l'union

---

#### Appel dans `saveDemande()`:

**Avant:**
```java
DocumentValidationResult docValidation = checkDocumentsObligatoires(documents);
```

**Après:**
```java
int typeVisa = 1; // Transformable
DocumentValidationResult docValidation = checkDocumentsObligatoires(documents, typeVisa, categorieVisa);
```

---

### 3️⃣ **Controller Layer** (`PageAccueilController.java`)

#### GET `/` modifié:

```java
@GetMapping("/")
public String showForm(Model model) {
    
    // Documents du type Transformable (pour info, non affiché)
    List<?> documentsType = service.getDocumentsTransformable().stream()
            .map(c -> c.getDocument())
            .distinct()
            .collect(Collectors.toList());
    model.addAttribute("documentsType", documentsType);
    
    // Documents de la catégorie par défaut (Travailleur)
    model.addAttribute("documentsCat", service.getDocumentsByCategorieVisa(1));
    
    return "accueil";
}
```

**Attributs envoyés au JSP:**
- `documentsType`: Tous les docs du type Transformable
- `documentsCat`: Docs de la catégorie par défaut (1 = Travailleur)

---

#### Nouvel endpoint API: `GET /api/documents-categorie/{categorieId}`

```java
@GetMapping("/api/documents-categorie/{categorieId}")
@ResponseBody
public List<?> getDocumentsByCategorie(@PathVariable int categorieId) {
    return service.getDocumentsByCategorieVisa(categorieId);
}
```

**Rôle:** Fournir les documents d'une catégorie via AJAX
**Format de réponse:** JSON
```json
[
  {"id": 1, "nom": "Photo"},
  {"id": 2, "nom": "Passeport"},
  {"id": 3, "nom": "Justificatif de domicile"},
  {"id": 4, "nom": "Contrat de travail"}
]
```

---

### 4️⃣ **View Layer** (`accueil.jsp`)

#### Section catégorie modifiée:

**Avant:**
```jsp
<select name="categorie_visa">
    <option value="1">Travailleur</option>
    <option value="2">Investisseur</option>
</select><br><br>

<c:forEach var="document" items="${documents}">
    <input type="checkbox" name="documents" value="${document.id}"> ${document.nom}<br>
</c:forEach><br>
```

**Après:**
```jsp
<select name="categorie_visa" id="categorieVisa" onchange="updateDocuments()">
    <option value="1">Travailleur</option>
    <option value="2">Investisseur</option>
</select><br><br>

<div id="documentsContainer">
    <c:forEach var="document" items="${documentsCat}">
        <input type="checkbox" name="documents" value="${document.id}"> ${document.nom}<br>
    </c:forEach>
</div><br>

<script>
function updateDocuments() {
    const categorieId = document.getElementById('categorieVisa').value;
    
    fetch('/api/documents-categorie/' + categorieId)
        .then(response => response.json())
        .then(documents => {
            let html = '';
            documents.forEach(doc => {
                html += '<input type="checkbox" name="documents" value="' + doc.id + '"> ' + doc.nom + '<br>';
            });
            document.getElementById('documentsContainer').innerHTML = html;
        })
        .catch(error => console.error('Erreur:', error));
}
</script>
```

**Changements:**
1. `onchange="updateDocuments()"` sur le select
2. `documentsContainer` div pour affichage dynamique
3. Fonction JavaScript qui:
   - Récupère l'ID de la catégorie
   - Appelle l'API via `fetch()`
   - Recrée le HTML des checkboxes
   - Met à jour le DOM

**Flux utilisateur:**
```
Utilisateur charge page → voir docs Travailleur (par défaut)
                ↓
Sélectionne "Investisseur" → JavaScript appelle API
                ↓
Affichage changé en temps réel sans rechargement de page
```

---

### 5️⃣ **Entity Correction** (`DateVisa.java`)

**Problème découvert:** La relation était vers `Visa` au lieu de `Demande`

**Correction:**
```java
// Avant
@ManyToOne
@JoinColumn(name = "id_visa", referencedColumnName = "id")
private Visa visa;

// Après
@ManyToOne
@JoinColumn(name = "id_demande", referencedColumnName = "id")
private Demande demande;
```

Maintenant le mappage JPA correspond à la structure SQL (colonne `id_demande` dans la table `date_visa`)

---

## 📊 Flux de validation complet

```
┌─────────────────────────────────────────┐
│  1. Utilisateur charge la page /         │
│     └─→ Affiche docs Travailleur (défaut)│
└──────────────┬──────────────────────────┘
               │
               ▼
┌─────────────────────────────────────────┐
│  2. Utilisateur change de catégorie      │
│     └─→ Événement onChange déclenché    │
└──────────────┬──────────────────────────┘
               │
               ▼
┌──────────────────────────────────────────────┐
│  3. JavaScript appelle /api/documents-...     │
│     └─→ Controller → Service → Repository    │
└──────────────┬───────────────────────────────┘
               │
               ▼
┌──────────────────────────────────────────┐
│  4. API retourne docs JSON pour catégorie │
│     └─→ HTML des checkboxes régénéré      │
└──────────────┬──────────────────────────┘
               │
               ▼
┌──────────────────────────────────────────┐
│  5. Utilisateur remplit et soumet         │
│     POST /saveDemande                     │
└──────────────┬──────────────────────────┘
               │
               ▼
┌────────────────────────────────────────────────────────────┐
│  6. SaveDemandeController reçoit données                  │
│     └─→ Récupère tous les paramètres                      │
└──────────────┬─────────────────────────────────────────────┘
               │
               ▼
┌────────────────────────────────────────────────────────────┐
│  7. Service.saveDemande() valide                          │
│     a) validateRequiredFields() → vérifie champs          │
│     b) checkDocumentsObligatoires(documents, type, categ) │
│        ├─→ getDocumentsObligatoiresByTypeAndCategorie()   │
│        └─→ Combine type + catégorie (UNION)              │
└──────────────┬─────────────────────────────────────────────┘
               │
        ┌──────┴──────┐
        │             │
        ▼ (OK)        ▼ (Erreur)
    Sauvegarde      Retour erreurs
    Demande         docs manquants
        │             │
        ▼             ▼
    Statut=1     Affiche JSP
    ✅ Succès    Avec erreurs
```

---

## 📋 Cas d'usage: Validation Travailleur vs Investisseur

### Scénario 1: Type = Transformable, Catégorie = Travailleur

**Documents obligatoires (table: contrainte_document_type_visa pour type=1):**
- ✓ Photo (id=1, obligatoire=true)
- ✓ Passeport (id=2, obligatoire=true)
- ✓ Justificatif domicile (id=3, obligatoire=true)
- ✓ Contrat travail (id=4, obligatoire=true)
- ✗ Preuve investissement (id=5, obligatoire=false)

**Documents obligatoires (table: contrainte_document pour categorie=1):**
- ✓ Photo (id=1, obligatoire=true)
- ✓ Passeport (id=2, obligatoire=true)
- ✓ Justificatif domicile (id=3, obligatoire=true)
- ✓ Contrat travail (id=4, obligatoire=true)
- ✗ Preuve investissement (id=5, obligatoire=false)

**UNION obligatoires:**
- Photo
- Passeport
- Justificatif domicile
- Contrat travail

**Validation:** Utilisateur DOIT fournir les 4 documents

---

### Scénario 2: Type = Transformable, Catégorie = Investisseur

**Documents obligatoires (table: contrainte_document_type_visa pour type=1):**
- ✓ Photo (id=1, obligatoire=true)
- ✓ Passeport (id=2, obligatoire=true)
- ✓ Justificatif domicile (id=3, obligatoire=true)
- ✓ Contrat travail (id=4, obligatoire=true)
- ✗ Preuve investissement (id=5, obligatoire=false)

**Documents obligatoires (table: contrainte_document pour categorie=2):**
- ✓ Photo (id=1, obligatoire=true)
- ✓ Passeport (id=2, obligatoire=true)
- ✓ Justificatif domicile (id=3, obligatoire=true)
- ✗ Contrat travail (id=4, obligatoire=false)
- ✓ Preuve investissement (id=5, obligatoire=true)

**UNION obligatoires:**
- Photo
- Passeport
- Justificatif domicile
- Contrat travail ← du TYPE
- Preuve investissement ← de la CATÉGORIE

**Validation:** Utilisateur DOIT fournir les 5 documents

---

## ✅ Résumé des améliorations

| Avant | Après |
|-------|-------|
| Documents statiques en dur | Documents dynamiques par catégorie |
| Validation type uniquement | Validation type + catégorie (UNION) |
| Pas d'affichage dynamique | Changement en temps réel (AJAX) |
| Pas d'API | API REST `/api/documents-categorie/{id}` |
| Relation DateVisa → Visa | Relation corrigée DateVisa → Demande |

---

## 🧪 Test rapide

1. **Acceder à:** `http://localhost:8088/`
2. **Voir:** Documents Travailleur affichés
3. **Changer:** Sélectionner "Investisseur" → documents changent
4. **Remplir:** Formulaire avec documents manquants
5. **Soumettre:** → Erreur "Documents obligatoires manquants: Preuve d'investissement"
6. **Remplir:** Tous les documents requis
7. **Soumettre:** → Succès "Demande créée avec succès"

