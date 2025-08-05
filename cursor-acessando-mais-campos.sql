-- Criação da stored procedure
CREATE PROCEDURE LOOPING_CURSOR_MÚLTIPLAS_COLUNAS()
BEGIN
  -- Declaração da variável de fim de cursor
  DECLARE FIM_DO_CURSOR INT DEFAULT 0;

  -- Declaração das variáveis para cada coluna
  DECLARE VNOME, VENDEREÇO, VCIDADE, VESTADO, VCEP VARCHAR(150);

  -- Declaração do cursor
  DECLARE C CURSOR FOR
  SELECT NOME, ENDEREÇO_1, CIDADE, ESTADO, CEP FROM TABELA_DE_CLIENTES;

  -- Error handler para detectar o fim do cursor
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET FIM_DO_CURSOR = 1;

  -- Abre o cursor
  OPEN C;

  -- Loop principal
  WHILE FIM_DO_CURSOR = 0 DO
    FETCH C INTO VNOME, VENDEREÇO, VCIDADE, VESTADO, VCEP;

    IF FIM_DO_CURSOR = 0 THEN
      -- Concatenação dos valores
      SELECT CONCAT(VNOME, ' Endereço: ', VENDEREÇO, ', ', VCIDADE, ' - ', VESTADO, ' CEP: ', VCEP);
    END IF;
  END WHILE;

  -- Fecha o cursor
  CLOSE C;
END;

-- Chamada da stored procedure
CALL LOOPING_CURSOR_MÚLTIPLAS_COLUNAS();

