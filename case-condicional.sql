DELIMITER //

CREATE PROCEDURE ACHA_STATUS_PRECO(IN VPRECO DECIMAL(10,2))
BEGIN
    IF VPRECO > 12 THEN
        SELECT 'Produto caro';
    ELSEIF VPRECO >= 7 AND VPRECO <= 12 THEN
        SELECT 'Produto em conta';
    ELSE
        SELECT 'Produto barato';
    END IF;
END //

DELIMITER ;

DELIMITER //

CREATE PROCEDURE ACHA_STATUS_PRECO_CASE(IN VPRECO DECIMAL(10,2))
BEGIN
    CASE
        WHEN VPRECO > 12 THEN
            SELECT 'Produto caro';
        WHEN VPRECO >= 7 AND VPRECO <= 12 THEN
            SELECT 'Produto em conta';
        WHEN VPRECO < 7 THEN
            SELECT 'Produto barato';
    END CASE;
END //

DELIMITER ;

