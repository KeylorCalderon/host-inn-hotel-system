const express = require('express');
const router = express.Router();
const db = require('../database');

//Renderiza la pantalla de búsqueda y reservación, pero ya con el cliente logueado, le pasa por parametros el id 
//del cliente y el id del hotel
router.get('/busqueda&Reservacion/:idCliente/:idHotel', (req, res) => {

    res.render('Cliente/busqueda&Reservacion.hbs', { idCliente: req.params.idCliente, idHotel: req.params.idHotel });
});


//Info de servicios
router.get('/infoServicios/:idCliente/:idHotel', (req, res) => {

    var sql = "CALL ConsultaHotelIndividual(?); CALL ConsultaHabitacionesXhotel(?);"

    db.query(sql, [req.params.idHotel, req.params.idHotel], (error, results) => {

        //Valida el error
        if (error) {
            return console.error(error.message);
        }

        results[0][0].Foto = Buffer.from(results[0][0].Foto).toString('base64');
        //console.log(results[2][0].TipoHabitacion)// consulta del hotel, results[2] consulta las habitaciones
        //results[0][0].Comodidades =  results[0][0].Comodidades.replace(/\n/g, " <br /> ");
        res.render("Cliente/verHotel.hbs", { idCliente: req.params.idCliente, idHotel: req.params.idHotel, hotel: results[0][0], habitaciones: results[2] });

    });
});


module.exports = router;