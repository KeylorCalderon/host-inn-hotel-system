#Procedimiento para consultar los hoteles
DELIMITER $$
CREATE PROCEDURE ConsultarHoteles()
BEGIN
	
    #Realiza la consulta
	SELECT Id, Nombre, Ubicacion, Descripcion, Foto, Comodidades
    FROM Hotel WHERE Activo = 1;    
END;
$$

#Prueba
#CALL ConsultarHoteles()