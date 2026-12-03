DELIMITER $$
CREATE DEFINER=`root`@`localhost` PROCEDURE `crear_email`()
BEGIN

    DECLARE nombre VARCHAR(20);
    DECLARE apellido1 VARCHAR(20);
    DECLARE apellido2 VARCHAR(20);
    DECLARE dominio VARCHAR(20);
    DECLARE v_email VARCHAR(100);
    DECLARE v_id INT;

    DECLARE done BOOLEAN DEFAULT FALSE;

    DECLARE dominios CURSOR FOR
        SELECT id, nombre, apellido1, apellido2
        FROM alumnos;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    SET dominio = '@alumnos.com';

    START TRANSACTION;

    OPEN dominios;

    bucle: LOOP

        FETCH dominios INTO v_id, nombre, apellido1, apellido2;

        IF done THEN
            LEAVE bucle;
        END IF;

        SET v_email = CONCAT(nombre, apellido1, apellido2, dominio);

        UPDATE alumnos
        SET email = v_email
        WHERE id = v_id;

    END LOOP;

    CLOSE dominios;

    COMMIT;

END$$
DELIMITER ;
CALL `cursores`.`crear_email`();

table alumnos;


SELECT * FROM alumnos;

SELECT id, nombre, apellido1, apellido2,
       CONCAT(nombre, apellido1, apellido2, '@alumnos.com') AS email_calculado
FROM alumnos;