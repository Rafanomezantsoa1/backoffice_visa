# 📋 Améliorations du Système de Duplicata - Validations

## 🎯 Objectif
Améliorer le système de création de duplicata en ajoutant des validations rigoureuses pour garantir que :
1. ✅ Le passeport existe dans le système
2. ✅ Le passeport a un visa associé
3. ✅ Le visa n'a pas expiré (dateExpiration > date du jour)

---

## 📝 Modifications Effectuées

### 1️⃣ **DateVisaRepository** 
**Fichier:** `repository/DateVisaRepository.java`

**Ajout:** Nouvelle méthode de recherche
```java
Optional<DateVisa> findByDemande(Demande demande);
```

**Justification:** Permet de récupérer les informations de date d'expiration du visa associé à une demande.

---

### 2️⃣ **DuplicataService**
**Fichier:** `service/DuplicataService.java`

#### Modifications:
- **Import:** Ajout de `DateVisa` et `LocalDate` pour les validations temporelles
- **Injection:** Ajout de `DateVisaRepository` en dépendance

#### Nouvelle méthode `creerDuplicata()` - Retourne un String
```java
public String creerDuplicata(String numeroPasseport, String cause)
```

**Codes de retour:**
| Code | Signification | Action |
|------|---------------|--------|
| `SUCCESS` | Duplicata créé avec succès | Redirection vers la liste |
| `PASSEPORT_NOT_FOUND` | Le passeport n'existe pas | Affiche erreur à l'utilisateur |
| `VISA_NOT_FOUND` | Aucun visa associé | Erreur spécifique |
| `VISA_DATE_MISSING` | Informations de date manquantes | Erreur système |
| `VISA_EXPIRATION_DATE_MISSING` | Date d'expiration manquante | Erreur système |
| `VISA_EXPIRED` | Le visa a expiré | Erreur métier (visa trop vieux) |
| `ERROR` | Erreur système générale | Erreur système |

#### Logique de Validation:

```
┌─────────────────────────────────┐
│ Numéro de passeport reçu        │
└──────────────┬──────────────────┘
               │
               ▼
        ┌──────────────────┐
        │ Passeport existe?│
        └──────┬───────┬──┘
         Non   │       │  Oui
          ────►│       │────┐
               │       └────┴─────────────┐
               │                         │
               ▼                         ▼
        ┌─────────────┐         ┌────────────────────┐
        │ ERROR CODE: │         │ Visa associé?      │
        │ PASSEPORT_  │         └──────┬────────┬────┘
        │ NOT_FOUND   │          Non   │        │ Oui
        └─────────────┘           ────►│        │────┐
                                       │        └────┴──────────┐
                                       │                        │
                                       ▼                        ▼
                                ┌──────────────┐      ┌──────────────────────┐
                                │ ERROR CODE:  │      │ Date d'expiration?   │
                                │ VISA_NOT_    │      └──────┬────────┬──────┘
                                │ FOUND        │       Non   │        │ Oui
                                └──────────────┘        ────►│        │────┐
                                                             │        └────┴────────┐
                                                             │                     │
                                                             ▼                     ▼
                                                      ┌────────────┐     ┌──────────────────┐
                                                      │ ERROR CODE │     │ Date exp > today?│
                                                      │ VISA_DATE_ │     └──────┬────────┬───┘
                                                      │ MISSING    │      Non   │        │ Oui
                                                      └────────────┘       ────►│        │────┐
                                                                               │        └────┴──────────┐
                                                                               │                       │
                                                                               ▼                       ▼
                                                                        ┌──────────────┐    ┌─────────────────┐
                                                                        │ ERROR CODE:  │    │ ✅ CRÉER        │
                                                                        │ VISA_EXPIRED │    │ DUPLICATA       │
                                                                        └──────────────┘    │ SUCCESS         │
                                                                                           └─────────────────┘
```

---

### 3️⃣ **DuplicataController**
**Fichier:** `controller/DuplicataController.java`

#### Modifications à `creerDuplicata()`:

**Avant:**
```java
boolean success = service.creerDuplicata(numeroPasseport, cause);
if (success) { /* ... */ } 
else { /* Message générique */ }
```

**Après:**
```java
String result = service.creerDuplicata(numeroPasseport, cause);
if ("SUCCESS".equals(result)) { /* ... */ } 
else { 
    String errorMessage = getErrorMessage(result); 
    // Messages spécifiques à chaque code d'erreur
}
```

#### Nouvelle méthode `getErrorMessage()`:
Convertit les codes d'erreur en messages français lisibles pour l'utilisateur:

```java
private String getErrorMessage(String errorCode) {
    return switch (errorCode) {
        case "PASSEPORT_NOT_FOUND" -> 
            "❌ Le numéro de passeport n'existe pas dans le système. ...";
        case "VISA_NOT_FOUND" -> 
            "❌ Aucun visa n'est associé à ce passeport. ...";
        case "VISA_EXPIRED" -> 
            "❌ Le visa a expiré. Vous ne pouvez pas créer un duplicata ...";
        // ... autres codes
    };
}
```

---

### 4️⃣ **Vue JSP - creer-duplicata.jsp**
**Fichier:** `WEB-INF/views/creer-duplicata.jsp`

#### Améliorations:
- ✅ Section d'information mise à jour pour mentionner les validations
- ✅ Affichage clair des 3 vérifications effectuées
- ✅ Messages d'erreur détaillés et spécifiques

**Nouvelle info-box:**
```
ℹ️ Information:
   Remplissez ce formulaire pour créer un duplicata de visa.
   Le système vérifiera automatiquement :
   ✓ Que le passeport existe
   ✓ Qu'un visa est associé au passeport
   ✓ Que le visa n'a pas expiré
```

---

## 🧪 Cas de Test

### ✅ Cas 1: Succès - Toutes les validations passent
```
Input: numeroPasseport = "AB123456", cause = "Perte du document"
       (Passeport existe, Visa existe, Date exp = 2025-12-31)

Result: ✅ Duplicata créé avec succès
Output: Redirection vers /duplicatas/liste?success=created
```

### ❌ Cas 2: Passeport n'existe pas
```
Input: numeroPasseport = "XYZ999999", cause = "..."

Result: Erreur - PASSEPORT_NOT_FOUND
Message: "❌ Le numéro de passeport n'existe pas dans le système. 
         Veuillez vérifier le numéro."
```

### ❌ Cas 3: Aucun visa associé
```
Input: numeroPasseport = "AB123456" (valide mais sans visa)
       cause = "..."

Result: Erreur - VISA_NOT_FOUND
Message: "❌ Aucun visa n'est associé à ce passeport. 
         Veuillez d'abord créer une demande de visa."
```

### ❌ Cas 4: Visa expiré
```
Input: numeroPasseport = "AB123456" (visa avec dateExpiration = 2024-01-01)
       cause = "..."

Result: Erreur - VISA_EXPIRED
Message: "❌ Le visa a expiré. Vous ne pouvez pas créer un duplicata 
         pour un visa expiré. Veuillez renouveler votre visa d'abord."
```

---

## 📊 Fluxes de Données

### Création de Duplicata:
```
1. Utilisateur → Formulaire creer-duplicata.jsp
                    ↓
2. POST /duplicatas/creer
    - numeroPasseport (String)
    - cause (String)
                    ↓
3. DuplicataController.creerDuplicata()
    - Validation basique (champs vides)
    - Appel DuplicataService.creerDuplicata()
                    ↓
4. DuplicataService.creerDuplicata()
    - V1: Trouver passeport → PasseportDemandeurRepository
    - V2: Trouver visa → VisaRepository
    - V3: Vérifier dateExpiration → DateVisaRepository
    - Création Duplicata → DuplicataRepository.save()
    - Retour code (String)
                    ↓
5. Controller traite le code
    - Si SUCCESS → redirect:/duplicatas/liste
    - Si ERROR → Retour au formulaire avec message
```

---

## 🔍 Détails Techniques

### Imports Ajoutés:
```java
import java.time.LocalDate;      // Pour manipuler les dates
import com.visa.visa.entities.DateVisa;
import com.visa.visa.repository.DateVisaRepository;
```

### Logique de Comparaison de Dates:
```java
LocalDate dateExpiration = dateVisa.getDateExpiration();
LocalDate today = LocalDate.now();

// Visa expiré si: dateExpiration <= today
if (dateExpiration.isBefore(today) || dateExpiration.isEqual(today)) {
    return "VISA_EXPIRED";
}
```

### Transactions:
- ✅ Aucune transaction sur base de données n'est commencée jusqu'à la confirmation de toutes les validations
- ✅ Utilisation de `Optional.orElse(null)` pour les recherches
- ✅ Logging détaillé à chaque étape

---

## 🎓 Améliorations Futures Possibles

1. **Historique des tentatives** - Enregistrer les tentatives échouées
2. **Notifications** - Alerter l'utilisateur 30 jours avant expiration
3. **Renouvellement automatique** - Proposer le renouvellement si proche expiration
4. **Cache** - Mettre en cache les passeports/visas fréquemment accédés
5. **API REST** - Exposer les validations via API pour frontend JS

---

## 📋 Checklist de Déploiement

- ✅ Code compilé sans erreurs
- ✅ Tests unitaires vérifiés (si applicable)
- ✅ Messages d'erreur clairs et en français
- ✅ Documentation mise à jour
- ✅ Validations de sécurité respectées
- ✅ Pas de SQL injection possible (utilisation de Repository)
- ✅ Performance acceptable (pas de boucles infinies)

