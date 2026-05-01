create database visa;
\c visa;

-- ================= BASE =================
create table type_visa(
    id serial primary key,
    nom varchar(255) not null
);

create table categorie_visa(
    id serial primary key,
    nom varchar(255) not null
);

create table nationalite(
    id serial primary key,
    libelle varchar(255)
);

create table situation_familiale(
    id serial primary key,
    situation varchar(255)
);

create table statut (
    id serial primary key,
    nom varchar(255) not null
);

create table document (
    id serial primary key,
    nom varchar(255) not null
);

-- ================= DEMANDEUR =================
create table demandeur(
    id serial primary key,
    nom varchar(255),
    prenom varchar(255),
    date_naissance date,
    adresse_mada varchar(255),
    telephone varchar(255),
    email varchar(255),
    sexe varchar(255)
);

create table nationalite_demandeur(
    id serial primary key,
    id_demandeur int references demandeur(id),
    id_nationalite int references nationalite(id)
);

create table situation_familiale_demandeur(
    id serial primary key,
    id_demandeur int references demandeur(id),
    id_situation int references situation_familiale(id),
    date_situation date
);

create table passeport_demandeur(
    id serial primary key,
    numero_passeport varchar(255),
    date_pass date,
    id_demandeur int references demandeur(id)
);

-- ================= DEMANDE =================
create table demande (
    id serial primary key,
    id_passeport int references passeport_demandeur(id),
    id_type_visa int references type_visa(id),
    id_categorie_visa int references categorie_visa(id),
    id_statut int references statut(id)
);

-- ================= VISA =================
create table visa (
    id serial primary key,
    id_demande int references demande(id)
);

create table date_visa (
    id serial primary key,
    date_delivrance date,
    date_expiration date,
    id_demande int references demande(id)
);

create table historique_visa (
    id serial primary key,
    daty date,
    id_statut int references statut(id),
    id_demande int references demande(id)
);

-- ================= DOCUMENT =================
create table visa_document (
    id serial primary key,
    id_demande int references demande(id),
    id_document int references document(id),
    fourni boolean default false
);

create table contrainte_document(
    id serial primary key,
    id_categorie_visa int references categorie_visa(id),
    id_document int references document(id),
    obligatoire boolean default false
);

create table contrainte_document_type_visa(
    id serial primary key,
    id_type_visa int references type_visa(id),
    id_document int references document(id),
    obligatoire boolean default false
);

-- ================= AUTRE =================
create table demande_duplicata (
    id serial primary key,
    id_demande int references demande(id),
    cause varchar(500),
    statut varchar(50),
    date_creation date,
    motif_rejet varchar(500)
);

create table duplicata (
    id serial primary key,
    id_passeport int references passeport_demandeur(id),
    id_visa int references visa(id),
    cause varchar(255)
);

create table duplicata_sans_donnee(
    id serial primary key,
    id_demande int references demande(id),
    id_duplicata int references duplicata(id)
);

create table scan(
    id serial primary key ,
    path_fichier varchar(500),
    id_document int references document(id),
    date_scan date,
    id_demande int references demande(id),
    id_demande_duplicata int references demande_duplicata(id)
);

create table carte_resident(
    id serial primary key , 
    id_demande int references demande(id),
    date_delivrance date ,
    date_expiration date
);

insert into type_visa(nom) values
('Transformable'),
('Non Transformable');

insert into categorie_visa(nom) values
('Travailleur'),
('Investisseur');

insert into nationalite(libelle) values
('Malagasy'),
('Française'),
('Allemande');

insert into situation_familiale(situation) values
('Célibataire'),
('Marié'),
('Divorcé');

insert into statut(nom) values
('Dossier créé'),
('Scanné (en attente)'),
('Délivré'),
('Refusé');

insert into document(nom) values
('2 photos d identite'),
('Demande adresse a mr le ministre'),
('Certificat de residence a madagascar'),
('extrait de casier judicier'),
('Notice de renseignement'),

('Statut de la societe'),
('Extrait d inscription au registre de commerce'),
('carte fiscal'),

('Autorisation emploi delivree a madagascar par le ministre de la fonction publique'),
('attestation d emploi delivre par l employeur');

insert into contrainte_document(id_categorie_visa, id_document, obligatoire) values
(2, 6, true),
(2, 7, true),
(2, 8, true),

(1, 9, true),
(1, 10, true);

insert into contrainte_document_type_visa(id_type_visa, id_document, obligatoire) values
(1, 1, true),
(1, 2, true),
(1, 3, true),
(1, 4, true),
(1, 5, true),
(2, 1, true),
(2, 2, true),
(2, 3, true),
(2, 4, true),
(2, 5, true);

