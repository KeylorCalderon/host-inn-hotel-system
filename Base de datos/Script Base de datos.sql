#Crea la base de datos
CREATE DATABASE HostInn;

#Tabla rol para admins
CREATE TABLE Rol(
	Id INT NOT NULL AUTO_INCREMENT,
	Nombre VARCHAR(64) NOT NULL,
	PRIMARY KEY(Id)
);

#tabla para registar admins
CREATE TABLE CuentaAdministrador(
	Usuario VARCHAR(64) NOT NULL,
	Password BLOB NOT NULL,
	PRIMARY KEY(Usuario)
);

#tabla de administrador
CREATE TABLE Administrador(
	Id INT NOT NULL AUTO_INCREMENT,
    IdRol INT NOT NULL,
    Usuario VARCHAR(64) NOT NULL,
    Nombre VARCHAR(64) NOT NULL,
    Apellidos VARCHAR(64) NOT NULL,
    NumeroIdentificacion INT NOT NULL,
    DescripcionPuesto VARCHAR(256) NOT NULL,
    Activo BOOLEAN NOT NULL,
	PRIMARY KEY(Id),
    FOREIGN KEY (IdRol) REFERENCES Rol(Id),
    FOREIGN KEY (Usuario) REFERENCES CuentaAdministrador(Usuario)
);

#Tabla de hotel
CREATE TABLE Hotel(
	Id INT NOT NULL AUTO_INCREMENT,
	Nombre VARCHAR(64) NOT NULL,
	Ubicacion VARCHAR (128) NOT NULL,
	Descripcion VARCHAR (64) NOT NULL,
	Foto LONGBLOB NOT NULL,
    Comodidades VARCHAR(1024),
	Activo BOOLEAN NOT NULL,
    PRIMARY KEY(Id)
);

#tabla para asociar hoteles con empleados
CREATE TABLE HotelXEmpleado(
	IdAdministrador INT NOT NULL,
	IdHotel INT NOT NULL,
    PRIMARY KEY (IdAdministrador, IdHotel),
    FOREIGN KEY (IdAdministrador) REFERENCES Administrador (Id),
    FOREIGN KEY (IdHotel) REFERENCES Hotel (Id)
);

#tabla para describir las comodidades del hotel
CREATE TABLE ComodidadesXHotel(
	Id INT NOT NULL AUTO_INCREMENT,
	IdHotel INT NOT NULL,
	Servicio VARCHAR(64) NOT NULL,
	PRIMARY KEY (Id),
    FOREIGN KEY (IdHotel) REFERENCES Hotel(Id)
);

#Tabla generica para los tipos de habitacion
CREATE TABLE TipoHabitacion(
    Id INT NOT NULL AUTO_INCREMENT,
	Nombre VARCHAR(64) NOT NULL,
	CapacidadMaxima INT NOT NULL,
	Descripcion VARCHAR(256) NOT NULL,
    PRIMARY KEY (Id)
);

#tablas de habitaciones para los hoteles
CREATE TABLE Habitacion(
	Id INT NOT NULL AUTO_INCREMENT,
	IdHotel INT NOT NULL,
	IdTipoHabitacion INT NOT NULL,
	Cantidad INT NOT NULL,
	Dimension VARCHAR(64) NOT NULL,
	Foto LONGBLOB NOT NULL,
	NumeroCamas INT NOT NULL,
	PrecioXNoche DECIMAL(15,3) NOT NULL, #un monto grande uno nunca sabe XD
    Facilidades VARCHAR(1024), 
	Activo BOOLEAN NOT NULL,
	PRIMARY KEY (Id),
    FOREIGN KEY (IdHotel) REFERENCES Hotel(Id),
    FOREIGN KEY (IdTipoHabitacion) REFERENCES TipoHabitacion(Id)
);

#Tabla para las facilidades de cada habitacion
CREATE TABLE FacilidadesXHabitacion(
	Id INT NOT NULL AUTO_INCREMENT,
	IdHabitacion INT NOT NULL,
	Facilidad VARCHAR(64) NOT NULL,
	PRIMARY KEY(Id), 
    FOREIGN KEY(IdHabitacion) REFERENCES Habitacion(Id)
);

#tabla para registar clientes
CREATE TABLE CuentaCliente(
	Usuario VARCHAR(64) NOT NULL,
	Password BLOB NOT NULL,
	PRIMARY KEY(Usuario)
);

#Tabla para los clientes
CREATE TABLE Cliente(
    Id INT NOT NULL AUTO_INCREMENT,
	Usuario VARCHAR(64) NOT NULL,
	Nombre VARCHAR(64) NOT NULL,
	Apellidos VARCHAR(64) NOT NULL,
	Correo VARCHAR(64) NOT NULL,
	Nacionalidad VARCHAR(64) NOT NULL,
	Activo BOOLEAN NOT NULL,
	PRIMARY KEY(Id),
    FOREIGN KEY (Usuario) REFERENCES CuentaCliente(Usuario)
);

#Tabla para registrar la tarjeta
CREATE TABLE Tarjeta(
	Id INT NOT NULL AUTO_INCREMENT,
	IdCliente INT NOT NULL,
	NumeroTarjeta INT NOT NULL,
	NombreTitular VARCHAR(64) NOT NULL,
	FechaVencimiento DATE NOT NULL,
	CodigoSeguridad INT NOT NULL,
	PRIMARY KEY (Id),
    FOREIGN KEY (IdCliente) REFERENCES Cliente(Id)
);

#Tabla para identificar el estado de pago
CREATE TABLE EstadoPago(
	Id INT NOT NULL AUTO_INCREMENT,
	Estado VARCHAR(64) NOT NULL,
	PRIMARY KEY(Id)
);

#tabla para las reservaciones
CREATE TABLE Reservacion(
	Id INT NOT NULL AUTO_INCREMENT,
	IdCliente INT NOT NULL,
	IdEstadoPago INT NOT NULL,
	IdHotel INT NOT NULL,
    IdHabitacion INT NOT NULL,
    FechaEntrada DATE NOT NULL,
	FechaSalida DATE NOT NULL,
	CantidadAdultos INT NOT NULL,
    CantidadHabitaciones INT NOT NULL,
    Monto DECIMAL (15, 3),
	Activo BOOLEAN NOT NULL,
	PRIMARY KEY(Id),
    FOREIGN KEY (IdCliente) REFERENCES Cliente(Id),
	FOREIGN KEY (IdHotel) REFERENCES Hotel(Id),
	FOREIGN KEY (IdEstadoPago) REFERENCES EstadoPago(Id),
    FOREIGN KEY (IdHabitacion) REFERENCES Habitacion(Id)
);

#Tabla para guardar las edades de los niños de cada reservacion
CREATE TABLE EdadNino(
	Id INT NOT NULL AUTO_INCREMENT,
    IdReservacion INT NOT NULL,
	Edad INT NOT NULL,
    PRIMARY KEY(Id),
	FOREIGN KEY (IdReservacion) REFERENCES Reservacion(Id)
);

#Tabla intermedia que asocia las habitaciones de una reservacion
CREATE TABLE HabitacionesXReservacion(
	IdReservacion INT NOT NULL,
	IdHabitacion INT NOT NULL,
	Cantidad INT NOT NULL,
	Reservada BOOLEAN NOT NULL,
    PRIMARY KEY(IdReservacion, IdHabitacion),
    FOREIGN KEY (IdReservacion) REFERENCES Reservacion(Id),
    FOREIGN KEY (IdHabitacion) REFERENCES Habitacion(Id)
);

#Tabla para la factura
CREATE TABLE Factura(
	Id INT NOT NULL AUTO_INCREMENT,
    IdReservacion INT NOT NULL,
    Fecha DATE NOT NULL,
    MontoTotal DECIMAL(15,3) NOT NULL,
	Activo BOOLEAN NOT NULL,
    PRIMARY KEY(Id),
    FOREIGN KEY (IdReservacion) REFERENCES Reservacion(Id)
);
