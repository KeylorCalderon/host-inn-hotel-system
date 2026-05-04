#Procedimiento para logear administradores
DELIMITER $$
CREATE PROCEDURE LoginAdministrador(
	IN usuario VARCHAR(64),
    IN pass VARCHAR(64),
    OUT outIdAdmin INT,
    OUT outIdRol INT
)
BEGIN
	
    #Asigna error
    SET outIdAdmin = -1;
    
    #Valida que el usuario exista
    IF EXISTS(SELECT CA.Usuario FROM CuentaAdministrador CA WHERE CA.Usuario = usuario) THEN
    BEGIN
		
        #Valida que la contraseña ingresada sea igual a la del usuario
        IF ((SELECT CA.Password FROM CuentaAdministrador CA WHERE CA.Usuario = usuario) = AES_ENCRYPT(pass, 'password')) 
        THEN BEGIN
        
			#Setea codigo de éxito, si todo es correcto
			SELECT A.Id, A.IdRol INTO outIdAdmin, outIdRol FROM Administrador A WHERE A.Usuario = usuario;
        END;
		END IF;
    END;
    END IF;
END;
$$

/*
CALL LoginAdministrador('jhonnypv', 'Jhonny123', @outId, @outRol);
SELECT @outId, @outRol;
*/