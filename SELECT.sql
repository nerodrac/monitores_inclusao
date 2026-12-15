--5. Consultas e subconsultas (SELECT)
-- SELECT: extrai dados de uma ou mais tabelas, retornando apenas os campos definidos na cláusula SELECT.
-- Scripts compatíveis com MySQL e com PostgreSQL (Supabase).

USE monitor_inclusao; -- (MySQL) No Supabase/PostgreSQL esta linha não é usada.

-- a) Consultas em uma única tabela
-- ORDER BY: ordena o resultado por um ou mais campos (ASC = crescente, DESC = decrescente).

-- a.1) Monitores ordenados por curso e, dentro de cada curso, por nome
SELECT nome, matricula, curso
FROM monitor
ORDER BY curso ASC, nome ASC;

-- a.2) Responsáveis ordenados por bairro e nome, com telefone para contato
SELECT nome, telefone, bairro, cidade
FROM responsavel
ORDER BY bairro ASC, nome ASC;

-- b) Consulta envolvendo múltiplas tabelas (JOIN)
-- INNER JOIN: retorna apenas as linhas que possuem correspondência nas tabelas relacionadas.

-- Lista de atendimentos com a matrícula/curso do aluno e o nome do monitor responsável
SELECT at.atendimento, at.data, at.horario,
       a.matricula AS matricula_aluno, a.curso AS curso_aluno,
       m.nome AS monitor
FROM atendimento_acompanhamento at
INNER JOIN aluno a   ON a.id_aluno   = at.id_aluno
INNER JOIN monitor m ON m.id_monitor = at.id_monitor
ORDER BY at.data, at.horario;

-- c) Consulta envolvendo múltiplas tabelas e operadores especiais
-- LIKE: busca por padrão de texto (% representa qualquer sequência de caracteres).
-- BETWEEN: filtra valores dentro de um intervalo (inclusive os limites).

-- Atendimentos de alunos com TEA realizados em abril de 2026, com o monitor responsável
SELECT a.matricula, a.necessidade_especifica, at.data, m.nome AS monitor
FROM aluno a
INNER JOIN atendimento_acompanhamento at ON at.id_aluno   = a.id_aluno
INNER JOIN monitor m                     ON m.id_monitor = at.id_monitor
WHERE a.necessidade_especifica LIKE '%TEA%'
  AND at.data BETWEEN '2026-04-01' AND '2026-04-30'
ORDER BY at.data;

-- d) Consulta com múltiplas tabelas, agregação, agrupamento e filtros
-- MIN / MAX: menor e maior valor do grupo. COUNT: quantidade de linhas do grupo.
-- GROUP BY: agrupa as linhas que têm o mesmo valor no campo informado.
-- HAVING: filtra os grupos já formados (o WHERE filtra linhas antes do agrupamento).

-- Quantidade de atendimentos por curso do aluno, com a data do primeiro e do último atendimento,
-- exibindo apenas os cursos com 3 ou mais atendimentos
SELECT a.curso,
       COUNT(at.atendimento) AS total_atendimentos,
       MIN(at.data)          AS primeiro_atendimento,
       MAX(at.data)          AS ultimo_atendimento
FROM aluno a
INNER JOIN atendimento_acompanhamento at ON at.id_aluno = a.id_aluno
GROUP BY a.curso
HAVING COUNT(at.atendimento) >= 3
ORDER BY total_atendimentos DESC, a.curso;

-- e) Subconsulta
-- EXISTS: retorna verdadeiro quando a subconsulta encontra pelo menos uma linha.

-- Monitores que já atenderam algum aluno cujo responsável mora em Icaraí
SELECT m.nome, m.curso, m.contato
FROM monitor m
WHERE EXISTS (
    SELECT 1
    FROM atendimento_acompanhamento at
    INNER JOIN aluno a       ON a.id_aluno = at.id_aluno
    INNER JOIN responsavel r ON r.cpf      = a.cpf_responsavel
    WHERE at.id_monitor = m.id_monitor
      AND r.bairro = 'Icaraí'
)
ORDER BY m.nome;
