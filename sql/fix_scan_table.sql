-- Supprimer la table scan existante
DROP TABLE IF EXISTS scan CASCADE;

-- Recréer la table avec une colonne path_fichier plus grande
CREATE TABLE scan(
    id serial primary key,
    path_fichier varchar(500),
    id_document int references document(id),
    date_scan date,
    id_demande int references demande(id),
    id_demande_duplicata int references demande_duplicata(id)
);
