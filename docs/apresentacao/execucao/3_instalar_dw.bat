@echo off
rem Cria o estrela, o floco, a staging e o ETL, e faz a carga inicial.
call "%~dp0config.bat"
cd /d "%PROJETO%"
%PSQL% -q -P pager=off -f sql\instalar_dw.sql
pause
