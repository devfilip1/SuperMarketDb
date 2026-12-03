-- Consulta OLAP R1 (roll-up no Tempo), usada na demonstracao.
-- As linhas TOTAL sao os subtotais que o ROLLUP gera sozinho.
SELECT CASE WHEN GROUPING(t.ano) = 1 THEN 'TOTAL GERAL' ELSE t.ano::TEXT END            AS ano,
       CASE WHEN GROUPING(t.trimestre) = 1 THEN 'TOTAL' ELSE t.trimestre::TEXT || 'º tri' END AS trimestre,
       CASE WHEN GROUPING(t.mes) = 1 THEN 'TOTAL' ELSE t.nome_mes END                   AS mes,
       COUNT(DISTINCT f.numero_cupom)                                                     AS cupons,
       SUM(f.valor_total)                                                                 AS faturamento
FROM dw.fato_venda f
JOIN dw.dim_tempo t ON t.sk_tempo = f.sk_tempo
GROUP BY ROLLUP (t.ano, t.trimestre, (t.mes, t.nome_mes))
ORDER BY t.ano NULLS LAST, t.trimestre NULLS LAST, t.mes NULLS LAST;
