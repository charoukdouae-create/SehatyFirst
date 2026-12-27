USE sehaty;
CREATE TABLE document_patient (
  id_document INT AUTO_INCREMENT PRIMARY KEY,
  id_patient INT NOT NULL,
  nom_original VARCHAR(200) NOT NULL,
  nom_fichier VARCHAR(50) NOT NULL,
  ajoute_par VARCHAR(20) NOT NULL DEFAULT 'patient',
  date_ajout DATETIME DEFAULT CURRENT_TIMESTAMP
);