#Procedimiento para actualizar reservaciones
DELIMITER $$
CREATE PROCEDURE ActualizarReservacion(
	IN idReservacion INT,
    IN idHabitacion INT,
	IN fechaEntrada DATE,
    IN fechaSalida DATE,
    IN cantAdultos INT,
    OUT outResultCode INT
)
BEGIN
	
    #Declara excepcion para hacer el rollback si se da un error
    DECLARE exit handler for sqlexception 
    BEGIN 
		SET outResultCode = 50005;
        ROLLBACK;
    END;
	
    #saca la cantidad de dias
	SELECT @dias := DATEDIFF(fechaSalida, fechaEntrada);
    
    #Captura el precio
    SELECT @precio :=  H.PrecioXNoche 
    FROM Habitacion H WHERE H.Id = idHabitacion;
    
    #Actualiza la reservación
    UPDATE Reservacion
    SET IdHabitacion = idHabitacion,
		FechaEntrada = fechaEntrada,
        FechaSalida = fechaSalida,
        CantidadAdultos = cantAdultos,
        Total = @dias * @precio * CantidadHabitaciones
    WHERE Id = idReservacion;
   
    SET outResultCode =0;
END
$$



