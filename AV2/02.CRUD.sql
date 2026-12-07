USE db_albergue_av2_3pbd;

-- 1. CREATE (INSERT) - Cadastrando novos registros
INSERT INTO Cliente (nome, email, senhacriptografada, cpf)
VALUES ('Lucas Mendes', 'lucas@email.com', 'hash_senha_3', '99988877766');

INSERT INTO Vaga (Disponibilidade, PeriodoDisponibilidade, PosicaoVaga, TipoCama, idQuartos)
VALUES ('Livre', '14:00 às 12:00', 'Centro - Superior', 'Solteiro', 2);

-- 2. READ (SELECT) - Consultando dados das tabelas
SELECT * FROM Cliente;
SELECT * FROM Quartos;
SELECT * FROM Vaga;
SELECT * FROM Reserva;
SELECT * FROM Pagamento;

-- 3. UPDATE - Atualizando informações existentes
-- Exemplo 1: Alterando o e-mail de um cliente
UPDATE Cliente 
SET email = 'lucas.novo@email.com' 
WHERE nome = 'Lucas Mendes';

-- Exemplo 2: Cancelando uma reserva e liberando a vaga
UPDATE Reserva 
SET status = 'Cancelada' 
WHERE idReserva = 1;

UPDATE Vaga 
SET Disponibilidade = 'Livre' 
WHERE idVaga = 1;

-- 4. DELETE - Removendo registros de teste
-- Apagando um cliente que não possui reservas vinculadas
DELETE FROM Cliente 
WHERE nome = 'Lucas Mendes';
