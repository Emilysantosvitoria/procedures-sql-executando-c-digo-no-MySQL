-- Stored procedure para exibir "ALO_MUNDO"
CREATE PROCEDURE ALO_MUNDO ()
BEGIN
SELECT
  "AlO_MUNDO";
END;
-- Para chamar a stored procedure
CALL ALO_MUNDO ();
-- Stored procedure para mostrar um número
CREATE PROCEDURE MOSTRA_NÚMERO ()
BEGIN
SELECT
  (1 + 9) - 5;
END;
-- Para chamar a stored procedure
CALL MOSTRA_NÚMERO ();
-- Stored procedure para mostrar um número com alias
CREATE PROCEDURE MOSTRA_NÚMERO_ALIAS ()
BEGIN
SELECT
  (1 + 9) - 5 AS RESULTADO;
END;
-- Para chamar a stored procedure
CALL MOSTRA_NÚMERO_ALIAS ();
-- Stored procedure com funções
CREATE PROCEDURE SP_COM_FUNÇÕES ()
BEGIN
SELECT
  CONCAT(
    "ALO_MUNDO",
    "...",
    (
      1 + 9 - 5
    )
  ) AS ITENS_COMBINADOS;
END;
-- Para chamar a stored procedure
CALL SP_COM_FUNÇÕES ();
-- Stored procedure com comentários
CREATE PROCEDURE SP_COM_COMENTÁRIOS ()
BEGIN
  /*
  VAMOS EXIBIR ITENS COMBINADOS
  ENTRE TEXTOS E NÚMEROS
  */
  -- Usando a função CONCAT
SELECT
  CONCAT(
    "ALO_MUNDO",
    "...",
    (
      1 + 9 - 5
    )
  ) AS ITENS_COMBINADOS;
END;
-- Para chamar a stored procedure
CALL SP_COM_COMENTÁRIOS ();