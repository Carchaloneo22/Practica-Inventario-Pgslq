--SELECT fun_eliminar_ciudades('8');
CREATE OR REPLACE FUNCTION fun_eliminar_ciudades(
    wid_ciudad tab_ciudades.id_ciudad%TYPE) RETURNS VARCHAR AS
$$
BEGIN

    DELETE FROM tab_ciudades WHERE id_ciudad = wid_ciudad;
    IF FOUND THEN
        RETURN 'Ciudad eliminada exitosamente.';
    ELSE
        RETURN 'No se encontró ninguna ciudad con el id proporcionado.';
    END IF;

END;
$$
LANGUAGE PLPGSQL;