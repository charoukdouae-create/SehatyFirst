USE sehaty;

DROP PROCEDURE IF EXISTS ajouter_consultation;
DROP PROCEDURE IF EXISTS afficher_dossier_patient;
DROP PROCEDURE IF EXISTS afficher_dossier_patient_medecin;
DROP PROCEDURE IF EXISTS afficher_consultations_patient;



DELIMITER //
CREATE PROCEDURE ajouter_consultation(
    IN p_id_rdv INT,
    IN p_id_medecin INT,
    IN p_diagnostic TEXT,
    IN p_traitement TEXT,
    IN p_observation TEXT
)
BEGIN
    DECLARE v_id_dossier INT DEFAULT NULL;
    DECLARE v_statut VARCHAR(20) DEFAULT NULL;

    DECLARE EXIT HANDLER FOR 1062
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Une consultation existe déjà pour ce rendez-vous';

    SELECT r.statut, d.id_dossier INTO v_statut, v_id_dossier
    FROM rendez_vous r
    JOIN dossier_medical d ON d.id_patient = r.id_patient
    WHERE r.id_rdv = p_id_rdv AND r.id_medecin = p_id_medecin;

    IF v_statut IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Rendez-vous ou dossier introuvable, ou non autorisé';
    END IF;

    IF v_statut <> 'termine' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Le rendez-vous doit être terminé avant la consultation';
    END IF;

    INSERT INTO consultation (id_rdv, id_dossier, diagnostic, traitement, observation)
    VALUES (p_id_rdv, v_id_dossier, p_diagnostic, p_traitement, p_observation);
END //
CREATE PROCEDURE afficher_dossier_patient(IN p_id_patient INT)
BEGIN
    SELECT d.id_dossier, d.date_creation, d.allergies, d.antecedents, d.id_patient
    FROM dossier_medical d
    WHERE d.id_patient = p_id_patient;
END //

-- Dossier vu par un medecin : uniquement s'il a (eu) un RDV actif avec ce patient
CREATE PROCEDURE afficher_dossier_patient_medecin(
    IN p_id_medecin INT,
    IN p_id_patient INT
)
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM rendez_vous
        WHERE id_medecin = p_id_medecin
          AND id_patient = p_id_patient
          AND statut IN ('accepte', 'termine')
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Accès au dossier non autorisé';
    END IF;

    SELECT d.id_dossier, d.date_creation, d.allergies, d.antecedents, d.id_patient
    FROM dossier_medical d
    WHERE d.id_patient = p_id_patient;
END //
CREATE PROCEDURE afficher_consultations_patient(IN p_id_patient INT)
BEGIN
    SELECT c.id_consultation, c.diagnostic, c.traitement, c.observation,
           r.date_rdv, r.heure, m.id_medecin,
           COALESCE(m.nom_medecin, CONCAT(u.prenom, ' ', u.nom)) AS medecin
    FROM consultation c
    JOIN dossier_medical d ON d.id_dossier = c.id_dossier
    JOIN rendez_vous r ON r.id_rdv = c.id_rdv
    JOIN medecin m ON m.id_medecin = r.id_medecin
    LEFT JOIN utilisateur u ON u.id_utilisateur = m.id_utilisateur
    WHERE d.id_patient = p_id_patient
    ORDER BY r.date_rdv DESC, r.heure DESC;
END //