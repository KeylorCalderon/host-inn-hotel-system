#Procedimiento para consultar los recepcionistas de un hotel segun el gerente
DELIMITER $$
CREATE PROCEDURE ConsultarRecepcionistas( IN idAdmin INT)
BEGIN
	
    #Primero adquiere el id del hotel del gerente
    SELECT IdHotel 
    FROM HotelXEmpleado 
    WHERE IdAdministrador = idAdmin;
    
    #Realiza la consulta
	SELECT A.Id, A.Nombre, A.Apellidos, A.NumeroIdentificacion, A.DescripcionPuesto, A.Usuario, CONVERT (AES_DECRYPT(C.Password, 'password'), CHAR) AS 'Pass'
    FROM Administrador A
    INNER JOIN CuentaAdministrador C ON C.Usuario = A.Usuario
    INNER JOIN HotelXEmpleado H ON H.IdAdministrador = A.Id
    WHERE A.Activo = 1 AND A.IdRol = 3 AND H.IdHotel = (SELECT IdHotel FROM HotelXEmpleado WHERE IdAdministrador = idAdmin);
    
END;
$$

#CALL ConsultarRecepcionistas(3)

