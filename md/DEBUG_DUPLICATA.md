# 🐛 GUIDE DE DÉBOGAGE - ERREUR DUPLICATA

## Le problème que vous rencontrez

Vous voyez: **"❌ Une erreur système s'est produite. Veuillez réessayer plus tard."**

Même si le passeport existe et le visa n'est pas expiré.

---

## Ce qui a été corrigé

### Problème 1: LazyLoading des relations JPA
**❌ Ancien code:**
```java
List<Visa> allVisas = visaRepository.findAll();
for (Visa v : allVisas) {
    if (v.getDemande() != null) {  // ⚠️ Peut échouer!
        // Accès à demande.passeportDemandeur
    }
}
```

**Problème:** Quand on accède à `v.getDemande()`, JPA essaie de charger la relation en lazy loading. Si la session est fermée ou les relations mal configurées, cela lance une exception.

**✅ Nouveau code:**
```java
Visa visa = visaRepository.findByNumeroPasseport(numeroPasseport).orElse(null);
```

**Amélioration:** La requête JPA inclut `LEFT JOIN FETCH` qui charge les relations immédiatement.

---

## Requête JPA optimisée

Dans `VisaRepository`:
```java
@Query("SELECT DISTINCT v FROM Visa v " +
       "LEFT JOIN FETCH v.demande d " +
       "LEFT JOIN FETCH d.passeportDemandeur " +
       "WHERE d.passeportDemandeur.id = " +
       "(SELECT p.id FROM PasseportDemandeur p WHERE p.numeroPasseport = ?1)")
Optional<Visa> findByNumeroPasseport(String numeroPasseport);
```

**Traduction SQL:**
```sql
SELECT DISTINCT v.* FROM visa v
LEFT JOIN FETCH demande d ON v.id_demande = d.id
LEFT JOIN FETCH passeport_demandeur p ON d.id_passeport = p.id
WHERE p.numero_passeport = 'TEST123456'
```

---

## Vérification: Est-ce que votre base est correcte?

Exécutez ces requêtes SQL:

```sql
-- 1. Vérifier la structure des tables
\d visa
\d demande
\d passeport_demandeur
\d date_visa

-- Attendu pour date_visa:
--   id_demande int references demande(id)  ✅

-- 2. Vérifier les données
SELECT 
    p.numero_passeport,
    d.id as demande_id,
    v.id as visa_id,
    dv.id_demande,
    dv.date_expiration
FROM passeport_demandeur p
LEFT JOIN demande d ON p.id = d.id_passeport
LEFT JOIN visa v ON v.id_demande = d.id
LEFT JOIN date_visa dv ON dv.id_demande = d.id
WHERE p.numero_passeport = 'TEST123456';

-- Attendu:
-- numero_passeport | demande_id | visa_id | id_demande | date_expiration
-- TEST123456       | 1          | 1       | 1          | 2027-04-28
```

---

## Si cela ne fonctionne toujours pas

### Étape 1: Vérifier les logs

Quand vous cliquez sur "Créer Duplicata", regardez la console Spring Boot. Vous devriez voir:

```
=== Début création duplicata pour passeport: TEST123456 ===
✓ Passeport trouvé: ID=1
✓ Visa trouvé: ID=1 pour la demande: ID=1
✓ DateVisa trouvée: ID=1
Date d'expiration: 2027-04-28, Aujourd'hui: 2026-04-28
✓✓✓ Duplicata créé avec succès pour le passeport: TEST123456, ID duplicata: 1
```

### Étape 2: Si vous voyez une exception

Regardez le message d'erreur **exacte** en rouge. Par exemple:
- `LazyInitializationException` → Problème de relations JPA
- `SQLException` → Problème de structure base de données
- `NullPointerException` → Une valeur attendue est null

### Étape 3: Envoyez-moi les premiers logs d'erreur

Si vous voyez une exception, copiez-collez la **stacktrace** (les premières 20 lignes de rouge), je pourrai corriger le problème précis.

---

## Raccourci pour réinitialiser

Si vous avez des problèmes de données, exécutez:

```sql
-- Nettoyer les anciens duplicatas
DELETE FROM duplicata;

-- Récréer les données de test
INSERT INTO demandeur (nom, prenom, date_naissance, adresse_mada, telephone, email, sexe) 
VALUES ('Test', 'User', '1990-01-15', 'Rue Test', '0320000000', 'test@test.com', 'M')
ON CONFLICT DO NOTHING;

INSERT INTO passeport_demandeur (numero_passeport, date_pass, id_demandeur)
VALUES ('P12345678', '2020-01-01', (SELECT id FROM demandeur WHERE nom = 'Test' LIMIT 1))
ON CONFLICT DO NOTHING;

INSERT INTO demande (id_passeport, id_type_visa, id_categorie_visa, id_statut)
SELECT 
    (SELECT id FROM passeport_demandeur WHERE numero_passeport = 'P12345678' LIMIT 1),
    1, 1, 3
WHERE NOT EXISTS (SELECT 1 FROM demande WHERE id_passeport = (SELECT id FROM passeport_demandeur WHERE numero_passeport = 'P12345678' LIMIT 1));

INSERT INTO visa (id_demande)
SELECT (SELECT id FROM demande WHERE id_passeport = (SELECT id FROM passeport_demandeur WHERE numero_passeport = 'P12345678' LIMIT 1) LIMIT 1)
WHERE NOT EXISTS (SELECT 1 FROM visa WHERE id_demande = (SELECT id FROM demande WHERE id_passeport = (SELECT id FROM passeport_demandeur WHERE numero_passeport = 'P12345678' LIMIT 1) LIMIT 1));

INSERT INTO date_visa (id_demande, date_delivrance, date_expiration)
SELECT 
    (SELECT id FROM demande WHERE id_passeport = (SELECT id FROM passeport_demandeur WHERE numero_passeport = 'P12345678' LIMIT 1) LIMIT 1),
    CURRENT_DATE,
    CURRENT_DATE + interval '1 year'
WHERE NOT EXISTS (SELECT 1 FROM date_visa WHERE id_demande = (SELECT id FROM demande WHERE id_passeport = (SELECT id FROM passeport_demandeur WHERE numero_passeport = 'P12345678' LIMIT 1) LIMIT 1));

-- Vérifier
SELECT * FROM duplicata;
```

---

## Résumé des changements

| Fichier | Changement |
|---------|-----------|
| `VisaRepository.java` | ✅ Ajout méthode `findByNumeroPasseport()` avec `LEFT JOIN FETCH` |
| `DuplicataService.java` | ✅ Utilisation de la nouvelle méthode (plus simple et robuste) |
| Compilation | ✅ `mvn clean compile` réussie |

---

**Prochaine étape:** 
1. Redémarrez l'application (`mvn spring-boot:run`)
2. Testez avec le formulaire duplicata
3. Si toujours une erreur, copiez-collez les logs ici
