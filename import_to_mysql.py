import pandas as pd
from sqlalchemy import create_engine, URL
from pathlib import Path
from getpass import getpass

# Project folder
BASE_DIR = Path(__file__).resolve().parent

# CSV file paths
matches_path = BASE_DIR / "data" / "processed" / "matches_clean.csv"
deliveries_path = BASE_DIR / "data" / "processed" / "deliveries_clean.csv"

# Ask for MySQL password securely
password = getpass("Enter MySQL root password: ")

# MySQL connection
connection_url = URL.create(
    "mysql+pymysql",
    username="ipl_user",
    password=password,
    host="localhost",
    port=3306,
    database="ipl_strategy"
)


engine = create_engine(connection_url)

try:
    # Read CSV files
    matches = pd.read_csv(matches_path)
    deliveries = pd.read_csv(deliveries_path)

    # Upload to MySQL
    matches.to_sql(
        "matches",
        con=engine,
        if_exists="replace",
        index=False
    )

    deliveries.to_sql(
        "deliveries",
        con=engine,
        if_exists="replace",
        index=False
    )

    print("Both datasets uploaded successfully!")
    print("Matches:", len(matches))
    print("Deliveries:", len(deliveries))

except Exception as e:
    print("Error occurred:", e)

finally:
    engine.dispose()