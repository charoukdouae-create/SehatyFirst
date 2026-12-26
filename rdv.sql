USE sehaty;

DROP PROCEDURE IF EXISTS prendre_rdv;
DROP PROCEDURE IF EXISTS traiter_rdv;
DROP PROCEDURE IF EXISTS reporter_rdv;
DROP PROCEDURE IF EXISTS accepter_report;
DROP PROCEDURE IF EXISTS modifier_statut_rdv;
DROP PROCEDURE IF EXISTS annuler_rdv;
DROP PROCEDURE IF EXISTS afficher_rdv_patient;
DROP PROCEDURE IF EXISTS afficher_rdv_medecin;
DROP TRIGGER   IF EXISTS verifier_date_rendez_vous;

DELIMITER //

CREATE PROCEDURE prendre_rdv(
    IN p_id_patient INT,
    IN p_id_medecin INT,
    IN p_date_rdv DATE,
    IN p_heure TIME,
    IN p_motif VARCHAR(255)
)
BEGIN
    -- 1062 = violation de uq_creneau_actif (creneau deja pris)
    DECLARE EXIT HANDLER FOR 1062
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ce créneau est déjà réservé';

    IF NOT EXISTS (
        SELECT 1 FROM medecin
        WHERE id_medecin = p_id_medecin
          AND statut_validation = 'valide'
          AND accepte_rdv = TRUE
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Médecin non validé ou ne prenant pas de rendez-vous';
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM disponibilite
        WHERE id_medecin = p_id_medecin
          AND jour_semaine = WEEKDAY(p_date_rdv) + 1      -- 1 = lundi ... 7 = dimanche
          AND p_heure >= heure_debut AND p_heure < heure_fin
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Créneau hors des disponibilités du médecin';
    END IF;

    INSERT INTO rendez_vous (id_patient, id_medecin, date_rdv, heure, motif)
    VALUES (p_id_patient, p_id_medecin, p_date_rdv, p_heure, p_motif);
END //
CREATE PROCEDURE traiter_rdv(
    IN p_id_rdv INT,
    IN p_id_medecin INT,
    IN p_decision VARCHAR(20),
    IN p_motif_decision VARCHAR(255)
)
BEGIN
    IF p_decision NOT IN ('accepte', 'refuse') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La décision doit être accepte ou refuse';
    END IF;

    UPDATE rendez_vous
    SET statut = p_decision, motif_decision = p_motif_decision
    WHERE id_rdv = p_id_rdv
      AND id_medecin = p_id_medecin
      AND statut = 'en_attente';

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Rendez-vous introuvable, déjà traité ou non autorisé';
    END IF;
END //

CREATE PROCEDURE reporter_rdv(
    IN p_id_rdv INT,
    IN p_id_medecin INT,
    IN p_nouvelle_date DATETIME,
    IN p_motif VARCHAR(255)
)
BEGIN
    IF p_nouvelle_date <= NOW() THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La nouvelle date doit être dans le futur';
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM disponibilite
        WHERE id_medecin = p_id_medecin
          AND jour_semaine = WEEKDAY(p_nouvelle_date) + 1
          AND TIME(p_nouvelle_date) >= heure_debut AND TIME(p_nouvelle_date) < heure_fin
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Nouvelle date hors des disponibilités du médecin';
    END IF;

    UPDATE rendez_vous
    SET statut = 'reporte', nouvelle_date = p_nouvelle_date, motif_decision = p_motif
    WHERE id_rdv = p_id_rdv
      AND id_medecin = p_id_medecin
      AND statut IN ('en_attente', 'accepte');

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Rendez-vous introuvable, non reportable ou non autorisé';
    END IF;
END //
CREATE PROCEDURE accepter_report(
    IN p_id_rdv INT,
    IN p_id_patient INT,
    IN p_accepte BOOLEAN
)
BEGIN
    DECLARE EXIT HANDLER FOR 1062
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Le nouveau créneau n''est plus disponible';

    IF p_accepte THEN
        UPDATE rendez_vous
        SET date_rdv = DATE(nouvelle_date),
            heure = TIME(nouvelle_date),
            statut = 'accepte',
            nouvelle_date = NULL
        WHERE id_rdv = p_id_rdv
          AND id_patient = p_id_patient
          AND statut = 'reporte'
          AND nouvelle_date IS NOT NULL;
    ELSE
        UPDATE rendez_vous
        SET statut = 'annule'
        WHERE id_rdv = p_id_rdv
          AND id_patient = p_id_patient
          AND statut = 'reporte';
    END IF;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Aucun report en attente pour ce rendez-vous';
    END IF;
END //

-- Le patient annule son propre RDV
CREATE PROCEDURE annuler_rdv(
    IN p_id_rdv INT,
    IN p_id_patient INT
)
BEGIN
    UPDATE rendez_vous
    SET statut = 'annule'
    WHERE id_rdv = p_id_rdv
      AND id_patient = p_id_patient
      AND statut IN ('en_attente', 'accepte', 'reporte');

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Rendez-vous introuvable, non annulable ou non autorisé';
    END IF;
END //
CREATE PROCEDURE modifier_statut_rdv(
    IN p_id_rdv INT,
    IN p_id_medecin INT,
    IN p_statut ENUM('en_attente','accepte','refuse','reporte','annule','termine')
)
BEGIN
    DECLARE v_actuel VARCHAR(20) DEFAULT NULL;
    DECLARE v_date DATE;
    DECLARE v_heure TIME;

    SELECT statut, date_rdv, heure INTO v_actuel, v_date, v_heure
    FROM rendez_vous
    WHERE id_rdv = p_id_rdv AND id_medecin = p_id_medecin;

    IF v_actuel IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Rendez-vous introuvable ou non autorisé';
    END IF;

    IF NOT (
           (v_actuel = 'en_attente' AND p_statut IN ('accepte','refuse','annule','reporte'))
        OR (v_actuel = 'accepte'    AND p_statut IN ('termine','annule','reporte'))
        OR (v_actuel = 'reporte'    AND p_statut IN ('annule'))
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Changement de statut non autorisé';
    END IF;

    IF p_statut = 'termine' AND TIMESTAMP(v_date, v_heure) > NOW() THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Impossible de terminer un rendez-vous futur';
    END IF;

    UPDATE rendez_vous SET statut = p_statut WHERE id_rdv = p_id_rdv;
END //
CREATE PROCEDURE afficher_rdv_patient(IN p_id_patient INT)
BEGIN
    SELECT r.id_rdv, r.date_rdv, r.heure, r.motif, r.statut,
           r.nouvelle_date, r.motif_decision,
           m.id_medecin,
           COALESCE(m.nom_medecin, CONCAT(u.prenom, ' ', u.nom)) AS medecin,
           s.nom_specialite
    FROM rendez_vous r
    JOIN medecin m ON m.id_medecin = r.id_medecin
    LEFT JOIN utilisateur u ON u.id_utilisateur = m.id_utilisateur
    JOIN specialite s ON s.id_specialite = m.id_specialite
    WHERE r.id_patient = p_id_patient
    ORDER BY r.date_rdv DESC, r.heure DESC;
END //

CREATE PROCEDURE afficher_rdv_medecin(IN p_id_medecin INT)
BEGIN
    SELECT r.id_rdv, r.date_rdv, r.heure, r.motif, r.statut,
           r.nouvelle_date, r.motif_decision,
           p.id_patient,
           u.nom AS nom_patient, u.prenom AS prenom_patient, u.telephone AS telephone_patient
    FROM rendez_vous r
    JOIN patient p ON p.id_patient = r.id_patient
    JOIN utilisateur u ON u.id_utilisateur = p.id_utilisateur
    WHERE r.id_medecin = p_id_medecin
    ORDER BY r.date_rdv, r.heure;
END //
CREATE TRIGGER verifier_date_rendez_vous
BEFORE INSERT ON rendez_vous
FOR EACH ROW
BEGIN
    IF TIMESTAMP(NEW.date_rdv, NEW.heure) < NOW() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Impossible de prendre un rendez-vous dans le passé';
    END IF;
END //

DELIMITER ;

