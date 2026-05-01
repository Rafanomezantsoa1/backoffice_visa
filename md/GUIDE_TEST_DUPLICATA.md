# 🧪 Guide de Test - Système de Validations Duplicata

## 📌 Scénarios de Test

### 📋 Prérequis
Avant de tester, assurez-vous que votre base de données contient:
- ✅ Au moins un passeport avec un visa valide (non expiré)
- ✅ Au moins un passeport avec un visa expiré
- ✅ Les données de test standard

---

## 🧪 TEST 1: Création Réussie de Duplicata

### Données de Test:
```
Passeport: AB123456
Cause: Perte du document original
Visa Status: Valide et non expiré
```

### Étapes:
1. Accédez à: `http://localhost:8080/duplicatas/creer`
2. Saisissez le numéro de passeport: `AB123456`
3. Saisissez la cause: `Perte du document original`
4. Cliquez sur "✅ Créer le Duplicata"

### Résultat Attendu:
```
✅ Page redirigée vers: /duplicatas/liste?success=created
📊 Nouveau duplicata visible dans la liste
📝 Message de succès affiché
```

---

## 🧪 TEST 2: Passeport Introuvable

### Données de Test:
```
Passeport: INVALID999
Cause: N'importe quelle cause
```

### Étapes:
1. Accédez à: `http://localhost:8080/duplicatas/creer`
2. Saisissez: `INVALID999`
3. Saisissez une cause quelconque
4. Cliquez sur "Créer le Duplicata"

### Résultat Attendu:
```
❌ Le formulaire reste affiché
❌ Message d'erreur: "Le numéro de passeport n'existe pas dans le système. 
                      Veuillez vérifier le numéro."
📝 Les données saisies sont conservées
```

---

## 🧪 TEST 3: Aucun Visa Associé

### Données de Test:
```
Passeport: CD789012 (sans visa associé)
Cause: Duplicata nécessaire
```

### Étapes:
1. Accédez à: `http://localhost:8080/duplicatas/creer`
2. Saisissez: `CD789012` (passeport existant mais sans visa)
3. Saisissez: `Duplicata nécessaire`
4. Cliquez sur "Créer le Duplicata"

### Résultat Attendu:
```
❌ Le formulaire reste affiché
❌ Message d'erreur: "Aucun visa n'est associé à ce passeport. 
                      Veuillez d'abord créer une demande de visa."
📝 Les données saisies sont conservées pour correction
```

---

## 🧪 TEST 4: Visa Expiré

### Données de Test:
```
Passeport: EF345678 (avec visa expiré le 2024-01-01)
Cause: Demande de duplicata
Date Actuelle: 2026-04-28 (donc visa expiré)
```

### Étapes:
1. Accédez à: `http://localhost:8080/duplicatas/creer`
2. Saisissez: `EF345678`
3. Saisissez: `Demande de duplicata`
4. Cliquez sur "Créer le Duplicata"

### Résultat Attendu:
```
❌ Le formulaire reste affiché
❌ Message d'erreur: "Le visa a expiré. Vous ne pouvez pas créer un 
                      duplicata pour un visa expiré. Veuillez renouveler 
                      votre visa d'abord."
📝 Les données saisies sont conservées
```

---

## 🧪 TEST 5: Champ Vide - Numéro de Passeport

### Données de Test:
```
Passeport: (vide)
Cause: Une cause quelconque
```

### Étapes:
1. Accédez à: `http://localhost:8080/duplicatas/creer`
2. Laissez le champ "Numéro de Passeport" vide
3. Saisissez une cause
4. Cliquez sur "Créer le Duplicata"

### Résultat Attendu:
```
❌ Validation HTML5 affichée (navigateur)
⚠️ Ou si contourné: message serveur
```

---

## 🧪 TEST 6: Champ Vide - Cause

### Données de Test:
```
Passeport: AB123456
Cause: (vide)
```

### Étapes:
1. Accédez à: `http://localhost:8080/duplicatas/creer`
2. Saisissez: `AB123456`
3. Laissez le champ "Cause" vide
4. Cliquez sur "Créer le Duplicata"

### Résultat Attendu:
```
❌ Message d'erreur affichée: "La cause est requise"
📝 Le numéro de passeport reste dans le formulaire
```

---

## 📊 Tableau Récapitulatif des Codes d'Erreur

| Code Erreur | Message Utilisateur | Cause | Action |
|---|---|---|---|
| `SUCCESS` | ✅ Succès | Toutes les validations passées | Redirection |
| `PASSEPORT_NOT_FOUND` | ❌ Passeport n'existe pas | Numéro invalide/inexistant | Vérifier numéro |
| `VISA_NOT_FOUND` | ❌ Aucun visa associé | Pas de demande visa | Créer visa d'abord |
| `VISA_DATE_MISSING` | ❌ Données date manquantes | Erreur DB | Contacter support |
| `VISA_EXPIRATION_DATE_MISSING` | ❌ Date expiration manquante | Erreur DB | Contacter support |
| `VISA_EXPIRED` | ❌ Visa expiré | dateExp <= today | Renouveler visa |
| `ERROR` | ❌ Erreur système | Exception non gérée | Réessayer/support |

---

## 🔍 Vérification en Base de Données

### Pour trouver un passeport de test:
```sql
SELECT * FROM passeport_demandeur 
LIMIT 5;
```

### Pour trouver les visas associés:
```sql
SELECT 
    pd.numero_passeport,
    d.id as demande_id,
    v.id as visa_id,
    dv.date_expiration
FROM passeport_demandeur pd
JOIN demande d ON pd.id = d.id_passeport
LEFT JOIN visa v ON d.id = v.id_demande
LEFT JOIN date_visa dv ON d.id = dv.id_demande
WHERE pd.numero_passeport = 'AB123456';
```

### Pour identifier les visas expirés:
```sql
SELECT 
    pd.numero_passeport,
    dv.date_expiration,
    CURDATE() as today,
    CASE 
        WHEN dv.date_expiration <= CURDATE() THEN 'EXPIRÉ'
        ELSE 'VALIDE'
    END as status
FROM passeport_demandeur pd
JOIN demande d ON pd.id = d.id_passeport
LEFT JOIN date_visa dv ON d.id = dv.id_demande
ORDER BY dv.date_expiration DESC;
```

---

## 📈 Performance

### Temps de réponse attendu:
- ✅ Validation réussie: < 500ms
- ✅ Erreur basique (passeport non trouvé): < 300ms
- ✅ Erreur visa expiré: < 400ms

### Requêtes de base de données effectuées:
```
1. SELECT * FROM passeport_demandeur WHERE numero_passeport = ?
2. SELECT * FROM visa JOIN demande WHERE demande.id_passeport = ?
3. SELECT * FROM date_visa WHERE id_demande = ?
4. INSERT INTO duplicata (...)   [si succès]
```

---

## 🛡️ Validations de Sécurité

### Protection contre:
- ✅ **SQL Injection**: Utilisation de paramètres JPA (pas de concaténation)
- ✅ **Null Pointer Exception**: Vérifications `== null` et `Optional`
- ✅ **Attaque par validation**: Messages génériques pour certains cas
- ✅ **CSRF**: Utilisation standard Spring MVC

### Données Sensibles:
- ✅ Numéro de passeport: Visible (non sensible dans ce contexte)
- ✅ Visa: Pas d'exposition de données personnelles
- ✅ Logs: Informations complètes mais sécurisées côté serveur

---

## 📝 Logs de Test

### Dans les logs serveur, vous devriez voir:

**Pour un succès:**
```
INFO: Duplicata créé avec succès pour le passeport: AB123456
```

**Pour un passeport manquant:**
```
WARNING: Passeport non trouvé avec le numéro: INVALID999
```

**Pour un visa expiré:**
```
WARNING: Le visa est expiré pour le passeport: EF345678. 
         Date d'expiration: 2024-01-01
```

---

## ✅ Checklist de Test Complet

- [ ] Test 1: Création réussie
- [ ] Test 2: Passeport introuvable
- [ ] Test 3: Aucun visa associé
- [ ] Test 4: Visa expiré
- [ ] Test 5: Passeport vide
- [ ] Test 6: Cause vide
- [ ] Vérifier que les duplicatas sont visibles dans `/duplicatas/liste`
- [ ] Vérifier que les détails du duplicata sont affichés correctement
- [ ] Vérifier les logs du serveur pour les messages d'erreur
- [ ] Tester avec navigateur Firefox/Chrome/Edge
- [ ] Tester avec plusieurs types de données

