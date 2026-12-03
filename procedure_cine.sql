CREATE DEFINER=`root`@`localhost` PROCEDURE `create_entrada`(
IN p_nif VARCHAR(9),
    IN p_id_cuenta INT,
    IN p_id_butaca INT,
    OUT error INT
)
BEGIN


declare exit handler for 1264
begin
rollback;
SEt error =1264;
end;

DECLARE EXIT HANDLER FOR 1062
begin
rollback;
SEt error = 1062;
end;

declare exit handler for sqlexception
begin 
rollback;
set error = 1;
end;

set error =0;

start transaction;
UPDATE cuentas 
SET 
    saldo = saldo - 5
WHERE
    int_cuenta = p_id_cuenta AND saldo >= 5;
    
 IF ROW_COUNT() = 0 THEN
        SET error = 1;
        ROLLBACK;
    ELSE
        INSERT INTO entradas (id_butaca, nif)
        VALUES (p_id_butaca, p_nif);

        COMMIT;
    END IF;
END