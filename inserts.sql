USE ecommerce;

-- CLIENTES

INSERT INTO clients(Fname,Minit,Lname,CPF,Address) VALUES
('Maria','M','Silva','12345678901','Rua A'),
('Joao','J','Souza','98765432100','Rua B'),
('Ana','A','Oliveira','78945612300','Rua C');

-- PRODUTOS

INSERT INTO product(Pname,classification_kids,category,avaliacao,size) VALUES
('Fone de ouvido',FALSE,'Eletronico',4,NULL),
('Boneca Barbie',TRUE,'Brinquedos',3,NULL),
('Sofa Retratil',FALSE,'Moveis',5,'3x80');

-- FORNECEDORES

INSERT INTO supplier(SocialName,CNPJ,contact) VALUES
('Tech Supply','12345678912345','21999999999'),
('Moveis Brasil','45678912345678','11988888888');

-- VENDEDORES

INSERT INTO seller(SocialName,CNPJ,location,contact) VALUES
('Tech Store','11122233344455','Rio de Janeiro','21977777777'),
('Kids Shop','22233344455566','Sao Paulo','11966666666');

-- PEDIDOS

INSERT INTO orders(idOrderClient,orderDescription) VALUES
(1,'Compra aplicativo'),
(2,'Compra site');

-- ESTOQUE

INSERT INTO productStorage(storageLocation,quantity) VALUES
('Rio de Janeiro',100),
('Sao Paulo',50);

-- RELAÇÕES

INSERT INTO productOrder VALUES
(1,1,2,'Disponivel'),
(2,2,1,'Disponivel');

INSERT INTO productSupplier VALUES
(1,1,200),
(2,3,50);

INSERT INTO productSeller VALUES
(1,1,10),
(2,2,20);

INSERT INTO storageLocation VALUES
(1,1,'RJ'),
(2,2,'SP');