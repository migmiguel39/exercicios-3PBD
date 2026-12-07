CREATE DATABASE IF NOT EXISTS db_albergue_av2_3pbd;
USE db_albergue_av2_3pbd;

CREATE TABLE Cliente (
    idCliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    senhacriptografada VARCHAR(255) NOT NULL,
    cpf VARCHAR(11) NOT NULL UNIQUE
);

CREATE TABLE Quartos (
    idQuartos INT AUTO_INCREMENT PRIMARY KEY,
    qtdVagas INT NOT NULL,
    qtdVagasDisponiveis INT NOT NULL
);

CREATE TABLE Vaga (
    idVaga INT AUTO_INCREMENT PRIMARY KEY,
    Disponibilidade VARCHAR(50),
    PeriodoDisponibilidade VARCHAR(100),
    PosicaoVaga VARCHAR(100),
    TipoCama VARCHAR(100),
    idQuartos INT,
    FOREIGN KEY (idQuartos) REFERENCES Quartos(idQuartos)
);

CREATE TABLE Reserva (
    idReserva INT AUTO_INCREMENT PRIMARY KEY,
    idCliente INT,
    status VARCHAR(50) NOT NULL,
    dataHora DATETIME NOT NULL,
    Periodo VARCHAR(100),
    Diarias INT,
    FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente)
);

CREATE TABLE ReservaVaga (
    idReserva INT,
    idVaga INT,
    PRIMARY KEY (idReserva, idVaga),
    FOREIGN KEY (idReserva) REFERENCES Reserva(idReserva),
    FOREIGN KEY (idVaga) REFERENCES Vaga(idVaga)
);

CREATE TABLE Pagamento (
    idPagamento INT AUTO_INCREMENT PRIMARY KEY,
    status VARCHAR(50) NOT NULL,
    dataHora DATETIME NOT NULL,
    valorTotal DECIMAL(10,2) NOT NULL,
    idReserva INT,
    FOREIGN KEY (idReserva) REFERENCES Reserva(idReserva)
);
