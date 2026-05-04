const express = require ('express');    //Constante que almacena el modulo del server de expresee
const morgan = require('morgan')    //Morgan para ver las consultas en consola
const exphbs = require('express-handlebars');   //para usar los handlebars en vez de html puro
const path = require('path');       //Consigue el path del proyecto
const flash = require('connect-flash');
const session = require('express-session');
const MySQLStore = require('express-mysql-session');
const {database} = require('./keys');
const Handlebars = require("handlebars");


Handlebars.registerHelper('if_equal', function(a, b, opts) {
    if (a == b) {
        return opts.fn(this)
    } else {
        return opts.inverse(this)
    }
})

//inicializa express
const app = express();

//Settings
app.set('port', process.env.PORT || 3000);  //Ajusta el puerto donde se inicia el server
app.set('views', path.join(__dirname, 'views'));    //Le setea a la aplicacion las views

//Configura los handlebars
app.engine('.hbs', exphbs({
    defaultLayout: 'main',
    layoutsDir: path.join(app.get('views'), 'layouts'),
    partialsDir: path.join(app.get('views'), 'partials'),
    extname: '.hbs',
    helpers: require('./lib/handlebars')
}));
app.set('view engine', '.hbs'); //Le setea el motor al server

//Peticiones al servidor
app.use(session({
    secret: 'secret',
    resave: false,
    saveUninitialized: false,
    store: MySQLStore(database)
}));

app.use(flash());
app.use(morgan('dev'));
app.use(express.urlencoded({extended: false}));  //Esto es para que en los post se pasen los parametros como strings
app.use(express.json());        //Configura el poder pasar objetos json entre archivos del proyecto

//Variables globales
app.use((req, res, next)=>{
    
    app.locals.error = req.flash('error');  //Mensaje para alertas
    next();
});

//Configura los archivos de rutas
app.use(require("./routes/index.js"));
app.use('/registro', require("./routes/inicioSesion.js"));  
app.use('/administrador', require("./routes/administrador.js"));
app.use('/cliente', require("./routes/cliente.js"));




//archivos públicos
app.use(express.static(path.join(__dirname, 'public')));

//iniciar el server
app.listen(app.get('port'), () =>{
    console.log("Servidor en puerto: ", app.get('port'));
})