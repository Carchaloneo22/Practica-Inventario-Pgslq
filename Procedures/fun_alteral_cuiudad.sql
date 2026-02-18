--SELECT fun_alteral_ciudades('1','BUCARAMANGA','Usuario1',CURRENT_DATE);
CREATE OR REPLACE FUNCTION fun_alteral_ciudades(
    wid_ciudad tab_ciudades.id_ciudad%TYPE,
    wnom_ciudad tab_ciudades.nom_ciudad%TYPE,
    wusuario_actualizacion tab_ciudades.usuario_actualizacion%TYPE,
    wfecha_actualizacion tab_ciudades.fecha_actualizacion%TYPE) RETURNS VARCHAR AS
$$

 
BEGIN
    SELECT a.nom_ciudad INTO wnom_ciudad FROM tab_ciudades a WHERE a.id_ciudad = wid_ciudad;
    
    IF FOUND THEN 
        UPDATE tab_ciudades 
        SET 
            nom_ciudad = wnom_ciudad,
            usuario_actualizacion = wusuario_actualizacion,
            fecha_actualizacion = wfecha_actualizacion
        WHERE id_ciudad = wid_ciudad;

        IF NOT FOUND THEN
            RAISE NOTICE 'Error en la actualización.. O Usted se equivocó o esta vaina fue tocada por un ET';
            RETURN 'La lleva... quedó algo mal... Revise o cámbiese de carrera... peluquería puede ser...';
        ELSE
            RETURN 'Actualización hecha en TAB_CIUDAD... Tiene idea de lo que está haciendo...';
        END IF;
    ELSE
        RAISE NOTICE 'Revise la actualizacion';
        RETURN 'Esta vaina se totió ';
    END IF;

END;
$$
LANGUAGE PLPGSQL;
