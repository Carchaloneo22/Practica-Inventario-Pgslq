CREATE OR REPLACE FUNCTION fun_insert_ciudades() RETURNS BOOLEAN AS
$$
    DECLARE wid_ciudad   tab_ciudades.id_ciudad%TYPE;
    DECLARE wnom_ciudad  tab_ciudades.nom_ciudad%TYPE;
    BEGIN
        SELECT MAX(a.id_ciudad) INTO wid_ciudad FROM tab_ciudades AS a;
        IF FOUND AND wid_ciudad IS NOT NULL THEN
            wid_ciudad = wid_ciudad + 1;
        ELSE
            wid_ciudad = 1;
        END IF;
        wnom_ciudad = 'Ciudad' || ' ' || wid_ciudad;
        INSERT INTO tab_ciudades VALUES(wid_ciudad,wnom_ciudad);
        IF FOUND THEN
            RAISE NOTICE 'Insertado el registro con ID %  nom_ciudad %',wid_ciudad,wnom_ciudad;
			RETURN TRUE;
		ELSE
            RAISE NOTICE 'Do not be brutation... Please review the procedure, cause you have a brain problem..';
			RETURN FALSE;
        END IF;
    END;
$$
LANGUAGE PLPGSQL;