USE sehaty;

DROP PROCEDURE IF EXISTS valider_medecin;
DROP PROCEDURE IF EXISTS refuser_medecin;
DROP PROCEDURE IF EXISTS afficher_medecins_en_attente;
DELIMITER // 

CREATE PROCEDURE valider_medecin(IN p_id_medecin INT)
BEGIN
    UPDATE medecin
    SET statut_validation = 'valide', accepte_rdv = TRUE
    WHERE id_medecin = p_id_medecin AND statut_validation = 'en_attente';

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Médecin introuvable ou déjà traité';
    END IF;
END //

CREATE PROCEDURE refuser_medecin(IN p_id_medecin INT)
BEGIN
    UPDATE medecin
    SET statut_validation = 'refuse', accepte_rdv = FALSE
    WHERE id_medecin = p_id_medecin AND statut_validation = 'en_attente';

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Médecin introuvable ou déjà traité';
    END IF;
END //
CREATE PROCEDURE afficher_medecins_en_attente()
BEGIN
    SELECT m.id_medecin,
           COALESCE(m.nom_medecin, CONCAT(u.prenom, ' ', u.nom)) AS nom_medecin,
           u.email, m.telephone, s.nom_specialite, q.nom_quartier, m.adresse_cabinet
    FROM medecin m
    LEFT JOIN utilisateur u ON u.id_utilisateur = m.id_utilisateur
    JOIN specialite s ON s.id_specialite = m.id_specialite
    LEFT JOIN quartier q ON q.id_quartier = m.id_quartier
    WHERE m.statut_validation = 'en_attente'
    ORDER BY m.id_medecin;
END //
DELIMITER ;
