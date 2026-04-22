-- Ajouter la colonne id_statut à la table demande si elle n'existe pas
ALTER TABLE demande
ADD COLUMN IF NOT EXISTS id_statut INT REFERENCES statut(id);

-- Vous pouvez maintenant relancer votre application Spring Boot
