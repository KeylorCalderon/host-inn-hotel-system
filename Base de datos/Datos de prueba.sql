#Ingresa roles
INSERT INTO Rol(Nombre)
VALUES('Alto Gerente'),('Gerente Individual'),('Recepcionista'), ('Empleado Root');
#SELECT * FROM Rol;

#Ingresa tipos de habitaciones
INSERT INTO TipoHabitacion(Nombre, CapacidadMaxima, Descripcion)
VALUES ('Individual', 1, 'Habitacion para una persona, especial para pasar noches de negocio'), 
	   ('Doble', 2, 'Habitación diseñada para dos personas o menos, cómoda para pasar tiempo con tu pareja'), 
       ('Cuadruple', 4, 'Habitación familiar para compartir tiempo con tus hijos o amigos cercanos'), 
	   ('Suite', 10, 'Habitación estrella, especial para organizar fiestas y comprtir con amigos');
SELECT * FROM TipoHabitacion;

#Ingresa los estados de pago
INSERT INTO estadopago (Estado)
VALUES ('Pago Hotel'), ('Pago Web'), ('Pagado');


#Ingresa cliente de prueba y su tarjeta
CALL RegistroCliente ('Juan', 'Salazar Monge', 'juan@gmail.com', 'Costarricense', 'juancito', 'Hola123*', @outS);
SELECT @outS;
#SELECT * FROM Cliente C INNER JOIN CuentaCliente CC ON C.Usuario = CC.Usuario;

CALL RegistroTarjeta (1, 2020113061, 'Juan Salazar', '2023-06-01', 456, @outS);
SELECT @outS;
#SELECT * FROM Tarjeta;

#Ingresa admin de prueba
CALL RegistroAdministrador(1, 'Jhonny', 'Picado Vega', '305350434', 'Realizar cierres fiscales', 'jhonnypv', 'Jhonny123', 0, @outS);
SELECT @outS;
CALL RegistroAdministrador(4, 'Marco', 'Venegas', '101230455', 'Empleado que registra más empleados', 'root', '123*', 0, @outS);
SELECT @outS;
#SELECT * FROM Administrador A INNER JOIN CuentaAdministrador CA ON A.Usuario = CA.Usuario;
SELECT * FROM HotelXEmpleado;

#Inserta hotel de prueba, guardar imagen a.jpg en C y no funciona, meter la foto manualmente
INSERT INTO Hotel(Nombre, Ubicacion, Descripcion, Foto, Comodidades, Activo)
VALUES('Holtel Host Inn Guanacaste', '150 metros de la municipalidad de Cañas, Guanacaste', 'Hotel cercano a la playa para disfrutar de unas dulces vacaciones', LOAD_FILE('C:/a.jpg'), 
		'Parqueo gratuito.\nBuffet.\nServicio Wifi\nTour por las 4 playas más visitadas de la localidad', 1);

INSERT INTO Hotel(Nombre, Ubicacion, Descripcion, Foto, Comodidades, Activo)
VALUES('Holtel Host Inn Santa Ana', 'Centro de la ciudad, 300 metros oeste del mercado central', 'Especializado en ejecutivos y personasn que se encuentran en viajes de negocios', LOAD_FILE('C:/b.jpg'), 
		'Parqueo en descuento\nUna noche a mitad de precio\nServicio de transporte propio del hotel', 1);

#Insertar habitaciones para el hotel 1
INSERT INTO Habitacion (IdHotel, IdTipoHabitacion, Cantidad, Dimension, Foto, NumeroCamas, PrecioXNoche, Facilidades, Activo)
VALUES (1,1,20, '15 metros cuadrados', 'C:/a.jpg', 1, 85, 'Aire acondicionado\nTelevisión\nComputadora', 1),
	   (1,2,15, '20 metros cuadrados', 'C:/b.jpg', 2, 97.9, 'Aire acondicionado\nTelevisiónXCable\nComputadora', 1),
       (1,3,6, '30 metros cuadrados', 'C:/a.jpg', 3, 110, 'Aire acondicionado\nEquipo de sonido', 1),
       (1,4,1, '50 metros cuadrados', 'C:/a.jpg', 7, 170.5, 'Aire acondicionado\nCine en la habitación\nParqueo incluido\nIntación en el bar por $30', 1);

#Insertar habitaciones para el otro hotel
INSERT INTO Habitacion (IdHotel, IdTipoHabitacion, Cantidad, Dimension, Foto, NumeroCamas, PrecioXNoche, Facilidades, Activo)
VALUES (2,1,15, '12 metros cuadrados', 'C:/a.jpg', 1, 70, 'Servicio a la habitación\nDesayuno incluido\nRebaja en 50% del parqueo', 1);


SELECT * FROM cliente;
#Inserta reservaciones de prueba NO SIRVE
CALL RegistroReservacion(1,1,11,'2021-11-05','2021-11-08', 5, @res);
SELECT @res;

CALL RegistroReservacion(2,3,11,'2021-11-28','2021-11-30', 4, @res);
SELECT @res;

CALL RegistroReservacion(3,1,11,'2021-12-08','2021-12-14', 2, @res);
SELECT @res;

SELECT * FROM habitacion;

/*
DELETE FROM reservacion;
DELETE FROM habitacionesXreservacion
DELETE FROM hotelxempleado;
DELETE FROM Administrador;
ALTER TABLE Administrador auto_increment = 1;
DELETE FROM cuentaadministrador;
DELETE FROM Habitacion WHERE IdHotel =11;
ALTER TABLE Hotel auto_increment = 1;
*/

SELECT * FROM Habitacion;
SELECT * FROM hotel;
SELECT * FROM hotelxempleado;
SELECT * FROM Administrador;
SELECT * FROM CuentaAdministrador;
SELECT * FROM Reservacion

