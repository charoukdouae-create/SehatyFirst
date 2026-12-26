 USE sehaty;
DROP PROCEDURE IF EXISTS inscrire_utilisateur;   
DROP PROCEDURE IF EXISTS inscrire_patient;
DROP PROCEDURE IF EXISTS inscrire_medecin;

DELIMITER //
CREATE PROCEDURE inscrire_patient(
    IN p_nom VARCHAR(60),
    IN p_prenom VARCHAR(60),
    IN p_email VARCHAR(120),
    IN p_telephone VARCHAR(20),
    IN p_mot_de_passe VARCHAR(255)
)
BEGIN
    DECLARE v_id_utilisateur INT;
    DECLARE v_id_patient INT;

    DECLARE EXIT HANDLER FOR 1062
    BEGIN
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cet email est déjà utilisé';
    END;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    INSERT INTO utilisateur (nom, prenom, email, telephone, mot_de_passe, role)
    VALUES (p_nom, p_prenom, p_email, p_telephone, p_mot_de_passe, 'patient');
    SET v_id_utilisateur = LAST_INSERT_ID();

    INSERT INTO patient (id_utilisateur) VALUES (v_id_utilisateur);
    SET v_id_patient = LAST_INSERT_ID();

    -- Dossier medical cree automatiquement (necessaire aux consultations)
    INSERT INTO dossier_medical (id_patient) VALUES (v_id_patient);

    COMMIT;
END //

CREATE PROCEDURE inscrire_medecin(
    IN p_nom VARCHAR(60),
    IN p_prenom VARCHAR(60),
    IN p_email VARCHAR(120),
    IN p_mot_de_passe VARCHAR(255),
    IN p_telephone VARCHAR(20),
    IN p_nom_medecin VARCHAR(120),
    IN p_nom_cabinet VARCHAR(100),
    IN p_adresse_cabinet VARCHAR(200),
    IN p_description TEXT,
    IN p_tarif DECIMAL(8,2),
    IN p_id_specialite INT,
    IN p_id_quartier INT
)
BEGIN
    DECLARE v_id_utilisateur INT;

    DECLARE EXIT HANDLER FOR 1062
    BEGIN
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cet email est déjà utilisé';
    END;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    INSERT INTO utilisateur (nom, prenom, email, mot_de_passe, telephone, role)
    VALUES (p_nom, p_prenom, p_email, p_mot_de_passe, p_telephone, 'medecin');
    SET v_id_utilisateur = LAST_INSERT_ID();

    INSERT INTO medecin (
        nom_medecin, nom_cabinet, adresse_cabinet, description, tarif,
        telephone, statut_validation, accepte_rdv, est_test,
        id_utilisateur, id_specialite, id_quartier
    )
    VALUES (
        p_nom_medecin, p_nom_cabinet, p_adresse_cabinet, p_description, p_tarif,
        p_telephone, 'en_attente', FALSE, FALSE,
        v_id_utilisateur, p_id_specialite, p_id_quartier
    );

    COMMIT;
END //
DELIMITER;



