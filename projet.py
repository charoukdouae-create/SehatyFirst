
from flask import Flask, request, jsonify, render_template
from datetime import date
from services import rechercher_medecins

app = Flask(__name__)




@app.route("/")
def accueil():
    return render_template("accueil.html")




@app.route("/recherche", methods=["GET"])
def recherche():

    specialite = request.args.get("specialite")
    quartier = request.args.get("quartier")

    # 2. Appeler la fonction de recherche
    resultat = rechercher_medecins(specialite, quartier)

    # 3. Verifier les erreurs
    if "erreur" in resultat:
        return resultat["erreur"], 400

    # 4. Afficher la page des resultats
    return render_template(
        "resultats.html",
        specialite=resultat["specialite"],
        quartier=resultat["quartier"],
        medecins=resultat["medecins"]
    )




@app.route("/medecin/<int:id>")
def details_medecin(id):
    return f"Informations du medecin numero {id}"



# 4. PRISE DE RENDEZ-VOUS


@app.route("/rendezvous", methods=["GET", "POST"])
def rendezvous():

    # Afficher le formulaire
    if request.method == "GET":
        return render_template("rendezvous.html")

    # Recuperer les informations envoyees
    medecin_id = request.form.get("medecin_id")
    date_rendezvous = request.form.get("date_rendezvous")
    motif = request.form.get("motif")

    # Verifier les champs vides
    if not medecin_id or not date_rendezvous or not motif:
        return "Veuillez remplir tous les champs"

    # Verifier l'identifiant du medecin
    try:
        medecin_id = int(medecin_id)

        if medecin_id <= 0:
            return "Identifiant du medecin invalide"

    except ValueError:
        return "Identifiant du medecin invalide"

    # Verifier la date
    try:
        date_rendezvous = date.fromisoformat(date_rendezvous)

        if date_rendezvous < date.today():
            return "La date doit etre dans le futur"

    except ValueError:
        return "Format de date invalide"

    return "Demande de rendez-vous recue avec succes !"



if __name__ == "__main__":
    app.run(debug=True)
