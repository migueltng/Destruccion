// backend/routes/api.js

const express = require('express');
const router = express.Router();
const { sql, connectDB } = require('../db/dbconfig');

// Creamos un pool de conexiones al iniciar las rutas
let pool;
connectDB().then(p => pool = p).catch(err => console.error(err));

/**
 * Función genérica para llamar a un Stored Procedure que devuelve datos
 * @param {string} spName - El nombre del Stored Procedure a ejecutar
 * @param {object} res - El objeto de respuesta de Express
 */
const getDomainDataSP = async (spName, res) => {
    try {
        const request = pool.request();
        // Usamos .execute() para llamar al Stored Procedure
        const result = await request.execute(spName); 
        res.json(result.recordset);
    } catch (err) {
        console.error(`Error al ejecutar SP ${spName}:`, err);
        res.status(500).json({ message: `Error en el servidor al consultar ${spName}` });
    }
};

// --- RUTAS GET PARA POBLAR LOS SELECTS (Ahora llaman a los SPs) ---

router.get('/marcas',   (req, res) => getDomainDataSP('sp_get_marcas', res));
router.get('/modelos',  (req, res) => getDomainDataSP('sp_get_modelos', res));
router.get('/niveles',  (req, res) => getDomainDataSP('sp_get_niveles', res));
router.get('/tipos',    (req, res) => getDomainDataSP('sp_get_tipos', res));
router.get('/generos',  (req, res) => getDomainDataSP('sp_get_generos', res));
router.get('/talles',   (req, res) => getDomainDataSP('sp_get_talles', res));
router.get('/usos',     (req, res) => getDomainDataSP('sp_get_usos', res));

// --- RUTAS GET PARA GESTIONAR DOMINIOS (INCLUYEN INACTIVOS) ---
router.get('/all_marcas',   (req, res) => getDomainDataSP('sp_get_all_marcas', res));
router.get('/all_modelos',  (req, res) => getDomainDataSP('sp_get_all_modelos', res));
router.get('/all_niveles',  (req, res) => getDomainDataSP('sp_get_all_nivel', res));
router.get('/all_tipos',    (req, res) => getDomainDataSP('sp_get_all_tipos', res));
router.get('/all_generos',  (req, res) => getDomainDataSP('sp_get_all_generos', res));
router.get('/all_talles',   (req, res) => getDomainDataSP('sp_get_all_talles', res));

// --- RUTAS PARA LA TABLA PRINCIPAL: DOM_MUE_NOMENCLADOR ---

// GET: Obtener todos los nomencladores (usando SP)
router.get('/nomenclador', async (req, res) => {
    // Extraemos los posibles filtros de los query params de la URL
    // ej: /api/nomenclador?marcaId=1&tipoId=3
    const { marcaId, tipoId, modeloId } = req.query;

    try {
        const request = pool.request();

        // Pasamos los parámetros al SP. Si un filtro no viene en la URL, será 'undefined'.
        // El SP debe estar preparado para manejar valores NULL o no definidos.
        // Usamos sql.Int o sql.VarChar según corresponda, y si el valor es undefined, se pasará como NULL.
        request.input('marcaId', sql.Int, marcaId);
        request.input('tipoId', sql.Int, tipoId);
        request.input('modeloId', sql.Int, modeloId);

        const result = await request.execute('sp_get_nomencladores');
        res.json(result.recordset);
    } catch (err) {
        console.error('Error al ejecutar sp_get_nomencladores con filtros:', err);
        res.status(500).json({ message: 'Error en el servidor al consultar los datos.' });
    }
});

// POST: Crear un nuevo registro en el nomenclador (usando SP)
router.post('/nomenclador', async (req, res) => {
    // Extraemos los IDs del cuerpo de la solicitud
    const { marcaId, tipoId, modeloId, talleId, generoId, nivelId } = req.body;

    // Validación simple en Node.js (aunque el SP también podría validarla)
    if (!marcaId || !tipoId || !modeloId || !talleId || !generoId || !nivelId) {
        return res.status(400).json({ message: 'Todos los campos son obligatorios.' });
    }

    try {
        const request = pool.request();
        
        // --- Definimos los parámetros de ENTRADA para el SP ---
        // El nombre debe coincidir con el parámetro del SP (ej. '@marcaId')
        request.input('marcaId', sql.Int, marcaId);
        request.input('tipoId', sql.Int, tipoId);
        request.input('modeloId', sql.Int, modeloId);
        request.input('talleId', sql.Int, talleId);
        request.input('generoId', sql.Int, generoId);
        request.input('nivelId', sql.Int, nivelId);

        // Ejecutamos el Stored Procedure de inserción
        const result = await request.execute('sp_insert_nomenclador');

        // Leemos el resultado que nos devuelve el SP (SuccessCode y Message)
        const spResult = result.recordset[0];

        if (spResult.SuccessCode > 0) {
            // Éxito (Código 1)
            res.status(201).json({ message: spResult.Message });
        } else {
            // Error controlado por el SP
            // Si es -1, es el error de duplicado (Conflict)
            const statusCode = (spResult.SuccessCode === -1) ? 409 : 500;
            res.status(statusCode).json({ message: spResult.Message });
        }
        
    } catch (err) {
        // Error general de la aplicación (ej. no se pudo conectar al SP)
        console.error('Error al ejecutar sp_insert_nomenclador:', err);
        res.status(500).json({ message: 'Error interno del servidor al crear el registro.' });
    }
});

// --- RUTAS POST Y PUT PARA GESTIONAR DOMINIOS ---

/**
 * Función genérica para manejar la inserción y actualización de dominios.
 * @param {string} spName - Nombre del Stored Procedure a ejecutar.
 * @param {object} inputs - Objeto con los parámetros para el SP.
 * @param {string} paramName - El nombre del parámetro de descripción ('descripcion' o 'descipcion').
 * @param {object} res - Objeto de respuesta de Express.
 */
const manageDomain = async (spName, inputs, paramName, res) => {
    try {
        const request = pool.request();
 
        // Manejo explícito de parámetros para evitar conflictos de tipo
        if (inputs.id) {
            // El 'id' siempre será un entero para las actualizaciones (PUT)
            request.input('id', sql.Int, inputs.id);
        }
        if (inputs.descripcion) {
            // La 'descripcion' es un VarChar para las inserciones (POST)
            // Usamos el nombre de parámetro correcto que nos pasan.
            request.input(paramName, sql.VarChar, inputs.descripcion);
        }

        const result = await request.execute(spName);
        const spResult = result.recordset[0];

        const statusCode = (spResult.SuccessCode > 0) ? 200 : 400;
        res.status(statusCode).json({ message: spResult.Message });

    } catch (err) {
        console.error(`Error al ejecutar SP ${spName}:`, err);
        res.status(500).json({ message: 'Error interno del servidor.' });
    }
};

// Rutas POST para crear nuevas entradas de dominio
router.post('/marcas',  (req, res) => manageDomain('sp_insert_marca', { descripcion: req.body.descripcion }, 'descripcion', res));
router.post('/modelos', (req, res) => manageDomain('sp_insert_modelo', { descripcion: req.body.descripcion }, 'descripcion', res));
router.post('/tipos',   (req, res) => manageDomain('sp_insert_tipo', { descripcion: req.body.descripcion }, 'descripcion', res));
router.post('/generos', (req, res) => manageDomain('sp_insert_genero', { descripcion: req.body.descripcion }, 'descripcion', res));
router.post('/talles',  (req, res) => manageDomain('sp_insert_talle', { descripcion: req.body.descripcion }, 'descripcion', res));
router.post('/niveles', (req, res) => manageDomain('sp_insert_nivel', { descripcion: req.body.descripcion }, 'descripcion', res)); // <-- Caso especial
router.post('/usos',    (req, res) => manageDomain('sp_insert_uso', { descripcion: req.body.descripcion }, 'descripcion', res));

// Rutas PUT para cambiar el estado (activo/baja)
router.put('/marcas/:id',  (req, res) => manageDomain('sp_update_status_marca', { id: req.params.id }, null, res));
router.put('/modelos/:id', (req, res) => manageDomain('sp_update_status_modelo', { id: req.params.id }, null, res));
router.put('/tipos/:id',   (req, res) => manageDomain('sp_update_status_tipo', { id: req.params.id }, null, res));
router.put('/generos/:id', (req, res) => manageDomain('sp_update_status_genero', { id: req.params.id }, null, res));
router.put('/talles/:id',  (req, res) => manageDomain('sp_update_status_talle', { id: req.params.id }, null, res));
router.put('/niveles/:id', (req, res) => manageDomain('sp_update_status_nivel', { id: req.params.id }, null, res));
router.put('/usos/:id',    (req, res) => manageDomain('sp_update_status_uso', { id: req.params.id }, null, res));

module.exports = router;