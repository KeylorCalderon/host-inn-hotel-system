#Procedimiento para insertar clientes
DELIMITER $$
CREATE PROCEDURE RegistroAdministrador(
	IN idRol INT,
    IN nombre VARCHAR(64),
	IN apellidos VARCHAR(64),
	IN identificacion int,
    IN descripcionPuesto VARCHAR(256),
    IN usuario varchar(64),
    IN pass VARCHAR(64),
    IN idHotel INT,
    OUT outResultCode INT
)
BEGIN
	
    #Declara excepcion para hacer el rollback si se da un error
    DECLARE exit handler for sqlexception 
    BEGIN 
		SET outResultCode = 50005;
        ROLLBACK;
    END;
	
    #Valida que el usuario no exista y que el rol exista
    IF (EXISTS(SELECT CA.Usuario FROM CuentaAdministrador CA WHERE CA.Usuario = usuario) 
		OR NOT EXISTS(SELECT R.Id FROM Rol R WHERE R.Id = idRol)) THEN
    BEGIN
		SET outResultCode = 4000;
    END;
    
    #Caso contrario
    ELSE
    BEGIN
		 #Ingresa el usuario y su cuenta
		START TRANSACTION ;
		
			INSERT INTO CuentaAdministrador (Usuario, Password)
			VALUES(usuario, AES_ENCRYPT(pass, 'password'));
			
			INSERT INTO Administrador(IdRol, Usuario, Nombre, Apellidos, NumeroIdentificacion, DescripcionPuesto, Activo)
			VALUES(idRol, usuario, nombre, apellidos, identificacion, descripcionPuesto, 1);
			
            #Asocia un empleado con un hotel, cuando el sea recepcionista o gerente
            INSERT INTO HotelXEmpleado(IdAdministrador, IdHotel)
            SELECT LAST_INSERT_ID(), idHotel 
            WHERE idRol = 2 OR idRol = 3;

        COMMIT;
	
		#No hay errores
		SET outResultCode = 0;
    END;
    END IF;

END
$$

/*
CALL RegistroAdministrador(1, 'Jhonny', 'Picado Vega', '305350434', 'Realizar cierres fiscales', 'jhonnypv', 'Jhonny123',0, @outS);
SELECT @outS;
SELECT * FROM Administrador A INNER JOIN CuentaAdministrador CA ON A.Usuario = CA.Usuario;
SELECT CAST(AES_DECRYPT(Password, 'password') AS CHAR) FROM CuentaAdministrador
*/