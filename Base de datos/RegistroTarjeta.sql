#Procedimiento para insertar tarjetas
DELIMITER $$
CREATE PROCEDURE RegistroTarjeta(
	IN idCliente INT,
	IN numero INT,
	IN titular VARCHAR(64),
    IN fechaVencimiento DATE,
    IN CSV INT,
    OUT outResultCode INT
)
BEGIN
	
    #Declara excepcion para hacer el rollback si se da un error
    DECLARE exit handler for sqlexception 
    BEGIN 
		SET outResultCode = 50005;
        ROLLBACK;
    END;
	
    #Valida que el cliente se haya registrado antes
    IF NOT EXISTS(SELECT C.Id FROM Cliente C WHERE C.Id = idCliente) THEN
    BEGIN
		SET outResultCode = 50005;
    END;
    
    #Caso contrario
    ELSE
    BEGIN
		 
		#Ingresa la tarjeta, sin transaccion pues es solo una tabla y esta es ímplicita por el lenguajes
		INSERT INTO Tarjeta (IdCliente, NumeroTarjeta, NombreTitular, FechaVencimiento, CodigoSeguridad)
		VALUES(idCliente, numero, titular, fechaVencimiento, CSV);
	
		#No hay errores
		SET outResultCode = 0;
        
    END;
    END IF;
END
$$

/* Prueba
CALL RegistroTarjeta (1, 2020113061, 'Juan Salazar', '2023-06-01', 456, @outS);
SELECT @outS
SELECT * FROM Tarjeta
*/