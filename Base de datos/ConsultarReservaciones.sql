#Procedimiento para consultar las reservaciones de un hotel
DELIMITER $$
CREATE PROCEDURE ConsultarReservaciones( IN idHotel INT)
BEGIN
	
    #Consulta las estadías pasadas
	SELECT R.Id, R.IdCliente, R.IdEstadoPago, R.IdHotel, 
		   DATE_FORMAT(R.FechaEntrada, '%d/%m/%Y') AS FechaEntrada, 
           DATE_FORMAT(R.FechaSalida, '%d/%m/%Y') AS FechaSalida, 
           R.CantidadAdultos, R.Total,
		   C.Nombre AS 'nombreCliente', C.Apellidos, E.Estado, H.Nombre AS 'nombreHotel',
           T.Nombre AS 'tipoHabitacion', R.CantidadHabitaciones
    FROM Reservacion R
    INNER JOIN Cliente C ON C.Id = R.IdCliente
    INNER JOIN Hotel H ON H.Id = R.IdHotel
    INNER JOIN EstadoPago E ON E.Id = R.IdEstadoPago
        INNER JOIN Habitacion Ha ON Ha.Id = R.IdHabitacion
    INNER JOIN TipoHabitacion T ON T.Id = Ha.IdTipoHabitacion
    WHERE R.Activo = 1 AND (SELECT CONVERT (Now(), DATE)) > R.FechaEntrada AND R.IdHotel = idHotel;
    
    #Consulta las estadías futuras
	SELECT R.Id, R.IdCliente, R.IdEstadoPago, R.IdHotel, 
		   DATE_FORMAT(R.FechaEntrada, '%d/%m/%Y') AS FechaEntrada, 
           DATE_FORMAT(R.FechaSalida, '%d/%m/%Y') AS FechaSalida, 
           R.CantidadAdultos, R.Total,
		   C.Nombre AS 'nombreCliente', C.Apellidos, E.Estado, H.Nombre AS 'nombreHotel',
           T.Nombre AS 'tipoHabitacion', R.CantidadHabitaciones
    FROM Reservacion R
    INNER JOIN Cliente C ON C.Id = R.IdCliente
    INNER JOIN Hotel H ON H.Id = R.IdHotel
    INNER JOIN EstadoPago E ON E.Id = R.IdEstadoPago
    INNER JOIN Habitacion Ha ON Ha.Id = R.IdHabitacion
    INNER JOIN TipoHabitacion T ON T.Id = Ha.IdTipoHabitacion
    WHERE R.Activo = 1 AND (SELECT CONVERT (Now(), DATE)) < R.FechaEntrada AND R.IdHotel = idHotel;
    
END;
$$

#CALL  ConsultarReservaciones(11)

