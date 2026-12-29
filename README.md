# Zomato Business Intelligence & Delivery Time Prediction Platform

## Project Overview

The **Zomato Business Intelligence & Delivery Time Prediction Platform** is a complete data analytics and machine learning project developed to understand food delivery operations, find business trends, and check how different machine learning models perform.

The project brings together data cleaning, exploratory data analysis, SQL-based business analysis, machine learning experiments, and an interactive Power BI dashboard. It uses data from different parts of a food delivery business, including customers, restaurants, orders, delivery partners, payments, promotions, weather, and traffic.

## Project Objectives

- Clean and prepare the given datasets for analysis.
- Study customer, restaurant, sales, and delivery trends.
- Answer business-related questions using SQL.
- Build and test models for delivery-time prediction and customer-churn classification.
- Show the business findings through reports and Power BI dashboards.
- Document the complete project process and its final outputs.

## Architecture

The project follows a simple workflow where data moves through different stages before the final results are created. MySQL is used to store the original data. The Python pipeline cleans the data and saves it as CSV files. The Jupyter Notebook is used for analysis and machine learning experiments. SQL and Power BI are then used to study the business data and present the findings.

```text
12 source tables in MySQL (zomato_bi)
              |
              v
      Python data pipeline
        src/data_pipeline.py
              |
              v
   Cleaned CSV files + transformation log
        data/cleaned/
              |
        +-----+------------------+
        |                        |
        v                        v
  SQL business analysis    Jupyter analysis
  sql/                     notebooks/
        |                        |
        |                 EDA, features and
        |                 model experiments
        |                        |
        |                  Saved model and
        |                  analysis outputs
        |                        |
        +------------+-----------+
                     |
                     v
        Power BI dashboards and reports
        powerbi/ and reports/
                     |
                     v
             Business insights and
             final presentation
```

The current project uses one main Python script for data cleaning and one Jupyter Notebook for the analysis work. The trained model files are stored in the `models/` folder. Other results such as model comparisons, predictions, and feature importance files are saved in the `outputs/` folder.

## Tools and Technologies

- **Python:** Used for data cleaning, analysis, and machine learning.
- **Pandas and NumPy:** Used to work with and manage the data.
- **SQL and MySQL:** Used for database queries and business analysis.
- **SQLAlchemy and PyMySQL:** Used to connect Python with MySQL.
- **Matplotlib and Seaborn:** Used to create charts and visualisations.
- **Scikit-learn:** Used to build and test machine learning models.
- **Jupyter Notebook:** Used to perform the analysis step by step.
- **Power BI:** Used to create interactive business dashboards.

## Project Structure

```text
Zomato_Project/
│
├── .github/
│
├── .vscode/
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
├── models/
│   ├── delivery_time_best_model.joblib
│   └── churn_classification_models.joblib
│
├── notebooks/
│   └── zomato_analysis.ipynb
│
├── outputs/
│   ├── churn_feature_importance.csv
│   ├── churn_model_comparison.csv
│   ├── regression_feature_importance.csv
│   ├── regression_model_comparison.csv
│   └── regression_predictions.csv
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
├── screenshots/
│   ├── executive_overview.png
│   ├── sales_dashboard.png
│   └── ml_dashboard.png
│
├── sql/
│   └── Zomato_Project_Queries.sql
│
├── src/
│   └── data_pipeline.py
│
├── .gitignore
├── README.md
└── requirements.txt
```

## Datasets

The project uses 12 datasets that cover the main areas of a food delivery business:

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

All the cleaned CSV files are saved inside the `data/cleaned/` folder. The `transformation_log.csv` file keeps a record of the main data cleaning and formatting changes made during the process.

## Data Cleaning

The Python pipeline in `src/data_pipeline.py` connects to the MySQL database and loads all 12 original tables. It then creates cleaned copies of the datasets and performs the following tasks:

- Removes rows that contain exactly the same data.
- Changes blank spaces and empty text values into missing values.
- Removes extra spaces and makes text formats consistent.
- Converts selected registration dates, order dates, and joining dates into the correct date format.
- Makes selected city names consistent, such as changing Bangalore to Bengaluru and Bombay to Mumbai.
- Finds incorrect numerical values and replaces them with missing values. This includes negative costs, prices, ages, delivery times, and speeds, restaurant ratings above 5, and humidity values outside the 0–100 range.
- Saves the cleaned datasets inside the `data/cleaned/` folder.
- Creates `data/transformation_log.csv` to keep track of the changes made during data cleaning.

Before running the pipeline, make sure the MySQL database `zomato_bi` is available on your computer and all the required Python packages are installed. The MySQL connection details should also match your system settings. The script asks for the MySQL password when it runs instead of saving the password directly in the code.

## SQL Business Analysis

The SQL query file is saved inside `sql/Zomato_Project_Queries.sql`. It contains the business queries created for this project to study different areas of the business, such as:

- Sales and revenue
- Customer behaviour
- Restaurant performance
- Delivery operations
- Payments and promotions

These queries help us understand different business activities by using the information stored in the MySQL database.

## Exploratory Data Analysis

The notebook `notebooks/zomato_analysis.ipynb` contains the main analysis work of the project. It is used to explore the datasets, check data quality, create charts, and prepare useful features for the machine learning tasks.

The analysis covers customer behaviour, restaurant performance, orders, sales, and delivery patterns. Different charts and visualisations help us understand the data and find important business trends.

The detailed findings from this analysis are saved in `reports/eda_report.pdf` and `reports/business_insights_report.pdf`.

## Machine Learning

Two machine learning tasks were explored as part of this project:

### Delivery-Time Prediction

Different regression models were trained and tested to predict food delivery time. Their performance was compared using evaluation metrics such as MAE, RMSE, and R-squared.

The experiments showed that the tested models were not able to perform much better than a simple baseline prediction. Because of this, the results are shown as an analysis of the available data and the models tested. They are not presented as a ready-to-use delivery-time prediction system.

### Customer-Churn Classification

A classification model was explored to identify customers who may have stopped placing orders. The model used the project's churn definition and different customer-related features.

The evaluation showed that the model still had some limitations, especially when identifying customers who had not churned. Because of these limitations, the results should not be used to make final decisions about individual customers.

The model comparison results, feature importance files, and delivery-time prediction results are saved in the `outputs/` folder for further analysis.

## Power BI Dashboard

The Power BI report is saved inside the `powerbi/Zomato_BI_Delivery_Analytics.pbix` file.

The report contains six main pages that show different parts of the business:

1. Executive Overview
2. Sales Dashboard
3. Customer Dashboard
4. Restaurant Dashboard
5. Delivery Dashboard
6. ML Dashboard

City and Date slicers have been added to the relevant business pages. These filters allow users to select different cities and dates and explore the dashboard results more easily.

## Screenshots

### Executive Overview
![Executive Overview](screenshots/executive_overview.png)

### Sales Dashboard
![Sales Dashboard](screenshots/sales_dashboard.png)

### ML Dashboard
![ML Dashboard](screenshots/ml_dashboard.png)

## Reports and Presentation

The `reports/` folder contains two main reports:

- `eda_report.pdf` — Contains the exploratory data analysis, charts, and data-quality findings.
- `business_insights_report.pdf` — Contains the main business findings, model evaluation results, and recommendations.

The `presentation/` folder contains `Zomato_Project_Final_Presentation.pptx`. It gives an overview of the complete project, including the workflow, analysis, machine learning results, Power BI dashboard, and recommendations.

## How to Set Up

1. Install Python on your computer.
2. Open a terminal inside the project folder.
3. Install all the required Python libraries using this command:

   ```bash
   pip install -r requirements.txt
   ```

4. Make sure MySQL is running and the `zomato_bi` database with all its source tables is available.
5. Check the MySQL connection settings inside `src/data_pipeline.py`.
6. Run the data pipeline from the project folder whenever a fresh data-cleaning process is needed:

   ```bash
   python src/data_pipeline.py
   ```

7. Open `notebooks/zomato_analysis.ipynb` in Jupyter Notebook or VS Code to view and run the analysis.
8. Open the `.pbix` file in Power BI Desktop to explore the dashboards.

**Note:** When the data pipeline runs, it reads the original tables from MySQL and saves the cleaned CSV files along with the transformation log. It does not create the MySQL database or its tables. The database and tables must already be available before running the script.

## Future Improvements

There are a few things that can be improved in the project in the future:

- Improve delivery-time prediction by checking more operational features, data quality, delivery-time patterns, and model testing methods.
- Review the customer-churn definition and handle the class imbalance properly. Models can also be tested further to improve the identification of customers who have not churned.
- Divide the main notebook and data pipeline into smaller reusable files for data loading, cleaning, feature creation, and machine learning.
- Add automatic tests and data checks to make sure the pipeline and model inputs are working correctly.
- Add dashboard screenshots and previews to this README so that the Power BI results can be viewed more easily on GitHub.
- Add more details about database setup, project settings, and model versions to make the project easier to run again.

These are some ideas for future improvements. They are not included as completed features in the current project.

## Project Conclusion

This project brings together SQL, data cleaning, exploratory data analysis, machine learning, and Power BI in one complete workflow. It helped me understand different types of Zomato-related business data and find useful information about its operations.

The machine learning experiments also helped me understand why it is important to test models properly and compare their results with a simple baseline. The current regression and churn models still have some limitations. These limitations have been clearly mentioned in the project instead of presenting the models as successful production-ready prediction systems.

---

**Project:** Zomato Business Intelligence & Delivery Time Prediction Platform

**Prepared by:** Tomojit Bhattacharjee

## License

This project was developed for academic and educational purposes.
All rights to the original datasets and third-party resources remain
with their respective owners.