@echo off
rem Mostra a consulta de roll-up (OLAP) no terminal.
call "%~dp0config.bat"
%PSQL% -P pager=off -f "%~dp0consulta_rollup.sql"
pause
