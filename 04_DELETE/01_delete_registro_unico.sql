-- Script 01: DELETE de um único registro
-- Objetivo: Excluir um responsável sem vínculo com alunos.


BEGIN;

DELETE FROM responsavel
WHERE
    cpf = '101.202.303-06'
    AND NOT EXISTS (
        SELECT 1
        FROM aluno
        WHERE aluno.cpf_responsavel = responsavel.cpf
    )
RETURNING
    cpf,
    nome,
    telefone;

COMMIT;
