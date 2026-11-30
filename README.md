# Stations dbt

Ce job crée une table DuckDB `stations` avec deux lignes de démonstration.
Le test SQL vérifie qu’aucune station n’a un nombre négatif de vélos.

Kraken lance le job dans Airflow à 06 h 15 UTC. Dans Docker Desktop, ouvre
**Volumes → kraken-stations-dbt-output → Data** pour retrouver trois fichiers du dernier run.

- `stations.duckdb` contient la table. Pour la lire dans DuckDB, lance `select * from stations order by station_id;`.
- `run_results.json` donne le résultat du modèle et du test.
- `manifest.json` décrit le modèle, le test et leur dépendance.
