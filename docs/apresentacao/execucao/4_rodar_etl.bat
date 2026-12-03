@echo off
rem Roda o ETL de novo (carga incremental) e mostra o log.
call "%~dp0config.bat"
cd /d "%PROJETO%"
%PSQL% -q -P pager=off -f sql\etl\rodar_etl.sql
pause
