//require mysql para poder hacer la conexion
const mysql = require('mysql');
const {promisify} = require('util');    //Comando de nodejs para usar await y demás con querys de la bd

const {database} = require('./keys');   //Captura los datos de la base

const pool = mysql.createPool(database);    //Crea un pool que dejará un hilo activo con la conexion a la base de datos

//Realiza la conexion
pool.getConnection((err, connection)=>{

    //Valida algunos errores
    if (err){
        if(err.code === 'PROTOCOL_CONNECTION_LOST'){
            console.log('Se perdió la conexión con la BD')
        } 
        if(err.code === 'ER_CON_COUNT_ERROR'){
            console.log('Muchas conexiones, base de datos llena')
        }
        if(err.code ==='ECONNREFUSED'){
            console.log('No se acepto la conexion')
        }
        console.log(err);
    }

    //Si no hay error se conecta acá
    if (connection) {connection.release;
    console.log('Base conectada');
    }
    return;
});

//Le activa los times a los callbacks de la base de datos
pool.query = promisify(pool.query);

//Exporta la conexion
module.exports = pool;