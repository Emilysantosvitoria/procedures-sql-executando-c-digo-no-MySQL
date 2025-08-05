CREATE PROCEDURE TESTE_SELECT_INTO()
BEGIN
  DECLARE VNOME VARCHAR(50);
  SELECT NOME INTO VNOME FROM TABELA_DE_CLIENTES;
  -- Aqui você pode usar a variável VNOME para alguma coisa, como exibir o valor
  SELECT VNOME;
END;

