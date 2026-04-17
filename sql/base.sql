create database visa;
\c visa;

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

create table situation_familiale_demandeur(
    id serial primary key,
    id_situation int references situation_familiale(id),
    date_situation date,
    id_demandeur int references demandeur(id)
);

create table passeport_demandeur(
    id serial primary key,
    numero_passeport varchar(255),
    id_demandeur int references demandeur(id),
    date_pass date
);

create table demandeur(
    id serial primary key,
    nom varchar(255) ,
    prenom varchar(255) ,
    date_naissance date ,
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

create table visa (
    id serial primary key,
    id_passeport int references passeport_demandeur(id),
    id_type_visa int references type_visa(id),
    id_categorie_visa int references categorie_visa(id)
);

create table date_visa (
    id serial primary key,
    date_delivrance date,
    date_expiration date,
    id_visa int references visa(id)
);

create table statut (
    id serial primary key,
    nom varchar(255) not null --dossier crée, scanné (en attente), delivré , refusé  
);

create table historique_visa (
    id serial primary key,
    daty date,
    id_statut int references statut(id)
);

create table carte_resident (
    id serial primary key,
    numero varchar(255) not null,
    id_visa int references visa(id)
);

create table document (
    id serial primary key,
    nom varchar(255) not null
);

create table visa_document (
    id serial primary key,
    id_visa int references visa(id),
    id_document int references document(id),
    fourni boolean default false
);

create table contrainte_document(
    id serial primary key,
    id_categorie_visa int references categorie_visa(id),
    id_document int references document(id),
    obligatoire boolean default false
);


-- (document misy obligatoire ou tsia
-- + misy statut dossier crée 

