import os
import uuid
from flask import (Blueprint, abort, redirect, render_template_string,
                   request, send_from_directory, session)
from database import obtenir_connexion

documents = Blueprint("documents", __name__)

# Dossier hors de "static" : les fichiers ne sont pas publics
DOSSIER = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                       "documents_patients")
os.makedirs(DOSSIER, exist_ok=True)

# Extension autorisée et début attendu du fichier
TYPES = {".pdf": b"%PDF", ".png": b"\x89PNG",
         ".jpg": b"\xff\xd8\xff", ".jpeg": b"\xff\xd8\xff"}
TAILLE_MAX = 5 * 1024 * 1024


def requete(sql, valeurs, ecrire=False):
    cx = obtenir_connexion()
    cur = cx.cursor(dictionary=True)
    try:
        cur.execute(sql, valeurs)
        if ecrire:
            cx.commit()
            return []
        return cur.fetchall()
    finally:
        cur.close()
        cx.close()


def medecin_autorise(id_patient):
    id_medecin = session.get("id_medecin")
    if not id_medecin:
        return False
    return bool(requete("""SELECT 1 FROM rendez_vous
        WHERE id_medecin = %s AND id_patient = %s
          AND statut IN ('accepte', 'termine') LIMIT 1""",
        (id_medecin, id_patient)))


def liste(id_patient):
    return requete("""SELECT id_document, nom_original, date_ajout, ajoute_par
        FROM document_patient WHERE id_patient = %s
        ORDER BY date_ajout DESC""", (id_patient,))


PAGE = """<!DOCTYPE html>
<html lang="fr"><head><meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Documents</title>
<link rel="stylesheet" href="{{ url_for('static', filename='style.css') }}">
</head><body class="patient">
<h1>Documents médicaux</h1>
<p>{{ message }}</p>
{% if ajout %}
<form method="POST" enctype="multipart/form-data">
  <input type="file" name="fichier" accept=".pdf,.jpg,.jpeg,.png" required>
  <button>Ajouter (PDF ou image, 5 Mo maximum)</button>
</form>
{% endif %}
{% for d in docs %}
  <p><a href="/documents/{{ d.id_document }}">{{ d.nom_original }}</a><br>
     Ajouté par le {{ d.ajoute_par }}</p>
{% else %}
  <p>Aucun document.</p>
{% endfor %}
<a href="{{ retour }}">Retour</a>
</body></html>"""


def enregistrer(id_patient, ajoute_par):
    """Enregistre le fichier envoyé. Renvoie un message d'erreur, ou ""."""
    f = request.files.get("fichier")
    nom = f.filename if f else ""
    ext = os.path.splitext(nom)[1].lower()
    contenu = f.read(TAILLE_MAX + 1) if f else b""
    if ext not in TYPES or not contenu.startswith(TYPES[ext]):
        return "Seuls les fichiers PDF, JPG et PNG sont acceptés."
    if len(contenu) > TAILLE_MAX:
        return "Fichier trop lourd (5 Mo maximum)."
    fichier = uuid.uuid4().hex + ext
    with open(os.path.join(DOSSIER, fichier), "wb") as sortie:
        sortie.write(contenu)
    requete("""INSERT INTO document_patient
        (id_patient, nom_original, nom_fichier, ajoute_par)
        VALUES (%s, %s, %s, %s)""",
        (id_patient, nom[-200:], fichier, ajoute_par), ecrire=True)
    return ""


@documents.route("/mes-documents")
def mes_documents():
    id_patient = session.get("id_patient")
    if not id_patient:
        return redirect("/connexion")
    return render_template_string(PAGE, docs=liste(id_patient), ajout=False,
                                  message="", retour="/mes-dossiers")


@documents.route("/medecin/patients/<int:id_patient>/documents",
                 methods=["GET", "POST"])
def documents_du_patient(id_patient):
    if not medecin_autorise(id_patient):
        abort(403)
    message = ""
    if request.method == "POST":
        message = enregistrer(id_patient, "médecin")
        if not message:
            return redirect(request.path)
    return render_template_string(PAGE, docs=liste(id_patient), ajout=True,
                                  message=message, retour="/medecin/patients")


@documents.route("/documents/<int:id_document>")
def ouvrir_document(id_document):
    lignes = requete("""SELECT id_patient, nom_original, nom_fichier
        FROM document_patient WHERE id_document = %s""", (id_document,))
    if not lignes:
        abort(404)
    d = lignes[0]
    proprietaire = session.get("id_patient") == d["id_patient"]
    if not proprietaire and not medecin_autorise(d["id_patient"]):
        abort(403)
    return send_from_directory(DOSSIER, d["nom_fichier"],
                               download_name=d["nom_original"])