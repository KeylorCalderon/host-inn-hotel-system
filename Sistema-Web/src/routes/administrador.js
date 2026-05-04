const express = require('express');
const router = express.Router();
const db = require('../database');
const fs = require("fs");
const { resourceUsage } = require('process');


//---------------------------------------- Routes para alto gerente --------------------------------------

//Redirige a la pantalla inicial del alto gerente
router.get("/altoGerente/:id", (req, res) => {

    //console.log("Alto gerente: ",req.params.id);

    var sql = "CALL ConsultarAdministrador(?); CALL ConsultarHoteles();"

    db.query(sql, [req.params.id], (error, results) => {

        //Valida el error
        if (error) {
            return console.error(error.message);
        }

        //Setea la direccion de las imagenes para que se puedan mostrar
        results[2].forEach(element => {
            element.Foto = Buffer.from(element.Foto).toString('base64');
        });
        console.log(results[0][0].Id);
        res.render('administrador/altoGerente.hbs', { admin: results[0][0], hoteles: results[2], idAdmin: req.params.id });
    });


});


//Elimina el hotel, recibe como parametro el id del hotel
router.get("/altoGerente/eliminarHotel/:idAdmin/:idHotel", (req, res) => {


    //variable sql para consultar la base
    var sql = "CALL EliminarHotel(?);"

    //Consulta la base de datos y elimina el hotel
    db.query(sql, [req.params.idHotel], (error, results) => {

        if (error) {
            return console.error(error.message);
        }

        req.flash('error', 'El hotel se ha eliminado');
        res.redirect('/administrador/altoGerente/' + req.params.idAdmin);

    });

});



//muestra la pantalla para insertar el hotel
router.post('/altoGerente/ingresarHotel', (req, res) => {

    //console.log(req.body.idAdmin);

    res.render('administrador/ingresarHotel.hbs', { idAdmin: req.body.idAdmin });

});

//ingresa el hotel
router.post('/altoGerente/insertarHotelBase/:idAdmin', (req, res) => {

    //console.log(req.params.idAdmin);

    var sql = "CALL RegistrarHotel(?, ?, ?, ?, ?, @out); SELECT @out as id;";

    fs.readFile("./src/public/images/" + req.body.imagen, (error, data) => {
        if (error) {
            throw error;
        }

        //Consulta la base de datos
        db.query(sql, [req.body.nombre, req.body.ubicacion, req.body.descripcion, data, req.body.comodidades], (error, results) => {

            //Válida el error
            if (error) {
                return console.error(error.message);
            }

            //console.log(results[1][0].id);

            //Envia notificacion y redirecciona a la insercion de habitaciones
            req.flash('error', 'El hotel se ha insertado, ingrese las habitaciones');
            res.redirect('/administrador/altoGerente/ingresarHabitaciones/' + req.params.idAdmin + '/' + results[1][0].id);
            //console.log("Listo");
        });
    });
});


//muestra la pantalla para insertar habitaciones
router.get('/altoGerente/ingresarHabitaciones/:idAdmin/:idHotel', (req, res) => {

    var sql = "CALL ConsultarTiposHabitacion();"

    db.query(sql, (error, results) => {

        //Válida el error
        if (error) {
            return console.error(error.message);
        }

        //Renderiza el form para insertar habitaciones
        res.render('administrador/ingresarHabitacion.hbs', { idAdmin: req.params.idAdmin, idHotel: req.params.idHotel, tipos: results[0] });

    });

});


//Inserta la habitacion en la base de datos
router.post('/altoGerente/insertarHabitacionBD/:idAdmin/:idHotel', (req, res) => {

    //Llama al proc que inserta la habitacion
    var sql = "CALL IngresarHabitacion(?,?,?,?,?,?,?,?,@outs); SELECT @outs AS outs;"

    fs.readFile("./src/public/images/" + req.body.imagen, (error, data) => {

        //Valida el error al leer la imagen
        if (error) {
            throw error;
        }
        console.log(req.body);
        //Consulta la base de datos
        db.query(sql, [req.params.idHotel, req.body.tipoHabitacion, req.body.cantidad, req.body.dimension,
            data, req.body.cantCamas, req.body.precio, req.body.facilidades], (error, results) => {

                //Válida el error
                if (error) {
                    return console.error(error.message);
                }

                //Envia notificacion y redirecciona a la insercion de habitaciones
                req.flash('error', 'Se ha ingresado la habitación');
                res.redirect('/administrador/altoGerente/ingresarHabitaciones/' + req.params.idAdmin + '/' + req.params.idHotel);

            });
    });
});


//Finaliza la inserción del hotel y redirige al usuario a su modulo inicial
router.post('/altoGerente/finalizarHotel', (req, res) => {

    req.flash('error', 'Habitaciones ingresadas');
    res.redirect('/administrador/altoGerente/' + req.body.idAdmin);

});


//Modifica el hotel, recibe como parametro el id del hotel y el admin
router.get("/altoGerente/modificarHotel/:idAdmin/:idHotel", (req, res) => {

    var sql = "CALL ConsultaHotelIndividual(?);"

    db.query(sql, [req.params.idHotel], (error, results) => {

        //Valida el error
        if (error) {
            return console.error(error.message);
        }

        console.log(results[0][0]);
        //results[0][0].Foto = Buffer.from(results[0][0].Foto).toString('base64');

        res.render("administrador/modificarHotel.hbs", { hotel: results[0][0], idAdmin: req.params.idAdmin });

    });
});

//Llama a la base de datos paras modificar el hotel
router.post("/altoGerente/modificarHotelBD/:idAdmin/:idHotel", (req, res) => {

    //variable sql para consultar la base
    var sql = "CALL ModificarHotel(?, ?, ?, ?, ?, @outs); SELECT @outs AS outs;"

    //Consulta la base de datos y elimina el hotel
    db.query(sql, [req.params.idHotel, req.body.nombre, req.body.ubicacion, req.body.descripcion, req.body.comodidades], (error, results) => {

        if (error) {
            return console.error(error.message);
        }
        req.flash('error', 'El hotel se ha modificado');
        res.redirect('/administrador/altoGerente/' + req.params.idAdmin);
    });
});


//Redirige a la pantalla de listado de todos los empleados
router.get("/altoGerente/listarEmpleados/:id", (req, res) => {

    //SQL
    var sql = "CALL ConsultarAdministradores();";

    //Consulta la base de datos
    db.query(sql, (error, results) => {

        //Válida el error
        if (error) {
            return console.error(error.message);
        }

        console.log(results[0]);

        res.render('administrador/listarEmpleados.hbs', { empleados: results[0], idAdmin: req.params.id });

    });
});


//Redirecciona a la pantalla para ingresar gerentes
router.get('/altoGerente/ingresarGerente/:idAdmin', (req, res) => {

    var sql = "CALL ConsultarHoteles();"

    db.query(sql, (error, results) => {

        //Válida el error
        if (error) {
            return console.error(error.message);
        }
        console.log(results[0]);
        res.render('administrador/ingresarGerente', { idAdmin: req.params.idAdmin, hoteles: results[0] })
    });
})

//ingresa el gerente en la base de datos
router.post('/altoGerente/insertarGerenteBD/:idAdmin', (req, res) => {

    //variables sql para llamar al proc
    var sql = "CALL RegistroAdministrador(2, ?, ?, ?, ?, ?, ?, ?, @resultado); SELECT @resultado AS result;";

    //Realiza la consulta de insercion en la base de datos
    db.query(sql, [req.body.name, req.body.lastName, req.body.idNumber, req.body.description,
    req.body.user, req.body.password, req.body.hotel],
        (error, results) => {

            //Valida el error
            if (error) {
                return console.error(error.message);
            }

            //Valida el resultado de la insercion y despliega mensaje
            if (results[1][0].result == 0) {
                req.flash('error', 'Gerente Ingresado Correctamente');
                res.redirect('/administrador/altoGerente/listarEmpleados/' + req.params.idAdmin);
            } else if (results[1][0].result == 4000) {
                req.flash('error', 'Usuario en Uso');
                res.redirect('/administrador/altoGerente/ingresarGerente/' + req.params.idAdmin);
            } else {
                req.flash('error', 'Ha sucedido un error al insertar el empleado');
                res.redirect('/administrador/altoGerente/ingresarGerente/' + req.params.idAdmin);
            }
        })
})


//Elimina el hotel, recibe como parametro el id del alto encargado y del gerente
router.get("/altoGerente/eliminarGerente/:idAltoGerente/:idGerente", (req, res) => {


    //variable sql para consultar la base
    var sql = "CALL EliminarAdministrador(?);"

    //Consulta la base de datos y elimina el hotel
    db.query(sql, [req.params.idGerente], (error, results) => {

        //Válida el error
        if (error) {
            return console.error(error.message);
        }

        //Envía mensaje y redirige a la pantalla de listar
        req.flash('error', 'El gerente se ha eliminado');
        res.redirect('/administrador/altoGerente/listarEmpleados/' + req.params.idAltoGerente);

    });

});


//Modifica el gerente desde alto gerente, recibe como parametro el id del alto encargado y del gerente
router.get("/altoGerente/editarGerente/:idAltoGerente/:idGerente", (req, res) => {

    var sql = "CALL ConsultarAdministrador(?);"

    db.query(sql, [req.params.idGerente], (error, results) => {

        //Válida el error
        if (error) {
            return console.error(error.message);
        }

        //console.log(results[0][0]);

        res.render('administrador/editarGerente.hbs', { idAdmin: req.params.idAltoGerente, gerente: results[0][0] });

    });

});


//Modifica el gerente en la base de datos desde alto gerente, recibe como parametro el id del alto encargado y del gerente
router.post('/altoGerente/editarGerenteBD/:idAltoGerente/:idGerente', (req, res) => {

    //variable sql para llamar el proc
    var sql = "CALL ActualizarAdministrador(?,?,?,?,?, @outs); SELECT @outs AS outs;";

    //Actualiza en la base de datos
    db.query(sql, [req.params.idGerente, req.body.name, req.body.lastName, req.body.idNumber, req.body.description], (error, result) => {

        //Válida el error
        if (error) {
            return console.error(error.message);
        }

        //Envía mensaje y redirecciona de vuelta
        req.flash('error', 'Se ha modificado el gerente');
        res.redirect('/administrador/altoGerente/listarEmpleados/' + req.params.idAltoGerente);

    });
});



//---------------------------------------- Routes para gerente --------------------------------------

//Redirige a la pantalla inicial del gerente
router.get("/gerente/:id", (req, res) => {

    var sql = "CALL ConsultarAdministrador(?); CALL ConsultarRecepcionistas(?);"

    db.query(sql, [req.params.id, req.params.id], (error, results) => {

        //Válida el error
        if (error) {
            return console.error(error.message);
        }

        //console.log(results[3]);
        res.render('administrador/gerente.hbs', { admin: results[0][0], recepcionistas: results[3] });

    });
});


//Redirecciona a la pantalla para ingresar recepcionistas
router.get('/gerente/ingresarRecepcionista/:idAdmin', (req, res) => {

    //var sql para llamar al procedimiento
    var sql = "CALL ConsultarHotelXAdmin(?);"

    //Realiza el query a la base de datos
    db.query(sql, [req.params.idAdmin], (error, results) => {

        //Válida el error
        if (error) {
            return console.error(error.message);
        }

        //console.log(results[0][0].IdHotel);
        res.render('administrador/ingresarRecepcionista.hbs', { idAdmin: req.params.idAdmin, idHotel: results[0][0].IdHotel })
    });
})


//Inserta el recepcionista como tal en la base de datos
router.post('/altoGerente/insertarRecepcionistaBD/:idAdmin/:idHotel', (req, res) => {

    //variables sql para llamar al proc
    var sql = "CALL RegistroAdministrador(3, ?, ?, ?, ?, ?, ?, ?, @resultado); SELECT @resultado AS result;";

    //Realiza la consulta de insercion en la base de datos
    db.query(sql, [req.body.name, req.body.lastName, req.body.idNumber, req.body.description,
    req.body.user, req.body.password, req.params.idHotel],
        (error, results) => {

            //Valida el error
            if (error) {
                return console.error(error.message);
            }

            //Valida el resultado de la insercion y despliega mensaje
            if (results[1][0].result == 0) {
                req.flash('error', 'Recepcionista Ingresado Correctamente');
                res.redirect('/administrador/gerente/' + req.params.idAdmin);
            } else if (results[1][0].result == 4000) {
                req.flash('error', 'Usuario en Uso');
                res.redirect('/administrador/gerente/ingresarRecepcionista/' + req.params.idAdmin);
            } else {
                req.flash('error', 'Ha sucedido un error al insertar el empleado');
                res.redirect('/administrador/gerente/ingresarRecepcionista/' + req.params.idAdmin);
            }
        })
});


//Metodo que elimina un recepcionista
router.get('/gerente/eliminarRecepcionista/:idGerente/:idRecepcionista', (req, res) => {

    //variable sql para consultar la base
    var sql = "CALL EliminarAdministrador(?);"

    //Consulta la base de datos y elimina el recepcionista
    db.query(sql, [req.params.idRecepcionista], (error, results) => {

        //Válida el error
        if (error) {
            return console.error(error.message);
        }

        //Envía mensaje y redirige a la pantalla de listar
        req.flash('error', 'El recepcionista se ha eliminado');
        res.redirect('/administrador/gerente/' + req.params.idGerente);

    });
});


//Modifica el recepcionista desde gerente, recibe como parametro el id del gerente y del recepcionista
router.get("/gerente/editarRecepcionista/:idGerente/:idRecepcionista", (req, res) => {

    var sql = "CALL ConsultarAdministrador(?);"

    db.query(sql, [req.params.idRecepcionista], (error, results) => {

        //Válida el error
        if (error) {
            return console.error(error.message);
        }
        //console.log(results[0][0]);
        res.render('administrador/editarRecepcionista.hbs', { idAdmin: req.params.idGerente, recepcionista: results[0][0] });

    });

});


//Modifica el recepcionista en la base de datos desde gerente, recibe como parametro el id del gerente y del recepcionista
router.post('/gerente/editarRecepcionistaBD/:idGerente/:idRecepcionista', (req, res) => {

    //variable sql para llamar el proc
    var sql = "CALL ActualizarAdministrador(?,?,?,?,?, @outs); SELECT @outs AS outs;";

    //Actualiza en la base de datos
    db.query(sql, [req.params.idRecepcionista, req.body.name, req.body.lastName, req.body.idNumber, req.body.description], (error, result) => {

        //Válida el error
        if (error) {
            return console.error(error.message);
        }

        //Envía mensaje y redirecciona de vuelta
        req.flash('error', 'Se ha modificado el recepcionista');
        res.redirect('/administrador/gerente/' + req.params.idGerente);

    });
});


router.get('/gerente/verReservaciones/:idGerente', (req, res) => {

    var sql = "CALL ConsultarHotelXAdmin(?);";

    db.query(sql, [req.params.idGerente], (error, results) => {

        //Válida el error
        if (error) {
            return console.error(error.message);
        }

        //console.log(results[0][0].IdHotel);
        listar(res, results[0][0].IdHotel, req.params.idGerente);
    });
});


const listar = (res, idHotel, idGerente) => {

    var sql = "CALL ConsultarReservaciones(?);";
    db.query(sql, [idHotel], (error, results) => {

        //Válida el error
        if (error) {
            return console.error(error.message);
        }

        console.log(results[1]);

        res.render('administrador/listarReservaciones.hbs', {
            idAdmin: idGerente, reservasPasadas: results[0],
            reservasFuturas: results[1]
        });

    });
};

//---------------------------------------- Routes para recepcionista --------------------------------------

//Redirige a la pantalla inicial del recepcionista
router.get("/recepcionista/:id", (req, res) => {

    //Consulta el id del hotel del recepcionista
    var sql = "CALL ConsultarHotelXAdmin(?);";

    //Consulta la base de datos
    db.query(sql, [req.params.id], (error, results) => {

        //Válida el error
        if (error) {
            return console.error(error.message);
        }

        //console.log(results[0][0].IdHotel);
        recepcion(res, results[0][0].IdHotel, req.params.id);
    });

});


//lista la recepcion 
const recepcion = (res, idHotel, idRecepcionista) => {

    //sentencia sql para consultar las reservaciones futuras
    var sql = "CALL ConsultarReservacionesFuturas(?);";

    //Consulta la base de datos
    db.query(sql, [idHotel], (error, results) => {

        //Válida el error
        if (error) {
            return console.error(error.message);
        }

        //console.log(results[0][0].IdHotel);
        res.render('administrador/recepcionista.hbs', { idAdmin: idRecepcionista, idHotel: idHotel, reservasFuturas: results[0] });
    });
};


//Muestra la pantalla para ingresar reservacion
router.get('/recepcionista/ingresarReservacion/:idAdmin/:idHotel', (req, res) => {

    var sql = "CALL ConsultarClientes(); CALL ConsultaHabitacionesXhotel(?);";

    db.query(sql, [req.params.idHotel], (error, results) => {

        //Válida el error
        if (error) {
            return console.error(error.message);
        }

        //console.log(results[0]);

        //Renderiza la pantalla
        res.render('administrador/ingresarReservacion.hbs', {
            clientes: results[0], idAdmin: req.params.idAdmin,
            idHotel: req.params.idHotel, habitaciones: results[2]
        });
    });
});


//Registra la reservacion en la base de datos
router.post('/recepcionista/ingresarReservacionBD/:idAdmin/:idHotel', (req, res) => {

    //var sql para llamar a los procs
    var sql = "CALL RegistroReservacion(?,1,?,?,?,?,?,?,@outs); SELECT @outs AS outs;";

    //Inserta en la base de datos
    db.query(sql, [req.body.cliente, req.params.idHotel, req.body.habitacion, req.body.fechaEntrada,
    req.body.fechaSalida, req.body.cantAdultos, req.body.cantidadHabitaciones], (error, results) => {

        //Válida el error
        if (error) {
            return console.error(error.message);
        }

        //Envía mensaje de exito y redirecciona la ruta
        req.flash('error', 'Reservación ingresada');
        res.redirect('/administrador/recepcionista/' + req.params.idAdmin);
        //console.log(results[1][0].outs)

    });
});


//Modificar la reservacion
router.get('/recepcionista/editarReservacion/:idAdmin/:idHotel/:idReserva', (req, res) => {

    //Constante sql para consultar procs
    var sql = "CALL ConsultarReservacion(?); CALL ConsultaHabitacionesXhotel(?);";

    //Consulta los datos en la base de datos
    db.query(sql, [req.params.idReserva, req.params.idHotel], (error, results) => {


        //Válida el error
        if (error) {
            return console.error(error.message);
        }
        
        //Renderiza la view
        res.render('administrador/editarReservacion.hbs', {idAdmin: req.params.idAdmin, reserva: results[0][0], habitaciones: results[2]});

    });
});

//Actualiza la reservacion en la base de datos
router.post('/recepcionista/editarReservacionBD/:idAdmin/:idReservacion', (req, res)=>{

    var sql = "CALL ActualizarReservacion(?,?,?,?,?, @outs); SELECT @outs;"
    
    db.query(sql, [req.params.idReservacion, req.body.habitacion, req.body.fechaEntrada, 
            req.body.fechaSalida, req.body.cantAdultos], (error, results)=>{

        
        //Válida el error
        if (error) {
            return console.error(error.message);
        }
        
        //Envia el mensaje de exito y redirecciona a la pantalla principal
        req.flash('error', 'Reservación modificada');
        res.redirect('/administrador/recepcionista/' + req.params.idAdmin);

    });
});

module.exports = router;