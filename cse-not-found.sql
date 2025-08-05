CREATE PROCEDURE ACHA_TIPO_SABOR_ERRO(IN produto VARCHAR(20), OUT tipo VARCHAR(20))
BEGIN
    CASE produto
        WHEN 'LIMA/LIMÃO' THEN SET tipo = 'CÍTRICO';
        WHEN 'LARANJA' THEN SET tipo = 'CÍTRICO';
        WHEN 'MORANGO' THEN SET tipo = 'DOCE';
        WHEN 'LIMÃO' THEN SET tipo = 'CÍTRICO';
        WHEN 'UVA' THEN SET tipo = 'DOCE';
    END CASE;
END

CREATE PROCEDURE ACHA_TIPO_SABOR_ERRO(IN produto VARCHAR(20), OUT tipo VARCHAR(20))
BEGIN
    DECLARE MSG_ERRO VARCHAR(30);
    DECLARE CONTINUE HANDLER FOR 1339
    SET MSG_ERRO = 'CASE não está completo';

    CASE produto
        WHEN 'LIMA/LIMÃO' THEN SET tipo = 'CÍTRICO';
        WHEN 'LARANJA' THEN SET tipo = 'CÍTRICO';
        WHEN 'MORANGO' THEN SET tipo = 'DOCE';
        WHEN 'LIMÃO' THEN SET tipo = 'CÍTRICO';
        WHEN 'UVA' THEN SET tipo = 'DOCE';
    END CASE;

    SELECT MSG_ERRO;
END

