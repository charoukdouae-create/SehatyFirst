from flask import Flask, request, render_template, session, redirect, url_for
from datetime import datetime
from services import rdv_du_patient, annuler_rdv_patient
from services import terminer_rdv
import os
from dotenv import load_dotenv
load_dotenv(override=True)
from services import (
    rechercher_medecins,
    obtenir_medecin,
    inscrire_patient,
    connecter_patient,
    prendre_rendez_vous
)


app = Flask(__name__)

# Clé secrète pour les sessions (développement uniquement)
app.secret_key = "sehatyfirst_cle_secrete_developpement"




@app.route("/")
def accueil():
    return render_template("accueil.html")



@app.route("/inscription", methods=["GET", "POST"])
def inscription():

    if request.method == "GET":
        return render_template("inscription.html")

    nom = request.form.get("nom", "").strip()
    prenom = request.form.get("prenom", "").strip()
    email = request.form.get("email", "").strip()
    telephone = request.form.get("telephone", "").strip()
    mot_de_passe = request.form.get("mot_de_passe", "")
    confirmation = request.form.get("confirmation", "")

    if not nom or not prenom or not email or not mot_de_passe:
        return render_template(
            "inscription.html",
            erreur="Veuillez remplir tous les champs obligatoires."
        )

    if mot_de_passe != confirmation:
        return render_template(
            "inscription.html",
            erreur="Les mots de passe ne correspondent pas."
        )

    if len(mot_de_passe) < 8:
        return render_template(
            "inscription.html",
            erreur="Le mot de passe doit contenir au moins 8 caractères."
        )

    try:
        inscrire_patient(nom, prenom, email, telephone, mot_de_passe)

        return redirect(url_for("connexion_patient_route"))

    except Exception as erreur:
        print("Erreur inscription :", erreur)

        return render_template(
            "inscription.html",
            erreur="Impossible de créer le compte. Vérifiez votre adresse email."
        )


@app.route("/connexion", methods=["GET", "POST"])
def connexion_patient_route():

    if request.method == "GET":
        return render_template("connexion.html")

    email = request.form.get("email", "").strip()
    mot_de_passe = request.form.get("mot_de_passe", "")

    if not email or not mot_de_passe:
        return render_template(
            "connexion.html",
            erreur="Veuillez remplir tous les champs."
        )

    try:
        utilisateur = connecter_patient(email, mot_de_passe)

        if utilisateur is None:
            return render_template(
                "connexion.html",
                erreur="Email ou mot de passe incorrect."
            )

        session["id_utilisateur"] = utilisateur["id_utilisateur"]
        session["id_patient"] = utilisateur["id_patient"]
        session["nom"] = utilisateur["nom"]
        session["role"] = utilisateur["role"]

        return redirect(url_for("accueil"))
    except Exception as erreur:
        print("Erreur connexion :", erreur)

        return render_template(
            "connexion.html",
            erreur="Une erreur est survenue pendant la connexion."
        )




@app.route("/deconnexion")
def deconnexion():

    session.clear()

    return redirect(url_for("accueil"))




@app.route("/recherche", methods=["GET"])
def recherche():

    specialite = request.args.get("specialite")
    quartier = request.args.get("quartier")

    if not specialite :
        return "Veuillez choisir une spécialité", 400

    medecins = rechercher_medecins(specialite, quartier)

    return render_template(
        "resultats.html",
        specialite=specialite,
        quartier=quartier,
        medecins=medecins
    )




@app.route("/medecin/<int:id>")
def details_medecin(id):

    medecin = obtenir_medecin(id)

    if medecin is None:
        return "Médecin introuvable ou non validé.", 404

    return render_template(
        "medecin.html",
        medecin=medecin
    )




@app.route("/rendezvous", methods=["GET", "POST"])
def rendezvous():

    # Vérifier si le patient est connect
    if "id_patient" not in session:
        return redirect(url_for("connexion_patient_route"))

    if request.method == "GET":

        medecin_id = request.args.get("medecin_id")

        if not medecin_id:
            return "Médecin non spécifié.", 400

        return render_template(
            "rendezvous.html",
            medecin_id=medecin_id
        )

    
    medecin_id = request.form.get("medecin_id")
    date_rdv = request.form.get("date_rendezvous")
    heure = request.form.get("heure_rendezvous")
    motif = request.form.get("motif", "").strip()

    if not medecin_id or not date_rdv or not heure:
        return "Veuillez remplir tous les champs obligatoires.", 400

    try:
        
        datetime.strptime(date_rdv, "%Y-%m-%d")
        datetime.strptime(heure, "%H:%M")

        # Enregistrer dans MySQL
        prendre_rendez_vous(
            session["id_patient"],
            int(medecin_id),
            date_rdv,
            heure,
            motif
        )

        return """
        <h1>Rendez-vous demandé avec succès !</h1>
        <p>Votre demande a été enregistrée dans SehatyFirst.</p>
        <a href="/">Retour à l'accueil</a>
        """

    except ValueError:
        return "Date, heure ou identifiant du médecin invalide.", 400

    except Exception as erreur:
        print("Erreur rendez-vous :", erreur)

        return f"""
        <h2>Impossible de prendre ce rendez-vous.</h2>
        <p>{erreur}</p>
        <a href="/">Retour à l'accueil</a>
        """, 400

    # Vérifier si le patient est connecté
    if "id_patient" not in session:
        return redirect(url_for("connexion_patient_route"))

    if request.method == "GET":

        medecin_id = request.args.get("medecin_id")

        if not medecin_id:
            return "Médecin non spécifié.", 400

        return render_template(
            "rendezvous.html",
            medecin_id=medecin_id
        )

    # Récupérer les informations du formulaire
    medecin_id = request.form.get("medecin_id")
    date_rendezvous = request.form.get("date_rendezvous")
    heure_rendezvous = request.form.get("heure_rendezvous")
    motif = request.form.get("motif", "").strip()

    if not medecin_id or not date_rendezvous or not heure_rendezvous:
        return "Veuillez remplir tous les champs obligatoires.", 400

    try:
        date_obj = datetime.strptime(date_rendezvous, "%Y-%m-%d").date()
        heure_obj = datetime.strptime(heure_rendezvous, "%H:%M").time()

        if date_obj < datetime.today().date():
            return "La date du rendez-vous doit être dans le futur.", 400

    except ValueError:
        return "Date ou heure invalide.", 400

    # Pour le moment, le rendez-vous n'est pas encore enregistré dans MySQL.
    return "Formulaire validé ! L'enregistrement du rendez-vous sera ajouté à l'étape suivante."





@app.route("/mes-rendezvous")
def mes_rdv():
    if not session.get("id_patient"):
        return redirect("/connexion")
    rdvs = rdv_du_patient(session["id_patient"])
    return render_template("mes_rdv.html", rdvs=rdvs)


@app.route("/annuler/<int:id_rdv>", methods=["POST"])
def annuler(id_rdv):
    if not session.get("id_patient"):
        return redirect("/connexion")
    try:
        annuler_rdv_patient(id_rdv, session["id_patient"])
    except Exception as erreur:
        return f"Annulation impossible : {erreur}", 400
    return redirect("/mes-rdv")
from services import connecter_medecin, rdv_du_medecin, decider_rdv


@app.route("/medecin", methods=["GET", "POST"])
def espace_medecin():
    if request.method == "POST":
        id_med = connecter_medecin(
            request.form["email"], request.form["mdp"]
        )
        if not id_med:
            return "Email ou mot de passe incorrect", 401
        session.clear()
        session["id_medecin"] = id_med
        return redirect("/medecin")

    id_med = session.get("id_medecin")
    rdvs = rdv_du_medecin(id_med) if id_med else []
    return render_template("espace_med.html", connecte=id_med, rdvs=rdvs)


@app.route("/medecin/rdv/<int:id_rdv>", methods=["POST"])
def decision_rdv(id_rdv):
    if not session.get("id_medecin"):
        return redirect("/medecin")

    decision = request.form["decision"]
    if decision == "termine":
        terminer_rdv(id_rdv, session["id_medecin"])
    elif decision in ("accepte", "refuse"):
        decider_rdv(id_rdv, session["id_medecin"], decision)

    return redirect("/medecin")




from database import obtenir_connexion

ADMINS = {
    "douae": os.getenv("HASH_DOUAE"),
    "hajar": os.getenv("HASH_HAJAR")
}

DB_PASSWORD=os.getenv("DB_PASSWORD")


import secrets, time
from werkzeug.security import check_password_hash
from database import obtenir_connexion

app.secret_key = secrets.token_hex(32)
app.config["SESSION_COOKIE_SAMESITE"] = "Lax"


URL_ADMIN = "/administation@0@"
echecs = []

@app.route(URL_ADMIN, methods=["GET", "POST"])
def espace_admin():
    if request.method == "POST":
        echecs[:] = [t for t in echecs if time.time() - t < 600]
        if len(echecs) >= 5:
            return "Trop d’essais, attendez 10 minutes", 429
        nom = request.form.get("identifiant", "")
        h = ADMINS.get(nom)
        if not h or not check_password_hash(h, request.form.get("mdp", "")):
            echecs.append(time.time())
            return "Accès refusé", 401
        session.clear()
        session["admin"] = nom
        session["jeton"] = secrets.token_hex(16)
        return redirect(URL_ADMIN)
    medecins = []
    if session.get("admin"):
        cx = obtenir_connexion()
        cur = cx.cursor(dictionary=True)
        cur.callproc("afficher_medecins_en_attente")
        for r in cur.stored_results():
            medecins = r.fetchall()
        cx.close()
    return render_template("admin.html", connecte=session.get("admin"), medecins=medecins)

@app.route(URL_ADMIN + "/<int:id_medecin>", methods=["POST"])
def decision_medecin(id_medecin):
    if not session.get("admin") or request.form.get("jeton") != session.get("jeton"):
        return "Accès refusé", 403
    action = request.form.get("decision")
    if action not in ("valider", "refuser"):
        return "Action invalide", 400
    cx = obtenir_connexion()
    cur = cx.cursor()
    cur.callproc(action + "_medecin", (id_medecin,))
    cx.commit()
    cx.close()
    return redirect(URL_ADMIN)


from werkzeug.security import generate_password_hash


@app.route("/inscription-medecin", methods=["GET", "POST"])
def inscription_medecin():
    message = None
    cx = obtenir_connexion()
    cur = cx.cursor(dictionary=True)
    try:
        if request.method == "POST":
            f = request.form
            if len(f["mdp"]) < 8:
                message = "Mot de passe : 8 caractères minimum"
            else:
                try:
                    cur.callproc("inscrire_medecin", (
                        f["nom"], f["prenom"], f["email"],
                        generate_password_hash(f["mdp"]), f["telephone"],
                        f"{f['nom']} {f['prenom']}", f["cabinet"],
                        f["adresse"], "", None,
                        f["specialite"], f["quartier"]))
                    cx.commit()
                    message = "Demande envoyée, en attente de validation"
                except Exception as e:
                    print("Erreur inscription médecin :", e)
                    message = "Inscription impossible (email déjà utilisé ?)"

        cur.execute("SELECT id_specialite, nom_specialite FROM specialite")
        specialites = cur.fetchall()
        cur.execute("SELECT id_quartier, nom_quartier FROM quartier ORDER BY nom_quartier")
        quartiers = cur.fetchall()
    finally:
        cur.close()
        cx.close()
    return render_template("inscription_medecin.html", message=message,
                           specialites=specialites, quartiers=quartiers)
def executer(sql, params):
    cx = obtenir_connexion()
    cur = cx.cursor()
    cur.execute(sql, params)
    lignes = cur.fetchall() if cur.with_rows else []
    cx.commit()
    cur.close()
    cx.close()
    return lignes


@app.route("/medecin/dispo", methods=["POST"])
def ajouter_dispo():
    id_med = session.get("id_medecin")
    if not id_med:
        return redirect("/medecin")
    debut, fin = request.form["debut"], request.form["fin"]
    if fin <= debut:
        return "La fin doit être après le début", 400
    for jour in request.form.getlist("jours"):
        deja = executer(
            "SELECT 1 FROM disponibilite WHERE id_medecin=%s AND jour_semaine=%s "
            "AND heure_debut < %s AND heure_fin > %s",
            (id_med, jour, fin, debut))
        if not deja:  # évite deux créneaux qui se chevauchent
            executer(
                "INSERT INTO disponibilite (id_medecin, jour_semaine, heure_debut, heure_fin) "
                "VALUES (%s,%s,%s,%s)", (id_med, jour, debut, fin))
    return redirect("/medecin")


@app.route("/medecin/dispo/supprimer", methods=["POST"])
def supprimer_dispo():
    id_med = session.get("id_medecin")
    if id_med:
        f = request.form
        executer(
            "DELETE FROM disponibilite WHERE id_medecin=%s AND jour_semaine=%s "
            "AND heure_debut=%s AND heure_fin=%s",
            (id_med, f["jour"], f["debut"], f["fin"]))
    return redirect("/medecin")


@app.context_processor
def mes_horaires():
    id_med = session.get("id_medecin")
    if not id_med:
        return {"horaires": []}
    return {"horaires": executer(
        "SELECT jour_semaine, TIME_FORMAT(heure_debut,'%H:%i'), "
        "TIME_FORMAT(heure_fin,'%H:%i') FROM disponibilite "
        "WHERE id_medecin=%s ORDER BY jour_semaine, heure_debut", (id_med,))}


from services import patients_du_medecin

@app.route("/medecin/patients")
def mes_patients():
    if not session.get("id_medecin"):
        return redirect("/medecin")
    patients = patients_du_medecin(session["id_medecin"])
    return render_template("mes_patients.html", patients=patients)
from services import ajouter_consultation

@app.route("/medecin/consultation/<int:id_rdv>", methods=["GET", "POST"])
def ecrire_consultation(id_rdv):
    if not session.get("id_medecin"):
        return redirect("/medecin")
    message = ""
    if request.method == "POST":
        try:
            ajouter_consultation(id_rdv, session["id_medecin"],
                request.form["diagnostic"],
                request.form["traitement"],
                request.form["observation"])
            return redirect("/medecin")
        except Exception as e:
            message = getattr(e, "msg", "Erreur")
    return render_template("consultation.html", message=message)
from services import consultations_medecin_patient

@app.route("/medecin/patients/<int:id_patient>")
def dossier_patient(id_patient):
    if not session.get("id_medecin"):
        return redirect("/medecin")
    consultations = consultations_medecin_patient(
        session["id_medecin"], id_patient)
    return render_template("dossier.html", consultations=consultations)

from services import medecins_du_patient, consultations_du_patient

@app.route("/mes-medecins")
def mes_medecins():
    if not session.get("id_patient"):
        return redirect("/connexion")
    medecins = medecins_du_patient(session["id_patient"])
    return render_template("mes_medecins.html", medecins=medecins)

@app.route("/mes-dossiers")
def mes_dossiers():
    if not session.get("id_patient"):
        return redirect("/connexion")
    consultations = consultations_du_patient(session["id_patient"])
    return render_template("mes_dossiers.html", consultations=consultations)

from documents import documents
app.register_blueprint(documents)
from urllib.parse import urlparse
from flask import abort, request

@app.before_request
def verifier_origine():
    if request.method == "POST":
        source = request.headers.get("Origin") or request.headers.get("Referer", "")
        if urlparse(source).netloc != request.host:
            abort(403)
if __name__ == "__main__":
    app.run(debug=False)
