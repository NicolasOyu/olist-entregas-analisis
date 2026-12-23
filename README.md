# Olist delivery delays analysis

**Why are e-commerce deliveries late, and how much do delays cost in customer satisfaction?**

An end-to-end data analysis project on real, anonymized data from Olist, a Brazilian marketplace: about 100,000 orders placed between 2016 and 2018.

> 🚧 **Work in progress.** The project is built in stages as part of my [data engineering learning path](https://github.com/NicolasOyu/ruta-ingenieria-datos). Each stage is documented as it is completed.

## The question

Late deliveries hurt marketplaces twice: customers leave bad reviews, and they buy less in the future. This project looks for the drivers of delays (region, seller, product category, season) and measures how delays relate to review scores.

## Data

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (Kaggle, CC BY-NC-SA 4.0). Nine related tables: customers, orders, order items, payments, reviews, products, sellers, geolocation and a category translation table.

The raw CSV files are not stored in this repository. To reproduce the project, download them from Kaggle and extract them into `data/raw/`.

## Stages

| Stage | Tools | Status |
| --- | --- | --- |
| 1. Load and understand the data | PostgreSQL, SQL | 🟡 In progress |
| 2. Explore and find data quality issues | SQL | ⚪ Pending |
| 3. Clean and transform | Python, pandas | ⚪ Pending |
| 4. Dimensional model (star schema) | SQL | ⚪ Pending |
| 5. Dashboard and findings | Power BI | ⚪ Pending |

## Repository structure

```
olist-entregas-analisis/
├── data/raw/         # Kaggle CSV files (ignored by Git)
├── sql/              # Table creation, loading and exploration scripts
└── docs/
    └── decisiones.md # Decision log (in Spanish)
```

## Decisions

Every relevant choice (what to exclude, how to handle missing values, why a model is built a certain way) is logged in [`docs/decisiones.md`](docs/decisiones.md), written in Spanish.

## Author

Nicolás Uribe · [GitHub](https://github.com/NicolasOyu) · [LinkedIn](https://www.linkedin.com/in/nicolas-oyuela-819917389)
