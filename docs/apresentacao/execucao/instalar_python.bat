@echo off
rem Instala as bibliotecas da mineracao e o Jupyter (rode uma vez so).
call "%~dp0config.bat"
cd /d "%PROJETO%"
python -m pip install -r mineracao\requirements.txt
pause
