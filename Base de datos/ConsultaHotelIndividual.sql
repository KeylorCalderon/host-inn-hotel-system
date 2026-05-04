#Procedimiento para consultar un hotel individual
DELIMITER $$
CREATE PROCEDURE ConsultaHotelIndividual( IN idHotel INT )
BEGIN

    #Realiza la consulta
	SELECT Id, Nombre, Ubicacion, Descripcion, Foto, Comodidades
    FROM Hotel WHERE Activo = 1 AND Id = idHotel; 

END;
$$

#Prueba
#CALL ConsultaHotelIndividual(1);