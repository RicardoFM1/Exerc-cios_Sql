
----------------------

-- LEFT JOIN usado para mostrar os convidados que ainda não possuem um convite.

----------------------

SELECT co.nome, co.email FROM
convidado co 
LEFT JOIN 
convite c ON co.id = c.convidado_id
WHERE c.convidado_id IS NULL;

----------------------

-- Mostrando os convidados, numero da mesa e status do convite em uma consulta.

----------------------
SELECT co.nome nome_convidado, m.numero as numero_mesa,
c.status as status_convite
FROM convidado co
LEFT JOIN mesa m ON m.id = co.mesa_id
LEFT JOIN convite c ON co.id = c.convidado_id;

----------------------

-- Mostrando o numero da mesa e o total de convidados atribuídos a ela, filtrando para exibir apenas as mesas que possuem mais de cinco convidados

----------------------

SELECT m.numero as numero_mesa, COUNT(co.id) as total
FROM mesa m
LEFT JOIN convidado co ON m.id = co.mesa_id
GROUP BY co.mesa_id, m.numero
HAVING total > 5;

---------------------

-- Views

---------------------

CREATE VIEW vw_status_convites AS
SELECT c.status, COUNT(c.id) as total_convites
FROM convite c
GROUP by c.status;

---------------------

-- Indice

---------------------

CREATE INDEX idx_convidado_nome ON convidado (nome);


---------------------

-- Transaction

---------------------

START TRANSACTION;

INSERT INTO convidado (casamento_id, mesa_id, nome, email, telefone, acompanhantes, criado_em)
VALUES(1, 1, 'Carlos Eduardo', 'carlos@gmail.com', '5199999', 1, '2026-02-20 13:00:00');
INSERT INTO convite (convidado_id, codigo, status, enviado_em, respondido_em)
VALUES(LAST_INSERT_ID(), '99999999', 'pendente', '2026-02-20 13:00:00', '2026-02-20 13:00:00');

COMMIT;

