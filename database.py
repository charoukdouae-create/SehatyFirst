import os
import mysql.connector
from dotenv import load_dotenv

load_dotenv()

def obtenir_connexion():
    connexion = mysql.connector.connect(
        host=os.getenv("DB_HOST", "localhost"),
        user=os.getenv("DB_USER", "root"),
        password=os.getenv("DB_PASSWORD"),
        database=os.getenv("DB_NAME", "sehaty")
    )
    return connexion
import mysql.connector
