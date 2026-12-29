# Zomato Business Intelligence & Delivery Time Prediction Platform

## Project Overview

The **Zomato Business Intelligence & Delivery Time Prediction Platform** is a complete data analytics and machine learning project developed to understand food delivery operations, find business trends, and check how well different machine learning models perform.

The project combines data cleaning, exploratory data analysis, SQL business analysis, machine learning experiments, and an interactive Power BI dashboard. It uses data from different areas of a food delivery business such as customers, restaurants, orders, delivery partners, payments, promotions, weather, and traffic.

## Project Objectives

- Clean and prepare the given datasets for analysis.
- Study customer, restaurant, sales, and delivery trends.
- Answer business-related questions using SQL.
- Build and test models for delivery-time prediction and customer-churn classification.
- Show business findings through reports and Power BI dashboards.
- Document the complete project process and its final outputs.

## Tools and Technologies

- **Python:** Used for data cleaning, analysis, and machine learning.
- **Pandas and NumPy:** Used to work with and manage the data.
- **SQL and MySQL:** Used for database queries and business analysis.
- **SQLAlchemy and PyMySQL:** Used to connect Python with MySQL.
- **Matplotlib and Seaborn:** Used to create charts and visualisations.
- **Scikit-learn:** Used to build and evaluate machine learning models.
- **Jupyter Notebook:** Used to perform the analysis step by step.
- **Power BI:** Used to create interactive business dashboards.

## Project Structure

```text
Zomato_Project/
│
├── .github/
│
├── .vscode/
│   └── settings.json
│
├── data/
│   ├── cleaned/
│   │   ├── cities_cleaned.csv
│   │   ├── customers_cleaned.csv
│   │   ├── restaurants_cleaned.csv
│   │   ├── orders_cleaned.csv
│   │   ├── order_items_cleaned.csv
│   │   ├── menu_cleaned.csv
│   │   ├── delivery_partners_cleaned.csv
│   │   ├── payments_cleaned.csv
│   │   ├── customer_feedback_cleaned.csv
│   │   ├── promotions_cleaned.csv
│   │   ├── weather_cleaned.csv
│   │   └── traffic_cleaned.csv
│   └── transformation_log.csv
│
├── notebooks/
│   └── zomato_analysis.ipynb
│
├── outputs/
│   ├── churn_feature_importance
│   ├── churn_model_comparison
│   ├── regression_feature_importance
│   ├── regression_model_comparison
│   └── regression_predictions
│
├── powerbi/
│   └── Zomato_BI_Delivery_Analytics.pbix
│
├── presentation/
│   └── Zomato_Project_Final_Presentation.pptx
│
├── reports/
│   ├── business_insights_report.pdf
│   └── eda_report.pdf
│
├── sql/
│   └── Zomato_Project_Queries.sql
│
├── src/
│   └── data_pipeline.py
│
├── README.md
└── requirements.txt
```

*The file names shown above represent the files planned for the project. Some file extensions may not be visible in VS Code because of the Explorer settings.*

## Datasets

The project uses 12 datasets that contain information about different parts of the food delivery business:

1. Cities
2. Customers
3. Restaurants
4. Orders
5. Order items
6. Menu
7. Delivery partners
8. Payments
9. Customer feedback
10. Promotions
11. Weather
12. Traffic

All the cleaned CSV files are saved inside the `data/cleaned/` folder. The `transformation_log.csv` file keeps a record of the main data cleaning and standardisation steps.

## Data Cleaning

The Python file `src/data_pipeline.py` connects to the MySQL database and loads all 12 original tables. It then creates cleaned versions of the datasets and performs the following tasks:

- Removes rows that are exact duplicates.
- Changes blank spaces and empty text values into missing values.
- Removes extra spaces and makes text formats consistent.
- Converts selected registration dates, order dates, and joining dates into the correct date format.
- Makes selected city names consistent, such as changing Bangalore to Bengaluru and Bombay to Mumbai.
- Finds invalid numerical values and replaces them with missing values. This includes negative costs, prices, ages, delivery times and speeds, restaurant ratings above 5, and humidity values outside the 0–100 range.
- Saves all cleaned datasets inside the `data/cleaned/` folder.
- Creates `data/transformation_log.csv` to keep a record of the changes made during cleaning.

Before running the pipeline, make sure the MySQL database `zomato_bi` is available on your system and all required Python libraries are installed. The MySQL connection details should also match your system settings. The script asks for the MySQL password when it runs instead of keeping the password directly inside the code.

## SQL Business Analysis

The SQL query file is saved inside the `sql/Zomato_Project_Queries.sql` folder. It contains the business queries created for the project to study different areas, including:

- Sales and revenue
- Customer behaviour
- Restaurant performance
- Delivery operations
- Payments and promotions

These queries help us understand different business activities by using the data stored in the MySQL database.

## Exploratory Data Analysis

The notebook `notebooks/zomato_analysis.ipynb` contains the main analysis work of the project. It is used to explore the datasets, check data quality, create charts, and prepare useful features for machine learning.

The analysis covers customer behaviour, restaurant performance, orders, sales, and delivery patterns. The charts and results help us understand the data and find important business trends.

The detailed findings from this analysis are available in `reports/eda_report.pdf` and `reports/business_insights_report.pdf`.

## Machine Learning

Two machine learning tasks were worked on as part of this project:

### Delivery-Time Prediction

Different regression models were trained and tested to estimate food delivery time. Their performance was compared using evaluation metrics such as MAE, RMSE, and R-squared.

The experiments showed that the tested models were not able to perform much better than a simple baseline prediction. Because of this, the results are presented as an analysis of the available data and the models tested. They are not presented as a ready-to-use delivery-time prediction system.

### Customer-Churn Classification

A classification model was developed to study customer churn and identify customers who may have stopped placing orders. The model used the project's churn definition and different customer-related features.

The evaluation showed that the model still had some limitations, especially when identifying customers who had not churned. Because of these limitations, the results should not be used to make final decisions about individual customers.

The model comparison results, feature importance files, and delivery-time prediction results are saved in the `outputs/` folder for further use and analysis.

## Power BI Dashboard

The Power BI report is saved inside the `powerbi/Zomato_BI_Delivery_Analytics.pbix` file.

The report contains six main pages to show different parts of the business:

1. Executive Overview
2. Sales Dashboard
3. Customer Dashboard
4. Restaurant Dashboard
5. Delivery Dashboard
6. ML Dashboard

City and Date slicers have been added to the relevant business pages. These filters help users explore the dashboard by selecting different cities and dates.

## Reports and Presentation

The `reports/` folder contains two main reports:

- `eda_report.pdf` — Contains the exploratory data analysis, charts, and data-quality findings.
- `business_insights_report.pdf` — Contains business findings, machine learning evaluation results, and recommendations.

The `presentation/` folder contains `Zomato_Project_Final_Presentation.pptx`. It gives a summary of the project, including the workflow, analysis, machine learning results, dashboard, and main recommendations.

## How to Set Up

1. Install Python on your system.
2. Open the terminal inside the project folder.
3. Install all the required libraries using the following command:

   ```bash
   pip install -r requirements.txt
   ```

4. Make sure MySQL is running and the `zomato_bi` database with its source tables is available.
5. Check the MySQL connection settings inside `src/data_pipeline.py`.
6. Run the data pipeline from the project folder whenever a fresh data-cleaning process is needed:

   ```bash
   python src/data_pipeline.py
   ```

7. Open `notebooks/zomato_analysis.ipynb` in Jupyter Notebook or VS Code to view and run the analysis.
8. Open the `.pbix` file in Power BI Desktop to view and explore the dashboards.

**Note:** When the data pipeline runs, it reads the original tables from MySQL and saves the cleaned CSV files along with the transformation log. It does not create the MySQL database or its tables. These must already be available before running the script.

## Project Conclusion

This project brings together SQL, Python, data cleaning, exploratory data analysis, machine learning, and Power BI in one complete workflow. It helped in studying different types of Zomato-related business data and finding useful information about its operations.

The machine learning experiments also helped show why it is important to test models properly and compare their results with a simple baseline. The current delivery-time and customer-churn models still have some limitations. These issues have been included in the project reports instead of showing the models as successful production-ready systems.

---

**Project:** Zomato Business Intelligence & Delivery Time Prediction Platform

**Prepared by:** Tomojit Bhattacharjee