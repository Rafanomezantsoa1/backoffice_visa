-- ============================================================
-- TABLE: demande_duplicata
-- ============================================================
-- Table pour les demandes de duplicata en attente d'approbation

CREATE TABLE demande_duplicata (
    id serial primary key,
    id_passeport int references passeport_demandeur(id),
    cause varchar(255),
    statut varchar(50), -- "En attente", "Approuvée", "Rejetée"
    date_creation date,
    motif_rejet varchar(500)
);

-- Index pour recherche rapide par statut
CREATE INDEX idx_demande_duplicata_statut ON demande_duplicata(statut);

-- Index pour recherche par passeport
CREATE INDEX idx_demande_duplicata_passeport ON demande_duplicata(id_passeport);

-- Insérer des exemples (optionnel)
-- INSERT INTO demande_duplicata (id_passeport, cause, statut, date_creation) 
-- VALUES (1, 'Perte du visa', 'En attente', CURRENT_DATE);
