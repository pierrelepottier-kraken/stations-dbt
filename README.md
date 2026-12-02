# Stations dbt

`dbt build` crée la table DuckDB `stations` avec deux stations. Le test `positive_bikes` cherche les lignes où `bikes < 0`. Zéro ligne renvoyée signifie que le test passe. [Modèle](models/stations.sql) · [Test SQL](tests/positive_bikes.sql)

En CI, SQLFluff vérifie le SQL, puis dbt exécute le modèle et son test. L’artefact `dbt` de GitHub Actions contient `run_results.json` (statuts) et `manifest.json` (modèle, test et dépendance).

## Sortie Airflow

Les DAG tournent à **6 h 15 UTC**. Dans **Docker Desktop → Volumes**, choisis l’environnement et ouvre **Data**.

| DAG | Volume Docker |
|---|---|
| `stations-dbt-dev` | `kraken-stations-dbt-dev-output` |
| `stations-dbt-prod` | `kraken-stations-dbt-output-prod` |

Le volume contient les deux rapports et la base `stations.duckdb`. Ouvre-la dans DuckDB et affiche les stations.

```sql
select * from stations order by station_id;
```
