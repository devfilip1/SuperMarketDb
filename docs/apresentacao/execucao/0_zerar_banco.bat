@echo off
rem Cria o banco supermercado (se nao existir) e apaga tudo dentro dele.
rem Rode LOGO ANTES de gravar: a CargaDados so roda com o banco vazio.
call "%~dp0config.bat"
%PSQL% -d postgres -tAc "SELECT 1 FROM pg_database WHERE datname = 'supermercado'" | find "1" > nul || %PSQL% -d postgres -c "CREATE DATABASE supermercado"
%PSQL% -q -c "DROP SCHEMA IF EXISTS dw, dw_floco, stg, etl CASCADE; DROP SCHEMA public CASCADE; CREATE SCHEMA public;"
echo.
echo Banco zerado. Proximo passo: rodar a CargaDados no Eclipse.
pause
