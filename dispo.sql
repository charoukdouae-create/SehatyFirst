USE sehaty;
DROP PROCEDURE if EXISTS ajouter_disponibilite;
DROP PROCEDURE if EXISTS  supprimer_disponibilite;
DROP PROCEDURE if EXISTS  afficher_disponibilites;
DROP PROCEDURE if EXISTS creneaux_libres;
DELIMITER //
CREATE PROCEDURE ajouter_disponibilite(
    IN p_id_medecin INT,
    IN p_jour TINYINT,
    IN p_heure_debut TIME,
    IN p_heure_fin TIME
)
BEGIN
    IF p_jour NOT BETWEEN 1 AND 7 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Jour invalide (1 = lundi ... 7 = dimanche)';
    END IF;

    IF p_heure_fin <= p_heure_debut THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'L''heure de fin doit être après l''heure de début';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM medecin WHERE id_medecin = p_id_medecin) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Médecin introuvable';
    END IF;

    -- Pas de chevauchement avec une plage existante le meme jour
    IF EXISTS (
        SELECT 1 FROM disponibilite
        WHERE id_medecin = p_id_medecin
          AND jour_semaine = p_jour
          AND p_heure_debut < heure_fin
          AND p_heure_fin   > heure_debut
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cette plage chevauche une disponibilité existante';
    END IF;

    INSERT INTO disponibilite (jour_semaine, heure_debut, heure_fin, id_medecin)
    VALUES (p_jour, p_heure_debut, p_heure_fin, p_id_medecin);
END //

CREATE PROCEDURE supprimer_disponibilite(
    IN p_id_dispo INT,
    IN p_id_medecin INT
)
BEGIN
    DELETE FROM disponibilite
    WHERE id_dispo = p_id_dispo AND id_medecin = p_id_medecin;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Disponibilité introuvable ou non autorisée';
    END IF;
END //

CREATE PROCEDURE afficher_disponibilites(IN p_id_medecin INT)
BEGIN
    SELECT id_dispo, jour_semaine,
           ELT(jour_semaine, 'Lundi','Mardi','Mercredi','Jeudi','Vendredi','Samedi','Dimanche') AS jour,
           heure_debut, heure_fin
    FROM disponibilite
    WHERE id_medecin = p_id_medecin
    ORDER BY jour_semaine, heure_debut;
END //

-- ---------------------------------------------------------------------
-- Creneaux libres d'un medecin pour une date donnee
-- p_duree_minutes : duree d'une consultation (ex. 30). Necessite MySQL 8+ / MariaDB 10.2+
-- Les creneaux deja pris (en_attente, accepte, termine) et ceux du passe sont exclus.
-- ---------------------------------------------------------------------
CREATE PROCEDURE creneaux_libres(
    IN p_id_medecin INT,
    IN p_date DATE,
    IN p_duree_minutes INT
)
BEGIN
    IF p_duree_minutes IS NULL OR p_duree_minutes < 5 OR p_duree_minutes > 240 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Durée invalide (entre 5 et 240 minutes)';
    END IF;

    WITH RECURSIVE c (h, fin) AS (
        SELECT d.heure_debut, d.heure_fin
        FROM disponibilite d
        WHERE d.id_medecin = p_id_medecin
          AND d.jour_semaine = WEEKDAY(p_date) + 1
          AND ADDTIME(d.heure_debut, SEC_TO_TIME(p_duree_minutes * 60)) <= d.heure_fin
        UNION ALL
        SELECT ADDTIME(c.h, SEC_TO_TIME(p_duree_minutes * 60)), c.fin
        FROM c
        WHERE ADDTIME(c.h, SEC_TO_TIME(p_duree_minutes * 60 * 2)) <= c.fin
    )
    SELECT c.h AS heure
    FROM c
    WHERE TIMESTAMP(p_date, c.h) > NOW()
      AND NOT EXISTS (
            SELECT 1 FROM rendez_vous r
            WHERE r.id_medecin = p_id_medecin
              AND r.date_rdv = p_date
              AND r.heure = c.h
              AND r.statut IN ('en_attente', 'accepte', 'termine')
      )
    ORDER BY c.h;
END //

DELIMITER ;