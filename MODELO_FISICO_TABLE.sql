--1. Estrutura das Tabelas
--responsavel: Armazena dados cadastrais e de endereço dos responsáveis legais, utilizando o cpf como chave primária (PRIMARY KEY).

--aluno: Registra os estudantes atendidos (id_aluno), incluindo matrícula, curso e necessidade específica. Vincula-se opcionalmente a um responsável por meio da chave estrangeira cpf_responsavel.

--monitor: Mantém o cadastro dos monitores (id_monitor) com dados acadêmicos (matrícula, curso) e de contato.

--atendimento_acompanhamento: Tabela associativa/transacional que registra cada sessão realizada (atendimento), armazenando data, horário e descrição das atividades, conectando o estudante (id_aluno) ao monitor (id_monitor).

--2. Relacionamentos e Regras de Negócio
--Responsável → Aluno (1:N): Um responsável pode estar vinculado a vários alunos; a ausência da restrição NOT NULL em cpf_responsavel permite cadastrar alunos maiores de idade ou sem responsável associado.

--Aluno ↔ Monitor (N:M via atendimento_acompanhamento): A tabela de atendimentos resolve o relacionamento muitos-para-muitos, permitindo que um monitor atenda diversos alunos e um aluno receba suporte de diferentes monitores ao longo do tempo.

--Integridade Referencial: O uso de chaves estrangeiras (FOREIGN KEY) garante que nenhum atendimento seja registrado para um aluno ou monitor inexistente na base.

-- Regras de Integridade Referencial (FOREIGN KEY)
-- ON UPDATE: Define qual ação o banco de dados deve tomar quando o valor de uma chave primária na tabela pai é alterado e existem registros na tabela filha apontando para ela.
-- ON DELETE: Define qual ação o banco de dados deve tomar quando um registro da tabela pai é apagado e existem registros na tabela filha referenciando esse registro.
-- ON UPDATE CASCADE: Propaga automaticamente a alteração feita na chave da tabela pai para todas as linhas correspondentes na tabela filha 
(ex.: ao atualizar o CPF de um responsável, o campo cpf_responsavel em aluno é atualizado automaticamente).
-- RESTRICT (ON DELETE RESTRICT / ON UPDATE RESTRICT): Bloqueia a operação na tabela pai sempre que houver registros dependentes na tabela filha 
(ex.: impede excluir um aluno ou monitor que já possua registros em atendimento_acompanhamento, preservando o histórico).


CREATE DATABASE monitor_inclusao;
USE monitor_inclusao;

CREATE TABLE responsavel (
    cpf VARCHAR(14) PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    telefone VARCHAR(20),
    rua VARCHAR(150),
    numero VARCHAR(20),
    bairro VARCHAR(100),
    cidade VARCHAR(100),
    estado CHAR(2),
    cep VARCHAR(9)
);

CREATE TABLE aluno (
    id_aluno INT PRIMARY KEY,
    matricula VARCHAR(30) NOT NULL,
    curso VARCHAR(120) NOT NULL,
    necessidade_especifica VARCHAR(255),
    cpf_responsavel VARCHAR(14),
    FOREIGN KEY (cpf_responsavel) REFERENCES responsavel(cpf)
        ON UPDATE CASCADE -- Se o CPF do responsável for alterado na tabela 'responsavel', atualiza automaticamente aqui na tabela 'aluno'
        ON DELETE SET NULL -- Se o responsável for excluído da tabela 'responsavel', este campo fica vazio (NULL), mantendo o cadastro do aluno no sistema
);

CREATE TABLE monitor (
    id_monitor INT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    matricula VARCHAR(30) NOT NULL,
    curso VARCHAR(120) NOT NULL,
    contato VARCHAR(100)
);

CREATE TABLE atendimento_acompanhamento (
    atendimento INT PRIMARY KEY,
    data DATE NOT NULL,
    horario TIME NOT NULL,
    resumo_atividade TEXT,
    id_aluno INT,
    id_monitor INT,
    FOREIGN KEY (id_aluno) REFERENCES aluno(id_aluno)
        ON UPDATE CASCADE -- Se o ID do aluno for alterado na tabela 'aluno', atualiza automaticamente nos registros de atendimento
        ON DELETE RESTRICT, -- Impede a exclusão do aluno caso ele já possua atendimentos registrados (protege o histórico)
    FOREIGN KEY (id_monitor) REFERENCES monitor(id_monitor)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);
