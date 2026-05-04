#Procedimiento para consultar los roles
DELIMITER $$
CREATE PROCEDURE ConsultarRoles()
BEGIN
	
    #Realiza la consulta
	SELECT Id, Nombre
    FROM Rol;
END;
$$