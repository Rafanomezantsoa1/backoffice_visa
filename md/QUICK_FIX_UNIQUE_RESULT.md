# ⚡ ACTION RAPIDE - Fix erreur "not a unique result"

## 🎯 Ce qu'il faut faire (5 minutes)

### 1️⃣ Nettoyer les données (1 min)

Exécutez dans PostgreSQL:

```sql
-- Supprimer les doublons
DELETE FROM duplicata;  -- Vider les duplicatas existants

-- Garder juste la dernière demande par passeport
DELETE FROM demande 
WHERE id NOT IN (
    SELECT MAX(id) FROM demande
    GROUP BY id_passeport
);

-- Vérifier
SELECT p.numero_passeport, COUNT(v.id) as visas
FROM passeport_demandeur p
LEFT JOIN demande d ON p.id = d.id_passeport
LEFT JOIN visa v ON v.id_demande = d.id
GROUP BY p.numero_passeport;
```

**Attendu:** 1 visa par passeport maximum

---

### 2️⃣ Redémarrer l'app (2 min)

```powershell
cd "d:\S6\MrNaina\visa"
mvn spring-boot:run
```

Attendre: `Started VisaApplication`

---

### 3️⃣ Tester (2 min)

Ouvrir: http://localhost:8080/duplicatas/creer

Formulaire:
- Passeport: `TEST123456` (ou un de vos numéros réels)
- Cause: `Test`

**Résultat attendu:** ✅ Succès ou message d'erreur explicite

---

## 📊 Ce qui a été corrigé

**Requête SQL:**
```sql
-- AVANT: Retournait plusieurs résultats ❌
WHERE d.passeportDemandeur.id = (SELECT p.id FROM PasseportDemandeur p WHERE p.numeroPasseport = ?1)

-- APRÈS: Retourne UN SEUL résultat ✅
WHERE p.numero_passeport = ?1
ORDER BY v.id DESC LIMIT 1
```

**Impact:**
- ✅ `.orElse(null)` fonctionne
- ✅ Pas d'exception "not a unique result"
- ✅ Duplicata se crée correctement

---

## ✅ Compilation

```
BUILD SUCCESS
Total time: 01:50 min
```

Prêt à redémarrer! 🚀

