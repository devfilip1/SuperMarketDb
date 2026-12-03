@echo off
rem Abre o notebook de mineracao no navegador.
rem Deixe esta janela preta aberta: ela mantem o Jupyter rodando.
call "%~dp0config.bat"
cd /d "%PROJETO%\mineracao"
jupyter notebook mineracao.ipynb
