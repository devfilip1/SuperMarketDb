@echo off
rem ============================================================
rem Configuracao usada por todos os atalhos desta pasta.
rem Se voce instalou o PostgreSQL com outra senha, troque abaixo.
rem ============================================================
set PGUSER=postgres
set PGPASSWORD=postgres
set PGHOST=localhost
set PGDATABASE=supermercado
set PGCLIENTENCODING=UTF8
set PSQL="C:\Program Files\PostgreSQL\17\bin\psql.exe"

rem Pasta do projeto (tres niveis acima desta pasta)
for %%I in ("%~dp0..\..\..") do set PROJETO=%%~fI

chcp 65001 > nul
