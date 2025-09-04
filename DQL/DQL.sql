
SELECT r.id_reserva,
       r.data_reserva,
       r.forma_pagamento,
       c.id_cliente, c.nome_cliente, c.cpf, c.telefone, c.email,
       p.id_pacote, p.nome_pacote, p.preco, p.duracao_dias,
       d.id_destino, d.cidade, d.pais
FROM RESERVA r
JOIN CLIENTE c ON r.id_cliente = c.id_cliente
JOIN PACOTE p  ON r.id_pacote = p.id_pacote
JOIN DESTINO d ON p.id_destino = d.id_destino
ORDER BY r.data_reserva DESC;


SELECT d.cidade, d.pais, p.id_pacote, p.nome_pacote, p.preco, p.duracao_dias
FROM PACOTE p
JOIN DESTINO d ON p.id_destino = d.id_destino
ORDER BY d.cidade, p.preco;


SELECT p.id_pacote, p.nome_pacote, COUNT(r.id_reserva) AS total_reservas
FROM PACOTE p
LEFT JOIN RESERVA r ON p.id_pacote = r.id_pacote
GROUP BY p.id_pacote, p.nome_pacote
ORDER BY total_reservas DESC;


SELECT p.id_pacote, p.nome_pacote, p.preco,
       COUNT(r.id_reserva) AS qtd_reservas,
       (COUNT(r.id_reserva) * p.preco) AS receita_estimada
FROM PACOTE p
LEFT JOIN RESERVA r ON p.id_pacote = r.id_pacote
GROUP BY p.id_pacote, p.nome_pacote, p.preco
ORDER BY receita_estimada DESC;

SELECT c.id_cliente, c.nome_cliente, c.cpf, COUNT(r.id_reserva) AS reservas
FROM CLIENTE c
JOIN RESERVA r ON c.id_cliente = r.id_cliente
GROUP BY c.id_cliente, c.nome_cliente, c.cpf
HAVING COUNT(r.id_reserva) > 1;


SELECT r.*, c.nome_cliente, p.nome_pacote, d.cidade
FROM RESERVA r
JOIN CLIENTE c ON r.id_cliente = c.id_cliente
JOIN PACOTE p ON r.id_pacote = p.id_pacote
JOIN DESTINO d ON p.id_destino = d.id_destino
WHERE c.cpf = '12345678901';


SELECT * FROM PACOTE
WHERE preco BETWEEN 800 AND 1300
ORDER BY preco;


SELECT d.id_destino, d.cidade, COUNT(r.id_reserva) AS total_reservas
FROM DESTINO d
JOIN PACOTE p ON p.id_destino = d.id_destino
LEFT JOIN RESERVA r ON r.id_pacote = p.id_pacote
GROUP BY d.id_destino, d.cidade
ORDER BY total_reservas DESC;