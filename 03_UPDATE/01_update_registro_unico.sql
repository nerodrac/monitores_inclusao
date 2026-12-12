-- Script 01: UPDATE de um único registro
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
