USE sehaty;
DROP PROCEDURE IF EXISTS obtenir_utilisateur_par_email;
DROP PROCEDURE IF EXISTS modifier_profil_utilisateur;
DROP PROCEDURE IF EXISTS changer_mot_de_passe;

DELIMITER //
CREATE PROCEDURE obtenir_utilisateur_par_email(IN p_email VARCHAR(120))
BEGIN
    SELECT u.id_utilisateur, u.nom, u.prenom, u.email, u.mot_de_passe, u.role,
           p.id_patient, m.id_medecin, m.statut_validation
    FROM utilisateur u
    LEFT JOIN patient p ON p.id_utilisateur = u.id_utilisateur
    LEFT JOIN medecin m ON m.id_utilisateur = u.id_utilisateur
    WHERE u.email = p_email;
END //

-- Modification du profil (sans toucher au role ni a l'email)
CREATE PROCEDURE modifier_profil_utilisateur(
    IN p_id_utilisateur INT,
    IN p_nom VARCHAR(60),
    IN p_prenom VARCHAR(60),
    IN p_telephone VARCHAR(20)
)
BEGIN
    UPDATE utilisateur
    SET nom = p_nom, prenom = p_prenom, telephone = p_telephone
    WHERE id_utilisateur = p_id_utilisateur;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Utilisateur introuvable ou aucune modification';
    END IF;
END //

-- Changement de mot de passe : p_nouveau_hash est deja hache par le backend
CREATE PROCEDURE changer_mot_de_passe(
    IN p_id_utilisateur INT,
    IN p_nouveau_hash VARCHAR(255)
)
BEGIN
    UPDATE utilisateur SET mot_de_passe = p_nouveau_hash
    WHERE id_utilisateur = p_id_utilisateur;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Utilisateur introuvable';
    END IF;
END //

DELIMITER ;

SHOW PROCEDURE STATUS WHERE Db = 'sehaty';
