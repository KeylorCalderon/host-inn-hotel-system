#Procedimiento para ingresar habitaciones en hoteles
DELIMITER $$
CREATE PROCEDURE IngresarHabitacion(
	IN idHotel INT,
    IN idTipoHabitacion INT,
    IN cantidad INT,
    IN dimension VARCHAR(64),
    IN foto longblob,
    IN numeroCamas INT,
    IN precioXNoche DECIMAL (15,3),
    IN facilidades VARCHAR(1024),
    OUT outResultCode INT
)
BEGIN
	
    #Declara excepcion para hacer el rollback si se da un error
    DECLARE exit handler for sqlexception 
    BEGIN 
		SET outResultCode = -1;
        ROLLBACK;
    END;
	
	#Inserta los datos
	INSERT INTO Habitacion (IdHotel, IdTipoHabitacion, Cantidad, Dimension, Foto, NumeroCamas, PrecioXNoche, Facilidades, Activo)
	VALUES(idHotel, idTipoHabitacion, cantidad, dimension, foto, numeroCamas, precioXNoche, facilidades, 1);
    
	#No hay errores, entonces regresa el id de la habitacion ingresada
	SET outResultCode = LAST_INSERT_ID();

END
$$

CALL IngresarHabitacion(11, 2, 20, '15 metros cuadrados', 'C/foto', 2, 80, 'varias', @outs);
SELECT @outs;
