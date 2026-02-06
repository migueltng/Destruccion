--Marca drop table DOM_MUE_MARCA
create table DOM_MUE_MARCA
(
 id int identity(1,1),
 descipcion varchar(150) not null,
 baja       smalldatetime null
)
go
alter table DOM_MUE_MARCA add constraint  PK_dom_mue_marca primary key nonclustered(id) 
go

-- Modelo drop table DOM_MUE_MODELO
create table DOM_MUE_MODELO
(
 id int identity(1,1),
 descipcion varchar(150) not null,
 baja       smalldatetime null
)
go
alter table DOM_MUE_MODELO add constraint PK_dom_mue_modelo primary key nonclustered(id) 
go
--Nivel de Protección drop table DOM_MUE_NIVEL
create table DOM_MUE_NIVEL
(
 id int identity(1,1),
 descipcion varchar(150) not null,
 baja       smalldatetime null
)
go
alter table DOM_MUE_NIVEL add constraint PK_dom_mue_nivel primary key nonclustered(id) 
go

--Tipo de Material drop table DOM_MUE_TIPO
create table DOM_MUE_TIPO
(
 id int identity(1,1),
 descipcion varchar(150) not null,
 baja       smalldatetime null
)
go
alter table DOM_MUE_TIPO add constraint PK_dom_mue_tipo primary key nonclustered(id) 
go
--Sexo drop table DOM_MUE_GENERO
create table DOM_MUE_GENERO
(
 id int identity(1,1),
 descipcion varchar(150) not null,
 baja       smalldatetime null
)
go
alter table DOM_MUE_GENERO add constraint PK_dom_mue_genero primary key nonclustered(id) 
go
--Tipo de Uso drop table DOM_MUE_USO
create table DOM_MUE_USO
(
 id int identity(1,1),
 descipcion varchar(150) not null,
 baja       smalldatetime null
)
go
alter table DOM_MUE_USO add constraint PK_dom_mue_uso primary key nonclustered(id) 
go

create table DOM_MUE_TALLE
(
 id int identity(1,1),
 descipcion varchar(150) not null,
 baja       smalldatetime null
)
go
alter table DOM_MUE_TALLE add constraint PK_dom_mue_talle primary key nonclustered(id) 
go



Fecha de Fabricación del producto
Fecha de Vencimiento del producto
N° de Lote 
N° de Serie


create table DOM_MUE_NOMENCLADOR
(
id int identity(1,1),
marcaId int not null,
tipoId  int not null,
modeloId int not null,
talleId int not null,
generoId int not null,
nivelId int not null,
baja smalldatetime null
)
go
alter table DOM_MUE_NOMENCLADOR add constraint PK_dom_mue_nomenclador  primary key nonclustered(id)
go
alter table DOM_MUE_NOMENCLADOR add constraint AK_dom_mue_nomenclador  unique (marcaId,tipoId,modeloId,talleId,generoId,nivelId)
go

/****************************************************************************************************************************************/
create table DOM_MUE_MARCA
(
 id int identity(1,1),
 descipcion varchar(150) not null,
 baja       smalldatetime null
)
go
alter table DOM_MUE_MARCA add constraint  PK_dom_mue_marca primary key nonclustered(id) 
go

create table DOM_MUE_MODELO
(
 id int identity(1,1),
 descipcion varchar(150) not null,
 baja       smalldatetime null
)
go
alter table DOM_MUE_MODELO add constraint PK_dom_mue_modelo primary key nonclustered(id) 
go

--INSERT DOM_MUE_MODELO VALUES('SIN MODELO',NULL)

create table DOM_MUE_NIVEL
(
 id int identity(1,1),
 descipcion varchar(150) not null,
 baja       smalldatetime null
)
go
alter table DOM_MUE_NIVEL add constraint PK_dom_mue_nivel primary key nonclustered(id) 
go

 drop table DOM_MUE_NIVEL

--INSERT DOM_MUE_NIVEL VALUES('SIN NIVEL',NULL)
--INSERT DOM_MUE_NIVEL VALUES('RB0',NULL)
--INSERT DOM_MUE_NIVEL VALUES('RB1',NULL)
--INSERT DOM_MUE_NIVEL VALUES('RB2',NULL)
--INSERT DOM_MUE_NIVEL VALUES('RB3',NULL)
--INSERT DOM_MUE_NIVEL VALUES('RB4',NULL)

truncate table DOM_MUE_NIVEL

select * from DOM_MUE_NIVEL

create table DOM_MUE_TIPO
(
 id int identity(1,1),
 descipcion varchar(150) not null,
 baja       smalldatetime null
)
go
alter table DOM_MUE_TIPO add constraint PK_dom_mue_tipo primary key nonclustered(id) 
go


create table DOM_MUE_GENERO
(
 id int identity(1,1),
 descipcion varchar(150) not null,
 baja       smalldatetime null
)
go
alter table DOM_MUE_GENERO add constraint PK_dom_mue_genero primary key nonclustered(id) 
go
--INSERT DOM_MUE_GENERO VALUES('Masculino',NULL)
--INSERT DOM_MUE_GENERO VALUES('Femenino',NULL)
--INSERT DOM_MUE_GENERO VALUES('Unisex',NULL)
--INSERT DOM_MUE_GENERO VALUES('Sin Definir',NULL)

create table DOM_MUE_USO
(
 id int identity(1,1),
 descipcion varchar(150) not null,
 baja       smalldatetime null
)
go
alter table DOM_MUE_USO add constraint PK_dom_mue_uso primary key nonclustered(id) 
go
--INSERT DOM_MUE_USO VALUES('No Aplica',NULL)
--INSERT DOM_MUE_USO VALUES('Interno',NULL)
--INSERT DOM_MUE_USO VALUES('Externo',NULL)


create table DOM_MUE_TALLE
(
 id int identity(1,1),
 descipcion varchar(150) not null,
 baja       smalldatetime null
)
go
alter table DOM_MUE_TALLE add constraint PK_dom_mue_talle primary key nonclustered(id) 
go

--INSERT DOM_MUE_TALLE VALUES('Sin Definir',NULL)
--INSERT DOM_MUE_TALLE VALUES('S',NULL)
--INSERT DOM_MUE_TALLE VALUES('M',NULL)
--INSERT DOM_MUE_TALLE VALUES('L',NULL)
--INSERT DOM_MUE_TALLE VALUES('XL',NULL)
--INSERT DOM_MUE_TALLE VALUES('XXL',NULL)


create table DOM_MUE_NOMENCLADOR
(
id int identity(1,1),
marcaId int not null,
tipoId  int not null,
modeloId int not null,
talleId int not null,
generoId int not null,
nivelId int not null,
baja smalldatetime null
)
go
alter table DOM_MUE_NOMENCLADOR add constraint PK_dom_mue_nomenclador  primary key nonclustered(id)
go
alter table DOM_MUE_NOMENCLADOR add constraint AK_dom_mue_nomenclador  unique (marcaId,tipoId,modeloId,talleId,generoId,nivelId)
go
/*************************************************************************************************************************************/

-- =============================================
-- STURED PROCEDURES PARA TABLAS DE DOMINIO
-- =============================================
-- Nota: Creamos uno para cada tabla.

PRINT 'Creando sp_get_marcas...'
GO

CREATE PROCEDURE sp_get_marcas
AS
BEGIN
    SET NOCOUNT ON; -- Evita que se envíen mensajes "rows affected" al cliente
    SELECT id, descipcion 
    FROM DOM_MUE_MARCA 
    WHERE baja IS NULL 
    ORDER BY descipcion;
END
GO

grant exec on sp_get_marcas  to Holasql
go
grant exec on sp_get_modelos  to Holasql
go

PRINT 'Creando sp_get_modelos...'
GO
CREATE PROCEDURE sp_get_modelos
AS
BEGIN
    SET NOCOUNT ON;
    SELECT id, descipcion 
    FROM DOM_MUE_MODELO 
    WHERE baja IS NULL 
    ORDER BY descipcion;
END
GO

PRINT 'Creando sp_get_niveles...'
GO
ALTER PROCEDURE sp_get_niveles
AS
BEGIN
    SET NOCOUNT ON;
    SELECT id, descipcion 
    FROM DOM_MUE_NIVEL 
    WHERE baja IS NULL 
    ORDER BY descipcion;
END
GO



PRINT 'Creando sp_get_tipos...'
GO
CREATE PROCEDURE sp_get_tipos
AS
BEGIN
    SET NOCOUNT ON;
    SELECT id, descipcion 
    FROM DOM_MUE_TIPO 
    WHERE baja IS NULL 
    ORDER BY descipcion;
END
GO

grant exec on sp_get_niveles  to Holasql
go
grant exec on sp_get_tipos  to Holasql
go

PRINT 'Creando sp_get_generos...'
GO
CREATE PROCEDURE sp_get_generos
AS
BEGIN
    SET NOCOUNT ON;
    SELECT id, descipcion 
    FROM DOM_MUE_GENERO 
    WHERE baja IS NULL 
    ORDER BY descipcion;
END
GO

PRINT 'Creando sp_get_talles...'
GO
CREATE PROCEDURE sp_get_talles
AS
BEGIN
    SET NOCOUNT ON;
    SELECT id, descipcion 
    FROM DOM_MUE_TALLE 
    WHERE baja IS NULL 
    ORDER BY descipcion;
END
GO

grant exec on sp_get_generos  to Holasql
go
grant exec on sp_get_talles  to Holasql
go

PRINT 'Creando sp_get_usos...'
GO
CREATE PROCEDURE sp_get_usos
AS
BEGIN
    SET NOCOUNT ON;
    SELECT id, descipcion 
    FROM DOM_MUE_USO 
    WHERE baja IS NULL 
    ORDER BY descipcion;
END
GO

grant exec on sp_get_usos  to Holasql
go
grant exec on sp_get_nomencladores  to Holasql
go
-- =============================================
-- STURED PROCEDURES PARA NOMENCLADOR
-- =============================================
exec sp_get_nomencladores @marcaId=46,@tipoId=NULL,@modeloId=NULL
PRINT 'Creando sp_get_nomencladores (GET)...'
GO
alter PROCEDURE sp_get_nomencladores
 @marcaId int 
,@tipoId int 
,@modeloId int 
AS
BEGIN
    SET NOCOUNT ON;
    SELECT 
        n.id,
        marca.descipcion AS marca,
        tipo.descipcion AS tipo,
        modelo.descipcion AS modelo,
        talle.descipcion AS talle,
        genero.descipcion AS genero,
        nivel.descipcion AS nivel
    FROM DOM_MUE_NOMENCLADOR n
    JOIN DOM_MUE_MARCA marca ON n.marcaId = marca.id
    JOIN DOM_MUE_TIPO tipo ON n.tipoId = tipo.id
    JOIN DOM_MUE_MODELO modelo ON n.modeloId = modelo.id
    JOIN DOM_MUE_TALLE talle ON n.talleId = talle.id
    JOIN DOM_MUE_GENERO genero ON n.generoId = genero.id
    JOIN DOM_MUE_NIVEL nivel ON n.nivelId = nivel.id
    WHERE n.baja IS NULL
    and n.marcaId = isnull(@marcaId,n.marcaId) and n.tipoId = isnull(@tipoId,n.tipoId) and n.modeloId = isnull(@modeloId,n.modeloId)
    ORDER BY n.id DESC;
END
GO

PRINT 'Creando sp_insert_nomenclador (POST)...'
GO
CREATE PROCEDURE sp_insert_nomenclador
    -- Parámetros de entrada
    @marcaId INT,
    @tipoId INT,
    @modeloId INT,
    @talleId INT,
    @generoId INT,
    @nivelId INT
AS
BEGIN
    SET NOCOUNT ON;
    
    -- Manejo de errores centralizado en el SP
    BEGIN TRY
        INSERT INTO DOM_MUE_NOMENCLADOR 
            (marcaId, tipoId, modeloId, talleId, generoId, nivelId)
        VALUES 
            (@marcaId, @tipoId, @modeloId, @talleId, @generoId, @nivelId);
        
        -- Si tiene éxito, devuelve un código 1 y un mensaje
        SELECT 1 AS 'SuccessCode', 'Nomenclador creado exitosamente.' AS 'Message', SCOPE_IDENTITY() AS 'NewId';
    END TRY
    BEGIN CATCH
        -- Si falla (ej. violación de la clave única AK_dom_mue_nomenclador)
        IF ERROR_NUMBER() IN (2601, 2627)
        BEGIN
            -- Código de error personalizado (-1) para duplicado
            SELECT -1 AS 'SuccessCode', 'Error: Ya existe un nomenclador con esa combinación de atributos.' AS 'Message', NULL AS 'NewId';
        END
        ELSE
        BEGIN
            -- Otro error de base de datos
            SELECT ERROR_NUMBER() AS 'SuccessCode', ERROR_MESSAGE() AS 'Message', NULL AS 'NewId';
        END
    END CATCH
END
GO

PRINT '✅ Stored Procedures creados exitosamente.'

grant exec on sp_insert_nomenclador  to Holasql
go


--insert DOM_MUE_MARCA values('LIOR',null)
--insert DOM_MUE_MARCA values('RV',null)
--insert DOM_MUE_MARCA values('S G S',null)
--insert DOM_MUE_MARCA values('FENIX',null)
--insert DOM_MUE_MARCA values('VILAM',null)
--insert DOM_MUE_MARCA values('TROMPIA S.R.L.',null)
--insert DOM_MUE_MARCA values('ABPC',null)
--insert DOM_MUE_MARCA values('SINARCH S R L',null)
--insert DOM_MUE_MARCA values('R',null)
--insert DOM_MUE_MARCA values('RED IMPACT',null)
--insert DOM_MUE_MARCA values('AUTOSAFE',null)
--insert DOM_MUE_MARCA values('AGP',null)
--insert DOM_MUE_MARCA values('IRON DRAGON',null)
--insert DOM_MUE_MARCA values('ELITE FORCES',null)
--insert DOM_MUE_MARCA values('AMERICA BLINDAJES S.A.',null)
--insert DOM_MUE_MARCA values('SMITH & WESSON',null)
--insert DOM_MUE_MARCA values('I.A.C',null)
--insert DOM_MUE_MARCA values('FAMASTONE',null)
--insert DOM_MUE_MARCA values('ARMOR INTERNATIONAL',null)
--insert DOM_MUE_MARCA values('BLAR',null)
--insert DOM_MUE_MARCA values('SEGURIDAD HM SRL',null)
--insert DOM_MUE_MARCA values('U.S. ARMOR',null)
--insert DOM_MUE_MARCA values('HAGOR',null)
--insert DOM_MUE_MARCA values('RONTAN',null)
--insert DOM_MUE_MARCA values('SASTRERIA MILITAR',null)
--insert DOM_MUE_MARCA values('B. AMEROSINI',null)
--insert DOM_MUE_MARCA values('ASA',null)
--insert DOM_MUE_MARCA values('NINGBO SUNRISE',null)
--insert DOM_MUE_MARCA values('YELLOWGARD',null)
--insert DOM_MUE_MARCA values('ARNO',null)
--insert DOM_MUE_MARCA values('A.B.C. RERDA S.A.',null)
--insert DOM_MUE_MARCA values('TAURUS BLINDAGENS LTDA',null)
--insert DOM_MUE_MARCA values('TAURO',null)
--insert DOM_MUE_MARCA values('STAND',null)
--insert DOM_MUE_MARCA values('PROTEC',null)
--insert DOM_MUE_MARCA values('BCA TEXTIL',null)
--insert DOM_MUE_MARCA values('DUPONT',null)
--insert DOM_MUE_MARCA values('IMC',null)
--insert DOM_MUE_MARCA values('LBA',null)
--insert DOM_MUE_MARCA values('ARMORY GUN',null)
--insert DOM_MUE_MARCA values('QUALITY',null)
--insert DOM_MUE_MARCA values('FARGO',null)
--insert DOM_MUE_MARCA values('MAGTECH',null)
--insert DOM_MUE_MARCA values('LA GUARDIANA S.A.',null)
--insert DOM_MUE_MARCA values('MITSUBISHI',null)
--insert DOM_MUE_MARCA values('AANTAJ',null)
--insert DOM_MUE_MARCA values('IMI',null)
--insert DOM_MUE_MARCA values('COMANDO',null)
--insert DOM_MUE_MARCA values('INBEL',null)
--insert DOM_MUE_MARCA values('TECNOLOGIA ANTIBALAS S.A.',null)
--insert DOM_MUE_MARCA values('TEXILAR',null)
--insert DOM_MUE_MARCA values('MKU LIMITED',null)
--insert DOM_MUE_MARCA values('POINT BLANK BODY ARMOR INC.',null)
--insert DOM_MUE_MARCA values('MILITARY',null)
--insert DOM_MUE_MARCA values('SANTA BARBARA',null)
--insert DOM_MUE_MARCA values('DELFINI',null)
--insert DOM_MUE_MARCA values('LARDIZABAL',null)
--insert DOM_MUE_MARCA values('ABC',null)
--insert DOM_MUE_MARCA values('DELTA',null)
--insert DOM_MUE_MARCA values('RABINTEX',null)
--insert DOM_MUE_MARCA values('ROSSI',null)
--insert DOM_MUE_MARCA values('STANLEY',null)
--insert DOM_MUE_MARCA values('INFINITY',null)
--insert DOM_MUE_MARCA values('DOYENTRONTEX',null)
--insert DOM_MUE_MARCA values('PROTECH',null)
--insert DOM_MUE_MARCA values('ONIX ARMOR',null)
--insert DOM_MUE_MARCA values('PROTECTOR',null)
--insert DOM_MUE_MARCA values('M & S',null)
--insert DOM_MUE_MARCA values('GRASSI',null)
--insert DOM_MUE_MARCA values('SAFARILAND',null)
--insert DOM_MUE_MARCA values('GEPCO',null)
--insert DOM_MUE_MARCA values('VIRSOS',null)
--insert DOM_MUE_MARCA values('I GI DOMINO',null)
--insert DOM_MUE_MARCA values('G B MITRE',null)
--insert DOM_MUE_MARCA values('INBRAFILTRO',null)
--insert DOM_MUE_MARCA values('FEDUR',null)
--insert DOM_MUE_MARCA values('SLUG',null)
--insert DOM_MUE_MARCA values('BUL',null)
--insert DOM_MUE_MARCA values('PARAFLY',null)
--insert DOM_MUE_MARCA values('RONTINI',null)
--insert DOM_MUE_MARCA values('INDUSTRIAS ILJA',null)
--insert DOM_MUE_MARCA values('N. AWER ARMS',null)
--insert DOM_MUE_MARCA values('SIN MARCA',null)
--insert DOM_MUE_MARCA values('FOCO',null)
--insert DOM_MUE_MARCA values('AMERICAN ARMS',null)
--insert DOM_MUE_MARCA values('NINGBO RONGYI',null)
--insert DOM_MUE_MARCA values('INTERSERVIT SRL',null)
--insert DOM_MUE_MARCA values('NEXT GLASS',null)
--insert DOM_MUE_MARCA values('BERSA',null)
--insert DOM_MUE_MARCA values('MAS',null)
--insert DOM_MUE_MARCA values('AG',null)
--insert DOM_MUE_MARCA values('TC',null)
--insert DOM_MUE_MARCA values('KRONSON',null)
--insert DOM_MUE_MARCA values('ZEBRA ARMOUR',null)
--insert DOM_MUE_MARCA values('BALDER',null)
--insert DOM_MUE_MARCA values('AANTAJ AA22',null)
--insert DOM_MUE_MARCA values('ASHER',null)
--insert DOM_MUE_MARCA values('BP',null)
--insert DOM_MUE_MARCA values('VICKERS',null)
--insert DOM_MUE_MARCA values('RHEINMETALL',null)
--insert DOM_MUE_MARCA values('CARBOSIL',null)
--insert DOM_MUE_MARCA values('D. LEDOYEN',null)
--insert DOM_MUE_MARCA values('SOUTH AFRICA BODY ARMOUR',null)
--insert DOM_MUE_MARCA values('STOPOWER',null)
--insert DOM_MUE_MARCA values('AAA',null)
--insert DOM_MUE_MARCA values('RERDA',null)
--insert DOM_MUE_MARCA values('CEBRA',null)
--insert DOM_MUE_MARCA values('AUSTRAL ARMOUR',null)
--insert DOM_MUE_MARCA values('ISOCLIMA',null)
--insert DOM_MUE_MARCA values('BMW',null)
--insert DOM_MUE_MARCA values('FORT WALKER',null)
--insert DOM_MUE_MARCA values('ANT',null)
--insert DOM_MUE_MARCA values('STEYR',null)
--insert DOM_MUE_MARCA values('ABA',null)
--insert DOM_MUE_MARCA values('FM',null)
--insert DOM_MUE_MARCA values('ARMSCOR',null)
--insert DOM_MUE_MARCA values('AANTAJ AA2',null)
--insert DOM_MUE_MARCA values('SAFARI',null)
--insert DOM_MUE_MARCA values('RED',null)
--insert DOM_MUE_MARCA values('AMERICAN',null)
--insert DOM_MUE_MARCA values('ANA V',null)
--insert DOM_MUE_MARCA values('DYNEEMA',null)
--insert DOM_MUE_MARCA values('007',null)
--insert DOM_MUE_MARCA values('STOPPING POWER',null)
--insert DOM_MUE_MARCA values('ANJANI',null)
--insert DOM_MUE_MARCA values('ASP',null)
--insert DOM_MUE_MARCA values('CBC',null)
--insert DOM_MUE_MARCA values('MIGUEL CABALLERO',null)
--insert DOM_MUE_MARCA values('RONCHARD CIZERON',null)
--insert DOM_MUE_MARCA values('GLOBAL ARMOUR',null)
--insert DOM_MUE_MARCA values('TAURUS',null)
--insert DOM_MUE_MARCA values('METALURGICA OLIVA HNOS',null)
--insert DOM_MUE_MARCA values('CAROL''S',null)
--insert DOM_MUE_MARCA values('CIM',null)
--insert DOM_MUE_MARCA values('MIGUEL CABALLERO LTDA.',null)
--insert DOM_MUE_MARCA values('INDUSTRIAS SEATLE SA',null)
--insert DOM_MUE_MARCA values('ASKEN',null)
--insert DOM_MUE_MARCA values('LO DE AVANZI S.A.',null)
--insert DOM_MUE_MARCA values('METALURGICA PAMA SRL',null)
--insert DOM_MUE_MARCA values('P ALBERDI',null)
--insert DOM_MUE_MARCA values('GECO',null)
--insert DOM_MUE_MARCA values('RBR',null)
--insert DOM_MUE_MARCA values('BO&WAR',null)
--insert DOM_MUE_MARCA values('ARMSTRONG',null)
--insert DOM_MUE_MARCA values('CADDIN',null)
--insert DOM_MUE_MARCA values('S.A.I.Y E. DE LA PATAGONIA',null)
--insert DOM_MUE_MARCA values('SESTAN BUSCH',null)
--insert DOM_MUE_MARCA values('MAMELOOK',null)
--insert DOM_MUE_MARCA values('NEOFLEX',null)
--insert DOM_MUE_MARCA values('GLAGIO',null)
--insert DOM_MUE_MARCA values('ACHIDATEX NAZARETH ELITE LTD',null)
--insert DOM_MUE_MARCA values('DELTA V',null)
--insert DOM_MUE_MARCA values('US',null)
--insert DOM_MUE_MARCA values('ESTABLECIMIENTO INDAR S A',null)
--insert DOM_MUE_MARCA values('ARMOR',null)
--insert DOM_MUE_MARCA values('VERSEIDAG',null)
--insert DOM_MUE_MARCA values('MAROM DOLPHIN LTD',null)


----INSERT DOM_MUE_TIPO VALUES('CHALECO ANTIBALA NIVEL RB2',NULL)

----INSERT DOM_MUE_TIPO VALUES('CHALECO ANTIBALA NIVEL RB1',NULL)
----INSERT DOM_MUE_TIPO VALUES('CHALECO ANTIBALA NIVEL RB3',NULL)
----INSERT DOM_MUE_TIPO VALUES('CHALECO ANTIBALA NIV. NO CERT.',NULL)
----INSERT DOM_MUE_TIPO VALUES('CHALECO ANTIBALA SIN NIVEL',NULL)
----INSERT DOM_MUE_TIPO VALUES('CASCO BALISTICO IIIA',NULL)
----INSERT DOM_MUE_TIPO VALUES('CASCO BLINDADO',NULL)
----INSERT DOM_MUE_TIPO VALUES('PLACA BLINDAJE',NULL)
----INSERT DOM_MUE_TIPO VALUES('PLACA DE BLINDAJE NIVEL RB1',NULL)
----INSERT DOM_MUE_TIPO VALUES('PLACA DE BLINDAJE NIVEL RB2',NULL)
----INSERT DOM_MUE_TIPO VALUES('PLACA DE BLINDAJE NIVEL RB3',NULL)
----INSERT DOM_MUE_TIPO VALUES('PLACA DE BLINDAJE NIVEL RB4',NULL)
----INSERT DOM_MUE_TIPO VALUES('PLACA DE BLINDAJE NIVEL RBE',NULL)

--INSERT DOM_MUE_TIPO VALUES('CHALECO ANTIBALA',NULL)
--INSERT DOM_MUE_TIPO VALUES('CASCO BALISTICO',NULL)
--INSERT DOM_MUE_TIPO VALUES('PLACA BLINDAJE',NULL)


-- =============================================
-- 1. SP para INSERTAR un nuevo valor en un dominio
-- =============================================
-- Crea este SP para CADA tabla de dominio, cambiando 'MARCA' por 'MODELO', 'TIPO', etc.
CREATE PROCEDURE sp_insert_marca
    @descripcion VARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM DOM_MUE_MARCA WHERE descipcion = @descripcion)
    BEGIN
        SELECT -1 AS SuccessCode, 'Error: La descripción ya existe.' AS Message;
        RETURN;
    END

    INSERT INTO DOM_MUE_MARCA (descipcion, baja)
    VALUES (@descripcion, null);

    SELECT 1 AS SuccessCode, 'Marca agregada correctamente.' AS Message;
END
GO
grant exec on sp_insert_marca  to Holasql
go

-- =============================================
-- 2. SP para ACTUALIZAR el estado (alta/baja) de un dominio
-- =============================================
-- Crea este SP para CADA tabla de dominio, cambiando 'MARCA' por 'MODELO', 'TIPO', etc.
CREATE PROCEDURE sp_update_status_marca
    @id INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM DOM_MUE_MARCA WHERE id = @id)
    BEGIN
        SELECT -1 AS SuccessCode, 'Error: El ID no existe.' AS Message;
        RETURN;
    END

    -- Invierte el valor del campo 'activo' (de 1 a 0, o de 0 a 1)
    UPDATE DOM_MUE_MARCA
    SET baja = CASE WHEN baja is null THEN getdate() ELSE null END
    WHERE id = @id;

    SELECT 1 AS SuccessCode, 'Estado actualizado correctamente.' AS Message;
END
GO
grant exec on sp_update_status_marca  to Holasql
go

-- =============================================
-- 3. SP para OBTENER TODOS los valores de un dominio (activos e inactivos)
-- =============================================
-- Crea este SP para CADA tabla de dominio, cambiando 'MARCA' por 'MODELO', 'TIPO', etc.
CREATE PROCEDURE sp_get_all_marcas
AS
BEGIN
    SET NOCOUNT ON;
    SELECT id, descipcion, baja FROM DOM_MUE_MARCA ORDER BY descipcion;
END
GO
grant exec on sp_get_all_marcas  to Holasql
go


-- =============================================
-- 1. SP para INSERTAR un nuevo valor en un dominio
-- =============================================
-- Crea este SP para CADA tabla de dominio, cambiando 'MARCA' por 'MODELO', 'TIPO', etc.
CREATE PROCEDURE sp_insert_modelo
    @descripcion VARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM DOM_MUE_MODELO WHERE descipcion = @descripcion)
    BEGIN
        SELECT -1 AS SuccessCode, 'Error: La descripción ya existe.' AS Message;
        RETURN;
    END

    INSERT INTO DOM_MUE_MODELO (descipcion, baja)
    VALUES (@descripcion, null);

    SELECT 1 AS SuccessCode, 'Marca agregada correctamente.' AS Message;
END
GO
grant exec on sp_insert_modelo  to Holasql
go

-- =============================================
-- 2. SP para ACTUALIZAR el estado (alta/baja) de un dominio
-- =============================================
-- Crea este SP para CADA tabla de dominio, cambiando 'MARCA' por 'MODELO', 'TIPO', etc.
CREATE PROCEDURE sp_update_status_modelo
    @id INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM DOM_MUE_MODELO WHERE id = @id)
    BEGIN
        SELECT -1 AS SuccessCode, 'Error: El ID no existe.' AS Message;
        RETURN;
    END

    -- Invierte el valor del campo 'activo' (de 1 a 0, o de 0 a 1)
    UPDATE DOM_MUE_MODELO
    SET baja = CASE WHEN baja is null THEN getdate() ELSE null END
    WHERE id = @id;

    SELECT 1 AS SuccessCode, 'Estado actualizado correctamente.' AS Message;
END
GO
grant exec on sp_update_status_modelo  to Holasql
go

-- =============================================
-- 3. SP para OBTENER TODOS los valores de un dominio (activos e inactivos)
-- =============================================
-- Crea este SP para CADA tabla de dominio, cambiando 'MARCA' por 'MODELO', 'TIPO', etc.
CREATE PROCEDURE sp_get_all_modelos
AS
BEGIN
    SET NOCOUNT ON;
    SELECT id, descipcion, baja FROM DOM_MUE_MODELO ORDER BY descipcion;
END
GO
grant exec on sp_get_all_modelos  to Holasql
go

-- =============================================
-- 1. SP para INSERTAR un nuevo valor en un dominio
-- =============================================
-- Crea este SP para CADA tabla de dominio, cambiando 'MARCA' por 'MODELO', 'TIPO', etc.
CREATE PROCEDURE sp_insert_tipo
    @descripcion VARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM DOM_MUE_TIPO WHERE descipcion = @descripcion)
    BEGIN
        SELECT -1 AS SuccessCode, 'Error: La descripción ya existe.' AS Message;
        RETURN;
    END

    INSERT INTO DOM_MUE_tipoDOM_MUE_TIPO(descipcion, baja)
    VALUES (@descripcion, null);

    SELECT 1 AS SuccessCode, 'Marca agregada correctamente.' AS Message;
END
GO
grant exec on sp_insert_tipo  to Holasql
go

-- =============================================
-- 2. SP para ACTUALIZAR el estado (alta/baja) de un dominio
-- =============================================
-- Crea este SP para CADA tabla de dominio, cambiando 'MARCA' por 'MODELO', 'TIPO', etc.
CREATE PROCEDURE sp_update_status_tipo
    @id INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM DOM_MUE_TIPO WHERE id = @id)
    BEGIN
        SELECT -1 AS SuccessCode, 'Error: El ID no existe.' AS Message;
        RETURN;
    END

    -- Invierte el valor del campo 'activo' (de 1 a 0, o de 0 a 1)
    UPDATE DOM_MUE_TIPO
    SET baja = CASE WHEN baja is null THEN getdate() ELSE null END
    WHERE id = @id;

    SELECT 1 AS SuccessCode, 'Estado actualizado correctamente.' AS Message;
END
GO
grant exec on sp_update_status_tipo  to Holasql
go

-- =============================================
-- 3. SP para OBTENER TODOS los valores de un dominio (activos e inactivos)
-- =============================================
-- Crea este SP para CADA tabla de dominio, cambiando 'MARCA' por 'MODELO', 'TIPO', etc.
CREATE PROCEDURE sp_get_all_tipos
AS
BEGIN
    SET NOCOUNT ON;
    SELECT id, descipcion, baja FROM DOM_MUE_TIPO ORDER BY descipcion;
END
GO
grant exec on sp_get_all_tipos  to Holasql
go

-- =============================================
-- 1. SP para INSERTAR un nuevo valor en un dominio
-- =============================================
-- Crea este SP para CADA tabla de dominio, cambiando 'MARCA' por 'MODELO', 'TIPO', etc.
ALTER PROCEDURE sp_insert_genero
    @descripcion VARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM DOM_MUE_GENERO WHERE descipcion = @descripcion)
    BEGIN
        SELECT -1 AS SuccessCode, 'Error: La descripción ya existe.' AS Message;
        RETURN;
    END

    INSERT INTO DOM_MUE_GENERO(descipcion, baja)
    VALUES (@descripcion, null);

    SELECT 1 AS SuccessCode, 'Marca agregada correctamente.' AS Message;
END
GO
grant exec on sp_insert_genero  to Holasql
go
-- =============================================
-- 2. SP para ACTUALIZAR el estado (alta/baja) de un dominio
-- =============================================
-- Crea este SP para CADA tabla de dominio, cambiando 'MARCA' por 'MODELO', 'TIPO', etc.
CREATE PROCEDURE sp_update_status_genero
    @id INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM DOM_MUE_GENERO WHERE id = @id)
    BEGIN
        SELECT -1 AS SuccessCode, 'Error: El ID no existe.' AS Message;
        RETURN;
    END

    -- Invierte el valor del campo 'activo' (de 1 a 0, o de 0 a 1)
    UPDATE DOM_MUE_GENERO
    SET baja = CASE WHEN baja is null THEN getdate() ELSE null END
    WHERE id = @id;

    SELECT 1 AS SuccessCode, 'Estado actualizado correctamente.' AS Message;
END
GO
grant exec on sp_update_status_genero  to Holasql
go

-- =============================================
-- 3. SP para OBTENER TODOS los valores de un dominio (activos e inactivos)
-- =============================================
-- Crea este SP para CADA tabla de dominio, cambiando 'MARCA' por 'MODELO', 'TIPO', etc.
CREATE PROCEDURE sp_get_all_generos
AS
BEGIN
    SET NOCOUNT ON;
    SELECT id, descipcion, baja FROM DOM_MUE_GENERO ORDER BY descipcion;
END
GO
grant exec on sp_get_all_generos  to Holasql
go

-- =============================================
-- 1. SP para INSERTAR un nuevo valor en un dominio
-- =============================================
-- Crea este SP para CADA tabla de dominio, cambiando 'MARCA' por 'MODELO', 'TIPO', etc.
ALTER PROCEDURE sp_insert_talle
    @descripcion VARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM DOM_MUE_TALLE WHERE descipcion = @descripcion)
    BEGIN
        SELECT -1 AS SuccessCode, 'Error: La descripción ya existe.' AS Message;
        RETURN;
    END

    INSERT INTO DOM_MUE_TALLE(descipcion, baja)
    VALUES (@descripcion, null);

    SELECT 1 AS SuccessCode, 'Marca agregada correctamente.' AS Message;
END
GO
grant exec on sp_insert_talle  to Holasql
go

-- =============================================
-- 2. SP para ACTUALIZAR el estado (alta/baja) de un dominio
-- =============================================
-- Crea este SP para CADA tabla de dominio, cambiando 'MARCA' por 'MODELO', 'TIPO', etc.
CREATE PROCEDURE sp_update_status_talle
    @id INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM DOM_MUE_TALLE WHERE id = @id)
    BEGIN
        SELECT -1 AS SuccessCode, 'Error: El ID no existe.' AS Message;
        RETURN;
    END

    -- Invierte el valor del campo 'activo' (de 1 a 0, o de 0 a 1)
    UPDATE DOM_MUE_TALLE
    SET baja = CASE WHEN baja is null THEN getdate() ELSE null END
    WHERE id = @id;

    SELECT 1 AS SuccessCode, 'Estado actualizado correctamente.' AS Message;
END
GO
grant exec on sp_update_status_talle  to Holasql
go

-- =============================================
-- 3. SP para OBTENER TODOS los valores de un dominio (activos e inactivos)
-- =============================================
-- Crea este SP para CADA tabla de dominio, cambiando 'MARCA' por 'MODELO', 'TIPO', etc.
CREATE PROCEDURE sp_get_all_talles
AS
BEGIN
    SET NOCOUNT ON;
    SELECT id, descipcion, baja FROM DOM_MUE_TALLE ORDER BY descipcion;
END
GO
grant exec on sp_get_all_talles  to Holasql
go

-- =============================================
-- 1. SP para INSERTAR un nuevo valor en un dominio
-- =============================================
-- Crea este SP para CADA tabla de dominio, cambiando 'MARCA' por 'MODELO', 'TIPO', etc.
ALTER PROCEDURE sp_insert_uso
    @descripcion VARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM DOM_MUE_USO WHERE descipcion = @descripcion)
    BEGIN
        SELECT -1 AS SuccessCode, 'Error: La descripción ya existe.' AS Message;
        RETURN;
    END

    INSERT INTO DOM_MUE_USO(descipcion, baja)
    VALUES (@descripcion, null);

    SELECT 1 AS SuccessCode, 'Marca agregada correctamente.' AS Message;
END
GO
grant exec on sp_insert_uso  to Holasql
go

-- =============================================
-- 2. SP para ACTUALIZAR el estado (alta/baja) de un dominio
-- =============================================
-- Crea este SP para CADA tabla de dominio, cambiando 'MARCA' por 'MODELO', 'TIPO', etc.
CREATE PROCEDURE sp_update_status_uso
    @id INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM DOM_MUE_USO WHERE id = @id)
    BEGIN
        SELECT -1 AS SuccessCode, 'Error: El ID no existe.' AS Message;
        RETURN;
    END

    -- Invierte el valor del campo 'activo' (de 1 a 0, o de 0 a 1)
    UPDATE DOM_MUE_USO
    SET baja = CASE WHEN baja is null THEN getdate() ELSE null END
    WHERE id = @id;

    SELECT 1 AS SuccessCode, 'Estado actualizado correctamente.' AS Message;
END
GO
grant exec on sp_update_status_uso  to Holasql
go

-- =============================================
-- 3. SP para OBTENER TODOS los valores de un dominio (activos e inactivos)
-- =============================================
-- Crea este SP para CADA tabla de dominio, cambiando 'MARCA' por 'MODELO', 'TIPO', etc.
CREATE PROCEDURE sp_get_all_usos
AS
BEGIN
    SET NOCOUNT ON;
    SELECT id, descipcion, baja FROM DOM_MUE_USO ORDER BY descipcion;
END
GO
grant exec on sp_get_all_usos  to Holasql
go

-- =============================================
-- 1. SP para INSERTAR un nuevo valor en un dominio
-- =============================================
sp_helptext sp_insert_nivel
-- Crea este SP para CADA tabla de dominio, cambiando 'NIVEL' por 'MODELO', 'TIPO', etc.
   -- @descipcion VARCHAR(150)
alter PROCEDURE sp_insert_nivel
    @descripcion VARCHAR(150)
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM DOM_MUE_NIVEL WHERE descipcion = @descripcion)
    BEGIN
        SELECT -1 AS SuccessCode, 'Error: La descripción ya existe.' AS Message;
        RETURN;
    END

    INSERT INTO DOM_MUE_NIVEL(descipcion, baja)
    VALUES (@descripcion, null);

    SELECT 1 AS SuccessCode, 'Marca agregada correctamente.' AS Message;
END
GO
grant exec on sp_insert_nivel  to Holasql
go

-- =============================================
-- 2. SP para ACTUALIZAR el estado (alta/baja) de un dominio
-- =============================================
-- Crea este SP para CADA tabla de dominio, cambiando 'MARCA' por 'MODELO', 'TIPO', etc.
CREATE PROCEDURE sp_update_status_nivel
    @id INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM DOM_MUE_USO WHERE id = @id)
    BEGIN
        SELECT -1 AS SuccessCode, 'Error: El ID no existe.' AS Message;
        RETURN;
    END

    -- Invierte el valor del campo 'activo' (de 1 a 0, o de 0 a 1)
    UPDATE DOM_MUE_USO
    SET baja = CASE WHEN baja is null THEN getdate() ELSE null END
    WHERE id = @id;

    SELECT 1 AS SuccessCode, 'Estado actualizado correctamente.' AS Message;
END
GO
grant exec on sp_update_status_uso  to Holasql
go

-- =============================================
-- 3. SP para OBTENER TODOS los valores de un dominio (activos e inactivos)
-- =============================================
-- Crea este SP para CADA tabla de dominio, cambiando 'MARCA' por 'MODELO', 'TIPO', etc.
CREATE PROCEDURE sp_get_all_nivel
AS
BEGIN
    SET NOCOUNT ON;
    SELECT id, descipcion, baja FROM DOM_MUE_NIVEL ORDER BY descipcion;
END
GO
grant exec on sp_get_all_nivel  to Holasql
go



-- =================================================================
-- 1. PROCEDIMIENTO PARA INSERTAR UN NUEVO NIVEL
--    - Evita duplicados por descripción.
--    - Devuelve un código de éxito/error y un mensaje, como espera el backend.
-- =================================================================

-- =================================================================
-- 2. PROCEDIMIENTO PARA ACTUALIZAR EL ESTADO (ALTA/BAJA) DE UN NIVEL
--    - Si el nivel está activo (baja es NULL), lo da de baja.
--    - Si el nivel está inactivo (baja tiene fecha), lo reactiva.
-- =================================================================
CREATE OR ALTER PROCEDURE sp_update_status_nivel
    @id INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @currentState SMALLDATETIME;
    DECLARE @message VARCHAR(100);

    -- Obtenemos el estado actual de la columna 'baja' para el ID proporcionado
    SELECT @currentState = baja FROM DOM_MUE_NIVEL WHERE id = @id;

    -- Si no se encuentra un registro con ese ID
    IF @@ROWCOUNT = 0
    BEGIN
        SELECT -1 AS SuccessCode, 'Error: No se encontró un nivel con el ID especificado.' AS Message;
        RETURN;
    END

    -- Si está activo (NULL), lo damos de baja (ponemos fecha actual)
    IF @currentState IS NULL
    BEGIN
        UPDATE DOM_MUE_NIVEL
        SET baja = GETDATE()
        WHERE id = @id;
        SET @message = 'Nivel dado de baja correctamente.';
    END
    -- Si está inactivo (tiene fecha), lo reactivamos (ponemos NULL)
    ELSE
    BEGIN
        UPDATE DOM_MUE_NIVEL
        SET baja = NULL
        WHERE id = @id;
        SET @message = 'Nivel reactivado correctamente.';
    END

    -- Devolvemos un código de éxito y el mensaje correspondiente
    SELECT 1 AS SuccessCode, @message AS Message;
END
GO



CREATE OR ALTER PROCEDURE sp_insert_nivel
    @descipcion VARCHAR(150) -- <-- Aquí está el nombre del parámetro
AS
-- ...


sp_helptext sp_insert_nivel


--ALTER PROCEDURE sp_insert_nivel
--    @descripcion VARCHAR(150)
--AS
--BEGIN
--    SET NOCOUNT ON;

--    IF EXISTS (SELECT 1 FROM DOM_MUE_NIVEL WHERE descipcion = @descripcion)
--    BEGIN
--        SELECT -1 AS SuccessCode, 'Error: La descripción ya existe.' AS Message;
--        RETURN;
--    END

--    INSERT INTO DOM_MUE_NIVEL(descipcion, baja)
--    VALUES (@descripcion, null);

--    SELECT 1 AS SuccessCode, 'Marca agregada correctamente.' AS Message;
--END