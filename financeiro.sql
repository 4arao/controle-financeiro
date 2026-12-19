-- ============================================================================
-- PROJETO: Controle Financeiro - Análise Exploratória em SQL
-- FONTE: lancamentos_financeiros.csv
-- BANCO: SQLite (DBeaver)
-- ============================================================================

-- 1. Qual foi o faturamento total, o total de despesas e o saldo líquido do semestre?
SELECT 
    ROUND(SUM(CASE WHEN valor > 0 THEN valor ELSE 0 END), 2) AS faturamento_total,
    ROUND(SUM(CASE WHEN valor < 0 THEN valor ELSE 0 END), 2) AS total_despesas,
    ROUND(SUM(valor), 2) AS saldo_liquido
FROM lancamentos_financeiros;


-- 2. Quanto se faturou e quanto se gastou por mês?
SELECT 
    SUBSTR(data, 1, 7) AS mes,
    ROUND(SUM(CASE WHEN valor > 0 THEN valor ELSE 0 END), 2) AS faturamento,
    ROUND(SUM(CASE WHEN valor < 0 THEN valor ELSE 0 END), 2) AS despesas,
    ROUND(SUM(valor), 2) AS saldo_mes
FROM lancamentos_financeiros
GROUP BY SUBSTR(data, 1, 7)
ORDER BY mes;


-- 3. Qual é o peso de cada categoria nas despesas totais?
SELECT 
    categoria,
    ROUND(SUM(valor), 2) AS total_despesa,
    ROUND(SUM(valor) * 100.0 / (SELECT SUM(valor) FROM lancamentos_financeiros WHERE valor < 0), 2) AS percentual_total
FROM lancamentos_financeiros
WHERE valor < 0
GROUP BY categoria
ORDER BY total_despesa ASC;


-- 4. O que está pendente de pagamento e de recebimento neste momento?
SELECT 
    data,
    descricao,
    categoria,
    valor,
    CASE WHEN valor > 0 THEN 'A Receber' ELSE 'A Pagar' END AS tipo_pendencia
FROM lancamentos_financeiros
WHERE status = 'Pendente'
ORDER BY data ASC;


-- 5. Qual seria o saldo em caixa considerando apenas os valores efetivamente pagos?
SELECT 
    ROUND(SUM(CASE WHEN valor > 0 THEN valor ELSE 0 END), 2) AS entradas_pagas,
    ROUND(SUM(CASE WHEN valor < 0 THEN valor ELSE 0 END), 2) AS saidas_pagas,
    ROUND(SUM(valor), 2) AS saldo_realizado_caixa
FROM lancamentos_financeiros
WHERE status = 'Pago';
