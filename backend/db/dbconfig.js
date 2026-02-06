// backend/db/dbconfig.js

// Importamos el módulo 'mssql' para interactuar con SQL Server
const sql = require('mssql');

// Objeto de configuración para la conexión a la base de datos.
// Rellena estos campos con las credenciales de tu servidor MS SQL.
const dbConfig = {
    user: 'Holasql',          // Usuario de la base de datos
    password: 'Ruben1139',   // Contraseña del usuario
    server: 'localhost',         // O la IP/nombre del servidor donde corre SQL Server
    database: 'MUE2',// Nombre de la base de datos
    options: {
        encrypt: false, // Usar 'true' si te conectas a Azure SQL Database
        trustServerCertificate: true // Cambiar a 'false' en producción con un certificado válido
    }
};

// Función asíncrona para conectar a la base de datos y exportar el pool de conexiones.
// Esto permite reutilizar la conexión de manera eficiente.
const connectDB = async () => {
    try {
        let pool = await sql.connect(dbConfig);
        console.log("✅ Conexión a la base de datos MS SQL establecida correctamente.");
        return pool;
    } catch (err) {
        console.error("❌ Error al conectar a la base de datos:", err);
        process.exit(1); // Termina el proceso si no se puede conectar
    }
};

module.exports = {
    sql,
    connectDB
};