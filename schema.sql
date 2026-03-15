-- ==============================
-- CRIAÇÃO DO BANCO
-- ==============================

DROP DATABASE IF EXISTS ecommerce;
CREATE DATABASE ecommerce;
USE ecommerce;

-- ==============================
-- CLIENTES
-- ==============================

CREATE TABLE clients(
    idClient INT AUTO_INCREMENT PRIMARY KEY,
    Fname VARCHAR(20),
    Minit CHAR(3),
    Lname VARCHAR(20),
    CPF CHAR(11) NOT NULL,
    Address VARCHAR(100),
    CONSTRAINT unique_CPF_client UNIQUE (CPF)
);

-- ==============================
-- PRODUTOS
-- ==============================

CREATE TABLE product(
    idProduct INT AUTO_INCREMENT PRIMARY KEY,
    Pname VARCHAR(50) NOT NULL,
    classification_kids BOOLEAN DEFAULT FALSE,
    category ENUM(
        'Eletronico',
        'Vestimenta',
        'Brinquedos',
        'Alimentos',
        'Moveis'
    ),
    avaliacao FLOAT DEFAULT 0,
    size VARCHAR(20)
);

-- ==============================
-- FORNECEDORES
-- ==============================

CREATE TABLE supplier(
    idSupplier INT AUTO_INCREMENT PRIMARY KEY,
    SocialName VARCHAR(255) NOT NULL,
    CNPJ CHAR(14) NOT NULL,
    contact CHAR(11),
    CONSTRAINT unique_supplier UNIQUE(CNPJ)
);

-- ==============================
-- VENDEDORES
-- ==============================

CREATE TABLE seller(
    idSeller INT AUTO_INCREMENT PRIMARY KEY,
    SocialName VARCHAR(255),
    AbstName VARCHAR(255),
    CNPJ CHAR(14),
    CPF CHAR(11),
    location VARCHAR(255),
    contact CHAR(11),
    CONSTRAINT unique_cnpj_seller UNIQUE(CNPJ),
    CONSTRAINT unique_cpf_seller UNIQUE(CPF)
);

-- ==============================
-- PEDIDOS
-- ==============================

CREATE TABLE orders(
    idOrder INT AUTO_INCREMENT PRIMARY KEY,
    idOrderClient INT,
    orderStatus ENUM(
        'Cancelado',
        'Confirmado',
        'EmProcessamento'
    ) DEFAULT 'EmProcessamento',
    orderDescription VARCHAR(255),
    sendValue DECIMAL(10,2) DEFAULT 10,
    paymentCash BOOLEAN DEFAULT FALSE,
    
    CONSTRAINT fk_orders_client
    FOREIGN KEY(idOrderClient)
    REFERENCES clients(idClient)
);

-- ==============================
-- ESTOQUE
-- ==============================

CREATE TABLE productStorage(
    idProdStorage INT AUTO_INCREMENT PRIMARY KEY,
    storageLocation VARCHAR(255),
    quantity INT DEFAULT 0
);

-- ==============================
-- RELAÇÃO PRODUTO-PEDIDO
-- ==============================

CREATE TABLE productOrder(
    idProduct INT,
    idOrder INT,
    poQuantity INT DEFAULT 1,
    poStatus ENUM(
        'Disponivel',
        'SemEstoque'
    ),
    
    PRIMARY KEY(idProduct,idOrder),
    
    FOREIGN KEY(idProduct)
    REFERENCES product(idProduct),
    
    FOREIGN KEY(idOrder)
    REFERENCES orders(idOrder)
);

-- ==============================
-- RELAÇÃO PRODUTO-FORNECEDOR
-- ==============================

CREATE TABLE productSupplier(
    idSupplier INT,
    idProduct INT,
    quantity INT,
    
    PRIMARY KEY(idSupplier,idProduct),
    
    FOREIGN KEY(idSupplier)
    REFERENCES supplier(idSupplier),
    
    FOREIGN KEY(idProduct)
    REFERENCES product(idProduct)
);

-- ==============================
-- RELAÇÃO PRODUTO-VENDEDOR
-- ==============================

CREATE TABLE productSeller(
    idSeller INT,
    idProduct INT,
    prodQuantity INT DEFAULT 1,
    
    PRIMARY KEY(idSeller,idProduct),
    
    FOREIGN KEY(idSeller)
    REFERENCES seller(idSeller),
    
    FOREIGN KEY(idProduct)
    REFERENCES product(idProduct)
);

-- ==============================
-- LOCALIZAÇÃO DO PRODUTO
-- ==============================

CREATE TABLE storageLocation(
    idProduct INT,
    idProdStorage INT,
    location VARCHAR(255),
    
    PRIMARY KEY(idProduct,idProdStorage),
    
    FOREIGN KEY(idProduct)
    REFERENCES product(idProduct),
    
    FOREIGN KEY(idProdStorage)
    REFERENCES productStorage(idProdStorage)
);