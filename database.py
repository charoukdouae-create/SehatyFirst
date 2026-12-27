import os
import mysql.connector
from dotenv import load_dotenv

load_dotenv()

def obtenir_connexion():
    return mysql.connector.connect(
        host=os.getenv("DB_HOST"),
        port=int(os.getenv("DB_PORT", "4000")),
        user=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD"),
        database=os.getenv("DB_NAME", "sehaty"),
        ssl_ca=os.getenv("CA_PATH", "/etc/ssl/certs/ca-certificates.crt"),
        ssl_verify_cert=True,
        ssl_verify_identity=True
    )
