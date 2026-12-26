USE sehaty;


DROP PROCEDURE IF EXISTS rechercher_medecins;
DROP PROCEDURE IF EXISTS afficher_patients;
DROP PROCEDURE IF EXISTS afficher_patients_medecin;


DELIMITER //

CREATE PROCEDURE rechercher_medecins(
    IN p_id_specialite INT,
    IN p_id_quartier INT,
    IN p_inclure_test TINYINT
)
BEGIN
    SELECT m.id_medecin,
           COALESCE(m.nom_medecin, CONCAT(u.prenom, ' ', u.nom)) AS nom_medecin,
           s.nom_specialite, q.nom_quartier, m.adresse_cabinet, m.telephone, m.accepte_rdv
    FROM medecin m
    LEFT JOIN utilisateur u ON u.id_utilisateur = m.id_utilisateur
    JOIN specialite s ON s.id_specialite = m.id_specialite
    LEFT JOIN quartier q ON q.id_quartier = m.id_quartier
    WHERE m.statut_validation = 'valide'
      AND (p_id_specialite IS NULL OR m.id_specialite = p_id_specialite)
      AND (p_id_quartier   IS NULL OR m.id_quartier   = p_id_quartier)
      AND (COALESCE(p_inclure_test, 0) = 1 OR m.est_test = FALSE)
    ORDER BY nom_medecin;
END //
CREATE PROCEDURE afficher_patients()
BEGIN
    SELECT p.id_patient, u.nom, u.prenom, u.email, u.telephone,
           p.date_naissance, p.sexe, p.adresse
    FROM patient p
    JOIN utilisateur u ON u.id_utilisateur = p.id_utilisateur
    ORDER BY u.nom, u.prenom;
END //

-- MEDECIN : uniquement ses propres patients
CREATE PROCEDURE afficher_patients_medecin(IN p_id_medecin INT)
BEGIN
    SELECT DISTINCT p.id_patient, u.nom, u.prenom, u.telephone,
           p.date_naissance, p.sexe
    FROM rendez_vous r
    JOIN patient p ON p.id_patient = r.id_patient
    JOIN utilisateur u ON u.id_utilisateur = p.id_utilisateur
    WHERE r.id_medecin = p_id_medecin
    ORDER BY u.nom, u.prenom;
END //

DELIMITER ;