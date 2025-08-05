-- Insere vários produtos do tipo Sabor da Serra
INSERT INTO tabela_de_produtos (CODIGO_DO_PRODUTO, NOME_DO_PRODUTO, SABOR, TAMANHO, EMBALAGEM, PRECO_DE_LISTA) VALUES
('1040107', 'Light - 350 ml - Melancia', 'Melancia', '350 ml', 'Lata', 4.56),
('1040108', 'Light - 350 ml - Graviola', 'Graviola', '350 ml', 'Lata', 4.00),
('1040109', 'Light - 350 ml - Tangerina', 'Tangerina', '350 ml', 'Lata', 4.56),
('1040110', 'Light - 350 ml - Abacaxi', 'Abacaxi', '350 ml', 'Lata', 4.56),
('1040111', 'Light - 350 ml - Manga', 'Manga', '350 ml', 'Lata', 4.00),
('1040112', 'Light - 350 ml - Uva', 'Uva', '350 ml', 'Lata', 4.56),
('1040113', 'Light - 350 ml - Morango', 'Morango', '350 ml', 'Lata', 4.56),
('1040114', 'Light - 350 ml - Limão', 'Limão', '350 ml', 'Lata', 4.00),
('1040115', 'Light - 350 ml - Maracujá', 'Maracujá', '350 ml', 'Lata', 4.56),
('1040116', 'Light - 350 ml - Cajú', 'Cajú', '350 ml', 'Lata', 4.56),
('1040117', 'Light - 350 ml - Pitanga', 'Pitanga', '350 ml', 'Lata', 4.00),
('1040118', 'Light - 350 ml - Acerola', 'Acerola', '350 ml', 'Lata', 4.56);

-- Seleciona todos os registros da tabela de produtos
SELECT * FROM tabela_de_produtos;

-- Atualiza o preço de lista dos produtos do tipo Sabor da Serra
UPDATE tabela_de_produtos SET PRECO_DE_LISTA = 8.00 WHERE SABOR = 'Sabor da Serra';

-- Seleciona todos os registros da tabela de produtos novamente para verificar a atualização
SELECT * FROM tabela_de_produtos;

-- Apaga os produtos do tipo Sabor da Serra
DELETE FROM tabela_de_produtos WHERE SABOR = 'Sabor da Serra';

-- Seleciona todos os registros da tabela de produtos para verificar a exclusão
SELECT * FROM tabela_de_produtos;

-- Cria uma stored procedure chamada MANIPULAÇÃO_DADOS
CREATE PROCEDURE MANIPULACAO_DADOS()
BEGIN
    -- Insere vários produtos
    INSERT INTO tabela_de_produtos (CODIGO_DO_PRODUTO, NOME_DO_PRODUTO, SABOR, TAMANHO, EMBALAGEM, PRECO_DE_LISTA) VALUES
    ('1040107', 'Light - 350 ml - Melancia', 'Melancia', '350 ml', 'Lata', 4.56),
    ('1040108', 'Light - 350 ml - Graviola', 'Graviola', '350 ml', 'Lata', 4.00),
    ('1040109', 'Light - 350 ml - Tangerina', 'Tangerina',

    )
