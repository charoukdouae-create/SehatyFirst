from database import obtenir_connexion
from werkzeug.security import generate_password_hash, check_password_hash


# ==================================
# 1. RECHERCHER LES MEDECINS
# ==================================

def rechercher_medecins(specialite, quartier=None):
   
    
    connexion = obtenir_connexion()
    curseur = connexion.cursor(dictionary=True)

    try:
        requete = """
            SELECT
                m.id_utilisateur is not null as en_ligne,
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
              AND m.statut_validation = 'valide'
        """
        parametre= [specialite]
        if quartier :
            requete +=" AND q.id_quartier= %s"
            parametre.append(quartier)
        curseur.execute(requete, parametre)
        medecins = curseur.fetchall()

        return medecins

    finally:
        curseur.close()
        connexion.close()


# ==================================
# 2. OBTENIR LES DETAILS D'UN MEDECIN
# ==================================

def obtenir_medecin(id_medecin):

    connexion = obtenir_connexion()
    curseur = connexion.cursor(dictionary=True)

    try:
        requete = """
            SELECT
                m.id_utilisateur IS NOT NULL AS en_ligne,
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


# ==================================
# 3. INSCRIPTION DU PATIENT
# ==================================

def inscrire_patient(nom, prenom, email, telephone, mot_de_passe):

    connexion = obtenir_connexion()
    curseur = connexion.cursor()

    try:
        mot_de_passe_hash = generate_password_hash(mot_de_passe)

        curseur.callproc(
            "inscrire_patient",
            (nom, prenom, email, telephone, mot_de_passe_hash)
        )
        connexion.commit()
        return True

    finally:
        curseur.close()
        connexion.close()


# ==================================
# 4. CONNEXION DU PATIENT
# ==================================

def connecter_patient(email, mot_de_passe):

    connexion = obtenir_connexion()
    curseur = connexion.cursor(dictionary=True)

    try:
        curseur.callproc(
            "obtenir_utilisateur_par_email",
            (email,)
        )

        utilisateur = None

        for resultat in curseur.stored_results():
            utilisateur = resultat.fetchone()
            resultat.fetchall()
            resultat.close()

        if utilisateur is None:
            return None

        if utilisateur["role"] != "patient":
            return None

        if check_password_hash(
            utilisateur["mot_de_passe"],
            mot_de_passe
        ):
            return utilisateur

        return None

    finally:
        curseur.close()
        connexion.close()

# ==================================
# 5. PRENDRE UN RENDEZ-VOUS
# ==================================

def prendre_rendez_vous(id_patient, id_medecin, date_rdv, heure, motif):
    
    medecin = obtenir_medecin(id_medecin)
    if not medecin or not medecin["en_ligne"]:
        raise ValueError("Rendez-vous en ligne indisponible")
    connexion = obtenir_connexion()
    curseur = connexion.cursor()
    try:
        curseur.callproc(
            "prendre_rdv",
            (
                id_patient,
                id_medecin,
                date_rdv,
                heure,
                motif
            )
        )

        connexion.commit()

        return True

    except Exception:
        connexion.rollback()
        raise

    finally:
        curseur.close()
        connexion.close()

def rdv_du_patient(id_patient):
    connexion = obtenir_connexion()
    curseur = connexion.cursor(dictionary=True)
    try:
        curseur.callproc("afficher_rdv_patient", (id_patient,))
        rdvs = []
        for resultat in curseur.stored_results():
            rdvs = resultat.fetchall()
        return rdvs
    finally:
        curseur.close()
        connexion.close()


def annuler_rdv_patient(id_rdv, id_patient):
    connexion = obtenir_connexion()
    curseur = connexion.cursor()
    try:
        curseur.callproc("annuler_rdv", (id_rdv, id_patient))
        connexion.commit()
    finally:
        curseur.close()
        connexion.close()

def connecter_medecin(email, mdp):
    cx = obtenir_connexion()
    cur = cx.cursor(dictionary=True)
    try:
        cur.execute("""SELECT m.id_medecin, u.mot_de_passe
            FROM utilisateur u
            JOIN medecin m ON m.id_utilisateur = u.id_utilisateur
            WHERE u.email = %s AND u.role = 'medecin'""", (email,))
        u = cur.fetchone()
        if u and check_password_hash(u["mot_de_passe"], mdp):
            return u["id_medecin"]
        return None
    finally:
        cur.close()
        cx.close()


def rdv_du_medecin(id_medecin):
    cx = obtenir_connexion()
    cur = cx.cursor(dictionary=True)
    try:
        cur.callproc("afficher_rdv_medecin", (id_medecin,))
        return [l for r in cur.stored_results() for l in r.fetchall()]
    finally:
        cur.close()
        cx.close()


def decider_rdv(id_rdv, id_medecin, decision):
    cx = obtenir_connexion()
    cur = cx.cursor()
    try:
        cur.callproc("traiter_rdv", (id_rdv, id_medecin, decision, None))
        cx.commit()
    finally:
        cur.close()
        cx.close()


def terminer_rdv(id_rdv, id_medecin):
    cx = obtenir_connexion()
    cur = cx.cursor()
    try:
        cur.execute("""UPDATE rendez_vous
            SET statut = 'termine'
            WHERE id_rdv = %s
              AND id_medecin = %s
              AND statut = 'accepte'
              AND date_rdv <= CURDATE()""", (id_rdv, id_medecin))
        cx.commit()
        return cur.rowcount == 1
    finally:
        cur.close()
        cx.close()


def patients_du_medecin(id_medecin):
    cx = obtenir_connexion()
    cur = cx.cursor(dictionary=True)
    try:
        cur.execute("""SELECT DISTINCT p.id_patient AS id_utilisateur,
                   u.nom, u.prenom
            FROM rendez_vous r
            JOIN patient p ON p.id_patient = r.id_patient
            JOIN utilisateur u ON u.id_utilisateur = p.id_utilisateur
            WHERE r.id_medecin = %s
              AND r.statut IN ('accepte', 'termine')""", (id_medecin,))
        return cur.fetchall()
    finally:
        cur.close()
        cx.close()
def ajouter_consultation(id_rdv, id_medecin, diagnostic, traitement, observation):
    cx = obtenir_connexion()
    cur = cx.cursor()
    try:
        cur.callproc("ajouter_consultation",
            (id_rdv, id_medecin, diagnostic, traitement, observation))
        cx.commit()
    finally:
        cur.close()
        cx.close()
def consultations_medecin_patient(id_medecin, id_patient):
    cx = obtenir_connexion()
    cur = cx.cursor(dictionary=True)
    try:
        cur.execute("""SELECT r.date_rdv, c.diagnostic,
                   c.traitement, c.observation
            FROM consultation c
            JOIN rendez_vous r ON r.id_rdv = c.id_rdv
            WHERE r.id_medecin = %s AND r.id_patient = %s
            ORDER BY r.date_rdv DESC""", (id_medecin, id_patient))
        return cur.fetchall()
    finally:
        cur.close()
        cx.close()
def medecins_du_patient(id_patient):
    cx = obtenir_connexion()
    cur = cx.cursor(dictionary=True)
    try:
        cur.execute("""SELECT DISTINCT m.id_medecin, m.nom_medecin, m.telephone
            FROM rendez_vous r
            JOIN medecin m ON m.id_medecin = r.id_medecin
            WHERE r.id_patient = %s
              AND r.statut IN ('accepte', 'termine')""", (id_patient,))
        return cur.fetchall()
    finally:
        cur.close()
        cx.close()

def consultations_du_patient(id_patient):
    cx = obtenir_connexion()
    cur = cx.cursor(dictionary=True)
    try:
        cur.callproc("afficher_consultations_patient", (id_patient,))
        return [l for r in cur.stored_results() for l in r.fetchall()]
    finally:
        cur.close()
        cx.close()
