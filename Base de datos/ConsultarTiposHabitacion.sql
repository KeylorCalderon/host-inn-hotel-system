#Procedimiento para consultar los tipos de habitaciones
DELIMITER $$
CREATE PROCEDURE ConsultarTiposHabitacion()
BEGIN
	
    #Realiza la consulta
	SELECT Id, Nombre, CapacidadMaxima, Descripcion
    FROM TipoHabitacion;
    
END;
$$

#Prueba
#CALL ConsultarTiposHabitacion()