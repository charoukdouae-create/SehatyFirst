
# LISTE DES SPECIALITES MEDICALES


specialites_valides = [
    "Médecine générale",
    "Cardiologie",
    "Dermatologie",
    "Pédiatrie",
    "Gynécologie",
    "psychiatrie",
    "Orthopédie",
    "Neurologie",
    "Oncologie",
    "Diabétologie, endocrinologie et syndrome des ovaires polykystiques",
    "Oto-rhino-laryngologie (ORL)",
    "Ophtalmologie",
    "Néphrologie",
    "Gastro-entérologie",
    "Médecine interne",
    "Dentisterie"
]



# LISTE DES QUARTIERS D'OUJDA


quartiers_valides = [
    "Centre-ville",
    "Lazaret",
    "Hay Al Qods",
    "Sidi Yahya",
    "Hay Al Massira",
    "Hay Andalous",
    "Hay Salam",
    "Hay Al Wifaq",
    "Hay Filahi",
    "Village Toba",
    "Village Si Lakhdar",
    "Village Nagadi",
    "Hay Lmarche",
    "El Aounia",
    "Village Jdid",
    "Hay El Hassani",
    "Vietnam",
    "Souk Laghzale",
    "Hay Mohamadi",
    "Tennis",
    "Lafaguigue",
    "Mir Ali",
    "Lamhala",
    "Oued Nachef",
    "Medicina",
    "Castillo de Agua",
    "Kodaan",
    "Maqsem",
    "Bouknadl",
    "Nueva Medina",
    "Chaouf",
    "Boudir",
    "Dhar Lamhalla",
    "Mexico",
    "Al Fath",
    "Riad",
    "Al Jaouhara",
    "Ennsar",
    "Hay Saâda",
    "Rja f Allah",
    "Al Irfane",
    "Les Iris",
    "Hay Errabie",
    "Hay Al Hikma",
    "Al Zaytoun",
    "Al Wahda",
    "Derb Mbasso",
    "Route Tayret",
    "Berramdane",
    "Moulay Miloud",
    "Moulay Mostfa",
    "Benkhirane",
    "Sammara",
    "Amudu",
    "Bangladesh",
    "Hay Al Amal"
]

# FONCTION DE RECHERCHE


def rechercher_medecins(specialite, quartier):

    # Vérifier si la spécialité est renseignée

    if not specialite:
        return {
            "erreur": "Veuillez choisir une spécialité."
        }

    # Vérifier si le quartier est renseigné

    if not quartier:
        return {
            "erreur": "Veuillez choisir un quartier."
        }

    # Vérifier si la spécialité existe

    if specialite not in specialites_valides:
        return {
            "erreur": "Spécialité invalide."
        }

    # Vérifier si le quartier existe

    if quartier not in quartiers_valides:
        return {
            "erreur": "Quartier invalide."
        }

    # Les critères sont valides

    return {
        "message": "Critères de recherche valides.",
        "specialite": specialite,
        "quartier": quartier,
        "medecins": []
    }