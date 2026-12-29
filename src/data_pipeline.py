import pandas as pd
import numpy as np
from sqlalchemy import create_engine, URL
from getpass import getpass
from pathlib import Path
# Project folders
PROJECT_DIR = Path(__file__).resolve().parent.parent
CLEANED_DIR = PROJECT_DIR / "data" / "cleaned"

CLEANED_DIR.mkdir(parents=True, exist_ok=True)

# Connect to MySQL
db_password = getpass("MySQL password: ")

connection_url = URL.create(
    "mysql+pymysql",
    username="root",
    password=db_password,
    host="127.0.0.1",
    port=3306,
    database="zomato_bi"
)

engine = create_engine(connection_url)

# Load all 12 original tables
table_names = [
    "cities",
    "customers",
    "restaurants",
    "orders",
    "order_items",
    "menu",
    "delivery_partners",
    "payments",
    "customer_feedback",
    "promotions",
    "weather",
    "traffic"
]

data = {}
for table in table_names:
    data[table] = pd.read_sql(
        f"SELECT * FROM `{table}`",
        engine
    )

print("All raw tables loaded")
for table, df in data.items():
    print(table, df.shape)


# Created cleaned copies of all raw tables
cleaned_data = {}
for table, df in data.items():
    clean_df = df.drop_duplicates().copy()

    # Replace blank and whitespace only strings with nan
    text_columns = clean_df.select_dtypes(
        include=["object"]
    ).columns

    for column in text_columns:
        clean_df[column] = clean_df[column].replace(
            r"^\s*$",
            np.nan,
            regex=True
        )

    cleaned_data[table] = clean_df

# standardised text columns
for table, df in cleaned_data.items():
    text_columns = df.select_dtypes(
        include=["object"]
    ).columns

    for column in text_columns:
        df[column] = df[column].str.strip().str.title()

print("Text standardisation complete")

# Convert date columns into datetime format
date_columns = {
    "customers": ["RegistrationDate"],
    "orders": ["OrderDate"],
    "delivery_partners": ["JoiningDate"]
}

for table, columns in date_columns.items():
    for column in columns:
        cleaned_data[table][column] = pd.to_datetime(
            cleaned_data[table][column],
            format="mixed",
            errors="coerce"
        )

print("Date conversion complet")

# Standardised irregular city names
city_mapping = {
    "Bangalore": "Bengaluru",
    "Banglore": "Bengaluru",
    "Bombay": "Mumbai",
    "Calcutta": "Kolkata"
}

for table, df in cleaned_data.items():
    for column in df.select_dtypes(include=["object"]).columns:
        df[column] = df[column].replace(city_mapping)
print("City name standardisation complete")

# Correct invalid numeric values
# Orders
cleaned_data["orders"]["FoodCost"] = (
    cleaned_data["orders"]["FoodCost"].mask(
        cleaned_data["orders"]["FoodCost"] < 0
    )
)

cleaned_data["orders"]["DeliveryTimeMinutes"] = (
    cleaned_data["orders"]["DeliveryTimeMinutes"].mask(
        cleaned_data["orders"]["DeliveryTimeMinutes"] < 0
    )
)

# customers
cleaned_data["customers"]["Age"] = (
    cleaned_data["customers"]["Age"].mask(
        cleaned_data["customers"]["Age"] < 0
    )
)

# rstaurants
cleaned_data["restaurants"]["Rating"] = (
    cleaned_data["restaurants"]["Rating"].mask(
        cleaned_data["restaurants"]["Rating"] > 5
    )
)

cleaned_data["restaurants"]["AverageCost"] = (
    cleaned_data["restaurants"]["AverageCost"].mask(
        cleaned_data["restaurants"]["AverageCost"] < 0
    )
)

# Menu
cleaned_data["menu"]["Price"] = (
    cleaned_data["menu"]["Price"].mask(
        cleaned_data["menu"]["Price"] < 0
    )
)

#delivery partners
cleaned_data["delivery_partners"]["AverageDeliveryTime"] = (
    cleaned_data["delivery_partners"]["AverageDeliveryTime"].mask(
        cleaned_data["delivery_partners"]["AverageDeliveryTime"] < 0
    )
)

#weather
cleaned_data["weather"]["Humidity"] = (
    cleaned_data["weather"]["Humidity"].mask(
        (cleaned_data["weather"]["Humidity"] < 0) |
        (cleaned_data["weather"]["Humidity"] > 100)
    )
)
# traffic
cleaned_data["traffic"]["AverageSpeed"] = (
    cleaned_data["traffic"]["AverageSpeed"].mask(
        cleaned_data["traffic"]["AverageSpeed"] < 0
    )
)
print("Invalid numeric values cleaned ")

print("\nDuplicate removal and blankvalue cleaning complete")
for table, df in cleaned_data.items():
    print(table, df.shape)

engine.dispose() 




# Saving the cleaned datasets
for table, df in cleaned_data.items():
    file_path = CLEANED_DIR / f"{table}_cleaned.csv"
    df.to_csv(file_path, index=False)

    print(f"Saved: {file_path.name}")
print("\nAll 12 cleaned datasets saved")


# Generated transformation log
log_data = [
    ["All tables", "Removed exact duplicate rows"],
    ["All tables", "Replaced blank strings with missing values"],
    ["All tables", "Standardised text by trimming spaces and title casing"],
    ["customers", "Converted RegistrationDate to datetime"],
    ["orders", "Converted OrderDate to datetime"],
    ["delivery_partners", "Converted JoiningDate to datetime"],
    ["City columns", "Standardised Bangalore, Banglore, Bombay and Calcutta"],
    ["orders", "Replaced negative FoodCost and DeliveryTimeMinutes with NaN"],
    ["customers", "Replaced negative Age with NaN"],
    ["restaurants", "Replaced invalid Rating and AverageCost with NaN"],
    ["menu", "Replaced negative Price with NaN"],
    ["delivery_partners", "Replaced negative AverageDeliveryTime with NaN"],
    ["weather", "Replaced invalid Humidity values with NaN"],
    ["traffic", "Replaced negative AverageSpeed with NaN"]
]

transformation_log = pd.DataFrame(
    log_data,
    columns=["Dataset", "Transformation"]
)
log_path = PROJECT_DIR / "data" / "transformation_log.csv"
transformation_log.to_csv(log_path, index=False)
print("\ntransformation log save")


