#Procedimiento para logear usuarios
DELIMITER $$
CREATE PROCEDURE LoginCliente(
	IN usuario VARCHAR(64),
    IN pass VARCHAR(64),
    OUT outIdCliente INT
)
BEGIN
	
    #Asigna error
    SET outIdCliente = -1;
    
    #Valida que el usuario exista
    IF EXISTS(SELECT CC.Usuario FROM CuentaCliente CC WHERE CC.Usuario = usuario) THEN
    BEGIN
		
        #Valida que la contraseña ingresada sea igual a la del usuario
        IF ((SELECT CC.Password FROM CuentaCliente CC WHERE CC.Usuario = usuario) = AES_ENCRYPT(pass, 'password')) 
        THEN BEGIN
        
			#Setea el id del cliente
			SELECT C.Id INTO outIdCliente FROM Cliente C WHERE C.Usuario = usuario;
        END;
		END IF;
    END;
    END IF;
END;
$$

/*
CALL LoginCliente('juancito', 'Hola123*', @outS);
SELECT @outS;
*/