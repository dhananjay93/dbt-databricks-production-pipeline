# dbt-databricks-cicd

End-to-end **Data Engineering** project using **dbt on Databricks** with **production-grade CI/CD**, environment separation, testing, and best practices.

This repository demonstrates how dbt can be used in a real-world enterprise setup rather than a toy tutorial.

---

## 🔍 Project Overview

This project models raw data into **analytics-ready tables** using dbt, following modern Analytics Engineering principles:

* Clear **dev / prod** environment separation
* Strong **data quality checks**
* Reproducible builds via CI/CD
* Databricks as the execution engine
* dbt best practices for scalability and maintainability

---

## 🏗️ Architecture

```
Raw Sources (Databricks)
        ↓
    Bronze Models
        ↓
    Silver Models
        ↓
    Gold Models
        ↓
Analytics / BI / ML Consumers
```

* **Bronze**: Minimal transformations, schema alignment
* **Silver**: Business logic, joins, deduplication
* **Gold**: Analytics-ready fact and dimension tables

---

## 🧰 Tech Stack

* **dbt Core**
* **Databricks (Spark SQL)**
* **GitHub**
* **CI/CD (GitHub Actions)**
* **YAML-based testing & documentation**

---

## 🌱 Environments

| Environment | Purpose                     |
| ----------- | --------------------------- |
| **dev**     | Local development & testing |
| **prod**    | Production builds via CI/CD |

Environment-specific configurations are managed through **dbt profiles and environment variables**.

---

## ✅ Data Quality & Testing

This project uses dbt’s testing framework to ensure trust in data:

* `not_null`
* `unique`
* `accepted_values`
* Custom generic tests
* Severity levels (`warn` vs `error`)

Example:

```yaml
columns:
  - name: order_id
    tests:
      - not_null
      - unique
```

---

## 🔁 CI/CD Workflow

On every pull request and merge to `main`:

1. Install dbt dependencies
2. Run `dbt deps`
3. Run `dbt build`
4. Fail fast on test or model errors

This ensures **only validated transformations reach production**.

---

## 🚀 Running Locally

### 1️⃣ Install dbt adapter

```bash
pip install dbt-databricks
```

### 2️⃣ Validate setup

```bash
dbt debug
```

### 3️⃣ Run models

```bash
dbt build --target dev
```

---

## 🔐 Security & Best Practices

* No credentials committed to Git
* Secrets injected via environment variables
* `profiles.yml` excluded from version control
* Production builds run only via CI/CD

---

## 📈 Why this project matters

This repo reflects how dbt is used in **real production analytics systems**:

* Clear layering strategy
* Strong testing discipline
* CI/CD-driven deployments
* Designed for scale, not demos

---

## 👤 Author

**Dhananjay Hawal**
Senior Analytics / Data Engineer

* GitHub: [https://github.com/dhananjay93](https://github.com/dhananjay93)
* LinkedIn: [https://www.linkedin.com/in/dhananjayhawal/](https://www.linkedin.com/in/dhananjayhawal/)

