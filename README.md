
# monitores_inclusao
Banco de dados e implementação de um Sistema de Monitoramento de Monitores de Inclusão.
Este repositório disponibiliza os modelos conceitual, lógico e físico, além da implementação inicial de um software em Python destinado a apoiar a equipe de Monitores de Inclusão no IFRJ Campus Niterói.

1. A modelagem conceitual foi construída considerando a ferramenta brModelo e define as quatro entidades centrais do sistema, seus atributos e suas chaves primárias.

2. A modelagem lógica separa as entidades e a entidade-relacionamento em formato de tabela, sinalizando as chaves primárias e chaves estrangeiras (quando houver).

3. A modelagem física apresenta o script SQL — **SQL** *(Structured Query Language — linguagem estruturada de consulta)*, dividido em **DDL** *(Data Definition Language — linguagem de definição de dados, para criar estruturas como `CREATE DATABASE` e `CREATE TABLE`)* e **DML** *(Data Manipulation Language — linguagem de manipulação de dados, para inserir e gerenciar registros como `INSERT INTO`)* — para a criação do banco de dados `monitor_inclusao`, definição das tabelas (`responsavel`, `aluno`, `monitor` e `atendimento_acompanhamento`), tipos de dados, restrições de integridade referencial e carga inicial de registros para testes.
   

   
