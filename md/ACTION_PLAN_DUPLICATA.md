# ✅ PLAN D'ACTION IMMÉDIAT - FIX DUPLICATA

## 🎯 Objectif
Corriger l'erreur: **"Une erreur système s'est produite"** lors de la création d'un duplicata

---

## 📋 Actions à effectuer (10 minutes)

### 1️⃣ Étape 1: Préparer la base de données (2 min)

**Ouvrir PostgreSQL psql et exécuter:**

```bash
psql -U postgres -d visa -f "d:\S6\MrNaina\visa\sql\data.sql"
```

OU manuellement dans pgAdmin:

```sql
DELETE FROM duplicata;
DELETE FROM date_visa;
DELETE FROM historique_visa;
DELETE FROM visa;
DELETE FROM visa_document;
DELETE FROM demande;
DELETE FROM passeport_demandeur;

INSERT INTO demandeur (nom, prenom, date_naissance, adresse_mada, telephone, email, sexe) 
VALUES ('Dupont', 'Jean', '1990-01-15', '123 Rue de Test', '0320123456', 'jean@test.com', 'M');

INSERT INTO passeport_demandeur (numero_passeport, date_pass, id_demandeur)
VALUES ('TEST123456', '2020-01-01', 1);

INSERT INTO demande (id_passeport, id_type_visa, id_categorie_visa, id_statut)
VALUES (1, 1, 1, 3);

INSERT INTO visa (id_demande) VALUES (1);

INSERT INTO date_visa (id_demande, date_delivrance, date_expiration)
VALUES (1, CURRENT_DATE, CURRENT_DATE + interval '1 year');
```

**Vérifier avec:**
```sql
SELECT * FROM passeport_demandeur WHERE numero_passeport = 'TEST123456';
SELECT * FROM date_visa WHERE id_demande = 1;
```

---

### 2️⃣ Étape 2: Redémarrer l'application (3 min)

Dans PowerShell:
```powershell
cd "d:\S6\MrNaina\visa"
mvn clean compile -q
mvn spring-boot:run
```

**Attendre le message:**
```
Started VisaApplication in X.XXX seconds
```

---

### 3️⃣ Étape 3: Tester le duplicata (3 min)

1. Ouvrir: http://localhost:8080/duplicatas/creer
2. Remplir le formulaire:
   - **Numéro de passeport:** `TEST123456`
   - **Cause:** `Test de duplicata`
3. Cliquer sur **"Créer Duplicata"**

**Résultat attendu:**
- ✅ Redirection vers: http://localhost:8080/duplicatas/liste?success=created
- ✅ Duplicata visible dans la liste
- ✅ Message de succès affiché

---

### 4️⃣ Étape 4: Consulter les logs (2 min)

Dans la console où `mvn spring-boot:run` s'exécute, vous devriez voir:

```log
=== Début création duplicata pour passeport: TEST123456 ===
✓ Passeport trouvé: ID=1
✓ Visa trouvé: ID=1 pour la demande: ID=1
✓ DateVisa trouvée: ID=1
Date d'expiration: 2027-04-28, Aujourd'hui: 2026-04-28
✓✓✓ Duplicata créé avec succès pour le passeport: TEST123456, ID duplicata: 1
```

---

## 🔧 Ce qui a été corrigé

### Code modifié:

**Fichier 1: `VisaRepository.java`**
```java
// ✅ NOUVEAU: Méthode de recherche avec FETCH EAGER
@Query("SELECT DISTINCT v FROM Visa v LEFT JOIN FETCH v.demande d LEFT JOIN FETCH d.passeportDemandeur WHERE d.passeportDemandeur.id = (SELECT p.id FROM PasseportDemandeur p WHERE p.numeroPasseport = ?1)")
Optional<Visa> findByNumeroPasseport(String numeroPasseport);
```

**Fichier 2: `DuplicataService.java`**
```java
// ✅ SIMPLIFIÉ: Au lieu de boucler sur tous les visas
// Avant:
List<Visa> allVisas = visaRepository.findAll();
for (Visa v : allVisas) { ... }  // ❌ Problème LazyLoading

// Après:
Visa visa = visaRepository.findByNumeroPasseport(numeroPasseport).orElse(null);  // ✅ Requête directe
```

---

## 🐛 Problème résolu

| Aspect | Avant | Après |
|--------|-------|-------|
| **Recherche visa** | Boucle manuelle sur tous les visas | Requête JPA directe |
| **Chargement relations** | LazyLoading (risque d'erreur) | FETCH EAGER dans la requête |
| **Performance** | N requêtes SQL | 1 requête SQL optimisée |
| **Erreur** | ❌ "Une erreur système" | ✅ Messages explicites |
| **Logs** | Flous | Détaillés avec ✓ markers |

---

## 📊 État de compilation

```
✅ mvn clean compile -q
0 errors, 0 critical issues
```

Les warnings "Print Stack Trace" sont normaux pour le débogage.

---

## ⚠️ Si cela ne fonctionne pas

Si vous voyez toujours une erreur:

1. **Copiez les logs d'erreur** (en rouge dans la console)
2. **Vérifiez votre base:** 
   ```sql
   SELECT * FROM date_visa LIMIT 1;
   \d date_visa  -- Doit afficher: id_demande int
   ```
3. **Relancez:** `mvn clean compile && mvn spring-boot:run`

---

## 📞 Ressources

- 📘 **Guide complet:** `md/TEST_DUPLICATA_OPTIMISE.md`
- 🐛 **Débogage:** `md/DEBUG_DUPLICATA.md`
- 📝 **Script SQL:** `sql/test_duplicata.sql`

---

## ✨ Résultat final

Quand tout fonctionne:
1. ✅ Vous pouvez créer des duplicatas pour des visas valides
2. ✅ Vous voyez les erreurs explicites pour les cas invalides
3. ✅ Les logs montrent exactement ce qui se passe
4. ✅ Pas de "Une erreur système s'est produite" génériques

