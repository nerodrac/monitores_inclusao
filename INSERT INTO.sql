--INSERT INTO do MySQL
-- É usada para inserir novos registros em uma tabela
-- É possível escrever a INSERT INTOdeclaração de duas maneiras:

--Sintaxe 1
-- Especifique os nomes das colunas e os valores a serem inseridos:

--INSERT INTO table_name (column1, column2, column3, ...)
--VALUES (value1, value2, value3, ...);

--Sintaxe 2
--Se você inserir valores para TODAS as colunas da tabela, poderá omitir os nomes das colunas.

--No entanto, a ordem dos valores deve ser a mesma das colunas da tabela:

--INSERT INTO table_name
--VALUES (value1, value2, value3, ...);

USE monitor_inclusao;

-- 1. Tabela responsavel
INSERT INTO responsavel (cpf, nome, telefone, rua, numero, bairro, cidade, estado, cep) VALUES
('101.202.303-01', 'Maria Aparecida Silva', '(21) 98111-0001', 'Rua Visconde de Moraes', '120', 'Ingá', 'Niterói', 'RJ', '24210-145'),
('101.202.303-02', 'Carlos Eduardo Souza', '(21) 98111-0002', 'Avenida Amaral Peixoto', '450', 'Centro', 'Niterói', 'RJ', '24020-075'),
('101.202.303-03', 'Ana Paula Ferreira', '(21) 98111-0003', 'Rua Tavares de Macedo', '88', 'Icaraí', 'Niterói', 'RJ', '24220-210'),
('101.202.303-04', 'Roberto Carlos Mendes', '(21) 98111-0004', 'Rua Coronel Moreira César', '310', 'Icaraí', 'Niterói', 'RJ', '24230-062'),
('101.202.303-05', 'Fernanda Lima Oliveira', '(21) 98111-0005', 'Rua Benjamin Constant', '54', 'Barreto', 'Niterói', 'RJ', '24110-001'),
('101.202.303-06', 'José Roberto Almeida', '(21) 98111-0006', 'Estrada Caetano Monteiro', '920', 'Badu', 'Niterói', 'RJ', '24320-570'),
('101.202.303-07', 'Patrícia Gomes Costa', '(21) 98111-0007', 'Rua Doutor Paulo César', '215', 'Santa Rosa', 'Niterói', 'RJ', '24220-401'),
('101.202.303-08', 'Marcelo Henrique Rocha', '(21) 98111-0008', 'Rua Mário Viana', '77', 'Santa Rosa', 'Niterói', 'RJ', '24241-002'),
('101.202.303-09', 'Luciana Martins Santos', '(21) 98111-0009', 'Avenida Roberto Silveira', '602', 'Piratininga', 'Niterói', 'RJ', '24350-440'),
('101.202.303-10', 'Paulo Sérgio Barbosa', '(21) 98111-0010', 'Rua General Castrioto', '19', 'Fonseca', 'Niterói', 'RJ', '24130-080'),
('101.202.303-11', 'Cláudia Regina Pereira', '(21) 98111-0011', 'Rua Lopes Trovão', '340', 'Icaraí', 'Niterói', 'RJ', '24220-071'),
('101.202.303-12', 'Eduardo Augusto Ribeiro', '(21) 98111-0012', 'Rua Doutor Sardinha', '505', 'Santa Rosa', 'Niterói', 'RJ', '24240-000'),
('101.202.303-13', 'Simone Cristina Carvalho', '(21) 98111-0013', 'Rua Passo da Pátria', '156', 'São Domingos', 'Niterói', 'RJ', '24210-240'),
('101.202.303-14', 'Ricardo Alexandre Dias', '(21) 98111-0014', 'Avenida Jansen de Melo', '280', 'Centro', 'Niterói', 'RJ', '24030-220'),
('101.202.303-15', 'Juliana Beatriz Castro', '(21) 98111-0015', 'Rua Noronha Torrezão', '93', 'Santa Rosa', 'Niterói', 'RJ', '24240-182'),
('101.202.303-16', 'Anderson Luís Monteiro', '(21) 98111-0016', 'Rua Ary Parreiras', '412', 'Icaraí', 'Niterói', 'RJ', '24220-320'),
('101.202.303-17', 'Vanessa Helena Cardoso', '(21) 98111-0017', 'Estrada Francisco da Cruz Nunes', '1500', 'Itaipu', 'Niterói', 'RJ', '24340-000'),
('101.202.303-18', 'Fábio Júnior Nunes', '(21) 98111-0018', 'Rua Miguel de Frias', '64', 'Icaraí', 'Niterói', 'RJ', '24220-008'),
('101.202.303-19', 'Tatiane Mara Teixeira', '(21) 98111-0019', 'Rua Marquês de Paraná', '230', 'Centro', 'Niterói', 'RJ', '24030-210'),
('101.202.303-20', 'Rodrigo César Pinto', '(21) 98111-0020', 'Rua Gavião Peixoto', '185', 'Icaraí', 'Niterói', 'RJ', '24230-102');

-- 2. Tabela aluno
INSERT INTO aluno (id_aluno, matricula, curso, necessidade_especifica, cpf_responsavel) VALUES
(1, '2025101001', 'Engenharia da Computação', 'Transtorno do Espectro Autista (TEA)', '101.202.303-01'),
(2, '2025101002', 'Engenharia da Computação', 'Baixa visão', '101.202.303-02'),
(3, '2025101003', 'Sistemas de Informação', 'TDAH', '101.202.303-03'),
(4, '2025101004', 'Engenharia Elétrica', 'Deficiência auditiva unilateral', '101.202.303-04'),
(5, '2025101005', 'Engenharia de Controle e Automação', 'Dislexia', '101.202.303-05'),
(6, '2025101006', 'Engenharia da Computação', 'Mobilidade reduzida temporária', NULL),
(7, '2025101007', 'Sistemas de Informação', 'Transtorno do Espectro Autista (TEA)', '101.202.303-07'),
(8, '2025101008', 'Engenharia Mecânica', 'TDAH', '101.202.303-08'),
(9, '2025101009', 'Engenharia da Computação', 'Altas habilidades / Superdotação com acomodação sensorial', '101.202.303-09'),
(10, '2025101010', 'Sistemas de Informação', 'Baixa visão', NULL),
(11, '2025101011', 'Engenharia Elétrica', 'Transtorno específico de aprendizagem', '101.202.303-11'),
(12, '2025101012', 'Engenharia da Computação', 'Deficiência física', '101.202.303-12'),
(13, '2025101013', 'Engenharia de Controle e Automação', 'Transtorno do Espectro Autista (TEA)', '101.202.303-13'),
(14, '2025101014', 'Sistemas de Informação', 'TDAH e ansiedade em avaliações', '101.202.303-14'),
(15, '2025101015', 'Engenharia Mecânica', 'Disgrafia', '101.202.303-15'),
(16, '2025101016', 'Engenharia da Computação', 'Surdez', NULL),
(17, '2025101017', 'Sistemas de Informação', 'Baixa visão', '101.202.303-17'),
(18, '2025101018', 'Engenharia Elétrica', 'Transtorno do Espectro Autista (TEA)', '101.202.303-18'),
(19, '2025101019', 'Engenharia da Computação', 'TDAH', '101.202.303-19'),
(20, '2025101020', 'Engenharia de Controle e Automação', 'Mobilidade reduzida', '101.202.303-20');

-- 3. Tabela monitor 
INSERT INTO monitor (id_monitor, nome, matricula, curso, contato) VALUES
(1, 'Lucas Gabriel Andrade', '2024201001', 'Engenharia da Computação', 'lucas.andrade@campus.edu.br'),
(2, 'Camila Vitória Nogueira', '2024201002', 'Sistemas de Informação', '(21) 99100-1002'),
(3, 'Rafael Henrique Azevedo', '2024201003', 'Engenharia da Computação', 'rafael.azevedo@campus.edu.br'),
(4, 'Beatriz Cristina Melo', '2024201004', 'Engenharia Elétrica', '(21) 99100-1004'),
(5, 'Gabriel Felipe Torres', '2024201005', 'Sistemas de Informação', 'gabriel.torres@campus.edu.br'),
(6, 'Larissa Eduarda Ramos', '2024201006', 'Engenharia da Computação', '(21) 99100-1006'),
(7, 'Thiago Augusto Freitas', '2024201007', 'Engenharia Mecânica', 'thiago.freitas@campus.edu.br'),
(8, 'Mariana Luísa Moura', '2024201008', 'Sistemas de Informação', '(21) 99100-1008'),
(9, 'Bruno Rafael Cavalcanti', '2024201009', 'Engenharia da Computação', 'bruno.cavalcanti@campus.edu.br'),
(10, 'Isabela Fernanda Lopes', '2024201010', 'Engenharia de Controle e Automação', '(21) 99100-1010'),
(11, 'Matheus Vinícius Cunha', '2024201011', 'Engenharia da Computação', 'matheus.cunha@campus.edu.br'),
(12, 'Amanda Caroline Vieira', '2024201012', 'Sistemas de Informação', '(21) 99100-1012'),
(13, 'Diego Samuel Fonseca', '2024201013', 'Engenharia Elétrica', 'diego.fonseca@campus.edu.br'),
(14, 'Natália Regina Barros', '2024201014', 'Engenharia da Computação', '(21) 99100-1014'),
(15, 'Pedro Lucas Peixoto', '2024201015', 'Engenharia Mecânica', 'pedro.peixoto@campus.edu.br'),
(16, 'Sofia Helena Miranda', '2024201016', 'Sistemas de Informação', '(21) 99100-1016'),
(17, 'Gustavo Henrique Campos', '2024201017', 'Engenharia da Computação', 'gustavo.campos@campus.edu.br'),
(18, 'Letícia Maria Duarte', '2024201018', 'Engenharia de Controle e Automação', '(21) 99100-1018'),
(19, 'Caio Eduardo Correia', '2024201019', 'Engenharia da Computação', 'caio.correia@campus.edu.br'),
(20, 'Helena Beatriz Santana', '2024201020', 'Sistemas de Informação', '(21) 99100-1020');

-- 4. Tabela atendimento_acompanhamento 
INSERT INTO atendimento_acompanhamento (atendimento, data, horario, resumo_atividade, id_aluno, id_monitor) VALUES
(1, '2026-04-06', '14:00:00', 'Acolhimento inicial, apresentação do espaço de apoio e organização do cronograma de aulas.', 1, 1),
(2, '2026-04-07', '15:30:00', 'Configuração de leitor de tela e ajuste de contraste nos materiais de Algoritmos.', 2, 2),
(3, '2026-04-08', '13:30:00', 'Planejamento de blocos de estudo e divisão de tarefas para entrega de projeto prático.', 3, 3),
(4, '2026-04-09', '16:00:00', 'Acompanhamento em laboratório de física com posicionamento frontal e apoio visual.', 4, 4),
(5, '2026-04-10', '14:15:00', 'Leitura guiada de enunciados de Cálculo I e estruturação de notas de aula.', 5, 5),
(6, '2026-04-13', '17:00:00', 'Definição de rota acessível entre salas e apoio no acesso ao laboratório de informática.', 6, 6),
(7, '2026-04-14', '14:30:00', 'Revisão de conteúdo de Banco de Dados em ambiente silencioso com pausas programadas.', 7, 7),
(8, '2026-04-15', '15:00:00', 'Organização de calendário de provas e revisão de exercícios de Desenho Técnico.', 8, 8),
(9, '2026-04-16', '16:30:00', 'Apoio na adaptação de atividades complementares e prevenção de sobrecarga sensorial.', 9, 9),
(10, '2026-04-17', '13:45:00', 'Ampliação de slides e conversão de apostila em PDF pesquisável para leitura assistida.', 10, 10),
(11, '2026-04-20', '15:15:00', 'Acompanhamento em resolução de problemas de Circuitos Elétricos com passo a passo.', 11, 11),
(12, '2026-04-22', '14:00:00', 'Verificação de acessibilidade de bancada e apoio na organização de materiais didáticos.', 12, 12),
(13, '2026-04-23', '16:15:00', 'Alinhamento de rotina para trabalho em grupo e mediação na comunicação com a equipe.', 13, 13),
(14, '2026-04-24', '14:45:00', 'Estratégias de gerenciamento de tempo e foco durante simulados de Programação.', 14, 14),
(15, '2026-04-27', '15:40:00', 'Apoio na digitação estruturada de relatórios e esquemas de estudo.', 15, 15),
(16, '2026-04-28', '17:10:00', 'Acompanhamento em aula teórica com registro escrito detalhado dos conceitos principais.', 16, 16),
(17, '2026-04-29', '13:50:00', 'Revisão de material de Estrutura de Dados com recursos de alto contraste.', 17, 17),
(18, '2026-04-30', '16:20:00', 'Reunião de acompanhamento pedagógico para ajuste de transição entre atividades.', 18, 18),
(19, '2026-05-04', '14:20:00', 'Revisão de código em Python e organização de checklist de entregas semanais.', 19, 19),
(20, '2026-05-05', '15:50:00', 'Acompanhamento de rotina acadêmica e apoio na mobilidade dentro do campus.', 20, 20);
