CREATE TABLE funcionario(
idFuncionario INT PRIMARY KEY AUTO_INCREMENT,
nomeFuncionario VARCHAR (50) NOT NULL,
cpf CHAR (11) NOT NULL UNIQUE,
celular CHAR (11) NOT NULL
)
 
CREATE TABLE cliente(
idCliente INT PRIMARY KEY AUTO_INCREMENT,
nomeCliente VARCHAR (50) NOT NULL,
cpf CHAR (11) NOT NULL UNIQUE
)
 
CREATE TABLE equipamento( 
idEquipamento INT PRIMARY KEY AUTO_INCREMENT,
nomeEquipamento VARCHAR (50) NOT NULL,
qtd INT NOT NULL,
valorHora DECIMAL (5,2)
)
 
CREATE TABLE aluguel (
idAluguel INT PRIMARY KEY AUTO_INCREMENT,
idCliente INT NOT NULL,
idFuncionario INT NOT NULL,
dataHoraRetirada DATETIME NOT NULL,
dataHoraDevolucao DATETIME NOT NULL,
valorAPagar DECIMAL (10,2) NOT NULL,
valorPago DECIMAL (10,2) NOT NULL,
pago BIT NOT NULL,
formaPagamento VARCHAR (50) NOT NULL,
qtdVezes TINYINT,
 
CONSTRAINT ck_formaPagamento CHECK (formaPagamento IN ('Debito', 'Credito', 'Dinheiro' ,'Pix')),
CONSTRAINT ck_qtdVezes CHECK (qtdVezes BETWEEN 1 AND 10),
 
CONSTRAINT fk_aluguelFuncionario FOREIGN KEY (idFuncionario)
REFERENCES funcionario (idFuncionario),
 
CONSTRAINT fk_aluguelCliente FOREIGN KEY (idCliente)
REFERENCES cliente (idCliente)
)
 
CREATE TABLE aluguelEquipamento (
idAluguelEquipamento INT PRIMARY KEY AUTO_INCREMENT,
idEquipamento INT NOT NULL,
idAluguel INT NOT NULL,
valorItem DECIMAL (10,2) NOT NULL,
valorUnitario DECIMAL (10,2) NOT NULL,
qtd INT NOT NULL,
 
CONSTRAINT fk_aluguelEquipamento FOREIGN KEY (idEquipamento)
REFERENCES equipamento (idEquipamento),
 
CONSTRAINT fk_aluguelAluguel FOREIGN KEY (idAluguel)
REFERENCES aluguel (idAluguel)
)

/* =============================================================== */

/* Ver as tabelas */

SELECT * FROM cliente;
SELECT * FROM funcionario;
SELECT * FROM equipamento;
SELECT * FROM aluguelequipamento;
SELECT * FROM aluguel;

/* Alter Table */

ALTER TABLE cliente
ADD COLUMN email VARCHAR(50) NOT NULL,
ADD COLUMN cidade VARCHAR(35) NOT NULL,
ADD COLUMN estado CHAR(2) NOT NULL,
ADD COLUMN cep CHAR(8),
ADD COLUMN tipoLogradouro VARCHAR(15) NOT NULL,
ADD COLUMN nomeLogradouro VARCHAR(60) NOT NULL,
ADD COLUMN numero VARCHAR(6) NOT NULL,
ADD COLUMN complemento VARCHAR(30);

/* Insert Cliente */

INSERT INTO cliente(
nomeCliente, cpf, email, cidade, estado, cep, tipoLogradouro, nomeLogradouro, numero,
complemento
)
VALUES
('Donald', '88845478991','DTrump@uol.com.br','Santos','SP','11000111','Rua','das EUA','44','casa'),
 
('Margarida', '00866688991','Marga@uol.com.br','São Vicente','SP','11300000','Rua','da Disney','72','ap.5'),
 
('Patinhas', '88989878991','TioP@uol.com.br','Florianopolis','SC','88000000','Rua','das Flores','48','casa'),
 
('Huguinho', '88858620991','hugo@gmail.com','Santos','SP','11000222','Rua','Sabão','120','ap.505'),
 
('Luizinho', '88858963791','lneves@gmail.com','Praia Grande','SP','11700000','Rua','Mares','698','ap.005'),
 
('Zezinho', '88968325991','ze@gmail.com','São Vicente','SP','11310000','Rua','Gavioes','652','casa'),
 
('Pardal', '88986325491','pardal@uol.com.br','Santos','SP','11000333','Rua','Amora','89','casa'),
 
('Zé Carioca', '85463295191','carioca@gmail.com','Rio de Janeiro','RJ','20000000','Rua','Copacabana','127','casa'),
 
('Mickey', '32132132100','mickey@hotmail.com','Recife','PE','50000000','Rua','Disney','90','ap.09'),
 
('Minie', '11122233344','minie@gmail.com','Recife','PE','50010000','Rua','Alegria','10','ap.01'),
 
('Pateta', '22233344455','pateta@gmail.com','Campinas','SP','13000000','Rua','Diversão','22','ap.02'),
 
('Branca de Neve', '33344455566','branca@hotmail.com','São Joaquim','SC','88600000','Rua','Maçã','7','ap.03'),
 
('Aladin', '44455566677','aladin@gmail.com','Belem','PA','66000000','Rua','Arabia','45','ap.04'),
 
('Cinderela', '55566677788','cinderela@hotmail.com','Goiania','GO','74000000','Rua','Encantada','100','casa'),
 
('Mulan', '66677788899','mulan@gmail.com','Rio das Ostras','RJ','28890000','Rua','Dragao','88','ap.05'),
 
('Moana', '77788899900','moana@gmail.com','Parati','RJ','23970000','Rua','Mar','15','ap.06'),
 
('Asnêsio', '88899900011','asnesio@uol.com','Belo Horizonte','MG','30000000','Rua','Central','300','ap.07'),
 
('Maga Patológica', '99900011122','maga@gmail.com','Cubatao','SP','11500000','Rua','Sombria','66','ap.08'),
 
('Capitão Boeing', '12312312399','boeing@uol.com','Manaus','AM','69000000','Rua','Amazonica','777','casa'),
 
('Pão Duro Mac Money', '45645645611','macmoney@ig.com','Osasco','SP','06000000','Rua','Economica','123','ap.10');

/* Insert Funcionario */

INSERT INTO funcionario (nomeFuncionario, cpf, celular) VALUES
('Cebolinha', '97382190021', '21992161287'),
('Cascão', '12347598700', '11993219090'),
('Chico Bento', '32693469312', '13981238753');

/* Insert Equipamento */

INSERT INTO equipamento (nomeEquipamento, qtd, valorHora) VALUES
('Cadeiras 02 posições', 50, 2.00),
('Cadeiras 04 posições', 100, 3.50),
('Guarda Sol P', 40, 2.00),
('Guarda Sol G', 60, 3.00),
('Mesinha', 30, 1.50);

/* Insert Aluguel */

INSERT INTO aluguel
(idCliente, idFuncionario, dataHoraRetirada, dataHoraDevolucao, valorAPagar, valorPago, pago, formaPagamento, qtVezes)
VALUES
(11, 1, '2008-12-24', '2008-12-25', 2.00, 0.00, 0, 'Credito', 1),
(9, 3, '2010-12-24', '2010-12-25', 3.50, 0.00, 0, 'PIX', 1),
(9, 3, '2010-12-24', '2010-12-25', 3.00, 0.00, 0, 'PIX', 1),
(4, 3, '2028-12-24', '2028-12-25', 7.00, 0.00, 0, 'PIX', 1),
(3, 3, '2028-12-24', '2028-12-25', 7.00, 0.00, 0, 'PIX', 1),
(18, 3, '2028-12-24', '2028-12-25', 7.00, 0.00, 0, 'PIX', 1),
(20, 3, '2028-12-24', '2028-12-25', 7.00, 0.00, 0, 'PIX', 1),
(7, 3, '2028-12-24', '2028-12-25', 7.00, 0.00, 0, 'PIX', 1),
(13, 3, '2028-12-24', '2028-12-25', 7.00, 0.00, 0, 'PIX', 1),
(8, 1, '2027-12-24', '2027-12-25', 2.00, 0.00, 0, 'Debito', 1),
(2, 1, '2027-12-24', '2027-12-25', 2.00, 2.00, 1, 'Credito', 1),
(11, 1, '2027-12-24', '2027-12-25', 2.00, 2.00, 1, 'PIX', 1);

/* Insert Aluguel Equipamento */

INSERT INTO aluguelequipamento
(idEquipamento, idAluguel, valorItem, valorUnitario, qtd)
VALUES
(1, 1, 2.00, 2.00, 1),
(2, 2, 7.00, 3.50, 2),
(4, 3, 6.00, 3.00, 1),
(2, 6, 7.00, 3.50, 2),
(2, 7, 7.00, 3.50, 2),
(2, 8, 7.00, 3.50, 2),
(2, 9, 7.00, 3.50, 2),
(2, 10, 7.00, 3.50, 2),
(2, 11, 7.00, 3.50, 2),
(3, 12, 2.00, 2.00, 1),
(3, 13, 2.00, 2.00, 1),
(3, 14, 2.00, 2.00, 1);

/* Updates */

UPDATE equipamento
SET qtd = 49
WHERE idEquipamento = 1

UPDATE equipamento
SET qtd = 98
WHERE idEquipamento = 2

UPDATE equipamento
SET qtd = 59
WHERE idEquipamento = 4

UPDATE equipamento
SET qtd = 37
WHERE idEquipamento = 3

UPDATE equipamento
SET qtd = 86
WHERE idEquipamento = 2

/* Listas */

SELECT nomeCliente, email FROM cliente
ORDER BY nomeCliente ASC
 
SELECT nomeFuncionario, celular FROM funcionario
ORDER BY nomeFuncionario ASC
 
 
SELECT nomeCliente,cidade, estado, FROM cliente
WHERE cidade='Santos' OR cidade='São Vicente' OR cidade='Praia Grande' OR cidade='Cubatao'
ORDER BY cidade ASC
 
 
SELECT nomeCliente,cidade, estado, complemento FROM cliente
WHERE cidade IN ('Santos', 'São Vicente', 'Praia Grande', 'Cubatao') and complemento = 'casa'
ORDER BY nomeCliente ASC
 
 
SELECT nomeCliente,cidade, estado, complemento FROM cliente
WHERE complemento = 'casa'
ORDER BY nomeCliente ASC
 
SELECT nomeCliente,cidade, estado, complemento FROM cliente
WHERE estado IN ('RJ' , 'MG', 'GO' , 'AM', 'PA' , 'SC' , 'PE')
 
SELECT nomeCliente FROM cliente
WHERE nomeCliente LIKE 'A%'
 
SELECT nomeCliente,estado FROM cliente
WHERE nomeCliente LIKE 'M%' AND estado='PE'

SELECT *
FROM aluguel
ORDER BY dataHoraRetirada ASC, dataHoraDevolucao ASC;


SELECT nomeEquipamento, qtd
FROM equipamento
ORDER BY qtd DESC;

SELECT nomeEquipamento, qtd
FROM equipamento
WHERE nomeEquipamento LIKE 'Cadeiras%'
ORDER BY qtd DESC;

SELECT *
FROM aluguel
WHERE dataHoraRetirada BETWEEN '2024-12-25' AND '2024-12-31'
ORDER BY dataHoraRetirada ASC;
