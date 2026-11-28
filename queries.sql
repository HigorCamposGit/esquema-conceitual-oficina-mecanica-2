USE oficina_mecanica;

-- ============================================================================
-- QUERY 1: Recuperacao simples com SELECT e ordenacao com ORDER BY
-- Pergunta: Quais sao as pecas cadastradas no estoque, seus precos unitarios
-- e qual a ordem das pecas mais caras para as mais baratas?
-- ============================================================================
SELECT
    id_peca,
    codigo_peca,
    nome_peca,
    preco_unitario,
    quantidade_estoque
FROM pecas
ORDER BY preco_unitario DESC, nome_peca ASC;


-- ============================================================================
-- QUERY 2: Filtro com WHERE, atributo derivado e ORDER BY
-- Pergunta: Quais ordens de servico ja foram concluidas e autorizadas pelo
-- cliente, e qual o valor final somando o valor adicional e uma simulacao de
-- taxa de descarte ambiental de 5% sobre o valor adicional?
-- ============================================================================
SELECT
    numero_os,
    status_os,
    autorizado_cliente,
    data_emissao,
    data_conclusao,
    valor_adicional,
    ROUND(valor_adicional * 0.05, 2) AS taxa_descarte_estimada,
    ROUND(valor_adicional * 1.05, 2) AS adicional_com_taxa
FROM ordens_servico
WHERE status_os = 'Concluida'
  AND autorizado_cliente = TRUE
ORDER BY data_conclusao DESC;


-- ============================================================================
-- QUERY 3: Juncoes (JOIN) entre clientes, veiculos e ordens de servico
-- com atributo derivado de tempo de atendimento em horas
-- Pergunta: Quais clientes (PF ou PJ) tiveram ordens de servico registradas,
-- quais veiculos foram atendidos e quantas horas corridas duraram as OS
-- concluidas?
-- ============================================================================
SELECT
    c.nome_razao_social AS cliente,
    c.tipo_cliente,
    v.placa,
    CONCAT(v.marca, ' ', v.modelo, ' (', v.ano_fabricacao, ')') AS veiculo,
    os.numero_os,
    os.status_os,
    CASE
        WHEN os.data_conclusao IS NOT NULL
            THEN TIMESTAMPDIFF(HOUR, os.data_emissao, os.data_conclusao)
        ELSE NULL
    END AS horas_corridas_atendimento
FROM clientes AS c
INNER JOIN veiculos AS v
    ON c.id_cliente = v.id_cliente
INNER JOIN ordens_servico AS os
    ON v.id_veiculo = os.id_veiculo
ORDER BY os.data_emissao ASC, c.nome_razao_social ASC;


-- ============================================================================
-- QUERY 4: Juncoes com agregacao, atributo derivado de faturamento total
-- (mao de obra + pecas + adicional), GROUP BY, HAVING e ORDER BY
-- Pergunta: Quais ordens de servico possuem valor total de mao de obra e pecas
-- superior a R$ 800,00, detalhando o total de mao de obra, o total de pecas e
-- o valor total estimado da OS?
-- ============================================================================
SELECT
    os.numero_os,
    c.nome_razao_social AS cliente,
    eq.nome_equipe AS equipe_responsavel,
    os.status_os,
    COALESCE(SUM(DISTINCT oss.quantidade_horas * oss.valor_unitario_cobrado), 0.00) AS total_mao_de_obra,
    COALESCE(SUM(DISTINCT osp.quantidade_peca * osp.preco_unitario_cobrado), 0.00) AS total_pecas,
    os.valor_adicional,
    ROUND(
        COALESCE(SUM(DISTINCT oss.quantidade_horas * oss.valor_unitario_cobrado), 0.00)
        + COALESCE(SUM(DISTINCT osp.quantidade_peca * osp.preco_unitario_cobrado), 0.00)
        + os.valor_adicional,
        2
    ) AS valor_total_os
FROM ordens_servico AS os
INNER JOIN veiculos AS v
    ON os.id_veiculo = v.id_veiculo
INNER JOIN clientes AS c
    ON v.id_cliente = c.id_cliente
INNER JOIN equipes AS eq
    ON os.id_equipe = eq.id_equipe
LEFT JOIN os_servicos AS oss
    ON os.id_os = oss.id_os
LEFT JOIN os_pecas AS osp
    ON os.id_os = osp.id_os
GROUP BY
    os.id_os,
    os.numero_os,
    c.nome_razao_social,
    eq.nome_equipe,
    os.status_os,
    os.valor_adicional
HAVING valor_total_os > 800.00
ORDER BY valor_total_os DESC;


-- ============================================================================
-- QUERY 5: Relacao de equipes e mecanicos com GROUP BY e HAVING
-- Pergunta: Quais equipes possuem 2 ou mais mecanicos alocados e quantos
-- profissionais cada equipe possui?
-- ============================================================================
SELECT
    eq.id_equipe,
    eq.nome_equipe,
    eq.especialidade_principal,
    COUNT(m.id_mecanico) AS total_mecanicos,
    GROUP_CONCAT(m.nome ORDER BY m.nome SEPARATOR ' | ') AS integrantes
FROM equipes AS eq
LEFT JOIN mecanicos AS m
    ON eq.id_equipe = m.id_equipe
GROUP BY
    eq.id_equipe,
    eq.nome_equipe,
    eq.especialidade_principal
HAVING COUNT(m.id_mecanico) >= 2
ORDER BY total_mecanicos DESC, eq.nome_equipe ASC;


-- ============================================================================
-- QUERY 6: Pagamentos recebidos por OS e forma de pagamento
-- Pergunta: Quais ordens de servico tiveram mais de uma forma de pagamento
-- ou valor total pago acima de R$ 1.000,00, e quanto foi pago em cada uma?
-- ============================================================================
SELECT
    os.numero_os,
    c.nome_razao_social AS cliente,
    COUNT(pg.id_pagamento) AS qtd_lancamentos_pagamento,
    GROUP_CONCAT(
        CONCAT(pg.forma_pagamento, ' (R$ ', FORMAT(pg.valor_pago, 2, 'pt_BR'), ')')
        ORDER BY pg.id_pagamento
        SEPARATOR ' + '
    ) AS detalhamento_pagamentos,
    SUM(pg.valor_pago) AS total_pago
FROM ordens_servico AS os
INNER JOIN veiculos AS v
    ON os.id_veiculo = v.id_veiculo
INNER JOIN clientes AS c
    ON v.id_cliente = c.id_cliente
INNER JOIN pagamentos_os AS pg
    ON os.id_os = pg.id_os
GROUP BY
    os.id_os,
    os.numero_os,
    c.nome_razao_social
HAVING SUM(pg.valor_pago) > 1000.00 OR COUNT(pg.id_pagamento) > 1
ORDER BY total_pago DESC;