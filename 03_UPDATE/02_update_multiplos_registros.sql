-- Script 02: UPDATE de múltiplos registros
-- Objetivo: Atualizar o domínio dos e-mails dos monitores.


BEGIN;

UPDATE monitor
SET
    contato = REPLACE(
        contato,
        '@campus.edu.br',
        '@example.invalid'
    )
WHERE
    contato LIKE '%@campus.edu.br'
RETURNING
    id_monitor,
    nome,
    matricula,
    contato;

COMMIT;
