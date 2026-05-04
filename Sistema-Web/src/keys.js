//Modulo con los detalles para la conexion a la base de datos
module.exports = {
    database: {
        host: 'localhost',
        user: 'root',
        password: '',
        database: 'HostInn',
        multipleStatements: true
    }
}

/*  Editar el usuario en mysql
ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY 'Hola123*';
flush privileges;
*/