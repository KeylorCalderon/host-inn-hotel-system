#Procedimiento para insertar reservaciones
DELIMITER $$
CREATE PROCEDURE RegistroReservacion(
	IN idCliente INT,
    IN idEstadoPago INT,
	IN idHotel INT,
    IN idHabitacion INT,
	IN fechaEntrada DATE,
    IN fechaSalida DATE,
    IN cantidadAdultos INT,
    IN cantidadHabitaciones INT,
    OUT outResultCode INT
)
BEGIN
	
    #Declara excepcion para hacer el rollback si se da un error
    DECLARE exit handler for sqlexception 
    BEGIN 
		SET outResultCode = -1;
        ROLLBACK;
    END;
	
    #saca la cantidad de dias
	SELECT @dias := DATEDIFF(fechaSalida, fechaEntrada);
    
    #Captura el precio
    SELECT @precio :=  H.PrecioXNoche 
    FROM Habitacion H WHERE H.Id = idHabitacion;
    
    #Ingresa la reservacion
	INSERT INTO Reservacion (IdCliente, IdEstadoPago, IdHotel, IdHabitacion, FechaEntrada, 
							FechaSalida, CantidadAdultos, CantidadHabitaciones, Total, Activo)
	VALUES(idCliente, idEstadoPago, idHotel, idHabitacion, fechaEntrada, 
							fechaSalida, cantidadAdultos, cantidadHabitaciones, (@dias*@precio*CantidadHabitaciones), 1);
	
    SET outResultCode = LAST_INSERT_ID();
    
END
$$



