# 🎬 Netflix Analytics Project (Snowflake + dbt)

This project simulates a **Netflix-style analytics data pipeline** using the  
[MovieLens 20M dataset](https://grouplens.org/datasets/movielens/20m/).

The goal of this project is to gain **hands-on experience with a modern ELT data stack**, focusing on **Snowflake + dbt**, and to apply **software engineering best practices** to analytics engineering.

---

## 📌 Project Overview

The end-to-end pipeline:

**Raw CSVs → Amazon S3 → Snowflake (NETFLIX DB) → dbt (Transformations, Tests, Snapshots, Docs)**

This project demonstrates how raw data can be transformed into **analytics-ready models** using dbt while maintaining data quality, documentation, and lineage.

---

## ⚙️ Tech Stack

- **Snowflake** – Cloud Data Warehouse  
- **Amazon S3** – Cloud Storage (data landing zone)  
- **dbt (Data Build Tool)** – Transformations, Testing, Documentation  

---

## 🧱 Dataset

- **Source:** MovieLens 20M Dataset  
- **Data Includes:**
  - Movies
  - Ratings
  - Tags
  - Genome Tags
  - Genome Scores
  - Links (IMDb, TMDB)

---

## 🏗️ Project Execution Steps

### 1. Data Ingestion
- Downloaded the MovieLens 20M dataset.
- Uploaded raw CSV files to **Amazon S3**.

### 2. Snowflake Setup
- Created a **NETFLIX** database and **RAW** schema.
- Created Snowflake stages and file formats.
- Loaded CSV data from S3 into Snowflake using `COPY INTO`.

### 3. dbt Project Setup
- Initialized a dbt project.
- Configured Snowflake connection using `profiles.yml`.
- Defined **sources** pointing to raw Snowflake tables.

### 4. Data Modeling with dbt
- **Staging Models**
  - Cleaned raw data
  - Standardized column names
  - Applied basic transformations

- **Core Models**
  - Joined datasets (movies, ratings, tags, genome data)
  - Created analytics-ready fact and dimension tables
  - Engineered useful metrics and attributes

### 5. Testing & Data Quality
- Implemented **generic tests**
  - `not_null`
  - `unique`
- Implemented **custom (singular) tests** for business logic validation

### 6. Advanced dbt Features
- **Seeds** – Static reference data
- **Snapshots** – Track historical changes (Slowly Changing Dimensions)
- **Macros** – Reusable SQL logic using Jinja
- **Materializations**
  - Views
  - Tables
  - Incremental models
  - Ephemeral models

### 7. Documentation & Lineage
- Generated documentation using `dbt docs generate`
- Visualized model lineage and dependencies using `dbt docs serve`

---

## 🗂️ Project Structure

```text
DBT-Netflix/
│
├── models/
│   ├── staging/
│   ├── core/
│   └── marts/
│
├── snapshots/
├── seeds/
├── macros/
├── tests/
│
├── dbt_project.yml
├── packages.yml
└── README.md
