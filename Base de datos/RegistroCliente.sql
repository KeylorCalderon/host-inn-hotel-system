#Procedimiento para insertar clientes
DELIMITER $$
CREATE PROCEDURE RegistroCliente(
	IN nombre VARCHAR(64),
	IN apellidos VARCHAR(64),
	IN correo VARCHAR(64),
    IN nacionalidad VARCHAR(64),
    IN usuario varchar(64),
    IN pass VARCHAR(64),
    OUT outResultCode INT
)
BEGIN
    
    #Declara excepcion para hacer el rollback si se da un error
    DECLARE exit handler for sqlexception 
    BEGIN 
		SET outResultCode = -2;
        ROLLBACK;
    END;
	
    #Valida que el usuario no exista
    IF EXISTS(SELECT C.Usuario FROM CuentaCliente C WHERE C.Usuario = usuario) THEN
    BEGIN
		SET outResultCode = -1;
    END;
    
    #Caso contrario
    ELSE
    BEGIN
		 #Ingresa el usuario y su cuenta
		START TRANSACTION ;
		
			INSERT INTO CuentaCliente (Usuario, Password)
			VALUES(usuario, AES_ENCRYPT(pass, 'password'));
			
			INSERT INTO Cliente(Usuario, Nombre, Apellidos, Correo, Nacionalidad, Activo)
			VALUES(usuario, nombre, apellidos, correo, nacionalidad, 1);
			
		COMMIT;
        
		#No hay errores, entonces setea el id del cliente insertado
		SET outResultCode = LAST_INSERT_ID();
        
    END;
    END IF;

END
$$

/*
CALL RegistroCliente ('Juan', 'Salazar Monge', 'juan@gmail.com', 'Costarricense', 'juancito', 'Hola123*', @outS);
SELECT @outS;
SELECT * FROM Cliente C INNER JOIN CuentaCliente CC ON C.Usuario = CC.Usuario
SELECT CAST(AES_DECRYPT(Password, 'password') AS CHAR) FROM CuentaCliente
*/