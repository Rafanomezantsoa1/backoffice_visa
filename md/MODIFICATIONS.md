# 📋 Documentation des modifications - Système de validation des documents

## 🎯 Objectif
Implémenter un système de validation des documents obligatoires basé à la fois sur:
1. **Le type de visa** (via `contrainte_document_type_visa`)
2. **La catégorie de visa** (via `contrainte_document`)

Le dossier ne peut être créé (status=1) que si **TOUS les documents obligatoires** des deux contraintes sont fournis.

---

## 📁 Modifications par fichier

### 1. 📊 Repository - ContrainteDocumentRepository.java

**Nouvelles méthodes:**

```java
@Query("""
    SELECT c
    FROM ContrainteDocument c
    WHERE c.categorieVisa.id = :categorieVisaId
    """)
List<ContrainteDocument> findByCategorie(@Param("categorieVisaId") int categorieVisaId);

@Query("""
    SELECT c
    FROM ContrainteDocument c
    WHERE c.categorieVisa.id = :categorieVisaId AND c.obligatoire = true
    """)
List<ContrainteDocument> findObligatoiresByCategorie(@Param("categorieVisaId") int categorieVisaId);
```

**Rôle:**
- `findByCategorie()` : Récupère TOUS les documents associés à une catégorie
- `findObligatoiresByCategorie()` : Récupère UNIQUEMENT les documents obligatoires d'une catégorie

---

### 2. 🔧 Service - TraitementVisaTransfomableService.java

#### Imports ajoutés:
```java
import com.visa.visa.repository.ContrainteDocumentRepository;
```

#### Autowiring:
```java
@Autowired
private ContrainteDocumentRepository contrainteDocumentRepository;
```

#### Nouvelles méthodes:

##### A) `getDocumentsByCategorieVisa(int categorieVisaId)`
```java
public List<Document> getDocumentsByCategorieVisa(int categorieVisaId) {
    return contrainteDocumentRepository.findByCategorie(categorieVisaId).stream()
            .map(c -> c.getDocument())
            .distinct()
            .collect(Collectors.toList());
}
```
**Rôle:** Récupère tous les documents disponibles pour une catégorie donnée
**Utilisation:** Affichage dynamique des documents dans le formulaire selon la catégorie sélectionnée

---

##### B) `getDocumentsObligatoiresByTypeAndCategorie(int typeVisaId, int categorieVisaId)`
```java
public List<Document> getDocumentsObligatoiresByTypeAndCategorie(int typeVisaId, int categorieVisaId) {
    // Documents obligatoires du type de visa
    List<Document> docsTypeObligatoires = contrainteDocumentTypeVisaRepository.findAll().stream()
            .filter(c -> c.getTypeVisa() != null && c.getTypeVisa().getId() == typeVisaId 
                    && Boolean.TRUE.equals(c.getObligatoire()))
            .map(ContrainteDocumentTypeVisa::getDocument)
            .collect(Collectors.toList());

    // Documents obligatoires de la catégorie
    List<Document> docsCategorieObligatoires = contrainteDocumentRepository.findObligatoiresByCategorie(categorieVisaId).stream()
            .map(c -> c.getDocument())
            .collect(Collectors.toList());

    // Union des deux listes (sans doublons)
    docsTypeObligatoires.addAll(docsCategorieObligatoires);
    return docsTypeObligatoires.stream().distinct().collect(Collectors.toList());
}
```
**Rôle:** Combine les documents obligatoires du type ET de la catégorie
**Utilisation:** Validation lors de la sauvegarde de la demande

---

##### C) `checkDocumentsObligatoires(List<Integer> documentsProvidedIds, int typeVisaId, int categorieVisaId)` (modifiée)
```java
private DocumentValidationResult checkDocumentsObligatoires(
    List<Integer> documentsProvidedIds, 
    int typeVisaId, 
    int categorieVisaId) {
    
    List<String> errors = new ArrayList<>();
    
    // Récupérer les documents obligatoires pour le type ET la catégorie
    List<Document> docsObligatoires = getDocumentsObligatoiresByTypeAndCategorie(typeVisaId, categorieVisaId);
    
    List<Document> manquants = new ArrayList<>();
    
    for (Document doc : docsObligatoires) {
        Integer docId = doc.getId();
        if (documentsProvidedIds == null || !documentsProvidedIds.contains(docId)) {
            manquants.add(doc);
        }
    }
    
    if (!manquants.isEmpty()) {
        String docNames = manquants.stream()
                .map(Document::getNom)
                .collect(Collectors.joining(", "));
        errors.add("Documents obligatoires manquants: " + docNames);
    }
    
    return new DocumentValidationResult(errors.isEmpty(), errors);
}
```
**Rôle:** Valide que tous les documents obligatoires (type + catégorie) sont fournis
**Modification clé:** Accepte maintenant `typeVisaId` et `categorieVisaId` en paramètres

---

#### Méthode `saveDemande()` modifiée:
```java
// 2. VALIDATION DES DOCUMENTS OBLIGATOIRES (type + catégorie)
int typeVisa = 1; // Transformable
DocumentValidationResult docValidation = checkDocumentsObligatoires(documents, typeVisa, categorieVisa);
```
**Changement:** Passe maintenant la catégorie à la méthode de validation

---

### 3. 🎮 Controller - PageAccueilController.java

#### Imports ajoutés:
```java
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.ResponseBody;
import java.util.stream.Collectors;
```

#### Méthode GET "/" modifiée:
```java
@GetMapping("/")
public String showForm(Model model) {

    // récupérer tous les documents du type Transformable
    List<ContrainteDocumentTypeVisa> contraintes = service.getDocumentsTransformable();

    // extraire uniquement les documents du type
    List<?> documentsType = contraintes.stream()
            .map(c -> c.getDocument())
            .distinct()
            .collect(Collectors.toList());

    // envoyer à la JSP
    model.addAttribute("documentsType", documentsType);
    
    // Documents de la catégorie par défaut (Travailleur = 1)
    model.addAttribute("documentsCat", service.getDocumentsByCategorieVisa(1));
    
    return "accueil";
}
```
**Changements:**
- `documentsType` : Tous les documents du type Transformable (affichage non utilisé pour l'instant)
- `documentsCat` : Documents de la catégorie par défaut (1 = Travailleur)

#### Nouvel endpoint API:
```java
@GetMapping("/api/documents-categorie/{categorieId}")
@ResponseBody
public List<?> getDocumentsByCategorie(@PathVariable int categorieId) {
    return service.getDocumentsByCategorieVisa(categorieId);
}
```
**Rôle:** API REST pour récupérer les documents d'une catégorie
**Utilisation:** Appel AJAX depuis le JSP quand la catégorie change

---

### 4. 🎨 View - accueil.jsp

#### Changements dans la section des documents:

**Avant:**
```jsp
<c:forEach var="document" items="${documents}">
    <input type="checkbox" name="documents" value="${document.id}"> ${document.nom}<br>
</c:forEach><br>
```

**Après:**
```jsp
<!-- Sélecteur de catégorie avec événement onchange -->
<select name="categorie_visa" id="categorieVisa" onchange="updateDocuments()">
    <option value="1">Travailleur</option>
    <option value="2">Investisseur</option>
</select><br><br>

<!-- Conteneur dynamique pour les documents -->
<div id="documentsContainer">
    <c:forEach var="document" items="${documentsCat}">
        <input type="checkbox" name="documents" value="${document.id}"> ${document.nom}<br>
    </c:forEach>
</div><br>

<!-- Fonction JavaScript pour charger les documents dynamiquement -->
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
1. Sélecteur de catégorie avec `onchange="updateDocuments()"`
2. Conteneur `<div id="documentsContainer">` pour l'affichage dynamique
3. Fonction JavaScript qui:
   - Récupère l'ID de la catégorie sélectionnée
   - Appelle l'API `/api/documents-categorie/{categorieId}`
   - Met à jour le HTML avec les documents retournés

---

## 🔄 Flux de validation

```
┌─────────────────────────────────────┐
│ Utilisateur soumet le formulaire    │
└────────────┬────────────────────────┘
             │
             ▼
┌─────────────────────────────────────────────────┐
│ SaveDemandeController reçoit les paramètres     │
│ - Récupère: documents[], typeVisa=1, categorieVisa  │
└────────────┬────────────────────────────────────┘
             │
             ▼
┌─────────────────────────────────────────────────┐
│ Service.saveDemande() appelle:                  │
│ - validateRequiredFields() (champs obligatoires)│
└────────────┬────────────────────────────────────┘
             │
             ▼ (si validation réussie)
┌──────────────────────────────────────────────────────┐
│ checkDocumentsObligatoires(docs, typeVisa=1, categ) │
│                                                      │
│ 1. Récupère docs obligatoires du type (photo, pass) │
│ 2. Récupère docs obligatoires de la catégorie       │
│ 3. Combine les deux listes (union)                  │
│ 4. Vérifie que TOUS les docs manquants sont fournis │
└────────────┬───────────────────────────────────────┘
             │
             ▼ (si OK)
┌─────────────────────────────────────┐
│ Sauvegarde la demande + documents   │
│ ✅ Status = 1 (Dossier créé)        │
└─────────────────────────────────────┘
```

---

## 📊 Exemple avec données réelles

### Scénario: Visa Transformable + Catégorie "Travailleur"

**Documents obligatoires du type (contrainte_document_type_visa):**
- Photo (id=1, obligatoire=true)
- Passeport (id=2, obligatoire=true)
- Justificatif domicile (id=3, obligatoire=true)
- Contrat travail (id=4, obligatoire=true)

**Documents obligatoires de la catégorie "Travailleur" (contrainte_document):**
- Photo (id=1, obligatoire=true)
- Passeport (id=2, obligatoire=true)
- Justificatif domicile (id=3, obligatoire=true)
- Contrat travail (id=4, obligatoire=true)

**Union (sans doublons):**
- Photo (id=1) ✓ obligatoire
- Passeport (id=2) ✓ obligatoire
- Justificatif domicile (id=3) ✓ obligatoire
- Contrat travail (id=4) ✓ obligatoire
- Preuve investissement (id=5) ✗ optionnel

**Résultat:** L'utilisateur DOIT fournir Photo, Passeport, Justificatif et Contrat. La Preuve d'investissement est optionnelle.

---

## 🧪 Test de la fonctionnalité

### Étape 1: Charger le formulaire
```
GET / 
→ Affiche la catégorie "Travailleur" par défaut avec ses documents
```

### Étape 2: Changer la catégorie
```
Utilisateur sélectionne "Investisseur"
→ JavaScript appelle: GET /api/documents-categorie/2
→ Les documents du formulaire se mettent à jour en temps réel
```

### Étape 3: Soumettre le formulaire
```
POST /saveDemande
→ Service valide les documents obligatoires du type AND de la catégorie
→ Si OK: Crée la demande avec status=1
→ Si erreur: Retourne les documents manquants
```

---

## 🔐 Résumé des validations

| Validation | Où | Condition |
|---|---|---|
| Champs obligatoires | Service | nom, dateNaissance, sexe, téléphone, email, adresse, passeport, dateDemande, nationalité(s), document(s) |
| Documents type | Service | Tous les docs obligatoires du type doivent être fournis |
| Documents catégorie | Service | Tous les docs obligatoires de la catégorie doivent être fournis |
| Documents combinés | Service | Union des deux = TOUS doivent être fournis |
| HTML dynamique | JSP + Controller | Les documents affichés changent selon la catégorie sélectionnée |

