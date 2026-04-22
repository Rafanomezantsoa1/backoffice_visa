# 🚀 Guide d'utilisation - Système de validation des documents

## 📌 Accès rapide aux fichiers modifiés

```
d:\S6\MrNaina\visa\
├── MODIFICATIONS.md (⭐ Détails techniques complets)
├── RESUME_COMPLET.md (⭐ Vue d'ensemble détaillée)
├── DIAGRAMMES.md (⭐ Visualisations et schémas)
├── GUIDE_UTILISATION.md (✨ Ce fichier)
│
├── src/main/java/com/visa/visa/
│   ├── repository/
│   │   └── ContrainteDocumentRepository.java (✏️ Modifié)
│   │
│   ├── service/
│   │   └── TraitementVisaTransfomableService.java (✏️ Modifié)
│   │
│   ├── controller/
│   │   ├── PageAccueilController.java (✏️ Modifié)
│   │   └── SaveDemandeController.java (Utilise le service)
│   │
│   └── entities/
│       └── DateVisa.java (✏️ Correction relation)
│
└── src/main/webapp/WEB-INF/views/
    └── accueil.jsp (✏️ Modifié - Affichage dynamique)
```

---

## ⚙️ Configuration requise

### 1. Base de données PostgreSQL

**Table: contrainte_document_type_visa**
```sql
SELECT id, id_type_visa, id_document, obligatoire 
FROM contrainte_document_type_visa 
WHERE id_type_visa = 1 AND obligatoire = true;

-- Doit retourner les docs obligatoires du type Transformable
```

**Table: contrainte_document**
```sql
SELECT id, id_categorie_visa, id_document, obligatoire 
FROM contrainte_document 
WHERE id_categorie_visa = 1 AND obligatoire = true;

-- Doit retourner les docs obligatoires de la catégorie Travailleur
```

### 2. Application Properties

```properties
# Déjà configuré
spring.datasource.url=jdbc:postgresql://localhost:5432/visa
spring.datasource.username=postgres
spring.datasource.password=root
spring.jpa.hibernate.ddl-auto=none
```

### 3. Port d'écoute
```
http://localhost:8088/
```

---

## 🎮 Utilisation par l'utilisateur final

### Étape 1: Accès au formulaire
```
1. Ouvrir: http://localhost:8088/
2. Voir: Formulaire de demande de visa avec:
   - Catégorie: "Travailleur" (par défaut)
   - Documents affichés pour Travailleur
```

### Étape 2: Voir la liste dynamique
```
1. Cliquer sur le dropdown "Catégorie"
2. Sélectionner "Investisseur"
3. Voir: La liste des documents change AUTOMATIQUEMENT
   - Travailleur: Photo, Passeport, Justif., Contrat
   - Investisseur: Photo, Passeport, Justif., Preuve investissement
```

### Étape 3: Remplir le formulaire
```
1. Remplir tous les champs obligatoires:
   - Nom ✓ (obligatoire)
   - Date naissance ✓ (obligatoire)
   - Sexe ✓ (obligatoire)
   - Téléphone ✓ (obligatoire)
   - Email ✓ (obligatoire)
   - Adresse ✓ (obligatoire)
   - Numéro passeport ✓ (obligatoire)
   - Date passeport ✓ (obligatoire)
   - Situation familiale ✓ (obligatoire)
   
2. Sélectionner au moins UNE nationalité
3. Sélectionner les documents

Note: Prénom est OPTIONNEL
```

### Étape 4: Sélectionner les documents
```
❌ INCORRECT (manque Preuve investissement):
  ✓ Photo
  ✓ Passeport
  ✓ Justificatif
  ☐ Preuve investissement
→ Erreur: "Documents obligatoires manquants: Preuve d'investissement"

✅ CORRECT:
  ✓ Photo
  ✓ Passeport
  ✓ Justificatif
  ✓ Preuve investissement
→ Succès: "Demande créée avec succès"
```

### Étape 5: Résultats
```
❌ Si erreur:
   Affichage: Liste rouge des erreurs
   Formule non vidé pour correction
   
✅ Si succès:
   Affichage: Message vert de confirmation
   Redirection: /accueil?success=true
```

---

## 🔍 Cas d'usage détaillés

### Cas 1: Travailleur complet

```
URL: http://localhost:8088/
Action:
1. Remplir tous les champs
2. Laisser "Travailleur" sélectionné (défaut)
3. Cocher les 4 documents visibles
4. Envoyer

Résultat: ✅ Demande créée
```

### Cas 2: Investisseur incomplet

```
URL: http://localhost:8088/
Action:
1. Remplir tous les champs
2. Sélectionner "Investisseur" → Vois "Preuve investissement" au lieu de "Contrat"
3. Cocher Photo, Passeport, Justif. MAIS PAS Preuve investissement
4. Envoyer

Résultat: ❌ "Documents obligatoires manquants: Preuve d'investissement"
```

### Cas 3: Investisseur complet (type + catégorie)

```
URL: http://localhost:8088/
Action:
1. Remplir tous les champs
2. Sélectionner "Investisseur"
3. Cocher Photo, Passeport, Justif., ✗Contrat (type), ✓Preuve (catég)

Résultat: ❌ "Documents obligatoires manquants: Contrat de travail"
          (Le TYPE Transformable nécessite toujours le Contrat!)
```

### Cas 4: Investisseur vraiment complet

```
URL: http://localhost:8088/
Action:
1. Remplir tous les champs
2. Sélectionner "Investisseur"
3. Cocher Photo, Passeport, Justif., Contrat (type), Preuve (catég)
4. Envoyer

Résultat: ✅ "Demande créée avec succès"
```

---

## 🐛 Dépannage

### Problème: Documents ne changent pas quand je change la catégorie

**Solutions:**
1. Actualiser la page (F5)
2. Vérifier la console navigateur (F12 > Console):
   - Erreur 404? → API endpoint problème
   - Erreur CORS? → Configuration Spring
   - Pas d'erreur? → Vérifier données BD

3. Vérifier la requête API:
```javascript
fetch('/api/documents-categorie/2')
  .then(r => r.json())
  .then(d => console.log(d))
```

### Problème: "Erreur lors de la sauvegarde: could not execute statement"

**Solution:**
1. Vérifier les logs Spring Boot
2. Vérifier les colonnes de `date_visa`:
```sql
\d date_visa
-- Doit avoir: id_demande (pas id_visa)
```
3. Vérifier relation DateVisa.java:
```java
@JoinColumn(name = "id_demande")  // Correct
// PAS @JoinColumn(name = "id_visa")
```

### Problème: Documents obligatoires non validés correctement

**Vérifier:**
1. Données dans `contrainte_document_type_visa`:
```sql
SELECT * FROM contrainte_document_type_visa 
WHERE id_type_visa = 1 AND obligatoire = true;
-- Doit retourner les docs obligatoires du type
```

2. Données dans `contrainte_document`:
```sql
SELECT * FROM contrainte_document 
WHERE id_categorie_visa = 2 AND obligatoire = true;
-- Doit retourner les docs obligatoires de la catégorie
```

3. Logs service:
```java
// Ajouter debug
System.out.println("Docs obligatoires: " + docsObligatoires);
System.out.println("Docs fournis: " + documentsProvidedIds);
System.out.println("Manquants: " + manquants);
```

---

## 📊 Matrice de validation

### Transformable + Travailleur
```
Documents affichés (4):        Documents obligatoires (4):
☐ Photo (id=1)                ✓ Photo
☐ Passeport (id=2)            ✓ Passeport
☐ Justif. (id=3)              ✓ Justif.
☐ Contrat (id=4)              ✓ Contrat

Union: 4 docs
Valide si tous les 4 cochés
```

### Transformable + Investisseur
```
Documents affichés (4):        Documents obligatoires (5):
☐ Photo (id=1)                ✓ Photo (type + categ)
☐ Passeport (id=2)            ✓ Passeport (type + categ)
☐ Justif. (id=3)              ✓ Justif. (type + categ)
☐ Preuve inv. (id=5)          ✓ Contrat (type)
                              ✓ Preuve inv. (categ)
Union: 5 docs (4 + 1 du type)
Valide si les 5 cochés (mêmes si non visibles graphiquement!)
```

---

## 🔄 Flux de données

```
┌────────────────────────────────────┐
│ 1. GET /                            │
│ PageAccueilController.showForm()   │
│ Charge documentsCat (categ=1)      │
└────────────────────────────────────┘
                │
                ▼
┌────────────────────────────────────┐
│ 2. Utilisateur change catégorie     │
│ JavaScript: updateDocuments()      │
│ fetch('/api/documents-categorie/2')│
└────────────────────────────────────┘
                │
                ▼
┌────────────────────────────────────┐
│ 3. GET /api/documents-categorie/2   │
│ PageAccueilController.getDocuments()│
│ Service.getDocumentsByCategorieVisa│
│ Repository.findByCategorie()       │
│ Retourne: JSON documents           │
└────────────────────────────────────┘
                │
                ▼
┌────────────────────────────────────┐
│ 4. JavaScript met à jour DOM        │
│ Change les checkboxes affichés     │
└────────────────────────────────────┘
                │
                ▼
┌────────────────────────────────────┐
│ 5. POST /saveDemande                │
│ SaveDemandeController.saveDemande()│
│ Service.saveDemande()              │
│ validate() + checkDocuments()       │
└────────────────────────────────────┘
                │
        ┌───────┴────────┐
        │                │
    ▼ OK            ▼ ERROR
  Sauvegarde      Retour JSP
  Demande         +
  Status=1        Erreurs
```

---

## 📋 Checklist de déploiement

```
☐ 1. Repository ContrainteDocumentRepository:
     ✓ Méthodes findByCategorie()
     ✓ Méthode findObligatoiresByCategorie()

☐ 2. Service TraitementVisaTransfomableService:
     ✓ Import ContrainteDocumentRepository
     ✓ Autowired contrainteDocumentRepository
     ✓ getDocumentsByCategorieVisa() implémentée
     ✓ getDocumentsObligatoiresByTypeAndCategorie() implémentée
     ✓ checkDocumentsObligatoires(docs, type, categ) modifiée

☐ 3. Controller PageAccueilController:
     ✓ GET / envoie documentsType et documentsCat
     ✓ GET /api/documents-categorie/{id} implémenté
     ✓ @ResponseBody et @PathVariable corrects

☐ 4. Entity DateVisa:
     ✓ @JoinColumn(name = "id_demande") correct
     ✓ Pas de référence à Visa
     ✓ Relation ManyToOne vers Demande

☐ 5. JSP accueil.jsp:
     ✓ Select categorie_visa avec id et onchange
     ✓ div#documentsContainer pour affichage dynamique
     ✓ Fonction JavaScript updateDocuments()
     ✓ Appel fetch correct

☐ 6. Base de données:
     ✓ Colonne id_demande dans table date_visa
     ✓ Données dans contrainte_document_type_visa
     ✓ Données dans contrainte_document

☐ 7. Configuration:
     ✓ Port 8088
     ✓ PostgreSQL locale
     ✓ application.properties
```

---

## ✅ Vérification finale

```bash
# Compiler
mvn clean compile

# Vérifier pas d'erreurs
mvn clean install

# Démarrer l'app
mvn spring-boot:run

# Tester dans le navigateur
http://localhost:8088/

# Vérifier:
1. Page charge sans erreur
2. Documents affichés (4 pour Travailleur)
3. Changer catégorie → documents changent
4. Remplir formulaire complètement → Succès
5. Documents manquants → Erreur précise
```

---

## 📞 Support

Pour toute question:
1. Lire `RESUME_COMPLET.md` pour la logique
2. Vérifier `DIAGRAMMES.md` pour la visualisation
3. Consulter `MODIFICATIONS.md` pour les détails code
4. Vérifier les logs Spring Boot

