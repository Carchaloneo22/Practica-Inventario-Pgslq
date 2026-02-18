-- *******************************************************************************
-- * SCRIPT ELABORADO POR CEPR EN EL SENA PARA LOS CALABAZOS DE LA FICHA DE ADSO *
-- * OCTUBRE 7 DE 2024. EL DÍA EN QUE LA FICHA 2825174 EMPEZÓ A TEMBLAR          *
-- *******************************************************************************
-- * BORRADO DE LAS TABLAS POR SI AL TORPE DE CEPR SE LE OVIDA                   *
-- *******************************************************************************
DROP TABLE IF EXISTS tab_kardex;
DROP TABLE IF EXISTS tab_prodprov; -- Borrando la tabla de productos por proveedor
DROP TABLE IF EXISTS tab_prov;
DROP TABLE IF EXISTS tab_ciudades;
DROP TABLE IF EXISTS tab_prod;
DROP TABLE IF EXISTS tab_marcas;

-- *******************************************************************************
-- * CREACIÓN DE LAS TABLAS DE CEPR PARA EL INVENTARIO... DIOS, AYÚDAME A QUE    *
-- * FUNCIONE ESTA VAINA Y NO QUEDAR COMO UN CHOCATO CON LOS GENIOS DE LA 2825174*
-- *******************************************************************************

CREATE TABLE IF NOT EXISTS tab_marcas
(
    id_marca        SMALLINT        NOT NULL,
    nom_marca       VARCHAR         NOT NULL,
    PRIMARY KEY(id_marca)
);

CREATE TABLE IF NOT EXISTS tab_prod
(
    id_prod         VARCHAR         NOT NULL,
    nom_prod        TEXT            NOT NULL,
    ref_prod        VARCHAR         NOT NULL,
    id_marca        SMALLINT        NOT NULL,
    val_stock_min   INTEGER         NOT NULL,
    val_stock_max   INTEGER         NOT NULL,
    val_pto_reord   INTEGER         NOT NULL,
    val_stock       INTEGER         NOT NULL,
    PRIMARY KEY(id_prod),
    FOREIGN KEY(id_marca)   REFERENCES tab_marcas(id_marca)
);

CREATE TABLE IF NOT EXISTS tab_ciudades
(
    id_ciudad       SMALLINT        NOT NULL,
    nom_ciudad      VARCHAR         NOT NULL,
    PRIMARY KEY(id_ciudad)
);

CREATE TABLE IF NOT EXISTS tab_prov
(
    id_prov         BIGINT          NOT NULL,
    nom_prov        VARCHAR         NOT NULL,
    ape_prov        VARCHAR         NOT NULL,
    dir_prov        VARCHAR         NOT NULL,
    id_ciudad       SMALLINT        NOT NULL,
    tel_prov        DECIMAL(10,0)   NOT NULL,
    PRIMARY KEY(id_prov),
    FOREIGN KEY(id_ciudad)  REFERENCES tab_ciudades(id_ciudad)
);

CREATE TABLE IF NOT EXISTS tab_prodprov
(
    id_prov         BIGINT          NOT NULL,
    id_prod         VARCHAR         NOT NULL,
    val_prod        DECIMAL(8,0)    NOT NULL DEFAULT 0 CHECK(val_prod >= 0),
    PRIMARY KEY(id_prov,id_prod),
    FOREIGN KEY(id_prov)    REFERENCES tab_prov(id_prov),
    FOREIGN KEY(id_prod)    REFERENCES tab_prod(id_prod)
);

INSERT INTO tab_prodprov VALUES(1,'P-1',10000);
INSERT INTO tab_prodprov VALUES(1,'P-2',15000);
INSERT INTO tab_prodprov VALUES(1,'P-3',20000);
INSERT INTO tab_prodprov VALUES(1,'P-4',25000);
INSERT INTO tab_prodprov VALUES(1,'P-5',30000);
INSERT INTO tab_prodprov VALUES(1,'P-6',40000);
INSERT INTO tab_prodprov VALUES(1,'P-7',10000);
INSERT INTO tab_prodprov VALUES(1,'P-8',10000);
INSERT INTO tab_prodprov VALUES(2,'P-1',12000);
INSERT INTO tab_prodprov VALUES(2,'P-2',14000);
INSERT INTO tab_prodprov VALUES(2,'P-3',15000);
INSERT INTO tab_prodprov VALUES(2,'P-4',16000);
INSERT INTO tab_prodprov VALUES(2,'P-5',15000);
INSERT INTO tab_prodprov VALUES(2,'P-6',17000);
INSERT INTO tab_prodprov VALUES(3,'P-1',5000);
INSERT INTO tab_prodprov VALUES(3,'P-2',10000);
INSERT INTO tab_prodprov VALUES(3,'P-3',15000);
INSERT INTO tab_prodprov VALUES(3,'P-4',20000);
INSERT INTO tab_prodprov VALUES(3,'P-5',25000);
INSERT INTO tab_prodprov VALUES(4,'P-6',30000);
INSERT INTO tab_prodprov VALUES(4,'P-7',40000);
INSERT INTO tab_prodprov VALUES(4,'P-1',5000);
INSERT INTO tab_prodprov VALUES(4,'P-2',10000);
INSERT INTO tab_prodprov VALUES(4,'P-3',15000);
INSERT INTO tab_prodprov VALUES(5,'P-1',20000);
INSERT INTO tab_prodprov VALUES(5,'P-5',25000);
INSERT INTO tab_prodprov VALUES(5,'P-6',30000);
INSERT INTO tab_prodprov VALUES(5,'P-7',40000);
CREATE TABLE IF NOT EXISTS tab_kardex
(
    val_conse       BIGINT          NOT NULL,
    id_prod         VARCHAR         NOT NULL,
    fec_nove        DATE            NOT NULL,
    ind_nove        BOOLEAN         NOT NULL, --TRUE=Entrada / FALSE=Salida
    val_canti       INTEGER         NOT NULL CHECK(val_canti >= 0),
    val_nove        INTEGER         NOT NULL CHECK(val_nove >= 0),
    PRIMARY KEY(val_conse),
    FOREIGN KEY(id_prod)    REFERENCES tab_prod(id_prod)
);