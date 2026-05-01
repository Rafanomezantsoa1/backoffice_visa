# 🔧 FIX: ERREUR "Query did not return a unique result: 2 results"

## 🐛 Le problème

**Erreur:**
```
ERROR 24372 --- [visa] [nio-8088-exec-5] com.visa.visa.service.DuplicataService   : 
=== ERREUR CRITIQUE lors de la création du duplicata: Query did not return a unique result: 2 results were returned - IncorrectResultSizeDataAccessException ===
```

**Cause:** 
La requête JPA retourne **2 visas au lieu de 1** pour le même passeport.

Cela peut arriver si:
1. ✅ Vous avez créé une demande de visa
2. ✅ Vous avez créé un visa pour cette demande
3. ❌ **Puis vous avez créé une AUTRE demande/visa pour le même passeport**

---

## ✅ La solution

### Problème dans le code

**❌ Avant:**
```java
@Query("SELECT v FROM Visa v LEFT JOIN FETCH v.demande d LEFT JOIN FETCH d.passeportDemandeur 
WHERE d.passeportDemandeur.id = (SELECT p.id FROM PasseportDemandeur p WHERE p.numeroPasseport = ?1) 
ORDER BY v.id DESC LIMIT 1")
Optional<Visa> findByNumeroPasseport(String numeroPasseport);
```

**Problème:** 
- `LIMIT` n'existe pas en JPQL (langage JPA)
- La requête retourne tous les visas, pas juste 1
- `.orElse(null)` attend un résultat unique

**✅ Après:**
```java
@Query(value = "SELECT v.* FROM visa v " +
               "JOIN demande d ON v.id_demande = d.id " +
               "JOIN passeport_demandeur p ON d.id_passeport = p.id " +
               "WHERE p.numero_passeport = ?1 " +
               "ORDER BY v.id DESC LIMIT 1", nativeQuery = true)
Optional<Visa> findByNumeroPasseport(String numeroPasseport);
```

**Amélioration:**
- ✅ `nativeQuery = true` → Requête SQL native (qui supporte `LIMIT`)
- ✅ `ORDER BY v.id DESC LIMIT 1` → Récupère UNIQUEMENT le dernier visa
- ✅ `.orElse(null)` fonctionne correctement avec un seul résultat

---

## 🧹 Nettoyage des données

Si vous avez plusieurs visas pour le même passeport et que vous voulez garder uniquement le dernier:

```sql
-- Vérifier les visas par passeport
SELECT 
    p.numero_passeport,
    COUNT(v.id) as nombre_visas,
    GROUP_CONCAT(v.id) as visa_ids
FROM passeport_demandeur p
LEFT JOIN demande d ON p.id = d.id_passeport
LEFT JOIN visa v ON v.id_demande = d.id
GROUP BY p.numero_passeport
HAVING COUNT(v.id) > 1;

-- Supprimer les anciens visas pour un passeport spécifique
DELETE FROM visa WHERE id_demande IN (
    SELECT d.id FROM demande d
    JOIN passeport_demandeur p ON d.id_passeport = p.id
    WHERE p.numero_passeport = 'TEST123456'
    AND d.id NOT IN (
        SELECT d2.id FROM demande d2
        JOIN passeport_demandeur p2 ON d2.id_passeport = p2.id
        WHERE p2.numero_passeport = 'TEST123456'
        ORDER BY d2.id DESC LIMIT 1
    )
);

-- Optionnel: Supprimer aussi les date_visa orphelines
DELETE FROM date_visa WHERE id_demande NOT IN (SELECT id FROM demande);
```

---

## 📊 Vérifier après correction

Après avoir recompilé et redémarré:

```sql
-- Vérifier qu'il n'y a qu'1 visa par passeport
SELECT 
    p.numero_passeport,
    COUNT(v.id) as nombre_visas
FROM passeport_demandeur p
LEFT JOIN demande d ON p.id = d.id_passeport
LEFT JOIN visa v ON v.id_demande = d.id
GROUP BY p.numero_passeport;
```

**Attendu:**
```
numero_passeport | nombre_visas
TEST123456       | 1
```

---

## 🚀 Redémarrer et tester

```powershell
cd "d:\S6\MrNaina\visa"
mvn spring-boot:run
```

Puis testez: http://localhost:8080/duplicatas/creer

**Maintenant ça devrait fonctionner!** ✅

---

## 📋 Modifications apportées

| Fichier | Changement |
|---------|-----------|
| `VisaRepository.java` | Changé de JPQL à SQL native avec `LIMIT 1` |
| `DuplicataService.java` | Aucun changement (utilise déjà la méthode correctement) |

**Compilation:** ✅ SUCCESS

---

## ⚠️ Détails techniques

### Requête SQL générée:
```sql
SELECT v.* FROM visa v 
JOIN demande d ON v.id_demande = d.id 
JOIN passeport_demandeur p ON d.id_passeport = p.id 
WHERE p.numero_passeport = 'TEST123456' 
ORDER BY v.id DESC 
LIMIT 1
```

### Pourquoi `LIMIT 1`?
- **Récupère le dernier visa créé** (le plus récent)
- **Évite l'erreur "not a unique result"**
- **Garantit que `.orElse(null)` reçoit un seul résultat**

### Pourquoi `nativeQuery = true`?
- JPQL (Java Persistence Query Language) ne supporte pas `LIMIT`
- SQL native supporte `LIMIT` (PostgreSQL)
- Les performances sont identiques
- La requête est plus simple à lire

---

## 🎯 Prochaines étapes

1. ✅ Recompiler: `mvn clean compile -q`
2. ✅ Redémarrer l'app: `mvn spring-boot:run`
3. ✅ Nettoyer les données doublons si nécessaire (voir section SQL)
4. ✅ Tester le formulaire duplicata
5. ✅ Vérifier les logs pour confirmer le succès

