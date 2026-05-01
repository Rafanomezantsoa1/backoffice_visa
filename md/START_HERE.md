# ⚡ START HERE: Correction rapide en 10 minutes

## 🚨 Le problème

```
ERROR: Query did not return a unique result: 2 results were returned
```

**Cause:** Vous avez 2 visas pour le même passeport dans votre base de données.

---

## ✅ La solution en 3 étapes

### Step 1: Nettoyer (2 minutes)

Dans PostgreSQL, exécutez:

```sql
DELETE FROM duplicata;
DELETE FROM demande WHERE id NOT IN (SELECT MAX(id) FROM demande GROUP BY id_passeport);
```

**Qu'est-ce que c'est?**
- Supprime les anciens duplicatas
- Garde 1 demande par passeport (la plus récente)

---

### Step 2: Redémarrer (3 minutes)

```powershell
# Terminal PowerShell
cd "d:\S6\MrNaina\visa"
mvn spring-boot:run
```

Attendre le message: `Started VisaApplication in X.XXX seconds`

---

### Step 3: Tester (5 minutes)

1. Ouvrir: **http://localhost:8080/duplicatas/creer**

2. Remplir:
   ```
   Numéro de passeport: TEST123456
   Cause: Test de correction
   ```

3. Cliquer: **"Créer Duplicata"**

4. **Résultat attendu:**
   - ✅ Redirection vers liste
   - ✅ Duplicata visible
   - ✅ Pas d'erreur

---

## 🔍 Vérifier les logs

Dans la console, vous devriez voir:

```
=== Début création duplicata pour passeport: TEST123456 ===
✓ Passeport trouvé: ID=1
✓ Visa trouvé: ID=1 pour la demande: ID=1
✓ DateVisa trouvée: ID=1
Date d'expiration: 2027-04-28, Aujourd'hui: 2026-04-28
✓✓✓ Duplicata créé avec succès pour le passeport: TEST123456, ID duplicata: 1
```

Si vous voyez cela → **✅ SUCCÈS!**

---

## 🔧 Ce qui a changé

**1 fichier modifié:** `VisaRepository.java`

De JPQL (retourne plusieurs résultats):
```java
@Query("SELECT v FROM Visa v ... WHERE ...")
```

À SQL Native (retourne 1 résultat):
```java
@Query(value = "... LIMIT 1", nativeQuery = true)
```

**Impact:** Duplicata fonctionne! 🎉

---

## 📚 Pour en savoir plus

- **5 min:** `md/QUICK_FIX_UNIQUE_RESULT.md`
- **10 min:** `md/RESUME_FINAL_CORRECTION.md`
- **15 min:** `md/GUIDE_VISUEL_FIX.md`
- **30 min:** `md/DEBUG_DUPLICATA.md` (débogage complet)

---

## ⚠️ Si ça ne marche pas

1. **Vérifier SQL:** 
   ```sql
   SELECT p.numero_passeport, COUNT(v.id) as visas
   FROM passeport_demandeur p
   LEFT JOIN demande d ON p.id = d.id_passeport
   LEFT JOIN visa v ON v.id_demande = d.id
   GROUP BY p.numero_passeport;
   ```
   Doit afficher: 1 visa par passeport

2. **Vérifier compilation:**
   ```powershell
   mvn clean compile -q
   ```
   Doit afficher: BUILD SUCCESS

3. **Copiez les logs d'erreur** et consultez `md/DEBUG_DUPLICATA.md`

---

## 🎯 Résumé

| Étape | Temps | Action |
|-------|-------|--------|
| 1 | 2 min | Exécuter SQL cleanup |
| 2 | 3 min | Redémarrer app |
| 3 | 5 min | Tester duplicata |
| **Total** | **~10 min** | ✅ Terminé! |

---

**Status:** 🟢 Ready to go!

Maintenant → [Lancer maintenance](QUICK_FIX_UNIQUE_RESULT.md)

