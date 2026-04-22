-- Script pour réinitialiser complètement la base de données visa
-- À exécuter dans psql ou un client PostgreSQL

-- 1. Supprimer la base de données existante (si elle existe)
DROP DATABASE IF EXISTS visa;

-- 2. Recréer la base de données
CREATE DATABASE visa;

-- 3. Se connecter à la nouvelle base et exécuter le schéma
-- Vous pouvez exécuter ceci avec : psql -U postgres -d visa -f base.sql
