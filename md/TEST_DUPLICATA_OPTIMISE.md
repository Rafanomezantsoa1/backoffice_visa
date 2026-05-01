# 🔍 DIAGNOSTIC ET TEST DU DUPLICATA

## Étape 1: Préparer les données de test

Exécutez ce script SQL dans PostgreSQL:

```sql
-- Réinitialiser les données existantes
DELETE FROM duplicata;
DELETE FROM date_visa;
DELETE FROM historique_visa;
DELETE FROM visa;
DELETE FROM visa_document;
DELETE FROM demande;
DELETE FROM passeport_demandeur;
DELETE FROM demandeur;

-- Insérer un demandeur de test
INSERT INTO demandeur (nom, prenom, date_naissance, adresse_mada, telephone, email, sexe) 
VALUES ('Dupont', 'Jean', '1990-01-15', '123 Rue de Test', '0320123456', 'jean@test.com', 'M');

-- Insérer un passeport de test
INSERT INTO passeport_demandeur (numero_passeport, date_pass, id_demandeur)
VALUES ('TEST123456', '2020-01-01', 1);

-- Créer une demande avec ce passeport (status "Délivré" = id 3)
INSERT INTO demande (id_passeport, id_type_visa, id_categorie_visa, id_statut)
VALUES (1, 1, 1, 3);

-- Créer un visa pour cette demande
INSERT INTO visa (id_demande)
VALUES (1);

-- Ajouter les dates du visa (expiration dans le futur: +1 an)
INSERT INTO date_visa (id_demande, date_delivrance, date_expiration)
VALUES (1, CURRENT_DATE, CURRENT_DATE + interval '1 year');

-- Vérifier les données
SELECT 'VÉRIFICATION' as info;
SELECT * FROM passeport_demandeur WHERE numero_passeport = 'TEST123456';
SELECT * FROM demande WHERE id = 1;
SELECT * FROM visa WHERE id_demande = 1;
SELECT * FROM date_visa WHERE id_demande = 1;
```

## Étape 2: Redémarrer l'application

```powershell
cd "d:\S6\MrNaina\visa"
mvn spring-boot:run
```

## Étape 3: Tester le formulaire de duplicata

1. Ouvrez: http://localhost:8080/duplicatas/creer
2. Entrez:
   - **Numéro de passeport:** TEST123456
   - **Cause:** Test de duplicata
3. Cliquez sur "Créer Duplicata"

## Attendu:
✅ Succès → Redirection vers la liste des duplicatas
❌ Erreur → Message expliquant le problème

## Étape 4: Consulter les logs

Cherchez dans la console de démarrage les lignes comme:
```
=== Début création duplicata pour passeport: TEST123456 ===
✓ Passeport trouvé: ID=1
✓ Visa trouvé: ID=1 pour la demande: ID=1
✓ DateVisa trouvée: ID=1
Date d'expiration: 2027-04-28, Aujourd'hui: 2026-04-28
✓✓✓ Duplicata créé avec succès pour le passeport: TEST123456, ID duplicata: 1
```

## Étape 5: Tester les cas d'erreur

### Cas 1: Passeport inexistant
- Numéro de passeport: INEXISTANT
- **Attendu:** ❌ Le numéro de passeport n'existe pas

### Cas 2: Visa expiré
Exécutez d'abord:
```sql
UPDATE date_visa SET date_expiration = CURRENT_DATE - interval '1 day' WHERE id = 1;
```
Puis testez avec TEST123456
- **Attendu:** ❌ Le visa a expiré

### Cas 3: Dates manquantes
```sql
DELETE FROM date_visa WHERE id = 1;
```
Puis testez avec TEST123456
- **Attendu:** ❌ Les informations de date du visa sont manquantes

## Différences clés dans le code optimisé:

### ✅ Avant (problématique):
```java
List<Visa> allVisas = visaRepository.findAll();  // ❌ LazyLoading
for (Visa v : allVisas) {
    if (v.getDemande() != null) {  // ❌ Peut échouer
        // ...
    }
}
```

### ✅ Après (optimisé):
```java
Visa visa = visaRepository.findByNumeroPasseport(numeroPasseport)
    .orElse(null);  // ✅ Requête directe avec FETCH
```

**Avantages:**
- ✅ Pas de boucle manuelle
- ✅ Fetch EAGER dans la requête JPA
- ✅ Pas de LazyLoading error
- ✅ Plus performant (une seule requête SQL)
- ✅ Code plus lisible

---

**Si vous avez toujours une erreur "Une erreur système s'est produite":**
1. Consultez les logs
2. Envoyez-moi la **première ligne d'erreur** en rouge dans les logs
3. Je pourrai corriger le problème précis
