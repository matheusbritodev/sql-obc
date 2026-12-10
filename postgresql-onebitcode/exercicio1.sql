CREATE DATABASE lanchonete;

\c lanchonete;

CREATE TABLE IF NOT EXISTS clientes(
	id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	nome VARCHAR(100) NOT NULL,
	telefone VARCHAR(20) NOT NULL,
	endereco VARCHAR(200) NOT NULL,
	data_de_cadastro DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS fornecedores(
	id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	nome VARCHAR(100) NOT NULL,
	telefone VARCHAR(20) NOT NULL,
	email VARCHAR(200) NOT NULL UNIQUE,
	data_de_contratacao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	observacoes TEXT
);

CREATE TABLE IF NOT EXISTS lanches(
	id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	nome VARCHAR(100) NOT NULL,
	descricao TEXT,
	preco NUMERIC(10,2) NOT NULL
);

CREATE TYPE status_pedido AS ENUM ('Em análise', 'Em produção', 'Pronto');
CREATE TABLE IF NOT EXISTS pedidos(
	id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	mesa VARCHAR(5) NOT NULL,
	data_e_hora_do_pedido TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	situacao status_pedido NOT NULL DEFAULT 'Em análise'
);

CREATE TABLE IF NOT EXISTS ingredientes_em_estoque (
	id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	nome VARCHAR(100) NOT NULL,
	categoria VARCHAR(50) NOT NULL,
	quantidade INT NOT NULL
);

ALTER TABLE cliente ADD CONSTRAINT cliente_telefone_unique UNIQUE (telefone);


INSERT INTO clientes (nome, telefone, endereco) 
VALUES ;
INSERT INTO clientes (nome, telefone, endereco) 
VALUES ;
-- 1. Inserindo Clientes
INSERT INTO clientes (nome, telefone, endereco) VALUES
('Matheus', '(98) 99152-3618', 'Rua do Sol, 41 - Alto de Fátima'),
('Maria Vitoria', '(99) 99999-9999', 'Rua São José, 266 - João Paulo'),
('Ana Silva', '(98) 98123-4567', 'Rua das Flores, 120 - Centro'),
('Carlos Eduardo', '(98) 98876-5432', 'Av. Principal, 450 - Cohab'),
('Mariana Costa', '(98) 99111-2233', 'Travessa São João, 88 - Anil'),
('João Pedro', '(98) 98444-5566', 'Rua do Sol, 310 - Renascença');

-- 2. Inserindo Fornecedores
INSERT INTO fornecedores (nome, telefone, email, observacoes) VALUES
('Distribuidora Pão Quente', '(98) 3221-1000', 'contato@paoquente.com.br', 'Entregas de pão brioche toda segunda e quinta'),
('Frigorífico Boi Bom', '(98) 3232-2000', 'vendas@boibom.com.br', 'Carne fresca para blend de hambúrguer'),
('Laticínios do Vale', '(98) 3245-3000', 'pedidos@laticiniosvale.com.br', 'Queijo cheddar, muçarela e catupiry'),
('Hortifruti Frescor', '(98) 98700-1122', 'frescor@hortifruti.com', 'Alface, tomate e cebola roxa');

-- 3. Inserindo Lanches
INSERT INTO lanches (nome, descricao, preco) VALUES
('X-Burger Clássico', 'Pão brioche, blend bovino 160g, queijo cheddar e maionese da casa', 24.90),
('X-Salada Especial', 'Pão brioche, blend 160g, queijo muçarela, alface americana, tomate e cebola roxa', 27.50),
('X-Bacon Supreme', 'Pão australiano, blend 180g, duplo cheddar, bacon crocante e molho barbecue', 32.00),
('Veggie Burger', 'Pão integral, hambúrguer de grão-de-bico, queijo prato, rúcula e tomate seco', 26.00);

-- 4. Inserindo Pedidos (usando os valores exatos do seu ENUM)
INSERT INTO pedidos (mesa, situacao) VALUES
('M01', 'Pronto'),
('M04', 'Em produção'),
('M02', 'Em análise'),
('M05', 'Em produção');

-- 5. Inserindo Ingredientes em Estoque
INSERT INTO ingredientes_em_estoque (nome, categoria, quantidade) VALUES
('Pão Brioche', 'Padaria', 80),
('Blend Bovino 160g', 'Carnes', 65),
('Queijo Cheddar Fatiado', 'Laticínios', 120),
('Bacon em Tiras', 'Frios', 40),
('Alface Americana', 'Hortifruti', 25),
('Tomate Italiano', 'Hortifruti', 35);


SELECT * FROM ingredientes_em_estoque
WHERE categoria IN ('Carnes', 'Frios') AND quantidade > 50;

SELECT * FROM clientes
WHERE nome = 'Matheus';

SELECT * FROM lanches
WHERE descricao IS NULL OR descricao = '';