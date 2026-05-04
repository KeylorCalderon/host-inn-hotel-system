const express = require('express');
const { body } = require('express-validator');
const router = express.Router();
const db = require('../database');

//Metodo get para la pantalla principal
router.get("/", (req, res) => {

    //Sentencia sql a procesar (Llamar a los hoteles activos)
    let sql = "CALL ConsultarHoteles()";

    //Realiza la consulta
    db.query(sql, (error, results, fields) => {

        //Valida el error
        if (error) {
            return console.error(error.message);
        }
        //console.log(results[0]);

        //Setea la direccion de las imagenes para que se puedan mostrar
        results[0].forEach(element => {
            element.Foto = Buffer.from(element.Foto).toString('base64');
        });

        //Renderiza la pantalla inicial
        res.render('pantallaInicial.hbs', { hoteles: results[0] })
    });

});


//Segunda pantalla cuando se selecciona el hotel
router.get("/hotel/:id", (req, res) => {

    var sql = "CALL ConsultaHotelIndividual(?); CALL ConsultaHabitacionesXhotel(?);"

    db.query(sql, [req.params.id, req.params.id], (error, results) => {

        //Valida el error
        if (error) {
            return console.error(error.message);
        }
        results[0][0].Foto = Buffer.from(results[0][0].Foto).toString('base64');
        //console.log(results[2][0].TipoHabitacion)// consulta del hotel, results[2] consulta las habitaciones
        //results[0][0].Comodidades =  results[0][0].Comodidades.replace(/\n/g, " <br /> ");
        res.render("Cliente/generalHotel.hbs", { idHotel: req.params.id, hotel: results[0][0], habitaciones: results[2] });

    });
});


module.exports = router;