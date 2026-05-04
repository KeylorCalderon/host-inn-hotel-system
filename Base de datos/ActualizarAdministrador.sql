#Procedimiento para actualizar administradores
DELIMITER $$
CREATE PROCEDURE ActualizarAdministrador(
	IN idAdmin INT,
    IN nombre VARCHAR(64),
	IN apellidos VARCHAR(64),
	IN identificacion int,
    IN descripcionPuesto VARCHAR(256),
    OUT outResultCode INT
)
BEGIN
	
    #Declara excepcion para hacer el rollback si se da un error
    DECLARE exit handler for sqlexception 
    BEGIN 
		SET outResultCode = 50005;
        ROLLBACK;
    END;
	 

	UPDATE Administrador
    SET Nombre = nombre, Apellidos = apellidos, NumeroIdentificacion = identificacion,
		DescripcionPuesto = descripcionPuesto
	WHERE Id = idAdmin;

	#No hay errores
	SET outResultCode = 0;
END
$$
