DELIMITER $$
CREATE DEFINER=`root`@`localhost` PROCEDURE `create_entrada`()
BEGIN

start transaction;
update cuentas set saldo = saldo - 5 where int_cuenta= 1;
commit;
END$$
DELIMITER ;
CALL `cine`.`create_entrada`(  '23456789B',
    7,
    12,
    @error);

table cuentas;

table entradas;

