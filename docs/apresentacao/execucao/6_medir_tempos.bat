@echo off
rem Roda a mesma consulta 30 vezes no OLTP, no estrela e no floco.
call "%~dp0config.bat"
cd /d "%PROJETO%"
python mineracao\medir_tempos.py
pause
