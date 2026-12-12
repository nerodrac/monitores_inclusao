--  Script 01: UPDATE de um único registro
-- Objetivo: Atualizar o contato de uma monitora.


BEGIN;

UPDATE monitor
SET
    contato = 'camila.nogueira@example.invalid'
WHERE
    id_monitor = 2
RETURNING
    id_monitor,
    nome,
    matricula,
    contato;

COMMIT;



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
