-- CATEGORIES
insert into categorie_visa (nom) values
('travailleur'),
('investisseur');

-- TYPES VISA
insert into type_visa (nom) values
('Transformable'),
('Non-transformable');

-- PERSONNES
insert into etat_civile (nom, prenom, date_naissance, nationalite, numero_passport, adresse) values
('Rakoto', 'Aina', '2000-05-10', 'Malagasy', 'P123456789', 'Antananarivo'),
('Smith', 'John', '1995-08-20', 'Américaine', 'P987654321', 'New York'),
('Dupont', 'Marie', '1998-03-15', 'Française', 'P456789123', 'Paris'),
('Andrianina', 'Hery', '1992-11-05', 'Malagasy', 'P111222333', 'Fianarantsoa'),
('Brown', 'Lisa', '1999-07-12', 'Canadienne', 'P444555666', 'Toronto');

-- VISA (type = Transformable / Non-transformable)
insert into visa (id_etat_civile, id_type_visa) values
(1, 1), 
(2, 1), 
(3, 1),
(4, 1),
(5, 1);

-- DATES VISA
insert into date_visa (date_delivrance, date_expiration, id_visa) values
('2025-01-01', '2025-06-01', 1),
('2025-02-01', '2026-02-01', 2),
('2025-03-01', '2025-12-01', 3),
('2025-04-01', '2025-10-01', 4),
('2025-05-01', '2026-05-01', 5);

-- STATUTS
insert into statut (nom) values
('en attente'),
('accepté'),
('refusé');

-- HISTORIQUE
insert into historique_visa (daty, id_date_visa, id_statut) values
('2024-12-20', 1, 1),
('2024-12-25', 1, 2),

('2025-01-15', 2, 1),
('2025-01-20', 2, 2),

('2025-02-10', 3, 1),
('2025-02-15', 3, 3),

('2025-03-10', 4, 1),
('2025-03-15', 4, 2),

('2025-04-10', 5, 1);

-- CARTE RESIDENT (souvent pour transformable)
insert into carte_resident (numero, id_visa) values
('CR123456', 1),
('CR789456', 3),
('CR456123', 5);

-- DOCUMENTS
insert into document (nom) values
('Photo'),
('Passeport'),
('Justificatif de domicile'),
('Contrat de travail'),
('Preuve d investissement');

-- VISA DOCUMENT (cases à cocher)
insert into visa_document (id_visa, id_document, fourni) values
-- Visa 1
(1, 1, true),
(1, 2, true),
(1, 3, true),
(1, 4, true),
(1, 5, false),

-- Visa 2
(2, 1, true),
(2, 2, true),
(2, 3, false),
(2, 4, false),
(2, 5, false),

-- Visa 3
(3, 1, true),
(3, 2, true),
(3, 3, true),
(3, 4, false),
(3, 5, true),

-- Visa 4
(4, 1, false),
(4, 2, true),
(4, 3, false),
(4, 4, false),
(4, 5, false),

-- Visa 5
(5, 1, true),
(5, 2, true),
(5, 3, true),
(5, 4, true),
(5, 5, true);