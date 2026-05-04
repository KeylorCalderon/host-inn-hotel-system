#Procedimiento para consultar las HabitacionesXHotel
DELIMITER $$
CREATE PROCEDURE ConsultaHabitacionesXhotel( IN idHotel INT )
BEGIN
    #Realiza la consulta
    SELECT H.Id, H.Cantidad, H.Dimension, H.Foto, H.NumeroCamas, H.PrecioXNoche, H.Facilidades, TH.Nombre AS 'TipoHabitacion', TH.Descripcion 
    FROM Habitacion H 
    INNER JOIN TipoHabitacion TH ON H.IdTipoHabitacion = TH.Id
    INNER JOIN Hotel HO ON H.IdHotel = HO.Id
    WHERE HO.Id = idHotel AND H.Activo = 1;

END;
$$

#Prueba
#CALL ConsultaHabitacionesXhotel(1)