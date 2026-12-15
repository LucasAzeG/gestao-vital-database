/*views*/

/* Cria uma visão (tabela virtual) salva no banco de dados */
CREATE OR REPLACE VIEW vw_acompanhamento_solicitacoes AS
SELECT
    s.id_solicitacao,
    p.nome AS funcionario,
    m.nome AS medicamento,
    i.quantidade_solicitada,
    i.quantidade_atendida,
    (i.quantidade_solicitada - i.quantidade_atendida) AS quantidade_restante,
    i.status_item,
    CASE
        WHEN i.quantidade_atendida = i.quantidade_solicitada THEN 'Atendimento completo'
        WHEN i.quantidade_atendida > 0 AND i.quantidade_atendida < i.quantidade_solicitada THEN 'Atendimento parcial'
        WHEN i.quantidade_atendida = 0 THEN 'Ainda nao atendido'
        ELSE 'Verificar dados'
    END AS situacao
FROM solicitacao s
INNER JOIN funcionario f ON s.id_funcionario = f.id_funcionario
INNER JOIN pessoa p ON f.id_pessoa = p.id_pessoa
INNER JOIN item_solicitacao i ON s.id_solicitacao = i.id_solicitacao
INNER JOIN medicamento m ON i.id_medicamento = m.id_medicamento
ORDER BY s.id_solicitacao DESC;

SELECT * FROM vw_acompanhamento_solicitacoes;