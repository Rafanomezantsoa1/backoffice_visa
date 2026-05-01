# 🎯 GUIDE VISUEL: Corriger l'erreur "not a unique result"

## Étape 1: Voir le problème

### Dans PostgreSQL, exécutez:

```sql
SELECT 
    p.numero_passeport,
    COUNT(v.id) as nombre_visas
FROM passeport_demandeur p
LEFT JOIN demande d ON p.id = d.id_passeport
LEFT JOIN visa v ON v.id_demande = d.id
GROUP BY p.numero_passeport
HAVING COUNT(v.id) > 1;
```

### Résultat problématique:

```
 numero_passeport | nombre_visas
------------------+--------------
 TEST123456       | 2            ❌ PROBLÈME: 2 visas!
```

---

## Étape 2: Nettoyer

### Exécutez ce script:

```sql
-- Supprimer tous les duplicatas
DELETE FROM duplicata;

-- Supprimer les demandes doublons (garder que la dernière)
DELETE FROM demande 
WHERE id NOT IN (
    SELECT MAX(id) FROM demande
    GROUP BY id_passeport
);
```

### Résultat après nettoyage:

```
 numero_passeport | nombre_visas
------------------+--------------
 TEST123456       | 1            ✅ OK: 1 visa seul
```

---

## Étape 3: Redémarrer l'application

```powershell
# Terminal PowerShell
cd "d:\S6\MrNaina\visa"
mvn spring-boot:run
```

Vous devriez voir:
```
Started VisaApplication in X.XXX seconds
```

---

## Étape 4: Tester dans le navigateur

1. Ouvrir: **http://localhost:8080/duplicatas/creer**

2. Remplir le formulaire:
   ```
   Numéro de passeport: TEST123456
   Cause: Test de correction
   ```

3. Cliquer: **"Créer Duplicata"**

### Résultat attendu:

- ✅ Redirection vers la liste
- ✅ Duplicata visible
- ✅ Pas d'erreur "Une erreur système"

---

## Étape 5: Vérifier dans les logs

Dans la console où `mvn spring-boot:run` s'exécute, vous devriez voir:

```
=== Début création duplicata pour passeport: TEST123456 ===
✓ Passeport trouvé: ID=1
✓ Visa trouvé: ID=1 pour la demande: ID=1      ← ✅ 1 SEUL visa!
✓ DateVisa trouvée: ID=1
Date d'expiration: 2027-04-28, Aujourd'hui: 2026-04-28
✓✓✓ Duplicata créé avec succès pour le passeport: TEST123456, ID duplicata: 1
```

---

## ⚡ Résumé rapide

| Étape | Action | Résultat |
|-------|--------|---------|
| 1 | Vérifier les doublons SQL | ❌ 2 visas |
| 2 | Exécuter cleanup_simple.sql | ✅ 1 visa |
| 3 | Redémarrer mvn spring-boot:run | ✅ App OK |
| 4 | Tester le formulaire | ✅ Succès |
| 5 | Vérifier les logs | ✅ Pas d'erreur |

---

## 🔧 Ce qui a changé dans le code

**Fichier: `VisaRepository.java`**

```java
// AVANT (retourne plusieurs résultats):
@Query("SELECT v FROM Visa v ... WHERE d.passeportDemandeur.id = ...")

// APRÈS (retourne 1 résultat avec LIMIT):
@Query(value = "... ORDER BY v.id DESC LIMIT 1", nativeQuery = true)
```

---

## ✨ Après correction

Vous pourrez:
- ✅ Créer des duplicatas sans erreur
- ✅ Voir les messages d'erreur explicites (passeport inexistant, visa expiré, etc.)
- ✅ Les logs montreront exactement ce qui se passe
- ✅ Pas plus de "Une erreur système s'est produite"

---

**Temps estimé: 10-15 minutes**

**Difficultés? Consultez les autres guides de débogage** 📚

