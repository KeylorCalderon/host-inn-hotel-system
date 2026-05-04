#Procedimiento para eliminar admins
DELIMITER $$
CREATE PROCEDURE EliminarAdministrador( IN idAdmin INT)
BEGIN
	
    #Realiza la consulta
	UPDATE Administrador 
    SET Activo = 0
    WHERE Id = idAdmin;
    
END;
$$