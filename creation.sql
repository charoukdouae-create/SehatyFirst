
DROP DATABASE IF EXISTS sehaty;
CREATE DATABASE sehaty CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sehaty;
SET SQL_SAFE_UPDATES = 0;

CREATE TABLE utilisateur (
  id_utilisateur INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(60) NOT NULL,
  prenom VARCHAR(60) NOT NULL,
  email VARCHAR(120) NOT NULL UNIQUE,
  mot_de_passe VARCHAR(255) NOT NULL,
  telephone VARCHAR(20),
  role ENUM('patient','medecin','admin') NOT NULL
) ENGINE=InnoDB;

CREATE TABLE specialite (
  id_specialite INT AUTO_INCREMENT PRIMARY KEY,
  nom_specialite VARCHAR(120) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE quartier (
  id_quartier INT AUTO_INCREMENT PRIMARY KEY,
  nom_quartier VARCHAR(80) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE patient (
  id_patient INT AUTO_INCREMENT PRIMARY KEY,
  date_naissance DATE,
  sexe ENUM('F','M'),
  adresse VARCHAR(200),
  id_utilisateur INT NOT NULL UNIQUE,
  FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur) ON DELETE CASCADE
) ENGINE=InnoDB;


CREATE TABLE medecin (
  id_medecin INT AUTO_INCREMENT PRIMARY KEY,
  nom_medecin VARCHAR(120) NULL,
  nom_cabinet VARCHAR(100),
  adresse_cabinet VARCHAR(200),
  description TEXT,
  tarif DECIMAL(8,2),
  telephone VARCHAR(100),
  statut_validation ENUM('en_attente','valide','refuse') NOT NULL DEFAULT 'en_attente',
  accepte_rdv BOOLEAN NOT NULL DEFAULT FALSE,
  est_test BOOLEAN NOT NULL DEFAULT FALSE,
  id_utilisateur INT NULL UNIQUE,
  id_specialite INT NOT NULL,
  id_quartier INT NULL,
  FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur) ON DELETE CASCADE,
  FOREIGN KEY (id_specialite) REFERENCES specialite(id_specialite),
  FOREIGN KEY (id_quartier) REFERENCES quartier(id_quartier)
) ENGINE=InnoDB;

CREATE TABLE disponibilite (
  id_dispo INT AUTO_INCREMENT PRIMARY KEY,
  jour_semaine TINYINT NOT NULL,                       
  heure_debut TIME NOT NULL,
  heure_fin TIME NOT NULL,
  id_medecin INT NOT NULL,
  CONSTRAINT chk_dispo_jour CHECK (jour_semaine BETWEEN 1 AND 7),
  CONSTRAINT chk_dispo_heures CHECK (heure_fin > heure_debut),
  FOREIGN KEY (id_medecin) REFERENCES medecin(id_medecin) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE rendez_vous (
  id_rdv INT AUTO_INCREMENT PRIMARY KEY,
  date_rdv DATE NOT NULL,
  heure TIME NOT NULL,
  motif VARCHAR(255),
  statut ENUM('en_attente','accepte','refuse','reporte','annule','termine') NOT NULL DEFAULT 'en_attente',
  nouvelle_date DATETIME NULL,
  motif_decision VARCHAR(255) NULL,
  id_patient INT NOT NULL,
  id_medecin INT NOT NULL,
  -- Anti double-reservation : rempli seulement si le RDV occupe le creneau
  creneau_actif VARCHAR(80)
    GENERATED ALWAYS AS (
      CASE WHEN statut IN ('en_attente','accepte','termine')
           THEN CONCAT(id_medecin,'|',date_rdv,'|',heure)
           ELSE NULL END
    ) STORED,
  FOREIGN KEY (id_patient) REFERENCES patient(id_patient),
  FOREIGN KEY (id_medecin) REFERENCES medecin(id_medecin),
  INDEX idx_rdv_medecin_date (id_medecin, date_rdv, heure),
  UNIQUE KEY uq_creneau_actif (creneau_actif)
) ENGINE=InnoDB;

CREATE TABLE dossier_medical (
  id_dossier INT AUTO_INCREMENT PRIMARY KEY,
  date_creation DATE NOT NULL DEFAULT (CURRENT_DATE),
  allergies TEXT,
  antecedents TEXT,
  id_patient INT NOT NULL UNIQUE,
  FOREIGN KEY (id_patient) REFERENCES patient(id_patient) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE consultation (
  id_consultation INT AUTO_INCREMENT PRIMARY KEY,
  diagnostic TEXT,
  traitement TEXT,
  observation TEXT,
  id_rdv INT NOT NULL UNIQUE,
  id_dossier INT NOT NULL,
  FOREIGN KEY (id_rdv) REFERENCES rendez_vous(id_rdv),
  FOREIGN KEY (id_dossier) REFERENCES dossier_medical(id_dossier)
) ENGINE=InnoDB;


INSERT INTO specialite (nom_specialite) VALUES
('Médecine générale'),
('Cardiologie'),
('Dermatologie'),
('Pédiatrie'),
('Gynécologie'),
('Psychiatrie'),
('Orthopédie'),
('Neurologie'),
('Oncologie'),
('Diabétologie, endocrinologie et syndrome des ovaires polykystiques'),
('Oto-rhino-laryngologie (ORL)'),
('Ophtalmologie'),
('Néphrologie'),
('Gastro-entérologie'),
('Médecine interne'),
('Médecine dentaire');


INSERT INTO quartier (nom_quartier) VALUES
('Centre-ville'),
('Lazaret'),
('Hay Al Qods'),
('Sidi Yahya'),
('Hay Al Massira'),
('Hay Andalous'),
('Hay Salam'),
('Hay Al Wifaq'),
('Hay Filahi'),
('Village Toba'),
('Village Si Lakhdar'),
('Village Nagadi'),
('Hay Lmarche'),
('El Aounia'),
('Village Jdid'),
('Hay El Hassani'),
('Vietnam'),
('Souk Laghzale'),
('Hay Mohamadi'),
('Tennis'),
('Lafaguigue'),
('Mir Ali'),
('Lamhala'),
('Oued Nachef'),
('Medicina'),
('Castillo de Agua'),
('Kodaan'),
('Maqsem'),
('Bouknadl'),
('Nueva Medina'),
('Chaouf'),
('Boudir'),
('Dhar Lamhalla'),
('Mexico'),
('Al Fath'),
('Riad'),
('Al Jaouhara'),
('Ennsar'),
('Hay Saâda'),
('Rja f Allah'),
('Al Irfane'),
('Les Iris'),
('Hay Errabie'),
('Hay Al Hikma'),
('Al Zaytoun'),
('Al Wahda'),
('Derb Mbasso'),
('Route Tayret'),
('Berramdane'),
('Moulay Miloud'),
('Moulay Mostfa'),
('Benkhirane'),
('Sammara'),
('Amudu'),
('Bangladesh'),
('Hay Al Amal'),
('Hay Al Houda'),
('Hay Nahda'),
('Hay Al Mostakbal'),
('Hay Drafif'),
('Hay Karsinti'),
('Hay Houbous'),
('Yacoub El Mansour'),
('Hay Al Malaab');


INSERT INTO utilisateur (nom,prenom,email,mot_de_passe,telephone,role) VALUES
 ('Alaoui','Karim','dr.alaoui@test.ma','A_REMPLACER_PAR_UN_HASH_WERKZEUG','0600000001','medecin'),
 ('Bennani','Salma','dr.bennani@test.ma','A_REMPLACER_PAR_UN_HASH_WERKZEUG','0600000002','medecin'),
 ('Tazi','Lina','lina@test.ma','A_REMPLACER_PAR_UN_HASH_WERKZEUG','0600000011','patient'),
 ('Fassi','Yassine','yassine@test.ma','A_REMPLACER_PAR_UN_HASH_WERKZEUG','0600000012','patient');

INSERT INTO medecin (nom_cabinet,adresse_cabinet,description,tarif,statut_validation,accepte_rdv,est_test,id_utilisateur,id_specialite,id_quartier) VALUES
 ('Cabinet Alaoui','12 Rue Exemple','Cardiologue (compte de test)',300,'valide',TRUE,TRUE,
   (SELECT id_utilisateur FROM utilisateur WHERE email='dr.alaoui@test.ma'),
   (SELECT id_specialite FROM specialite WHERE nom_specialite='Cardiologie'),
   (SELECT id_quartier FROM quartier WHERE nom_quartier='Centre-ville')),
 ('Cabinet Bennani','5 Avenue Exemple','Dermatologue (compte de test)',250,'valide',TRUE,TRUE,
   (SELECT id_utilisateur FROM utilisateur WHERE email='dr.bennani@test.ma'),
   (SELECT id_specialite FROM specialite WHERE nom_specialite='Dermatologie'),
   (SELECT id_quartier FROM quartier WHERE nom_quartier='Lazaret'));

INSERT INTO patient (date_naissance,sexe,adresse,id_utilisateur) VALUES
 ('2000-05-14','F','Oujda',(SELECT id_utilisateur FROM utilisateur WHERE email='lina@test.ma')),
 ('1998-11-02','M','Oujda',(SELECT id_utilisateur FROM utilisateur WHERE email='yassine@test.ma'));

INSERT INTO dossier_medical (allergies,antecedents,id_patient) VALUES
 ('Pénicilline','Aucun',(SELECT p.id_patient FROM patient p JOIN utilisateur u ON u.id_utilisateur=p.id_utilisateur WHERE u.email='lina@test.ma')),
 ('Aucune','Aucun',(SELECT p.id_patient FROM patient p JOIN utilisateur u ON u.id_utilisateur=p.id_utilisateur WHERE u.email='yassine@test.ma'));

INSERT INTO disponibilite (jour_semaine,heure_debut,heure_fin,id_medecin) VALUES
 (1,'09:00:00','12:00:00',(SELECT m.id_medecin FROM medecin m JOIN utilisateur u ON u.id_utilisateur=m.id_utilisateur WHERE u.email='dr.alaoui@test.ma')),
 (3,'14:00:00','17:00:00',(SELECT m.id_medecin FROM medecin m JOIN utilisateur u ON u.id_utilisateur=m.id_utilisateur WHERE u.email='dr.alaoui@test.ma')),
 (2,'09:00:00','13:00:00',(SELECT m.id_medecin FROM medecin m JOIN utilisateur u ON u.id_utilisateur=m.id_utilisateur WHERE u.email='dr.bennani@test.ma')),
 (4,'09:00:00','13:00:00',(SELECT m.id_medecin FROM medecin m JOIN utilisateur u ON u.id_utilisateur=m.id_utilisateur WHERE u.email='dr.bennani@test.ma'));

INSERT INTO rendez_vous (date_rdv,heure,motif,statut,id_patient,id_medecin) VALUES
 ('2026-12-21','09:30:00','Contrôle cardiaque','en_attente',
   (SELECT p.id_patient FROM patient p JOIN utilisateur u ON u.id_utilisateur=p.id_utilisateur WHERE u.email='lina@test.ma'),
   (SELECT m.id_medecin FROM medecin m JOIN utilisateur u ON u.id_utilisateur=m.id_utilisateur WHERE u.email='dr.alaoui@test.ma'));


SHOW TABLES;                                                  -- 8 tables
SELECT COUNT(*) AS nb_specialites FROM specialite;            -- 16
SELECT COUNT(*) AS nb_quartiers   FROM quartier;              -- 63