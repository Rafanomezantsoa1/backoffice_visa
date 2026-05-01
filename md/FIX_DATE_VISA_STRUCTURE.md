# 🔧 Guide de Correction - Structure de date_visa

## 🚨 Problème Identifié

Votre table `date_visa` a une colonne `id_visa`, mais le code Java attend `id_demande`.

### Structure Actuelle (INCORRECTE)
```sql
CREATE TABLE date_visa (
    id serial primary key,
    date_delivrance date,
    date_expiration date,
    id_visa int references visa(id)  ❌ MAUVAIS
);
```

### Structure Attendue (CORRECTE)
```sql
CREATE TABLE date_visa (
    id serial primary key,
    date_delivrance date,
    date_expiration date,
    id_demande int references demande(id)  ✅ BON
);
```

---

## 🔨 Solution : Réinitialiser la Base

### Option A : Supprimer et Recréer (Recommandé pour développement)

**1. Ouvrez PostgreSQL :**
```bash
psql -U postgres -d visa
```

**2. Exécutez le script de correction :**
```sql
-- Copier-coller tout le contenu du fichier:
-- sql/fix_date_visa_schema.sql
```

OU exécutez directement :
```bash
psql -U postgres -d visa -f "d:\S6\MrNaina\visa\sql\fix_date_visa_schema.sql"
```

**3. Recréez les données :**
```bash
psql -U postgres -d visa -f "d:\S6\MrNaina\visa\sql\data.sql"
```

### Option B : Supprimer et Recréer Complètement

Si vous voulez une reset complète :

```bash
-- 1. Connectez-vous à PostgreSQL
psql -U postgres

-- 2. Supprimez la base
DROP DATABASE IF EXISTS visa;

-- 3. Recréez-la
CREATE DATABASE visa;

-- 4. Remplissez-la avec le nouveau schéma
psql -U postgres -d visa -f "d:\S6\MrNaina\visa\sql\data.sql"
```

---

## ✅ Vérification

Après correction, vérifiez la structure :

```sql
-- Connectez-vous à la base
psql -U postgres -d visa

-- Vérifiez la structure de date_visa
\d date_visa

-- Résultat attendu :
-- Table "public.date_visa"
--  Column      | Type | Collation | Nullable | Default
-- ---------------+------+-----------+----------+---------
--  id            | integer | | not null | nextval...
--  date_delivrance | date | | |
--  date_expiration | date | | |
--  id_demande    | integer | | | ✅ IMPORTANT!

-- Vérifiez qu'il n'y a pas de id_visa
SELECT * FROM information_schema.columns WHERE table_name = 'date_visa';
```

---

## 🎯 Après Correction

Vous pouvez :
1. ✅ Créer une nouvelle demande de visa
2. ✅ Remplir le formulaire avec dates de délivrance et expiration
3. ✅ Les données s'inséreront correctement dans `date_visa`

---

## 📝 Résumé des Changements Effectués

| Fichier | Changement |
|---------|-----------|
| **data.sql** | ✅ Corrigé : `id_visa` → `id_demande` dans date_visa |
| **data.sql** | ✅ Corrigé : `id_visa` → `id_demande` dans historique_visa |
| **fix_date_visa_schema.sql** | ✅ Créé : Script de migration automatique |

---

## ⚠️ Important

Cette correction affecte :
- ✅ Table `date_visa` - Relations corrigées
- ✅ Table `historique_visa` - Relations corrigées
- ✅ Code Java `ListeDemandesService.java` - Déjà adapté
- ✅ JSP `valider-demande.jsp` - Déjà créé

---

## 🚀 Prochaines Étapes

1. Exécutez le script `fix_date_visa_schema.sql`
2. Vérifiez la structure avec `\d date_visa`
3. Relancez l'application Spring
4. Testez la création d'une nouvelle demande

---

**Créé:** 28 Avril 2026  
**Statut:** ✅ Prêt à appliquer  

