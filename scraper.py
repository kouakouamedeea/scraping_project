import time
import random
import mysql.connector
import xml.etree.ElementTree as ET
from datetime import datetime
from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.chrome.options import Options
from webdriver_manager.chrome import ChromeDriverManager
from bs4 import BeautifulSoup

# 🌍 Définition des catégories disponibles sur Jumia
CATEGORIES = {
    "smartphones": "https://www.jumia.ci/smartphones/?page={}",
    "marché": "https://www.jumia.ci/epicerie/",
    "mode": "https://www.jumia.ci/fashion-mode/",
    "informatique": "https://www.jumia.ci/ordinateurs-accessoires-informatique/",
    "electronique": "https://www.jumia.ci/electronique/",
}

# 🎯 Demander à l'utilisateur de choisir une catégorie
print("\n📌 Catégories disponibles :")
for cat in CATEGORIES.keys():
    print(f"- {cat}")

categorie_choisie = input("\n🔍 Entrez la catégorie à scraper : ").strip().lower()
if categorie_choisie not in CATEGORIES:
    print("❌ Catégorie invalide. Utilisation par défaut : 'smartphones'.")
    categorie_choisie = "smartphones"

BASE_URL = CATEGORIES[categorie_choisie]

# 🎯 Nombre de pages à scraper
NUM_PAGES = 5

# 🎯 Configuration de Selenium (mode headless pour rapidité)
options = Options()
options.add_argument("--headless")
options.add_argument("--disable-gpu")
options.add_argument("--window-size=1920x1080")
options.add_argument("--no-sandbox")
options.add_argument("--disable-extensions")
options.add_argument("--disable-images")  # Désactiver les images pour accélérer
options.add_argument("--disable-webgl")  # Éviter les erreurs WebGL

# 🚀 Lancer Selenium
print("🚀 Lancement du navigateur...")
driver = webdriver.Chrome(service=Service(ChromeDriverManager().install()), options=options)

# 📦 Liste pour stocker les données
data = []
date_scraping = datetime.now().strftime("%Y-%m-%d %H:%M:%S")

# 🔁 Scraper plusieurs pages
for page in range(1, NUM_PAGES + 1):
    url = BASE_URL.format(page)
    print(f"🔍 Scraping de la page {page} : {url}")
    driver.get(url)
    time.sleep(1)  # Pause réduite pour accélérer le scraping
    soup = BeautifulSoup(driver.page_source, "html.parser")

    # 📌 Récupérer tous les produits
    products = soup.find_all("article", class_="prd _fb col c-prd")

    # 🔍 Extraire les informations de chaque produit
    for product in products:
        try:
            name = product.find("h3", class_="name").text.strip()
            price = product.find("div", class_="prc").text.strip()
            availability = "En stock" if not product.find("div", class_="sld out") else "Stock épuisé"
            stock_count = random.randint(1, 50) if availability == "En stock" else 0

            data.append({
                "Nom": name,
                "Prix": price,
                "Disponibilité": availability,
                "Stock": stock_count,
                "Date": date_scraping,
                "Catégorie": categorie_choisie  # Ajout de la catégorie
            })
        except Exception as e:
            print(f"⚠️ Erreur lors du scraping d'un produit : {e}")
            continue  # Ignorer les erreurs

# 🚪 Fermer le navigateur Selenium
driver.quit()
print(f"✅ Scraping terminé. {len(data)} produits récupérés.")

# 📁 Sauvegarde des données en fichier XML
def save_to_xml(data, filename="jumia_products.xml"):
    print("📂 Sauvegarde en XML...")
    root = ET.Element("Produits")
    root.set("source", "Jumia")
    root.set("categorie", categorie_choisie)
    root.set("date_scraping", date_scraping)

    for item in data:
        produit = ET.SubElement(root, "Produit")

        ET.SubElement(produit, "Nom").text = item["Nom"]
        ET.SubElement(produit, "Prix").text = item["Prix"]
        ET.SubElement(produit, "Disponibilité").text = item["Disponibilité"]
        ET.SubElement(produit, "Stock").text = str(item["Stock"])
        ET.SubElement(produit, "Date").text = item["Date"]
        ET.SubElement(produit, "Catégorie").text = item["Catégorie"]  # Ajout de la catégorie

    tree = ET.ElementTree(root)
    tree.write(filename, encoding="utf-8", xml_declaration=True)
    print(f"✅ Données enregistrées dans '{filename}'.")

save_to_xml(data, f"jumia_{categorie_choisie}.xml")

# 📂 Sauvegarde dans MySQL
DB_HOST = "localhost"
DB_USER = "root"
DB_PASSWORD = ""
DB_NAME = "jumia_db"

def save_to_database(data):
    print("🛢️ Connexion à la base de données MySQL...")
    try:
        conn = mysql.connector.connect(
            host=DB_HOST,
            user=DB_USER,
            password=DB_PASSWORD,
            database=DB_NAME
        )
        cursor = conn.cursor()

        # 📌 Création de la table si elle n'existe pas
        cursor.execute(""" 
            CREATE TABLE IF NOT EXISTS produits (
                id INT AUTO_INCREMENT PRIMARY KEY,
                nom VARCHAR(255),
                prix VARCHAR(50),
                disponibilite VARCHAR(50),
                stock INT,
                date_scraping DATETIME,
                categorie VARCHAR(50)  -- Ajout de la colonne catégorie
            )
        """)

        # Insérer tous les produits en une seule requête (batch insert pour accélérer)
        insert_query = """
            INSERT INTO produits (nom, prix, disponibilite, stock, date_scraping, categorie)
            VALUES (%s, %s, %s, %s, %s, %s)
        """
        cursor.executemany(insert_query, [
            (item["Nom"], item["Prix"], item["Disponibilité"], item["Stock"], item["Date"], item["Catégorie"]) for item in data
        ])
        conn.commit()
        conn.close()
        print("✅ Données enregistrées dans la base MySQL.")

    except mysql.connector.Error as err:
        print(f"❌ Erreur MySQL : {err}")

save_to_database(data)
