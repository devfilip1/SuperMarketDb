@echo off
rem Confere se tudo que a execucao precisa esta instalado e conecta no banco.
call "%~dp0config.bat"
echo === Git
git --version || echo FALTA: instale o Git
echo === Java
java -version 2>&1 | find "version" || echo FALTA: instale o JDK
echo === Python
python --version || echo FALTA: instale o Python (marque "Add python.exe to PATH")
echo === Jupyter e bibliotecas
python -c "import pandas, sklearn, mlxtend, notebook, psycopg2; print('ok')" || echo FALTA: rode instalar_python.bat
echo === PostgreSQL
%PSQL% -d postgres -tAc "SELECT 'conectou: ' || version()" || echo FALTA: PostgreSQL 17 instalado e senha certa em config.bat
echo.
echo Se nenhuma linha comeca com FALTA, esta tudo pronto.
pause
