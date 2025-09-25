# Snowflake dbt Data Pipeline

This repository contains a data pipeline project using [dbt](https://www.getdbt.com/) for data modeling and [Apache Airflow](https://airflow.apache.org/) (with [Astronomer Cosmos](https://astronomer.io/) integration) for orchestration. The pipeline is designed to run on Snowflake.

## Project Structure

```
.
├── dbt_dag/
│   ├── dags/
│   │   ├── .airflowignore
│   │   └── dbt/
│   │       └── data_pipeline/
│   │           ├── dbt_project.yml
│   │           ├── models/
│   │           ├── macros/
│   │           ├── seeds/
│   │           ├── snapshots/
│   │           ├── tests/
│   │           ├── packages.yml
│   │           └── ...
│   ├── dags/dbt_dag.py
│   ├── Dockerfile
│   ├── requirements.txt
│   └── ...
├── .gitignore
└── README.md
```

## Key Components

- **dbt Project**: Located in `dbt_dag/dags/dbt/data_pipeline/`, containing models, macros, seeds, snapshots, and tests.
- **Airflow DAG**: Defined in `dbt_dag/dags/dbt_dag.py`, orchestrates dbt runs using Astronomer Cosmos.
- **Dockerfile**: For containerized deployment.
- **requirements.txt**: Python dependencies for Airflow and dbt.

## Getting Started

### Prerequisites

- Python 3.8+
- [dbt](https://docs.getdbt.com/docs/installation)
- [Apache Airflow](https://airflow.apache.org/docs/apache-airflow/stable/installation/index.html)
- [Astronomer Cosmos](https://astronomer.github.io/astronomer-cosmos/)
- Access to a Snowflake account

### Setup

1. **Clone the repository:**
   ```
   git clone https://github.com/PrithviMokashi/snowflake-dbt.git
   cd snowflake-dbt
   ```

2. **Set up Python environment:**
   ```
   pip install -r dbt_dag/requirements.txt
   ```

3. **Configure dbt profiles:**
   - Create a `profiles.yml` in your home directory (`~/.dbt/profiles.yml` on Linux/Mac, `%USERPROFILE%\.dbt\profiles.yml` on Windows).
   - Do **not** commit this file; it contains credentials.

4. **Run dbt locally:**
   ```
   cd dbt_dag/dags/dbt/data_pipeline
   dbt run
   ```

5. **Run with Airflow:**
   - Start Airflow and ensure the DAG is detected.
   - Trigger the `dbt_dag` from the Airflow UI or CLI.

### Deployment (Astronomer)

- Use the provided `Dockerfile` for containerized deployment.
