import mysql.connector

def obtenir_connexion():
    connexion = mysql.connector.connect(
        host="localhost",
        user="root",
        password="itirc2005",
        database="sehaty"
    )

    return connexion