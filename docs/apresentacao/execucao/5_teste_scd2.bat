@echo off
rem Muda a cidade de uma cliente, faz uma venda nova e mostra o SCD tipo 2.
call "%~dp0config.bat"
cd /d "%PROJETO%"
%PSQL% -q -P pager=off -f sql\etl\03_teste_scd2_incremental.sql
pause
