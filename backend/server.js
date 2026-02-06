// backend/server.js

const express = require('express');
const cors = require('cors');
const apiRoutes = require('./routes/api'); // Importamos nuestras rutas

// Crear una instancia de la aplicación Express
const app = express();
const PORT = process.env.PORT || 3000; // El servidor correrá en el puerto 3000

// --- MIDDLEWARE ---
// Habilitamos CORS para permitir que el frontend (en otro puerto) se comunique con este backend
app.use(cors()); 

// Habilitamos el parsing de JSON en el cuerpo de las solicitudes (para recibir datos de formularios)
app.use(express.json());
app.use(express.urlencoded({ extended: true }));


// --- RUTAS ---
// Usamos nuestro enrutador para todas las solicitudes que comiencen con /api
app.use('/api', apiRoutes);


// --- INICIAR SERVIDOR ---
app.listen(PORT, () => {
    console.log(`🚀 Servidor corriendo en http://localhost:${PORT}`);
});