#Procedimiento para consultar los admins
DELIMITER $$
CREATE PROCEDURE ConsultarAdministradores()
BEGIN
	
    #Realiza la consulta
	SELECT A.Id, A.IdRol, A.Nombre, A.Apellidos, A.NumeroIdentificacion, A.DescripcionPuesto, R.Nombre AS 'Rol'
    FROM Administrador A
    INNER JOIN Rol R ON R.Id = A.IdRol
    WHERE A.Activo = 1; 
END;
$$