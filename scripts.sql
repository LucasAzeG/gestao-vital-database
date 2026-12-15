/*Todos os Selects*/

/* ============================================================================
   1. TABELA PESSOA (Tabela Base / Independente)
   Por que vem primeiro? Porque 'funcionario' depende do 'id_pessoa' gerado aqui.
   Insere 3 pessoas físicas com CPFs únicos para evitar erro de duplicidade (UK).
   ============================================================================ */
INSERT INTO pessoa (nome, cpf, data_nascimento, sexo, telefone, email)
VALUES
('Carlos Henrique', 11111111111, '1985-05-10', 'M', 79999999901, 'carlos@hospital.com'),
('Mariana Souza', 22222222222, '1992-08-15', 'F', 79999999902, 'mariana@hospital.com'),
('Ana Paula Santos', 33333333333, '1988-03-20', 'F', 79999999903, 'ana@hospital.com');

/* Consulta de verificação: lista todos os registros inseridos na tabela pessoa */
SELECT * FROM pessoa;

/* Comandos de manutenção (usar apenas se precisar resetar a tabela de testes):
   Desativa temporariamente a checagem de chaves estrangeiras, limpa todos os
   dados e reinicia o AUTO_INCREMENT para 1, e reativa a segurança em seguida. */
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE pessoa;
SET FOREIGN_KEY_CHECKS = 1;


/* ============================================================================
   2. TABELA FUNCIONARIO (Depende de 'pessoa')
   Vincula cada 'id_pessoa' (1, 2 e 3) a um cargo e registro profissional.
   - id_funcionario 1 -> Carlos (Farmacêutico - CRF)
   - id_funcionario 2 -> Mariana (Enfermeira - COREN)
   - id_funcionario 3 -> Ana Paula (Médica - CRM)
   ============================================================================ */
INSERT INTO funcionario
(id_pessoa, cargo, conselho_profissional, numero_registro, uf_registro, especialidade, data_admissao)
VALUES
(1, 'Farmaceutico', 'CRF', '12345', 'SE', 'Farmacia Hospitalar', '2024-01-10'),
(2, 'Enfermeira', 'COREN', '67890', 'SE', 'Enfermagem', '2023-06-15'),
(3, 'Medica', 'CRM', '54321', 'SE', 'Clinica Geral', '2022-03-01');

/* Bloco de reset da tabela funcionario (mesma lógica do bloco anterior) */
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE funcionario;
SET FOREIGN_KEY_CHECKS = 1;

/* Consulta de verificação: confirma os IDs gerados para os funcionários */
SELECT * FROM funcionario;


/* ============================================================================
   3. TABELA MEDICAMENTO (Tabela Base / Independente)
   Cadastra o catálogo de fármacos do hospital (IDs 1 a 4).
   Deve ser populada antes de 'estoque', 'item_solicitacao' e 'analise_ia'.
   ============================================================================ */
INSERT INTO medicamento
(nome, principio_ativo, descricao, dosagem, forma_farmaceutica, unidade_medida, tipo_medicamento, classificacao_tarja, exige_prescricao)
VALUES
('Dipirona', 'Dipirona sodica', 'Analgesico e antitermico', '500 mg', 'Comprimido', 'Unidade', 'Generico', 'Tarja vermelha', 'Sim'),
('Amoxicilina', 'Amoxicilina', 'Antibiotico', '500 mg', 'Capsula', 'Unidade', 'Generico', 'Tarja vermelha', 'Sim'),
('Losartana', 'Losartana potassica', 'Anti-hipertensivo', '50 mg', 'Comprimido', 'Unidade', 'Generico', 'Tarja vermelha', 'Sim'),
('Paracetamol', 'Paracetamol', 'Analgesico e antitermico', '750 mg', 'Comprimido', 'Unidade', 'Generico', 'Sem tarja', 'Nao');

/* Bloco de reset da tabela funcionario (mesma lógica do bloco anterior) */
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE medicamento;
SET FOREIGN_KEY_CHECKS = 1;

/* Consulta de verificação: confirma os IDs gerados para medicamentos */
SELECT * FROM medicamento;


/* ============================================================================
   4. TABELA ESTOQUE (Depende de 'medicamento')
   Registra os lotes físicos disponíveis para cada 'id_medicamento' (1 a 4),
   controlando validade, localização, saldo atual e nível mínimo de alerta.
   ============================================================================ */
INSERT INTO estoque
(id_medicamento, lote, data_validade, quantidade_atual, quantidade_minima, localizacao, status_estoque)
VALUES
(1, 'DIP001', '2027-12-30', 150, 50, 'Farmacia A - Prateleira 1', 'Normal'),
(2, 'AMO001', '2027-08-30', 20, 40, 'Farmacia A - Prateleira 2', 'Baixo'),
(3, 'LOS001', '2028-05-30', 200, 60, 'Farmacia B - Prateleira 1', 'Normal'),
(4, 'PAR001', '2027-10-30', 15, 30, 'Farmacia B - Prateleira 2', 'Baixo');

/* Bloco de reset da tabela estoque (mesma lógica do bloco anterior) */
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE estoque;
SET FOREIGN_KEY_CHECKS = 1;

/* Consulta de verificação: confirma os IDs gerados para os funcionários */
SELECT * FROM estoque;


/* ============================================================================
   5. TABELA SOLICITACAO (Depende de 'funcionario')
   Cria dois pedidos internos:
   - Pedido 1: feito pela Enfermeira (id 2), já aprovado e atendido (NOW()).
   - Pedido 2: feito pela Médica (id 3), ainda pendente (data_aprovacao NULL).
   NOTA: Se rodar no schema 'hospital', lembre-se de incluir 'id_aprovador' e
   'observacao', pois lá eles foram definidos como NOT NULL.
   ============================================================================ */
INSERT INTO solicitacao
(id_funcionario, data_solicitacao, data_aprovacao, status_solicitacao)
VALUES
(2, NOW(), NOW(), 'Atendida'),
(3, NOW(), NULL, 'Pendente');

/* Bloco de reset da tabela solicitacao (mesma lógica do bloco anterior) */
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE solicitacao;
SET FOREIGN_KEY_CHECKS = 1;

/* Consulta de verificação: confirma os IDs gerados para os funcionários */
SELECT * FROM solicitacao;


/* ============================================================================
   6. TABELA ITEM_SOLICITACAO (Depende de 'solicitacao' e 'medicamento')
   IMPORTANTE: Deve ser executada ANTES de 'movimentacao', pois 'movimentacao'
   referencia 'id_item' (1 e 2).
   - Itens 1 e 2 pertencem à Solicitação 1 (Dipirona e Amoxicilina atendidos).
   - Item 3 pertence à Solicitação 2 (Losartana pendente, 0 atendidos).
   ============================================================================ */
INSERT INTO item_solicitacao
(id_solicitacao, id_medicamento, quantidade_solicitada, quantidade_atendida, status_item)
VALUES
(1, 1, 50, 50, 'Atendido'),
(1, 2, 30, 30, 'Atendido'),
(2, 3, 20, 0, 'Pendente');

/* Bloco de reset da tabela item_solicitacao (mesma lógica do bloco anterior) */
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE item_solicitacao;
SET FOREIGN_KEY_CHECKS = 1;

/* Consulta de verificação: confirma os IDs gerados para os funcionários */
SELECT * FROM item_solicitacao;


/* ============================================================================
   7. TABELA MOVIMENTACAO (Depende de 'estoque', 'funcionario' e 'item_solicitacao')
   Registra o histórico de auditoria das operações realizadas pelo Farmacêutico (id 1):
   - Duas saídas vinculadas aos itens atendidos (id_item 1 e 2).
   - Uma entrada de reposição (id_item NULL, pois não veio de solicitação).
   - Um ajuste de inventário (id_item NULL).
   NOTA: Você havia colado este bloco duas vezes; mantenha apenas uma execução.
   ============================================================================ */
INSERT INTO movimentacao
(id_estoque, id_funcionario, id_item, tipo_movimentacao, quantidade, data_movimentacao, motivo)
VALUES
(1, 1, 1, 'Saida', 50, NOW(), 'Atendimento de solicitacao'),
(2, 1, 2, 'Saida', 30, NOW(), 'Atendimento de solicitacao'),
(3, 1, NULL, 'Entrada', 100, NOW(), 'Reposicao de estoque'),
(4, 1, NULL, 'Ajuste', 5, NOW(), 'Conferencia de estoque');

/* Bloco de reset da tabela movimentacao (mesma lógica do bloco anterior) */
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE movimentacao;
SET FOREIGN_KEY_CHECKS = 1;

/* Consulta de verificação: confirma os IDs gerados para os funcionários */
SELECT * FROM movimentacao;


/* ============================================================================
   8. TABELA ANALISE_IA (Depende de 'medicamento')
   Armazena os diagnósticos preditivos gerados pela IA para o período analisado:
   - Registros 1 a 3: análises específicas por medicamento (Dipirona, Amoxicilina, Losartana).
   - Registro 4: análise consolidada geral do hospital (id_medicamento NULL).
   ============================================================================ */
INSERT INTO analise_ia
(id_medicamento, periodo_analise, data_inicio, data_fim, quantidade_consumida, resultado_analise, nivel_alerta, data_geracao)
VALUES
(1, 'Mensal', '2026-11-01', '2026-11-25', 180, 'Consumo elevado de Dipirona neste periodo.', 'Medio', NOW()),
(2, 'Mensal', '2026-11-01', '2026-11-25', 75, 'Estoque baixo e consumo significativo de Amoxicilina.', 'Alto', NOW()),
(3, 'Mensal', '2026-11-01', '2026-11-25', 40, 'Consumo estavel de Losartana.', 'Baixo', NOW()),
(NULL, 'Mensal', '2026-11-01', '2026-11-25', 295, 'Analise geral do consumo de medicamentos do hospital.', 'Medio', NOW());

/* Bloco de reset da tabela analise_ia (mesma lógica do bloco anterior) */
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE analise_ia;
SET FOREIGN_KEY_CHECKS = 1;

/* Consulta de verificação: confirma os IDs gerados para os funcionários */
SELECT * FROM analise_ia;



/* ============================================================================
   CONSULTAS DE VERIFICAÇÃO (SELECT *) DE TODAS AS TABELAS DO SISTEMA
   ============================================================================ */

/* 1. Consulta todos os registros da tabela pessoa */
SELECT * FROM pessoa;

/* 2. Consulta todos os registros da tabela funcionario */
SELECT * FROM funcionario;

/* 3. Consulta todos os registros da tabela medicamento */
SELECT * FROM medicamento;

/* 4. Consulta todos os registros da tabela estoque */
SELECT * FROM estoque;

/* 5. Consulta todos os registros da tabela solicitacao */
SELECT * FROM solicitacao;

/* 6. Consulta todos os registros da tabela item_solicitacao */
SELECT * FROM item_solicitacao;

/* 7. Consulta todos os registros da tabela movimentacao */
SELECT * FROM movimentacao;

/* 8. Consulta todos os registros da tabela analise_ia */
SELECT * FROM analise_ia;



/* ============================================================================
   CONSULTA DE ACOMPANHAMENTO E TRIAGEM DE SOLICITAÇÕES
   Objetivo: Consolidar dados de 5 tabelas para exibir quem pediu, qual
   medicamento foi solicitado, o saldo restante e o status atual do atendimento.
   ============================================================================ */
SELECT
    /* 1. Identificação legível (substitui IDs numéricos pelos nomes reais) */
    s.id_solicitacao,
    p.nome AS funcionario,
    m.nome AS medicamento,
    i.quantidade_solicitada,
    i.quantidade_atendida,

    /* 2. Cálculo dinâmico: subtrai o total entregue do total pedido para
       mostrar quanto ainda falta dispensar ao setor */
    (i.quantidade_solicitada - i.quantidade_atendida) AS quantidade_restante,

    i.status_item,

    /* 3. Classificação lógica (CASE): avalia as quantidades para rotular
       automaticamente a situação de cada item na triagem da farmácia */
    CASE
        WHEN i.quantidade_atendida = i.quantidade_solicitada
            THEN 'Atendimento completo'

        WHEN i.quantidade_atendida > 0
             AND i.quantidade_atendida < i.quantidade_solicitada
            THEN 'Atendimento parcial'

        WHEN i.quantidade_atendida = 0
            THEN 'Ainda nao atendido'

        ELSE 'Verificar dados'
    END AS situacao

/* 4. Tabela principal de origem da consulta */
FROM solicitacao s

/* 5. Junções (INNER JOIN): conectam as chaves estrangeiras para traduzir
   o solicitante (funcionario -> pessoa) e os itens (item -> medicamento) */
INNER JOIN funcionario f
    ON s.id_funcionario = f.id_funcionario

INNER JOIN pessoa p
    ON f.id_pessoa = p.id_pessoa

INNER JOIN item_solicitacao i
    ON s.id_solicitacao = i.id_solicitacao

INNER JOIN medicamento m
    ON i.id_medicamento = m.id_medicamento

/* 6. Ordenação: exibe as solicitações mais recentes primeiro (ordem decrescente) */
ORDER BY s.id_solicitacao DESC;
   
   
   