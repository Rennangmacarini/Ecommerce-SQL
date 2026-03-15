# 🛒 E-commerce Database Project

## 📌 Descrição

Este projeto implementa a modelagem e implementação de um banco de dados relacional para um sistema de **E-commerce**, utilizando **MySQL**.

O objetivo é demonstrar conceitos de:

- Modelagem de dados
- Relacionamentos entre tabelas
- Chaves primárias e estrangeiras
- Consultas SQL avançadas
- Normalização de dados

Este projeto foi desenvolvido como parte de um **desafio de modelagem de banco de dados**.

---

# 🗂 Estrutura do Banco de Dados

O sistema possui as seguintes entidades principais:

### Clientes

Armazena informações dos usuários que realizam compras.

### Pedidos

Registra as compras realizadas pelos clientes.

### Produtos

Contém informações sobre os produtos disponíveis.

### Fornecedores

Empresas responsáveis pelo fornecimento de produtos.

### Vendedores

Responsáveis pela comercialização dos produtos.

### Estoque

Controla a quantidade de produtos disponíveis.

---

# 🔗 Relacionamentos

- Cliente → Pedido (1:N)
- Pedido → Produto (N:N)
- Produto → Fornecedor (N:N)
- Produto → Vendedor (N:N)
- Produto → Estoque (N:N)

---

# 🧠 Consultas SQL Implementadas

O projeto contém diversas consultas SQL avançadas utilizando:

- `SELECT`
- `WHERE`
- `JOIN`
- `GROUP BY`
- `HAVING`
- `ORDER BY`
- Funções agregadas

Exemplos de análises realizadas:

- Quantidade de pedidos por cliente
- Produtos mais vendidos
- Relação entre produtos e fornecedores
- Quantidade de produtos por categoria
- Produtos com melhor avaliação
- Controle de estoque

---

# 🛠 Tecnologias Utilizadas

- MySQL
- SQL
- Modelagem de Banco de Dados
- GitHub

---

# 📊 Exemplo de Consulta

```sql
SELECT
    c.Fname,
    COUNT(o.idOrder) AS total_pedidos
FROM clients c
JOIN orders o
ON c.idClient = o.idOrderClient
GROUP BY c.idClient;
```

---

# 🚀 Autor

Projeto desenvolvido para fins de estudo em **Banco de Dados e SQL**.

---

# 📚 Aprendizados

Durante o desenvolvimento deste projeto foram aplicados conceitos de:

- Modelagem EER
- Normalização
- Criação de esquemas relacionais
- Implementação de queries complexas
- Estruturação de projetos de banco de dados
