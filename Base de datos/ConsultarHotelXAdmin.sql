#Procedimiento para consultar el idHotel del admin
DELIMITER $$
CREATE PROCEDURE ConsultarHotelXAdmin( IN idAdmin INT)
BEGIN
	
    #Consulta el id del hotel del admin
    SELECT IdHotel 
    FROM HotelXEmpleado 
    WHERE IdAdministrador = idAdmin;
    
END;
$$

