#Procedimiento para consultar un empleado
DELIMITER $$
CREATE PROCEDURE ConsultarAdministrador( IN idAdmin INT)
BEGIN
	
    #Realiza la consulta
	SELECT A.Id, A.Nombre, A.Apellidos, A.NumeroIdentificacion, A.DescripcionPuesto, A.Usuario, CONVERT (AES_DECRYPT(C.Password, 'password'), CHAR) AS 'Pass'
    FROM Administrador A
    INNER JOIN CuentaAdministrador C ON C.Usuario = A.Usuario
    WHERE A.Activo = 1 AND A.Id = idAdmin;    
END;
$$
#DROP procedure ConsultarAdministrador
#Prueba
#CALL ConsultarAdministrador(3)