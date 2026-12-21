from flask import Flask, request, render_template
from datetime import date, time, datetime
from services import rechercher_medecins, obtenir_medecin

app = Flask(__name__)


# ==================================
# 1. PAGE D'ACCUEIL
# ==================================

@app.route("/")
def accueil():
    return render_template("accueil.html")


# ==================================
# 2. RECHERCHE DES MEDECINS
# ==================================

@app.route("/recherche", methods=["GET"])
def recherche():

    # Recuperer les criteres de recherche
    specialite = request.args.get("specialite")
    quartier = request.args.get("quartier")

    # Verifier les champs
    if not specialite or not quartier:
        return "Veuillez choisir une specialite et un quartier.", 400

    # Recuperer les medecins depuis MySQL
    medecins = rechercher_medecins(specialite, quartier)

    # Afficher les resultats
    return render_template(
        "resultats.html",
        specialite=specialite,
        quartier=quartier,
        medecins=medecins
    )

    # Recuperer les criteres de recherche
    specialite = request.args.get("specialite")
    quartier = request.args.get("quartier")

    # Appeler la fonction de recherche
    resultat = rechercher_medecins(specialite, quartier)

    # Verifier les erreurs
    if "erreur" in resultat:
        return resultat["erreur"], 400

    # Afficher les resultats
    return render_template(
        "resultats.html",
        specialite=resultat["specialite"],
        quartier=resultat["quartier"],
        medecins=resultat["medecins"]
    )


# ==================================
# 3. DETAILS D'UN MEDECIN
# ==================================

@app.route("/medecin/<int:id>")
def details_medecin(id):

    medecin = obtenir_medecin(id)

    if medecin is None:
        return "Médecin introuvable ou non validé.", 404

    return render_template(
        "medecin.html",
        medecin=medecin
    )

    # Informations temporaires pour tester la page
    medecin = {
        "id": id,
        "nom": "Dr Exemple",
        "specialite": "Cardiologie",
        "quartier": "Centre-ville",
        "adresse": "Oujda",
        "telephone": "0600000000"
    }

    return render_template(
        "medecin.html",
        medecin=medecin
    )


# ==================================
# 4. PRISE DE RENDEZ-VOUS
# ==================================

@app.route("/rendezvous", methods=["GET", "POST"])
def rendezvous():

    # AFFICHER LE FORMULAIRE
    if request.method == "GET":

        medecin_id = request.args.get("medecin_id")

        # Verifier l'identifiant du medecin
        if not medecin_id:
            return "Identifiant du medecin manquant", 400

        try:
            medecin_id = int(medecin_id)

            if medecin_id <= 0:
                return "Identifiant invalide", 400

        except ValueError:
            return "Identifiant invalide", 400

        return render_template(
            "rendezvous.html",
            medecin_id=medecin_id
        )

    # RECUPERER LES INFORMATIONS DU FORMULAIRE

    medecin_id = request.form.get("medecin_id")
    date_rendezvous = request.form.get("date_rendezvous")
    heure_rendezvous = request.form.get("heure_rendezvous")
    motif = request.form.get("motif")

    # VERIFIER LES CHAMPS VIDES

    if not medecin_id or not date_rendezvous or not heure_rendezvous or not motif:
        return "Veuillez remplir tous les champs.", 400

    # VERIFIER L'IDENTIFIANT DU MEDECIN

    try:
        medecin_id = int(medecin_id)

        if medecin_id <= 0:
            return "Identifiant du medecin invalide.", 400

    except ValueError:
        return "Identifiant du medecin invalide.", 400

    # VERIFIER LA DATE

    try:
        date_rendezvous = date.fromisoformat(date_rendezvous)

        if date_rendezvous < date.today():
            return "La date doit etre dans le futur.", 400

    except ValueError:
        return "Format de date invalide.", 400

    # VERIFIER L'HEURE

    try:
        heure_rendezvous = time.fromisoformat(heure_rendezvous)

        # Si le rendez-vous est aujourd'hui,
        # verifier que l'heure n'est pas deja passee.
        if date_rendezvous == date.today():
            if heure_rendezvous <= datetime.now().time().replace(second=0, microsecond=0):
                return "Veuillez choisir une heure future.", 400

    except ValueError:
        return "Format de l'heure invalide.", 400

    # VERIFIER LE MOTIF

    motif = motif.strip()

    if not motif:
        return "Veuillez saisir le motif du rendez-vous.", 400

    # CONFIRMATION TEMPORAIRE
    # Le rendez-vous n'est pas encore enregistre dans MySQL.

    return "Votre demande de rendez-vous a ete recue avec succes !"


# ==================================
# 5. LANCEMENT DE L'APPLICATION
# ==================================

if __name__ == "__main__":
    app.run(debug=True)
