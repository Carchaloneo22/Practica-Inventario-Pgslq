--SELECT fun_insert_marcas1('Marca Mía 20');
--SELECT * FROM tab_marcas;
CREATE OR REPLACE FUNCTION fun_insert_marcas1(wnom_marca tab_marcas.nom_marca%TYPE) RETURNS BOOLEAN AS
$$
    DECLARE wid_marca   tab_marcas.id_marca%TYPE;
    BEGIN
        SELECT MAX(a.id_marca) INTO wid_marca FROM tab_marcas AS a;
        IF FOUND AND wid_marca IS NOT NULL THEN
            wid_marca = wid_marca + 1;
        ELSE
            wid_marca = 1;
        END IF;
        INSERT INTO tab_marcas VALUES(wid_marca,wnom_marca);
        IF FOUND THEN
            RAISE NOTICE 'Insertado el registro con ID %  nom_marca %',wid_marca,wnom_marca;
			RETURN TRUE;
		ELSE
            RAISE NOTICE 'Do not be brutation... Please review the procedure, cause you have a brain problem..';
			RETURN FALSE;
        END IF;
    END;
$$
LANGUAGE PLPGSQL;