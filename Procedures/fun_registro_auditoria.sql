CREATE OR REPLACE FUNCTION registrar_auditoria()
RETURNS TRIGGER AS $$
BEGIN
    IF (TG_OP = 'INSERT') THEN
        INSERT INTO auditoria (nom_tabla, accion, fecha_hora, usuario)
        VALUES (
            TG_TABLE_NAME,  -- Nombre de la tabla
            TG_OP,  -- Tipo de operación (INSERT, UPDATE, DELETE)
            CURRENT_TIMESTAMP,  -- Fecha y hora actual
            current_user-- Usuario que realiza la acción
        );
    ELSIF (TG_OP = 'UPDATE') THEN
        INSERT INTO auditoria (nom_tabla, accion, fecha_hora, usuario)
        VALUES (
            TG_TABLE_NAME,  -- Nombre de la tabla
            TG_OP,  -- Tipo de operación (INSERT, UPDATE, DELETE)
            CURRENT_TIMESTAMP,  -- Fecha y hora actual
            current_user  -- Usuario que realiza la acción
        );
    ELSIF (TG_OP = 'DELETE') THEN
        INSERT INTO auditoria (nom_tabla, accion, fecha_hora, usuario)
        VALUES (
            TG_TABLE_NAME,  -- Nombre de la tabla
            TG_OP,  -- Tipo de operación (INSERT, UPDATE, DELETE)
            CURRENT_TIMESTAMP,  -- Fecha y hora actual
            current_user  -- Usuario que realiza la acción
        );
    END IF;
    RETURN NEW;  -- Para INSERT y UPDATE
END;
$$ LANGUAGE plpgsql;