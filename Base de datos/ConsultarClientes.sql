#Procedimiento para consultar los clientes activos
DELIMITER $$
CREATE PROCEDURE ConsultarClientes()
BEGIN
	    
    #Consulta los clientes
	SELECT C.Id, C.Usuario, C.Nombre, C.Apellidos, C.Correo, C.Nacionalidad, CC.Password 
    FROM Cliente C
    INNER JOIN CuentaCliente CC ON CC.Usuario = C.Usuario
    WHERE Activo = 1;
    
END;
$$

#CALL ConsultarClientes()
