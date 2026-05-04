#Procedimiento para reservar una habitacion
DELIMITER $$
CREATE PROCEDURE ReservacionHabitacion(
	IN idReservacion INT,
    IN idHabitacion INT,
    IN cant INT,
    OUT outResultCode INT
)
BEGIN
	
    #Declara excepcion para hacer el rollback si se da un error
    DECLARE exit handler for sqlexception 
    BEGIN 
		SET outResultCode = 50005;
        ROLLBACK;
    END;
	
    #adquiere los dias de hospedaje
    SELECT @dias := DATEDIFF(R.FechaSalida, R.FechaEntrada) 
    FROM Reservacion R
    WHERE R.Id = idReservacion;
    
    #Consulta el costo por noche de la habitacion
    SELECT @precio := H.PrecioXNoche
    FROM Habitacion H
    WHERE H.Id = idHabitacion;
    
	START TRANSACTION ;
		#Reserva la habitacion
		INSERT INTO HabitacionesXReservacion(IdReservacion, IdHabitacion, Cantidad, Reservada)
		VALUES (idReservacion, idHabitacion, cant, 1);
		
		#Actualiza la cantidad de habitaciones
		UPDATE Habitacion
		SET Cantidad = Cantidad - cant
		WHERE Id = idHabitacion;
		
		#Actualiza el precio de la reservacion
		UPDATE Reservacion
		SET Total = Total + (@precio * @dias * cant)
		WHERE Id = idReservacion;
    
    COMMIT;
    
    SET outResultCode = 0;
END
$$

