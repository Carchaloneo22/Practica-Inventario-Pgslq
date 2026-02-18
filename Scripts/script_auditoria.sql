CREATE TABLE IF NOT EXISTS auditoria
(
    consec_usuario  SERIAL NOT NULL,
    nom_tabla VARCHAR NOT NULL,
    accion VARCHAR NOT NULL,
    fecha_hora TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    usuario VARCHAR NOT NULL,
    PRIMARY KEY(consec_usuario)
);