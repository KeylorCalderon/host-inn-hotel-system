const express = require('express');
const { route } = require('.');
const router = express.Router();
const db = require('../database');
const {countries} = require('../public/countries.json'); //Paises para las nacionalidades

//----------------------------------- Login y Registros de administradores  ---------------------------------

//Redirige al login del admin
router.get("/loginAdmin", (req, res)=>{

    res.render("Login/loginAdmin.hbs"); 

});


//Valida el login del administrador
router.post("/validarAdmin", (req, res)=>{

    //Llama al procedimiento para validar inicio de sesion de administradores
    var sql = "CALL LoginAdministrador(?,?, @idAdmin, @idRol); SELECT @idAdmin AS idAdmin, @idRol AS idRol";
    db.query(sql, [req.body.user,req.body.password],(error, results)=>{

        //Valida el error
        if (error) {
            return console.error(error.message);
        }
        
        //LLama a funcion auxiliar para redireccionar el admin
        redirect(results[1][0].idAdmin, results[1][0].idRol, req, res);
    });
});


//Funcion que redirecciona
const redirect = (idAdmin, idRol, req, res) => {
   
    //La validación dio error
    if (idAdmin == -1) {
        req.flash('error', 'Usuario y/o Contraseña Incorrectos');
        res.redirect('/registro/loginAdmin');
    } else {

        //Válida el rol del empleado y lo redirige según el que sea
        switch (idRol) {

            case 1:
                res.redirect('/administrador/altoGerente/' + idAdmin);
                break;
            case 2:
                res.redirect('/administrador/gerente/' + idAdmin);
                break;
            case 3:
                res.redirect('/administrador/recepcionista/' + idAdmin);
                break;
            case 4:
                res.redirect('/registro/registroAdmin/');
            default:
                break;
        }
    }
};

//Método que renderiza el archivo con el login del adiminstrador para el empleado root
router.get('/registroAdmin/', (req, res)=>{

    //Sentencia sql a procesar (Llamar a los hoteles activos)
    let sql = "CALL ConsultarHoteles(); CALL ConsultarRoles();";

    //Realiza la consulta
    db.query(sql, (error, results, fields) => {

        //Valida el error
        if (error) {
            return console.error(error.message);
        }
        //Renderiza la pantalla de registro de admin
        res.render('Login/registroAdmin.hbs', {hoteles: results[0], roles: results[2]});
    });
});

//Inserta el admin
router.post('/ingresarAdmin/', async (req, res)=>{

    var sql = "CALL RegistroAdministrador(?, ?, ?, ?, ?, ?, ?, ?, @resultado); SELECT @resultado AS result;";
    

    db.query(sql, [req.body.rol, req.body.name, req.body.lastName, req.body.idNumber, req.body.description,
                         req.body.user, req.body.password, req.body.hotel],
        (error, results)=>{

        //Valida el error
        if (error) {
            return console.error(error.message);
        }
        
        //Valida el resultado de la insercion y despliega mensaje
        if (results[1][0].result == 0){
            req.flash('error', 'Empleado Ingresado Correctamente');
        } else if (results[1][0].result == 4000){
            req.flash('error', 'Usuario en Uso');
        } else{
            req.flash('error', 'Ha sucedido un error al insertar el empleado');
        }

        //Redirecciona a la pantalla inicial del usuario root
        res.redirect('/registro/registroAdmin');
    })
});


//----------------------------------- Login y Registros de Clientes  ---------------------------------

//Redirige al login del cliente
router.get('/loginCliente/:idHotel', (req, res)=>{

    res.render("Login/loginCliente.hbs", {idHotel: req.params.idHotel}); 

});


//Valida el login del cliente
router.post('/validarCliente/:idHotel', (req, res)=>{

    //Llama al procedimiento para validar inicio de sesion de administradores
    var sql = "CALL LoginCliente(?,?, @idCliente); SELECT @idCliente AS idCliente;";
    db.query(sql, [req.body.user,req.body.password],(error, results)=>{

        //Valida el error
        if (error) {
            return console.error(error.message);
        }
        
        //Válida el resultado de la consulta
        //Si da error envía mensaje y redirecciona al login cliente
        if (results[1][0].idCliente == -1){
            req.flash('error', 'Usuario y/o Contraseña Incorrectos');
            res.redirect('/registro/loginCliente/'+req.params.idHotel);
        } 
        
        //Sino, envía mensaje de satisfactorio y redirecciona a la pestaña de busqueda y reservacion
        //Le pasa el id del hotel y el id del cliente
        else{
            req.flash('error', 'Sesión Iniciada');
            res.redirect('/cliente/busqueda&Reservacion/'+results[1][0].idCliente+'/'+req.params.idHotel);
        }
    });
});


//Redirige al registro del cliente
router.get('/registroCliente/:idHotel', (req, res)=>{

    //Renderiza la vista para registrar clientes
    res.render('Login/registroCliente.hbs', {idHotel: req.params.idHotel, countries: countries});
    
});


//Intenta registrar el cliente
router.post('/ingresarCliente/:idHotel', (req, res)=>{


    var sql = "CALL RegistroCliente(?, ?, ?, ?, ?, ?, @resultado); SELECT @resultado AS result;";

    db.query(sql, [req.body.name, req.body.lastName, req.body.correo, req.body.nacionalidad, 
                   req.body.user, req.body.password], (error, results)=>{

        //Valida el error
        if (error) {
            return console.error(error.message);
        }
        else{

            //Valida el resultado de la inserción
            if(results[1][0].result == -2){
                req.flash('error', 'Ha ocurrido un error, vuelva a intentar');
                res.redirect('/registro/registroCliente/'+req.params.idHotel);
            } else if (results[1][0].result == -1){
                req.flash('error', 'Usuario ya está en uso');
                res.redirect('/registro/registroCliente/'+req.params.idHotel);
            } else {
                req.flash('error', 'Ingrese sus credenciales bancarias');
                res.redirect('/registro/registroTarjeta/'+req.params.idHotel+'/'+results[1][0].result);
            }
        }
    });
});


//Redirige al registro de tarjetas
router.get('/registroTarjeta/:idHotel/:idCliente', (req, res)=>{

    //Renderiza la vista para registrar clientes
    res.render('Login/registroTarjeta.hbs', {idHotel: req.params.idHotel, idCliente: req.params.idCliente});
    
});


//Método post que recibe los datos y válida la tarjeta para su inserción
router.post('/ingresarTarjeta/:idHotel/:idCliente', (req, res)=>{

    //Variable con la consulta
    var sql = "CALL RegistroTarjeta(?, ?, ?, ?, ?, @result); SELECT @result AS result;";

    //realiza la consulta, envía sus paramétros y revisa el resultado de la misma
    db.query(sql, [req.params.idCliente, req.body.numero, req.body.titular, req.body.fechaVence, req.body.csv], (error, results)=>{

        //Valida el error
        if (error) {
            return console.error(error.message);
        }
        else{

            //Si todo salio bien renderiza al login y manda confirmación
            if (results[1][0].result == 0){
                req.flash('error', 'Cliente Ingresado Exitosamente');
                res.redirect('/registro/loginCliente/'+req.params.idHotel);
            }else{
                req.flash('error', 'Algo sucedió mal, vuelve a intentar');
                res.redirect('/registro/registroTarjeta/'+req.params.idHotel+'/'+req.params.idCliente);
            }
        }
    });
});

module.exports = router;