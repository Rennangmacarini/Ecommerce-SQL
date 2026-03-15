-- Quantos pedidos cada cliente fez
SELECT 
c.Fname,
COUNT(o.idOrder) AS totalPedidos
FROM clients c
JOIN orders o
ON c.idClient = o.idOrderClient
GROUP BY c.idClient;

-- Produtos e seus fornecedores
SELECT
p.Pname,
s.SocialName
FROM product p
JOIN productSupplier ps
ON p.idProduct = ps.idProduct
JOIN supplier s
ON ps.idSupplier = s.idSupplier;

-- Produtos vendidos por vendedor
SELECT
p.Pname,
s.SocialName
FROM productSeller ps
JOIN product p
ON ps.idProduct = p.idProduct
JOIN seller s
ON ps.idSeller = s.idSeller;

-- Produtos com maior avaliação
SELECT *
FROM product
ORDER BY avaliacao DESC;