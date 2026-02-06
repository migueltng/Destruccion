// frontend/js/app.js

// Definimos la URL base de nuestra API para no repetirla
const API_URL = 'http://localhost:3000/api';

/**
 * Función genérica para poblar un elemento <select> con datos de la API.
 * @param {string} selectId - El ID del elemento <select> en el HTML.
 * @param {string} endpoint - La ruta del endpoint de la API (ej. '/marcas').
 * @param {string} placeholder - El texto que se mostrará como primera opción.
 * @param {boolean} addAllOption - Si es true, añade una opción "Todos/as" al principio.
 */
async function populateSelect(selectId, endpoint, placeholder, addAllOption = false) {
    const selectElement = document.getElementById(selectId);
    try {
        const response = await fetch(`${API_URL}${endpoint}`);
        if (!response.ok) throw new Error(`Error al cargar ${endpoint}`);
        
        const data = await response.json();
        
        // Limpiamos opciones existentes y agregamos el placeholder
        selectElement.innerHTML = `<option value="" selected disabled>${placeholder}</option>`;

        if (addAllOption) {
            // Para los filtros, la opción "value=''" significará "sin filtro"
            selectElement.innerHTML = `<option value="" selected>${placeholder}</option>`;
        }

        // Agregamos cada ítem como una nueva opción
        data.forEach(item => {
            const option = document.createElement('option');
            option.value = item.id;
            option.textContent = item.descipcion;
            selectElement.appendChild(option);
        });

    } catch (error) {
        console.error(error);
        selectElement.innerHTML = `<option value="" selected disabled>Error al cargar</option>`;
    }
}


/**
 * Carga todos los nomencladores existentes y los muestra en la tabla.
 * @param {object} [filters={}] - Un objeto con los filtros a aplicar. Ej: { marcaId: 1, tipoId: 5 }
 */
async function loadNomencladoresTable(filters = {}) {
    const tableContainer = document.getElementById('nomencladorTableContainer');
    if (!tableContainer) return; // Si no estamos en la página de consultas, no hacemos nada.

    tableContainer.innerHTML = `
        <table class="table table-striped table-hover">
            <thead class="table-dark">
                <tr><th>ID</th><th>Marca</th><th>Modelo</th><th>Tipo</th><th>Talle</th><th>Género</th><th>Nivel</th></tr>
            </thead>
            <tbody id="nomencladorTableBody">
                <tr><td colspan="7" class="text-center">Cargando datos...</td></tr>
            </tbody>
        </table>`;
    const tableBody = document.getElementById('nomencladorTableBody');

    // Construimos la URL con los parámetros de consulta
    const queryParams = new URLSearchParams(filters).toString();
    const url = `${API_URL}/nomenclador?${queryParams}`;

    try {
        const response = await fetch(url);
        if (!response.ok) throw new Error('Error al cargar nomencladores');

        const nomencladores = await response.json();
        
        // Limpiamos la tabla antes de llenarla
        tableBody.innerHTML = ''; 

        if (nomencladores.length === 0) {
            tableBody.innerHTML = '<tr><td colspan="7" class="text-center">No se encontraron nomencladores con los filtros aplicados.</td></tr>';
            return;
        }

        // Creamos una fila (<tr>) por cada nomenclador
        nomencladores.forEach(n => {
            const row = document.createElement('tr');
            row.innerHTML = `
                <td>${n.id}</td>
                <td>${n.marca}</td>
                <td>${n.modelo}</td>
                <td>${n.tipo}</td>
                <td>${n.talle}</td>
                <td>${n.genero}</td>
                <td>${n.nivel}</td>
            `;
            tableBody.appendChild(row);
        });

    } catch (error) {
        console.error(error);
        tableBody.innerHTML = '<tr><td colspan="7" class="text-center text-danger">Error al cargar los datos.</td></tr>';
    }
}


/**
 * Muestra una alerta de Bootstrap en la página.
 * @param {string} message - El mensaje a mostrar.
 * @param {string} type - El tipo de alerta ('success', 'danger', 'warning', etc.).
 */
function showAlert(message, type = 'success') {
    const alertContainer = document.getElementById('alert-container');
    const alertDiv = document.createElement('div');
    alertDiv.className = `alert alert-${type} alert-dismissible fade show`;
    alertDiv.role = 'alert';
    alertDiv.innerHTML = `
        ${message}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    `;
    alertContainer.appendChild(alertDiv);
    
    // La alerta se cierra sola después de 5 segundos
    setTimeout(() => {
        alertDiv.classList.remove('show');
        alertDiv.addEventListener('transitionend', () => alertDiv.remove());
    }, 5000);
}


// --- LÓGICA DE INICIALIZACIÓN Y EVENTOS ---

// Cuando el contenido del DOM está completamente cargado, ejecutamos estas funciones.
document.addEventListener('DOMContentLoaded', () => {
    // --- LÓGICA PARA LA PÁGINA DE ALTAS (index.html) ---
    const altaForm = document.getElementById('nomencladorForm');
    if (altaForm) {
        // Poblamos los selects del formulario de alta
        populateSelect('marcaSelect', '/marcas', 'Seleccione una Marca');
        populateSelect('modeloSelect', '/modelos', 'Seleccione un Modelo');
        populateSelect('tipoSelect', '/tipos', 'Seleccione un Tipo');
        populateSelect('talleSelect', '/talles', 'Seleccione un Talle');
        populateSelect('generoSelect', '/generos', 'Seleccione un Género');
        populateSelect('nivelSelect', '/niveles', 'Seleccione un Nivel');

        // Listener para el envío del formulario de alta
        altaForm.addEventListener('submit', async (e) => {
            e.preventDefault();
            const formData = {
                marcaId: document.getElementById('marcaSelect').value,
                modeloId: document.getElementById('modeloSelect').value,
                tipoId: document.getElementById('tipoSelect').value,
                talleId: document.getElementById('talleSelect').value,
                generoId: document.getElementById('generoSelect').value,
                nivelId: document.getElementById('nivelSelect').value,
            };

            try {
                const response = await fetch(`${API_URL}/nomenclador`, {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify(formData)
                });
                const result = await response.json();
                if (!response.ok) throw new Error(result.message || 'Ocurrió un error.');
                
                showAlert(result.message, 'success');
                altaForm.reset();
            } catch (error) {
                showAlert(error.message, 'danger');
            }
        });
    }

    // --- LÓGICA PARA LA PÁGINA DE CONSULTAS (consultas.html) ---
    const consultaForm = document.getElementById('consultaForm');
    if (consultaForm) {
        // Poblamos los selects del formulario de consulta
        populateSelect('consultaMarcaSelect', '/marcas', 'Todas las marcas', true);
        populateSelect('consultaTipoSelect', '/tipos', 'Todos los tipos', true);
        populateSelect('consultaModeloSelect', '/modelos', 'Todos los modelos', true);

        // Cargamos la tabla con todos los datos al iniciar
        loadNomencladoresTable();

        // Listener para el envío del formulario de consulta
        consultaForm.addEventListener('submit', (e) => {
            e.preventDefault();
            const filters = {
                marcaId: document.getElementById('consultaMarcaSelect').value,
                tipoId: document.getElementById('consultaTipoSelect').value,
                modeloId: document.getElementById('consultaModeloSelect').value,
            };
            const activeFilters = Object.fromEntries(
                Object.entries(filters).filter(([_, v]) => v !== '')
            );
            loadNomencladoresTable(activeFilters);
        });
    }

    // --- LÓGICA PARA LA PÁGINA DE GESTIÓN DE DOMINIOS (dominios.html) ---
    const domainManager = document.getElementById('domain-manager');
    if (domainManager) {
        const urlParams = new URLSearchParams(window.location.search);
        const domain = urlParams.get('domain');

        // Mapeo de dominios para títulos y endpoints
        const domainMap = {
            marcas: { title: 'Marcas', endpoint: 'marcas' },
            modelos: { title: 'Modelos', endpoint: 'modelos' },
            tipos: { title: 'Tipos', endpoint: 'tipos' },
            talles: { title: 'Talles', endpoint: 'talles' },
            generos: { title: 'Géneros', endpoint: 'generos' },
            niveles: { title: 'Niveles', endpoint: 'niveles' },
        };

        if (domain && domainMap[domain]) {
            const { title, endpoint } = domainMap[domain];
            
            // Actualizar títulos y mostrar formulario
            document.getElementById('domain-title').textContent = `Gestionar ${title}`;
            document.getElementById('newDomainLabel').textContent = `Nueva ${title.slice(0, -1)}`;
            document.getElementById('add-domain-form-container').style.display = 'block';

            // Cargar la tabla del dominio
            loadDomainTable(domain);

            // Listener para el formulario de agregar
            const addDomainForm = document.getElementById('addDomainForm');
            addDomainForm.addEventListener('submit', async (e) => {
                e.preventDefault();
                const descriptionInput = document.getElementById('newDomainDescription');
                const descripcion = descriptionInput.value.trim();

                if (descripcion) {
                    try {
                        const response = await fetch(`${API_URL}/${endpoint}`, {
                            method: 'POST',
                            headers: { 'Content-Type': 'application/json' },
                            body: JSON.stringify({ descripcion })
                        });
                        const result = await response.json();
                        if (!response.ok) throw new Error(result.message);

                        showAlert(result.message, 'success');
                        descriptionInput.value = '';
                        loadDomainTable(domain); // Recargar tabla
                    } catch (error) {
                        showAlert(error.message, 'danger');
                    }
                }
            });
        }
    }
});

async function loadDomainTable(domain) {
    const tableContainer = document.getElementById('domain-table-container');
    const endpoint = `all_${domain}`;
    tableContainer.innerHTML = '<p class="text-center">Cargando...</p>';

    try {
        const response = await fetch(`${API_URL}/${endpoint}`);
        if (!response.ok) throw new Error('Error al cargar los datos del dominio.');
        
        const data = await response.json();

        let tableHTML = `
            <table class="table table-sm table-bordered table-hover">
                <thead class="table-light">
                    <tr>
                        <th>ID</th>
                        <th>Descripción</th>
                        <th>Estado</th>
                        <th>Acción</th>
                    </tr>
                </thead>
                <tbody>
        `;

        if (data.length === 0) {
            tableHTML += '<tr><td colspan="4" class="text-center">No hay registros.</td></tr>';
        } else {
            data.forEach(item => {
                const statusBadge = item.baja ?  '<span class="badge bg-danger">Baja</span>' : '<span class="badge bg-success">Activo</span>';
                const buttonText = item.baja ? 'Dar de Alta' : 'Dar de Baja' ;
                const buttonClass = item.baja ? 'btn-success' : 'btn-warning';
                tableHTML += `
                    <tr>
                        <td>${item.id}</td>
                        <td>${item.descipcion}</td>
                        <td>${statusBadge}</td>
                        <td><button class="btn btn-sm ${buttonClass}" onclick="toggleDomainStatus('${domain}', ${item.id})">${buttonText}</button></td>
                    </tr>
                `;
            });
        }

        tableHTML += '</tbody></table>';
        tableContainer.innerHTML = tableHTML;

    } catch (error) {
        tableContainer.innerHTML = `<p class="text-center text-danger">${error.message}</p>`;
    }
}

async function toggleDomainStatus(domain, id) {
    if (!confirm('¿Estás seguro de que quieres cambiar el estado de este registro?')) return;

    try {
        const response = await fetch(`${API_URL}/${domain}/${id}`, { method: 'PUT' });
        const result = await response.json();
        if (!response.ok) throw new Error(result.message);

        showAlert(result.message, 'info');
        loadDomainTable(domain); // Recargar la tabla para ver el cambio
    } catch (error) {
        showAlert(error.message, 'danger');
    }
}