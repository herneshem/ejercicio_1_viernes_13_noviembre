DELIMITER $$
CREATE DEFINER=`root`@`localhost` PROCEDURE `actualizar_columna_edad`()
    DETERMINISTIC
BEGIN
DECLARE v_id INT;
    DECLARE v_fecha DATE;
    DECLARE v_fin INT DEFAULT 0;
    
    DECLARE cursor_alumnos CURSOR FOR
        SELECT id, fecha_nacimiento
        FROM alumnos;
        
        DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_fin = 1;

    OPEN cursor_alumnos;
    
       bucle: LOOP

        FETCH cursor_alumnos INTO v_id, v_fecha;

        IF v_fin = 1 THEN
            LEAVE bucle;
        END IF;

UPDATE alumnos 
SET 
    edad = CALCULAR_EDAD(v_fecha)
WHERE
    id = v_id;

    END LOOP;
END$$
DELIMITER ;

CALL actualizar_columna_edad();

SELECT * FROM alumnos;