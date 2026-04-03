docker compose down
docker compose up -d
docker ps
python3 sql/csv2mssql.sql

# pxf init
docker exec -it gp-master bash
mkdir -p /usr/local/pxf/servers/mssql
pxf restart


docker exec -it gp-master psql -U gpadmin -d gpadmin -f /sql/external_tables_greenplum.sql
docker exec -it gp-master psql -U gpadmin -d gpadmin -f /sql/internal_tables_greenplum.sql
docker exec -it gp-master psql -U gpadmin -d gpadmin -f /sql/segment_analysis.sql
python3 ./scripts/py/distribution_analysis_plot.py
docker exec -it gp-master psql -U gpadmin -d gpadmin -f /scripts/queries_and_explain.sql
docker exec -it gp-master psql -U gpadmin -d gpadmin -f /scripts/alternative_distribution_keys.sql
#powershell -ExecutionPolicy Bypass -File scripts\prepare_gpfdist_data.ps1
#docker compose up -d gpfdist
#docker exec -it gp-master psql -U gpadmin -d gpadmin -f /scripts/gpfdist_external_table.sql