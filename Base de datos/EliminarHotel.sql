#Procedimiento para eliminar un hotel
DELIMITER $$
CREATE PROCEDURE EliminarHotel( IN idHotel INT)
BEGIN
	
    #Realiza el borrado lógico
    UPDATE Hotel
    SET Activo = 0
    WHERE Id = idHotel;
  
END;
$$

#Prueba
#CALL EliminarHotel(1)
#SELECT * FROM Hotel