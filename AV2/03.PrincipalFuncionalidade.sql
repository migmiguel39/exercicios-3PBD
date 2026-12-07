-- CONSULTAS E PRINCIPAL FUNCIONALIDADE

SELECT * FROM Cliente;
SELECT * FROM Vaga;

-- Consulta principal: exibe os detalhes completos da reserva (Cliente + Vaga + Pagamento)
SELECT 
    r.idReserva,
    c.nome AS cliente,
    r.status AS status_reserva,
    r.Periodo,
    r.Diarias,
    v.idVaga,
    v.PosicaoVaga,
    v.TipoCama,
    p.valorTotal,
    p.status AS status_pagamento
FROM Reserva r
JOIN Cliente c ON r.idCliente = c.idCliente
JOIN ReservaVaga rv ON r.idReserva = rv.idReserva
JOIN Vaga v ON rv.idVaga = v.idVaga
JOIN Pagamento p ON r.idReserva = p.idReserva;
