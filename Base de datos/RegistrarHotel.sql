#Procedimiento para ingresar hoteles
DELIMITER $$
CREATE PROCEDURE RegistrarHotel(
    IN nombre VARCHAR(64),
	IN ubicacion VARCHAR(128),
    IN descripcion VARCHAR(256),
    IN foto longblob,
    IN comodidades VARCHAR(1024),
    OUT outResultCode INT
)
BEGIN
	
    #Declara excepcion para hacer el rollback si se da un error
    DECLARE exit handler for sqlexception 
    BEGIN 
		SET outResultCode = -1;
        ROLLBACK;
    END;
	
	
	#Inserta los datos
	INSERT INTO Hotel(Nombre, Ubicacion, Descripcion, Foto, Comodidades, Activo)
    VALUES(nombre, ubicacion, descripcion, foto, comodidades, 1);
    
	#No hay errores, entonces regresa el id del hotel ingresado
	SET outResultCode = LAST_INSERT_ID();

END
$$

/*
CALL RegistrarHotel('Hotel Vara Blanca', '200 mts oeste de la iglesia del Carmen, Vara Blanca', 
	'Cercano a la playas y buena atención', 'foto', 
    'Parqueo.
     Buffet.
     Servicio a la habitación.', @outS);
SELECT @outS;
SELECT * FROM Hotel
*/