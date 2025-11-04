# 🛒 Modelo de Banco de Dados – E-Commerce

Este repositório contém o modelo de banco de dados desenvolvido para um **sistema de e-commerce**, contemplando clientes PF/PJ, pedidos, produtos, pagamentos, entregas e fornecedores.

---

## 📘 Descrição Geral

O banco foi modelado para representar o fluxo completo de um e-commerce, desde o cadastro do cliente até a entrega do pedido.  
Ele contempla **clientes pessoa física (PF) e jurídica (PJ)**, múltiplas formas de pagamento, produtos vendidos por terceiros e controle de estoque.

---

## 🧩 Estrutura das Tabelas

### **Cliente**
| Campo | Tipo | Descrição |
|--------|------|-----------|
| idCliente | INT | Identificador único do cliente |
| nome | VARCHAR(45) | Nome completo ou razão social |
| identificacao | VARCHAR(45) | CPF (PF) ou CNPJ (PJ) |
| tipoCliente | VARCHAR(2) | Define se o cliente é `PF` ou `PJ` |
| endereco | VARCHAR(45) | Endereço principal do cliente |

> 🔹 Uma conta pode ser **PF ou PJ**, nunca ambas.

---

### **Pagamento**
| Campo | Tipo | Descrição |
|--------|------|-----------|
| idPagamento | INT | Identificador do pagamento |
| tipo | INT | Tipo de pagamento (ex: 1=Cartão, 2=Pix, 3=Boleto) |
| dadosPagamento | VARCHAR(100) | Informações do método (número do cartão, chave PIX, etc) |
| Cliente_idCliente | INT (FK) | Cliente vinculado ao pagamento |

> 🔹 Um cliente pode ter **várias formas de pagamento** cadastradas.

---

### **Pedido**
| Campo | Tipo | Descrição |
|--------|------|-----------|
| idPedido | INT | Identificador do pedido |
| statusPedido | VARCHAR(45) | Status atual do pedido |
| descricao | VARCHAR(45) | Detalhes do pedido |
| frete | FLOAT | Valor do frete |
| Cliente_idCliente | INT (FK) | Cliente que realizou o pedido |

---

### **Entrega**
| Campo | Tipo | Descrição |
|--------|------|-----------|
| idEntrega | INT | Identificador da entrega |
| status | INT | Status atual da entrega |
| codigoRastreio | VARCHAR(45) | Código de rastreamento da transportadora |

> 🔹 Cada pedido possui **um status de entrega** e um **código de rastreio**.

---

### **Pedido_has_Entrega**
Tabela de relação entre **Pedido** e **Entrega**.

| Campo | Tipo | Descrição |
|--------|------|-----------|
| Pedido_idPedido | INT (FK) | Pedido associado |
| Pedido_Cliente_idCliente | INT (FK) | Cliente do pedido |
| Entrega_idEntrega | INT (FK) | Entrega vinculada |

---

### **Produto**
| Campo | Tipo | Descrição |
|--------|------|-----------|
| idProduto | INT | Identificador do produto |
| categoria | VARCHAR(45) | Categoria do item |
| descricao | VARCHAR(45) | Descrição detalhada |
| valor | VARCHAR(45) | Valor do produto |

---

### **Fornecedor**
| Campo | Tipo | Descrição |
|--------|------|-----------|
| idFornecedor | INT | Identificador do fornecedor |
| razaoSocial | VARCHAR(45) | Nome da empresa |
| CNPJ | VARCHAR(45) | CNPJ do fornecedor |

---

### **Estoque**
| Campo | Tipo | Descrição |
|--------|------|-----------|
| idEstoque | INT | Identificador do estoque |
| local | VARCHAR(45) | Localização do depósito |

---

### **Relacionamentos**
| Relação | Tipo |
|----------|------|
| Cliente → Pagamento | 1:N |
| Cliente → Pedido | 1:N |
| Pedido → Entrega | 1:1 |
| Pedido → Produto | N:M |
| Produto → Fornecedor | N:M |
| Produto → Estoque | N:M |

---

## 🧠 Regras de Negócio

- Um cliente **não pode ser PF e PJ ao mesmo tempo**.
- Um cliente pode possuir **várias formas de pagamento**.
- Cada **pedido** está vinculado a **uma entrega**, com **status** e **código de rastreio**.
- Produtos podem ser vendidos por **terceiros** e vinculados a **fornecedores**.

---

## 🗂️ Tecnologias Sugeridas

- **MySQL** ou **PostgreSQL**
- **MySQL Workbench** (para modelagem)
- **Draw.io / Lucidchart** (para diagrama ER)
- **GitHub** (versionamento do modelo)

---

## 📄 Licença

Este projeto é de uso livre para fins acadêmicos e de estudo.

---

👨‍💻 **Autor:** Marlon Reis  
📅 **Ano:** 2025
