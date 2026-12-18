# Predictive Maintenance in Manufacturing
### Data Warehouse, ETL, and Machine Learning Classification using PostgreSQL, Python, and Power BI

## Project Overview
Unplanned equipment failures in manufacturing lead to costly downtime, emergency repairs, and delayed production. This project implements an end-to-end **Predictive Maintenance** pipeline that:
1. Stores sensor and equipment records in a **PostgreSQL Data Warehouse** (Star Schema).
2. Performs **ETL (Extract, Transform, Load)** using Python (`pandas` + `SQLAlchemy`).
3. Trains and compares **three supervised classification algorithms** (`Logistic Regression`, `Decision Tree`, and `Random Forest`) using `scikit-learn` with **SMOTE** to handle severe class imbalance.
4. Visualizes equipment health and failure risk using a **Power BI** dashboard.

**Target Task:** Binary classification — predict whether a machine will experience a failure (`1`) or operate normally (`0`).


## Dataset
- **Name:** AI4I 2020 Predictive Maintenance Dataset
- **Source:** UCI Machine Learning Repository (ID: 601)
- **Size:** 10,000 rows, 12 features
- **Features used:**
  - `Type` (Quality variant: L / M / H) → mapped to `type_key`
  - `Air temperature` (K)
  - `Process temperature` (K)
  - `Rotational speed` (rpm)
  - `Torque` (Nm)
  - `Tool wear` (min)
- **Target:** `Machine failure` (`0` = Normal, `1` = Failure)
- **Class Distribution:** 9,661 Normal (96.61%) / 339 Failure (3.39%) — severe class imbalance.

---

## Tech Stack & Tools
| Layer | Tool / Library |
|---|---|
| Data Warehouse | PostgreSQL |
| ETL | Python (`pandas`, `SQLAlchemy`, `psycopg2`) |
| Machine Learning | Python (`scikit-learn`, `imbalanced-learn`) |
| Visualization | Microsoft Power BI |
| Notebooks | Jupyter Notebook (VS Code) |
| Plotting | `matplotlib`, `seaborn` |

---

## Data Warehouse Design (Star Schema)

<img width="1096" height="1094" alt="predictive_machine_star_schema" src="https://github.com/user-attachments/assets/80b7920f-5715-4265-827f-7962f612b7a4" />

## PowerBI Dashboard 
<img width="1594" height="1316" alt="predictive_maintenance_dash" src="https://github.com/user-attachments/assets/17c06fea-060b-4360-bc56-1012113fd918" />

