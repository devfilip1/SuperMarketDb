@echo off
rem Mostra o ultimo cliente que chegou ao Data Warehouse (estrela e floco).
call "%~dp0config.bat"
%PSQL% -P pager=off -c "SELECT sk_cliente, nome, cidade, estado, versao, atual FROM dw.dim_cliente ORDER BY sk_cliente DESC LIMIT 1;"
%PSQL% -P pager=off -c "SELECT c.sk_cliente, c.nome, ci.nome AS cidade, e.sigla AS uf, e.regiao FROM dw_floco.dim_cliente c JOIN dw_floco.dim_cidade ci ON ci.sk_cidade = c.sk_cidade JOIN dw_floco.dim_estado e ON e.sk_estado = ci.sk_estado ORDER BY c.sk_cliente DESC LIMIT 1;"
pause
