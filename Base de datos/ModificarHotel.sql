#Procedimiento para modificar hoteles
DELIMITER $$
CREATE PROCEDURE ModificarHotel(
	IN idHotel INT,
    IN nombre VARCHAR(64),
	IN ubicacion VARCHAR(128),
    IN descripcion VARCHAR(256),
    IN comodidades VARCHAR(1024),
    OUT outResultCode INT
)
BEGIN
	
    #Declara excepcion para hacer el rollback si se da un error
    DECLARE exit handler for sqlexception 
    BEGIN 
		SET outResultCode = -1;
        ROLLBACK;
    END;
	
	
	#Actualiza los datos
    UPDATE Hotel 
    SET Nombre = nombre,
		Ubicacion = ubicacion,
        Descripcion = descripcion,
        Comodidades = comodidades
	WHERE Id = idHotel;
    
	#No hay errores, entonces regresa el valor de éxito cero
	SET outResultCode = 0;

END
$$

SELECT * FROM administrador
