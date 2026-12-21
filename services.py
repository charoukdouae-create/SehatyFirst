from database import obtenir_connexion


def rechercher_medecins(specialite, quartier):

    connexion = obtenir_connexion()
    curseur = connexion.cursor(dictionary=True)

    try:
        requete = """
            SELECT
                m.id_medecin AS id,
                m.nom_medecin AS nom,
                s.nom_specialite AS specialite,
                q.nom_quartier AS quartier,
                m.adresse_cabinet AS adresse,
                m.telephone AS telephone
            FROM medecin m
            JOIN specialite s
                ON m.id_specialite = s.id_specialite
            JOIN quartier q
                ON m.id_quartier = q.id_quartier
            WHERE s.nom_specialite = %s
              AND q.nom_quartier = %s
              AND m.statut_validation = 'valide'
        """

        curseur.execute(requete, (specialite, quartier))
        medecins = curseur.fetchall()

        return medecins

    finally:
        curseur.close()
        connexion.close()

def obtenir_medecin(id_medecin):

    connexion = obtenir_connexion()
    curseur = connexion.cursor(dictionary=True)

    try:
        requete = """
            SELECT
                m.id_medecin AS id,
                m.nom_medecin AS nom,
                s.nom_specialite AS specialite,
                q.nom_quartier AS quartier,
                m.adresse_cabinet AS adresse,
                m.telephone AS telephone,
                m.description AS description,
                m.tarif AS tarif
            FROM medecin m
            JOIN specialite s
                ON m.id_specialite = s.id_specialite
            JOIN quartier q
                ON m.id_quartier = q.id_quartier
            WHERE m.id_medecin = %s
              AND m.statut_validation = 'valide'
        """

        curseur.execute(requete, (id_medecin,))
        medecin = curseur.fetchone()

        return medecin

    finally:
        curseur.close()
        connexion.close()
